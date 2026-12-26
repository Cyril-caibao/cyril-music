package com.cyril.codec;

public final class NeuralContainer {
    public static final byte[] MAGIC = {'C', 'Y', 'R', '1'};
    public static final int HEADER_BYTES = 48;
    public static final int VERSION = 2;
    public static final int FLAG_HIFI = 2;
    public static final int FLAG_RESIDUAL = 4;
    public static final int FLAG_GATED = 8;

    public static final class Header {
        public int version, flags, preset, sampleRate, channels;
        public int hop, codebooks, codebookSize;
        public int frameCount, pcmSamples, payloadLen, crc32, modelId;
        public float gain = 1f;
        public int resDelay;
        public boolean gated;
        public String mediaExt;
    }

    public static final class Parsed {
        public Header header;
        public int[] codes;
        public byte[] media;
        public int[] codesR;
        public byte[] residual;
        public float resGain = 1f;
    }

    public static Parsed read(byte[] all) { return null; }
}
