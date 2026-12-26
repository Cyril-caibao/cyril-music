.class public final synthetic Lorg/jcodec/containers/mp4/boxes/UdtaBox$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lorg/jcodec/containers/mp4/IBoxFactory;


# instance fields
.field public final synthetic f$0:Lorg/jcodec/containers/mp4/IBoxFactory;


# direct methods
.method public synthetic constructor <init>(Lorg/jcodec/containers/mp4/IBoxFactory;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/jcodec/containers/mp4/boxes/UdtaBox$$ExternalSyntheticLambda0;->f$0:Lorg/jcodec/containers/mp4/IBoxFactory;

    return-void
.end method


# virtual methods
.method public final newBox(Lorg/jcodec/containers/mp4/boxes/Header;)Lorg/jcodec/containers/mp4/boxes/Box;
    .locals 1

    .line 0
    iget-object v0, p0, Lorg/jcodec/containers/mp4/boxes/UdtaBox$$ExternalSyntheticLambda0;->f$0:Lorg/jcodec/containers/mp4/IBoxFactory;

    invoke-static {v0, p1}, Lorg/jcodec/containers/mp4/boxes/UdtaBox;->lambda$setFactory$0(Lorg/jcodec/containers/mp4/IBoxFactory;Lorg/jcodec/containers/mp4/boxes/Header;)Lorg/jcodec/containers/mp4/boxes/Box;

    move-result-object p1

    return-object p1
.end method
