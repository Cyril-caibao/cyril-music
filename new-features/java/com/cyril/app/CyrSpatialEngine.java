package com.cyril.app;

import java.io.BufferedOutputStream;
import java.io.File;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.OutputStream;
import java.io.RandomAccessFile;
import java.util.ArrayDeque;
import java.util.ArrayList;
import java.util.List;
import java.util.concurrent.Callable;
import java.util.concurrent.ExecutionException;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;
import java.util.concurrent.Future;
import java.util.concurrent.ThreadFactory;

import java.util.Locale;

/**
 * CyrilMusic 对象式全景声 / 3D 声场离线渲染引擎（纯 Java，无 Android 依赖，可单独在 JVM 上测试）。
 *
 * 对象模型参考 Dolby Atmos / OAR / OBR / libspatialaudio 的 object-based 思路：
 * - 每个音频对象拥有独立的房间归一化坐标、增益、对象宽度（spread）及开关；
 * - 房间宽/深/高变化时自动换算各对象的米制坐标、方位角、仰角、距离与近/远场；
 * - 输出布局可选双耳 2.0、4.0、5.1、7.1、5.1.4、7.1.4，自动换算扬声器方向与声道数；
 * - 直达成像：双耳 ITD + ILD + 远耳低通；多声道使用带对象宽度扩散的球面余弦 panning；
 * - 空间声学：按房间尺寸 Sabine 估算 RT60，6 面墙一阶镜像源早期反射 + Schroeder/FDN 风格混响；
 * - 输出 16-bit 多声道 WAV，并在 RIFF 中写入 cyrOBJ 对象元数据块（普通播放器可忽略）。
 */
public final class CyrSpatialEngine {
    private CyrSpatialEngine() {
    }

    public static final int BLOCK = 2048;

    // ------------------------------------------------------------ 布局定义

    public static final class Layout {
        public final String id;
        public final String label;
        public final String shortLabel;
        public final int channels;
        public final String[] roles;
        public final float[] az;     // 方位角（度）：0=前，正=右，180/-180=后
        public final float[] el;     // 仰角（度）
        public final int lfeIndex;
        public final boolean binaural;
        public final int ambiOrder;  // >0 = AmbiX / ACN / SN3D 场景式输出阶数

        Layout(String id, String label, String shortLabel, String[] roles,
               float[] az, float[] el, int lfeIndex, boolean binaural, int ambiOrder) {
            this.id = id;
            this.label = label;
            this.shortLabel = shortLabel;
            this.roles = roles;
            this.channels = roles.length;
            this.az = az;
            this.el = el;
            this.lfeIndex = lfeIndex;
            this.binaural = binaural;
            this.ambiOrder = ambiOrder;
        }

        public boolean isAmbisonic() {
            return ambiOrder > 0;
        }
    }

    private static float[] deg(float... v) {
        return v;
    }

    private static float[] zeros(int n) {
        return new float[n];
    }

    public static final Layout LAYOUT_BINAURAL = new Layout(
            "binaural", "双耳 2.0（耳机）", "双耳 2.0",
            new String[]{"L", "R"}, deg(-30, 30), deg(0, 0), -1, true, 0);
    public static final Layout LAYOUT_40 = new Layout(
            "4.0", "4.0 四声道", "4.0",
            new String[]{"L", "R", "Ls", "Rs"},
            deg(-30, 30, -110, 110), deg(0, 0, 0, 0), -1, false, 0);
    public static final Layout LAYOUT_51 = new Layout(
            "5.1", "5.1 环绕", "5.1",
            new String[]{"L", "R", "C", "LFE", "Ls", "Rs"},
            deg(-30, 30, 0, 0, -110, 110), deg(0, 0, 0, 0, 0, 0), 3, false, 0);
    public static final Layout LAYOUT_71 = new Layout(
            "7.1", "7.1 环绕", "7.1",
            new String[]{"L", "R", "C", "LFE", "Ls", "Rs", "Lb", "Rb"},
            deg(-30, 30, 0, 0, -110, 110, -150, 150),
            deg(0, 0, 0, 0, 0, 0, 0, 0), 3, false, 0);
    public static final Layout LAYOUT_514 = new Layout(
            "5.1.4", "5.1.4 全景声", "5.1.4",
            new String[]{"L", "R", "C", "LFE", "Ls", "Rs", "TFL", "TFR", "TRL", "TRR"},
            deg(-30, 30, 0, 0, -110, 110, -45, 45, -135, 135),
            deg(0, 0, 0, 0, 0, 0, 45, 45, 45, 45), 3, false, 0);
    public static final Layout LAYOUT_714 = new Layout(
            "7.1.4", "7.1.4 全景声", "7.1.4",
            new String[]{"L", "R", "C", "LFE", "Ls", "Rs", "Lb", "Rb", "TFL", "TFR", "TRL", "TRR"},
            deg(-30, 30, 0, 0, -110, 110, -150, 150, -45, 45, -135, 135),
            deg(0, 0, 0, 0, 0, 0, 0, 0, 45, 45, 45, 45), 3, false, 0);
    public static final Layout LAYOUT_916 = new Layout(
            "9.1.6", "9.1.6 全景声（OAR / ROAR 扩展布局）", "9.1.6",
            new String[]{"L", "R", "C", "LFE", "Lw", "Rw", "Ls", "Rs", "Lb", "Rb",
                    "TFL", "TFR", "TRL", "TRR", "TSL", "TSR"},
            deg(-30, 30, 0, 0, -60, 60, -110, 110, -150, 150, -45, 45, -135, 135, -90, 90),
            deg(0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 45, 45, 45, 45, 45, 45), 3, false, 0);
    public static final Layout LAYOUT_AMB1 = new Layout(
            "ambix1", "AmbiX 1 阶场景（4 声道 · ACN / SN3D）", "AmbiX 1阶",
            new String[]{"W", "Y", "Z", "X"}, zeros(4), zeros(4), -1, false, 1);
    public static final Layout LAYOUT_AMB2 = new Layout(
            "ambix2", "AmbiX 2 阶场景（9 声道 · ACN / SN3D）", "AmbiX 2阶",
            new String[]{"W", "Y", "Z", "X", "V", "T", "R", "S", "U"},
            zeros(9), zeros(9), -1, false, 2);
    public static final Layout LAYOUT_AMB3 = new Layout(
            "ambix3", "AmbiX 3 阶场景（16 声道 · ACN / SN3D）", "AmbiX 3阶",
            new String[]{"W", "Y", "Z", "X", "V", "T", "R", "S", "U", "Q", "O", "M", "K", "L", "N", "P"},
            zeros(16), zeros(16), -1, false, 3);

    public static final Layout[] LAYOUTS = new Layout[]{
            LAYOUT_BINAURAL, LAYOUT_40, LAYOUT_51, LAYOUT_71, LAYOUT_514, LAYOUT_714,
            LAYOUT_916, LAYOUT_AMB1, LAYOUT_AMB2, LAYOUT_AMB3
    };

    public static Layout findLayout(String id) {
        if (id == null) return LAYOUT_514;
        for (Layout l : LAYOUTS) {
            if (l.id.equalsIgnoreCase(id)) return l;
        }
        return LAYOUT_514;
    }

    // ------------------------------------------------------------ 参数 / 对象

    public static final class Params {
        public float roomW = 6f;
        public float roomD = 5f;
        public float roomH = 3f;
        public Layout layout = LAYOUT_514;

        // 房间声学（SAF / SPARTA RoomSim / IEM RoomEncoder / Resonance Audio）
        public float reflections = 0.5f;   // 早期反射 0..1（0.5=原默认）
        public float reverb = 0.5f;        // 混响量 0..1
        public float rt60Scale = 1f;       // 0.5..1.8 倍率（0=自动以外的覆盖）
        public float distAtten = 0.5f;     // 距离衰减 0..1
        public float lfeCutoff = 120f;     // LFE 低通分频 Hz

        // 头追 / 听者朝向（OBR / OAR / ROAR / Resonance Audio 3DoF）
        public float listenerYaw = 0f;     // 正=向右转头（度）
        public float listenerPitch = 0f;   // 正=抬头（度）
        public float listenerRoll = 0f;    // 正=向右倾头（度）

        // 双耳配置（OBR BinauralFilterProfile / libmysofa HRTF 预设）
        public int binauralProfile = 0;    // 0=直达 Direct, 1=环境 Ambient, 2=混响 Reverberant
        public int hrtfPreset = 0;         // 0=KEMAR, 1=SADIE II, 2=宽声场 Diffuse

        // 并行分块渲染（4.0.47）
        public int threads = 0;            // 0=自动（CPU 核心数，最多 16）
        public float chunkSeconds = 1.0f;  // 分块时长 0.5..4.0 秒
        public int chunkMemoryMb = 40;     // 在途分块缓存上限（MB），防 OOM

        public Params() {
        }

        public Params(float roomW, float roomD, float roomH, Layout layout) {
            this.roomW = roomW;
            this.roomD = roomD;
            this.roomH = roomH;
            this.layout = layout != null ? layout : LAYOUT_514;
        }
    }

    /** 一个声音对象：音频数组 + 房间内归一化坐标 + 增益 + 对象宽度。 */
    public static final class ObjectDef {
        public String name = "对象";
        public float[] left;
        public float[] right;
        // 4.0.47：文件声道源（TrueHD / E-AC-3 JOC 多声道床按声道建对象时用，不把全部 float 通道塞进堆内存）
        public File sourceFile;
        public long sourceDataOffset;
        public int sourceChannels;
        public int sourceChannel = -1;     // >=0 时从 sourceFile 的该声道按分块流式读取
        public int sourceTotalFrames;
        public String sourceLabel;
        public int frames;
        public int offset;          // 相对混音起点的帧偏移
        public float nx = 0.5f;     // 0..1 对应房间左墙..右墙
        public float ny = 0.5f;     // 0..1 对应地面..天花板
        public float nz = 0.5f;     // 0..1 对应后墙..前墙
        public float gainDb = 0f;   // 对象增益
        public float spread = 0.25f;// 0..1 对象宽度 / 扩散（Spread / Size）
        public float divergence = 0f;// 0..1 对象发散（libspatialaudio ADM objectDivergence）
        public float occlusion = 0f; // 0..1 遮挡（Resonance Audio / Cavern 遮挡思路）
        public float nearField = 0f; // 0..1 近场低频增强（Resonance Audio near-field effect）
        public float zone = 0f;      // 0..1 区域排除（libspatialaudio zone exclusion）
        public boolean channelLock = false; // 声道锁定（libspatialaudio ChannelLock）
        public boolean enabled = true;
    }

    public static final class ObjInfo {
        public float x, y, z;       // 米（房间中心为 x/z 原点，y 从地面起算）
        public float dist;
        public float azDeg;
        public float elDeg;
        public float relDist;       // 0..1（相对房间中心到角落的距离）
        public String dirWord = "中部";
        public String rangeWord = "中场";
    }

    public static final class Wall {
        public final int delay;     // 采样
        public final float gain;    // 0..1
        public Wall(int delay, float gain) {
            this.delay = delay;
            this.gain = gain;
        }
    }

    public static final class RoomModel {
        public final float w, d, h;
        public final float rt60;
        public final float maxDist;
        public final Wall[] walls;
        public RoomModel(float w, float d, float h, float rt60, float maxDist, Wall[] walls) {
            this.w = w;
            this.d = d;
            this.h = h;
            this.rt60 = rt60;
            this.maxDist = maxDist;
            this.walls = walls;
        }
    }

    public static RoomModel roomModel(Params p) {
        float w = clamp(p.roomW, 1.5f, 60f);
        float d = clamp(p.roomD, 1.5f, 60f);
        float h = clamp(p.roomH, 1.5f, 20f);
        float vol = w * d * h;
        float surf = 2f * (w * d + w * h + d * h);
        float baseRt = clamp(0.16f * vol / (surf * 0.22f), 0.22f, 2.8f);
        float rt60 = clamp(baseRt * clamp(p.rt60Scale, 0.4f, 2.5f), 0.15f, 4.0f);
        float maxDist = 0.5f * (float) Math.sqrt(w * w + d * d + h * h);
        return new RoomModel(w, d, h, rt60, maxDist, null);
    }

    /** 自动换算对象在房间里的位置、远近、方位角与仰角。 */
    public static ObjInfo analyze(Params p, float nx, float ny, float nz) {
        float w = clamp(p.roomW, 1.5f, 60f);
        float d = clamp(p.roomD, 1.5f, 60f);
        float h = clamp(p.roomH, 1.5f, 20f);
        float cx = 0f, cy = h * 0.5f, cz = 0f;
        float x = (clamp(nx, 0f, 1f) - 0.5f) * w;
        float y = clamp(ny, 0f, 1f) * h;
        float z = (clamp(nz, 0f, 1f) - 0.5f) * d;
        float dx = x - cx, dy = y - cy, dz = z - cz;
        float horiz = (float) Math.sqrt(dx * dx + dz * dz);
        float dist = (float) Math.sqrt(dx * dx + dy * dy + dz * dz);
        ObjInfo info = new ObjInfo();
        info.x = x;
        info.y = y;
        info.z = z;
        info.dist = dist;
        float halfDiag = 0.5f * (float) Math.sqrt(w * w + d * d + h * h);
        info.relDist = clamp(dist / Math.max(0.1f, halfDiag), 0f, 1.2f);
        if (dist < 0.03f) {
            info.azDeg = 0f;
            info.elDeg = 0f;
        } else {
            info.azDeg = (float) Math.toDegrees(Math.atan2(dx, dz));
            info.elDeg = (float) Math.toDegrees(Math.atan2(dy, Math.max(0.0001f, horiz)));
        }
        info.dirWord = directionWord(dx, dy, dz, dist);
        if (info.relDist < 0.36f) info.rangeWord = "近场";
        else if (info.relDist < 0.70f) info.rangeWord = "中场";
        else info.rangeWord = "远场";
        return info;
    }

    private static String directionWord(float dx, float dy, float dz, float dist) {
        if (dist < 0.05f) return "听者位置";
        float ax = Math.abs(dx) / dist, ay = Math.abs(dy) / dist, az = Math.abs(dz) / dist;
        StringBuilder sb = new StringBuilder();
        if (ax < 0.08f && az < 0.08f) {
            return dy >= 0f ? "正上方" : "正下方";
        }
        if (dz > 0.12f) sb.append("前");
        else if (dz < -0.12f) sb.append("后");
        if (dx > 0.12f) sb.append("右");
        else if (dx < -0.12f) sb.append("左");
        if (sb.length() == 0) sb.append("中");
        if (dy > 0.32f) sb.append("上");
        else if (dy < -0.32f) sb.append("下");
        return sb.toString();
    }

    public static float gainLinear(float db) {
        return (float) Math.pow(10.0, clamp(db, -60f, 24f) / 20.0);
    }

    public static int totalFrames(List<ObjectDef> objects) {
        int total = 0;
        if (objects == null) return 0;
        for (ObjectDef d : objects) {
            if (d == null || !d.enabled || d.left == null || d.right == null) continue;
            int fr = d.frames > 0 ? Math.min(d.frames, Math.min(d.left.length, d.right.length))
                    : Math.min(d.left.length, d.right.length);
            if (fr > 0) total = Math.max(total, Math.max(0, d.offset) + fr);
        }
        return total;
    }

    public static int blocksFor(int totalFrames) {
        return (Math.max(0, totalFrames) + BLOCK - 1) / BLOCK;
    }

    /** 角色声道位于左侧(-1) / 右侧(+1) / 中间(0)。 */
    static int roleSide(String r) {
        if (r == null) return 0;
        if (r.startsWith("L") || r.endsWith("L")) return -1;
        if (r.startsWith("R") || r.endsWith("R")) return 1;
        return 0;
    }

    /** 将世界坐标方向旋转到听者头部坐标系（yaw / pitch / roll 3DoF）。 */
    static void rotateListener(float dx, float dy, float dz, Params p, float[] out) {
        double yaw = Math.toRadians(clamp(p.listenerYaw, -180f, 180f));
        double pitch = Math.toRadians(clamp(p.listenerPitch, -90f, 90f));
        double roll = Math.toRadians(clamp(p.listenerRoll, -90f, 90f));
        float cy = (float) Math.cos(yaw), sy = (float) Math.sin(yaw);
        // yaw：正=向右转头；正前方声源应移动到左耳方向
        float x1 = dx * cy - dz * sy;
        float y1 = dy;
        float z1 = dx * sy + dz * cy;
        float cp = (float) Math.cos(pitch), sp = (float) Math.sin(pitch);
        // pitch：正=抬头；正前方声源应出现在下方
        float x2 = x1;
        float y2 = y1 * cp - z1 * sp;
        float z2 = y1 * sp + z1 * cp;
        float cr = (float) Math.cos(roll), sr = (float) Math.sin(roll);
        // roll：绕前后轴倾斜
        float x3 = x2 * cr - y2 * sr;
        float y3 = x2 * sr + y2 * cr;
        float z3 = z2;
        float len = (float) Math.sqrt(x3 * x3 + y3 * y3 + z3 * z3);
        if (len < 1e-6f) {
            out[0] = 0f; out[1] = 0f; out[2] = 1f;
            return;
        }
        out[0] = x3 / len;
        out[1] = y3 / len;
        out[2] = z3 / len;
    }

    /**
     * AmbiX（ACN 排序 + SN3D 归一化）实球谐编码系数，最高 3 阶（16 声道）。
     * 通道顺序：W,Y,Z,X,V,T,R,S,U,Q,O,M,K,L,N,P；az=0 朝前(+Z)，正=右，el 正=上。
     * 数学公式参考 SAF / libspatialaudio 的公开球谐定义（clean-room 重写）。
     */
    public static void shCoeffs(int order, float dx, float dy, float dz, float[] out) {
        int nch = (order + 1) * (order + 1);
        for (int i = 0; i < nch && i < out.length; i++) out[i] = 0f;
        if (out.length < nch || order < 0) return;
        float az = (float) Math.atan2(dx, dz);
        float el = (float) Math.asin(clamp(dy, -1f, 1f));
        float sinAz = (float) Math.sin(az), cosAz = (float) Math.cos(az);
        float sinEl = (float) Math.sin(el), cosEl = (float) Math.cos(el);
        float sin2Az = (float) Math.sin(2f * az), cos2Az = (float) Math.cos(2f * az);
        float sin2El = (float) Math.sin(2f * el);
        float sqrt32 = (float) (Math.sqrt(3.0) / 2.0);
        float sqrt58 = (float) Math.sqrt(5.0 / 8.0);
        float sqrt152 = (float) Math.sqrt(15.0 / 2.0);
        float sqrt38 = (float) Math.sqrt(3.0 / 8.0);
        out[0] = 1f; // W
        if (order >= 1) {
            out[1] = sinAz * cosEl; // Y
            out[2] = sinEl;         // Z
            out[3] = cosAz * cosEl; // X
        }
        if (order >= 2) {
            out[4] = sqrt32 * (sin2Az * cosEl * cosEl);          // V
            out[5] = sqrt32 * (sinAz * sin2El);                  // T
            out[6] = 1.5f * sinEl * sinEl - 0.5f;                // R
            out[7] = sqrt32 * (cosAz * sin2El);                  // S
            out[8] = sqrt32 * (cos2Az * cosEl * cosEl);          // U
        }
        if (order >= 3) {
            float c2 = cosEl * cosEl, c3 = c2 * cosEl, s2 = sinEl * sinEl;
            out[9] = sqrt58 * ((float) Math.sin(3f * az) * c3);                  // Q
            out[10] = sqrt152 * (sin2Az * sinEl * c2);                           // O
            out[11] = sqrt38 * (sinAz * cosEl * (5f * s2 - 1f));                 // M
            out[12] = 0.5f * sinEl * (5f * s2 - 3f);                             // K
            out[13] = sqrt38 * (cosAz * cosEl * (5f * s2 - 1f));                 // L
            out[14] = sqrt152 * (cos2Az * sinEl * c2);                           // N
            out[15] = sqrt58 * ((float) Math.cos(3f * az) * c3);                 // P
        }
    }

    // ------------------------------------------------------------ 渲染

    private static final class ObjPlan {
        ObjectDef def;
        float[] left, right;
        int frames, offset;
        float gainLin;
        float dist, distGain, directAmt, wetAmt;
        float[] dir = new float[3];
        float spreadEff;
        float divergence, occlusion, nearField, zone;
        boolean channelLock;
        // 遮挡低通 / 近场低频增强
        float occAlpha = 1f, occStateL, occStateR, occStateM;
        boolean occBypass = true;
        float nfAlpha = 0.02f, nfAmt, nfLowL, nfLowR, nfLowM;
        // binaural
        int delayL, delayR;
        float earGainL = 1f, earGainR = 1f;
        float alphaL = 1f, alphaR = 1f;
        float lpL, lpR;
        // multichannel
        float[] speakerGain;
        float lfeGain;
        // AmbiX scene output
        float[] sh;
        // early reflections
        int tapCount;
        int[] tapDelay = new int[6];
        float[] tapGL = new float[6];
        float[] tapGR = new float[6];
        int earlyBufLen;
        float[] earlyBuf;
        int earlyIdx;
        // 文件声道源（仅 worker 分块读取时使用）
        boolean fileBacked;
        File sourceFile;
        long sourceOffset;
        int sourceChannels, sourceChannel, sourceTotalFrames;

        /** 每个分块 worker 克隆一份独立状态（只复制不可变参数，滤波器状态归零）。 */
        ObjPlan fresh() {
            ObjPlan c = new ObjPlan();
            c.def = def;
            c.left = left;
            c.right = right;
            c.frames = frames;
            c.offset = offset;
            c.gainLin = gainLin;
            c.dist = dist;
            c.distGain = distGain;
            c.directAmt = directAmt;
            c.wetAmt = wetAmt;
            c.dir = dir;
            c.spreadEff = spreadEff;
            c.divergence = divergence;
            c.occlusion = occlusion;
            c.nearField = nearField;
            c.zone = zone;
            c.channelLock = channelLock;
            c.occAlpha = occAlpha;
            c.occBypass = occBypass;
            c.nfAlpha = nfAlpha;
            c.nfAmt = nfAmt;
            c.delayL = delayL;
            c.delayR = delayR;
            c.earGainL = earGainL;
            c.earGainR = earGainR;
            c.alphaL = alphaL;
            c.alphaR = alphaR;
            c.speakerGain = speakerGain;
            c.lfeGain = lfeGain;
            c.sh = sh;
            c.tapCount = tapCount;
            c.tapDelay = tapDelay;
            c.tapGL = tapGL;
            c.tapGR = tapGR;
            c.earlyBufLen = earlyBufLen;
            if (earlyBufLen > 0) c.earlyBuf = new float[earlyBufLen];
            c.fileBacked = fileBacked;
            c.sourceFile = sourceFile;
            c.sourceOffset = sourceOffset;
            c.sourceChannels = sourceChannels;
            c.sourceChannel = sourceChannel;
            c.sourceTotalFrames = sourceTotalFrames;
            return c;
        }
    }

    /** 单个分块 worker 的中间结果（只含对象直达 / 早期反射 / 混响输入 / LFE 输入）。 */
    private static final class ChunkResult {
        int index;
        int start;
        int count;
        float[] dirL, dirR;
        float[][] dirCh;
        float[] earlyL, earlyR, revIn, lfeIn;
    }

    public static final class RenderStats {
        public int threads;
        public int chunks;
        public int totalFrames;
        public int sampleRate;
        public long elapsedMs;
        public int chunkFrames;
        public long workerMs, reverbMs, formatMs, writeMs;
    }

    /** 渲染进度回调（在消费线程调用，Android 端请自行 post 到主线程）。 */
    public interface Progress {
        void onProgress(int doneFrames, int totalFrames);
    }

    /**
     * 流式分块回调（4.0.50）：每写完一个时间块就回调该块的 16-bit 交错 PCM 字节，
     * 供全景声「流式预览」在渲染的同时立刻写入 AudioTrack 播放，不必等整首渲染完成。
     * 参数 frames 为该块帧数，pcm.length = frames * 声道数 * 2；在渲染消费线程调用。
     * 抛出 IOException 可立即中止渲染（例如用户点了「停止预览」）。
     */
    public interface ChunkSink {
        void onChunk(byte[] pcm, int startFrame, int frames) throws IOException;
    }

    /**
     * 离线渲染对象式全景声混音并写出 16-bit WAV（兼容旧签名）。
     */
    public static void render(File outWav, List<ObjectDef> objects, int rate, Params p,
                              String metadataJson, float[] outLeft, float[] outRight,
                              float[][] envOut) throws IOException {
        renderEx(outWav, objects, rate, p, metadataJson, outLeft, outRight, envOut, null);
    }

    /**
     * 多线程分区块离线渲染：
     * 1) 把时间轴按 chunkSeconds 切块，多个 worker 并行计算「对象直达 + 早期反射 + 混响输入 + LFE 输入」；
     *    每块带 0.2s 预热前缀（镜像源缓冲最长 0.18s，滤波器状态可预热收敛），块间结果无缝；
     * 2) 消费线程按时间顺序执行全局 Schroeder 混响、LFE 分频、声道汇总、软限幅与 WAV 写入，
     *    混响状态跨块连续，不产生分块接缝或尾部重置；
     * 3) 同时在途的分块数限制为 线程数+1，避免长音频一次性占用大量堆内存。
     */
    public static RenderStats renderEx(File outWav, List<ObjectDef> objects, int rate, Params p,
                                       String metadataJson, float[] outLeft, float[] outRight,
                                       float[][] envOut, Progress progress) throws IOException {
        return renderEx(outWav, objects, rate, p, metadataJson, outLeft, outRight, envOut, progress, null);
    }

    /** 带流式分块回调的重载：每个时间块写盘后立即回调 ChunkSink（流式预览用）。 */
    public static RenderStats renderEx(File outWav, List<ObjectDef> objects, int rate, Params p,
                                       String metadataJson, float[] outLeft, float[] outRight,
                                       float[][] envOut, Progress progress, ChunkSink sink) throws IOException {
        final long t0 = System.nanoTime();
        if (outWav == null) throw new IOException("输出路径为空");
        if (objects == null || objects.isEmpty()) throw new IOException("没有可渲染的音频对象");
        if (rate < 8000) rate = 44100;
        final Params params = p != null ? p : new Params();
        final Layout layout = params.layout != null ? params.layout : LAYOUT_514;
        final int N = layout.channels;

        final float W = clamp(params.roomW, 1.5f, 60f);
        final float D = clamp(params.roomD, 1.5f, 60f);
        final float H = clamp(params.roomH, 1.5f, 20f);
        final float cy = H * 0.5f;
        final float vol = W * D * H;
        final float surf = 2f * (W * D + W * H + D * H);
        final float baseRt = clamp(0.16f * vol / (surf * 0.22f), 0.22f, 2.8f);
        final float rt60 = clamp(baseRt * clamp(params.rt60Scale, 0.4f, 2.5f), 0.15f, 4.0f);
        final float maxDist = Math.max(0.5f, 0.5f * (float) Math.sqrt(W * W + D * D + H * H));
        final float reflScale = 2f * clamp(params.reflections, 0f, 1f);
        final float profileWet = params.binauralProfile == 0 ? 0.45f
                : (params.binauralProfile == 1 ? 1.0f : 1.75f);
        final float profileEarly = params.binauralProfile == 0 ? 0.55f
                : (params.binauralProfile == 1 ? 1.0f : 1.45f);
        final float distK = 0.04f + 0.44f * clamp(params.distAtten, 0f, 1f);
        final float lfeCut = clamp(params.lfeCutoff, 40f, 300f);
        final boolean ambiOut = layout.isAmbisonic();

        final List<ObjPlan> plans = new ArrayList<>();
        int totalFrames = 0;
        int maxEarlyDelay = 0;
        for (ObjectDef d : objects) {
            if (d == null || !d.enabled) continue;
            boolean fileBacked = d.sourceFile != null && d.sourceFile.exists()
                    && d.sourceChannel >= 0 && d.sourceChannels > 0;
            int fr;
            if (fileBacked) {
                int total = d.sourceTotalFrames > 0 ? d.sourceTotalFrames : d.frames;
                fr = d.frames > 0 ? Math.min(d.frames, total) : total;
            } else {
                if (d.left == null || d.right == null) continue;
                int fl = Math.min(d.left.length, d.right.length);
                fr = d.frames > 0 ? Math.min(d.frames, fl) : fl;
            }
            if (fr <= 0) continue;
            ObjPlan op = new ObjPlan();
            op.def = d;
            if (fileBacked) {
                op.fileBacked = true;
                op.sourceFile = d.sourceFile;
                op.sourceOffset = d.sourceDataOffset;
                op.sourceChannels = d.sourceChannels;
                op.sourceChannel = d.sourceChannel;
                op.sourceTotalFrames = fr;
            } else {
                op.left = d.left;
                op.right = d.right;
            }
            op.frames = fr;
            op.offset = Math.max(0, d.offset);
            op.gainLin = gainLinear(d.gainDb);
            totalFrames = Math.max(totalFrames, op.offset + fr);

            float sx = (clamp(d.nx, 0f, 1f) - 0.5f) * W;
            float sy = clamp(d.ny, 0f, 1f) * H;
            float sz = (clamp(d.nz, 0f, 1f) - 0.5f) * D;
            float dx = sx, dy = sy - cy, dz = sz;
            float dist = (float) Math.sqrt(dx * dx + dy * dy + dz * dz);
            if (dist < 0.02f) {
                dx = 0f; dy = 0f; dz = 0.02f; dist = 0.02f;
            }
            op.dist = dist;
            float[] rotated = new float[3];
            rotateListener(dx / dist, dy / dist, dz / dist, params, rotated);
            op.dir[0] = rotated[0];
            op.dir[1] = rotated[1];
            op.dir[2] = rotated[2];

            float dRatio = clamp(dist / maxDist, 0f, 1f);
            float distGain = clamp(1f / (1f + distK * dist), 0.10f, 1f);
            float wet = clamp(0.12f + 0.26f * dRatio + 0.10f * (rt60 / 1.5f), 0.08f, 0.55f);
            float occ = clamp(d.occlusion, 0f, 1f);
            float occGain = 1f - 0.62f * occ;
            op.occlusion = occ;
            op.distGain = distGain;
            op.directAmt = distGain * (1f - 0.32f * wet) * occGain;
            float wetAmtScale = 2f * clamp(params.reverb, 0f, 1f) * (layout.binaural ? profileWet : 1f);
            op.wetAmt = distGain * wet * 1.0f * wetAmtScale;

            float div = clamp(d.divergence, 0f, 1f);
            op.divergence = div;
            op.channelLock = d.channelLock;
            float spread = clamp(d.spread + 0.65f * div, 0f, 1f);
            if (d.channelLock) spread = Math.min(spread, 0.06f);
            op.spreadEff = spread;

            op.occBypass = occ < 0.01f;
            float occCut = Math.min(rate * 0.45f, Math.max(650f, 20000f - 17000f * occ));
            op.occAlpha = (float) (1.0 - Math.exp(-2.0 * Math.PI * occCut / rate));
            op.nfAmt = clamp(d.nearField, 0f, 1f) * 0.55f * (float) Math.exp(-dist / 1.4f);
            op.nfAlpha = (float) (1.0 - Math.exp(-2.0 * Math.PI * 170.0 / rate));

            if (layout.binaural) {
                float lat = clamp(op.dir[0], -1f, 1f);
                float itdS = params.hrtfPreset == 1 ? 0.00058f
                        : (params.hrtfPreset == 2 ? 0.00072f : 0.00063f);
                float shadowBase = params.hrtfPreset == 1 ? 0.34f
                        : (params.hrtfPreset == 2 ? 0.28f : 0.38f);
                float cutNear = params.hrtfPreset == 1 ? 20000f
                        : (params.hrtfPreset == 2 ? 17500f : 19000f);
                float itd = itdS * rate * lat;
                op.delayL = Math.max(0, Math.round(Math.max(0f, itd)));
                op.delayR = Math.max(0, Math.round(Math.max(0f, -itd)));
                int maxItd = (int) Math.max(4, rate * 0.0014f);
                op.delayL = Math.min(maxItd, op.delayL);
                op.delayR = Math.min(maxItd, op.delayR);
                float shadow = shadowBase * (1f - 0.36f * spread);
                op.earGainL = (1f - shadow * Math.max(0f, lat)) * 0.80f;
                op.earGainR = (1f - shadow * Math.max(0f, -lat)) * 0.80f;
                float farL = Math.max(0f, lat) * (1f - 0.35f * spread);
                float farR = Math.max(0f, -lat) * (1f - 0.35f * spread);
                float cutL = Math.max(3600f, cutNear - 13000f * farL);
                float cutR = Math.max(3600f, cutNear - 13000f * farR);
                cutL = Math.min(cutL, rate * 0.45f);
                cutR = Math.min(cutR, rate * 0.45f);
                op.alphaL = (float) (1.0 - Math.exp(-2.0 * Math.PI * cutL / rate));
                op.alphaR = (float) (1.0 - Math.exp(-2.0 * Math.PI * cutR / rate));
            } else if (ambiOut) {
                float[] rawSh = new float[N];
                shCoeffs(layout.ambiOrder, op.dir[0], op.dir[1], op.dir[2], rawSh);
                op.sh = new float[N];
                float baseDamp = 1f - 0.72f * spread;
                for (int l = 0; l <= layout.ambiOrder; l++) {
                    float damp = (float) Math.pow(baseDamp, l);
                    int i0 = l * l, i1 = Math.min(N, (l + 1) * (l + 1));
                    for (int c = i0; c < i1; c++) op.sh[c] = rawSh[c] * damp;
                }
            } else {
                op.speakerGain = new float[N];
                float exp = clamp(2.6f - 1.7f * spread, 0.8f, 2.6f);
                float sumSq = 0f;
                float zone = clamp(d.zone, 0f, 1f);
                op.zone = zone;
                int srcSide = op.dir[0] > 0.06f ? 1 : (op.dir[0] < -0.06f ? -1 : 0);
                for (int c = 0; c < N; c++) {
                    if (c == layout.lfeIndex) continue;
                    float az = (float) Math.toRadians(layout.az[c]);
                    float el = (float) Math.toRadians(layout.el[c]);
                    float sxx = (float) (Math.sin(az) * Math.cos(el));
                    float syy = (float) Math.sin(el);
                    float szz = (float) (Math.cos(az) * Math.cos(el));
                    float dot = clamp(op.dir[0] * sxx + op.dir[1] * syy + op.dir[2] * szz, 0f, 1f);
                    float wgt = (float) Math.pow(dot, exp);
                    if (zone > 0f && srcSide != 0 && roleSide(layout.roles[c]) == -srcSide) {
                        wgt *= (1f - 0.90f * zone);
                    }
                    op.speakerGain[c] = wgt;
                    sumSq += wgt * wgt;
                }
                int active = 0;
                for (int c = 0; c < N; c++) if (c != layout.lfeIndex) active++;
                if (sumSq < 1e-5f) {
                    sumSq = 0f;
                    for (int c = 0; c < N; c++) {
                        if (c == layout.lfeIndex) continue;
                        float az = (float) Math.toRadians(layout.az[c]);
                        float el = (float) Math.toRadians(layout.el[c]);
                        float sxx = (float) (Math.sin(az) * Math.cos(el));
                        float syy = (float) Math.sin(el);
                        float szz = (float) (Math.cos(az) * Math.cos(el));
                        float dot = clamp(op.dir[0] * sxx + op.dir[1] * syy + op.dir[2] * szz, -1f, 1f);
                        float wgt = (float) Math.pow(Math.max(0.02f, dot + 1f), 3.0);
                        if (zone > 0f && srcSide != 0 && roleSide(layout.roles[c]) == -srcSide) {
                            wgt *= (1f - 0.90f * zone);
                        }
                        op.speakerGain[c] = wgt;
                        sumSq += wgt * wgt;
                    }
                }
                if (d.channelLock) {
                    int best = -1;
                    float bestV = -1f;
                    for (int c = 0; c < N; c++) {
                        if (c == layout.lfeIndex) continue;
                        if (op.speakerGain[c] > bestV) { bestV = op.speakerGain[c]; best = c; }
                    }
                    for (int c = 0; c < N; c++) op.speakerGain[c] = c == best ? 1f : 0f;
                } else if (spread > 0.001f && active > 0) {
                    float uni = 1f / (float) Math.sqrt(active);
                    float blend = 0.42f * spread;
                    sumSq = 0f;
                    for (int c = 0; c < N; c++) {
                        if (c == layout.lfeIndex) continue;
                        float wgt = op.speakerGain[c] * (1f - blend) + uni * blend;
                        op.speakerGain[c] = wgt;
                        sumSq += wgt * wgt;
                    }
                }
                float norm = sumSq > 1e-8f ? 1f / (float) Math.sqrt(sumSq) : 0f;
                for (int c = 0; c < N; c++) {
                    if (c != layout.lfeIndex) op.speakerGain[c] *= norm;
                }
                op.lfeGain = 0.42f;
            }

            float earlyMul = reflScale * (layout.binaural ? profileEarly : 1f) * (1f - 0.35f * occ);
            if (earlyMul > 0.001f) {
                float[] ix = {W - sx, -W - sx, sx, sx, sx, sx};
                float[] iy = {sy, sy, sy, sy, -sy, 2f * H - sy};
                float[] iz = {sz, sz, D - sz, -D - sz, sz, sz};
                int maxTapDelay = 1;
                for (int wall = 0; wall < 6; wall++) {
                    float vx = ix[wall];
                    float vy = iy[wall] - cy;
                    float vz = iz[wall];
                    float dImg = (float) Math.sqrt(vx * vx + vy * vy + vz * vz);
                    float extra = dImg - dist;
                    if (extra < 0.04f) continue;
                    int ds = Math.round(extra / 343f * rate);
                    if (ds < 1) ds = 1;
                    if (ds > rate * 0.18f) continue;
                    float g = (float) (0.14 * earlyMul * (dist / Math.max(0.55f, dImg)));
                    if (g < 0.003f) continue;
                    if (g > 0.32f) g = 0.32f;
                    float latImg = vx / Math.max(0.0001f, dImg);
                    float pan = clamp(0.5f + 0.5f * latImg, 0f, 1f);
                    double ang = pan * Math.PI * 0.5;
                    op.tapDelay[op.tapCount] = ds;
                    op.tapGL[op.tapCount] = (float) (g * Math.cos(ang));
                    op.tapGR[op.tapCount] = (float) (g * Math.sin(ang));
                    op.tapCount++;
                    if (ds > maxTapDelay) maxTapDelay = ds;
                    if (op.tapCount >= 6) break;
                }
                if (op.tapCount > 0) {
                    op.earlyBufLen = maxTapDelay + 1;
                    if (maxTapDelay > maxEarlyDelay) maxEarlyDelay = maxTapDelay;
                }
            }
            plans.add(op);
        }
        if (plans.isEmpty()) throw new IOException("没有启用的音频对象");

        final int fadeLen = Math.min(totalFrames, Math.max(1, rate / 100));

        // 分块参数
        int cores = Runtime.getRuntime().availableProcessors();
        if (cores < 1) cores = 1;
        // 主线程负责全局混响与写盘；4 核及以上再给输出格式化留 1 个线程，其余核心给分块 worker。
        int outThreads = cores >= 4 ? 1 : 0;
        int maxWorkers = Math.max(1, cores - 1 - outThreads);
        int requested = params.threads > 0 ? Math.min(16, params.threads) : maxWorkers;
        int workerThreads = Math.max(1, Math.min(requested, maxWorkers));
        float chunkSec = clamp(params.chunkSeconds, 0.5f, 4.0f);
        int chunkFrames = Math.round(rate * chunkSec);
        chunkFrames = Math.max(BLOCK * 4, (chunkFrames / BLOCK) * BLOCK);
        int totalChunks = Math.max(1, (totalFrames + chunkFrames - 1) / chunkFrames);
        boolean usePool = cores > 1 && totalChunks > 1 && params.threads != 1;
        if (workerThreads > totalChunks) workerThreads = totalChunks;
        final boolean parallelOut = usePool && outThreads > 0 && workerThreads >= 2;
        final int threads = workerThreads;
        int warmFrames = Math.max(rate / 5, maxEarlyDelay + 8);
        if (warmFrames > rate * 2) warmFrames = rate * 2;

        // 输出准备
        File parent = outWav.getParentFile();
        if (parent != null && !parent.exists()) parent.mkdirs();
        File tmp = new File(outWav.getAbsolutePath() + ".tmp");
        BufferedOutputStream out = null;
        boolean ok = false;
        ExecutorService pool = null;
        ExecutorService poolOut = null;
        final RenderStats stats = new RenderStats();
        stats.threads = workerThreads + (parallelOut ? 1 : 0);
        stats.chunks = totalChunks;
        stats.totalFrames = totalFrames;
        stats.sampleRate = rate;
        stats.chunkFrames = chunkFrames;
        try {
            out = new BufferedOutputStream(new FileOutputStream(tmp), 1 << 16);
            byte[] meta = (metadataJson != null && metadataJson.length() > 0)
                    ? metadataJson.getBytes("UTF-8") : null;
            long dataBytes = (long) totalFrames * N * 2L;
            long riffSize = 4L + 24L + (meta != null ? 8L + meta.length + (meta.length & 1L) : 0L) + 8L + dataBytes;
            writeAscii(out, "RIFF");
            writeIntLE(out, riffSize);
            writeAscii(out, "WAVE");
            writeAscii(out, "fmt ");
            writeIntLE(out, 16);
            writeShortLE(out, 1);
            writeShortLE(out, N);
            writeIntLE(out, rate);
            writeIntLE(out, (long) rate * N * 2L);
            writeShortLE(out, N * 2);
            writeShortLE(out, 16);
            if (meta != null) {
                writeAscii(out, "cyrO");
                writeIntLE(out, meta.length);
                out.write(meta);
                if ((meta.length & 1) != 0) out.write(0);
            }
            writeAscii(out, "data");
            writeIntLE(out, dataBytes);

            // 消费端全局混响 / LFE 状态（跨块连续，不重置）
            double revScale = rate / 44100.0 * (0.62 + 0.55 * Math.min(1.7f, rt60 / 0.9f));
            int[] combBaseL = {1116, 1277, 1422, 1557};
            int[] combBaseR = {1139, 1300, 1445, 1580};
            Comb[] cL = new Comb[4];
            Comb[] cR = new Comb[4];
            float[] fbL = new float[4];
            float[] fbR = new float[4];
            for (int k = 0; k < 4; k++) {
                int dl = Math.max(8, (int) Math.round(combBaseL[k] * revScale));
                int dr = Math.max(8, (int) Math.round(combBaseR[k] * revScale));
                cL[k] = new Comb(dl);
                cR[k] = new Comb(dr);
                fbL[k] = clamp((float) Math.exp(-3.0 * (dl / (rt60 * rate))), 0.50f, 0.945f);
                fbR[k] = clamp((float) Math.exp(-3.0 * (dr / (rt60 * rate))), 0.50f, 0.945f);
            }
            Allpass[] aL = {new Allpass(Math.max(4, (int) Math.round(556 * revScale))),
                    new Allpass(Math.max(4, (int) Math.round(225 * revScale)))};
            Allpass[] aR = {new Allpass(Math.max(4, (int) Math.round(579 * revScale))),
                    new Allpass(Math.max(4, (int) Math.round(241 * revScale)))};
            final float revDamp = 0.28f;
            int preDelay = Math.min((int) (rate * 0.08f),
                    Math.max(0, Math.round((0.006f + 0.012f * Math.min(1.5f, rt60)) * rate)));
            float[] preBuf = preDelay > 0 ? new float[preDelay] : null;
            int preIdx = 0;

            float[] earlyMapL = new float[N];
            float[] earlyMapR = new float[N];
            float[] revMapL = new float[N];
            float[] revMapR = new float[N];
            if (layout.binaural) {
                earlyMapL[0] = 1f;
                earlyMapR[1] = 1f;
                revMapL[0] = 1f;
                revMapR[1] = 1f;
            } else if (ambiOut) {
                earlyMapL[0] = 0.40f;
                earlyMapR[0] = 0.40f;
                revMapL[0] = 0.40f;
                revMapR[0] = 0.40f;
            } else {
                for (int c = 0; c < N; c++) {
                    String r = layout.roles[c];
                    if (c == layout.lfeIndex) continue;
                    float k;
                    if (r.startsWith("TF") || r.startsWith("TR") || r.startsWith("TS")) k = 0.30f;
                    else if (r.contains("s") || r.contains("b") || r.contains("w")) k = 0.40f;
                    else k = 0.70f;
                    int side = roleSide(r);
                    if (side < 0) {
                        earlyMapL[c] = k;
                        revMapL[c] = k;
                    } else if (side > 0) {
                        earlyMapR[c] = k;
                        revMapR[c] = k;
                    } else {
                        earlyMapL[c] = 0.34f;
                        earlyMapR[c] = 0.34f;
                        revMapL[c] = 0.34f;
                        revMapR[c] = 0.34f;
                    }
                }
            }

            final boolean hasLfe = layout.lfeIndex >= 0 && layout.lfeIndex < N;
            final float lfeAlpha = (float) (1.0 - Math.exp(-2.0 * Math.PI * lfeCut / rate));
            float lfeState = 0f;

            final int fWarm = warmFrames, fRate = rate;
            final int fTotal = totalFrames, fFade = fadeLen;
            final Layout fLayout = layout;
            final List<ObjPlan> fPlans = plans;
            final float[] lfeStateBox = {lfeState};
            final int[] preIdxBox = {preIdx};
            if (!usePool) {
                float[][] outBlock = new float[N][BLOCK];
                byte[] pcm = new byte[BLOCK * N * 2];
                for (int ci = 0; ci < totalChunks; ci++) {
                    int start = ci * chunkFrames;
                    int end = Math.min(totalFrames, start + chunkFrames);
                    long a0 = System.nanoTime();
                    ChunkResult r = renderChunk(ci, start, end, warmFrames, plans, layout, rate);
                    long a1 = System.nanoTime();
                    RevBlock rb = runReverbBlock(r, N, totalFrames, hasLfe, preDelay, preBuf, preIdxBox,
                            cL, cR, fbL, fbR, aL, aR, revDamp, lfeAlpha, lfeStateBox);
                    long a2 = System.nanoTime();
                    byte[] pcmBytes = formatChunk(r, rb, outBlock, pcm, N, layout, totalFrames, fadeLen,
                            hasLfe, earlyMapL, earlyMapR, revMapL, revMapR, outLeft, outRight, envOut);
                    long a3 = System.nanoTime();
                    out.write(pcmBytes);
                    long a4 = System.nanoTime();
                    if (sink != null) sink.onChunk(pcmBytes, start, end - start);
                    stats.workerMs += (a1 - a0) / 1000000L;
                    stats.reverbMs += (a2 - a1) / 1000000L;
                    stats.formatMs += (a3 - a2) / 1000000L;
                    stats.writeMs += (a4 - a3) / 1000000L;
                    if (progress != null) progress.onProgress(Math.min(totalFrames, end), totalFrames);
                }
            } else {
                pool = Executors.newFixedThreadPool(threads, new ThreadFactory() {
                    private int seq = 0;
                    @Override public Thread newThread(Runnable r) {
                        Thread t = new Thread(r, "cyr-spatial-chunk-" + (++seq));
                        t.setDaemon(true);
                        return t;
                    }
                });
                final ExecutorService outPool = parallelOut ? Executors.newFixedThreadPool(1, new ThreadFactory() {
                    private int seq = 0;
                    @Override public Thread newThread(Runnable r) {
                        Thread t = new Thread(r, "cyr-spatial-fmt-" + (++seq));
                        t.setDaemon(true);
                        return t;
                    }
                }) : null;
                poolOut = outPool;
                ArrayDeque<Future<ChunkResult>> q = new ArrayDeque<>();
                int nextSubmit = 0;
                long perChunkBytes = (long) chunkFrames * (N + 4) * 4L + 65536L;
                int budgetMb = Math.max(8, params.chunkMemoryMb <= 0 ? 40 : params.chunkMemoryMb);
                int windowByMem = (int) Math.max(2L, (budgetMb * 1024L * 1024L) / Math.max(1L, perChunkBytes));
                int window = Math.max(2, Math.min(threads + 1, windowByMem));
                for (; nextSubmit < totalChunks && nextSubmit < window; nextSubmit++) {
                    final int ci = nextSubmit;
                    final int st = ci * chunkFrames;
                    final int en = Math.min(totalFrames, st + chunkFrames);
                    q.add(pool.submit(new Callable<ChunkResult>() {
                        @Override public ChunkResult call() {
                            return renderChunk(ci, st, en, fWarm, fPlans, fLayout, fRate);
                        }
                    }));
                }
                Future<byte[]> pendingOut = null;
                int pendingStart = 0;
                int pendingEnd = 0;
                try {
                    for (int ci = 0; ci < totalChunks; ci++) {
                        long b0 = System.nanoTime();
                        Future<ChunkResult> f = q.poll();
                        ChunkResult r = f.get();
                        long b1 = System.nanoTime();
                        if (nextSubmit < totalChunks) {
                            final int ns = nextSubmit++;
                            final int st = ns * chunkFrames;
                            final int en = Math.min(totalFrames, st + chunkFrames);
                            q.add(pool.submit(new Callable<ChunkResult>() {
                                @Override public ChunkResult call() {
                                    return renderChunk(ns, st, en, fWarm, fPlans, fLayout, fRate);
                                }
                            }));
                        }
                        RevBlock rb = runReverbBlock(r, N, totalFrames, hasLfe, preDelay, preBuf, preIdxBox,
                                cL, cR, fbL, fbR, aL, aR, revDamp, lfeAlpha, lfeStateBox);
                        long b2 = System.nanoTime();
                        stats.workerMs += (b1 - b0) / 1000000L;
                        stats.reverbMs += (b2 - b1) / 1000000L;
                        if (outPool != null) {
                            if (pendingOut != null) {
                                byte[] bytes = pendingOut.get();
                                long b3 = System.nanoTime();
                                out.write(bytes);
                                long b4 = System.nanoTime();
                                if (sink != null) sink.onChunk(bytes, pendingStart, pendingEnd - pendingStart);
                                stats.formatMs += (b3 - b2) / 1000000L;
                                stats.writeMs += (b4 - b3) / 1000000L;
                                if (progress != null) progress.onProgress(pendingEnd, totalFrames);
                                pendingOut = null;
                            }
                            final ChunkResult fr = r;
                            final RevBlock frb = rb;
                            pendingOut = outPool.submit(new Callable<byte[]>() {
                                @Override public byte[] call() {
                                    float[][] ob = new float[N][BLOCK];
                                    byte[] pb = new byte[BLOCK * N * 2];
                                    return formatChunk(fr, frb, ob, pb, N, fLayout, fTotal, fFade,
                                            hasLfe, earlyMapL, earlyMapR, revMapL, revMapR,
                                            outLeft, outRight, envOut);
                                }
                            });
                            pendingStart = r.start;
                            pendingEnd = Math.min(totalFrames, r.start + r.count);
                        } else {
                            float[][] ob = new float[N][BLOCK];
                            byte[] pb = new byte[BLOCK * N * 2];
                            byte[] bytes = formatChunk(r, rb, ob, pb, N, fLayout, fTotal, fFade,
                                    hasLfe, earlyMapL, earlyMapR, revMapL, revMapR,
                                    outLeft, outRight, envOut);
                            long b3 = System.nanoTime();
                            out.write(bytes);
                            long b4 = System.nanoTime();
                            if (sink != null) sink.onChunk(bytes, r.start, r.count);
                            stats.formatMs += (b3 - b2) / 1000000L;
                            stats.writeMs += (b4 - b3) / 1000000L;
                            if (progress != null) progress.onProgress(Math.min(totalFrames, r.start + r.count), totalFrames);
                        }
                    }
                    if (pendingOut != null) {
                        long c0 = System.nanoTime();
                        byte[] bytes = pendingOut.get();
                        long c1 = System.nanoTime();
                        out.write(bytes);
                        long c2 = System.nanoTime();
                        if (sink != null) sink.onChunk(bytes, pendingStart, pendingEnd - pendingStart);
                        stats.formatMs += (c1 - c0) / 1000000L;
                        stats.writeMs += (c2 - c1) / 1000000L;
                        if (progress != null) progress.onProgress(pendingEnd, totalFrames);
                    }
                } catch (InterruptedException ie) {
                    Thread.currentThread().interrupt();
                    throw new IOException("渲染已中断");
                } catch (ExecutionException ee) {
                    Throwable cause = ee.getCause() != null ? ee.getCause() : ee;
                    throw new IOException("分块渲染失败：" + (cause.getMessage() != null ? cause.getMessage() : cause.getClass().getSimpleName()));
                } finally {
                    for (Future<ChunkResult> f : q) f.cancel(true);
                    pool.shutdownNow();
                    pool = null;
                    if (outPool != null) outPool.shutdownNow();
                    poolOut = null;
                }
            }
            out.flush();
            out.close();
            out = null;
            if (outWav.exists()) outWav.delete();
            if (!tmp.renameTo(outWav)) {
                throw new IOException("无法写入输出 WAV：" + outWav.getAbsolutePath());
            }
            ok = true;
            stats.elapsedMs = Math.max(1L, (System.nanoTime() - t0) / 1000000L);
            return stats;
        } finally {
            if (pool != null) pool.shutdownNow();
            if (poolOut != null) poolOut.shutdownNow();
            if (out != null) {
                try { out.close(); } catch (Throwable ignored) { }
            }
            if (!ok) {
                try { if (tmp.exists()) tmp.delete(); } catch (Throwable ignored) { }
            }
        }
    }

    /** 从 16bit 多声道 WAV 的指定声道读取一段 PCM（每块只读约 chunk+warm 帧，内存很小）。 */
    private static void readPcmChannelSlice(File file, long dataOffset, int channels, int channel,
                                            int startFrame, float[] dst, int len) {
        final int bpf = channels * 2;
        final int framesPerBlock = Math.max(1, Math.min(4096, (1 << 16) / Math.max(2, bpf)));
        byte[] buf = new byte[framesPerBlock * bpf];
        try (RandomAccessFile raf = new RandomAccessFile(file, "r")) {
            raf.seek(dataOffset + (long) startFrame * bpf);
            int done = 0;
            while (done < len) {
                int n = Math.min(framesPerBlock, len - done);
                raf.readFully(buf, 0, n * bpf);
                int p = channel * 2;
                for (int i = 0; i < n; i++) {
                    short v = (short) ((buf[p] & 0xFF) | (buf[p + 1] << 8));
                    dst[done + i] = v / 32768f;
                    p += bpf;
                }
                done += n;
            }
        } catch (Throwable t) {
            throw new RuntimeException("读取多声道码流失败：" + (t.getMessage() != null ? t.getMessage() : t.getClass().getSimpleName()));
        }
    }

    /**
     * 分块 worker：从 renderStart（含 0.2s 预热前缀）算到 end，只保留 [start,end) 的中间结果。
     * 对象专用的早期反射/遮挡/近场/双耳滤波器状态在预热段收敛；混响不在 worker 内做。
     */
    private static ChunkResult renderChunk(int index, int start, int end, int warmFrames,
                                           List<ObjPlan> basePlans, Layout layout, int rate) {
        final int N = layout.channels;
        final boolean binaural = layout.binaural;
        final boolean ambiOut = layout.isAmbisonic();
        final boolean hasLfe = layout.lfeIndex >= 0 && layout.lfeIndex < N;
        final int renderStart = Math.max(0, start - warmFrames);
        final int cntOut = end - start;
        ChunkResult res = new ChunkResult();
        res.index = index;
        res.start = start;
        res.count = cntOut;
        if (binaural) {
            res.dirL = new float[cntOut];
            res.dirR = new float[cntOut];
        } else {
            res.dirCh = new float[N][cntOut];
        }
        res.earlyL = new float[cntOut];
        res.earlyR = new float[cntOut];
        res.revIn = new float[cntOut];
        res.lfeIn = hasLfe ? new float[cntOut] : null;

        final ObjPlan[] plans = new ObjPlan[basePlans.size()];
        for (int i = 0; i < plans.length; i++) {
            ObjPlan bp = basePlans.get(i);
            if (bp.fileBacked) {
                ObjPlan c = bp.fresh();
                int margin = Math.max(128, rate / 100);
                int absStart = Math.max(0, renderStart - bp.offset - margin);
                int absEnd = Math.min(bp.sourceTotalFrames, end - bp.offset + 2);
                int len = Math.max(0, absEnd - absStart);
                float[] slice = new float[len];
                if (len > 0) {
                    readPcmChannelSlice(bp.sourceFile, bp.sourceOffset, bp.sourceChannels,
                            bp.sourceChannel, absStart, slice, len);
                }
                c.left = slice;
                c.right = slice;
                c.frames = len;
                // idx 在引擎内为“全局输出帧 - offset”，切片从 absStart 开始，因此 offset = 对象偏移 + absStart
                c.offset = bp.offset + absStart;
                plans[i] = c;
            } else {
                plans[i] = bp.fresh();
            }
        }

        final float[] dirL = binaural ? new float[BLOCK] : null;
        final float[] dirR = binaural ? new float[BLOCK] : null;
        final float[][] dirCh = !binaural ? new float[N][BLOCK] : null;
        final float[] earlyL = new float[BLOCK];
        final float[] earlyR = new float[BLOCK];
        final float[] revIn = new float[BLOCK];
        final float[] lfeIn = hasLfe ? new float[BLOCK] : null;

        for (int blockStart = renderStart; blockStart < end; blockStart += BLOCK) {
            final int cnt = Math.min(BLOCK, end - blockStart);
            final int skip = Math.max(0, start - blockStart);
            for (int j = 0; j < cnt; j++) {
                earlyL[j] = 0f;
                earlyR[j] = 0f;
                revIn[j] = 0f;
                if (hasLfe) lfeIn[j] = 0f;
            }
            if (binaural) {
                for (int j = 0; j < cnt; j++) { dirL[j] = 0f; dirR[j] = 0f; }
            } else {
                for (int c = 0; c < N; c++) {
                    float[] arr = dirCh[c];
                    for (int j = 0; j < cnt; j++) arr[j] = 0f;
                }
            }

            for (int pi = 0; pi < plans.length; pi++) {
                ObjPlan op = plans[pi];
                float gLin = op.gainLin;
                float direct = op.directAmt * gLin;
                if (binaural) {
                    for (int j = 0; j < cnt; j++) {
                        int g = blockStart + j;
                        int idx = g - op.offset;
                        float raw = (idx >= 0 && idx < op.frames)
                                ? 0.5f * (op.left[idx] + op.right[idx]) : 0f;
                        float scaled = raw * gLin;
                        boolean emit = j >= skip;
                        if (emit) {
                            revIn[j] += scaled * op.wetAmt;
                        }
                        if (op.tapCount > 0) {
                            float[] buf = op.earlyBuf;
                            buf[op.earlyIdx] = scaled;
                            if (emit) {
                                for (int t = 0; t < op.tapCount; t++) {
                                    int ri = op.earlyIdx - op.tapDelay[t];
                                    if (ri < 0) ri += buf.length;
                                    float v = buf[ri];
                                    earlyL[j] += v * op.tapGL[t];
                                    earlyR[j] += v * op.tapGR[t];
                                }
                            }
                            op.earlyIdx++;
                            if (op.earlyIdx >= buf.length) op.earlyIdx = 0;
                        }
                        int il = g - op.delayL - op.offset;
                        float vl = (il >= 0 && il < op.frames)
                                ? 0.5f * (op.left[il] + op.right[il]) : 0f;
                        if (!op.occBypass) {
                            op.occStateL += op.occAlpha * (vl - op.occStateL);
                            vl = op.occStateL;
                        }
                        if (op.nfAmt > 0.0001f) {
                            op.nfLowL += op.nfAlpha * (vl - op.nfLowL);
                            vl += op.nfLowL * op.nfAmt;
                        }
                        op.lpL += op.alphaL * (vl - op.lpL);
                        int ir = g - op.delayR - op.offset;
                        float vr = (ir >= 0 && ir < op.frames)
                                ? 0.5f * (op.left[ir] + op.right[ir]) : 0f;
                        if (!op.occBypass) {
                            op.occStateR += op.occAlpha * (vr - op.occStateR);
                            vr = op.occStateR;
                        }
                        if (op.nfAmt > 0.0001f) {
                            op.nfLowR += op.nfAlpha * (vr - op.nfLowR);
                            vr += op.nfLowR * op.nfAmt;
                        }
                        op.lpR += op.alphaR * (vr - op.lpR);
                        if (emit) {
                            dirL[j] += op.lpL * op.earGainL * direct;
                            dirR[j] += op.lpR * op.earGainR * direct;
                        }
                    }
                } else if (ambiOut) {
                    float[] sh = op.sh;
                    for (int j = 0; j < cnt; j++) {
                        int g = blockStart + j;
                        int idx = g - op.offset;
                        float raw = (idx >= 0 && idx < op.frames)
                                ? 0.5f * (op.left[idx] + op.right[idx]) : 0f;
                        float scaled = raw * gLin;
                        boolean emit = j >= skip;
                        if (emit) revIn[j] += scaled * op.wetAmt;
                        if (op.tapCount > 0) {
                            float[] buf = op.earlyBuf;
                            buf[op.earlyIdx] = scaled;
                            if (emit) {
                                for (int t = 0; t < op.tapCount; t++) {
                                    int ri = op.earlyIdx - op.tapDelay[t];
                                    if (ri < 0) ri += buf.length;
                                    float v = buf[ri];
                                    earlyL[j] += v * op.tapGL[t];
                                    earlyR[j] += v * op.tapGR[t];
                                }
                            }
                            op.earlyIdx++;
                            if (op.earlyIdx >= buf.length) op.earlyIdx = 0;
                        }
                        float mono = raw;
                        if (!op.occBypass) {
                            op.occStateM += op.occAlpha * (mono - op.occStateM);
                            mono = op.occStateM;
                        }
                        if (op.nfAmt > 0.0001f) {
                            op.nfLowM += op.nfAlpha * (mono - op.nfLowM);
                            mono += op.nfLowM * op.nfAmt;
                        }
                        if (emit) {
                            float dg = mono * gLin * op.directAmt;
                            for (int c = 0; c < N; c++) {
                                if (sh[c] != 0f) dirCh[c][j] += dg * sh[c];
                            }
                        }
                    }
                } else {
                    float[] sg = op.speakerGain;
                    int lfe = layout.lfeIndex;
                    for (int j = 0; j < cnt; j++) {
                        int g = blockStart + j;
                        int idx = g - op.offset;
                        float raw = (idx >= 0 && idx < op.frames)
                                ? 0.5f * (op.left[idx] + op.right[idx]) : 0f;
                        float scaled = raw * gLin;
                        boolean emit = j >= skip;
                        if (emit) revIn[j] += scaled * op.wetAmt;
                        if (op.tapCount > 0) {
                            float[] buf = op.earlyBuf;
                            buf[op.earlyIdx] = scaled;
                            if (emit) {
                                for (int t = 0; t < op.tapCount; t++) {
                                    int ri = op.earlyIdx - op.tapDelay[t];
                                    if (ri < 0) ri += buf.length;
                                    float v = buf[ri];
                                    earlyL[j] += v * op.tapGL[t];
                                    earlyR[j] += v * op.tapGR[t];
                                }
                            }
                            op.earlyIdx++;
                            if (op.earlyIdx >= buf.length) op.earlyIdx = 0;
                        }
                        float mono = raw;
                        if (!op.occBypass) {
                            op.occStateM += op.occAlpha * (mono - op.occStateM);
                            mono = op.occStateM;
                        }
                        if (op.nfAmt > 0.0001f) {
                            op.nfLowM += op.nfAlpha * (mono - op.nfLowM);
                            mono += op.nfLowM * op.nfAmt;
                        }
                        if (emit) {
                            float dg = mono * gLin * op.directAmt;
                            for (int c = 0; c < N; c++) {
                                if (c == lfe) {
                                    if (hasLfe) lfeIn[j] += dg * op.lfeGain;
                                } else {
                                    float gg = sg[c];
                                    if (gg != 0f) dirCh[c][j] += dg * gg;
                                }
                            }
                        }
                    }
                }
            }

            for (int j = skip; j < cnt; j++) {
                int oi = blockStart + j - start;
                res.earlyL[oi] = earlyL[j];
                res.earlyR[oi] = earlyR[j];
                res.revIn[oi] = revIn[j];
                if (hasLfe) res.lfeIn[oi] = lfeIn[j];
                if (binaural) {
                    res.dirL[oi] = dirL[j];
                    res.dirR[oi] = dirR[j];
                } else {
                    for (int c = 0; c < N; c++) res.dirCh[c][oi] = dirCh[c][j];
                }
            }
        }
        return res;
    }

    private static final class RevBlock {
        float[] revL, revR, lfeBlock;
    }

    /** 消费端第一阶段：全局混响（状态跨块连续）与 LFE 低通。 */
    private static RevBlock runReverbBlock(ChunkResult r, int N, int totalFrames, boolean hasLfe,
                                           int preDelay, float[] preBuf, int[] preIdxBox,
                                           Comb[] cL, Comb[] cR, float[] fbL, float[] fbR,
                                           Allpass[] aL, Allpass[] aR, float revDamp,
                                           float lfeAlpha, float[] lfeStateBox) {
        final int cnt = r.count;
        RevBlock rb = new RevBlock();
        rb.revL = new float[cnt];
        rb.revR = new float[cnt];
        rb.lfeBlock = hasLfe ? new float[cnt] : null;
        int preIdx = preIdxBox[0];
        for (int j = 0; j < cnt; j++) {
            float in = r.revIn[j];
            if (preDelay > 0) {
                float delayed = preBuf[preIdx];
                preBuf[preIdx] = in;
                in = delayed;
                preIdx++;
                if (preIdx >= preDelay) preIdx = 0;
            }
            float sumL = 0f, sumR = 0f;
            for (int k = 0; k < 4; k++) {
                sumL += cL[k].process(in, fbL[k], revDamp);
                sumR += cR[k].process(in, fbR[k], revDamp);
            }
            float wl = aL[0].process(aL[1].process(sumL * 0.25f, 0.5f), 0.5f);
            float wr = aR[0].process(aR[1].process(sumR * 0.25f, 0.5f), 0.5f);
            rb.revL[j] = wl * 0.90f + wr * 0.10f;
            rb.revR[j] = wr * 0.90f + wl * 0.10f;
        }
        preIdxBox[0] = preIdx;
        if (hasLfe) {
            float lfeState = lfeStateBox[0];
            for (int j = 0; j < cnt; j++) {
                lfeState += lfeAlpha * (r.lfeIn[j] - lfeState);
                rb.lfeBlock[j] = lfeState;
            }
            lfeStateBox[0] = lfeState;
        }
        return rb;
    }

    /** 消费端第二阶段（可与 worker / 混响并行）：声道汇总 → 淡出/软限幅 → 16bit PCM。 */
    private static byte[] formatChunk(ChunkResult r, RevBlock rb, float[][] outBlock, byte[] pcm,
                                      int N, Layout layout, int totalFrames, int fadeLen, boolean hasLfe,
                                      float[] earlyMapL, float[] earlyMapR, float[] revMapL, float[] revMapR,
                                      float[] outLeft, float[] outRight, float[][] envOut) {
        final int cnt = r.count;
        final int start = r.start;
        byte[] outBytes = new byte[cnt * N * 2];
        int outPos = 0;
        for (int sub = 0; sub < cnt; sub += BLOCK) {
            final int scnt = Math.min(BLOCK, cnt - sub);
            final int g0 = start + sub;
            final int blockIndex = g0 / BLOCK;
            for (int c = 0; c < N; c++) {
                float[] dst = outBlock[c];
                float[] dirArr = layout.binaural ? null : r.dirCh[c];
                for (int j = 0; j < scnt; j++) {
                    int src = sub + j;
                    int g = g0 + j;
                    float v;
                    if (layout.binaural) {
                        v = (c == 0 ? r.dirL[src] : r.dirR[src])
                                + r.earlyL[src] * earlyMapL[c] + r.earlyR[src] * earlyMapR[c]
                                + rb.revL[src] * revMapL[c] + rb.revR[src] * revMapR[c];
                    } else {
                        v = dirArr[src]
                                + r.earlyL[src] * earlyMapL[c] + r.earlyR[src] * earlyMapR[c]
                                + rb.revL[src] * revMapL[c] + rb.revR[src] * revMapR[c];
                        if (hasLfe && c == layout.lfeIndex) v += rb.lfeBlock[src];
                    }
                    if (g >= totalFrames - fadeLen) {
                        float f = (totalFrames - 1 - g) / (float) fadeLen;
                        if (f < 0f) f = 0f;
                        v *= f;
                    }
                    v = softLimit(v);
                    dst[j] = v;
                    if (envOut != null && c < envOut.length && envOut[c] != null
                            && blockIndex < envOut[c].length) {
                        float a = Math.abs(v);
                        if (a > envOut[c][blockIndex]) envOut[c][blockIndex] = a;
                    }
                    if (c == 0 && outLeft != null && g < outLeft.length) outLeft[g] = v;
                    if (c == 1 && outRight != null && g < outRight.length) outRight[g] = v;
                }
            }
            int wp = 0;
            for (int j = 0; j < scnt; j++) {
                for (int c = 0; c < N; c++) {
                    float v = outBlock[c][j];
                    if (v > 1f) v = 1f;
                    else if (v < -1f) v = -1f;
                    int s = (int) (v * 32767f + (v >= 0f ? 0.5f : -0.5f));
                    if (s > 32767) s = 32767;
                    else if (s < -32768) s = -32768;
                    pcm[wp++] = (byte) (s & 0xFF);
                    pcm[wp++] = (byte) ((s >> 8) & 0xFF);
                }
            }
            System.arraycopy(pcm, 0, outBytes, outPos, wp);
            outPos += wp;
        }
        return outBytes;
    }

    // ------------------------------------------------------------ ADM / DAMF 交换元数据

    private static String f3(float v) {
        return String.format(Locale.US, "%.3f", v);
    }

    private static String f2(float v) {
        return String.format(Locale.US, "%.2f", v);
    }

    private static String xmlEsc(String s) {
        if (s == null) return "";
        StringBuilder sb = new StringBuilder();
        for (int i = 0; i < s.length(); i++) {
            char c = s.charAt(i);
            if (c == '&') sb.append("&amp;");
            else if (c == '<') sb.append("&lt;");
            else if (c == '>') sb.append("&gt;");
            else if (c == '"') sb.append("&quot;");
            else if (c == '\'') sb.append("&apos;");
            else sb.append(c);
        }
        return sb.toString();
    }

    private static String yamlEsc(String s) {
        if (s == null) return "";
        return s.replace("\\", "\\\\").replace("\"", "\\\"").replace("\n", " ");
    }

    private static String timeCode(int frames, int rate) {
        double sec = rate > 0 ? (double) frames / rate : 0.0;
        int h = (int) (sec / 3600.0);
        sec -= h * 3600.0;
        int m = (int) (sec / 60.0);
        sec -= m * 60.0;
        return String.format(Locale.US, "%02d:%02d:%08.5f", h, m, sec);
    }

    /**
     * 生成 ITU-R BS.2076 风格的 ADM XML（简化交换版，供审阅 / 交换）。
     * 对象位置采用 Cyril 房间笛卡尔坐标（米）：X 右、Y 上、Z 前，监听者在 [0, H/2, 0]。
     */
    public static String buildAdmXml(List<ObjectDef> objects, Params p, int rate,
                                     int totalFrames, String programmeName) {
        Params params = p != null ? p : new Params();
        RoomModel rm = roomModel(params);
        int safeFrames = Math.max(1, totalFrames);
        String name = programmeName == null || programmeName.trim().isEmpty() ? "CyrilMusic Spatial Mix" : programmeName.trim();
        StringBuilder sb = new StringBuilder(8192);
        sb.append("<?xml version=\"1.0\" encoding=\"UTF-8\"?>\n");
        sb.append("<audioFormatExtended version=\"ITU-R BS.2076-2\" xmlns:cyr=\"https://cyrilmusic.local/ns\">\n");
        sb.append("  <!-- CyrilMusic ADM export: Cyril room coordinates X=right, Y=up, Z=front (m). -->\n");
        sb.append("  <audioProgramme audioProgrammeID=\"APR_1000\" audioProgrammeName=\"")
                .append(xmlEsc(name)).append("\" audioProgrammeStart=\"00:00:00.00000\" audioProgrammeDuration=\"")
                .append(timeCode(safeFrames, rate)).append("\">\n");
        sb.append("    <audioContentIDRef>ACO_1000</audioContentIDRef>\n  </audioProgramme>\n");
        sb.append("  <audioContent audioContentID=\"ACO_1000\" audioContentName=\"Objects Mix\">\n");
        List<ObjectDef> active = new ArrayList<>();
        if (objects != null) {
            for (ObjectDef d : objects) {
                if (d != null && d.enabled && d.left != null && d.right != null) active.add(d);
            }
        }
        for (int i = 0; i < active.size(); i++) {
            sb.append("    <audioObjectIDRef>AO_").append(String.format(Locale.US, "%04X", 0x1001 + i)).append("</audioObjectIDRef>\n");
        }
        sb.append("  </audioContent>\n");
        for (int i = 0; i < active.size(); i++) {
            ObjectDef d = active.get(i);
            ObjInfo info = analyze(params, d.nx, d.ny, d.nz);
            String oid = String.format(Locale.US, "%04X", 0x1001 + i);
            int fr = d.frames > 0 ? Math.min(d.frames, Math.min(d.left.length, d.right.length))
                    : Math.min(d.left.length, d.right.length);
            sb.append("  <audioObject audioObjectID=\"AO_").append(oid).append("\" audioObjectName=\"")
                    .append(xmlEsc(d.name)).append("\" audioObjectStart=\"").append(timeCode(Math.max(0, d.offset), rate))
                    .append("\" audioObjectDuration=\"").append(timeCode(Math.max(1, fr), rate)).append("\">\n");
            sb.append("    <audioPackFormatIDRef>AP_00011001</audioPackFormatIDRef>\n");
            sb.append("    <audioChannelFormatIDRef>AC_00011001</audioChannelFormatIDRef>\n");
            sb.append("    <audioTrackUIDRef>ATU_").append(oid).append("</audioTrackUIDRef>\n");
            sb.append("    <audioBlockFormat audioBlockFormatID=\"AB_").append(oid)
                    .append("_00000001\" rtime=\"").append(timeCode(Math.max(0, d.offset), rate))
                    .append("\" duration=\"").append(timeCode(Math.max(1, fr), rate)).append("\">\n");
            sb.append("      <cartesian>1</cartesian>\n");
            sb.append("      <position coordinate=\"X\">").append(f3(info.x)).append("</position>\n");
            sb.append("      <position coordinate=\"Y\">").append(f3(info.y)).append("</position>\n");
            sb.append("      <position coordinate=\"Z\">").append(f3(info.z)).append("</position>\n");
            sb.append("      <width>").append(f3(clamp(d.spread, 0f, 1f))).append("</width>\n");
            sb.append("      <height>").append(f3(clamp(d.nearField, 0f, 1f))).append("</height>\n");
            sb.append("      <depth>").append(f3(clamp(d.occlusion, 0f, 1f))).append("</depth>\n");
            sb.append("      <gain>").append(f3(gainLinear(d.gainDb))).append("</gain>\n");
            sb.append("      <objectDivergence><divergence>").append(f3(clamp(d.divergence, 0f, 1f)))
                    .append("</divergence><azimuthRange>0</azimuthRange><positionRange>0.5</positionRange></objectDivergence>\n");
            sb.append("      <channelLock><maxDistance>").append(d.channelLock ? "0.0" : "180.0").append("</maxDistance></channelLock>\n");
            sb.append("      <cyr:zone>").append(f3(clamp(d.zone, 0f, 1f))).append("</cyr:zone>\n");
            sb.append("      <cyr:occlusion>").append(f3(clamp(d.occlusion, 0f, 1f))).append("</cyr:occlusion>\n");
            sb.append("      <cyr:nearField>").append(f3(clamp(d.nearField, 0f, 1f))).append("</cyr:nearField>\n");
            sb.append("    </audioBlockFormat>\n  </audioObject>\n");
        }
        sb.append("  <audioPackFormat audioPackFormatID=\"AP_00011001\" audioPackFormatName=\"Objects\" typeLabel=\"0003\" typeDefinition=\"Objects\">\n");
        sb.append("    <audioChannelFormatIDRef>AC_00011001</audioChannelFormatIDRef>\n  </audioPackFormat>\n");
        sb.append("  <audioChannelFormat audioChannelFormatID=\"AC_00011001\" audioChannelFormatName=\"Object\" typeLabel=\"0003\" typeDefinition=\"Objects\">\n");
        sb.append("    <audioBlockFormat audioBlockFormatID=\"AB_00011001\" rtime=\"00:00:00.00000\" duration=\"")
                .append(timeCode(safeFrames, rate)).append("\">\n");
        sb.append("      <cartesian>1</cartesian>\n      <position coordinate=\"X\">0.000</position>\n")
                .append("      <position coordinate=\"Y\">0.000</position>\n      <position coordinate=\"Z\">0.000</position>\n")
                .append("    </audioBlockFormat>\n  </audioChannelFormat>\n");
        for (int i = 0; i < active.size(); i++) {
            sb.append("  <audioTrackUID UID=\"ATU_").append(String.format(Locale.US, "%04X", 0x1001 + i)).append("\"/>\n");
        }
        sb.append("  <cyr:room width_m=\"").append(f3(rm.w)).append("\" depth_m=\"").append(f3(rm.d))
                .append("\" height_m=\"").append(f3(rm.h)).append("\" rt60_s=\"").append(f3(rm.rt60)).append("\"/>\n");
        sb.append("  <cyr:headTracking yaw_deg=\"").append(f2(params.listenerYaw))
                .append("\" pitch_deg=\"").append(f2(params.listenerPitch))
                .append("\" roll_deg=\"").append(f2(params.listenerRoll)).append("\"/>\n");
        sb.append("</audioFormatExtended>\n");
        return sb.toString();
    }

    /** 生成 DAMF 0.5.1 风格的 YAML 对象元数据（供 truehdd / OpenJOC / Cavern 工作流参考）。 */
    public static String buildDamfYaml(List<ObjectDef> objects, Params p, int rate,
                                       int totalFrames, String title) {
        Params params = p != null ? p : new Params();
        RoomModel rm = roomModel(params);
        Layout lay = params.layout != null ? params.layout : LAYOUT_514;
        StringBuilder sb = new StringBuilder(4096);
        sb.append("format: \"DAMF\"\n");
        sb.append("version: \"0.5.1\"\n");
        sb.append("generator: \"CyrilMusic 4.0.46 CyrSpatial\"\n");
        sb.append("title: \"").append(yamlEsc(title == null ? "" : title)).append("\"\n");
        sb.append("sample_rate: ").append(rate).append("\n");
        sb.append("fps: 24\n");
        sb.append("frames: ").append(Math.max(1, totalFrames)).append("\n");
        sb.append("room:\n  width_m: ").append(f3(rm.w)).append("\n  depth_m: ").append(f3(rm.d))
                .append("\n  height_m: ").append(f3(rm.h)).append("\n  rt60_s: ").append(f3(rm.rt60)).append("\n");
        sb.append("listener:\n  position_m: [0.000, ").append(f3(rm.h * 0.5f)).append(", 0.000]\n")
                .append("  yaw_deg: ").append(f2(params.listenerYaw)).append("\n  pitch_deg: ").append(f2(params.listenerPitch))
                .append("\n  roll_deg: ").append(f2(params.listenerRoll)).append("\n");
        sb.append("bed:\n  layout: \"").append(yamlEsc(lay.id)).append("\"\n  channels: ").append(lay.channels).append("\n  roles: [");
        for (int i = 0; i < lay.roles.length; i++) {
            if (i > 0) sb.append(", ");
            sb.append(lay.roles[i]);
        }
        sb.append("]\n");
        sb.append("objects:\n");
        int idx = 0;
        if (objects != null) {
            for (ObjectDef d : objects) {
                if (d == null || !d.enabled || d.left == null || d.right == null) continue;
                idx++;
                ObjInfo info = analyze(params, d.nx, d.ny, d.nz);
                int fr = d.frames > 0 ? Math.min(d.frames, Math.min(d.left.length, d.right.length))
                        : Math.min(d.left.length, d.right.length);
                sb.append("  - index: ").append(idx).append("\n")
                        .append("    name: \"").append(yamlEsc(d.name)).append("\"\n")
                        .append("    start_frame: ").append(Math.max(0, d.offset)).append("\n")
                        .append("    duration_frames: ").append(Math.max(1, fr)).append("\n")
                        .append("    position_m: [").append(f3(info.x)).append(", ").append(f3(info.y)).append(", ").append(f3(info.z)).append("]\n")
                        .append("    position_normalized: [").append(f3(d.nx)).append(", ").append(f3(d.ny)).append(", ").append(f3(d.nz)).append("]\n")
                        .append("    azimuth_deg: ").append(f2(info.azDeg)).append("\n")
                        .append("    elevation_deg: ").append(f2(info.elDeg)).append("\n")
                        .append("    distance_m: ").append(f3(info.dist)).append("\n")
                        .append("    gain_db: ").append(f2(d.gainDb)).append("\n")
                        .append("    size: ").append(f3(clamp(d.spread, 0f, 1f))).append("\n")
                        .append("    divergence: ").append(f3(clamp(d.divergence, 0f, 1f))).append("\n")
                        .append("    occlusion: ").append(f3(clamp(d.occlusion, 0f, 1f))).append("\n")
                        .append("    near_field: ").append(f3(clamp(d.nearField, 0f, 1f))).append("\n")
                        .append("    zone: ").append(f3(clamp(d.zone, 0f, 1f))).append("\n")
                        .append("    channel_lock: ").append(d.channelLock).append("\n");
            }
        }
        return sb.toString();
    }

    /** 供 UI 生成对象元数据 JSON。 */
    public static String metaEscape(String s) {
        if (s == null) return "";
        StringBuilder sb = new StringBuilder();
        for (int i = 0; i < s.length(); i++) {
            char c = s.charAt(i);
            switch (c) {
                case '\\': sb.append("\\\\"); break;
                case '"': sb.append("\\\""); break;
                case '\n': sb.append("\\n"); break;
                case '\r': sb.append("\\r"); break;
                case '\t': sb.append("\\t"); break;
                default:
                    if (c < 0x20) sb.append(String.format(Locale.US, "\\u%04x", (int) c));
                    else sb.append(c);
            }
        }
        return sb.toString();
    }

    // ------------------------------------------------------------ 小工具 / DSP 单元

    public static float clamp(float v, float lo, float hi) {
        return v < lo ? lo : (v > hi ? hi : v);
    }

    private static float softLimit(float x) {
        float a = Math.abs(x);
        if (a <= 0.92f) return x;
        float y = 0.92f + 0.06f * (1f - (float) Math.exp(-(a - 0.92f) / 0.06f));
        return x < 0f ? -y : y;
    }

    private static void writeAscii(OutputStream out, String s) throws IOException {
        out.write(s.getBytes("US-ASCII"), 0, 4);
    }

    private static void writeIntLE(OutputStream out, long v) throws IOException {
        out.write((int) (v & 0xFF));
        out.write((int) ((v >> 8) & 0xFF));
        out.write((int) ((v >> 16) & 0xFF));
        out.write((int) ((v >> 24) & 0xFF));
    }

    private static void writeShortLE(OutputStream out, int v) throws IOException {
        out.write(v & 0xFF);
        out.write((v >> 8) & 0xFF);
    }

    private static final class Comb {
        final float[] buf;
        int idx;
        float store;

        Comb(int len) {
            buf = new float[Math.max(1, len)];
        }

        float process(float in, float fb, float damp) {
            float out = buf[idx];
            store = out * (1f - damp) + store * damp;
            buf[idx] = in + store * fb;
            idx++;
            if (idx >= buf.length) idx = 0;
            return out;
        }
    }

    private static final class Allpass {
        final float[] buf;
        int idx;

        Allpass(int len) {
            buf = new float[Math.max(1, len)];
        }

        float process(float in, float g) {
            float bufOut = buf[idx];
            float out = -in + bufOut;
            buf[idx] = in + bufOut * g;
            idx++;
            if (idx >= buf.length) idx = 0;
            return out;
        }
    }
}