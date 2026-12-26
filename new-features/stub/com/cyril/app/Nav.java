package com.cyril.app;

import android.content.Context;
import android.widget.Button;

/** 编译期桩：运行时使用 classes15.dex 中的真实 Nav。 */
final class Nav {
    static final int PLAY = 0, CYL = 1, CYR = 2;
    static void mark(int cur, Button play, Button cyl, Button cyr) {}
    static void openPlayer(Context c) {}
    static void openDaw(Context c) {}
    static void openCyr(Context c) {}
}
