package kotlin;

/** javac 编译桩；运行时使用 Kotlin 标准库的 kotlin.Unit。 */
public final class Unit {
    public static final Unit INSTANCE = new Unit();
    private Unit() { }
}
