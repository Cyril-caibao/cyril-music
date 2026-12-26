package androidx.compose.ui.unit;

/** 仅编译期桩：运行时由 APK 内 Compose 提供真实实现。 */
public final class TextUnitKt {
    private TextUnitKt() {
    }

    public static long getSp(int v) { return 0L; }

    public static long getSp(float v) { return 0L; }

    public static long getSp(double v) { return 0L; }
}