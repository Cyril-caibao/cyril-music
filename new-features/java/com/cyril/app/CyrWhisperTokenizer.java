package com.cyril.app;

import org.json.JSONArray;
import org.json.JSONObject;

import java.io.ByteArrayOutputStream;
import java.io.File;
import java.io.FileInputStream;
import java.nio.charset.StandardCharsets;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.Iterator;
import java.util.List;
import java.util.Map;

/** Whisper byte-level BPE tokenizer（从 tokenizer.json 读取词表，只用于解码转写结果）。 */
public final class CyrWhisperTokenizer {
    public static final int VOCAB_SIZE = 51865;
    public static final int END_OF_TEXT = 50257;
    public static final int START_OF_TRANSCRIPT = 50258;
    public static final int LANG_FIRST = 50259;
    public static final int LANG_LAST = 50357;
    public static final int DEFAULT_LANG_ZH = 50260;

    private final String[] idToToken = new String[VOCAB_SIZE];
    private final Map<Character, Byte> charToByte = new HashMap<>();
    public int transcribeId = 50359;
    public static final int START_OF_PREV = 50361;
    public static final int NO_SPEECH_ID = 50362;
    public int noTimestampsId = 50363;
    public int timestampStartId = 50364;
    public int timestampEndId = 51864;

    public CyrWhisperTokenizer(File jsonFile) throws Exception {
        byte[] raw;
        FileInputStream fis = new FileInputStream(jsonFile);
        try {
            ByteArrayOutputStream bos = new ByteArrayOutputStream();
            byte[] buf = new byte[8192];
            int n;
            while ((n = fis.read(buf)) > 0) bos.write(buf, 0, n);
            raw = bos.toByteArray();
        } finally {
            try { fis.close(); } catch (Exception ignored) { }
        }
        JSONObject root = new JSONObject(new String(raw, StandardCharsets.UTF_8));
        JSONObject vocab = root.getJSONObject("model").getJSONObject("vocab");
        Iterator<String> it = vocab.keys();
        while (it.hasNext()) {
            String tok = it.next();
            int id = vocab.getInt(tok);
            if (id >= 0 && id < VOCAB_SIZE) idToToken[id] = tok;
        }
        JSONArray added = root.optJSONArray("added_tokens");
        if (added != null) {
            for (int i = 0; i < added.length(); i++) {
                JSONObject o = added.getJSONObject(i);
                int id = o.optInt("id", -1);
                String c = o.optString("content", "");
                if (id >= 0 && id < VOCAB_SIZE) idToToken[id] = c;
                if ("<|transcribe|>".equals(c)) transcribeId = id;
                else if ("<|notimestamps|>".equals(c)) noTimestampsId = id;
                else if ("<|0.00|>".equals(c)) timestampStartId = id;
                else if ("<|30.00|>".equals(c)) timestampEndId = id;
            }
        }
        buildByteMap();
    }

    private void buildByteMap() {
        boolean[] used = new boolean[256];
        int[] range1a = {33, 126}, range1b = {161, 172}, range1c = {174, 255};
        List<Integer> bs = new ArrayList<>();
        addRange(bs, used, range1a[0], range1a[1]);
        addRange(bs, used, range1b[0], range1b[1]);
        addRange(bs, used, range1c[0], range1c[1]);
        List<Integer> cs = new ArrayList<>(bs);
        int n = 0;
        for (int b = 0; b < 256; b++) {
            if (!used[b]) {
                bs.add(b);
                cs.add(256 + n);
                n++;
            }
        }
        for (int i = 0; i < bs.size(); i++) {
            charToByte.put((char) (int) cs.get(i), (byte) (int) bs.get(i));
        }
    }

    private static void addRange(List<Integer> list, boolean[] used, int a, int b) {
        for (int i = a; i <= b; i++) {
            used[i] = true;
            list.add(i);
        }
    }

    public String token(int id) {
        if (id < 0 || id >= VOCAB_SIZE) return null;
        return idToToken[id];
    }

    public boolean isTimestamp(int id) {
        return id >= timestampStartId && id <= timestampEndId;
    }

    public boolean isLanguageId(int id) {
        return id >= LANG_FIRST && id <= LANG_LAST;
    }

    /** 把 token 序列的字节流解码为 UTF-8 文本；遇到特殊 token 直接跳过。 */
    public String decodeIds(List<Integer> ids) {
        ByteArrayOutputStream bytes = new ByteArrayOutputStream();
        for (int id : ids) appendTokenBytes(id, bytes);
        return new String(bytes.toByteArray(), StandardCharsets.UTF_8);
    }

    public void appendTokenBytes(int id, ByteArrayOutputStream out) {
        if (id < 0 || id > END_OF_TEXT) return;
        String tok = idToToken[id];
        if (tok == null || tok.isEmpty()) return;
        for (int i = 0; i < tok.length(); i++) {
            char c = tok.charAt(i);
            Byte b = charToByte.get(c);
            if (b != null) {
                out.write(b & 0xFF);
            } else {
                byte[] u = String.valueOf(c).getBytes(StandardCharsets.UTF_8);
                out.write(u, 0, u.length);
            }
        }
    }
}
