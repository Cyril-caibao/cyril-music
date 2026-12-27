package androidx.compose.ui.node;

/** 编译期桩：运行时使用 APK classes13.dex 里的真实 DelegatableNode。 */
public interface DelegatableNode {
    androidx.compose.ui.Modifier.Node getNode();
}
