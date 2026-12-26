package kotlin.jvm.functions;

/** javac 编译桩；运行时使用 Kotlin 标准库的 Function0。 */
public interface Function0<R> {
    R invoke();
}
