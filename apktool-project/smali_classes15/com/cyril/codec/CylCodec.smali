.class public final Lcom/cyril/codec/CylCodec;
.super Ljava/lang/Object;
.source "CylCodec.java"


# static fields
.field public static final ERR_OK:I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 17
    const-string v0, "cylcodec"

    invoke-static {v0}, Ljava/lang/System;->loadLibrary(Ljava/lang/String;)V

    .line 18
    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 20
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static encode(Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;[J[JIIII[Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;[F)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 99
    invoke-static/range {p0 .. p12}, Lcom/cyril/codec/CylCodec;->nativeEncode(Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;[J[JIIII[Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;[F)I

    move-result p0

    .line 101
    if-nez p0, :cond_0

    .line 102
    return-void

    .line 101
    :cond_0
    new-instance p1, Ljava/io/IOException;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "CYL \u7f16\u7801\u5931\u8d25("

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p2, ")\uff1a"

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-static {}, Lcom/cyril/codec/CylCodec;->lastError()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public static native lastError()Ljava/lang/String;
.end method

.method public static native nativeClose(J)V
.end method

.method public static native nativeDecodeRangeToWav(JLjava/lang/String;[FIJJ)I
.end method

.method public static native nativeDecodeSeekToWav(JLjava/lang/String;[FJJ)I
.end method

.method public static native nativeDecodeToWav(JLjava/lang/String;[FI)I
.end method

.method public static native nativeEncode(Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;[J[JIIII[Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;[F)I
.end method

.method public static native nativeEncodeEx(Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;[J[JIIII[Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;[F[B[B[B[I[SII)I
.end method

.method public static native nativeMetaBlockCount(Ljava/lang/String;)I
.end method

.method public static native nativeMetaBlockType(Ljava/lang/String;I)I
.end method

.method public static native nativeMetaBlockData(Ljava/lang/String;I)[B
.end method

.method public static native nativeMetaPicture(Ljava/lang/String;)[B
.end method

.method public static native nativeMetaCuesheet(Ljava/lang/String;)[B
.end method

.method public static native nativeMetaApplication(Ljava/lang/String;)[B
.end method

.method public static native nativeMetaPadding(Ljava/lang/String;)I
.end method

.method public static native nativeMetaSeekPoints(Ljava/lang/String;)[J
.end method

.method public static native nativeEncodeCancel()V
.end method

.method public static native nativeEncodeProgress()[J
.end method

.method public static native nativeFrames(J)J
.end method

.method public static native nativeInfo(J[I)I
.end method

.method public static native nativeMetaLyrics(Ljava/lang/String;)Ljava/lang/String;
.end method

.method public static native nativeMetaSummary(Ljava/lang/String;)Ljava/lang/String;
.end method

.method public static native nativeMetaTags(Ljava/lang/String;)[Ljava/lang/String;
.end method

.method public static native nativeOpen(Ljava/lang/String;)J
.end method

.method public static native nativeSetThreads(I)V
.end method

.method public static native nativeStemName(JI)Ljava/lang/String;
.end method

.method public static native nativeStemRange(JI[J)I
.end method

.method public static native nativeVerify(Ljava/lang/String;)I
.end method

.method public static native nativeVerifyProgress()[J
.end method

.method public static verifyOrThrow(Ljava/lang/String;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 105
    invoke-static {p0}, Lcom/cyril/codec/CylCodec;->nativeVerify(Ljava/lang/String;)I

    move-result p0

    .line 106
    if-nez p0, :cond_0

    .line 107
    return-void

    .line 106
    :cond_0
    new-instance v0, Ljava/io/IOException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "CYL \u6821\u9a8c\u5931\u8d25("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v1, ")\uff1a"

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-static {}, Lcom/cyril/codec/CylCodec;->lastError()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
