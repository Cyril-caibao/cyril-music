package com.cyril.app;

import java.io.File;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.RandomAccessFile;
import java.nio.ByteBuffer;
import java.nio.ByteOrder;

/** 最小 16bit PCM WAV 读写。 */
final class Wav {

    short[] pcm;
    int rate = 44100;
    int channels = 2;

    static Wav read(File f) throws IOException {
        byte[] all = new byte[(int) f.length()];
        try (RandomAccessFile r = new RandomAccessFile(f, "r")) {
            r.readFully(all);
        }
        if (all.length < 44 || all[0] != 'R' || all[1] != 'I' || all[2] != 'F' || all[3] != 'F')
            throw new IOException("不是 WAV");
        int p = 12, ch = 0, rate = 0, bits = 16, dataOff = -1, dataLen = 0;
        while (p + 8 <= all.length) {
            String id = new String(all, p, 4, java.nio.charset.StandardCharsets.US_ASCII);
            int size = CyrFmt.le32(all, p + 4);
            int body = p + 8;
            if ("fmt ".equals(id)) {
                ch = CyrFmt.le16(all, body + 2);
                rate = CyrFmt.le32(all, body + 4);
                bits = CyrFmt.le16(all, body + 14);
            } else if ("data".equals(id)) {
                dataOff = body;
                dataLen = Math.min(size, all.length - body);
            }
            p = body + size + (size & 1);
        }
        if (dataOff < 0 || ch < 1) throw new IOException("WAV 缺少 data");
        if (bits != 16) throw new IOException("只支持 16bit，当前 " + bits);
        Wav w = new Wav();
        w.rate = rate;
        w.channels = ch;
        int n = dataLen / 2;
        w.pcm = new short[n];
        for (int i = 0; i < n; i++) w.pcm[i] = (short) CyrFmt.le16(all, dataOff + i * 2);
        return w;
    }

    static void write(File f, short[] pcm, int rate, int ch) throws IOException {
        int dataLen = pcm.length * 2;
        ByteBuffer b = ByteBuffer.allocate(44 + dataLen).order(ByteOrder.LITTLE_ENDIAN);
        b.put(new byte[]{'R', 'I', 'F', 'F'});
        b.putInt(36 + dataLen);
        b.put(new byte[]{'W', 'A', 'V', 'E', 'f', 'm', 't', ' '});
        b.putInt(16);
        b.putShort((short) 1);
        b.putShort((short) ch);
        b.putInt(rate);
        b.putInt(rate * ch * 2);
        b.putShort((short) (ch * 2));
        b.putShort((short) 16);
        b.put(new byte[]{'d', 'a', 't', 'a'});
        b.putInt(dataLen);
        for (short s : pcm) b.putShort(s);
        File dir = f.getParentFile();
        if (dir != null && !dir.exists()) dir.mkdirs();
        try (FileOutputStream o = new FileOutputStream(f)) {
            o.write(b.array());
        }
    }
}
