.class public final Lcom/multitrack/app/audio/ImportAudio;
.super Ljava/lang/Object;
.source "ImportAudio.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/multitrack/app/audio/ImportAudio$ImportResult;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nImportAudio.kt\nKotlin\n*S Kotlin\n*F\n+ 1 ImportAudio.kt\ncom/multitrack/app/audio/ImportAudio\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,64:1\n1#2:65\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000<\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0002\n\u0002\u0010\t\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0010\u0007\n\u0002\u0010\u0002\n\u0002\u0008\u0002\u0008\u00c7\u0002\u0018\u00002\u00020\u0001:\u0001\u0012B\u0007\u0008\u0002\u00a2\u0006\u0002\u0010\u0002J@\u0010\u0005\u001a\u0004\u0018\u00010\u00062\u0006\u0010\u0007\u001a\u00020\u00082\u0006\u0010\t\u001a\u00020\n2\u0006\u0010\u000b\u001a\u00020\u000c2\u0008\u0008\u0002\u0010\r\u001a\u00020\u00042\u0014\u0008\u0002\u0010\u000e\u001a\u000e\u0012\u0004\u0012\u00020\u0010\u0012\u0004\u0012\u00020\u00110\u000fR\u000e\u0010\u0003\u001a\u00020\u0004X\u0086T\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u0013"
    }
    d2 = {
        "Lcom/multitrack/app/audio/ImportAudio;",
        "",
        "()V",
        "BIG_FILE_BYTES",
        "",
        "import",
        "Lcom/multitrack/app/audio/ImportAudio$ImportResult;",
        "context",
        "Landroid/content/Context;",
        "uri",
        "Landroid/net/Uri;",
        "displayName",
        "",
        "sizeBytes",
        "onProgress",
        "Lkotlin/Function1;",
        "",
        "",
        "ImportResult",
        "app_debug"
    }
    k = 0x1
    mv = {
        0x1,
        0x9,
        0x0
    }
    xi = 0x30
.end annotation


# static fields
.field public static final $stable:I = 0x0

.field public static final BIG_FILE_BYTES:J = 0x1100000L

.field public static final INSTANCE:Lcom/multitrack/app/audio/ImportAudio;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/multitrack/app/audio/ImportAudio;

    invoke-direct {v0}, Lcom/multitrack/app/audio/ImportAudio;-><init>()V

    sput-object v0, Lcom/multitrack/app/audio/ImportAudio;->INSTANCE:Lcom/multitrack/app/audio/ImportAudio;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 11
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static synthetic import$default(Lcom/multitrack/app/audio/ImportAudio;Landroid/content/Context;Landroid/net/Uri;Ljava/lang/String;JLkotlin/jvm/functions/Function1;ILjava/lang/Object;)Lcom/multitrack/app/audio/ImportAudio$ImportResult;
    .locals 7

    .line 18
    and-int/lit8 p8, p7, 0x8

    if-eqz p8, :cond_0

    .line 22
    const-wide/16 p4, 0x0

    move-wide v4, p4

    goto :goto_0

    .line 18
    :cond_0
    move-wide v4, p4

    :goto_0
    and-int/lit8 p4, p7, 0x10

    if-eqz p4, :cond_1

    .line 23
    sget-object p4, Lcom/multitrack/app/audio/ImportAudio$import$1;->INSTANCE:Lcom/multitrack/app/audio/ImportAudio$import$1;

    move-object p6, p4

    check-cast p6, Lkotlin/jvm/functions/Function1;

    move-object v6, p6

    goto :goto_1

    .line 18
    :cond_1
    move-object v6, p6

    :goto_1
    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    invoke-virtual/range {v0 .. v6}, Lcom/multitrack/app/audio/ImportAudio;->import(Landroid/content/Context;Landroid/net/Uri;Ljava/lang/String;JLkotlin/jvm/functions/Function1;)Lcom/multitrack/app/audio/ImportAudio$ImportResult;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final import(Landroid/content/Context;Landroid/net/Uri;Ljava/lang/String;JLkotlin/jvm/functions/Function1;)Lcom/multitrack/app/audio/ImportAudio$ImportResult;
    .locals 20
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "uri"    # Landroid/net/Uri;
    .param p3, "displayName"    # Ljava/lang/String;
    .param p4, "sizeBytes"    # J
    .param p6, "onProgress"    # Lkotlin/jvm/functions/Function1;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Landroid/net/Uri;",
            "Ljava/lang/String;",
            "J",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Ljava/lang/Float;",
            "Lkotlin/Unit;",
            ">;)",
            "Lcom/multitrack/app/audio/ImportAudio$ImportResult;"
        }
    .end annotation

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move-object/from16 v3, p3

    move-object/from16 v4, p6

    const-string v0, "context"

    invoke-static {v1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "uri"

    invoke-static {v2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "displayName"

    invoke-static {v3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "onProgress"

    invoke-static {v4, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const v0, 0x3d4ccccd    # 0.05f

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    invoke-interface {v4, v0}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    invoke-static {v1, v2, v3}, Lcom/cyril/app/CyrFfmpeg;->decodePcm(Landroid/content/Context;Landroid/net/Uri;Ljava/lang/String;)Lcom/multitrack/app/audio/PcmBuffer;

    move-result-object v5

    if-eqz v5, :cond_ffmpeg_fallback

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    invoke-interface {v4, v1}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v0, Lcom/multitrack/app/audio/ImportAudio$ImportResult;

    invoke-direct {v0, v5, v3}, Lcom/multitrack/app/audio/ImportAudio$ImportResult;-><init>(Lcom/multitrack/app/audio/PcmBuffer;Ljava/lang/String;)V

    return-object v0

    :cond_ffmpeg_fallback
    const/4 v5, 0x0

    .line 26
    .local v5, "pcm":Lcom/multitrack/app/audio/PcmBuffer;
    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v3, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    const-string v6, "toLowerCase(...)"

    invoke-static {v0, v6}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    move-object v6, v0

    .line 29
    .local v6, "name":Ljava/lang/String;
    const-string v0, ".wav"

    const/4 v7, 0x0

    const/4 v8, 0x2

    const/4 v9, 0x0

    invoke-static {v6, v0, v7, v8, v9}, Lkotlin/text/StringsKt;->endsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 30
    const v0, 0x3ca3d70a    # 0.02f

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    invoke-interface {v4, v0}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    .line 31
    nop

    .line 32
    :try_start_0
    invoke-virtual/range {p1 .. p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    invoke-virtual {v0, v2}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    move-result-object v0

    if-eqz v0, :cond_0

    move-object v10, v0

    check-cast v10, Ljava/io/Closeable;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :try_start_1
    move-object v0, v10

    check-cast v0, Ljava/io/InputStream;

    .line 65
    .local v0, "it":Ljava/io/InputStream;
    const/4 v11, 0x0

    .line 32
    .local v11, "$i$a$-use-ImportAudio$import$bytes$1":I
    invoke-static {v0}, Lkotlin/io/ByteStreamsKt;->readBytes(Ljava/io/InputStream;)[B

    move-result-object v12
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .end local v0    # "it":Ljava/io/InputStream;
    .end local v11    # "$i$a$-use-ImportAudio$import$bytes$1":I
    :try_start_2
    invoke-static {v10, v9}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    goto :goto_0

    :catchall_0
    move-exception v0

    move-object v11, v0

    .end local v5    # "pcm":Lcom/multitrack/app/audio/PcmBuffer;
    .end local v6    # "name":Ljava/lang/String;
    .end local p1    # "context":Landroid/content/Context;
    .end local p2    # "uri":Landroid/net/Uri;
    .end local p3    # "displayName":Ljava/lang/String;
    .end local p4    # "sizeBytes":J
    .end local p6    # "onProgress":Lkotlin/jvm/functions/Function1;
    :try_start_3
    throw v11
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .restart local v5    # "pcm":Lcom/multitrack/app/audio/PcmBuffer;
    .restart local v6    # "name":Ljava/lang/String;
    .restart local p1    # "context":Landroid/content/Context;
    .restart local p2    # "uri":Landroid/net/Uri;
    .restart local p3    # "displayName":Ljava/lang/String;
    .restart local p4    # "sizeBytes":J
    .restart local p6    # "onProgress":Lkotlin/jvm/functions/Function1;
    :catchall_1
    move-exception v0

    move-object v12, v0

    :try_start_4
    invoke-static {v10, v11}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .end local v5    # "pcm":Lcom/multitrack/app/audio/PcmBuffer;
    .end local v6    # "name":Ljava/lang/String;
    .end local p1    # "context":Landroid/content/Context;
    .end local p2    # "uri":Landroid/net/Uri;
    .end local p3    # "displayName":Ljava/lang/String;
    .end local p4    # "sizeBytes":J
    .end local p6    # "onProgress":Lkotlin/jvm/functions/Function1;
    throw v12
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0

    .restart local v5    # "pcm":Lcom/multitrack/app/audio/PcmBuffer;
    .restart local v6    # "name":Ljava/lang/String;
    .restart local p1    # "context":Landroid/content/Context;
    .restart local p2    # "uri":Landroid/net/Uri;
    .restart local p3    # "displayName":Ljava/lang/String;
    .restart local p4    # "sizeBytes":J
    .restart local p6    # "onProgress":Lkotlin/jvm/functions/Function1;
    :cond_0
    move-object v12, v9

    goto :goto_0

    .line 33
    :catch_0
    move-exception v0

    .line 34
    .local v0, "e":Ljava/lang/Exception;
    move-object v12, v9

    .line 31
    .end local v0    # "e":Ljava/lang/Exception;
    :goto_0
    move-object v0, v12

    .line 36
    .local v0, "bytes":[B
    const/high16 v10, 0x3e800000    # 0.25f

    invoke-static {v10}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v10

    invoke-interface {v4, v10}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    .line 37
    if-eqz v0, :cond_2

    array-length v10, v0

    const/4 v11, 0x1

    if-nez v10, :cond_1

    move v10, v11

    goto :goto_1

    :cond_1
    move v10, v7

    :goto_1
    xor-int/2addr v10, v11

    if-eqz v10, :cond_2

    .line 38
    sget-object v10, Lcom/multitrack/app/audio/WavCodec;->INSTANCE:Lcom/multitrack/app/audio/WavCodec;

    invoke-virtual {v10, v0}, Lcom/multitrack/app/audio/WavCodec;->decodeWav([B)Lcom/multitrack/app/audio/PcmBuffer;

    move-result-object v5

    .line 43
    .end local v0    # "bytes":[B
    :cond_2
    if-nez v5, :cond_3

    .line 44
    sget-object v0, Lcom/multitrack/app/audio/CompressedDecoder;->INSTANCE:Lcom/multitrack/app/audio/CompressedDecoder;

    new-instance v10, Lcom/multitrack/app/audio/ImportAudio$import$2;

    invoke-direct {v10, v4}, Lcom/multitrack/app/audio/ImportAudio$import$2;-><init>(Lkotlin/jvm/functions/Function1;)V

    check-cast v10, Lkotlin/jvm/functions/Function1;

    invoke-virtual {v0, v1, v2, v10}, Lcom/multitrack/app/audio/CompressedDecoder;->decode(Landroid/content/Context;Landroid/net/Uri;Lkotlin/jvm/functions/Function1;)Lcom/multitrack/app/audio/PcmBuffer;

    move-result-object v5

    .line 48
    :cond_3
    if-eqz v5, :cond_7

    invoke-virtual {v5}, Lcom/multitrack/app/audio/PcmBuffer;->getFrames()I

    move-result v0

    if-gtz v0, :cond_4

    goto :goto_2

    .line 49
    :cond_4
    const v0, 0x3f6b851f    # 0.92f

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    invoke-interface {v4, v0}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    .line 52
    invoke-virtual {v5}, Lcom/multitrack/app/audio/PcmBuffer;->getSampleRate()I

    move-result v0

    const v10, 0xac44

    if-eq v0, v10, :cond_5

    .line 53
    invoke-virtual {v5}, Lcom/multitrack/app/audio/PcmBuffer;->getLeft()[F

    move-result-object v0

    invoke-virtual {v5}, Lcom/multitrack/app/audio/PcmBuffer;->getRight()[F

    move-result-object v11

    invoke-virtual {v5}, Lcom/multitrack/app/audio/PcmBuffer;->getSampleRate()I

    move-result v12

    invoke-static {v0, v11, v12, v10}, Lcom/multitrack/app/audio/DspKt;->resampleToRate([F[FII)Lcom/multitrack/app/audio/StereoBuffer;

    move-result-object v0

    .line 54
    .local v0, "res":Lcom/multitrack/app/audio/StereoBuffer;
    new-instance v19, Lcom/multitrack/app/audio/PcmBuffer;

    invoke-virtual {v0}, Lcom/multitrack/app/audio/StereoBuffer;->getLeft()[F

    move-result-object v13

    invoke-virtual {v0}, Lcom/multitrack/app/audio/StereoBuffer;->getRight()[F

    move-result-object v14

    invoke-virtual {v0}, Lcom/multitrack/app/audio/StereoBuffer;->getLeft()[F

    move-result-object v10

    array-length v15, v10

    const/16 v17, 0x20

    const/16 v18, 0x0

    const v11, 0xac44

    const/4 v12, 0x2

    const/16 v16, 0x0

    move-object/from16 v10, v19

    invoke-direct/range {v10 .. v18}, Lcom/multitrack/app/audio/PcmBuffer;-><init>(II[F[FILkotlin/Triple;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    move-object/from16 v5, v19

    .line 57
    .end local v0    # "res":Lcom/multitrack/app/audio/StereoBuffer;
    :cond_5
    invoke-virtual {v5}, Lcom/multitrack/app/audio/PcmBuffer;->getPeaks()Lkotlin/Triple;

    move-result-object v0

    if-nez v0, :cond_6

    .line 58
    sget-object v0, Lcom/multitrack/app/audio/PeakExtractor;->INSTANCE:Lcom/multitrack/app/audio/PeakExtractor;

    invoke-static {v0, v5, v7, v8, v9}, Lcom/multitrack/app/audio/PeakExtractor;->computeAllParallel$default(Lcom/multitrack/app/audio/PeakExtractor;Lcom/multitrack/app/audio/PcmBuffer;IILjava/lang/Object;)Lkotlin/Triple;

    move-result-object v0

    invoke-virtual {v5, v0}, Lcom/multitrack/app/audio/PcmBuffer;->setPeaks(Lkotlin/Triple;)V

    .line 60
    :cond_6
    const/high16 v0, 0x3f800000    # 1.0f

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    invoke-interface {v4, v0}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    .line 61
    new-instance v0, Lcom/multitrack/app/audio/ImportAudio$ImportResult;

    invoke-direct {v0, v5, v3}, Lcom/multitrack/app/audio/ImportAudio$ImportResult;-><init>(Lcom/multitrack/app/audio/PcmBuffer;Ljava/lang/String;)V

    return-object v0

    .line 48
    :cond_7
    :goto_2
    return-object v9
.end method
