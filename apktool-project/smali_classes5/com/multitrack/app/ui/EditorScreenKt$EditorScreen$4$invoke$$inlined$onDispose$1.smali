.class public final Lcom/multitrack/app/ui/EditorScreenKt$EditorScreen$4$invoke$$inlined$onDispose$1;
.super Ljava/lang/Object;
.source "Effects.kt"

# interfaces
.implements Landroidx/compose/runtime/DisposableEffectResult;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/multitrack/app/ui/EditorScreenKt$EditorScreen$4;->invoke(Landroidx/compose/runtime/DisposableEffectScope;)Landroidx/compose/runtime/DisposableEffectResult;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nEffects.kt\nKotlin\n*S Kotlin\n*F\n+ 1 Effects.kt\nandroidx/compose/runtime/DisposableEffectScope$onDispose$1\n+ 2 EditorScreen.kt\ncom/multitrack/app/ui/EditorScreenKt$EditorScreen$4\n*L\n1#1,497:1\n118#2:498\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0011\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000*\u0001\u0000\u0008\n\u0018\u00002\u00020\u0001J\u0008\u0010\u0002\u001a\u00020\u0003H\u0016\u00a8\u0006\u0004\u00b8\u0006\u0000"
    }
    d2 = {
        "androidx/compose/runtime/DisposableEffectScope$onDispose$1",
        "Landroidx/compose/runtime/DisposableEffectResult;",
        "dispose",
        "",
        "runtime_release"
    }
    k = 0x1
    mv = {
        0x1,
        0x9,
        0x0
    }
    xi = 0x30
.end annotation


# instance fields
.field final synthetic $state$inlined:Lcom/multitrack/app/ui/EditorState;


# direct methods
.method public constructor <init>(Lcom/multitrack/app/ui/EditorState;)V
    .locals 0

    iput-object p1, p0, Lcom/multitrack/app/ui/EditorScreenKt$EditorScreen$4$invoke$$inlined$onDispose$1;->$state$inlined:Lcom/multitrack/app/ui/EditorState;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public dispose()V
    .locals 2

    invoke-static {}, Lcom/cyril/app/CyrUndo;->detach()V

    # 4.1.4：清理编辑器顶部叠加按钮，防止复用 MainActivity 时能量频谱/CYL按钮/电平表残留到播放页
    invoke-static {}, Lcom/cyril/app/DspButton;->detach()V

    invoke-static {}, Lcom/cyril/app/CyrSpectrum;->detach()V

    invoke-static {}, Lcom/cyril/app/CyrChannelMeter;->detach()V

    invoke-static {}, Lcom/cyril/app/CyrMultiChannel;->detach()V

    invoke-static {}, Lcom/cyril/app/CyrFusionFx;->detach()V

    invoke-static {}, Lcom/cyril/app/CyrSpatial;->detach()V

    const/4 v0, 0x0

    iget-object v1, p0, Lcom/multitrack/app/ui/EditorScreenKt$EditorScreen$4$invoke$$inlined$onDispose$1;->$state$inlined:Lcom/multitrack/app/ui/EditorState;

    invoke-virtual {v1}, Lcom/multitrack/app/ui/EditorState;->release()V

    nop

    return-void
.end method
