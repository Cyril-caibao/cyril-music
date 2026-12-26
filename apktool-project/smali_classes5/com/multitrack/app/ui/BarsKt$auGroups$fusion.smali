.class final Lcom/multitrack/app/ui/BarsKt$auGroups$fusion;
.super Lkotlin/jvm/internal/Lambda;
.source "Bars.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function0;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/multitrack/app/ui/BarsKt;->auGroups(Lcom/multitrack/app/ui/EditorState;)Ljava/util/List;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/jvm/internal/Lambda;",
        "Lkotlin/jvm/functions/Function0<",
        "Lkotlin/Unit;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic $id:Ljava/lang/String;

.field final synthetic $state:Lcom/multitrack/app/ui/EditorState;


# direct methods
.method constructor <init>(Lcom/multitrack/app/ui/EditorState;Ljava/lang/String;)V
    .locals 1

    iput-object p1, p0, Lcom/multitrack/app/ui/BarsKt$auGroups$fusion;->$state:Lcom/multitrack/app/ui/EditorState;

    iput-object p2, p0, Lcom/multitrack/app/ui/BarsKt$auGroups$fusion;->$id:Ljava/lang/String;

    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke()Ljava/lang/Object;
    .locals 1

    invoke-virtual {p0}, Lcom/multitrack/app/ui/BarsKt$auGroups$fusion;->invoke()V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method public final invoke()V
    .locals 3

    iget-object v0, p0, Lcom/multitrack/app/ui/BarsKt$auGroups$fusion;->$state:Lcom/multitrack/app/ui/EditorState;

    iget-object v1, p0, Lcom/multitrack/app/ui/BarsKt$auGroups$fusion;->$id:Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/cyril/app/CyrFusionFx;->openById(Ljava/lang/Object;Ljava/lang/String;)V

    return-void
.end method