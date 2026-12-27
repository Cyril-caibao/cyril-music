package com.cyril.app;

import ai.onnxruntime.OnnxTensor;
import ai.onnxruntime.OnnxTensorLike;
import ai.onnxruntime.OrtEnvironment;
import ai.onnxruntime.OrtSession;
import ai.onnxruntime.TensorInfo;

import java.io.ByteArrayOutputStream;
import java.io.File;
import java.nio.FloatBuffer;
import java.nio.LongBuffer;
import java.nio.charset.StandardCharsets;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collections;
import java.util.HashMap;
import java.util.HashSet;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.Map;
import java.util.Set;
import java.util.concurrent.Callable;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;
import java.util.concurrent.Future;
import java.util.concurrent.ThreadFactory;
import java.util.concurrent.atomic.AtomicInteger;

/**
 * 4.0.74：基于 ONNX Runtime（App 内置 1.19.2）的离线 Whisper-tiny 转写器。
 * encoder + decoder（首轮，输出 encoder/decoder KV）+ decoder_with_past（后续 KV-cache 解码），
 * 使用 Whisper 时间戳 token 生成带时间轴的歌词行，仅用于私有目录歌词和歌词特效。
 * 纯 Java + ONNX Runtime，可脱离 Android 在桌面 JVM 上做端到端单测。
 */
public final class CyrWhisperEngine implements AutoCloseable {
    /** 4.0.82：模型会话并行加载进度回调（每个 ONNX 会话加载完成时触发，供 UI 显示 1/3、2/3、3/3）。 */
    public interface LoadListener {
        void onStage(String stage, int done, int total);
    }

    public static final String ENCODER_FILE = "encoder_model_quantized.onnx";
    public static final String DECODER_FILE = "decoder_model_quantized.onnx";
    public static final String DECODER_PAST_FILE = "decoder_with_past_model_quantized.onnx";
    public static final String TOKENIZER_FILE = "tokenizer.json";

    private static final int MAX_NEW_TOKENS = 180;
    public static final long WINDOW_MS = 30000L;
    private static final boolean DBG = Boolean.getBoolean("cyr.whisper.debug");

    private static final Set<String> ENC_OUT = Collections.singleton("last_hidden_state");
    private static final Set<String> LOGITS_ONLY = Collections.singleton("logits");
    private final int layers;
    private final Set<String> baseOut;
    private final Set<String> pastOut;

    private static Set<String> singletonSet(String s) {
        return Collections.singleton(s);
    }

    private static final String[] HALLUCINATIONS = {
            "请不吝点赞", "订阅", "转发", "打赏", "明镜与点点", "字幕由", "字幕志愿者",
            "感谢观看", "谢谢观看", "谢谢大家收看", "优优独播剧场", "yoyotelevision",
            "thank you for watching", "thanks for watching", "please subscribe",
            "like and subscribe", "subtitles by", "amara.org", "transcribed by",
            "mbc 뉴스", "뉴스를", "字幕组", "翻译", "校对", "编辑：", "制作："
    };

    // 4.0.78：中文初始提示（Whisper 官方 initial_prompt 用法：<|startofprev|> + 提示 token + 主提示），
    // 引导输出简体中文、歌词句式和标点，减少繁体/混字与歌词跑到一半断句
    private static final long[] ZH_LYRIC_PROMPT = {
            3588L, 4438L, 1541L, 29993L, 19550L, 21596L, 29582L, 5233L, 235L, 1543L
    };

    private final OrtEnvironment env;
    private final OrtSession encoder;
    private final OrtSession decoder;
    private final OrtSession decoderPast;
    private final CyrWhisperTokenizer tokenizer;
    private final float[] melFilters;

    public CyrWhisperEngine(File encoderFile, File decoderFile, File decoderPastFile,
                            File tokenizerFile, float[] melFilters, int decoderLayers) throws Exception {
        this(encoderFile, decoderFile, decoderPastFile, tokenizerFile, melFilters, decoderLayers, 0);
    }

    public CyrWhisperEngine(File encoderFile, File decoderFile, File decoderPastFile,
                            File tokenizerFile, float[] melFilters, int decoderLayers,
                            int intraOpThreads) throws Exception {
        this(encoderFile, decoderFile, decoderPastFile, tokenizerFile, melFilters, decoderLayers,
                intraOpThreads, null);
    }

    public CyrWhisperEngine(File encoderFile, File decoderFile, File decoderPastFile,
                            File tokenizerFile, float[] melFilters, int decoderLayers,
                            int intraOpThreads, final LoadListener loadListener) throws Exception {
        if (melFilters == null || melFilters.length != 201 * 80) {
            throw new IllegalArgumentException("mel filters must be 201*80 floats");
        }
        this.layers = Math.max(1, decoderLayers);
        Set<String> b = new LinkedHashSet<>();
        Set<String> p = new LinkedHashSet<>();
        b.add("logits");
        p.add("logits");
        for (int i = 0; i < this.layers; i++) {
            for (String kind : new String[]{"key", "value"}) {
                b.add("present." + i + ".decoder." + kind);
                b.add("present." + i + ".encoder." + kind);
                p.add("present." + i + ".decoder." + kind);
            }
        }
        this.baseOut = Collections.unmodifiableSet(b);
        this.pastOut = Collections.unmodifiableSet(p);
        this.env = OrtEnvironment.getEnvironment();
        this.melFilters = melFilters;
        this.tokenizer = new CyrWhisperTokenizer(tokenizerFile);
        int cores = Math.max(1, Runtime.getRuntime().availableProcessors());
        // 4.0.81：单会话线程数最多 3（8 核以上设备 3，其余 2），并发窗口由上层按内存统一限流
        int intra = intraOpThreads > 0 ? Math.min(intraOpThreads, cores)
                : (cores >= 8 ? 3 : Math.min(2, cores));
        final int intraF = Math.max(1, intra);
        // 4.0.81 注意：4.0.80 关闭 CPUArenaAllocator / MemoryPatternOptimization 后每生成一个 token 都要重新分配
        // 12 层 KV 缓冲，实测同一 30 秒窗口从约 12 秒暴涨到 118 秒（近 10 倍）。4.0.81 恢复默认开启，
        // 内存峰值改由上层「全局并发窗口信号量」硬限制，不再靠牺牲推理速度换内存。
        // 4.0.81：三个 ONNX 会话并行加载（各自独立 SessionOptions），显著缩短模型首次加载等待。
        final String encPath = encoderFile.getAbsolutePath();
        final String decPath = decoderFile.getAbsolutePath();
        final String pastPath = decoderPastFile.getAbsolutePath();
        ExecutorService loadPool = Executors.newFixedThreadPool(3, new ThreadFactory() {
            final AtomicInteger idx = new AtomicInteger(0);
            @Override public Thread newThread(Runnable r) {
                Thread t = new Thread(r, "cyr-whisper-load-" + idx.incrementAndGet());
                t.setDaemon(true);
                return t;
            }
        });
        OrtSession sEnc = null, sDec = null, sPast = null;
        final java.util.concurrent.atomic.AtomicInteger loadDone = new java.util.concurrent.atomic.AtomicInteger(0);
        final LoadListener ll = loadListener;
        if (ll != null) {
            try { ll.onStage("正在并行加载 3 个模型会话…", 0, 3); } catch (Throwable ignored) { }
        }
        try {
            Future<OrtSession> fe = loadPool.submit(new Callable<OrtSession>() {
                @Override public OrtSession call() throws Exception {
                    OrtSession ss = createSession(encPath, intraF);
                    if (ll != null) try { ll.onStage("编码器 encoder 已就绪", loadDone.incrementAndGet(), 3); } catch (Throwable ignored) { }
                    return ss;
                }
            });
            Future<OrtSession> fd = loadPool.submit(new Callable<OrtSession>() {
                @Override public OrtSession call() throws Exception {
                    OrtSession ss = createSession(decPath, intraF);
                    if (ll != null) try { ll.onStage("主解码器 decoder 已就绪", loadDone.incrementAndGet(), 3); } catch (Throwable ignored) { }
                    return ss;
                }
            });
            Future<OrtSession> fp = loadPool.submit(new Callable<OrtSession>() {
                @Override public OrtSession call() throws Exception {
                    OrtSession ss = createSession(pastPath, intraF);
                    if (ll != null) try { ll.onStage("带缓存解码器 decoder_with_past 已就绪", loadDone.incrementAndGet(), 3); } catch (Throwable ignored) { }
                    return ss;
                }
            });
            sEnc = fe.get();
            sDec = fd.get();
            sPast = fp.get();
        } catch (Throwable t) {
            try { if (sEnc != null) sEnc.close(); } catch (Throwable ignored) { }
            try { if (sDec != null) sDec.close(); } catch (Throwable ignored) { }
            try { if (sPast != null) sPast.close(); } catch (Throwable ignored) { }
            if (t instanceof Exception) throw (Exception) t;
            throw new Exception("加载 Whisper 模型失败：" + t, t);
        } finally {
            try { loadPool.shutdownNow(); } catch (Throwable ignored) { }
        }
        this.encoder = sEnc;
        this.decoder = sDec;
        this.decoderPast = sPast;
    }

    /** 4.0.81：为每个 ONNX 会话创建独立配置（并行加载时不能共享同一个 SessionOptions 实例）。 */
    private static OrtSession createSession(String path, int intra) throws Exception {
        OrtSession.SessionOptions opt = new OrtSession.SessionOptions();
        try {
            opt.setIntraOpNumThreads(Math.max(1, intra));
            opt.setInterOpNumThreads(1);
            opt.setOptimizationLevel(OrtSession.SessionOptions.OptLevel.ALL_OPT);
            // 4.0.81：保持 ORT 默认 CPUArenaAllocator + MemoryPatternOptimization 开启（关闭会让 token 解码慢约 10 倍）
            return OrtEnvironment.getEnvironment().createSession(path, opt);
        } finally {
            try { opt.close(); } catch (Throwable ignored) { }
        }
    }

    public static CyrWhisperEngine fromModelDir(File dir, float[] melFilters) throws Exception {
        return fromModelDir(dir, melFilters, 4);
    }

    public static CyrWhisperEngine fromModelDir(File dir, float[] melFilters, int decoderLayers) throws Exception {
        return fromModelDir(dir, melFilters, decoderLayers, 0);
    }

    public static CyrWhisperEngine fromModelDir(File dir, float[] melFilters, int decoderLayers,
                                                int intraOpThreads) throws Exception {
        return fromModelDir(dir, melFilters, decoderLayers, intraOpThreads, null);
    }

    public static CyrWhisperEngine fromModelDir(File dir, float[] melFilters, int decoderLayers,
                                                int intraOpThreads, LoadListener listener) throws Exception {
        return new CyrWhisperEngine(new File(dir, ENCODER_FILE), new File(dir, DECODER_FILE),
                new File(dir, DECODER_PAST_FILE), new File(dir, TOKENIZER_FILE), melFilters, decoderLayers,
                intraOpThreads, listener);
    }

    public interface WindowListener {
        /** 每完成一个 30 秒窗口回调一次（windowIndex 从 0 开始）。 */
        void onWindow(int windowIndex, int totalWindows);
    }

    /**
     * 转写整首歌的 16kHz 单声道 PCM（float -1..1）。
     * @param pcm 16k 单声道 PCM
     * @param maxSamples 最多处理多少采样（可传 pcm.length）
     */
    public List<CyrLyricFxLyrics.Line> transcribe(float[] pcm, int maxSamples) throws Exception {
        return transcribe(pcm, maxSamples, null);
    }

    public List<CyrLyricFxLyrics.Line> transcribe(float[] pcm, int maxSamples, WindowListener listener) throws Exception {
        return transcribe(pcm, maxSamples, 0, listener);
    }

    /** forcedLangId=0 自动识别语言；>0 时强制使用该语言 token（如中文 50260 / 英文 50259）。 */
    public List<CyrLyricFxLyrics.Line> transcribe(float[] pcm, int maxSamples, int forcedLangId, WindowListener listener) throws Exception {
        List<CyrLyricFxLyrics.Line> all = new ArrayList<>();
        if (pcm == null || pcm.length == 0) return all;
        int limit = Math.min(pcm.length, maxSamples > 0 ? maxSamples : pcm.length);
        int windows = (limit + CyrWhisperMel.N_SAMPLES - 1) / CyrWhisperMel.N_SAMPLES;
        if (windows <= 0) return all;
        float[] chunk = new float[CyrWhisperMel.N_SAMPLES];
        for (int wi = 0; wi < windows; wi++) {
            int off = wi * CyrWhisperMel.N_SAMPLES;
            int n = Math.min(CyrWhisperMel.N_SAMPLES, limit - off);
            Arrays.fill(chunk, 0f);
            System.arraycopy(pcm, off, chunk, 0, n);
            long startMs = wi * WINDOW_MS;
            // 跳过大段纯静音/极低电平，避免 Whisper 在静音上幻觉
            if (rms(chunk, n) < 0.0006f) {
                if (listener != null) listener.onWindow(wi, windows);
                continue;
            }
            List<CyrLyricFxLyrics.Line> lines = transcribeWindow(chunk, startMs, forcedLangId);
            all.addAll(lines);
            if (listener != null) listener.onWindow(wi, windows);
        }
        return normalizeLines(all);
    }

    /**
     * 4.0.77：转写单个 30 秒窗口（可从多线程并发调用；共享同一个已加载引擎/ONNX Session）。
     * 用于「2 首歌同时解码，每首歌 3 线程并行处理自己的 30 秒分段」。
     */
    public List<CyrLyricFxLyrics.Line> transcribeSegment(float[] pcm, int offset, int length,
                                                         long windowStartMs, int forcedLangId) throws Exception {
        if (pcm == null || offset < 0 || offset >= pcm.length || length <= 0) return new ArrayList<>();
        float[] chunk = new float[CyrWhisperMel.N_SAMPLES];
        int n = Math.min(length, Math.min(pcm.length - offset, chunk.length));
        if (n <= 0) return new ArrayList<>();
        System.arraycopy(pcm, offset, chunk, 0, n);
        if (rms(chunk, n) < 0.0006f) return new ArrayList<>();
        return transcribeWindow(chunk, windowStartMs, forcedLangId);
    }

    /**
     * 4.0.80：直接接收 16-bit PCM 分段，按窗口转换到 float，避免为一整首歌额外分配 float[]（约 30MB/首）。
     */
    public List<CyrLyricFxLyrics.Line> transcribeSegment(short[] pcm16, int offset, int length,
                                                         long windowStartMs, int forcedLangId) throws Exception {
        if (pcm16 == null || offset < 0 || offset >= pcm16.length || length <= 0) return new ArrayList<>();
        float[] chunk = new float[CyrWhisperMel.N_SAMPLES];
        int n = Math.min(length, Math.min(pcm16.length - offset, chunk.length));
        if (n <= 0) return new ArrayList<>();
        for (int i = 0; i < n; i++) chunk[i] = pcm16[offset + i] / 32768f;
        if (rms(chunk, n) < 0.0006f) return new ArrayList<>();
        return transcribeWindow(chunk, windowStartMs, forcedLangId);
    }

    /** 把并行窗口结果按时间顺序交给统一的后处理（去幻觉/去重/倒序纠正/长句拆分）。 */
    public static List<CyrLyricFxLyrics.Line> normalizeAll(List<CyrLyricFxLyrics.Line> raw) {
        return normalizeLines(raw);
    }

    private static double rms(float[] x, int n) {
        if (n <= 0) return 0;
        double s = 0;
        for (int i = 0; i < n; i++) s += (double) x[i] * x[i];
        return Math.sqrt(s / n);
    }

    private List<CyrLyricFxLyrics.Line> transcribeWindow(float[] chunk, long windowStartMs, int forcedLangId) throws Exception {
        float[] feats = CyrWhisperMel.compute(chunk, melFilters);
        OrtSession.Result encResult = null;
        OrtSession.Result base = null;
        OrtSession.Result curPast = null;
        OnnxTensor featsTensor = null;
        OnnxTensor idsTensor = null;
        List<CyrLyricFxLyrics.Line> out = new ArrayList<>();
        try {
            featsTensor = OnnxTensor.createTensor(env, FloatBuffer.wrap(feats), new long[]{1, 80, 3000});
            encResult = encoder.run(Collections.singletonMap("input_features", featsTensor), ENC_OUT);
            OnnxTensor hidden = (OnnxTensor) encResult.get("last_hidden_state").get();

            // 4.0.81：强制语言时直接跳过额外的 [sot] 探测轮（省一次 decoder 运行，加载/解析更快）。
            // no_speech 跳过已移除：实测带伴奏的演唱 windows 2/3/5 的 no_speech 概率高达 0.77，
            // 原来 >=0.62 直接跳过会整段丢歌词；静音窗口改由整段 RMS 低电平跳过 + 文本幻觉过滤兜底。
            int langId = forcedLangId > 0 ? forcedLangId : CyrWhisperTokenizer.DEFAULT_LANG_ZH;
            if (forcedLangId <= 0) {
                idsTensor = makeIds(new long[]{CyrWhisperTokenizer.START_OF_TRANSCRIPT});
                Map<String, OnnxTensorLike> detIn = new HashMap<>();
                detIn.put("input_ids", idsTensor);
                detIn.put("encoder_hidden_states", hidden);
                OrtSession.Result det = decoder.run(detIn, LOGITS_ONLY);
                try {
                    OnnxTensor detLogits = (OnnxTensor) det.get("logits").get();
                    int pred = argmaxLogits(detLogits, 0);
                    if (tokenizer.isLanguageId(pred)) langId = pred;
                } finally {
                    det.close();
                    idsTensor.close();
                    idsTensor = null;
                }
            }

            // 2. 首轮 decoder：中文带 initial_prompt（startofprev + 提示词 + sot/lang/transcribe），英文维持原 prompt
            long[] prompt;
            if (langId == CyrWhisperModel.LANG_IDS[0]) {
                prompt = new long[1 + ZH_LYRIC_PROMPT.length + 3];
                prompt[0] = CyrWhisperTokenizer.START_OF_PREV;
                System.arraycopy(ZH_LYRIC_PROMPT, 0, prompt, 1, ZH_LYRIC_PROMPT.length);
                prompt[1 + ZH_LYRIC_PROMPT.length] = CyrWhisperTokenizer.START_OF_TRANSCRIPT;
                prompt[2 + ZH_LYRIC_PROMPT.length] = langId;
                prompt[3 + ZH_LYRIC_PROMPT.length] = tokenizer.transcribeId;
            } else {
                prompt = new long[]{CyrWhisperTokenizer.START_OF_TRANSCRIPT, langId, tokenizer.transcribeId};
            }
            idsTensor = makeIds(prompt);
            Map<String, OnnxTensorLike> baseIn = new HashMap<>();
            baseIn.put("input_ids", idsTensor);
            baseIn.put("encoder_hidden_states", hidden);
            base = decoder.run(baseIn, baseOut);
            idsTensor.close();
            idsTensor = null;

            ByteArrayOutputStream curBytes = new ByteArrayOutputStream();
            long curStart = windowStartMs;
            boolean hasStart = false;
            boolean noTs = false;
            int generated = 0;
            int lastTok = -1;
            int sameCount = 0;
            List<Integer> recent = new ArrayList<>();
            List<Integer> genSeq = new ArrayList<>();

            while (generated < MAX_NEW_TOKENS) {
                OrtSession.Result src = curPast != null ? curPast : base;
                OnnxTensor logits = (OnnxTensor) src.get("logits").get();
                int seqOffset = curPast != null ? 0 : (prompt.length - 1);
                int next = pickNextToken(logits, seqOffset, genSeq, tokenizer);
                if (DBG && generated < 30) System.out.println("DBG tok[" + generated + "]=" + next + " " + tokenizer.token(next) + " lang=" + langId);

                if (next == CyrWhisperTokenizer.END_OF_TEXT) break;
                if (next == tokenizer.noTimestampsId) {
                    noTs = true;
                } else if (tokenizer.isTimestamp(next)) {
                    long ts = windowStartMs + (long) (next - tokenizer.timestampStartId) * 20L;
                    if (ts < windowStartMs) ts = windowStartMs;
                    if (ts > windowStartMs + WINDOW_MS) ts = windowStartMs + WINDOW_MS;
                    if (curBytes.size() > 0) {
                        String text = cleanText(curBytes.toString(StandardCharsets.UTF_8));
                        if (text.length() > 0) out.add(new CyrLyricFxLyrics.Line(hasStart ? curStart : windowStartMs, text));
                        curBytes.reset();
                        curStart = ts;
                        hasStart = true;
                    } else if (!hasStart) {
                        curStart = ts;
                        hasStart = true;
                    } else {
                        // 纯时间戳（如结束时间戳）：更新为下一段起点；若时间倒退则保持
                        if (ts >= curStart) curStart = ts;
                    }
                } else if (next < CyrWhisperTokenizer.END_OF_TEXT) {
                    tokenizer.appendTokenBytes(next, curBytes);
                }
                generated++;
                genSeq.add(next);
                if (next == lastTok) {
                    sameCount++;
                    if (sameCount >= 10) break;
                } else {
                    lastTok = next;
                    sameCount = 0;
                }
                recent.add(next);
                if (recent.size() > 24) recent.remove(0);
                if (isLoop(recent)) break;
                if (generated >= MAX_NEW_TOKENS) break;

                // 用 decoder_with_past 生成下一步（input_ids = 刚生成的 next）
                Map<String, OnnxTensorLike> pastIn = new HashMap<>(20);
                idsTensor = makeIds(new long[]{next});
                pastIn.put("input_ids", idsTensor);
                OnnxTensorLike latched = null;
                for (int i = 0; i < layers; i++) {
                    for (String kind : new String[]{"key", "value"}) {
                        // encoder KV 固定来自 base
                        latched = (OnnxTensorLike) base.get("present." + i + ".encoder." + kind).get();
                        pastIn.put("past_key_values." + i + ".encoder." + kind, latched);
                        // decoder KV 来自上一轮（首轮来自 base）
                        OrtSession.Result dsrc = curPast != null ? curPast : base;
                        latched = (OnnxTensorLike) dsrc.get("present." + i + ".decoder." + kind).get();
                        pastIn.put("past_key_values." + i + ".decoder." + kind, latched);
                    }
                }
                OrtSession.Result nextPast = decoderPast.run(pastIn, pastOut);
                idsTensor.close();
                idsTensor = null;
                if (curPast != null) curPast.close();
                curPast = nextPast;
            }

            if (curBytes.size() > 0) {
                String text = cleanText(curBytes.toString(StandardCharsets.UTF_8));
                if (text.length() > 0) out.add(new CyrLyricFxLyrics.Line(hasStart ? curStart : windowStartMs, text));
            }
            if (noTs && out.size() == 1 && out.get(0).text.length() > 20) {
                // 模型选择不输出时间戳：按标点均分到 30 秒窗口内
                return splitPlainText(out.get(0).text, windowStartMs, WINDOW_MS);
            }
            return out;
        } finally {
            if (idsTensor != null) try { idsTensor.close(); } catch (Throwable ignored) { }
            if (curPast != null) try { curPast.close(); } catch (Throwable ignored) { }
            if (base != null) try { base.close(); } catch (Throwable ignored) { }
            if (encResult != null) try { encResult.close(); } catch (Throwable ignored) { }
            if (featsTensor != null) try { featsTensor.close(); } catch (Throwable ignored) { }
        }
    }

    private OnnxTensor makeIds(long[] ids) throws Exception {
        return OnnxTensor.createTensor(env, LongBuffer.wrap(ids), new long[]{1, ids.length});
    }

    private static int argmaxLogits(OnnxTensor logits, int seqPos) {
        return argmaxLogits(logits, seqPos, -1);
    }

    /** 取 logits 最大值；skipId>=0 时屏蔽该 token（用于强制 Whisper 输出时间戳）。 */
    private static int argmaxLogits(OnnxTensor logits, int seqPos, int skipId) {
        FloatBuffer fb = logits.getFloatBuffer();
        TensorInfo info = (TensorInfo) logits.getInfo();
        long[] shape = info.getShape();
        int vocab = CyrWhisperTokenizer.VOCAB_SIZE;
        if (shape != null && shape.length > 0 && shape[shape.length - 1] > 0) {
            vocab = (int) shape[shape.length - 1];
        }
        int offset = Math.max(0, seqPos) * vocab;
        int best = 0;
        float bestV = -Float.MAX_VALUE;
        int limit = Math.min(vocab, fb.limit() - offset);
        for (int i = 0; i < limit; i++) {
            if (i == skipId) continue;
            float v = fb.get(offset + i);
            if (v > bestV) {
                bestV = v;
                best = i;
            }
        }
        return best;
    }

    /**
     * 4.0.81 Whisper 时间戳解码规则（对齐 transformers WhisperTimeStampLogitsProcessor）：
     * 首 token 必须为时间戳；时间戳必须成对出现（结束时间戳后只能接 EOT/下一个时间戳）；时间戳不倒退；
     * 当所有时间戳 token 的概率和大于任意单个文本 token 时，强制输出时间戳，保证每段歌词都有分句时间轴，
     * 同时避免模型无限输出文本直到 180 token 上限（旧实现整段没有时间轴还把 30 秒窗口文本均分到 1 秒一行）。
     */
    private static int pickNextToken(OnnxTensor logits, int seqPos, List<Integer> seq, CyrWhisperTokenizer tk) {
        FloatBuffer fb = logits.getFloatBuffer();
        TensorInfo info = (TensorInfo) logits.getInfo();
        long[] shape = info.getShape();
        int vocab = CyrWhisperTokenizer.VOCAB_SIZE;
        if (shape != null && shape.length > 0 && shape[shape.length - 1] > 0) {
            vocab = (int) shape[shape.length - 1];
        }
        int off = Math.max(0, seqPos) * vocab;
        int limit = Math.min(vocab, fb.limit() - off);
        final int TS = tk.timestampStartId;
        final int TS_END = Math.min(tk.timestampEndId, limit - 1);
        final int EOS = CyrWhisperTokenizer.END_OF_TEXT;
        final int NO_TS = tk.noTimestampsId;
        boolean first = seq.isEmpty();
        boolean lastTs = !seq.isEmpty() && seq.get(seq.size() - 1) >= TS;
        boolean penultTs = seq.size() < 2 || seq.get(seq.size() - 2) >= TS;
        int lastTimestamp = -1;
        for (int i = seq.size() - 1; i >= 0; i--) {
            if (seq.get(i) >= TS) { lastTimestamp = seq.get(i); break; }
        }
        int minTs = TS;
        if (!first && lastTimestamp >= 0) {
            minTs = (lastTs && !penultTs) ? lastTimestamp : lastTimestamp + 1;
        }
        int maxTsAllowed = first ? Math.min(TS_END, TS + 1) : TS_END;

        float maxText = -Float.MAX_VALUE;
        float maxTs = -Float.MAX_VALUE;
        for (int i = 0; i < limit; i++) {
            if (i == NO_TS) continue;
            boolean isTs = i >= TS && i <= TS_END;
            if (first) {
                if (isTs && i <= maxTsAllowed) {
                    float v = fb.get(off + i);
                    if (v > maxTs) maxTs = v;
                }
                continue;
            }
            if (lastTs && penultTs) {
                if (!isTs) {
                    float v = fb.get(off + i);
                    if (v > maxText) maxText = v;
                }
            } else if (lastTs && !penultTs) {
                if (isTs) {
                    if (i >= minTs) {
                        float v = fb.get(off + i);
                        if (v > maxTs) maxTs = v;
                    }
                } else if (i >= EOS) {
                    float v = fb.get(off + i);
                    if (v > maxText) maxText = v;
                }
            } else {
                if (isTs) {
                    if (i >= minTs) {
                        float v = fb.get(off + i);
                        if (v > maxTs) maxTs = v;
                    }
                } else {
                    float v = fb.get(off + i);
                    if (v > maxText) maxText = v;
                }
            }
        }
        boolean forceTs = first;
        if (!first && maxTs > -Float.MAX_VALUE && !(lastTs && penultTs)) {
            double sum = 0.0;
            for (int i = Math.max(TS, minTs); i <= maxTsAllowed; i++) {
                if (i == NO_TS) continue;
                float v = fb.get(off + i);
                if (v > -Float.MAX_VALUE) sum += Math.exp(v - maxTs);
            }
            double tsLogSum = maxTs + (sum > 0 ? Math.log(sum) : 0.0);
            if (maxText == -Float.MAX_VALUE || tsLogSum > maxText) forceTs = true;
        }
        int best = -1;
        float bestV = -Float.MAX_VALUE;
        for (int i = 0; i < limit; i++) {
            if (i == NO_TS) continue;
            boolean isTs = i >= TS && i <= TS_END;
            boolean ok;
            if (first) {
                ok = isTs && i <= maxTsAllowed;
            } else if (lastTs && penultTs) {
                ok = !isTs;
            } else if (lastTs && !penultTs) {
                ok = forceTs ? (isTs && i >= minTs) : (i == EOS || (!isTs && i >= EOS));
            } else {
                ok = forceTs ? (isTs && i >= minTs) : (!isTs || (isTs && i >= minTs));
            }
            if (!ok) continue;
            float v = fb.get(off + i);
            if (v > bestV) { bestV = v; best = i; }
        }
        if (best < 0) return EOS;
        return best;
    }

    /** 取某个 token 在 softmax 后的概率（用于 Whisper no_speech 检测）。 */
    private static float tokenProb(OnnxTensor logits, int seqPos, int tokenId) {
        FloatBuffer fb = logits.getFloatBuffer();
        TensorInfo info = (TensorInfo) logits.getInfo();
        long[] shape = info.getShape();
        int vocab = CyrWhisperTokenizer.VOCAB_SIZE;
        if (shape != null && shape.length > 0 && shape[shape.length - 1] > 0) {
            vocab = (int) shape[shape.length - 1];
        }
        int offset = Math.max(0, seqPos) * vocab;
        int limit = Math.min(vocab, fb.limit() - offset);
        if (tokenId < 0 || tokenId >= limit) return 0f;
        float max = -Float.MAX_VALUE;
        for (int i = 0; i < limit; i++) {
            float v = fb.get(offset + i);
            if (v > max) max = v;
        }
        double sum = 0;
        for (int i = 0; i < limit; i++) sum += Math.exp(fb.get(offset + i) - max);
        if (sum <= 0) return 0f;
        return (float) (Math.exp(fb.get(offset + tokenId) - max) / sum);
    }

    private static boolean isLoop(List<Integer> recent) {
        int n = recent.size();
        // 4.0.81：修复原实现把后缀和自身比较、永远判不出循环的 bug；现在比较最后 4 个连续相同 token 块
        for (int len = 1; len <= 8; len++) {
            if (n < len * 4) continue;
            boolean ok = true;
            outer:
            for (int j = 0; j < len * 3; j++) {
                if (!recent.get(n - 1 - j).equals(recent.get(n - 1 - j - len))) {
                    ok = false;
                    break outer;
                }
            }
            if (ok) return true;
        }
        return false;
    }

    static String cleanText(String s) {
        if (s == null) return "";
        String t = s.replace('\u0000', ' ').replace('\n', ' ').replace('\r', ' ').trim();
        while (t.contains("  ")) t = t.replace("  ", " ");
        t = t.replace("♪", "").trim();
        return t;
    }

    private static boolean isHallucination(String line) {
        if (line == null) return true;
        String low = line.toLowerCase(java.util.Locale.ROOT);
        for (String h : HALLUCINATIONS) {
            if (low.contains(h.toLowerCase(java.util.Locale.ROOT))) return true;
        }
        // 只有标点/符号
        boolean any = false;
        for (int i = 0; i < line.length(); i++) {
            char c = line.charAt(i);
            if (Character.isLetterOrDigit(c) || c >= 0x4e00) {
                any = true;
                break;
            }
        }
        if (!any) return true;
        // 4.0.78：歌名元数据/制作名单幻觉（“作词:xxx 作曲:xxx 编曲:xxx”反复刷屏，不是歌词）
        String compact = line.replace(" ", "").replace("\u3000", "");
        if (compact.length() <= 80) {
            int creditHits = 0;
            String[] creditKeys = {"作词", "作曲", "编曲", "制作人", "录音", "混音", "母带", "出品", "发行", "监制", "填词", "谱曲", "原唱", "演唱"};
            for (String k : creditKeys) if (compact.contains(k)) creditHits++;
            if (creditHits >= 1 && (compact.contains(":") || compact.contains("："))) return true;
            if (compact.startsWith("词:") || compact.startsWith("曲:") || compact.startsWith("词：") || compact.startsWith("曲：")) return true;
            // 整行大量重复同一短语（如 “作曲:李宗杰” 重复）或超短无意义循环
            if (creditHits >= 2) return true;
        }
        return false;
    }

    private static List<CyrLyricFxLyrics.Line> normalizeLines(List<CyrLyricFxLyrics.Line> raw) {
        List<CyrLyricFxLyrics.Line> out = new ArrayList<>();
        for (CyrLyricFxLyrics.Line l : raw) {
            if (l == null || isHallucination(l.text)) continue;
            long at = Math.max(0L, l.atMs);
            String text = l.text.trim();
            // 连续重复超过 3 次的幻觉行去掉
            int repeat = 0;
            for (int i = out.size() - 1; i >= 0 && repeat < 4; i--) {
                if (out.get(i).text.equals(text)) repeat++;
                else break;
            }
            if (repeat >= 3) continue;
            // 倒序时间戳纠正
            if (!out.isEmpty() && at < out.get(out.size() - 1).atMs) {
                at = out.get(out.size() - 1).atMs + 20L;
            }
            out.add(new CyrLyricFxLyrics.Line(at, text));
        }
        // 4.0.81：折叠连续重复 3 次以上的整句/整块（含带时间戳的重复段），避免“同一句歌词刷屏”
        out = collapseRepeatingTail(out);
        // 仅当一段异常长（>60 字）且存在下一段时间轴时，才按标点拆分；普通句子保留 Whisper 原始时间戳
        List<CyrLyricFxLyrics.Line> split = new ArrayList<>();
        for (int i = 0; i < out.size(); i++) {
            CyrLyricFxLyrics.Line l = out.get(i);
            if (l.text.length() <= 60 || i + 1 >= out.size()) {
                split.add(l);
                continue;
            }
            long nextAt = out.get(i + 1).atMs;
            if (nextAt - l.atMs < 1200L) {
                split.add(l);
                continue;
            }
            List<String> parts = splitText(l.text, 24);
            if (parts.size() <= 1) {
                split.add(l);
                continue;
            }
            long span = nextAt - l.atMs;
            long t = l.atMs;
            int total = 0;
            for (String p : parts) total += Math.max(1, p.length());
            for (String p : parts) {
                split.add(new CyrLyricFxLyrics.Line(t, p));
                t += Math.max(500L, span * Math.max(1, p.length()) / Math.max(1, total));
            }
        }
        return split;
    }

    /** 4.0.81：若尾部连续出现 3 次以上相同的 1~4 行块，只保留第一块，避免重复幻觉刷屏。 */
    private static List<CyrLyricFxLyrics.Line> collapseRepeatingTail(List<CyrLyricFxLyrics.Line> in) {
        if (in == null || in.size() < 3) return in;
        List<CyrLyricFxLyrics.Line> out = new ArrayList<>(in);
        boolean changed = true;
        while (changed && out.size() >= 3) {
            changed = false;
            int n = out.size();
            for (int p = 1; p <= 4 && p * 3 <= n; p++) {
                boolean ok = true;
                outer:
                for (int k = 1; k <= 2; k++) {
                    for (int j = 0; j < p; j++) {
                        String a = out.get(n - 1 - j).text;
                        String b = out.get(n - 1 - j - k * p).text;
                        if (!a.equals(b)) { ok = false; break outer; }
                    }
                }
                if (ok) {
                    for (int j = 0; j < p; j++) out.remove(out.size() - 1);
                    changed = true;
                    break;
                }
            }
        }
        return out;
    }

    private static List<CyrLyricFxLyrics.Line> splitPlainText(String text, long startMs, long spanMs) {
        List<String> parts = splitText(text, 18);
        List<CyrLyricFxLyrics.Line> out = new ArrayList<>();
        if (parts.isEmpty()) return out;
        int total = 0;
        for (String p : parts) total += Math.max(1, p.length());
        long t = startMs;
        for (String p : parts) {
            out.add(new CyrLyricFxLyrics.Line(t, p));
            t += spanMs * Math.max(1, p.length()) / Math.max(1, total);
        }
        return out;
    }

    private static List<String> splitText(String text, int maxLen) {
        List<String> parts = new ArrayList<>();
        StringBuilder cur = new StringBuilder();
        for (int i = 0; i < text.length(); i++) {
            char c = text.charAt(i);
            cur.append(c);
            boolean punct = "，。！？!?；;,.、\n".indexOf(c) >= 0;
            if ((punct && cur.length() >= 4) || cur.length() >= maxLen) {
                String p = cleanText(cur.toString());
                if (p.length() > 0) parts.add(p);
                cur.setLength(0);
            }
        }
        String p = cleanText(cur.toString());
        if (p.length() > 0) parts.add(p);
        return parts;
    }

    @Override public void close() {
        try { encoder.close(); } catch (Throwable ignored) { }
        try { decoder.close(); } catch (Throwable ignored) { }
        try { decoderPast.close(); } catch (Throwable ignored) { }
    }
}
