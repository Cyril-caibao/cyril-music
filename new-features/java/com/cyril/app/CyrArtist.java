package com.cyril.app;

import android.content.Context;

import java.text.Normalizer;
import java.util.HashMap;
import java.util.Locale;
import java.util.Map;

/**
 * 歌手名归一化：把同一歌手的中文名、英文名、常见艺名合并成一个资料库分组。
 * 归一化会去掉空格、点号、连字符、括号等符号，再做别名表匹配；未知歌手保留原名。
 */
public final class CyrArtist {
    private static final String PREFS = "cyr_library";
    private static final String KEY_MERGE = "merge_artist_alias";
    private static final Map<String, String> ALIASES = new HashMap<>();
    private static volatile boolean MERGE = true;

    private CyrArtist() {
    }

    static {
        // 华语主流
        alias("周杰伦", "周杰倫", "Jay Chou", "JayChou", "Chou Chieh-lun");
        alias("林俊杰", "林俊傑", "JJ Lin", "JJLin");
        alias("王力宏", "Leehom Wang", "Leehom");
        alias("陶喆", "陶吉吉", "David Tao", "DavidZ Tao");
        alias("陈奕迅", "陳奕迅", "Eason Chan", "Eason");
        alias("张学友", "張學友", "Jacky Cheung");
        alias("刘德华", "劉德華", "Andy Lau");
        alias("郭富城", "Aaron Kwok");
        alias("黎明", "Leon Lai");
        alias("王菲", "Faye Wong", "王靖雯");
        alias("那英", "Na Ying", "NaYing");
        alias("孙燕姿", "孫燕姿", "Stefanie Sun", "StefanieSun");
        alias("蔡依林", "Jolin Tsai", "Jolin");
        alias("梁静茹", "梁靜茹", "Fish Leong");
        alias("张惠妹", "張惠妹", "A-Mei", "Amei", "Zhang Huimei");
        alias("田馥甄", "Hebe Tien", "Hebe");
        alias("邓紫棋", "鄧紫棋", "G.E.M.", "GEM", "Gloria Tang");
        alias("杨千嬅", "楊千嬅", "Miriam Yeung");
        alias("容祖儿", "容祖兒", "Joey Yung");
        alias("李克勤", "Hacken Lee");
        alias("古巨基", "Leo Ku");
        alias("陈慧琳", "陳慧琳", "Kelly Chen");
        alias("郑秀文", "鄭秀文", "Sammi Cheng");
        alias("谭咏麟", "譚詠麟", "Alan Tam");
        alias("张国荣", "張國榮", "Leslie Cheung");
        alias("梅艳芳", "梅艷芳", "Anita Mui");
        alias("林子祥", "George Lam");
        alias("叶倩文", "葉倩文", "Sally Yeh");
        alias("林忆莲", "林憶蓮", "Sandy Lam");
        alias("王杰", "Dave Wang");
        alias("齐秦", "齊秦", "Chyi Chin");
        alias("张信哲", "張信哲", "Jeff Chang");
        alias("庾澄庆", "庾澄慶", "Harlem Yu");
        alias("伍佰", "Wu Bai", "伍佰 & China Blue");
        alias("张震岳", "張震嶽", "A-Yue", "Chang Chen-yue");
        alias("罗大佑", "羅大佑", "Lo Ta-yu");
        alias("李宗盛", "Jonathan Lee");
        alias("周华健", "周華健", "Wakin Chau");
        alias("赵传", "趙傳", "Chief Chao");
        alias("任贤齐", "任賢齊", "Richie Jen");
        alias("周传雄", "周傳雄", "Steve Chou");
        alias("张宇", "張宇", "Phil Chang");
        alias("游鸿明", "游鴻明", "Chris Yu");
        alias("熊天平", "Panda Hsiung");
        alias("动力火车", "動力火車", "Power Station");
        alias("小虎队", "小虎隊", "Little Tigers");
        alias("五月天", "Mayday");
        alias("苏打绿", "蘇打綠", "Sodagreen", "魚丁糸", "鱼丁糸");
        alias("吴青峰", "吳青峰", "Qing-Feng Wu", "Wu Qingfeng");
        alias("陈绮贞", "陳綺貞", "Cheer Chen");
        alias("张悬", "張懸", "Deserts Chang", "焦安溥");
        alias("蔡健雅", "Tanya Chua");
        alias("戴佩妮", "Penny Tai");
        alias("徐佳莹", "徐佳瑩", "Lala Hsu");
        alias("杨宗纬", "楊宗緯", "Aska Yang");
        alias("萧敬腾", "蕭敬騰", "Jam Hsiao");
        alias("林宥嘉", "Yoga Lin");
        alias("魏如萱", "Waa Wei");
        alias("艾怡良", "Eve Ai");
        alias("陈粒", "陳粒", "Chen Li");
        alias("赵雷", "趙雷", "Zhao Lei");
        alias("宋冬野", "Song Dongye");
        alias("马頔", "馬頔", "Ma Di");
        alias("尧十三", "堯十三", "Yao Shisan");
        alias("房东的猫", "房東的貓", "The Landlord's Cat");
        alias("好妹妹", "好妹妹乐队", "Hao Mei Mei");
        alias("李健", "Li Jian");
        alias("朴树", "樸樹", "Pu Shu");
        alias("许巍", "許巍", "Xu Wei");
        alias("汪峰", "Wang Feng");
        alias("崔健", "Cui Jian");
        alias("郑钧", "鄭鈞", "Zheng Jun");
        alias("张楚", "張楚", "Zhang Chu");
        alias("窦唯", "竇唯", "Dou Wei");
        alias("何勇", "He Yong");
        alias("高晓松", "高曉松", "Gao Xiaosong");
        alias("老狼", "Lao Lang");
        alias("叶蓓", "葉蓓", "Ye Bei");
        alias("水木年华", "水木年華", "Shui Mu Nian Hua");
        alias("李荣浩", "李榮浩", "Li Ronghao");
        alias("薛之谦", "薛之謙", "Joker Xue");
        alias("毛不易", "Mao Buyi", "Mao Buyi");
        alias("周深", "Zhou Shen");
        alias("华晨宇", "華晨宇", "Hua Chenyu");
        alias("张杰", "張傑", "Jason Zhang");
        alias("张靓颖", "張靚穎", "Jane Zhang");
        alias("李宇春", "Chris Lee");
        alias("周笔畅", "周筆暢", "Bibi Zhou");
        alias("张韶涵", "張韶涵", "Angela Chang");
        alias("王心凌", "Cyndi Wang");
        alias("杨丞琳", "楊丞琳", "Rainie Yang");
        alias("徐怀钰", "徐懷鈺", "Yuki Hsu");
        alias("范晓萱", "范曉萱", "Mavis Fan");
        alias("许茹芸", "許茹芸", "Valen Hsu");
        alias("许美静", "許美靜", "Mavis Hee");
        alias("孟庭苇", "孟庭葦", "Meng Ting-wei");
        alias("辛晓琪", "辛曉琪", "Winnie Hsin");
        alias("万芳", "萬芳", "Wan Fang");
        alias("潘越云", "潘越雲", "Michelle Pan");
        alias("齐豫", "齊豫", "Chyi Yu");
        alias("蔡琴", "Tsai Chin");
        alias("费玉清", "費玉清", "Fei Yu-ching");
        alias("邓丽君", "鄧麗君", "Teresa Teng");
        alias("凤飞飞", "鳳飛飛", "Feng Fei-fei");
        alias("甄妮", "Jenny Tseng");
        alias("徐小凤", "徐小鳳", "Paula Tsui");
        alias("汪明荃", "Liza Wang");
        alias("罗文", "羅文", "Roman Tam");
        alias("陈百强", "陳百強", "Danny Chan");
        alias("黄家驹", "黃家駒", "Wong Ka Kui");
        alias("黄贯中", "黃貫中", "Paul Wong");
        alias("黄家强", "黃家強", "Wong Ka Keung");
        alias("叶世荣", "葉世榮", "Yip Sai Wing");
        alias("Beyond", "BEYOND", "Beyond乐队");
        alias("达明一派", "達明一派", "Tat Ming Pair");
        alias("草蜢", "Grasshopper");
        alias("陈慧娴", "陳慧嫻", "Priscilla Chan");
        alias("关淑怡", "關淑怡", "Shirley Kwan");
        alias("彭羚", "Cass Phang");
        alias("王馨平", "Linda Wong");
        alias("黎瑞恩", "Lai Sui-yan");
        alias("汤宝如", "湯寶如", "Karen Tong");
        alias("周慧敏", "Vivian Chow");
        alias("吴倩莲", "吳倩蓮", "Jacklyn Wu");
        alias("杨采妮", "楊采妮", "Charlie Yeung");
        alias("梁咏琪", "梁詠琪", "Gigi Leung");
        alias("陈晓东", "陳曉東", "Daniel Chan");
        alias("谢霆锋", "謝霆鋒", "Nicholas Tse");
        alias("张柏芝", "張柏芝", "Cecilia Cheung");
        alias("陈冠希", "陳冠希", "Edison Chen");
        alias("余文乐", "余文樂", "Shawn Yue");
        alias("陈小春", "陳小春", "Jordan Chan");
        alias("郑伊健", "鄭伊健", "Ekin Cheng");
        alias("林晓峰", "林曉峰", "Jerry Lamb");
        alias("谢天华", "謝天華", "Michael Tse");
        alias("钱嘉乐", "錢嘉樂", "Chin Ka-lok");
        alias("林保怡", "Bowie Lam");
        alias("陈豪", "陳豪", "Moses Chan");
        alias("黎姿", "Gigi Lai");
        alias("佘诗曼", "佘詩曼", "Charmaine Sheh");
        alias("邓萃雯", "鄧萃雯", "Sheren Tang");
        alias("蔡少芬", "Ada Choi");
        alias("陈法蓉", "陳法蓉", "Monica Chan");
        alias("朱茵", "Athena Chu");
        alias("张可颐", "張可頤", "Maggie Cheung");
        alias("郭可盈", "Kenix Kwok");
        alias("宣萱", "Jessica Hsuan");
        alias("陈松伶", "陳松伶", "Nadia Chan");
        alias("袁咏仪", "袁詠儀", "Anita Yuen");
        alias("吴启华", "吳啟華", "Lawrence Ng");
        alias("陶大宇", "Michael Tao");
        alias("欧阳震华", "歐陽震華", "Bobby Au-yeung");
        alias("罗嘉良", "羅嘉良", "Gallen Lo");
        alias("张智霖", "張智霖", "Julian Cheung");

        // 新生代 / 乐队
        alias("A-Lin", "黄丽玲", "黃麗玲", "ALin");
        alias("S.H.E", "SHE", "任家萱", "Selina", "陈嘉桦", "陳嘉樺", "Ella");
        alias("飞儿乐团", "飛兒樂團", "F.I.R.", "FIR");
        alias("信乐团", "信樂團", "Shin Band");
        alias("八三夭", "831");
        alias("告五人", "Accusefive");
        alias("茄子蛋", "EggPlantEgg");
        alias("落日飞车", "落日飛車", "Sunset Rollercoaster");
        alias("Deca Joins", "DecaJoins");
        alias("草东没有派对", "草東沒有派對", "No Party For Cao Dong");
        alias("老王乐队", "老王樂隊", "Your Woman Sleep with Others");
        alias("新裤子", "新褲子", "New Pants");
        alias("痛仰", "Miserable Faith");
        alias("万能青年旅店", "萬能青年旅店", "Omnipotent Youth Society");
        alias("刺猬", "刺蝟", "Hedgehog");
        alias("后海大鲨鱼", "後海大鯊魚", "Queen Sea Big Shark");
        alias("重塑雕像的权利", "重塑雕像的權利", "Re-TROS");
        alias("声音玩具", "聲音玩具", "Sound Toy");
        alias("逃跑计划", "逃跑計劃", "Escape Plan");
        alias("二手玫瑰", "Second Hand Rose");
        alias("杭盖乐队", "杭蓋樂隊", "Hanggai");
        alias("九连真人", "九連真人", "Jiulian Zhenren");
        alias("五条人", "五條人", "Wutiaoren");
        alias("马赛克乐队", "馬賽克樂隊", "Mosaic");
        alias("盘尼西林", "盤尼西林", "Penicillin");
        alias("旅行团", "旅行團", "The LifeJourney");
        alias("海龟先生", "海龜先生", "Mr. Sea Turtle");
        alias("鹿先森乐队", "鹿先森樂隊", "Dear Mr. Deer");
        alias("丢火车", "丟火車", "Lost Train");
        alias("尧十三", "堯十三", "Yao Shisan");
    }

    public static void init(Context c) {
        try {
            MERGE = c.getApplicationContext().getSharedPreferences(PREFS, Context.MODE_PRIVATE)
                    .getBoolean(KEY_MERGE, true);
        } catch (Throwable ignored) {
            MERGE = true;
        }
    }

    public static boolean isMergeEnabled(Context c) {
        init(c);
        return MERGE;
    }

    public static void setMergeEnabled(Context c, boolean value) {
        MERGE = value;
        try {
            c.getApplicationContext().getSharedPreferences(PREFS, Context.MODE_PRIVATE)
                    .edit().putBoolean(KEY_MERGE, value).apply();
        } catch (Throwable ignored) {
        }
    }

    /** 返回用于资料库分组的规范歌手名。 */
    public static String canonical(String raw) {
        if (raw == null) return "未知";
        String trimmed = raw.trim().replace('\u00A0', ' ').replaceAll("\\s+", " ");
        if (trimmed.length() == 0) return "未知";
        if (!MERGE) return trimmed;
        String key = norm(trimmed);
        String hit = ALIASES.get(key);
        if (hit != null) return hit;
        // 有些文件会把英文名加括号/中文名组合，尝试降级匹配。
        String simplified = simplify(key);
        hit = ALIASES.get(simplified);
        if (hit != null) return hit;
        // "Jay Chou (周杰伦)" 这类组合名：只要包含一个已知别名就归并。
        String contained = null;
        int bestLen = 0;
        for (Map.Entry<String, String> e : ALIASES.entrySet()) {
            String alias = e.getKey();
            if (alias.length() < 3) continue;
            if (isLatin(alias) && alias.length() < 4) continue;
            if (simplified.contains(alias) && alias.length() > bestLen) {
                contained = e.getValue();
                bestLen = alias.length();
            }
        }
        if (contained != null) return contained;
        return trimmed;
    }

    private static boolean isLatin(String s) {
        if (s == null || s.length() == 0) return false;
        for (int i = 0; i < s.length(); i++) {
            if (s.charAt(i) > 0x7f) return false;
        }
        return true;
    }

    private static void alias(String canonical, String... names) {
        ALIASES.put(norm(canonical), canonical);
        if (names != null) {
            for (String n : names) {
                if (n == null || n.length() == 0) continue;
                ALIASES.put(norm(n), canonical);
            }
        }
    }

    /** 去掉空格、标点、大小写差异；中文保留。 */
    private static String norm(String s) {
        if (s == null) return "";
        String n = Normalizer.normalize(s, Normalizer.Form.NFKC).toLowerCase(Locale.US);
        StringBuilder b = new StringBuilder(n.length());
        for (int i = 0; i < n.length(); i++) {
            char c = n.charAt(i);
            if (Character.isLetterOrDigit(c)) b.append(c);
        }
        return b.toString();
    }

    /** 常见繁体姓名用字转简体，便于别名命中；只用于匹配，不改显示名。 */
    private static String simplify(String s) {
        return s.replace("傑", "杰").replace("倫", "伦").replace("華", "华")
                .replace("張", "张").replace("學", "学").replace("劉", "刘")
                .replace("陳", "陈").replace("鄧", "邓").replace("孫", "孙")
                .replace("靜", "静").replace("楊", "杨").replace("鄭", "郑")
                .replace("譚", "谭").replace("詠", "咏").replace("國", "国")
                .replace("榮", "荣").replace("艷", "艳").replace("葉", "叶")
                .replace("憶", "忆").replace("蓮", "莲").replace("齊", "齐")
                .replace("趙", "赵").replace("傳", "传").replace("賢", "贤")
                .replace("鴻", "鸿").replace("動", "动").replace("車", "车")
                .replace("蘇", "苏").replace("綠", "绿").replace("吳", "吴")
                .replace("綺", "绮").replace("貞", "贞").replace("懸", "悬")
                .replace("瑩", "莹").replace("緯", "纬").replace("蕭", "萧")
                .replace("騰", "腾").replace("宥", "宥").replace("慶", "庆")
                .replace("傳", "传").replace("賢", "贤").replace("頔", "頔")
                .replace("堯", "尧").replace("東", "东").replace("貓", "猫")
                .replace("樸", "朴").replace("樹", "树").replace("許", "许")
                .replace("鈞", "钧").replace("竇", "窦").replace("曉", "晓")
                .replace("葉", "叶").replace("筆", "笔").replace("暢", "畅")
                .replace("韻", "韵").replace("懷", "怀").replace("鈺", "钰")
                .replace("範", "范").replace("曉", "晓").replace("葦", "苇")
                .replace("萬", "万").replace("雲", "云").replace("費", "费")
                .replace("麗", "丽").replace("鳳", "凤").replace("飛", "飞")
                .replace("羅", "罗").replace("強", "强").replace("駒", "驹")
                .replace("貫", "贯").replace("達", "达").replace("嫻", "娴")
                .replace("關", "关").replace("湯", "汤").replace("寶", "宝")
                .replace("謝", "谢").replace("鋒", "锋").replace("樂", "乐")
                .replace("詩", "诗").replace("頤", "颐").replace("儀", "仪")
                .replace("啟", "启").replace("歐", "欧").replace("陽", "阳")
                .replace("偉", "伟").replace("傑", "杰");
    }
}
