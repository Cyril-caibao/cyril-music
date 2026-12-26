.class public final Lcom/cyril/app/DawImport;
.super Ljava/lang/Object;
.source "DawImport.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/cyril/app/DawImport$Stem;
    }
.end annotation


# static fields
.field private static final UI:Landroid/os/Handler;

.field private static projectRate:I


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 36
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lcom/cyril/app/DawImport;->UI:Landroid/os/Handler;

    .line 37
    const v0, 0xbb80

    sput v0, Lcom/cyril/app/DawImport;->projectRate:I

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 39
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static applyToProject(Ljava/util/List;Ljava/lang/String;)V
    .locals 25
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/cyril/app/DawImport$Stem;",
            ">;",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 210
    const-string v0, "com.multitrack.app.model.Project"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 211
    const-string v1, "INSTANCE"

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v2

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    .line 212
    check-cast v2, Lcom/multitrack/app/model/Project;

    invoke-virtual {v2}, Lcom/multitrack/app/model/Project;->clearAll()V

    const-string v4, "getSampleRate"

    invoke-static {v2, v4}, Lcom/cyril/app/DawImport;->call(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Integer;

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    .line 213
    const-string v5, "com.multitrack.app.audio.PcmBuffer"

    invoke-static {v5}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v5

    .line 214
    const-string v6, "com.multitrack.app.audio.AudioBufferStore"

    invoke-static {v6}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v6

    .line 215
    invoke-virtual {v6, v1}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    invoke-virtual {v1, v3}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 216
    const-string v7, "kotlin.Triple"

    invoke-static {v7}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v13

    .line 217
    sget-object v8, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    sget-object v9, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    const-class v11, [F

    sget-object v12, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    const-class v10, [F

    filled-new-array/range {v8 .. v13}, [Ljava/lang/Class;

    move-result-object v7

    invoke-virtual {v5, v7}, Ljava/lang/Class;->getDeclaredConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v7

    .line 219
    const-string v8, "com.multitrack.app.audio.ConstantsKt"

    invoke-static {v8}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v8

    .line 220
    const-class v9, Ljava/lang/String;

    filled-new-array {v9}, [Ljava/lang/Class;

    move-result-object v9

    const-string v10, "genId"

    invoke-virtual {v8, v10, v9}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v8

    .line 221
    const/4 v9, 0x0

    new-array v10, v9, [Ljava/lang/Class;

    const-string v11, "addTrack"

    invoke-virtual {v0, v11, v10}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v10

    .line 222
    const-string v11, "com.multitrack.app.model.Track"

    invoke-static {v11}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v12

    const-class v13, Ljava/lang/String;

    const-class v14, Ljava/lang/String;

    sget-object v15, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    sget-object v16, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    const-class v17, Ljava/lang/String;

    filled-new-array/range {v12 .. v17}, [Ljava/lang/Class;

    move-result-object v11

    const-string v12, "addClip"

    invoke-virtual {v0, v12, v11}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    .line 224
    const-class v11, Ljava/lang/String;

    filled-new-array {v11, v5}, [Ljava/lang/Class;

    move-result-object v5

    const-string v11, "put"

    invoke-virtual {v6, v11, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v5

    .line 227
    invoke-interface/range {p0 .. p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_0
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    if-eqz v11, :cond_0

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Lcom/cyril/app/DawImport$Stem;

    .line 228
    new-array v12, v9, [Ljava/lang/Object;

    invoke-virtual {v10, v2, v12}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v13

    .line 229
    check-cast v13, Lcom/multitrack/app/model/Track;

    iget-object v12, v11, Lcom/cyril/app/DawImport$Stem;->name:Ljava/lang/String;

    invoke-virtual {v13, v12}, Lcom/multitrack/app/model/Track;->setName(Ljava/lang/String;)V

    const-string v12, "getColor"

    invoke-static {v13, v12}, Lcom/cyril/app/DawImport;->call(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v12

    move-object/from16 v18, v12

    check-cast v18, Ljava/lang/String;

    .line 230
    const-string v12, "buf"

    filled-new-array {v12}, [Ljava/lang/Object;

    move-result-object v12

    invoke-virtual {v8, v3, v12}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v12

    move-object v14, v12

    check-cast v14, Ljava/lang/String;

    .line 231
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v19

    const/4 v12, 0x2

    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v20

    iget-object v12, v11, Lcom/cyril/app/DawImport$Stem;->left:[F

    iget-object v15, v11, Lcom/cyril/app/DawImport$Stem;->right:[F

    iget v3, v11, Lcom/cyril/app/DawImport$Stem;->frames:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v23

    const/16 v24, 0x0

    move-object/from16 v21, v12

    move-object/from16 v22, v15

    filled-new-array/range {v19 .. v24}, [Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v7, v3}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    .line 232
    filled-new-array {v14, v3}, [Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v5, v1, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    invoke-static {v14}, Lcom/cyril/app/CylTarget;->addImportedBuffer(Ljava/lang/String;)V

    .line 233
    iget-object v15, v11, Lcom/cyril/app/DawImport$Stem;->name:Ljava/lang/String;

    iget v3, v11, Lcom/cyril/app/DawImport$Stem;->frames:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v16

    move-object v12, v10

    const-wide/16 v9, 0x0

    move/from16 v19, v4

    iget-wide v3, v11, Lcom/cyril/app/DawImport$Stem;->startFrame:J

    invoke-static {v9, v10, v3, v4}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v3

    long-to-int v3, v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v17

    filled-new-array/range {v13 .. v18}, [Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v0, v2, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 234
    move-object v10, v12

    move/from16 v4, v19

    const/4 v3, 0x0

    const/4 v9, 0x0

    goto :goto_0

    .line 236
    :cond_0
    :try_start_0
    const-string v0, "notifyChanged"

    invoke-static {v2, v0}, Lcom/cyril/app/DawImport;->call(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception v0

    .line 237
    :goto_1
    return-void
.end method

.method private static call(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 240
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const/4 v1, 0x0

    new-array v2, v1, [Ljava/lang/Class;

    invoke-virtual {v0, p1, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p1

    .line 241
    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 242
    new-array v0, v1, [Ljava/lang/Object;

    invoke-virtual {p1, p0, v0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method private static copyUri(Landroid/content/Context;Landroid/net/Uri;Ljava/io/File;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 306
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    invoke-virtual {p0, p1}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    move-result-object p0

    .line 307
    :try_start_0
    new-instance p1, Ljava/io/FileOutputStream;

    invoke-direct {p1, p2}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 308
    if-eqz p0, :cond_2

    .line 309
    const/16 p2, 0x2000

    :try_start_1
    new-array p2, p2, [B

    .line 311
    :goto_0
    invoke-virtual {p0, p2}, Ljava/io/InputStream;->read([B)I

    move-result v0

    if-lez v0, :cond_0

    const/4 v1, 0x0

    invoke-virtual {p1, p2, v1, v0}, Ljava/io/FileOutputStream;->write([BII)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    .line 312
    :cond_0
    :try_start_2
    invoke-virtual {p1}, Ljava/io/FileOutputStream;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    if-eqz p0, :cond_1

    invoke-virtual {p0}, Ljava/io/InputStream;->close()V

    .line 313
    :cond_1
    return-void

    .line 306
    :catchall_0
    move-exception p2

    goto :goto_1

    .line 308
    :cond_2
    :try_start_3
    new-instance p2, Ljava/io/IOException;

    const-string v0, "\u6253\u4e0d\u5f00\u6587\u4ef6"

    invoke-direct {p2, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p2
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 306
    :goto_1
    :try_start_4
    invoke-virtual {p1}, Ljava/io/FileOutputStream;->close()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    goto :goto_2

    :catchall_1
    move-exception p1

    :try_start_5
    invoke-virtual {p2, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_2
    throw p2
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    :catchall_2
    move-exception p1

    if-eqz p0, :cond_3

    :try_start_6
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_3

    goto :goto_3

    :catchall_3
    move-exception p0

    invoke-virtual {p1, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_3
    :goto_3
    throw p1
.end method

.method private static decodeCyl(Landroid/content/Context;Ljava/io/File;Ljava/lang/Object;)Ljava/util/List;
    .locals 24
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/io/File;",
            "Ljava/lang/Object;",
            ")",
            "Ljava/util/List<",
            "Lcom/cyril/app/DawImport$Stem;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 106
    invoke-virtual/range {p1 .. p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/cyril/codec/CylCodec;->nativeOpen(Ljava/lang/String;)J

    move-result-wide v10

    .line 107
    const-wide/16 v0, 0x0

    cmp-long v0, v10, v0

    if-eqz v0, :cond_9

    .line 109
    const/4 v0, 0x6

    :try_start_0
    new-array v0, v0, [I

    .line 110
    invoke-static {v10, v11, v0}, Lcom/cyril/codec/CylCodec;->nativeInfo(J[I)I

    move-result v1

    if-nez v1, :cond_8

    .line 111
    const/4 v12, 0x0

    aget v13, v0, v12

    const/4 v14, 0x1

    aget v1, v0, v14

    const/4 v1, 0x3

    aget v0, v0, v1

    .line 112
    invoke-static/range {p0 .. p0}, Lcom/cyril/app/DawImport;->projectRate(Landroid/content/Context;)I

    move-result v15

    .line 113
    new-instance v8, Ljava/util/ArrayList;

    invoke-direct {v8}, Ljava/util/ArrayList;-><init>()V

    .line 114
    move v9, v12

    :goto_0
    if-ge v9, v0, :cond_7

    .line 115
    new-instance v6, Ljava/io/File;

    invoke-virtual/range {p0 .. p0}, Landroid/content/Context;->getCacheDir()Ljava/io/File;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "daw-stem-"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v3

    invoke-virtual {v2, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "-"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ".wav"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v6, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 116
    const/4 v1, 0x2

    new-array v7, v1, [J

    .line 117
    invoke-static {v10, v11, v9, v7}, Lcom/cyril/codec/CylCodec;->nativeStemRange(JI[J)I

    move-result v1

    if-eqz v1, :cond_0

    move-object/from16 v3, p2

    move-object v1, v8

    move v4, v9

    goto/16 :goto_3

    .line 118
    :cond_0
    invoke-virtual {v6}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v3

    aget-wide v16, v7, v12

    aget-wide v18, v7, v14

    const/4 v4, 0x0

    move-wide v1, v10

    move v5, v9

    move-object/from16 v20, v6

    move-object/from16 v21, v7

    move-wide/from16 v6, v16

    move-object/from16 v22, v8

    move/from16 v23, v9

    move-wide/from16 v8, v18

    invoke-static/range {v1 .. v9}, Lcom/cyril/codec/CylCodec;->nativeDecodeRangeToWav(JLjava/lang/String;[FIJJ)I

    move-result v1

    if-eqz v1, :cond_1

    .line 120
    invoke-virtual/range {v20 .. v20}, Ljava/io/File;->delete()Z

    .line 121
    move-object/from16 v3, p2

    move-object/from16 v1, v22

    move/from16 v4, v23

    goto/16 :goto_3

    .line 123
    :cond_1
    invoke-static/range {v20 .. v20}, Lcom/cyril/app/DawImport;->readAll(Ljava/io/File;)[B

    move-result-object v1

    invoke-static {v1}, Lcom/cyril/codec/WavIo;->read([B)Lcom/cyril/codec/WavIo$Wav;

    move-result-object v1

    .line 124
    iget-object v2, v1, Lcom/cyril/codec/WavIo$Wav;->pcm:[S

    iget v3, v1, Lcom/cyril/codec/WavIo$Wav;->channels:I

    invoke-static {v2, v12, v3}, Lcom/cyril/app/DawImport;->toFloat([SII)[F

    move-result-object v2

    .line 125
    iget v3, v1, Lcom/cyril/codec/WavIo$Wav;->channels:I

    if-le v3, v14, :cond_2

    iget-object v3, v1, Lcom/cyril/codec/WavIo$Wav;->pcm:[S

    iget v1, v1, Lcom/cyril/codec/WavIo$Wav;->channels:I

    invoke-static {v3, v14, v1}, Lcom/cyril/app/DawImport;->toFloat([SII)[F

    move-result-object v1

    goto :goto_1

    :cond_2
    move-object v1, v2

    .line 126
    :goto_1
    if-eq v13, v15, :cond_4

    .line 127
    invoke-static {v2, v13, v15}, Lcom/cyril/codec/Resampler;->resample([FII)[F

    move-result-object v2

    .line 128
    if-ne v1, v2, :cond_3

    move-object v1, v2

    goto :goto_2

    :cond_3
    invoke-static {v1, v13, v15}, Lcom/cyril/codec/Resampler;->resample([FII)[F

    move-result-object v1

    .line 130
    :cond_4
    :goto_2
    new-instance v3, Lcom/cyril/app/DawImport$Stem;

    invoke-direct {v3}, Lcom/cyril/app/DawImport$Stem;-><init>()V

    .line 131
    move/from16 v4, v23

    invoke-static {v10, v11, v4}, Lcom/cyril/codec/CylCodec;->nativeStemName(JI)Ljava/lang/String;

    move-result-object v5

    .line 132
    if-eqz v5, :cond_5

    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    if-eqz v6, :cond_6

    :cond_5
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "\u8f68 "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    add-int/lit8 v9, v4, 0x1

    invoke-virtual {v5, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    :cond_6
    iput-object v5, v3, Lcom/cyril/app/DawImport$Stem;->name:Ljava/lang/String;

    .line 133
    iput-object v2, v3, Lcom/cyril/app/DawImport$Stem;->left:[F

    .line 134
    iput-object v1, v3, Lcom/cyril/app/DawImport$Stem;->right:[F

    .line 135
    array-length v1, v2

    iput v1, v3, Lcom/cyril/app/DawImport$Stem;->frames:I

    .line 136
    aget-wide v1, v21, v12

    long-to-double v1, v1

    int-to-double v5, v15

    mul-double/2addr v1, v5

    int-to-double v5, v13

    div-double/2addr v1, v5

    invoke-static {v1, v2}, Ljava/lang/Math;->round(D)J

    move-result-wide v1

    # 4.0.19: 恢复 CYL 每轨真实起始帧，保存工程时才能写回原始 start。
    iput-wide v1, v3, Lcom/cyril/app/DawImport$Stem;->startFrame:J

    .line 137
    move-object/from16 v1, v22

    invoke-interface {v1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 139
    invoke-virtual/range {v20 .. v20}, Ljava/io/File;->delete()Z

    .line 140
    int-to-float v2, v4

    const/high16 v3, 0x3f800000    # 1.0f

    add-float/2addr v2, v3

    invoke-static {v14, v0}, Ljava/lang/Math;->max(II)I

    move-result v3

    int-to-float v3, v3

    div-float/2addr v2, v3

    move-object/from16 v3, p2

    invoke-static {v3, v2}, Lcom/cyril/app/DawImport;->setProgress(Ljava/lang/Object;F)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 114
    :goto_3
    add-int/lit8 v9, v4, 0x1

    move-object v8, v1

    goto/16 :goto_0

    .line 142
    :cond_7
    move-object v1, v8

    .line 144
    invoke-static {v10, v11}, Lcom/cyril/codec/CylCodec;->nativeClose(J)V

    .line 142
    return-object v1

    .line 110
    :cond_8
    :try_start_1
    new-instance v0, Ljava/io/IOException;

    const-string v1, "\u8bfb\u4e0d\u5230\u5bb9\u5668\u4fe1\u606f"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 144
    :catchall_0
    move-exception v0

    invoke-static {v10, v11}, Lcom/cyril/codec/CylCodec;->nativeClose(J)V

    .line 145
    throw v0

    .line 107
    :cond_9
    new-instance v0, Ljava/io/IOException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u6253\u4e0d\u5f00 CYL\uff1a"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-static {}, Lcom/cyril/codec/CylCodec;->lastError()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private static decodeCyr(Landroid/content/Context;Ljava/io/File;Ljava/lang/Object;)Ljava/util/List;
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/io/File;",
            "Ljava/lang/Object;",
            ")",
            "Ljava/util/List<",
            "Lcom/cyril/app/DawImport$Stem;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 150
    invoke-static {p1}, Lcom/cyril/app/DawImport;->readAll(Ljava/io/File;)[B

    move-result-object p1

    .line 151
    invoke-static {p1}, Lcom/cyril/codec/NeuralContainer;->read([B)Lcom/cyril/codec/NeuralContainer$Parsed;

    move-result-object p1

    .line 152
    invoke-static {p0}, Lcom/cyril/app/DawImport;->projectRate(Landroid/content/Context;)I

    move-result v0

    .line 154
    iget-object v1, p1, Lcom/cyril/codec/NeuralContainer$Parsed;->media:[B

    const/4 v2, 0x0

    const/high16 v3, 0x3f800000    # 1.0f

    if-eqz v1, :cond_4

    iget-object v1, p1, Lcom/cyril/codec/NeuralContainer$Parsed;->media:[B

    array-length v1, v1

    if-lez v1, :cond_4

    .line 155
    iget-object v1, p1, Lcom/cyril/codec/NeuralContainer$Parsed;->header:Lcom/cyril/codec/NeuralContainer$Header;

    iget-object v1, v1, Lcom/cyril/codec/NeuralContainer$Header;->mediaExt:Ljava/lang/String;

    if-eqz v1, :cond_1

    iget-object v1, p1, Lcom/cyril/codec/NeuralContainer$Parsed;->header:Lcom/cyril/codec/NeuralContainer$Header;

    iget-object v1, v1, Lcom/cyril/codec/NeuralContainer$Header;->mediaExt:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    :cond_0
    iget-object v1, p1, Lcom/cyril/codec/NeuralContainer$Parsed;->header:Lcom/cyril/codec/NeuralContainer$Header;

    iget-object v1, v1, Lcom/cyril/codec/NeuralContainer$Header;->mediaExt:Ljava/lang/String;

    goto :goto_1

    :cond_1
    :goto_0
    const-string v1, "m4a"

    .line 156
    :goto_1
    new-instance v4, Ljava/io/File;

    invoke-virtual {p0}, Landroid/content/Context;->getCacheDir()Ljava/io/File;

    move-result-object v5

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "daw-cyrmedia-"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v7

    invoke-virtual {v6, v7, v8}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, "."

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v4, v5, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 157
    new-instance v1, Ljava/io/FileOutputStream;

    invoke-direct {v1, v4}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    :try_start_0
    iget-object p1, p1, Lcom/cyril/codec/NeuralContainer$Parsed;->media:[B

    invoke-virtual {v1, p1}, Ljava/io/FileOutputStream;->write([B)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    invoke-virtual {v1}, Ljava/io/FileOutputStream;->close()V

    .line 158
    new-instance p1, Ljava/io/File;

    invoke-virtual {p0}, Landroid/content/Context;->getCacheDir()Ljava/io/File;

    move-result-object v1

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "daw-cyr-"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v6

    invoke-virtual {v5, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, ".wav"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {p1, v1, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 160
    :try_start_1
    invoke-static {v4}, Landroid/net/Uri;->fromFile(Ljava/io/File;)Landroid/net/Uri;

    move-result-object v1

    const-string v5, "cyr"

    invoke-static {p0, v1, v0, p1, v5}, Lcom/cyril/codec/AudioImport;->decodeStereoToWav(Landroid/content/Context;Landroid/net/Uri;ILjava/io/File;Ljava/lang/String;)[I

    move-result-object p0

    .line 161
    invoke-static {p1}, Lcom/cyril/app/DawImport;->readAll(Ljava/io/File;)[B

    move-result-object v0

    invoke-static {v0}, Lcom/cyril/codec/WavIo;->read([B)Lcom/cyril/codec/WavIo$Wav;

    move-result-object v0

    .line 162
    iget-object v1, v0, Lcom/cyril/codec/WavIo$Wav;->pcm:[S

    iget v5, v0, Lcom/cyril/codec/WavIo$Wav;->channels:I

    invoke-static {v1, v2, v5}, Lcom/cyril/app/DawImport;->toFloat([SII)[F

    move-result-object v1

    .line 163
    iget v5, v0, Lcom/cyril/codec/WavIo$Wav;->channels:I

    const/4 v6, 0x1

    if-le v5, v6, :cond_2

    iget-object v5, v0, Lcom/cyril/codec/WavIo$Wav;->pcm:[S

    iget v0, v0, Lcom/cyril/codec/WavIo$Wav;->channels:I

    invoke-static {v5, v6, v0}, Lcom/cyril/app/DawImport;->toFloat([SII)[F

    move-result-object v0

    goto :goto_2

    :cond_2
    move-object v0, v1

    .line 164
    :goto_2
    array-length v5, p0

    if-lez v5, :cond_3

    aget p0, p0, v2

    array-length p0, v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 169
    :cond_3
    invoke-virtual {v4}, Ljava/io/File;->delete()Z

    .line 171
    invoke-virtual {p1}, Ljava/io/File;->delete()Z

    .line 172
    nop

    .line 173
    goto/16 :goto_8

    .line 169
    :catchall_0
    move-exception p0

    invoke-virtual {v4}, Ljava/io/File;->delete()Z

    .line 171
    invoke-virtual {p1}, Ljava/io/File;->delete()Z

    .line 172
    throw p0

    .line 157
    :catchall_1
    move-exception p0

    :try_start_2
    invoke-virtual {v1}, Ljava/io/FileOutputStream;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    goto :goto_3

    :catchall_2
    move-exception p1

    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_3
    throw p0

    .line 174
    :cond_4
    new-instance v1, Lcom/cyril/codec/NeuralCodec;

    invoke-direct {v1, p0}, Lcom/cyril/codec/NeuralCodec;-><init>(Landroid/content/Context;)V

    .line 175
    invoke-virtual {v1}, Lcom/cyril/codec/NeuralCodec;->isLoaded()Z

    move-result p0

    const/4 v4, 0x0

    if-nez p0, :cond_5

    invoke-virtual {v1, v4}, Lcom/cyril/codec/NeuralCodec;->load(Lcom/cyril/codec/NeuralCodec$Progress;)V

    .line 176
    :cond_5
    iget-object p0, p1, Lcom/cyril/codec/NeuralContainer$Parsed;->header:Lcom/cyril/codec/NeuralContainer$Header;

    iget p0, p0, Lcom/cyril/codec/NeuralContainer$Header;->codebooks:I

    iget-object v5, p1, Lcom/cyril/codec/NeuralContainer$Parsed;->header:Lcom/cyril/codec/NeuralContainer$Header;

    iget v5, v5, Lcom/cyril/codec/NeuralContainer$Header;->frameCount:I

    .line 177
    iget-object v6, p1, Lcom/cyril/codec/NeuralContainer$Parsed;->codes:[I

    invoke-virtual {v1, v6, p0, v5, v4}, Lcom/cyril/codec/NeuralCodec;->decode([IIILcom/cyril/codec/NeuralCodec$Progress;)[F

    move-result-object v6

    .line 178
    iget-object v7, p1, Lcom/cyril/codec/NeuralContainer$Parsed;->codesR:[I

    if-eqz v7, :cond_6

    iget-object v7, p1, Lcom/cyril/codec/NeuralContainer$Parsed;->codesR:[I

    invoke-virtual {v1, v7, p0, v5, v4}, Lcom/cyril/codec/NeuralCodec;->decode([IIILcom/cyril/codec/NeuralCodec$Progress;)[F

    move-result-object p0

    goto :goto_4

    :cond_6
    move-object p0, v6

    .line 179
    :goto_4
    iget-object v1, p1, Lcom/cyril/codec/NeuralContainer$Parsed;->header:Lcom/cyril/codec/NeuralContainer$Header;

    iget v1, v1, Lcom/cyril/codec/NeuralContainer$Header;->gain:F

    const/4 v4, 0x0

    cmpl-float v1, v1, v4

    if-lez v1, :cond_7

    iget-object p1, p1, Lcom/cyril/codec/NeuralContainer$Parsed;->header:Lcom/cyril/codec/NeuralContainer$Header;

    iget p1, p1, Lcom/cyril/codec/NeuralContainer$Header;->gain:F

    goto :goto_5

    :cond_7
    move p1, v3

    .line 180
    :goto_5
    const/16 v1, 0x5dc0

    invoke-static {v6, v1, v0}, Lcom/cyril/codec/Resampler;->resample([FII)[F

    move-result-object v4

    .line 181
    if-ne p0, v4, :cond_8

    move-object v0, v4

    goto :goto_6

    :cond_8
    invoke-static {p0, v1, v0}, Lcom/cyril/codec/Resampler;->resample([FII)[F

    move-result-object p0

    move-object v0, p0

    .line 182
    :goto_6
    cmpl-float p0, p1, v3

    if-eqz p0, :cond_a

    .line 183
    invoke-virtual {v4}, [F->clone()Ljava/lang/Object;

    move-result-object p0

    move-object v1, p0

    check-cast v1, [F

    invoke-virtual {v0}, [F->clone()Ljava/lang/Object;

    move-result-object p0

    move-object v0, p0

    check-cast v0, [F

    .line 184
    nop

    :goto_7
    array-length p0, v1

    if-ge v2, p0, :cond_9

    aget p0, v1, v2

    mul-float/2addr p0, p1

    aput p0, v1, v2

    aget p0, v0, v2

    mul-float/2addr p0, p1

    aput p0, v0, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_7

    .line 185
    :cond_9
    goto :goto_8

    .line 182
    :cond_a
    move-object v1, v4

    .line 188
    :goto_8
    new-instance p0, Lcom/cyril/app/DawImport$Stem;

    invoke-direct {p0}, Lcom/cyril/app/DawImport$Stem;-><init>()V

    .line 189
    const-string p1, "CYR"

    iput-object p1, p0, Lcom/cyril/app/DawImport$Stem;->name:Ljava/lang/String;

    .line 190
    iput-object v1, p0, Lcom/cyril/app/DawImport$Stem;->left:[F

    .line 191
    iput-object v0, p0, Lcom/cyril/app/DawImport$Stem;->right:[F

    .line 192
    array-length p1, v1

    iput p1, p0, Lcom/cyril/app/DawImport$Stem;->frames:I

    .line 193
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/cyril/app/DawImport$Stem;->startFrame:J

    .line 194
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    .line 195
    invoke-interface {p1, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 196
    invoke-static {p2, v3}, Lcom/cyril/app/DawImport;->setProgress(Ljava/lang/Object;F)V

    .line 197
    return-object p1
.end method

.method private static f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/reflect/Field;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 325
    invoke-static {p0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object p0

    .line 326
    const/4 p1, 0x1

    invoke-virtual {p0, p1}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 327
    return-object p0
.end method

.method public static importFile(Ljava/lang/Object;Landroid/net/Uri;)Z
    .locals 9

    .line 51
    invoke-static {}, Lcom/cyril/app/AppCtxProvider;->app()Landroid/content/Context;

    move-result-object v1

    .line 52
    const/4 v0, 0x0

    if-eqz v1, :cond_7

    if-nez p1, :cond_0

    goto/16 :goto_5

    .line 53
    :cond_0
    invoke-static {v1, p1}, Lcom/cyril/app/DawImport;->queryName(Landroid/content/Context;Landroid/net/Uri;)Ljava/lang/String;

    move-result-object v2

    .line 54
    if-nez v2, :cond_1

    const-string v3, ""

    goto :goto_0

    :cond_1
    sget-object v3, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v2, v3}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v3

    .line 55
    :goto_0
    const-string v4, ".cyr"

    invoke-virtual {v3, v4}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v4

    const/4 v6, 0x1

    if-nez v4, :cond_3

    const-string v4, ".cyl"

    invoke-virtual {v3, v4}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_2

    goto :goto_1

    :cond_2
    move v4, v0

    goto :goto_2

    :cond_3
    :goto_1
    move v4, v6

    .line 56
    :goto_2
    invoke-static {v1, p1}, Lcom/cyril/app/DawImport;->sniff(Landroid/content/Context;Landroid/net/Uri;)Ljava/lang/String;

    move-result-object v5

    .line 57
    if-nez v4, :cond_4

    const-string v4, "CYL1"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_4

    const-string v4, "CYR1"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_4

    return v0

    .line 59
    :cond_4
    if-eqz v2, :cond_6

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_5

    goto :goto_3

    :cond_5
    move-object v5, v2

    goto :goto_4

    :cond_6
    :goto_3
    const-string v0, "\u97f3\u9891\u5de5\u7a0b"

    move-object v5, v0

    .line 60
    :goto_4
    invoke-static {p0, v6}, Lcom/cyril/app/DawImport;->setImporting(Ljava/lang/Object;Z)V

    .line 61
    const/4 v0, 0x0

    invoke-static {p0, v0}, Lcom/cyril/app/DawImport;->setProgress(Ljava/lang/Object;F)V

    .line 62
    new-instance v7, Ljava/lang/Thread;

    new-instance v8, Lcom/cyril/app/DawImport$$ExternalSyntheticLambda1;

    move-object v0, v8

    move-object v2, v3

    move-object v3, p1

    move-object v4, p0

    invoke-direct/range {v0 .. v5}, Lcom/cyril/app/DawImport$$ExternalSyntheticLambda1;-><init>(Landroid/content/Context;Ljava/lang/String;Landroid/net/Uri;Ljava/lang/Object;Ljava/lang/String;)V

    const-string p0, "daw-import"

    invoke-direct {v7, v8, p0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 99
    invoke-virtual {v7}, Ljava/lang/Thread;->start()V

    .line 100
    return v6

    .line 52
    :cond_7
    :goto_5
    return v0
.end method

.method static synthetic lambda$importFile$0(Ljava/lang/Object;Ljava/util/List;Ljava/lang/String;Ljava/lang/String;)V
    .locals 7

    .line 83
    const/4 v0, 0x0

    invoke-static {p0, v0}, Lcom/cyril/app/DawImport;->setImporting(Ljava/lang/Object;Z)V

    .line 84
    if-eqz p1, :cond_2

    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto/16 :goto_2

    .line 89
    :cond_0
    :try_start_0
    invoke-static {p1, p3}, Lcom/cyril/app/DawImport;->applyToProject(Ljava/util/List;Ljava/lang/String;)V

    .line 90
    nop

    .line 91
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    const-wide/16 v0, 0x0

    :goto_0
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/cyril/app/DawImport$Stem;

    iget-wide v3, v2, Lcom/cyril/app/DawImport$Stem;->startFrame:J

    iget v2, v2, Lcom/cyril/app/DawImport$Stem;->frames:I

    int-to-long v5, v2

    add-long/2addr v3, v5

    invoke-static {v0, v1, v3, v4}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v0

    goto :goto_0

    .line 92
    :cond_1
    const/high16 p2, 0x3f800000    # 1.0f

    invoke-static {p0, p2}, Lcom/cyril/app/DawImport;->setProgress(Ljava/lang/Object;F)V

    .line 93
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u5df2\u5bfc\u5165 "

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string p3, "\uff1a"

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " \u8f68 \u00b7 "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    sget-object p2, Ljava/util/Locale;->US:Ljava/util/Locale;

    const-string p3, "%.2f"

    long-to-double v0, v0

    sget v2, Lcom/cyril/app/DawImport;->projectRate:I

    int-to-double v2, v2

    div-double/2addr v0, v2

    .line 94
    invoke-static {v0, v1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    invoke-static {p2, p3, v0}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " s"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 93
    invoke-static {p0, p1}, Lcom/cyril/app/DawImport;->showToast(Ljava/lang/Object;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 97
    goto :goto_1

    .line 95
    :catchall_0
    move-exception p1

    .line 96
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "\u5199\u5165\u5de5\u7a0b\u5931\u8d25\uff1a"

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/cyril/app/DawImport;->showToast(Ljava/lang/Object;Ljava/lang/String;)V

    .line 98
    :goto_1
    return-void

    .line 85
    :cond_2
    :goto_2
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "\u5bfc\u5165\u5931\u8d25\uff1a"

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    if-nez p2, :cond_3

    const-string p2, "\u6ca1\u6709\u53ef\u7528\u7684\u97f3\u8f68"

    :cond_3
    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/cyril/app/DawImport;->showToast(Ljava/lang/Object;Ljava/lang/String;)V

    .line 86
    return-void
.end method

.method static synthetic lambda$importFile$1(Landroid/content/Context;Ljava/lang/String;Landroid/net/Uri;Ljava/lang/Object;Ljava/lang/String;)V
    .locals 8

    .line 63
    const-string v0, ".cyr"

    .line 64
    nop

    .line 66
    const/4 v1, 0x0

    :try_start_0
    new-instance v2, Ljava/io/File;

    invoke-virtual {p0}, Landroid/content/Context;->getCacheDir()Ljava/io/File;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "daw-"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v5

    invoke-virtual {v4, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v4

    .line 67
    invoke-virtual {p1, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_0

    goto :goto_0

    :cond_0
    const-string v0, ".cyl"

    :goto_0
    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v2, v3, p1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 68
    invoke-static {p0, p2, v2}, Lcom/cyril/app/DawImport;->copyUri(Landroid/content/Context;Landroid/net/Uri;Ljava/io/File;)V
    invoke-static {p0, p2, v2, p4}, Lcom/cyril/app/CylTarget;->setFromImport(Landroid/content/Context;Landroid/net/Uri;Ljava/io/File;Ljava/lang/String;)V

    .line 69
    const/4 p1, 0x4

    new-array p2, p1, [B

    .line 70
    new-instance v0, Ljava/io/FileInputStream;

    invoke-direct {v0, v2}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 71
    :try_start_1
    invoke-virtual {v0, p2}, Ljava/io/InputStream;->read([B)I

    move-result v3
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-ne v3, p1, :cond_3

    .line 72
    :try_start_2
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V

    .line 73
    new-instance p1, Ljava/lang/String;

    const-string v0, "ISO-8859-1"

    invoke-direct {p1, p2, v0}, Ljava/lang/String;-><init>([BLjava/lang/String;)V

    .line 74
    const-string p2, "CYL1"

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_1

    invoke-static {p0, v2, p3}, Lcom/cyril/app/DawImport;->decodeCyl(Landroid/content/Context;Ljava/io/File;Ljava/lang/Object;)Ljava/util/List;

    move-result-object p0

    move-object v7, v1

    move-object v1, p0

    move-object p0, v7

    goto :goto_1

    .line 75
    :cond_1
    const-string p2, "CYR1"

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_2

    invoke-static {p0, v2, p3}, Lcom/cyril/app/DawImport;->decodeCyr(Landroid/content/Context;Ljava/io/File;Ljava/lang/Object;)Ljava/util/List;

    move-result-object p0

    move-object v7, v1

    move-object v1, p0

    move-object p0, v7

    goto :goto_1

    .line 76
    :cond_2
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "\u4e0d\u662f .cyl / .cyr\uff08\u5934\u90e8 "

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, "\uff09"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 79
    :goto_1
    goto :goto_3

    .line 71
    :cond_3
    :try_start_3
    new-instance p0, Ljava/io/IOException;

    const-string p1, "\u6587\u4ef6\u8fc7\u77ed"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 70
    :catchall_0
    move-exception p0

    :try_start_4
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    goto :goto_2

    :catchall_1
    move-exception p1

    :try_start_5
    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_2
    throw p0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    .line 77
    :catchall_2
    move-exception p0

    .line 78
    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_4

    invoke-virtual {p0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object p0

    goto :goto_3

    :cond_4
    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p0

    .line 80
    :goto_3
    nop

    .line 81
    nop

    .line 82
    sget-object p1, Lcom/cyril/app/DawImport;->UI:Landroid/os/Handler;

    new-instance p2, Lcom/cyril/app/DawImport$$ExternalSyntheticLambda0;

    invoke-direct {p2, p3, v1, p0, p4}, Lcom/cyril/app/DawImport$$ExternalSyntheticLambda0;-><init>(Ljava/lang/Object;Ljava/util/List;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 99
    return-void
.end method

.method static synthetic lambda$setProgress$2(Ljava/lang/Object;F)V
    .locals 3

    .line 267
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v1, "setImportProgress"

    sget-object v2, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    filled-new-array {v2}, [Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    .line 268
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 269
    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {v0, p0, p1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 270
    :catchall_0
    move-exception p0

    :goto_0
    nop

    .line 271
    return-void
.end method

.method private static projectRate(Landroid/content/Context;)I
    .locals 1

    .line 247
    :try_start_0
    const-string p0, "com.multitrack.app.model.Project"

    invoke-static {p0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object p0

    .line 248
    const-string v0, "INSTANCE"

    invoke-virtual {p0, v0}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object p0

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 249
    const-string v0, "getSampleRate"

    invoke-static {p0, v0}, Lcom/cyril/app/DawImport;->call(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    sput p0, Lcom/cyril/app/DawImport;->projectRate:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 250
    :catchall_0
    move-exception p0

    :goto_0
    nop

    .line 251
    sget p0, Lcom/cyril/app/DawImport;->projectRate:I

    return p0
.end method

.method private static queryName(Landroid/content/Context;Landroid/net/Uri;)Ljava/lang/String;
    .locals 6

    .line 297
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string p0, "_display_name"

    filled-new-array {p0}, [Ljava/lang/String;

    move-result-object v2

    .line 298
    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    move-object v1, p1

    invoke-virtual/range {v0 .. v5}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 299
    if-eqz p0, :cond_2

    :try_start_1
    invoke-interface {p0}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v0

    if-eqz v0, :cond_2

    const/4 v0, 0x0

    invoke-interface {p0, v0}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 300
    if-eqz p0, :cond_0

    :try_start_2
    invoke-interface {p0}, Landroid/database/Cursor;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 299
    :cond_0
    return-object v0

    .line 297
    :catchall_0
    move-exception v0

    if-eqz p0, :cond_1

    :try_start_3
    invoke-interface {p0}, Landroid/database/Cursor;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception p0

    :try_start_4
    invoke-virtual {v0, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_1
    :goto_0
    throw v0

    .line 300
    :cond_2
    if-eqz p0, :cond_3

    invoke-interface {p0}, Landroid/database/Cursor;->close()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    goto :goto_1

    :catchall_2
    move-exception p0

    .line 301
    :cond_3
    :goto_1
    invoke-virtual {p1}, Landroid/net/Uri;->getLastPathSegment()Ljava/lang/String;

    move-result-object p0

    .line 302
    if-nez p0, :cond_4

    const-string p0, ""

    :cond_4
    return-object p0
.end method

.method private static readAll(Ljava/io/File;)[B
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 316
    new-instance v0, Ljava/io/FileInputStream;

    invoke-direct {v0, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    .line 317
    :try_start_0
    invoke-virtual {p0}, Ljava/io/File;->length()J

    move-result-wide v1

    long-to-int p0, v1

    new-array v1, p0, [B

    .line 318
    const/4 v2, 0x0

    .line 319
    :goto_0
    if-ge v2, p0, :cond_0

    sub-int v3, p0, v2

    invoke-virtual {v0, v1, v2, v3}, Ljava/io/FileInputStream;->read([BII)I

    move-result v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-lez v3, :cond_0

    add-int/2addr v2, v3

    goto :goto_0

    .line 320
    :cond_0
    nop

    .line 321
    invoke-virtual {v0}, Ljava/io/FileInputStream;->close()V

    .line 320
    return-object v1

    .line 316
    :catchall_0
    move-exception p0

    :try_start_1
    invoke-virtual {v0}, Ljava/io/FileInputStream;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception v0

    invoke-virtual {p0, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_1
    throw p0
.end method

.method private static setImporting(Ljava/lang/Object;Z)V
    .locals 3

    .line 258
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v1, "setImporting"

    sget-object v2, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    filled-new-array {v2}, [Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    .line 259
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 260
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {v0, p0, p1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 261
    :catchall_0
    move-exception p0

    :goto_0
    nop

    .line 262
    return-void
.end method

.method private static setProgress(Ljava/lang/Object;F)V
    .locals 2

    .line 265
    sget-object v0, Lcom/cyril/app/DawImport;->UI:Landroid/os/Handler;

    new-instance v1, Lcom/cyril/app/DawImport$$ExternalSyntheticLambda2;

    invoke-direct {v1, p0, p1}, Lcom/cyril/app/DawImport$$ExternalSyntheticLambda2;-><init>(Ljava/lang/Object;F)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 272
    return-void
.end method

.method private static showToast(Ljava/lang/Object;Ljava/lang/String;)V
    .locals 3

    .line 276
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v1, "showToast"

    const-class v2, Ljava/lang/String;

    filled-new-array {v2}, [Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    .line 277
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 278
    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {v0, p0, p1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 279
    :catchall_0
    move-exception p0

    :goto_0
    nop

    .line 280
    return-void
.end method

.method private static sniff(Landroid/content/Context;Landroid/net/Uri;)Ljava/lang/String;
    .locals 3

    .line 286
    const/4 v0, 0x0

    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    invoke-virtual {p0, p1}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    move-result-object p0

    .line 287
    if-nez p0, :cond_1

    .line 291
    if-eqz p0, :cond_0

    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 287
    :cond_0
    return-object v0

    .line 288
    :cond_1
    const/4 p1, 0x4

    :try_start_1
    new-array v1, p1, [B

    .line 289
    invoke-virtual {p0, v1}, Ljava/io/InputStream;->read([B)I

    move-result v2

    .line 290
    if-ne v2, p1, :cond_2

    new-instance p1, Ljava/lang/String;

    const-string v2, "ISO-8859-1"

    invoke-direct {p1, v1, v2}, Ljava/lang/String;-><init>([BLjava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :cond_2
    move-object p1, v0

    .line 291
    :goto_0
    if-eqz p0, :cond_3

    :try_start_2
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 290
    :cond_3
    return-object p1

    .line 286
    :catchall_0
    move-exception p1

    if-eqz p0, :cond_4

    :try_start_3
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception p0

    :try_start_4
    invoke-virtual {p1, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_4
    :goto_1
    throw p1
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    .line 291
    :catchall_2
    move-exception p0

    .line 292
    return-object v0
.end method

.method private static toFloat([SII)[F
    .locals 5

    .line 201
    array-length v0, p0

    div-int/2addr v0, p2

    .line 202
    new-array v1, v0, [F

    .line 203
    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_0

    mul-int v3, v2, p2

    add-int/2addr v3, p1

    aget-short v3, p0, v3

    int-to-float v3, v3

    const/high16 v4, 0x47000000    # 32768.0f

    div-float/2addr v3, v4

    aput v3, v1, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 204
    :cond_0
    return-object v1
.end method
