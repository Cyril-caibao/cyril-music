package kotlin;

/**
 * javac 编译桩：仅用于解析签名，运行时使用 Kotlin 标准库真实的 kotlin.Triple。
 * 注意：真实 Kotlin Triple 的 first/second/third 字段是 private final，
 * 只能通过 getFirst()/getSecond()/getThird() 访问；写 public 字段会导致
 * DEX 直接 iget 私有字段，在 Android 上运行时报 IllegalAccessError。
 */
public final class Triple<A, B, C> {
    private final A first;
    private final B second;
    private final C third;

    public Triple(A a, B b, C c) {
        this.first = a;
        this.second = b;
        this.third = c;
    }

    public A getFirst() { return first; }
    public B getSecond() { return second; }
    public C getThird() { return third; }
}
