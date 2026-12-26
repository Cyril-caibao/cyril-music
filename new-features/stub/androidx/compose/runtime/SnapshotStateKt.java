package androidx.compose.runtime;

/** 编译期桩：运行时使用 APK classes13.dex 里真实的 SnapshotStateKt。 */
public final class SnapshotStateKt {
    public static <T> MutableState<T> mutableStateOf(T value, SnapshotMutationPolicy<T> policy) { return null; }
    public static <T> SnapshotMutationPolicy<T> structuralEqualityPolicy() { return null; }
}
