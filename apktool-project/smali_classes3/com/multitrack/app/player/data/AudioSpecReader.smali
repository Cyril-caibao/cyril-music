.class public final Lcom/multitrack/app/player/data/AudioSpecReader;
.super Ljava/lang/Object;
.source "AudioSpec.kt"


# annotations
.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nAudioSpec.kt\nKotlin\n*S Kotlin\n*F\n+ 1 AudioSpec.kt\ncom/multitrack/app/player/data/AudioSpecReader\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,186:1\n1#2:187\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u00007\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0002\n\u0002\u0010\u000e\n\u0000\n\u0002\u0008\u0007\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0008\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\t\n\u0000*\u0001\u0006\u0008\u00c7\u0002\u0018\u00002\u00020\u0001B\u0007\u0008\u0002\u00a2\u0006\u0002\u0010\u0002J\u0014\u0010\u0008\u001a\u0004\u0018\u00010\u00042\u0008\u0010\t\u001a\u0004\u0018\u00010\u0004H\u0002J\u001a\u0010\n\u001a\u00020\u00042\u0006\u0010\u000b\u001a\u00020\u00042\u0008\u0010\t\u001a\u0004\u0018\u00010\u0004H\u0002J\u000e\u0010\u000c\u001a\u00020\r2\u0006\u0010\u000e\u001a\u00020\u000fJ\u001c\u0010\u0010\u001a\u00020\u0011*\u00020\u00122\u0006\u0010\u0013\u001a\u00020\u00042\u0006\u0010\u0014\u001a\u00020\u0011H\u0002J\u001c\u0010\u0015\u001a\u00020\u0016*\u00020\u00122\u0006\u0010\u0013\u001a\u00020\u00042\u0006\u0010\u0014\u001a\u00020\u0016H\u0002R\u000e\u0010\u0003\u001a\u00020\u0004X\u0082T\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u0005\u001a\u00020\u0006X\u0082\u0004\u00a2\u0006\u0004\n\u0002\u0010\u0007\u00a8\u0006\u0017"
    }
    d2 = {
        "Lcom/multitrack/app/player/data/AudioSpecReader;",
        "",
        "()V",
        "KEY_BITS_PER_SAMPLE",
        "",
        "cache",
        "com/multitrack/app/player/data/AudioSpecReader$cache$1",
        "Lcom/multitrack/app/player/data/AudioSpecReader$cache$1;",
        "codecFromMime",
        "mime",
        "containerName",
        "ext",
        "read",
        "Lcom/multitrack/app/player/data/AudioSpec;",
        "song",
        "Lcom/multitrack/app/player/data/SongEntity;",
        "getIntOr",
        "",
        "Landroid/media/MediaFormat;",
        "key",
        "def",
        "getLongOr",
        "",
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

.field public static final INSTANCE:Lcom/multitrack/app/player/data/AudioSpecReader;

.field private static final KEY_BITS_PER_SAMPLE:Ljava/lang/String; = "bits-per-sample"

.field private static final cache:Lcom/multitrack/app/player/data/AudioSpecReader$cache$1;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/multitrack/app/player/data/AudioSpecReader;

    invoke-direct {v0}, Lcom/multitrack/app/player/data/AudioSpecReader;-><init>()V

    sput-object v0, Lcom/multitrack/app/player/data/AudioSpecReader;->INSTANCE:Lcom/multitrack/app/player/data/AudioSpecReader;

    .line 56
    new-instance v0, Lcom/multitrack/app/player/data/AudioSpecReader$cache$1;

    invoke-direct {v0}, Lcom/multitrack/app/player/data/AudioSpecReader$cache$1;-><init>()V

    sput-object v0, Lcom/multitrack/app/player/data/AudioSpecReader;->cache:Lcom/multitrack/app/player/data/AudioSpecReader$cache$1;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 54
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private final codecFromMime(Ljava/lang/String;)Ljava/lang/String;
    .locals 1
    .param p1, "mime"    # Ljava/lang/String;

    .line 159
    if-eqz p1, :cond_8

    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result v0

    sparse-switch v0, :sswitch_data_0

    goto/16 :goto_0

    :sswitch_0
    const-string v0, "audio/opus"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    goto/16 :goto_0

    .line 164
    :cond_0
    const-string v0, "Opus"

    goto/16 :goto_1

    .line 159
    :sswitch_1
    const-string v0, "audio/mpeg"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    goto :goto_0

    .line 160
    :cond_1
    const-string v0, "MPEG \u97f3\u9891 (MP3)"

    goto :goto_1

    .line 159
    :sswitch_2
    const-string v0, "audio/flac"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_6

    goto :goto_0

    :sswitch_3
    const-string v0, "audio/alac"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2

    goto :goto_0

    .line 163
    :cond_2
    const-string v0, "ALAC"

    goto :goto_1

    .line 159
    :sswitch_4
    const-string v0, "audio/raw"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3

    goto :goto_0

    .line 166
    :cond_3
    const-string v0, "PCM"

    goto :goto_1

    .line 159
    :sswitch_5
    const-string v0, "audio/mp4a-latm"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_4

    goto :goto_0

    .line 161
    :cond_4
    const-string v0, "AAC"

    goto :goto_1

    .line 159
    :sswitch_6
    const-string v0, "audio/vorbis"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_5

    goto :goto_0

    .line 165
    :cond_5
    const-string v0, "Vorbis"

    goto :goto_1

    .line 159
    :sswitch_7
    const-string v0, "audio/x-flac"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_6

    goto :goto_0

    .line 162
    :cond_6
    const-string v0, "FLAC"

    goto :goto_1

    .line 159
    :sswitch_8
    const-string v0, "audio/x-ms-wma"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_7

    goto :goto_0

    .line 167
    :cond_7
    const-string v0, "WMA"

    goto :goto_1

    .line 168
    :cond_8
    :goto_0
    const/4 v0, 0x0

    .line 169
    :goto_1
    return-object v0

    :sswitch_data_0
    .sparse-switch
        -0x7309cb4e -> :sswitch_8
        -0x3c11ec0a -> :sswitch_7
        -0x3bd43e14 -> :sswitch_6
        -0x3313c2e -> :sswitch_5
        0xb26d66f -> :sswitch_4
        0x59ac6426 -> :sswitch_3
        0x59aeaa01 -> :sswitch_2
        0x59b1e81e -> :sswitch_1
        0x59b2d2d8 -> :sswitch_0
    .end sparse-switch
.end method

.method private final containerName(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 3
    .param p1, "ext"    # Ljava/lang/String;
    .param p2, "mime"    # Ljava/lang/String;

    .line 171
    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result v0

    const-string v1, "AIFF"

    sparse-switch v0, :sswitch_data_0

    :goto_0
    goto/16 :goto_1

    :sswitch_0
    const-string v0, "WAVE"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3

    goto :goto_0

    :sswitch_1
    const-string v0, "OPUS"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 178
    :cond_0
    const-string v1, "Ogg/Opus"

    goto/16 :goto_2

    .line 171
    :sswitch_2
    const-string v1, "FLAC"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    goto :goto_0

    .line 172
    :cond_1
    goto/16 :goto_2

    .line 171
    :sswitch_3
    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_9

    goto :goto_0

    :sswitch_4
    const-string v0, "WMA"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2

    goto :goto_0

    .line 179
    :cond_2
    const-string v1, "ASF"

    goto/16 :goto_2

    .line 171
    :sswitch_5
    const-string v0, "WAV"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3

    goto :goto_0

    .line 176
    :cond_3
    const-string v1, "RIFF/WAVE"

    goto/16 :goto_2

    .line 171
    :sswitch_6
    const-string v0, "OGG"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_4

    goto :goto_0

    .line 177
    :cond_4
    const-string v1, "Ogg"

    goto/16 :goto_2

    .line 171
    :sswitch_7
    const-string v0, "MP4"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_6

    goto :goto_0

    :sswitch_8
    const-string v0, "MP3"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_5

    goto :goto_0

    .line 173
    :cond_5
    const-string v1, "MPEG \u97f3\u9891"

    goto/16 :goto_2

    .line 171
    :sswitch_9
    const-string v0, "M4A"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_6

    goto :goto_0

    .line 174
    :cond_6
    const-string v1, "MPEG-4"

    goto :goto_2

    .line 171
    :sswitch_a
    const-string v0, "DSF"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_7

    goto :goto_0

    :sswitch_b
    const-string v0, "DFF"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_7

    goto/16 :goto_0

    .line 182
    :cond_7
    const-string v1, "DSD"

    goto :goto_2

    .line 171
    :sswitch_c
    const-string v0, "APE"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_8

    goto/16 :goto_0

    .line 180
    :cond_8
    const-string v1, "Monkey\'s Audio"

    goto :goto_2

    .line 171
    :sswitch_d
    const-string v0, "AIF"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_9

    goto/16 :goto_0

    .line 181
    :cond_9
    goto :goto_2

    .line 171
    :sswitch_e
    const-string v0, "AAC"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_a

    goto/16 :goto_0

    .line 175
    :cond_a
    const-string v1, "ADTS AAC"

    goto :goto_2

    .line 183
    :goto_1
    if-eqz p2, :cond_b

    const/16 v0, 0x2f

    const/4 v1, 0x2

    const/4 v2, 0x0

    invoke-static {p2, v0, v2, v1, v2}, Lkotlin/text/StringsKt;->substringAfter$default(Ljava/lang/String;CLjava/lang/String;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_b

    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v0, v1}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v1

    const-string v0, "toUpperCase(...)"

    invoke-static {v1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    if-nez v1, :cond_c

    :cond_b
    move-object v1, p1

    .line 184
    :cond_c
    :goto_2
    return-object v1

    :sswitch_data_0
    .sparse-switch
        0xfc23 -> :sswitch_e
        0xfd1e -> :sswitch_d
        0xfdf6 -> :sswitch_c
        0x10804 -> :sswitch_b
        0x10997 -> :sswitch_a
        0x1279a -> :sswitch_9
        0x12af0 -> :sswitch_8
        0x12af1 -> :sswitch_7
        0x1316f -> :sswitch_6
        0x14ecc -> :sswitch_5
        0x1502b -> :sswitch_4
        0x1ea6e8 -> :sswitch_3
        0x20f768 -> :sswitch_2
        0x25203f -> :sswitch_1
        0x288af9 -> :sswitch_0
    .end sparse-switch
.end method

.method private final getIntOr(Landroid/media/MediaFormat;Ljava/lang/String;I)I
    .locals 3
    .param p1, "$this$getIntOr"    # Landroid/media/MediaFormat;
    .param p2, "key"    # Ljava/lang/String;
    .param p3, "def"    # I

    .line 154
    invoke-virtual {p1, p2}, Landroid/media/MediaFormat;->containsKey(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    :try_start_0
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v0, p1

    .line 187
    .local v0, "$this$getIntOr_u24lambda_u2421":Landroid/media/MediaFormat;
    const/4 v1, 0x0

    .line 154
    .local v1, "$i$a$-runCatching-AudioSpecReader$getIntOr$1":I
    invoke-virtual {v0, p2}, Landroid/media/MediaFormat;->getInteger(Ljava/lang/String;)I

    move-result v2

    .end local v0    # "$this$getIntOr_u24lambda_u2421":Landroid/media/MediaFormat;
    .end local v1    # "$i$a$-runCatching-AudioSpecReader$getIntOr$1":I
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    sget-object v1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    :goto_0
    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {v0}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    move-object v0, v1

    :cond_0
    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v0

    goto :goto_1

    :cond_1
    move v0, p3

    :goto_1
    return v0
.end method

.method private final getLongOr(Landroid/media/MediaFormat;Ljava/lang/String;J)J
    .locals 4
    .param p1, "$this$getLongOr"    # Landroid/media/MediaFormat;
    .param p2, "key"    # Ljava/lang/String;
    .param p3, "def"    # J

    .line 157
    invoke-virtual {p1, p2}, Landroid/media/MediaFormat;->containsKey(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    :try_start_0
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v0, p1

    .line 187
    .local v0, "$this$getLongOr_u24lambda_u2422":Landroid/media/MediaFormat;
    const/4 v1, 0x0

    .line 157
    .local v1, "$i$a$-runCatching-AudioSpecReader$getLongOr$1":I
    invoke-virtual {v0, p2}, Landroid/media/MediaFormat;->getLong(Ljava/lang/String;)J

    move-result-wide v2

    .end local v0    # "$this$getLongOr_u24lambda_u2422":Landroid/media/MediaFormat;
    .end local v1    # "$i$a$-runCatching-AudioSpecReader$getLongOr$1":I
    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    sget-object v1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    :goto_0
    invoke-static {p3, p4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-static {v0}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    move-object v0, v1

    :cond_0
    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->longValue()J

    move-result-wide v0

    goto :goto_1

    :cond_1
    move-wide v0, p3

    :goto_1
    return-wide v0
.end method


# virtual methods
.method public final read(Lcom/multitrack/app/player/data/SongEntity;)Lcom/multitrack/app/player/data/AudioSpec;
    .locals 43
    .param p1, "song"    # Lcom/multitrack/app/player/data/SongEntity;

    move-object/from16 v1, p0

    const-string v0, "song"

    move-object/from16 v2, p1

    invoke-static {v2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    move-object/from16 v0, p1
    invoke-static {v0}, Lcom/cyril/app/CyrAnalysis;->read(Lcom/multitrack/app/player/data/SongEntity;)Lcom/multitrack/app/player/data/AudioSpec;
    move-result-object v0
    if-eqz v0, :cond_cyr_spec
    return-object v0

    :cond_cyr_spec
    .line 61
    invoke-virtual/range {p1 .. p1}, Lcom/multitrack/app/player/data/SongEntity;->getPath()Ljava/lang/String;

    move-result-object v0

    invoke-virtual/range {p1 .. p1}, Lcom/multitrack/app/player/data/SongEntity;->getMtime()J

    move-result-wide v3

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v5, "|"

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 62
    .local v3, "key":Ljava/lang/String;
    sget-object v4, Lcom/multitrack/app/player/data/AudioSpecReader;->cache:Lcom/multitrack/app/player/data/AudioSpecReader$cache$1;

    monitor-enter v4

    .line 187
    const/4 v0, 0x0

    .line 62
    .local v0, "$i$a$-synchronized-AudioSpecReader$read$1":I
    :try_start_0
    sget-object v5, Lcom/multitrack/app/player/data/AudioSpecReader;->cache:Lcom/multitrack/app/player/data/AudioSpecReader$cache$1;

    invoke-virtual {v5, v3}, Lcom/multitrack/app/player/data/AudioSpecReader$cache$1;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/multitrack/app/player/data/AudioSpec;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_17

    if-eqz v5, :cond_0

    .line 187
    .local v5, "it":Lcom/multitrack/app/player/data/AudioSpec;
    const/4 v6, 0x0

    .line 62
    .local v6, "$i$a$-let-AudioSpecReader$read$1$1":I
    :try_start_1
    invoke-static {v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .end local v0    # "$i$a$-synchronized-AudioSpecReader$read$1":I
    .end local v5    # "it":Lcom/multitrack/app/player/data/AudioSpec;
    .end local v6    # "$i$a$-let-AudioSpecReader$read$1$1":I
    monitor-exit v4

    return-object v5

    :catchall_0
    move-exception v0

    move-object v5, v3

    goto/16 :goto_21

    :cond_0
    monitor-exit v4

    .line 64
    new-instance v0, Ljava/io/File;

    invoke-virtual/range {p1 .. p1}, Lcom/multitrack/app/player/data/SongEntity;->getPath()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v0, v4}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    move-object v4, v0

    .line 65
    .local v4, "f":Ljava/io/File;
    invoke-static {v4}, Lkotlin/io/FilesKt;->getExtension(Ljava/io/File;)Ljava/lang/String;

    move-result-object v0

    sget-object v5, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v0, v5}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    const-string v5, "toUpperCase(...)"

    invoke-static {v0, v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Ljava/lang/CharSequence;

    invoke-interface {v0}, Ljava/lang/CharSequence;->length()I

    move-result v5

    if-nez v5, :cond_1

    const/4 v5, 0x1

    goto :goto_0

    :cond_1
    const/4 v5, 0x0

    :goto_0
    if-eqz v5, :cond_2

    .line 187
    const/4 v0, 0x0

    .line 65
    .local v0, "$i$a$-ifEmpty-AudioSpecReader$read$ext$1":I
    const-string v0, "?"

    .end local v0    # "$i$a$-ifEmpty-AudioSpecReader$read$ext$1":I
    :cond_2
    move-object v5, v0

    check-cast v5, Ljava/lang/String;

    .line 66
    .local v5, "ext":Ljava/lang/String;
    new-instance v0, Ljava/util/ArrayList;

    const/4 v8, 0x2

    invoke-direct {v0, v8}, Ljava/util/ArrayList;-><init>(I)V

    move-object v9, v0

    .line 68
    .local v9, "notes":Ljava/util/ArrayList;
    new-instance v0, Lkotlin/jvm/internal/Ref$IntRef;

    invoke-direct {v0}, Lkotlin/jvm/internal/Ref$IntRef;-><init>()V

    move-object v10, v0

    .line 69
    .local v10, "sr":Lkotlin/jvm/internal/Ref$IntRef;
    new-instance v0, Lkotlin/jvm/internal/Ref$IntRef;

    invoke-direct {v0}, Lkotlin/jvm/internal/Ref$IntRef;-><init>()V

    move-object v11, v0

    .line 70
    .local v11, "ch":Lkotlin/jvm/internal/Ref$IntRef;
    new-instance v0, Lkotlin/jvm/internal/Ref$IntRef;

    invoke-direct {v0}, Lkotlin/jvm/internal/Ref$IntRef;-><init>()V

    move-object v12, v0

    .line 71
    .local v12, "bits":Lkotlin/jvm/internal/Ref$IntRef;
    new-instance v0, Lkotlin/jvm/internal/Ref$LongRef;

    invoke-direct {v0}, Lkotlin/jvm/internal/Ref$LongRef;-><init>()V

    move-object v13, v0

    .line 72
    .local v13, "bitRate":Lkotlin/jvm/internal/Ref$LongRef;
    new-instance v0, Lkotlin/jvm/internal/Ref$LongRef;

    invoke-direct {v0}, Lkotlin/jvm/internal/Ref$LongRef;-><init>()V

    move-object v14, v0

    .local v14, "durationMs":Lkotlin/jvm/internal/Ref$LongRef;
    invoke-virtual/range {p1 .. p1}, Lcom/multitrack/app/player/data/SongEntity;->getDurationMs()J

    move-result-wide v6

    iput-wide v6, v14, Lkotlin/jvm/internal/Ref$LongRef;->element:J

    .line 73
    const/4 v6, 0x0

    .line 74
    .local v6, "mime":Ljava/lang/Object;
    const/4 v7, 0x0

    .line 77
    .local v7, "formatBits":I
    move-object/from16 v19, v9

    .end local v9    # "notes":Ljava/util/ArrayList;
    .local v19, "notes":Ljava/util/ArrayList;
    :try_start_2
    sget-object v20, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object/from16 v20, v1

    check-cast v20, Lcom/multitrack/app/player/data/AudioSpecReader;

    move-object/from16 v21, v20

    .local v21, "$this$read_u24lambda_u244":Lcom/multitrack/app/player/data/AudioSpecReader;
    const/16 v20, 0x0

    .line 78
    .local v20, "$i$a$-runCatching-AudioSpecReader$read$2":I
    new-instance v22, Landroid/media/MediaExtractor;

    invoke-direct/range {v22 .. v22}, Landroid/media/MediaExtractor;-><init>()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_c

    move-object/from16 v23, v22

    .line 79
    .local v23, "ex":Landroid/media/MediaExtractor;
    nop

    .line 80
    :try_start_3
    invoke-virtual/range {p1 .. p1}, Lcom/multitrack/app/player/data/SongEntity;->getPath()Ljava/lang/String;

    move-result-object v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_9

    move-object/from16 v8, v23

    .end local v23    # "ex":Landroid/media/MediaExtractor;
    .local v8, "ex":Landroid/media/MediaExtractor;
    :try_start_4
    invoke-virtual {v8, v0}, Landroid/media/MediaExtractor;->setDataSource(Ljava/lang/String;)V

    .line 81
    const/4 v0, 0x0

    .local v0, "i":I
    invoke-virtual {v8}, Landroid/media/MediaExtractor;->getTrackCount()I

    move-result v9

    :goto_1
    if-ge v0, v9, :cond_6

    .line 82
    invoke-virtual {v8, v0}, Landroid/media/MediaExtractor;->getTrackFormat(I)Landroid/media/MediaFormat;

    move-result-object v15

    const-string v2, "getTrackFormat(...)"

    invoke-static {v15, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    move-object v2, v15

    .line 83
    .local v2, "fmt":Landroid/media/MediaFormat;
    const-string v15, "mime"

    invoke-virtual {v2, v15}, Landroid/media/MediaFormat;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    if-nez v15, :cond_3

    move-object/from16 v23, v3

    move-object/from16 v24, v6

    move/from16 v25, v7

    move/from16 v22, v9

    move-object/from16 v26, v11

    move-object/from16 v27, v12

    move-object/from16 v9, v21

    const/4 v7, 0x2

    move-object/from16 v21, v5

    goto/16 :goto_2

    :cond_3
    invoke-static {v15}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_8

    .line 84
    .local v15, "m":Ljava/lang/String;
    move-object/from16 v24, v6

    .end local v6    # "mime":Ljava/lang/Object;
    .local v24, "mime":Ljava/lang/Object;
    :try_start_5
    const-string v6, "audio/"
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_6

    move-object/from16 v23, v3

    move/from16 v25, v7

    move/from16 v22, v9

    const/4 v3, 0x0

    const/4 v7, 0x2

    const/4 v9, 0x0

    .end local v3    # "key":Ljava/lang/String;
    .end local v7    # "formatBits":I
    .local v23, "key":Ljava/lang/String;
    .local v25, "formatBits":I
    :try_start_6
    invoke-static {v15, v6, v3, v7, v9}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v6
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_5

    if-eqz v6, :cond_5

    .line 85
    move-object v6, v15

    .line 86
    .end local v24    # "mime":Ljava/lang/Object;
    .restart local v6    # "mime":Ljava/lang/Object;
    :try_start_7
    const-string v7, "sample-rate"
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_4

    move-object/from16 v9, v21

    .end local v21    # "$this$read_u24lambda_u244":Lcom/multitrack/app/player/data/AudioSpecReader;
    .local v9, "$this$read_u24lambda_u244":Lcom/multitrack/app/player/data/AudioSpecReader;
    :try_start_8
    invoke-direct {v9, v2, v7, v3}, Lcom/multitrack/app/player/data/AudioSpecReader;->getIntOr(Landroid/media/MediaFormat;Ljava/lang/String;I)I

    move-result v7

    iput v7, v10, Lkotlin/jvm/internal/Ref$IntRef;->element:I

    .line 87
    const-string v7, "channel-count"

    invoke-direct {v9, v2, v7, v3}, Lcom/multitrack/app/player/data/AudioSpecReader;->getIntOr(Landroid/media/MediaFormat;Ljava/lang/String;I)I

    move-result v7

    iput v7, v11, Lkotlin/jvm/internal/Ref$IntRef;->element:I

    .line 90
    const-string v7, "bits-per-sample"

    invoke-direct {v9, v2, v7, v3}, Lcom/multitrack/app/player/data/AudioSpecReader;->getIntOr(Landroid/media/MediaFormat;Ljava/lang/String;I)I

    move-result v7
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_3

    move v3, v7

    .line 91
    .end local v25    # "formatBits":I
    .local v3, "formatBits":I
    :try_start_9
    const-string v7, "bitrate"
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_2

    move-object/from16 v21, v5

    move-object/from16 v22, v6

    move-object/from16 v26, v11

    move-object/from16 v27, v12

    const-wide/16 v5, 0x0

    .end local v5    # "ext":Ljava/lang/String;
    .end local v6    # "mime":Ljava/lang/Object;
    .end local v11    # "ch":Lkotlin/jvm/internal/Ref$IntRef;
    .end local v12    # "bits":Lkotlin/jvm/internal/Ref$IntRef;
    .local v21, "ext":Ljava/lang/String;
    .local v22, "mime":Ljava/lang/Object;
    .local v26, "ch":Lkotlin/jvm/internal/Ref$IntRef;
    .local v27, "bits":Lkotlin/jvm/internal/Ref$IntRef;
    :try_start_a
    invoke-direct {v9, v2, v7, v5, v6}, Lcom/multitrack/app/player/data/AudioSpecReader;->getLongOr(Landroid/media/MediaFormat;Ljava/lang/String;J)J

    move-result-wide v11

    iput-wide v11, v13, Lkotlin/jvm/internal/Ref$LongRef;->element:J

    .line 92
    const-string v7, "durationUs"

    invoke-direct {v9, v2, v7, v5, v6}, Lcom/multitrack/app/player/data/AudioSpecReader;->getLongOr(Landroid/media/MediaFormat;Ljava/lang/String;J)J

    move-result-wide v11

    .line 93
    .local v11, "dur":J
    cmp-long v7, v11, v5

    if-lez v7, :cond_4

    const/16 v5, 0x3e8

    int-to-long v6, v5

    div-long v5, v11, v6

    iput-wide v5, v14, Lkotlin/jvm/internal/Ref$LongRef;->element:J
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_1

    .line 94
    :cond_4
    move v7, v3

    move-object/from16 v6, v22

    goto/16 :goto_3

    .line 97
    .end local v0    # "i":I
    .end local v2    # "fmt":Landroid/media/MediaFormat;
    .end local v11    # "dur":J
    .end local v15    # "m":Ljava/lang/String;
    :catchall_1
    move-exception v0

    move-object v2, v0

    move v7, v3

    move-object/from16 v6, v22

    goto/16 :goto_5

    .end local v21    # "ext":Ljava/lang/String;
    .end local v22    # "mime":Ljava/lang/Object;
    .end local v26    # "ch":Lkotlin/jvm/internal/Ref$IntRef;
    .end local v27    # "bits":Lkotlin/jvm/internal/Ref$IntRef;
    .restart local v5    # "ext":Ljava/lang/String;
    .restart local v6    # "mime":Ljava/lang/Object;
    .local v11, "ch":Lkotlin/jvm/internal/Ref$IntRef;
    .restart local v12    # "bits":Lkotlin/jvm/internal/Ref$IntRef;
    :catchall_2
    move-exception v0

    move-object/from16 v21, v5

    move-object/from16 v22, v6

    move-object/from16 v26, v11

    move-object/from16 v27, v12

    move-object v2, v0

    move v7, v3

    .end local v5    # "ext":Ljava/lang/String;
    .end local v6    # "mime":Ljava/lang/Object;
    .end local v11    # "ch":Lkotlin/jvm/internal/Ref$IntRef;
    .end local v12    # "bits":Lkotlin/jvm/internal/Ref$IntRef;
    .restart local v21    # "ext":Ljava/lang/String;
    .restart local v22    # "mime":Ljava/lang/Object;
    .restart local v26    # "ch":Lkotlin/jvm/internal/Ref$IntRef;
    .restart local v27    # "bits":Lkotlin/jvm/internal/Ref$IntRef;
    goto/16 :goto_5

    .end local v3    # "formatBits":I
    .end local v21    # "ext":Ljava/lang/String;
    .end local v22    # "mime":Ljava/lang/Object;
    .end local v26    # "ch":Lkotlin/jvm/internal/Ref$IntRef;
    .end local v27    # "bits":Lkotlin/jvm/internal/Ref$IntRef;
    .restart local v5    # "ext":Ljava/lang/String;
    .restart local v6    # "mime":Ljava/lang/Object;
    .restart local v11    # "ch":Lkotlin/jvm/internal/Ref$IntRef;
    .restart local v12    # "bits":Lkotlin/jvm/internal/Ref$IntRef;
    .restart local v25    # "formatBits":I
    :catchall_3
    move-exception v0

    move-object/from16 v21, v5

    move-object/from16 v22, v6

    move-object/from16 v26, v11

    move-object/from16 v27, v12

    move-object v2, v0

    move/from16 v7, v25

    .end local v5    # "ext":Ljava/lang/String;
    .end local v6    # "mime":Ljava/lang/Object;
    .end local v11    # "ch":Lkotlin/jvm/internal/Ref$IntRef;
    .end local v12    # "bits":Lkotlin/jvm/internal/Ref$IntRef;
    .restart local v21    # "ext":Ljava/lang/String;
    .restart local v22    # "mime":Ljava/lang/Object;
    .restart local v26    # "ch":Lkotlin/jvm/internal/Ref$IntRef;
    .restart local v27    # "bits":Lkotlin/jvm/internal/Ref$IntRef;
    goto/16 :goto_5

    .end local v9    # "$this$read_u24lambda_u244":Lcom/multitrack/app/player/data/AudioSpecReader;
    .end local v22    # "mime":Ljava/lang/Object;
    .end local v26    # "ch":Lkotlin/jvm/internal/Ref$IntRef;
    .end local v27    # "bits":Lkotlin/jvm/internal/Ref$IntRef;
    .restart local v5    # "ext":Ljava/lang/String;
    .restart local v6    # "mime":Ljava/lang/Object;
    .restart local v11    # "ch":Lkotlin/jvm/internal/Ref$IntRef;
    .restart local v12    # "bits":Lkotlin/jvm/internal/Ref$IntRef;
    .local v21, "$this$read_u24lambda_u244":Lcom/multitrack/app/player/data/AudioSpecReader;
    :catchall_4
    move-exception v0

    move-object/from16 v22, v6

    move-object/from16 v26, v11

    move-object/from16 v27, v12

    move-object/from16 v9, v21

    move-object/from16 v21, v5

    move-object v2, v0

    move/from16 v7, v25

    .end local v5    # "ext":Ljava/lang/String;
    .end local v6    # "mime":Ljava/lang/Object;
    .end local v11    # "ch":Lkotlin/jvm/internal/Ref$IntRef;
    .end local v12    # "bits":Lkotlin/jvm/internal/Ref$IntRef;
    .restart local v9    # "$this$read_u24lambda_u244":Lcom/multitrack/app/player/data/AudioSpecReader;
    .local v21, "ext":Ljava/lang/String;
    .restart local v22    # "mime":Ljava/lang/Object;
    .restart local v26    # "ch":Lkotlin/jvm/internal/Ref$IntRef;
    .restart local v27    # "bits":Lkotlin/jvm/internal/Ref$IntRef;
    goto/16 :goto_5

    .line 84
    .end local v9    # "$this$read_u24lambda_u244":Lcom/multitrack/app/player/data/AudioSpecReader;
    .end local v22    # "mime":Ljava/lang/Object;
    .end local v26    # "ch":Lkotlin/jvm/internal/Ref$IntRef;
    .end local v27    # "bits":Lkotlin/jvm/internal/Ref$IntRef;
    .restart local v0    # "i":I
    .restart local v2    # "fmt":Landroid/media/MediaFormat;
    .restart local v5    # "ext":Ljava/lang/String;
    .restart local v11    # "ch":Lkotlin/jvm/internal/Ref$IntRef;
    .restart local v12    # "bits":Lkotlin/jvm/internal/Ref$IntRef;
    .restart local v15    # "m":Ljava/lang/String;
    .local v21, "$this$read_u24lambda_u244":Lcom/multitrack/app/player/data/AudioSpecReader;
    .restart local v24    # "mime":Ljava/lang/Object;
    :cond_5
    move-object/from16 v26, v11

    move-object/from16 v27, v12

    move-object/from16 v9, v21

    move-object/from16 v21, v5

    .line 81
    .end local v2    # "fmt":Landroid/media/MediaFormat;
    .end local v5    # "ext":Ljava/lang/String;
    .end local v11    # "ch":Lkotlin/jvm/internal/Ref$IntRef;
    .end local v12    # "bits":Lkotlin/jvm/internal/Ref$IntRef;
    .end local v15    # "m":Ljava/lang/String;
    .restart local v9    # "$this$read_u24lambda_u244":Lcom/multitrack/app/player/data/AudioSpecReader;
    .local v21, "ext":Ljava/lang/String;
    .restart local v26    # "ch":Lkotlin/jvm/internal/Ref$IntRef;
    .restart local v27    # "bits":Lkotlin/jvm/internal/Ref$IntRef;
    :goto_2
    add-int/lit8 v0, v0, 0x1

    move-object/from16 v2, p1

    move-object/from16 v5, v21

    move-object/from16 v3, v23

    move-object/from16 v6, v24

    move/from16 v7, v25

    move-object/from16 v11, v26

    move-object/from16 v12, v27

    move-object/from16 v21, v9

    move/from16 v9, v22

    goto/16 :goto_1

    .line 97
    .end local v0    # "i":I
    .end local v9    # "$this$read_u24lambda_u244":Lcom/multitrack/app/player/data/AudioSpecReader;
    .end local v26    # "ch":Lkotlin/jvm/internal/Ref$IntRef;
    .end local v27    # "bits":Lkotlin/jvm/internal/Ref$IntRef;
    .restart local v5    # "ext":Ljava/lang/String;
    .restart local v11    # "ch":Lkotlin/jvm/internal/Ref$IntRef;
    .restart local v12    # "bits":Lkotlin/jvm/internal/Ref$IntRef;
    .local v21, "$this$read_u24lambda_u244":Lcom/multitrack/app/player/data/AudioSpecReader;
    :catchall_5
    move-exception v0

    move-object/from16 v26, v11

    move-object/from16 v27, v12

    move-object/from16 v9, v21

    move-object/from16 v21, v5

    move-object v2, v0

    move-object/from16 v6, v24

    move/from16 v7, v25

    .end local v5    # "ext":Ljava/lang/String;
    .end local v11    # "ch":Lkotlin/jvm/internal/Ref$IntRef;
    .end local v12    # "bits":Lkotlin/jvm/internal/Ref$IntRef;
    .restart local v9    # "$this$read_u24lambda_u244":Lcom/multitrack/app/player/data/AudioSpecReader;
    .local v21, "ext":Ljava/lang/String;
    .restart local v26    # "ch":Lkotlin/jvm/internal/Ref$IntRef;
    .restart local v27    # "bits":Lkotlin/jvm/internal/Ref$IntRef;
    goto/16 :goto_5

    .end local v9    # "$this$read_u24lambda_u244":Lcom/multitrack/app/player/data/AudioSpecReader;
    .end local v23    # "key":Ljava/lang/String;
    .end local v25    # "formatBits":I
    .end local v26    # "ch":Lkotlin/jvm/internal/Ref$IntRef;
    .end local v27    # "bits":Lkotlin/jvm/internal/Ref$IntRef;
    .local v3, "key":Ljava/lang/String;
    .restart local v5    # "ext":Ljava/lang/String;
    .restart local v7    # "formatBits":I
    .restart local v11    # "ch":Lkotlin/jvm/internal/Ref$IntRef;
    .restart local v12    # "bits":Lkotlin/jvm/internal/Ref$IntRef;
    .local v21, "$this$read_u24lambda_u244":Lcom/multitrack/app/player/data/AudioSpecReader;
    :catchall_6
    move-exception v0

    move-object/from16 v23, v3

    move/from16 v25, v7

    move-object/from16 v26, v11

    move-object/from16 v27, v12

    move-object/from16 v9, v21

    move-object/from16 v21, v5

    move-object v2, v0

    move-object/from16 v6, v24

    .end local v3    # "key":Ljava/lang/String;
    .end local v5    # "ext":Ljava/lang/String;
    .end local v7    # "formatBits":I
    .end local v11    # "ch":Lkotlin/jvm/internal/Ref$IntRef;
    .end local v12    # "bits":Lkotlin/jvm/internal/Ref$IntRef;
    .restart local v9    # "$this$read_u24lambda_u244":Lcom/multitrack/app/player/data/AudioSpecReader;
    .local v21, "ext":Ljava/lang/String;
    .restart local v23    # "key":Ljava/lang/String;
    .restart local v25    # "formatBits":I
    .restart local v26    # "ch":Lkotlin/jvm/internal/Ref$IntRef;
    .restart local v27    # "bits":Lkotlin/jvm/internal/Ref$IntRef;
    goto :goto_5

    .line 81
    .end local v9    # "$this$read_u24lambda_u244":Lcom/multitrack/app/player/data/AudioSpecReader;
    .end local v23    # "key":Ljava/lang/String;
    .end local v24    # "mime":Ljava/lang/Object;
    .end local v25    # "formatBits":I
    .end local v26    # "ch":Lkotlin/jvm/internal/Ref$IntRef;
    .end local v27    # "bits":Lkotlin/jvm/internal/Ref$IntRef;
    .restart local v0    # "i":I
    .restart local v3    # "key":Ljava/lang/String;
    .restart local v5    # "ext":Ljava/lang/String;
    .restart local v6    # "mime":Ljava/lang/Object;
    .restart local v7    # "formatBits":I
    .restart local v11    # "ch":Lkotlin/jvm/internal/Ref$IntRef;
    .restart local v12    # "bits":Lkotlin/jvm/internal/Ref$IntRef;
    .local v21, "$this$read_u24lambda_u244":Lcom/multitrack/app/player/data/AudioSpecReader;
    :cond_6
    move-object/from16 v23, v3

    move-object/from16 v24, v6

    move/from16 v25, v7

    move-object/from16 v26, v11

    move-object/from16 v27, v12

    move-object/from16 v9, v21

    move-object/from16 v21, v5

    .line 97
    .end local v0    # "i":I
    .end local v3    # "key":Ljava/lang/String;
    .end local v5    # "ext":Ljava/lang/String;
    .end local v11    # "ch":Lkotlin/jvm/internal/Ref$IntRef;
    .end local v12    # "bits":Lkotlin/jvm/internal/Ref$IntRef;
    .restart local v9    # "$this$read_u24lambda_u244":Lcom/multitrack/app/player/data/AudioSpecReader;
    .local v21, "ext":Ljava/lang/String;
    .restart local v23    # "key":Ljava/lang/String;
    .restart local v26    # "ch":Lkotlin/jvm/internal/Ref$IntRef;
    .restart local v27    # "bits":Lkotlin/jvm/internal/Ref$IntRef;
    :goto_3
    :try_start_b
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v0, v9

    .line 187
    .local v0, "$this$read_u24lambda_u244_u24lambda_u243":Lcom/multitrack/app/player/data/AudioSpecReader;
    const/4 v2, 0x0

    .line 97
    .local v2, "$i$a$-runCatching-AudioSpecReader$read$2$1":I
    invoke-virtual {v8}, Landroid/media/MediaExtractor;->release()V

    .end local v0    # "$this$read_u24lambda_u244_u24lambda_u243":Lcom/multitrack/app/player/data/AudioSpecReader;
    .end local v2    # "$i$a$-runCatching-AudioSpecReader$read$2$1":I
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_7

    goto :goto_4

    :catchall_7
    move-exception v0

    :try_start_c
    sget-object v2, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    .line 98
    :goto_4
    nop

    .line 99
    nop

    .end local v8    # "ex":Landroid/media/MediaExtractor;
    .end local v9    # "$this$read_u24lambda_u244":Lcom/multitrack/app/player/data/AudioSpecReader;
    .end local v20    # "$i$a$-runCatching-AudioSpecReader$read$2":I
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 77
    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_b

    goto :goto_8

    .line 97
    .end local v23    # "key":Ljava/lang/String;
    .end local v26    # "ch":Lkotlin/jvm/internal/Ref$IntRef;
    .end local v27    # "bits":Lkotlin/jvm/internal/Ref$IntRef;
    .restart local v3    # "key":Ljava/lang/String;
    .restart local v5    # "ext":Ljava/lang/String;
    .restart local v8    # "ex":Landroid/media/MediaExtractor;
    .restart local v11    # "ch":Lkotlin/jvm/internal/Ref$IntRef;
    .restart local v12    # "bits":Lkotlin/jvm/internal/Ref$IntRef;
    .restart local v20    # "$i$a$-runCatching-AudioSpecReader$read$2":I
    .local v21, "$this$read_u24lambda_u244":Lcom/multitrack/app/player/data/AudioSpecReader;
    :catchall_8
    move-exception v0

    move-object/from16 v23, v3

    move-object/from16 v24, v6

    move/from16 v25, v7

    move-object/from16 v26, v11

    move-object/from16 v27, v12

    move-object/from16 v9, v21

    move-object/from16 v21, v5

    move-object v2, v0

    .end local v3    # "key":Ljava/lang/String;
    .end local v5    # "ext":Ljava/lang/String;
    .end local v6    # "mime":Ljava/lang/Object;
    .end local v7    # "formatBits":I
    .end local v11    # "ch":Lkotlin/jvm/internal/Ref$IntRef;
    .end local v12    # "bits":Lkotlin/jvm/internal/Ref$IntRef;
    .restart local v9    # "$this$read_u24lambda_u244":Lcom/multitrack/app/player/data/AudioSpecReader;
    .local v21, "ext":Ljava/lang/String;
    .restart local v23    # "key":Ljava/lang/String;
    .restart local v24    # "mime":Ljava/lang/Object;
    .restart local v25    # "formatBits":I
    .restart local v26    # "ch":Lkotlin/jvm/internal/Ref$IntRef;
    .restart local v27    # "bits":Lkotlin/jvm/internal/Ref$IntRef;
    goto :goto_5

    .end local v8    # "ex":Landroid/media/MediaExtractor;
    .end local v9    # "$this$read_u24lambda_u244":Lcom/multitrack/app/player/data/AudioSpecReader;
    .end local v24    # "mime":Ljava/lang/Object;
    .end local v25    # "formatBits":I
    .end local v26    # "ch":Lkotlin/jvm/internal/Ref$IntRef;
    .end local v27    # "bits":Lkotlin/jvm/internal/Ref$IntRef;
    .restart local v3    # "key":Ljava/lang/String;
    .restart local v5    # "ext":Ljava/lang/String;
    .restart local v6    # "mime":Ljava/lang/Object;
    .restart local v7    # "formatBits":I
    .restart local v11    # "ch":Lkotlin/jvm/internal/Ref$IntRef;
    .restart local v12    # "bits":Lkotlin/jvm/internal/Ref$IntRef;
    .local v21, "$this$read_u24lambda_u244":Lcom/multitrack/app/player/data/AudioSpecReader;
    .local v23, "ex":Landroid/media/MediaExtractor;
    :catchall_9
    move-exception v0

    move-object/from16 v24, v6

    move/from16 v25, v7

    move-object/from16 v26, v11

    move-object/from16 v27, v12

    move-object/from16 v9, v21

    move-object/from16 v8, v23

    move-object/from16 v23, v3

    move-object/from16 v21, v5

    move-object v2, v0

    .end local v3    # "key":Ljava/lang/String;
    .end local v5    # "ext":Ljava/lang/String;
    .end local v11    # "ch":Lkotlin/jvm/internal/Ref$IntRef;
    .end local v12    # "bits":Lkotlin/jvm/internal/Ref$IntRef;
    .restart local v8    # "ex":Landroid/media/MediaExtractor;
    .restart local v9    # "$this$read_u24lambda_u244":Lcom/multitrack/app/player/data/AudioSpecReader;
    .local v21, "ext":Ljava/lang/String;
    .local v23, "key":Ljava/lang/String;
    .restart local v26    # "ch":Lkotlin/jvm/internal/Ref$IntRef;
    .restart local v27    # "bits":Lkotlin/jvm/internal/Ref$IntRef;
    :goto_5
    :try_start_d
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v0, v9

    .line 187
    .restart local v0    # "$this$read_u24lambda_u244_u24lambda_u243":Lcom/multitrack/app/player/data/AudioSpecReader;
    const/4 v3, 0x0

    .line 97
    .local v3, "$i$a$-runCatching-AudioSpecReader$read$2$1":I
    invoke-virtual {v8}, Landroid/media/MediaExtractor;->release()V

    .end local v0    # "$this$read_u24lambda_u244_u24lambda_u243":Lcom/multitrack/app/player/data/AudioSpecReader;
    .end local v3    # "$i$a$-runCatching-AudioSpecReader$read$2$1":I
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_a

    goto :goto_6

    :catchall_a
    move-exception v0

    :try_start_e
    sget-object v3, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    .end local v4    # "f":Ljava/io/File;
    .end local v6    # "mime":Ljava/lang/Object;
    .end local v7    # "formatBits":I
    .end local v10    # "sr":Lkotlin/jvm/internal/Ref$IntRef;
    .end local v13    # "bitRate":Lkotlin/jvm/internal/Ref$LongRef;
    .end local v14    # "durationMs":Lkotlin/jvm/internal/Ref$LongRef;
    .end local v19    # "notes":Ljava/util/ArrayList;
    .end local v21    # "ext":Ljava/lang/String;
    .end local v23    # "key":Ljava/lang/String;
    .end local v26    # "ch":Lkotlin/jvm/internal/Ref$IntRef;
    .end local v27    # "bits":Lkotlin/jvm/internal/Ref$IntRef;
    .end local p1    # "song":Lcom/multitrack/app/player/data/SongEntity;
    :goto_6
    throw v2
    :try_end_e
    .catchall {:try_start_e .. :try_end_e} :catchall_b

    .line 77
    .end local v8    # "ex":Landroid/media/MediaExtractor;
    .end local v9    # "$this$read_u24lambda_u244":Lcom/multitrack/app/player/data/AudioSpecReader;
    .end local v20    # "$i$a$-runCatching-AudioSpecReader$read$2":I
    .restart local v4    # "f":Ljava/io/File;
    .restart local v6    # "mime":Ljava/lang/Object;
    .restart local v7    # "formatBits":I
    .restart local v10    # "sr":Lkotlin/jvm/internal/Ref$IntRef;
    .restart local v13    # "bitRate":Lkotlin/jvm/internal/Ref$LongRef;
    .restart local v14    # "durationMs":Lkotlin/jvm/internal/Ref$LongRef;
    .restart local v19    # "notes":Ljava/util/ArrayList;
    .restart local v21    # "ext":Ljava/lang/String;
    .restart local v23    # "key":Ljava/lang/String;
    .restart local v26    # "ch":Lkotlin/jvm/internal/Ref$IntRef;
    .restart local v27    # "bits":Lkotlin/jvm/internal/Ref$IntRef;
    .restart local p1    # "song":Lcom/multitrack/app/player/data/SongEntity;
    :catchall_b
    move-exception v0

    goto :goto_7

    .end local v21    # "ext":Ljava/lang/String;
    .end local v23    # "key":Ljava/lang/String;
    .end local v26    # "ch":Lkotlin/jvm/internal/Ref$IntRef;
    .end local v27    # "bits":Lkotlin/jvm/internal/Ref$IntRef;
    .local v3, "key":Ljava/lang/String;
    .restart local v5    # "ext":Ljava/lang/String;
    .restart local v11    # "ch":Lkotlin/jvm/internal/Ref$IntRef;
    .restart local v12    # "bits":Lkotlin/jvm/internal/Ref$IntRef;
    :catchall_c
    move-exception v0

    move-object/from16 v23, v3

    move-object/from16 v21, v5

    move-object/from16 v24, v6

    move/from16 v25, v7

    move-object/from16 v26, v11

    move-object/from16 v27, v12

    .end local v3    # "key":Ljava/lang/String;
    .end local v5    # "ext":Ljava/lang/String;
    .end local v11    # "ch":Lkotlin/jvm/internal/Ref$IntRef;
    .end local v12    # "bits":Lkotlin/jvm/internal/Ref$IntRef;
    .restart local v21    # "ext":Ljava/lang/String;
    .restart local v23    # "key":Ljava/lang/String;
    .restart local v26    # "ch":Lkotlin/jvm/internal/Ref$IntRef;
    .restart local v27    # "bits":Lkotlin/jvm/internal/Ref$IntRef;
    :goto_7
    sget-object v2, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 99
    :goto_8
    invoke-static {v0}, Lkotlin/Result;->exceptionOrNull-impl(Ljava/lang/Object;)Ljava/lang/Throwable;

    move-result-object v0

    if-eqz v0, :cond_8

    .line 187
    .local v0, "it":Ljava/lang/Throwable;
    const/4 v2, 0x0

    .line 99
    .local v2, "$i$a$-onFailure-AudioSpecReader$read$3":I
    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v3

    if-nez v3, :cond_7

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v3

    :cond_7
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "\u5bb9\u5668\u89e3\u6790\u5931\u8d25\uff1a"

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    move-object/from16 v5, v19

    .end local v19    # "notes":Ljava/util/ArrayList;
    .local v5, "notes":Ljava/util/ArrayList;
    invoke-virtual {v5, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .end local v0    # "it":Ljava/lang/Throwable;
    .end local v2    # "$i$a$-onFailure-AudioSpecReader$read$3":I
    goto :goto_9

    .end local v5    # "notes":Ljava/util/ArrayList;
    .restart local v19    # "notes":Ljava/util/ArrayList;
    :cond_8
    move-object/from16 v5, v19

    .line 102
    .end local v19    # "notes":Ljava/util/ArrayList;
    .restart local v5    # "notes":Ljava/util/ArrayList;
    :goto_9
    const/4 v2, 0x0

    .line 103
    .local v2, "header":Ljava/lang/Object;
    :try_start_f
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v0, v1

    check-cast v0, Lcom/multitrack/app/player/data/AudioSpecReader;

    .line 187
    .local v0, "$this$read_u24lambda_u246":Lcom/multitrack/app/player/data/AudioSpecReader;
    const/4 v3, 0x0

    .line 103
    .local v3, "$i$a$-runCatching-AudioSpecReader$read$4":I
    invoke-static {v4}, Lorg/jaudiotagger/audio/AudioFileIO;->read(Ljava/io/File;)Lorg/jaudiotagger/audio/AudioFile;

    move-result-object v8

    invoke-virtual {v8}, Lorg/jaudiotagger/audio/AudioFile;->getAudioHeader()Lorg/jaudiotagger/audio/AudioHeader;

    move-result-object v8

    move-object v2, v8

    .end local v0    # "$this$read_u24lambda_u246":Lcom/multitrack/app/player/data/AudioSpecReader;
    .end local v3    # "$i$a$-runCatching-AudioSpecReader$read$4":I
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_f
    .catchall {:try_start_f .. :try_end_f} :catchall_d

    goto :goto_a

    :catchall_d
    move-exception v0

    sget-object v3, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    :goto_a
    invoke-static {v0}, Lkotlin/Result;->exceptionOrNull-impl(Ljava/lang/Object;)Ljava/lang/Throwable;

    move-result-object v0

    .local v0, "it":Ljava/lang/Throwable;
    const/4 v3, 0x0

    .line 104
    .local v3, "$i$a$-onFailure-AudioSpecReader$read$5":I
    nop

    .line 103
    .end local v0    # "it":Ljava/lang/Throwable;
    .end local v3    # "$i$a$-onFailure-AudioSpecReader$read$5":I
    nop

    .line 106
    if-eqz v2, :cond_13

    move-object v3, v2

    .local v3, "h":Lorg/jaudiotagger/audio/AudioHeader;
    const/4 v8, 0x0

    .line 107
    .local v8, "$i$a$-let-AudioSpecReader$read$6":I
    iget v0, v10, Lkotlin/jvm/internal/Ref$IntRef;->element:I

    if-gtz v0, :cond_a

    sget-object v0, Lcom/multitrack/app/player/data/AudioSpecReader;->INSTANCE:Lcom/multitrack/app/player/data/AudioSpecReader;

    :try_start_10
    sget-object v9, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    .line 187
    .local v0, "$this$read_u24lambda_u2413_u24lambda_u248":Lcom/multitrack/app/player/data/AudioSpecReader;
    const/4 v9, 0x0

    .line 107
    .local v9, "$i$a$-runCatching-AudioSpecReader$read$6$1":I
    invoke-interface {v3}, Lorg/jaudiotagger/audio/AudioHeader;->getSampleRateAsNumber()I

    move-result v11

    .end local v0    # "$this$read_u24lambda_u2413_u24lambda_u248":Lcom/multitrack/app/player/data/AudioSpecReader;
    .end local v9    # "$i$a$-runCatching-AudioSpecReader$read$6$1":I
    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_10
    .catchall {:try_start_10 .. :try_end_10} :catchall_e

    goto :goto_b

    :catchall_e
    move-exception v0

    sget-object v9, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    :goto_b
    const/4 v9, 0x0

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    invoke-static {v0}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_9

    move-object v0, v11

    :cond_9
    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v0

    iput v0, v10, Lkotlin/jvm/internal/Ref$IntRef;->element:I

    .line 108
    :cond_a
    move-object/from16 v9, v26

    .end local v26    # "ch":Lkotlin/jvm/internal/Ref$IntRef;
    .local v9, "ch":Lkotlin/jvm/internal/Ref$IntRef;
    iget v0, v9, Lkotlin/jvm/internal/Ref$IntRef;->element:I

    if-gtz v0, :cond_c

    sget-object v0, Lcom/multitrack/app/player/data/AudioSpecReader;->INSTANCE:Lcom/multitrack/app/player/data/AudioSpecReader;

    :try_start_11
    sget-object v11, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    .line 187
    .local v0, "$this$read_u24lambda_u2413_u24lambda_u249":Lcom/multitrack/app/player/data/AudioSpecReader;
    const/4 v11, 0x0

    .line 108
    .local v11, "$i$a$-runCatching-AudioSpecReader$read$6$2":I
    invoke-interface {v3}, Lorg/jaudiotagger/audio/AudioHeader;->getChannels()Ljava/lang/String;

    move-result-object v12

    const-string v15, "getChannels(...)"

    invoke-static {v12, v15}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v12, Ljava/lang/CharSequence;

    invoke-static {v12}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-static {v12}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v12

    .end local v0    # "$this$read_u24lambda_u2413_u24lambda_u249":Lcom/multitrack/app/player/data/AudioSpecReader;
    .end local v11    # "$i$a$-runCatching-AudioSpecReader$read$6$2":I
    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_11
    .catchall {:try_start_11 .. :try_end_11} :catchall_f

    goto :goto_c

    :catchall_f
    move-exception v0

    sget-object v11, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    :goto_c
    const/4 v11, 0x0

    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    invoke-static {v0}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_b

    move-object v0, v12

    :cond_b
    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v0

    iput v0, v9, Lkotlin/jvm/internal/Ref$IntRef;->element:I

    .line 109
    :cond_c
    iget-wide v11, v13, Lkotlin/jvm/internal/Ref$LongRef;->element:J

    const-wide/16 v19, 0x0

    cmp-long v0, v11, v19

    if-gtz v0, :cond_e

    sget-object v0, Lcom/multitrack/app/player/data/AudioSpecReader;->INSTANCE:Lcom/multitrack/app/player/data/AudioSpecReader;

    :try_start_12
    sget-object v11, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    .line 187
    .local v0, "$this$read_u24lambda_u2413_u24lambda_u2410":Lcom/multitrack/app/player/data/AudioSpecReader;
    const/4 v11, 0x0

    .line 109
    .local v11, "$i$a$-runCatching-AudioSpecReader$read$6$3":I
    invoke-interface {v3}, Lorg/jaudiotagger/audio/AudioHeader;->getBitRateAsNumber()J

    move-result-wide v19

    .end local v0    # "$this$read_u24lambda_u2413_u24lambda_u2410":Lcom/multitrack/app/player/data/AudioSpecReader;
    .end local v11    # "$i$a$-runCatching-AudioSpecReader$read$6$3":I
    invoke-static/range {v19 .. v20}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_12
    .catchall {:try_start_12 .. :try_end_12} :catchall_10

    goto :goto_d

    :catchall_10
    move-exception v0

    sget-object v11, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    :goto_d
    const-wide/16 v11, 0x0

    invoke-static {v11, v12}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v15

    invoke-static {v0}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_d

    move-object v0, v15

    :cond_d
    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->longValue()J

    move-result-wide v11

    iput-wide v11, v13, Lkotlin/jvm/internal/Ref$LongRef;->element:J

    .line 110
    :cond_e
    move-object/from16 v11, v27

    .end local v27    # "bits":Lkotlin/jvm/internal/Ref$IntRef;
    .local v11, "bits":Lkotlin/jvm/internal/Ref$IntRef;
    iget v0, v11, Lkotlin/jvm/internal/Ref$IntRef;->element:I

    if-gtz v0, :cond_10

    sget-object v0, Lcom/multitrack/app/player/data/AudioSpecReader;->INSTANCE:Lcom/multitrack/app/player/data/AudioSpecReader;

    :try_start_13
    sget-object v12, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    .line 187
    .local v0, "$this$read_u24lambda_u2413_u24lambda_u2411":Lcom/multitrack/app/player/data/AudioSpecReader;
    const/4 v12, 0x0

    .line 110
    .local v12, "$i$a$-runCatching-AudioSpecReader$read$6$4":I
    invoke-interface {v3}, Lorg/jaudiotagger/audio/AudioHeader;->getBitsPerSample()I

    move-result v15

    .end local v0    # "$this$read_u24lambda_u2413_u24lambda_u2411":Lcom/multitrack/app/player/data/AudioSpecReader;
    .end local v12    # "$i$a$-runCatching-AudioSpecReader$read$6$4":I
    invoke-static {v15}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_13
    .catchall {:try_start_13 .. :try_end_13} :catchall_11

    goto :goto_e

    :catchall_11
    move-exception v0

    sget-object v12, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    :goto_e
    const/4 v12, 0x0

    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v15

    invoke-static {v0}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_f

    move-object v0, v15

    :cond_f
    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v0

    iput v0, v11, Lkotlin/jvm/internal/Ref$IntRef;->element:I

    .line 111
    :cond_10
    move v12, v8

    move-object/from16 v26, v9

    .end local v8    # "$i$a$-let-AudioSpecReader$read$6":I
    .end local v9    # "ch":Lkotlin/jvm/internal/Ref$IntRef;
    .local v12, "$i$a$-let-AudioSpecReader$read$6":I
    .restart local v26    # "ch":Lkotlin/jvm/internal/Ref$IntRef;
    iget-wide v8, v14, Lkotlin/jvm/internal/Ref$LongRef;->element:J

    const-wide/16 v19, 0x0

    cmp-long v0, v8, v19

    if-gtz v0, :cond_12

    sget-object v0, Lcom/multitrack/app/player/data/AudioSpecReader;->INSTANCE:Lcom/multitrack/app/player/data/AudioSpecReader;

    :try_start_14
    sget-object v8, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    .line 187
    .local v0, "$this$read_u24lambda_u2413_u24lambda_u2412":Lcom/multitrack/app/player/data/AudioSpecReader;
    const/4 v8, 0x0

    .line 111
    .local v8, "$i$a$-runCatching-AudioSpecReader$read$6$5":I
    invoke-interface {v3}, Lorg/jaudiotagger/audio/AudioHeader;->getPreciseTrackLength()D

    move-result-wide v19

    move v15, v8

    const/16 v9, 0x3e8

    .end local v8    # "$i$a$-runCatching-AudioSpecReader$read$6$5":I
    .local v15, "$i$a$-runCatching-AudioSpecReader$read$6$5":I
    int-to-double v8, v9

    mul-double v8, v8, v19

    double-to-long v8, v8

    .end local v0    # "$this$read_u24lambda_u2413_u24lambda_u2412":Lcom/multitrack/app/player/data/AudioSpecReader;
    .end local v15    # "$i$a$-runCatching-AudioSpecReader$read$6$5":I
    invoke-static {v8, v9}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_14
    .catchall {:try_start_14 .. :try_end_14} :catchall_12

    goto :goto_f

    :catchall_12
    move-exception v0

    sget-object v8, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    :goto_f
    const-wide/16 v8, 0x0

    invoke-static {v8, v9}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v15

    invoke-static {v0}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_11

    move-object v0, v15

    :cond_11
    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->longValue()J

    move-result-wide v8

    iput-wide v8, v14, Lkotlin/jvm/internal/Ref$LongRef;->element:J

    .line 112
    :cond_12
    nop

    .end local v3    # "h":Lorg/jaudiotagger/audio/AudioHeader;
    .end local v12    # "$i$a$-let-AudioSpecReader$read$6":I
    goto :goto_10

    .line 106
    .end local v11    # "bits":Lkotlin/jvm/internal/Ref$IntRef;
    .restart local v27    # "bits":Lkotlin/jvm/internal/Ref$IntRef;
    :cond_13
    move-object/from16 v11, v27

    .end local v27    # "bits":Lkotlin/jvm/internal/Ref$IntRef;
    .restart local v11    # "bits":Lkotlin/jvm/internal/Ref$IntRef;
    :goto_10
    nop

    .line 113
    iget v0, v11, Lkotlin/jvm/internal/Ref$IntRef;->element:I

    if-gtz v0, :cond_14

    iput v7, v11, Lkotlin/jvm/internal/Ref$IntRef;->element:I

    .line 115
    :cond_14
    if-eqz v2, :cond_16

    move-object v3, v2

    .line 187
    .local v3, "it":Lorg/jaudiotagger/audio/AudioHeader;
    const/4 v8, 0x0

    .line 115
    .local v8, "$i$a$-let-AudioSpecReader$read$lossless$1":I
    sget-object v0, Lcom/multitrack/app/player/data/AudioSpecReader;->INSTANCE:Lcom/multitrack/app/player/data/AudioSpecReader;

    :try_start_15
    sget-object v9, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    .line 187
    .local v0, "$this$read_u24lambda_u2415_u24lambda_u2414":Lcom/multitrack/app/player/data/AudioSpecReader;
    const/4 v9, 0x0

    .line 115
    .local v9, "$i$a$-runCatching-AudioSpecReader$read$lossless$1$1":I
    invoke-interface {v3}, Lorg/jaudiotagger/audio/AudioHeader;->isLossless()Z

    move-result v12

    .end local v0    # "$this$read_u24lambda_u2415_u24lambda_u2414":Lcom/multitrack/app/player/data/AudioSpecReader;
    .end local v9    # "$i$a$-runCatching-AudioSpecReader$read$lossless$1$1":I
    invoke-static {v12}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_15
    .catchall {:try_start_15 .. :try_end_15} :catchall_13

    goto :goto_11

    :catchall_13
    move-exception v0

    sget-object v9, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    :goto_11
    invoke-static {v0}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_15

    const/4 v0, 0x0

    :cond_15
    check-cast v0, Ljava/lang/Boolean;

    .end local v3    # "it":Lorg/jaudiotagger/audio/AudioHeader;
    .end local v8    # "$i$a$-let-AudioSpecReader$read$lossless$1":I
    if-nez v0, :cond_1a

    .line 116
    :cond_16
    if-eqz v6, :cond_19

    invoke-virtual {v6}, Ljava/lang/String;->hashCode()I

    move-result v0

    sparse-switch v0, :sswitch_data_0

    :cond_17
    :goto_12
    goto :goto_14

    :sswitch_0
    const-string v0, "audio/flac"

    invoke-virtual {v6, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_17

    goto :goto_13

    :sswitch_1
    const-string v0, "audio/alac"

    invoke-virtual {v6, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_18

    goto :goto_12

    :sswitch_2
    const-string v0, "audio/raw"

    invoke-virtual {v6, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_18

    goto :goto_12

    :sswitch_3
    const-string v0, "audio/x-flac"

    invoke-virtual {v6, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_18

    goto :goto_12

    .line 117
    :cond_18
    :goto_13
    const/4 v3, 0x1

    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    goto :goto_15

    .line 119
    :goto_14
    const/4 v8, 0x0

    invoke-static {v8}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    goto :goto_15

    .line 118
    :cond_19
    const/4 v0, 0x0

    .line 115
    :cond_1a
    :goto_15
    move-object v8, v0

    .line 121
    .local v8, "lossless":Ljava/lang/Boolean;
    if-eqz v2, :cond_1c

    move-object v9, v2

    .line 187
    .local v9, "it":Lorg/jaudiotagger/audio/AudioHeader;
    const/4 v12, 0x0

    .line 121
    .local v12, "$i$a$-let-AudioSpecReader$read$vbr$1":I
    sget-object v0, Lcom/multitrack/app/player/data/AudioSpecReader;->INSTANCE:Lcom/multitrack/app/player/data/AudioSpecReader;

    :try_start_16
    sget-object v15, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    .line 187
    .local v0, "$this$read_u24lambda_u2417_u24lambda_u2416":Lcom/multitrack/app/player/data/AudioSpecReader;
    const/4 v15, 0x0

    .line 121
    .local v15, "$i$a$-runCatching-AudioSpecReader$read$vbr$1$1":I
    invoke-interface {v9}, Lorg/jaudiotagger/audio/AudioHeader;->isVariableBitRate()Z

    move-result v17

    .end local v0    # "$this$read_u24lambda_u2417_u24lambda_u2416":Lcom/multitrack/app/player/data/AudioSpecReader;
    .end local v15    # "$i$a$-runCatching-AudioSpecReader$read$vbr$1$1":I
    invoke-static/range {v17 .. v17}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_16
    .catchall {:try_start_16 .. :try_end_16} :catchall_14

    goto :goto_16

    :catchall_14
    move-exception v0

    sget-object v15, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    :goto_16
    invoke-static {v0}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result v15

    if-eqz v15, :cond_1b

    const/4 v0, 0x0

    :cond_1b
    check-cast v0, Ljava/lang/Boolean;

    move-object/from16 v40, v0

    .end local v9    # "it":Lorg/jaudiotagger/audio/AudioHeader;
    .end local v12    # "$i$a$-let-AudioSpecReader$read$vbr$1":I
    goto :goto_17

    :cond_1c
    const/16 v40, 0x0

    .line 122
    .local v40, "vbr":Ljava/lang/Boolean;
    :goto_17
    instance-of v0, v2, Lorg/jaudiotagger/audio/flac/FlacAudioHeader;

    if-eqz v0, :cond_1d

    move-object v0, v2

    check-cast v0, Lorg/jaudiotagger/audio/flac/FlacAudioHeader;

    goto :goto_18

    :cond_1d
    const/4 v0, 0x0

    :goto_18
    if-eqz v0, :cond_1e

    invoke-virtual {v0}, Lorg/jaudiotagger/audio/flac/FlacAudioHeader;->getMd5()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_1e

    move-object v9, v0

    .line 187
    .local v9, "it":Ljava/lang/String;
    const/4 v12, 0x0

    .line 122
    .local v12, "$i$a$-takeIf-AudioSpecReader$read$md5$1":I
    move-object v15, v9

    check-cast v15, Ljava/lang/CharSequence;

    invoke-static {v15}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v15

    const/4 v3, 0x1

    xor-int/2addr v15, v3

    .end local v9    # "it":Ljava/lang/String;
    .end local v12    # "$i$a$-takeIf-AudioSpecReader$read$md5$1":I
    if-eqz v15, :cond_1e

    move-object/from16 v41, v0

    goto :goto_19

    :cond_1e
    const/16 v41, 0x0

    .line 123
    .local v41, "md5":Ljava/lang/String;
    :goto_19
    if-eqz v2, :cond_21

    invoke-interface {v2}, Lorg/jaudiotagger/audio/AudioHeader;->getEncodingType()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_21

    move-object v9, v0

    .line 187
    .restart local v9    # "it":Ljava/lang/String;
    const/4 v12, 0x0

    .line 123
    .local v12, "$i$a$-takeIf-AudioSpecReader$read$codec$1":I
    move-object v15, v9

    check-cast v15, Ljava/lang/CharSequence;

    invoke-static {v15}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v15

    const/4 v3, 0x1

    xor-int/2addr v15, v3

    .end local v9    # "it":Ljava/lang/String;
    .end local v12    # "$i$a$-takeIf-AudioSpecReader$read$codec$1":I
    if-eqz v15, :cond_1f

    move-object v15, v0

    goto :goto_1a

    :cond_1f
    const/4 v15, 0x0

    :goto_1a
    if-nez v15, :cond_20

    goto :goto_1b

    :cond_20
    move-object/from16 v29, v15

    goto :goto_1c

    :cond_21
    :goto_1b
    invoke-direct {v1, v6}, Lcom/multitrack/app/player/data/AudioSpecReader;->codecFromMime(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    move-object/from16 v29, v0

    .line 125
    .local v29, "codec":Ljava/lang/String;
    :goto_1c
    invoke-virtual/range {p1 .. p1}, Lcom/multitrack/app/player/data/SongEntity;->getSizeBytes()J

    move-result-wide v17

    const-wide/16 v19, 0x0

    cmp-long v0, v17, v19

    if-lez v0, :cond_22

    invoke-virtual/range {p1 .. p1}, Lcom/multitrack/app/player/data/SongEntity;->getSizeBytes()J

    move-result-wide v17

    goto :goto_1d

    :cond_22
    invoke-virtual {v4}, Ljava/io/File;->length()J

    move-result-wide v17

    .line 128
    .local v17, "size":J
    :goto_1d
    const/4 v3, 0x1

    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    invoke-static {v8, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_24

    const-wide/16 v19, 0x0

    cmp-long v0, v17, v19

    if-lez v0, :cond_24

    move-object v9, v2

    .end local v2    # "header":Ljava/lang/Object;
    .local v9, "header":Ljava/lang/Object;
    iget-wide v2, v14, Lkotlin/jvm/internal/Ref$LongRef;->element:J

    cmp-long v0, v2, v19

    if-lez v0, :cond_23

    .line 129
    const/16 v0, 0x1f40

    int-to-long v2, v0

    mul-long v2, v2, v17

    move-object v12, v4

    move-object/from16 v19, v5

    .end local v4    # "f":Ljava/io/File;
    .end local v5    # "notes":Ljava/util/ArrayList;
    .local v12, "f":Ljava/io/File;
    .restart local v19    # "notes":Ljava/util/ArrayList;
    iget-wide v4, v14, Lkotlin/jvm/internal/Ref$LongRef;->element:J

    div-long/2addr v2, v4

    iput-wide v2, v13, Lkotlin/jvm/internal/Ref$LongRef;->element:J

    goto :goto_1e

    .line 128
    .end local v12    # "f":Ljava/io/File;
    .end local v19    # "notes":Ljava/util/ArrayList;
    .restart local v4    # "f":Ljava/io/File;
    .restart local v5    # "notes":Ljava/util/ArrayList;
    :cond_23
    move-object v12, v4

    move-object/from16 v19, v5

    .end local v4    # "f":Ljava/io/File;
    .end local v5    # "notes":Ljava/util/ArrayList;
    .restart local v12    # "f":Ljava/io/File;
    .restart local v19    # "notes":Ljava/util/ArrayList;
    goto :goto_1e

    .end local v9    # "header":Ljava/lang/Object;
    .end local v12    # "f":Ljava/io/File;
    .end local v19    # "notes":Ljava/util/ArrayList;
    .restart local v2    # "header":Ljava/lang/Object;
    .restart local v4    # "f":Ljava/io/File;
    .restart local v5    # "notes":Ljava/util/ArrayList;
    :cond_24
    move-object v9, v2

    move-object v12, v4

    move-object/from16 v19, v5

    .line 132
    .end local v2    # "header":Ljava/lang/Object;
    .end local v4    # "f":Ljava/io/File;
    .end local v5    # "notes":Ljava/util/ArrayList;
    .restart local v9    # "header":Ljava/lang/Object;
    .restart local v12    # "f":Ljava/io/File;
    .restart local v19    # "notes":Ljava/util/ArrayList;
    :goto_1e
    new-instance v0, Lcom/multitrack/app/player/data/AudioSpec;

    .line 133
    move-object/from16 v2, v21

    .end local v21    # "ext":Ljava/lang/String;
    .local v2, "ext":Ljava/lang/String;
    invoke-direct {v1, v2, v6}, Lcom/multitrack/app/player/data/AudioSpecReader;->containerName(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v28

    .line 134
    nop

    .line 135
    iget v3, v10, Lkotlin/jvm/internal/Ref$IntRef;->element:I

    .line 137
    const/4 v4, 0x0

    invoke-static {v4}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v5

    invoke-static {v8, v5}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_25

    goto :goto_1f

    :cond_25
    iget v4, v11, Lkotlin/jvm/internal/Ref$IntRef;->element:I

    :goto_1f
    move/from16 v31, v4

    .line 138
    move-object/from16 v4, v26

    .end local v26    # "ch":Lkotlin/jvm/internal/Ref$IntRef;
    .local v4, "ch":Lkotlin/jvm/internal/Ref$IntRef;
    iget v5, v4, Lkotlin/jvm/internal/Ref$IntRef;->element:I

    .line 139
    move-object/from16 v21, v2

    .end local v2    # "ext":Ljava/lang/String;
    .restart local v21    # "ext":Ljava/lang/String;
    iget-wide v1, v13, Lkotlin/jvm/internal/Ref$LongRef;->element:J

    .line 140
    move-object v15, v6

    move/from16 v16, v7

    .end local v6    # "mime":Ljava/lang/Object;
    .end local v7    # "formatBits":I
    .local v15, "mime":Ljava/lang/Object;
    .local v16, "formatBits":I
    iget-wide v6, v14, Lkotlin/jvm/internal/Ref$LongRef;->element:J

    .line 141
    nop

    .line 142
    nop

    .line 143
    nop

    .line 144
    nop

    .line 145
    move-object/from16 v42, v19

    check-cast v42, Ljava/util/List;

    .line 132
    move-object/from16 v27, v0

    move/from16 v30, v3

    move/from16 v32, v5

    move-wide/from16 v33, v1

    move-wide/from16 v35, v6

    move-wide/from16 v37, v17

    move-object/from16 v39, v8

    invoke-direct/range {v27 .. v42}, Lcom/multitrack/app/player/data/AudioSpec;-><init>(Ljava/lang/String;Ljava/lang/String;IIIJJJLjava/lang/Boolean;Ljava/lang/Boolean;Ljava/lang/String;Ljava/util/List;)V

    move-object v1, v0

    .line 147
    .local v1, "spec":Lcom/multitrack/app/player/data/AudioSpec;
    sget-object v2, Lcom/multitrack/app/player/data/AudioSpecReader;->cache:Lcom/multitrack/app/player/data/AudioSpecReader$cache$1;

    monitor-enter v2

    .line 187
    const/4 v0, 0x0

    .line 147
    .local v0, "$i$a$-synchronized-AudioSpecReader$read$7":I
    :try_start_17
    sget-object v3, Lcom/multitrack/app/player/data/AudioSpecReader;->cache:Lcom/multitrack/app/player/data/AudioSpecReader$cache$1;

    check-cast v3, Ljava/util/Map;
    :try_end_17
    .catchall {:try_start_17 .. :try_end_17} :catchall_16

    move-object/from16 v5, v23

    .end local v23    # "key":Ljava/lang/String;
    .local v5, "key":Ljava/lang/String;
    :try_start_18
    invoke-interface {v3, v5, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .end local v0    # "$i$a$-synchronized-AudioSpecReader$read$7":I
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_18
    .catchall {:try_start_18 .. :try_end_18} :catchall_15

    monitor-exit v2

    .line 148
    return-object v1

    .line 147
    :catchall_15
    move-exception v0

    goto :goto_20

    .end local v5    # "key":Ljava/lang/String;
    .restart local v23    # "key":Ljava/lang/String;
    :catchall_16
    move-exception v0

    move-object/from16 v5, v23

    .end local v23    # "key":Ljava/lang/String;
    .restart local v5    # "key":Ljava/lang/String;
    :goto_20
    monitor-exit v2

    throw v0

    .line 62
    .end local v1    # "spec":Lcom/multitrack/app/player/data/AudioSpec;
    .end local v4    # "ch":Lkotlin/jvm/internal/Ref$IntRef;
    .end local v5    # "key":Ljava/lang/String;
    .end local v8    # "lossless":Ljava/lang/Boolean;
    .end local v9    # "header":Ljava/lang/Object;
    .end local v10    # "sr":Lkotlin/jvm/internal/Ref$IntRef;
    .end local v11    # "bits":Lkotlin/jvm/internal/Ref$IntRef;
    .end local v12    # "f":Ljava/io/File;
    .end local v13    # "bitRate":Lkotlin/jvm/internal/Ref$LongRef;
    .end local v14    # "durationMs":Lkotlin/jvm/internal/Ref$LongRef;
    .end local v15    # "mime":Ljava/lang/Object;
    .end local v16    # "formatBits":I
    .end local v17    # "size":J
    .end local v19    # "notes":Ljava/util/ArrayList;
    .end local v21    # "ext":Ljava/lang/String;
    .end local v29    # "codec":Ljava/lang/String;
    .end local v40    # "vbr":Ljava/lang/Boolean;
    .end local v41    # "md5":Ljava/lang/String;
    .local v3, "key":Ljava/lang/String;
    :catchall_17
    move-exception v0

    move-object v5, v3

    .end local v3    # "key":Ljava/lang/String;
    .restart local v5    # "key":Ljava/lang/String;
    :goto_21
    monitor-exit v4

    throw v0

    nop

    :sswitch_data_0
    .sparse-switch
        -0x3c11ec0a -> :sswitch_3
        0xb26d66f -> :sswitch_2
        0x59ac6426 -> :sswitch_1
        0x59aeaa01 -> :sswitch_0
    .end sparse-switch
.end method
