package androidx.compose.ui.node;

import androidx.compose.ui.Modifier;

/** 编译期桩：运行时使用 APK classes13.dex 里的真实 ModifierNodeElement。 */
public abstract class ModifierNodeElement implements Modifier.Element {
    public ModifierNodeElement() { }
    public abstract Modifier.Node create();
    public abstract void update(Modifier.Node node);
    @Override public abstract boolean equals(Object other);
    @Override public abstract int hashCode();
}
