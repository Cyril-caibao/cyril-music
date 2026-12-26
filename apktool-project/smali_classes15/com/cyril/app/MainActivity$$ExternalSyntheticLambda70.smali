.class public final synthetic Lcom/cyril/app/MainActivity$$ExternalSyntheticLambda70;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lcom/cyril/codec/CyrScanner$Stop;


# instance fields
.field public final synthetic f$0:Lcom/cyril/app/MainActivity;

.field public final synthetic f$1:I


# direct methods
.method public synthetic constructor <init>(Lcom/cyril/app/MainActivity;I)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/cyril/app/MainActivity$$ExternalSyntheticLambda70;->f$0:Lcom/cyril/app/MainActivity;

    iput p2, p0, Lcom/cyril/app/MainActivity$$ExternalSyntheticLambda70;->f$1:I

    return-void
.end method


# virtual methods
.method public final stopped()Z
    .locals 2

    .line 0
    iget-object v0, p0, Lcom/cyril/app/MainActivity$$ExternalSyntheticLambda70;->f$0:Lcom/cyril/app/MainActivity;

    iget v1, p0, Lcom/cyril/app/MainActivity$$ExternalSyntheticLambda70;->f$1:I

    invoke-virtual {v0, v1}, Lcom/cyril/app/MainActivity;->lambda$startTreeScan$29$com-cyril-app-MainActivity(I)Z

    move-result v0

    return v0
.end method
