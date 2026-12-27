package androidx.compose.ui;

/** 编译期桩：运行时使用 APK classes.dex 里的真实 Modifier / Modifier$Node / Modifier$Element。 */
public interface Modifier {
    Modifier then(Modifier other);

    interface Element extends Modifier {
        @Override default Modifier then(Modifier other) { return this; }
    }

    abstract class Node implements androidx.compose.ui.node.DelegatableNode {
        public Node() { }
        @Override public Node getNode() { return this; }
        public void onAttach() { }
        public void onDetach() { }
        public void onReset() { }
    }
}
