package androidx.compose.runtime;

/** 编译期桩：运行时使用 APK 内真实的 Compose MutableState。 */
public interface MutableState<T> {
    T getValue();
    void setValue(T value);
}
