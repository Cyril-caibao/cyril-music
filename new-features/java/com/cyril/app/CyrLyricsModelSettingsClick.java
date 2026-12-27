package com.cyril.app;

import android.app.AlertDialog;
import android.content.Context;
import android.content.SharedPreferences;
import android.os.Handler;
import android.os.Looper;
import android.text.TextUtils;
import android.util.TypedValue;
import android.view.Gravity;
import android.view.View;
import android.view.ViewGroup;
import android.widget.Button;
import android.widget.LinearLayout;
import android.widget.ProgressBar;
import android.widget.RadioButton;
import android.widget.RadioGroup;
import android.widget.ScrollView;
import android.widget.Switch;
import android.widget.TextView;
import android.widget.Toast;

import kotlin.Unit;
import kotlin.jvm.functions.Function0;

/**
 * 4.0.74：设置页「离线歌词识别模型」入口。
 * 可分别下载中文模型 / 英文模型，并选择 tiny / base / small 量级；下载完成后自动在后台解析全部歌曲
 * （按歌名+歌手自动去重），生成歌词只存私有目录用于触发特效，不写入音乐文件。
 */
public final class CyrLyricsModelSettingsClick implements Function0<Unit> {
    private static int dp(Context c, float v) {
        return Math.round(v * c.getResources().getDisplayMetrics().density);
    }

    private static String readySummary(Context c, int lang) {
        StringBuilder sb = new StringBuilder();
        for (int s = 0; s < CyrWhisperModel.SIZE_KEYS.length; s++) {
            if (CyrWhisperModel.isReady(c, lang, s)) {
                if (sb.length() > 0) sb.append("/");
                sb.append(CyrWhisperModel.SIZE_KEYS[s]);
            }
        }
        return sb.length() > 0 ? "（已下载：" + sb + "）" : "（未下载）";
    }

    private static final int MAX_JOB_ROWS = 50;

    /** 4.0.76：设置页逐曲解析进度列表（最多同时显示 50 行，活跃歌曲超出时自动翻页窗口）。 */
    private static final class JobListUi {
        private CyrLyricsAiEngine.Job[] ref;
        private int start = 0;
        private int count = 0;
        private int total = 0;
        private int[] rowIndex;
        private TextView[] rowState;
        private ProgressBar[] rowBar;
        private String[] lastState = new String[0];
        private int[] lastProg = new int[0];
        private String lastHeader = "";

        private static String jobStatus(CyrLyricsAiEngine.Job j) {
            if (j == null) return "";
            switch (j.state) {
                case CyrLyricsAiEngine.Job.WAIT: return "等待中";
                case CyrLyricsAiEngine.Job.DECODE: return "解码音频…";
                case CyrLyricsAiEngine.Job.TRANSCRIBE: return "识别歌词 " + Math.max(0, Math.min(100, j.progress)) + "%";
                case CyrLyricsAiEngine.Job.SAVE: return "写入歌词…";
                case CyrLyricsAiEngine.Job.DONE: return "完成";
                case CyrLyricsAiEngine.Job.EMPTY: return "纯音乐/无歌词";
                case CyrLyricsAiEngine.Job.FAIL: {
                    String e = j.error == null ? "" : j.error.trim();
                    if (e.length() > 10) e = e.substring(0, 10) + "…";
                    return e.length() > 0 ? "失败：" + e : "失败";
                }
                default: return "";
            }
        }

        private static int stateColor(int st) {
            if (st == CyrLyricsAiEngine.Job.DONE) return 0xFF7FE08A;
            if (st == CyrLyricsAiEngine.Job.EMPTY) return 0xFFA8A8A8;
            if (st == CyrLyricsAiEngine.Job.FAIL) return 0xFFFF7A7A;
            if (st == CyrLyricsAiEngine.Job.WAIT) return 0xFF9A9A9A;
            return 0xFFBFE8FF;
        }

        void refresh(Context c, LinearLayout box, TextView header) {
            CyrLyricsAiEngine.Job[] arr = CyrLyricsAiEngine.jobs;
            int totalJ = arr == null ? 0 : arr.length;
            if (totalJ == 0) {
                if (ref != null || total != 0 || box.getChildCount() > 0) {
                    ref = null; total = 0; start = 0; count = 0;
                    box.removeAllViews();
                    lastHeader = "";
                }
                // 4.0.82：模型加载 / 扫描曲库阶段还没有 Job 行时，也显示阶段标题与进度，避免只剩“0/0”没有任何进度条
                if (CyrLyricsAiEngine.running) {
                    String h;
                    if (CyrLyricsAiEngine.loadingModel) {
                        h = "正在加载歌词模型 " + Math.max(0, CyrLyricsAiEngine.loadDone) + "/"
                                + Math.max(1, CyrLyricsAiEngine.loadTotal)
                                + (CyrLyricsAiEngine.loadStage == null || CyrLyricsAiEngine.loadStage.length() == 0
                                ? "" : "：" + CyrLyricsAiEngine.loadStage)
                                + (CyrLyricsAiEngine.restartScanRequested ? "（已收到重扫请求，加载完立即开始）" : "");
                    } else if (CyrLyricsAiEngine.restartScanRequested) {
                        h = "已收到重新解析请求：" + (CyrLyricsAiEngine.lastSummary == null ? "" : CyrLyricsAiEngine.lastSummary);
                    } else {
                        h = "模型已就绪，正在扫描曲库并整理待解析歌曲…";
                    }
                    header.setVisibility(View.VISIBLE);
                    if (!h.equals(lastHeader)) { lastHeader = h; header.setText(h); }
                } else {
                    header.setVisibility(View.GONE);
                    header.setText("");
                    lastHeader = "";
                }
                return;
            }
            header.setVisibility(View.VISIBLE);
            int firstActive = -1;
            for (int i = 0; i < totalJ; i++) {
                CyrLyricsAiEngine.Job j = arr[i];
                if (j != null && j.state <= CyrLyricsAiEngine.Job.SAVE) { firstActive = i; break; }
            }
            boolean needRebuild = false;
            if (ref != arr || total != totalJ) {
                ref = arr; total = totalJ; start = 0;
                needRebuild = true;
                if (firstActive >= 0) {
                    int activeIdx = arr[firstActive] != null ? arr[firstActive].index : firstActive;
                    if (activeIdx >= MAX_JOB_ROWS - 2) start = Math.max(0, ((activeIdx - 10) / 10) * 10);
                }
            } else if (firstActive >= 0) {
                int activeIdx = arr[firstActive] != null ? arr[firstActive].index : firstActive;
                if (activeIdx >= start + count - 2) {
                    start = Math.max(0, ((activeIdx - 10) / 10) * 10);
                    needRebuild = true;
                }
            }
            int c2 = Math.min(MAX_JOB_ROWS, Math.max(0, totalJ - start));
            if (needRebuild || count != c2) rebuild(c, box, arr, start, c2);
            update(arr);
            String h = "逐曲进度（显示第 " + (start + 1) + "–" + (start + Math.max(0, count)) + " 首 / 共 " + totalJ + " 首";
            if (CyrLyricsAiEngine.running) {
                h += "，" + Math.max(1, CyrLyricsAiEngine.songsAtOnce) + " 首并行 · 每首 "
                        + Math.max(1, CyrLyricsAiEngine.perSongThreads) + " 线程 · 同时推理 ≤"
                        + Math.max(1, CyrLyricsAiEngine.maxInferWindows) + " 窗口";
            }
            h += "）";
            if (!h.equals(lastHeader)) { lastHeader = h; header.setText(h); }
        }

        private void rebuild(Context c, LinearLayout box, CyrLyricsAiEngine.Job[] arr, int st, int n) {
            box.removeAllViews();
            start = st; count = n;
            rowIndex = new int[n];
            rowState = new TextView[n];
            rowBar = new ProgressBar[n];
            lastState = new String[n];
            lastProg = new int[n];
            int d = Math.max(1, Math.round(c.getResources().getDisplayMetrics().density));
            for (int r = 0; r < n; r++) {
                int idx = st + r;
                CyrLyricsAiEngine.Job j = arr[idx];
                rowIndex[r] = idx;
                LinearLayout item = new LinearLayout(c);
                item.setOrientation(LinearLayout.VERTICAL);
                item.setPadding(0, d, 0, d * 5);

                LinearLayout top = new LinearLayout(c);
                top.setOrientation(LinearLayout.HORIZONTAL);
                TextView tvTitle = new TextView(c);
                tvTitle.setTextSize(TypedValue.COMPLEX_UNIT_SP, 12.5f);
                tvTitle.setTextColor(0xFFE6E6E6);
                tvTitle.setSingleLine(true);
                tvTitle.setEllipsize(TextUtils.TruncateAt.END);
                String label = (j != null ? (j.index + 1) : (idx + 1)) + ". " + (j == null ? "" : j.title);
                tvTitle.setText(label);
                LinearLayout.LayoutParams tlp = new LinearLayout.LayoutParams(0,
                        ViewGroup.LayoutParams.WRAP_CONTENT, 1f);
                top.addView(tvTitle, tlp);

                TextView tvState = new TextView(c);
                tvState.setTextSize(TypedValue.COMPLEX_UNIT_SP, 11.5f);
                tvState.setSingleLine(true);
                tvState.setGravity(Gravity.END);
                tvState.setPadding(d * 8, 0, 0, 0);
                top.addView(tvState, new LinearLayout.LayoutParams(
                        ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT));
                item.addView(top, new LinearLayout.LayoutParams(
                        ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT));

                ProgressBar bar = new ProgressBar(c, null, android.R.attr.progressBarStyleHorizontal);
                bar.setMax(100);
                bar.setProgress(0);
                LinearLayout.LayoutParams blp = new LinearLayout.LayoutParams(
                        ViewGroup.LayoutParams.MATCH_PARENT, Math.max(4, d * 5));
                blp.topMargin = d * 2;
                item.addView(bar, blp);

                box.addView(item, new LinearLayout.LayoutParams(
                        ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT));
                rowState[r] = tvState;
                rowBar[r] = bar;
                lastProg[r] = -1;
            }
        }

        private void update(CyrLyricsAiEngine.Job[] arr) {
            if (rowIndex == null) return;
            for (int r = 0; r < rowIndex.length; r++) {
                int idx = rowIndex[r];
                if (idx < 0 || idx >= arr.length) continue;
                CyrLyricsAiEngine.Job j = arr[idx];
                if (j == null) continue;
                String st = jobStatus(j);
                if (!st.equals(lastState[r])) {
                    lastState[r] = st;
                    if (rowState[r] != null) {
                        rowState[r].setText(st);
                        rowState[r].setTextColor(stateColor(j.state));
                    }
                }
                int p = Math.max(0, Math.min(100, j.state == CyrLyricsAiEngine.Job.WAIT ? 0 : j.progress));
                if (p != lastProg[r]) {
                    lastProg[r] = p;
                    if (rowBar[r] != null) rowBar[r].setProgress(p);
                }
            }
        }
    }

    @Override public Unit invoke() {
        final Context ctx = CyrActivityRef.context();
        if (ctx == null) return Unit.INSTANCE;
        try {
            final int[] sel = new int[]{0, 0};
            final Handler main = new Handler(Looper.getMainLooper());

            LinearLayout root = new LinearLayout(ctx);
            root.setOrientation(LinearLayout.VERTICAL);
            int padH = dp(ctx, 22), padV = dp(ctx, 4);
            root.setPadding(padH, padV, padH, padV);

            TextView intro = new TextView(ctx);
            intro.setText("离线下载 Whisper 歌词识别模型（不依赖网络即可转写）。4.0.79 起只保留唯一且最好的 small 多语言模型（约 392MB，12 层），不再提供 tiny / base 小档位，中英文歌曲共用同一份权重，按歌名自动选择中文/英文解码语言。4.0.82 增加模型加载阶段进度条（编码器/主解码器/缓存解码器 3 线程并行加载，1/3→3/3），加载中点击「重新解析全部歌曲」会立即提示并复用已加载的模型，不会重复从头加载；最近加载过的模型在内存缓存 3 分钟，再次重扫无需等待加载。4.0.81 恢复多线程：2 首歌并行 × 每首最多 3 个分段线程，并按物理内存给同时推理的 30 秒窗口设硬上限（12GB+ 最多 4 个、8GB 最多 3 个、6GB 最多 2 个、更小 1 个），兼顾速度与防 OOM 闪退；同时恢复 ONNX CPU 内存池/内存复用、并行加载 3 个模型会话，并修正时间戳规则与 no_speech 误跳过，速度和歌词准确度大幅提升。旧歌词保留到逐曲覆盖完成，解析中途退出或崩溃也不会丢失已解析过的歌词。支持 mp3 / flac / m4a / wav 以及本应用的 CYL / CYR 文件，按“歌名+歌手”自动去重；生成的歌词只保存在 App 私有目录，不会写入音乐文件。可在上方开关控制播放页是否回退显示 AI 歌词；需要时可在歌曲标签页点「导出 LRC」导出到 Download/CyrilMusic；4.0.85 起可在同一标签页点「编辑 AI 词」直接修改该歌曲的私有 AI 歌词（保存后播放页和特效立即生效，不会被自动重扫覆盖）；App 切到后台会自动暂停歌词解析并释放模型内存，回到前台自动继续，并进一步收紧同时推理窗口避免 OOM 闪退。4.0.86 新增「启用 AI 歌词识别」总开关（关闭后立即停止后台解析并释放模型内存，且不再在播放页/特效读取 AI 歌词），并修复 4.0.85 在 AI 歌词回退时可能触发的 CoroutinesInternalError 闪退。");
            intro.setTextSize(TypedValue.COMPLEX_UNIT_SP, 13.2f);
            intro.setTextColor(0xFFD9D9D9);
            intro.setLineSpacing(dp(ctx, 3), 1f);
            root.addView(intro, new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT));

            // 4.0.86：AI 歌词识别总开关（关闭后不自动扫描/单曲解析、不读取私有 AI 歌词，立即停止后台任务并释放模型内存）
            final Switch aiEnableSwitch = new Switch(ctx);
            aiEnableSwitch.setTextSize(TypedValue.COMPLEX_UNIT_SP, 13.2f);
            aiEnableSwitch.setTextColor(0xFFFFFFFF);
            aiEnableSwitch.setText("启用 AI 歌词识别（关闭后停止后台解析并释放模型内存）");
            aiEnableSwitch.setChecked(CyrLyricsAiStore.isAiEnabled(ctx));
            aiEnableSwitch.setOnCheckedChangeListener((buttonView, isChecked) -> {
                try {
                    CyrLyricsAiStore.setAiEnabled(ctx, isChecked);
                    CyrLyricsAiEngine.setEnabled(ctx, isChecked);
                    try { CyrLrcBridge.refreshPlayerLyricsForToggle(); } catch (Throwable ignored) { }
                    try { CyrLyricFxBus.invalidateAppLyrics(CyrLyricFxBus.songId(), CyrLyricFxBus.path()); } catch (Throwable ignored) { }
                    Toast.makeText(ctx, isChecked
                                    ? "已开启 AI 歌词识别（有可用模型时会自动继续后台解析）"
                                    : "已关闭 AI 歌词识别：后台解析已停止，模型内存已释放，播放页不再显示 AI 歌词",
                            Toast.LENGTH_LONG).show();
                } catch (Throwable ignored) { }
            });
            LinearLayout.LayoutParams aelp = new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
            aelp.topMargin = dp(ctx, 10);
            root.addView(aiEnableSwitch, aelp);

            // 4.0.77：播放页 AI 歌词开关（无普通歌词时回退显示私有 AI 歌词）
            final Switch showAiSwitch = new Switch(ctx);
            showAiSwitch.setTextSize(TypedValue.COMPLEX_UNIT_SP, 13.2f);
            showAiSwitch.setTextColor(0xFFFFFFFF);
            showAiSwitch.setText("在播放页显示 AI 解析歌词（无普通歌词时回退显示）");
            showAiSwitch.setChecked(CyrLyricsAiStore.isPlayerShowEnabled(ctx));
            showAiSwitch.setOnCheckedChangeListener((buttonView, isChecked) -> {
                try {
                    CyrLyricsAiStore.setPlayerShowEnabled(ctx, isChecked);
                    CyrLrcBridge.refreshPlayerLyricsForToggle();
                    Toast.makeText(ctx, isChecked ? "播放页将回退显示 AI 解析歌词" : "播放页不再回退显示 AI 解析歌词",
                            Toast.LENGTH_SHORT).show();
                } catch (Throwable ignored) { }
            });
            LinearLayout.LayoutParams swlp = new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
            swlp.topMargin = dp(ctx, 10);
            root.addView(showAiSwitch, swlp);

            TextView modelLabel = new TextView(ctx);
            modelLabel.setText("唯一歌词模型：Whisper small 多语言（约 392MB，12 层，最准）");
            modelLabel.setTextSize(TypedValue.COMPLEX_UNIT_SP, 14.5f);
            modelLabel.setTextColor(0xFFFFFFFF);
            LinearLayout.LayoutParams mlp = new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
            mlp.topMargin = dp(ctx, 12);
            root.addView(modelLabel, mlp);

            TextView sizeLabel = new TextView(ctx);
            sizeLabel.setText("中英文共用同一份 small 权重，不再显示 tiny / base 档位");
            sizeLabel.setTextSize(TypedValue.COMPLEX_UNIT_SP, 12.5f);
            sizeLabel.setTextColor(0xFFBFE8FF);
            LinearLayout.LayoutParams slp = new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
            slp.topMargin = dp(ctx, 4);
            root.addView(sizeLabel, slp);

            final TextView status = new TextView(ctx);
            status.setTextSize(TypedValue.COMPLEX_UNIT_SP, 13f);
            status.setTextColor(0xFFBFE8FF);
            status.setLineSpacing(dp(ctx, 3), 1f);
            LinearLayout.LayoutParams stlp = new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
            stlp.topMargin = dp(ctx, 12);
            root.addView(status, stlp);

            final ProgressBar progress = new ProgressBar(ctx, null, android.R.attr.progressBarStyleHorizontal);
            progress.setMax(100);
            progress.setProgress(0);
            LinearLayout.LayoutParams plp = new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, dp(ctx, 10));
            plp.topMargin = dp(ctx, 6);
            root.addView(progress, plp);

            final TextView jobsHeader = new TextView(ctx);
            jobsHeader.setTextSize(TypedValue.COMPLEX_UNIT_SP, 12.5f);
            jobsHeader.setTextColor(0xFFBFE8FF);
            jobsHeader.setVisibility(View.GONE);
            LinearLayout.LayoutParams jhlp = new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
            jhlp.topMargin = dp(ctx, 12);
            root.addView(jobsHeader, jhlp);

            final LinearLayout jobsBox = new LinearLayout(ctx);
            jobsBox.setOrientation(LinearLayout.VERTICAL);
            root.addView(jobsBox, new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT));

            final Button dlBtn = new Button(ctx);
            dlBtn.setAllCaps(false);
            dlBtn.setTextSize(TypedValue.COMPLEX_UNIT_SP, 15f);
            LinearLayout.LayoutParams blp = new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
            blp.topMargin = dp(ctx, 10);
            root.addView(dlBtn, blp);

            final Button rescanBtn = new Button(ctx);
            rescanBtn.setAllCaps(false);
            rescanBtn.setText("重新解析全部歌曲（用当前 small 模型覆盖旧歌词）");
            rescanBtn.setTextSize(TypedValue.COMPLEX_UNIT_SP, 14f);
            LinearLayout.LayoutParams rlp = new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
            rlp.topMargin = dp(ctx, 6);
            root.addView(rescanBtn, rlp);

            final TextView hint = new TextView(ctx);
            hint.setText("说明：\n• 4.0.79 起只有一个档位、一个模型：Whisper small 多语言（约 392MB，12 层，最准）。不再提供 tiny / base，旧版 tiny/base 模型和它们生成的旧歌词会在升级后自动清理，节省空间并避免低质量结果。\n• 4.0.80 修复：旧歌词/旧索引不再先清空——升级和「重新解析全部歌曲」都会保留旧歌词直到逐曲用 small 覆盖完成；解析中途崩溃/重启会从上次进度继续，不会让以前解析过的歌曲变成“暂无歌词”。\n• 4.0.82：修复模型加载阶段界面只显示“0/0”没有进度的问题——现在显示“正在加载歌词模型 1/3→3/3”确定进度条与逐会话阶段；加载中/解析中点「重新解析全部歌曲」立即在标题栏反馈，并在加载完成后复用已加载的引擎立即重扫（不再关闭重新加载）；正常解析完成后模型在内存缓存 3 分钟，再次重扫秒开。\n• 4.0.81 速度与准确度修复：恢复多线程（2 首并行 × 每首最多 3 线程），但用全局并发闸门把同时推理的 30 秒窗口限制为 1~4 个（按内存自适应），不再出现 6 个 small 窗口一起跑导致 OOM；恢复 4.0.80 为省内存关掉的 ONNX CPU 内存池/内存复用（实测每窗口从约 118 秒恢复到约 10 秒），3 个模型会话并行加载（本机实测加载约 8 秒降到约 4.6 秒）。\n• 4.0.81 歌词准确度修复：按 Whisper 官方规则强制输出成对时间戳（不再整段无时间轴、也不再把 30 秒均分成 1 秒一行）；移除会把带伴奏人声整段跳过的 no_speech>=0.62 判断（实测该阈值把 3 个正常演唱窗口直接跳过）；静音判断改为检查整个 30 秒窗口；修复循环重复检测 bug 并折叠重复句。用《American Town》对照官方 LRC 自测：英文词错率从旧规则 58.6% 降到 23.4%，时间轴 96.4% 落在 ±2 秒内。\n• 中英文歌曲共用同一份 small 权重，不再重复下载两份；后台仍按歌名语言自动选择中文/英文解码语言。\n• 4.0.78 新增：中文转写加简体歌词提示、制作名单幻觉过滤（4.0.81 起不再用 no_speech 误跳正常演唱窗口）。\n• 「重新解析全部歌曲」在后台解析进行中也可以点击：会先停止当前解析，再用 small 重新覆盖全部歌曲。\n• 支持 CYL / CYR 原生容器：需要时先在后台解到临时文件再识别，不修改原歌曲。\n• 生成的私有歌词会在同目录 .lrc → 全盘扫描 .lrc → 内嵌歌词都找不到时，根据上方开关决定是否在播放页显示和触发特效。\n• 首次解析在后台进行，可能较慢；可在任意页面继续播放音乐。");
            hint.setTextSize(TypedValue.COMPLEX_UNIT_SP, 12f);
            hint.setTextColor(0xFF9A9A9A);
            hint.setLineSpacing(dp(ctx, 2), 1f);
            LinearLayout.LayoutParams hlp = new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
            hlp.topMargin = dp(ctx, 10);
            root.addView(hint, hlp);

            ScrollView scroll = new ScrollView(ctx);
            scroll.setFillViewport(true);
            scroll.addView(root);

            AlertDialog.Builder b = new AlertDialog.Builder(ctx);
            b.setTitle("离线歌词识别模型");
            b.setView(scroll);
            b.setPositiveButton("完成", null);
            final AlertDialog dialog = b.create();

            final boolean[] showing = new boolean[]{true};
            final JobListUi jobUi = new JobListUi();
            final Runnable tick = new Runnable() {
                @Override public void run() {
                    if (!showing[0]) return;
                    try {
                        String st = CyrWhisperModel.statusText(ctx, 0, 0);
                        st += "\n\n后台解析：" + CyrLyricsAiEngine.statusText(ctx);
                        if (!CyrLyricsAiStore.isAiEnabled(ctx)) {
                            st = "AI 歌词识别总开关已关闭（模型文件保留，可随时重新开启）。\n\n" + st;
                        }
                        status.setText(st);
                        if (CyrWhisperModel.downloading) {
                            progress.setIndeterminate(false);
                            progress.setMax(100);
                            progress.setProgress(CyrWhisperModel.progressPercent(ctx, 0, 0));
                        } else if (CyrLyricsAiEngine.running) {
                            if (CyrLyricsAiEngine.loadingModel) {
                                // 4.0.82：模型并行加载阶段用确定进度条（0/3 → 3/3，至少 5% 可见）
                                progress.setIndeterminate(false);
                                progress.setMax(100);
                                int lp = 100 * Math.max(0, CyrLyricsAiEngine.loadDone) / Math.max(1, CyrLyricsAiEngine.loadTotal);
                                progress.setProgress(Math.max(5, Math.min(100, lp)));
                            } else if (CyrLyricsAiEngine.total > 0) {
                                progress.setIndeterminate(false);
                                progress.setMax(Math.max(1, CyrLyricsAiEngine.total));
                                progress.setProgress(Math.min(CyrLyricsAiEngine.done, CyrLyricsAiEngine.total));
                            } else {
                                progress.setIndeterminate(true);
                            }
                        } else {
                            progress.setIndeterminate(false);
                            progress.setMax(100);
                            progress.setProgress(CyrWhisperModel.progressPercent(ctx, 0, 0));
                        }
                        jobUi.refresh(ctx, jobsBox, jobsHeader);
                        boolean aiOn = CyrLyricsAiStore.isAiEnabled(ctx);
                        showAiSwitch.setEnabled(aiOn);
                        showAiSwitch.setAlpha(aiOn ? 1f : 0.45f);
                        boolean ready = CyrWhisperModel.isReady(ctx, 0, 0);
                        if (!aiOn) {
                            dlBtn.setEnabled(false);
                            dlBtn.setText("AI 歌词识别已关闭（打开上方总开关后可下载/解析）");
                        } else if (CyrWhisperModel.downloading) {
                            dlBtn.setEnabled(false);
                            dlBtn.setText("正在下载最好歌词模型…（关闭弹窗不会中断下载）");
                        } else if (ready) {
                            dlBtn.setEnabled(false);
                            dlBtn.setText("最好歌词模型已下载 ✓（下载完成会自动后台解析）");
                        } else {
                            dlBtn.setEnabled(true);
                            dlBtn.setText("下载最好歌词模型（Whisper small · 约 392MB）");
                        }
                        // 4.0.80：解析进行中也允许点按（会协作式停止当前任务后重跑），不再灰掉导致看起来“点不动”
                        rescanBtn.setEnabled(aiOn && !CyrWhisperModel.downloading && CyrWhisperModel.hasAnyReady(ctx));
                        rescanBtn.setText(!aiOn
                                ? "重新解析全部歌曲（请先打开 AI 歌词识别总开关）"
                                : (CyrLyricsAiEngine.running
                                ? "重新解析全部歌曲（解析中，点击将停止当前解析并重跑）"
                                : "重新解析全部歌曲（用当前 small 模型覆盖旧歌词）"));
                        if (CyrLyricsAiEngine.running) {
                            rescanBtn.setTextColor(0xFFFFD27A);
                        } else {
                            rescanBtn.setTextColor(0xFFFFFFFF);
                        }
                    } catch (Throwable ignored) { }
                    main.postDelayed(this, 500L);
                }
            };

            dlBtn.setOnClickListener(v -> {
                try {
                    CyrWhisperModel.startDownload(ctx, 0, 0);
                    Toast.makeText(ctx, "开始下载最好歌词模型（Whisper small · 约 392MB），完成后自动后台解析歌曲", Toast.LENGTH_LONG).show();
                    main.removeCallbacks(tick);
                    main.post(tick);
                } catch (Throwable t) {
                    Toast.makeText(ctx, "启动下载失败", Toast.LENGTH_SHORT).show();
                }
            });
            rescanBtn.setOnClickListener(v -> {
                try {
                    if (CyrWhisperModel.downloading) {
                        Toast.makeText(ctx, "请先等待模型下载完成", Toast.LENGTH_SHORT).show();
                        return;
                    }
                    if (!CyrWhisperModel.hasAnyReady(ctx)) {
                        Toast.makeText(ctx, "请先下载最好歌词模型（Whisper small）", Toast.LENGTH_SHORT).show();
                        return;
                    }
                    String res = CyrLyricsAiEngine.rescan(ctx);
                    Toast.makeText(ctx, res, Toast.LENGTH_LONG).show();
                    main.removeCallbacks(tick);
                    main.post(tick);
                } catch (Throwable t) {
                    Toast.makeText(ctx, "启动重新解析失败", Toast.LENGTH_SHORT).show();
                }
            });
            dialog.setOnDismissListener(d -> {
                showing[0] = false;
                main.removeCallbacks(tick);
            });

            // 打开设置时若总开关开启且模型已就绪则确保后台解析已启动（通常是上次下载后已启动/已完成）
            if (CyrLyricsAiStore.isAiEnabled(ctx) && CyrWhisperModel.hasAnyReady(ctx)) {
                CyrLyricsAiEngine.ensureStarted(ctx);
            }
            dialog.show();
            main.post(tick);
        } catch (Throwable t) {
            Toast.makeText(ctx, "无法打开离线歌词模型设置", Toast.LENGTH_SHORT).show();
        }
        return Unit.INSTANCE;
    }
}
