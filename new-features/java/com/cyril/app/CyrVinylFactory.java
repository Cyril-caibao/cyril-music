package com.cyril.app;

import android.content.Context;
import android.view.View;

import java.io.File;

import kotlin.Unit;
import kotlin.jvm.functions.Function1;

/** 4.1.4：给 Compose AndroidView 提供播放页唱片机 View，并在歌曲封面变化时更新。 */
public final class CyrVinylFactory implements Function1<Context, View> {
    private final File file;
    private final float cornerDp;

    public CyrVinylFactory(File file, float cornerDp) {
        this.file = file;
        this.cornerDp = cornerDp;
    }

    @Override
    public View invoke(Context context) {
        try {
            CyrVinylView v = new CyrVinylView(context);
            v.setCornerDp(cornerDp);
            v.setCoverFile(file);
            return v;
        } catch (Throwable t) {
            // 4.1.5：绝不让封面工厂异常穿透到 Compose/applyChanges
            try { return new View(context); } catch (Throwable ignored) { return null; }
        }
    }

    /** AndroidView update 回调：切歌时换封面。 */
    public static final class Updater implements Function1<View, Unit> {
        private final File file;
        private final float cornerDp;

        public Updater(File file, float cornerDp) {
            this.file = file;
            this.cornerDp = cornerDp;
        }

        @Override
        public Unit invoke(View view) {
            if (view instanceof CyrVinylView) {
                CyrVinylView v = (CyrVinylView) view;
                v.setCornerDp(cornerDp);
                v.setCoverFile(file);
            }
            return Unit.INSTANCE;
        }
    }
}