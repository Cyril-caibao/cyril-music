package kotlin.jvm.functions;

/** javac 编译桩；运行时使用 Kotlin 标准库的 Function1。 */
public interface Function1<P1, R> {
    R invoke(P1 p1);
}
