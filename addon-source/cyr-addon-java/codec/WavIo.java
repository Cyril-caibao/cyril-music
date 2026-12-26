package com.cyril.codec;

import java.io.ByteArrayOutputStream;
import java.io.IOException;
import java.io.InputStream;

/** 最小可用的 PCM WAV 读写（只支持 16bit PCM，单/双声道）。 */
public final class WavIo {
    public static final class Wav {
        public short[] pcm;
        public int sampleRate;
        public int channels;
        public int bits = 16;
        public double seconds() { return sampleRate > 0 ? (double) (pcm.length / channels) / sampleRate : 0; }
    }

    private WavIo() {}

    public static Wav read(InputStream in) throws IOException {
        byte[] all = readAll(in);
        return read(all);
    }

    public static Wav read(byte[] all) {
        if (all.length < 44) throw new IllegalArgumentException("不是有效的 WAV");
        if (all[0] != 'R' || all[1] != 'I' || all[2] != 'F' || all[3] != 'F')
            throw new IllegalArgumentException("不是 RIFF/WAV 文件");
        int pos = 12;
        int fmt = 0, ch = 0, rate = 0, bits = 16, dataOff = -1, dataLen = 0;
        while (pos + 8 <= all.length) {
            String id = new String(new byte[]{all[pos], all[pos + 1], all[pos + 2], all[pos + 3]});
            int size = le32(all, pos + 4);
            int body = pos + 8;
            if ("fmt ".equals(id)) {
                fmt = le16(all, body);
                ch = le16(all, body + 2);
                rate = le32(all, body + 4);
                bits = le16(all, body + 14);
            } else if ("data".equals(id)) {
                dataOff = body;
                dataLen = Math.min(size, all.length - body);
            }
            pos = body + size + (size & 1);
        }
        if (dataOff < 0 || ch < 1) throw new IllegalArgumentException("WAV 缺少 fmt/data 块");
        if (bits != 16) throw new IllegalArgumentException("只支持 16bit PCM，当前 " + bits + "bit" + (fmt == 3 ? "（浮点）" : ""));
        int samples = dataLen / 2;
        short[] pcm = new short[samples];
        for (int i = 0; i < samples; i++) pcm[i] = (short) le16(all, dataOff + i * 2);
        Wav w = new Wav();
        w.pcm = pcm;
        w.sampleRate = rate;
        w.channels = ch;
        w.bits = bits;
        return w;
    }

    public static byte[] write(short[] pcm, int sampleRate, int channels) {
        int dataLen = pcm.length * 2;
        ByteArrayOutputStream out = new ByteArrayOutputStream(dataLen + 44);
        writeAscii(out, "RIFF");
        write32(out, 36 + dataLen);
        writeAscii(out, "WAVE");
        writeAscii(out, "fmt ");
        write32(out, 16);
        write16(out, 1);
        write16(out, channels);
        write32(out, sampleRate);
        write32(out, sampleRate * channels * 2);
        write16(out, channels * 2);
        write16(out, 16);
        writeAscii(out, "data");
        write32(out, dataLen);
        for (short s : pcm) write16(out, s & 0xffff);
        return out.toByteArray();
    }

    static byte[] readAll(InputStream in) throws IOException {
        ByteArrayOutputStream out = new ByteArrayOutputStream();
        byte[] buf = new byte[65536];
        int n;
        while ((n = in.read(buf)) > 0) out.write(buf, 0, n);
        return out.toByteArray();
    }

    static int le16(byte[] b, int p) { return (b[p] & 0xff) | ((b[p + 1] & 0xff) << 8); }
    static int le32(byte[] b, int p) {
        return (b[p] & 0xff) | ((b[p + 1] & 0xff) << 8) | ((b[p + 2] & 0xff) << 16) | ((b[p + 3] & 0xff) << 24);
    }
    static void writeAscii(ByteArrayOutputStream o, String s) { for (int i = 0; i < s.length(); i++) o.write(s.charAt(i)); }
    static void write16(ByteArrayOutputStream o, int v) { o.write(v & 0xff); o.write((v >> 8) & 0xff); }
    static void write32(ByteArrayOutputStream o, int v) {
        o.write(v & 0xff); o.write((v >> 8) & 0xff); o.write((v >> 16) & 0xff); o.write((v >> 24) & 0xff);
    }
}
