package com.cyril.app;

import kotlin.Unit;
import kotlin.jvm.functions.Function0;
import kotlin.jvm.functions.Function1;

/** 导出菜单里的一行：点击后把格式串交给原版的 onPick（走它自己的 SAF 流程）。 */
public final class DawExportRow implements Function0<Unit> {
    private final Function1<Object, Unit> onPick;
    private final String fmt;

    public DawExportRow(Function1 onPick, String fmt) {
        //noinspection unchecked
        this.onPick = onPick;
        this.fmt = fmt;
    }

    @Override public Unit invoke() {
        onPick.invoke(fmt);
        return Unit.INSTANCE;
    }
}
