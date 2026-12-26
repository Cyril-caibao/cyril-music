package com.cyril.app;

import android.content.Context;

import java.util.List;

import kotlin.Unit;
import kotlin.jvm.functions.Function0;

/** 4.0.62：标签编辑弹窗里的「导出封面」按钮。 */
public final class CyrCoverExportClick implements Function0<Unit> {
    private final Context context;
    private final List songs;

    public CyrCoverExportClick(Context context, List songs) {
        this.context = context;
        this.songs = songs;
    }

    @Override
    public Unit invoke() {
        CyrCoverExport.export(context, songs);
        return Unit.INSTANCE;
    }
}
