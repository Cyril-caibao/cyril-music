.class public Lorg/jcodec/containers/mp4/boxes/EsdsBox$SL;
.super Lorg/jcodec/containers/mp4/boxes/EsdsBox$Descriptor;
.source "EsdsBox.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/jcodec/containers/mp4/boxes/EsdsBox;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "SL"
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 155
    invoke-static {}, Lorg/jcodec/containers/mp4/boxes/EsdsBox$SL;->tag()I

    move-result v0

    const/4 v1, 0x0

    invoke-direct {p0, v0, v1}, Lorg/jcodec/containers/mp4/boxes/EsdsBox$Descriptor;-><init>(II)V

    .line 156
    return-void
.end method

.method public static tag()I
    .locals 1

    .line 163
    const/4 v0, 0x6

    return v0
.end method


# virtual methods
.method protected doWrite(Ljava/nio/ByteBuffer;)V
    .locals 1
    .param p1, "out"    # Ljava/nio/ByteBuffer;

    .line 159
    const/4 v0, 0x2

    invoke-virtual {p1, v0}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    .line 160
    return-void
.end method
