package com.cyril.app;

import java.util.Locale;

/**
 * 4.0.70：歌词触发词表。按优先级匹配，当前歌词句只命中一类特效。
 * 规则：同一时刻只取歌词中最先出现的一个触发词；触发后 2.5 秒内不再触发下一轮。
 * 英文按独立单词匹配（避免 star 命中 start / rain 命中 train），中文按子串匹配（雪花 / 雪都命中雪）。
 */
public final class CyrLyricFxKeywords {
    public static final int FX_NONE = 0;
    public static final int FX_STAR = 1;
    public static final int FX_RAIN = 2;
    public static final int FX_SNOW = 3;
    public static final int FX_HEART = 4;
    public static final int FX_FIRE = 5;
    public static final int FX_FLOWER = 6;
    public static final int FX_OCEAN = 7;
    public static final int FX_MOON = 8;
    public static final int FX_LIGHT = 9;
    public static final int FX_NIGHT = 10;
    public static final int FX_WIND = 11;
    public static final int FX_THUNDER = 12;
    public static final int FX_DREAM = 13;
    public static final int FX_FIREWORK = 14;
    public static final int FX_CONFETTI = 15;
    public static final int FX_LEAF = 16;
    public static final int FX_BUBBLE = 17;
    public static final int FX_RAINBOW = 18;
    public static final int FX_AURORA = 19;
    public static final int FX_FIREFLY = 20;
    // 4.0.87 新增
    public static final int FX_METEOR = 21;
    public static final int FX_BUTTERFLY = 22;
    public static final int FX_CLOUD = 23;
    public static final int FX_MUSIC = 24;
    public static final int FX_NEON = 25;
    // 4.2.6 新增：真实光影歌词动画
    public static final int FX_SHADOW = 26;
    public static final int FX_SUNSET = 27;
    public static final int FX_EVENING_GLOW = 28;
    // 4.4.0 新增：蒲公英 / 晨雾 / 飞鸟 / 银河
    public static final int FX_DANDELION = 29;
    public static final int FX_MIST = 30;
    public static final int FX_BIRD = 31;
    public static final int FX_MILKYWAY = 32;

    public static final class Trigger {
        public final int fx;
        public final String label;
        public final String example;
        public final String[] words;

        Trigger(int fx, String label, String example, String... words) {
            this.fx = fx;
            this.label = label;
            this.example = example;
            this.words = words;
        }
    }

    private static final Trigger[] TRIGGERS = new Trigger[]{
            new Trigger(FX_SHADOW, "影子", "影子 / 倒影 / 剪影 / 树影 / shadow / silhouette",
                    "shadow", "shadows", "shadowed", "shadowplay", "silhouette", "silhouettes",
                    "影子", "倒影", "剪影", "身影", "树影", "人影", "月影", "暗影", "投影", "残影",
                    "形影", "如影随形", "形影不离", "浮光掠影"),
            new Trigger(FX_SUNSET, "日落", "日落 / 夕阳 / 落日 / 黄昏 / sunset",
                    "sunset", "sunsets", "sundown", "dusk", "twilight", "golden hour", "daybreak",
                    "日落", "落日", "夕阳", "斜阳", "残阳", "黄昏", "日暮", "暮色", "晚照", "日落时分",
                    "日落西山", "夕阳西下", "落日余晖", "落日熔金"),
            new Trigger(FX_EVENING_GLOW, "晚霞", "晚霞 / 彩霞 / 霞光 / 火烧云 / afterglow",
                    "afterglow", "evening glow", "sunset glow", "glowing clouds", "rosy clouds",
                    "晚霞", "彩霞", "红霞", "霞光", "霞彩", "暮霞", "残霞", "火烧云", "余晖", "晚霞满天",
                    "晚霞如画", "霞光万道", "霞光万丈"),
            new Trigger(FX_METEOR, "流星", "流星 / 流星雨 / 划过夜空 / meteor / shooting star",
                    "meteor", "meteors", "meteorite", "comet", "comets", "shooting star", "shooting stars",
                    "falling star", "falling stars",
                    "流星", "流星雨", "流星划", "流星雨夜", "陨石", "陨星", "天外飞星"),
            new Trigger(FX_BUTTERFLY, "蝴蝶", "蝴蝶 / 蝶 / 彩蝶 / butterfly",
                    "butterfly", "butterflies", "butterflys", "moth", "moths",
                    "蝴蝶", "蝶", "彩蝶", "蝶舞", "蝶影", "蝶翼", "蝶恋", "粉蝶", "凤蝶", "化蝶", "蝴蝶飞"),
            new Trigger(FX_CLOUD, "云朵", "云 / 白云 / 云朵 / 云端 / cloud",
                    "cloud", "clouds", "cloudy", "cloudless", "cloudscape", "overcast",
                    "云", "白云", "云朵", "云端", "云层", "云彩", "云雾", "云霞", "浮云", "流云", "乌云",
                    "云海", "云儿", "云中", "云间", "云上", "云淡风轻", "云卷云舒"),
            new Trigger(FX_MUSIC, "音符", "旋律 / 音符 / 琴声 / 歌声 / melody / piano",
                    "music", "musical", "melody", "melodies", "tune", "tunes", "rhythm", "rhythms",
                    "song", "songs", "sing", "sings", "singing", "singer", "piano", "violin", "guitar",
                    "symphony", "lullaby", "humming", "orchestra", "chord", "chords", "note", "notes",
                    "旋律", "音符", "乐符", "琴声", "琴音", "琴键", "钢琴", "吉他", "小提琴", "大提琴",
                    "管弦", "演奏", "弹奏", "奏响", "歌唱", "歌声", "歌曲", "歌谣", "哼唱", "唱歌", "合唱",
                    "独唱", "对唱", "乐章", "乐曲", "乐谱", "节拍", "拍子", "鼓点", "口哨", "笛声", "箫声"),
            new Trigger(FX_NEON, "霓虹", "霓虹 / 霓虹灯 / 赛博 / 激光 / neon / cyber",
                    "neon", "cyber", "cyberpunk", "laser", "lasers", "glitch", "synthwave", "vaporwave",
                    "hologram", "holograms", "holographic", "rave",
                    "霓虹", "霓虹灯", "霓虹色", "霓虹光", "赛博", "赛博朋克", "激光", "镭射", "电子光",
                    "全息", "故障美", "迪斯科灯", "酒吧灯"),
            new Trigger(FX_FIREWORK, "烟花", "烟花 / 烟火 / 焰火 / firework / fireworks",
                    "firework", "fireworks", "firecracker", "firecrackers",
                    "烟花", "烟火", "焰火", "花火", "爆竹", "鞭炮", "礼花", "礼炮"),
            new Trigger(FX_STAR, "星光", "星 / 星星 / 星光 / star / starry / sparkle",
                    "star", "stars", "starry", "starlight", "stardust", "constellation",
                    "sparkle", "sparkles", "sparkling", "twinkle", "twinkles", "twinkling",
                    "glitter", "glittering",
                    "星", "星星", "星光", "星辰", "星空", "星海", "星辉", "星芒", "星愿", "星语", "星梦",
                    "繁星", "小星星", "满天星", "一闪一闪", "闪烁", "闪耀", "璀璨"),
            new Trigger(FX_THUNDER, "雷电", "雷 / 雷电 / 闪电 / thunder / lightning",
                    "thunder", "thunderstorm", "thunderbolt", "lightning", "storm", "storms", "stormy",
                    "雷", "雷电", "雷声", "雷鸣", "雷雨", "打雷", "雷霆", "闪电", "电闪", "风暴", "霹雳"),
            new Trigger(FX_RAIN, "雨滴", "雨 / 下雨 / 雨夜 / rain / rainy",
                    "rain", "rains", "raining", "rainy", "raindrop", "raindrops", "rainstorm", "downpour",
                    "drizzle", "drizzling",
                    "雨", "下雨", "雨滴", "雨点", "雨丝", "雨幕", "雨夜", "雨中", "落雨", "听雨", "烟雨", "梅雨",
                    "大雨", "小雨", "细雨", "暴雨", "阵雨", "雨季", "雨声"),
            new Trigger(FX_SNOW, "雪花", "雪 / 雪花 / 初雪 / snow / snowflake",
                    "snow", "snows", "snowing", "snowy", "snowfall", "snowflake", "snowflakes",
                    "blizzard", "sleet", "frost", "flurry",
                    "雪", "雪花", "雪片", "下雪", "白雪", "初雪", "落雪", "飞雪", "雪落", "雪白", "雪夜",
                    "雪人", "雪景", "雪地", "瑞雪", "吹雪", "融雪", "暴雪", "风雪", "冰雪", "雪绒花"),
            new Trigger(FX_HEART, "爱心", "爱 / 心动 / 思念 / love / heart",
                    "love", "loves", "loved", "lover", "lovers", "loving", "lovely",
                    "heart", "hearts", "heartbeat", "sweetheart", "darling", "dear", "adore",
                    "爱", "爱情", "爱你", "爱人", "恋爱", "心动", "心跳", "心碎", "想念", "思念", "心",
                    "心事", "心愿", "心爱", "心上", "心里", "心中", "心间", "心弦", "心海", "心湖"),
            new Trigger(FX_FIRE, "火焰", "火 / 火焰 / 燃烧 / fire / flame / burning",
                    "fire", "fires", "firelight", "flame", "flames", "burning", "burn", "burns",
                    "blaze", "ember", "embers", "inferno", "flare", "flares", "ignite", "kindle",
                    "火", "火焰", "燃烧", "烈火", "烈焰", "火苗", "火海", "火花", "篝火", "炉火", "火把", "火红",
                    "热情"),
            new Trigger(FX_FLOWER, "花瓣", "花 / 花朵 / 玫瑰 / flower / petal / rose",
                    "flower", "flowers", "bloom", "blooms", "blooming", "blossom", "blossoms",
                    "petal", "petals", "rose", "roses", "lily", "peony",
                    "花", "花朵", "花开", "花落", "花瓣", "花语", "花季", "花香", "花海", "鲜花",
                    "玫瑰", "蔷薇", "绽放", "樱花", "桃花", "梨花", "荷花", "桂花", "梅花", "菊花", "茉莉"),
            new Trigger(FX_OCEAN, "海浪", "海 / 大海 / 海浪 / 浪花 / ocean / wave",
                    "ocean", "oceans", "sea", "seas", "wave", "waves", "tide", "tides", "surf",
                    "river", "rivers", "beach", "shore", "seashore",
                    "海", "大海", "海浪", "海浪声", "海洋", "浪", "波浪", "浪花", "浪潮", "浪涛", "潮水", "潮汐",
                    "海风", "海边", "海水", "海面", "海岸", "深海", "海底", "碧海", "沙滩",
                    "河流", "河水", "湖面", "水波"),
            new Trigger(FX_BUBBLE, "气泡", "气泡 / 泡泡 / 泡沫 / 泡影 / bubble / bubbles",
                    "bubble", "bubbles", "bubbly", "bubblegum",
                    "气泡", "泡泡", "泡沫", "泡影", "水泡", "冒泡", "肥皂泡"),
            new Trigger(FX_MOON, "月光", "月 / 月亮 / 月光 / moon / moonlight",
                    "moon", "moons", "moonlight", "moonshine", "moonlit", "lunar",
                    "月", "月亮", "月光", "明月", "月色", "月夜", "月圆", "月牙", "赏月", "望月", "弯月", "满月"),
            new Trigger(FX_LIGHT, "光芒", "光 / 阳光 / 曙光 / light / shine / sunshine",
                    "light", "lights", "shine", "shines", "shining", "shone", "glow", "glows",
                    "glowing", "bright", "brightness", "sunshine", "sunlight", "sunrise", "sunbeam", "sunray",
                    "ray", "rays", "dawn", "daylight",
                    "光", "光芒", "光亮", "光辉", "光彩", "光影", "光晕", "微光", "柔光", "曙光", "阳光", "日光",
                    "晨光", "霞光", "灯光", "灯火", "亮光", "照亮", "黎明", "日出"),
            new Trigger(FX_NIGHT, "夜空", "夜 / 夜晚 / 今夜 / night / midnight",
                    "night", "nights", "tonight", "midnight", "nighttime", "nightfall", "dusk",
                    "夜", "夜晚", "今夜", "午夜", "深夜", "夜空", "夜色", "夜幕", "夜里", "黑夜", "晚安"),
            new Trigger(FX_WIND, "风", "风 / 微风 / 清风 / wind / breeze",
                    "wind", "winds", "windy", "breeze", "breezes", "gust", "gusts",
                    "风", "微风", "清风", "狂风", "风吹", "风声", "风儿", "风铃", "晚风", "春风", "秋风", "北风",
                    "寒风", "暖风"),
            new Trigger(FX_DREAM, "梦幻", "梦 / 梦想 / 魔法 / dream / magic",
                    "dream", "dreams", "dreaming", "dreamy", "dreamland", "fantasy", "magic", "magical", "illusion",
                    "梦", "梦境", "梦想", "梦幻", "梦中", "梦里", "梦乡", "梦醒", "圆梦", "追梦", "筑梦", "美梦",
                    "魔法", "仙境", "童话"),
            new Trigger(FX_CONFETTI, "彩纸庆贺", "快乐 / 庆祝 / 生日 / happy / celebrate / party",
                    "happy", "happiness", "celebrate", "celebration", "party", "birthday",
                    "joy", "joyful", "cheerful", "congratulations", "congrats", "hooray",
                    "快乐", "高兴", "庆祝", "欢庆", "喜庆", "生日", "派对", "婚礼", "毕业", "新年", "圣诞",
                    "欢呼", "喝彩", "恭喜", "幸福", "喜悦", "雀跃"),
            new Trigger(FX_LEAF, "落叶", "秋 / 秋天 / 落叶 / autumn / leaf / leaves",
                    "autumn", "leaf", "leaves", "maple",
                    "秋", "秋天", "落叶", "枫叶", "枫", "红叶", "秋叶", "枯叶", "飘叶", "梧桐", "银杏",
                    "秋意", "秋色", "金秋"),
            new Trigger(FX_RAINBOW, "彩虹", "彩虹 / 虹 / 七彩 / rainbow",
                    "rainbow", "rainbows", "rainbow-colored", "prism",
                    "彩虹", "虹", "七彩", "虹桥", "虹光", "彩虹桥", "雨后彩虹", "彩练"),
            new Trigger(FX_AURORA, "极光", "极光 / 北极光 / aurora / northern lights",
                    "aurora", "auroras", "northern lights", "polar lights", "aurora borealis",
                    "极光", "北极光", "极夜之光", "欧若拉", "极光之夜", "极光舞"),
            new Trigger(FX_FIREFLY, "萤火", "萤火 / 萤火虫 / 流萤 / firefly / fireflies",
                    "firefly", "fireflies", "fireflys", "glowworm", "glowworms",
                    "萤火", "萤火虫", "流萤", "萤光", "萤火微光", "萤火点点", "提灯萤火"),
            new Trigger(FX_DANDELION, "蒲公英", "蒲公英 / 蒲公英飞 / dandelion",
                    "dandelion", "dandelions", "dandelion seed", "dandelion seeds",
                    "蒲公英", "蒲公英的", "蒲公英飞", "蒲公英种", "绒球花"),
            new Trigger(FX_MIST, "晨雾", "晨雾 / 薄雾 / 雾气 / 云雾 / mist / fog",
                    "mist", "mists", "misty", "fog", "fogs", "foggy", "haze", "hazy",
                    "morning mist", "morning fog", "evening mist",
                    "雾", "薄雾", "晨雾", "夜雾", "浓雾", "大雾", "迷雾", "雾气", "雾霭", "水雾", "云雾",
                    "轻雾", "山雾", "雾蒙蒙", "雾里", "雾中", "雾起", "雾散", "如雾"),
            new Trigger(FX_BIRD, "飞鸟", "飞鸟 / 海鸥 / 白鸽 / 翅膀 / bird / seagull",
                    "bird", "birds", "birdie", "seagull", "seagulls", "gull", "gulls",
                    "dove", "doves", "pigeon", "pigeons", "swallow", "swallows", "flock", "flocks",
                    "wing", "wings", "winged", "soar", "soars", "soaring", "glide", "gliding",
                    "wild goose", "wild geese",
                    "鸟", "飞鸟", "鸟儿", "小鸟", "海鸥", "白鸽", "鸽子", "大雁", "鸿雁", "雁群",
                    "燕子", "春燕", "飞燕", "翅膀", "羽翼", "双翼", "展翅", "飞翔", "翱翔", "盘旋",
                    "迁徙", "归鸟", "鸟群", "百鸟", "候鸟", "飞鸿", "孤雁"),
            new Trigger(FX_MILKYWAY, "银河", "银河 / 星河 / 银河系 / milky way / galaxy",
                    "milky way", "milkyway", "galaxy", "galaxies", "the galaxy",
                    "银河", "银河系", "星河", "星汉", "银汉", "天河", "银河落", "星河滚烫")
    };

    private CyrLyricFxKeywords() { }

    /**
     * 当前歌词句命中的特效 ID；没有命中返回 FX_NONE。
     * 4.0.70：同一句只返回一个特效 —— 取歌词中最先出现的触发词；
     * 同一位置取更长的词（如「花火」优先于「花」），仍相同则按词表优先级取第一个。
     */
    public static int detect(String line) {
        if (line == null) return FX_NONE;
        String lower = line.toLowerCase(Locale.ROOT);
        if (lower.length() == 0) return FX_NONE;
        int bestPos = Integer.MAX_VALUE;
        int bestLen = -1;
        int bestFx = FX_NONE;
        int newPos = Integer.MAX_VALUE;
        int newFx = FX_NONE;
        for (Trigger t : TRIGGERS) {
            for (String kw : t.words) {
                int pos = matchIndex(lower, kw);
                if (pos < 0) continue;
                int len = kw.length();
                if (pos < bestPos || (pos == bestPos && len > bestLen)) {
                    bestPos = pos;
                    bestLen = len;
                    bestFx = t.fx;
                }
                // 4.0.74：彩虹/极光/萤火虫是明确意象词，不应被句首「雨/光/风」等通用单字抢先压掉
                // （例如「雨后看见彩虹」「阳光总在风雨后，请相信有彩虹」应命中彩虹而非雨/光）
                if (isExplicitImagery(t.fx) && pos < newPos) {
                    newPos = pos;
                    newFx = t.fx;
                }
            }
        }
        if (newFx != FX_NONE && (bestFx == FX_RAIN || bestFx == FX_LIGHT || bestFx == FX_WIND)) {
            return newFx;
        }
        return bestFx;
    }

    /** 4.0.74 / 4.0.87：明确意象词，不被句首通用单字（雨/光/风）抢先压掉。 */
    private static boolean isExplicitImagery(int fx) {
        return fx == FX_RAINBOW || fx == FX_AURORA || fx == FX_FIREFLY
                || fx == FX_METEOR || fx == FX_BUTTERFLY || fx == FX_CLOUD
                || fx == FX_MUSIC || fx == FX_NEON
                || fx == FX_SHADOW || fx == FX_SUNSET || fx == FX_EVENING_GLOW
                || fx == FX_DANDELION || fx == FX_MIST || fx == FX_BIRD || fx == FX_MILKYWAY;
    }

    /** 触发词在歌词中的起始下标；英文要求词边界，中文直接子串。 */
    private static int matchIndex(String lower, String kw) {
        if (kw == null || kw.length() == 0) return -1;
        if (!isAscii(kw)) return lower.indexOf(kw);
        int from = 0;
        int n = lower.length();
        int klen = kw.length();
        while (true) {
            int idx = lower.indexOf(kw, from);
            if (idx < 0) return -1;
            int after = idx + klen;
            boolean left = idx == 0 || !isAsciiAlnum(lower.charAt(idx - 1));
            boolean right = after >= n || !isAsciiAlnum(lower.charAt(after));
            if (left && right) return idx;
            from = idx + 1;
        }
    }

    private static boolean isAscii(String s) {
        for (int i = 0; i < s.length(); i++) {
            if (s.charAt(i) > 127) return false;
        }
        return true;
    }

    private static boolean isAsciiAlnum(char c) {
        return (c >= 'a' && c <= 'z') || (c >= '0' && c <= '9');
    }

    /** 设置弹窗里展示的触发词表。 */
    public static String catalog() {
        StringBuilder sb = new StringBuilder();
        for (Trigger t : TRIGGERS) {
            if (sb.length() > 0) sb.append('\n');
            sb.append("· ").append(t.label).append("：").append(t.example);
        }
        return sb.toString();
    }

    public static int triggerCount() {
        return TRIGGERS.length;
    }
}