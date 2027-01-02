package androidx.compose.runtime;

/** javac 编译桩：运行时使用 APK 内真实的 androidx.compose.runtime.Composer。 */
public interface Composer {
    void startReplaceableGroup(int key);

    void endReplaceableGroup();
}
