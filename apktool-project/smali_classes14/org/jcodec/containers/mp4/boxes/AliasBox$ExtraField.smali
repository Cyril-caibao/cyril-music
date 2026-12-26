.class public Lorg/jcodec/containers/mp4/boxes/AliasBox$ExtraField;
.super Ljava/lang/Object;
.source "AliasBox.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/jcodec/containers/mp4/boxes/AliasBox;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "ExtraField"
.end annotation


# instance fields
.field data:[B

.field len:I

.field type:S


# direct methods
.method public constructor <init>(SI[B)V
    .locals 0
    .param p1, "type"    # S
    .param p2, "len"    # I
    .param p3, "bs"    # [B

    .line 64
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 65
    iput-short p1, p0, Lorg/jcodec/containers/mp4/boxes/AliasBox$ExtraField;->type:S

    .line 66
    iput p2, p0, Lorg/jcodec/containers/mp4/boxes/AliasBox$ExtraField;->len:I

    .line 67
    iput-object p3, p0, Lorg/jcodec/containers/mp4/boxes/AliasBox$ExtraField;->data:[B

    .line 68
    return-void
.end method


# virtual methods
.method public toString()Ljava/lang/String;
    .locals 5

    .line 71
    iget-short v0, p0, Lorg/jcodec/containers/mp4/boxes/AliasBox$ExtraField;->type:S

    const/16 v1, 0xe

    if-eq v0, v1, :cond_1

    iget-short v0, p0, Lorg/jcodec/containers/mp4/boxes/AliasBox$ExtraField;->type:S

    const/16 v1, 0xf

    if-ne v0, v1, :cond_0

    goto :goto_0

    :cond_0
    const-string v0, "UTF-8"

    goto :goto_1

    :cond_1
    :goto_0
    const-string v0, "UTF-16"

    :goto_1
    invoke-static {v0}, Ljava/nio/charset/Charset;->forName(Ljava/lang/String;)Ljava/nio/charset/Charset;

    move-result-object v0

    .line 74
    .local v0, "charset":Ljava/nio/charset/Charset;
    new-instance v1, Ljava/lang/String;

    iget-object v2, p0, Lorg/jcodec/containers/mp4/boxes/AliasBox$ExtraField;->data:[B

    const/4 v3, 0x0

    iget v4, p0, Lorg/jcodec/containers/mp4/boxes/AliasBox$ExtraField;->len:I

    invoke-direct {v1, v2, v3, v4, v0}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V

    return-object v1
.end method
