.class public Lorg/jaudiotagger/audio/asf/data/FileHeader;
.super Lorg/jaudiotagger/audio/asf/data/Chunk;
.source "FileHeader.java"


# instance fields
.field private final duration:Ljava/math/BigInteger;

.field private final fileCreationTime:Ljava/util/Date;

.field private final fileSize:Ljava/math/BigInteger;

.field private final flags:J

.field private final maxPackageSize:J

.field private final minPackageSize:J

.field private final packageCount:Ljava/math/BigInteger;

.field private final timeEndPos:Ljava/math/BigInteger;

.field private final timeStartPos:Ljava/math/BigInteger;

.field private final uncompressedFrameSize:J


# direct methods
.method public constructor <init>(Ljava/math/BigInteger;Ljava/math/BigInteger;Ljava/math/BigInteger;Ljava/math/BigInteger;Ljava/math/BigInteger;Ljava/math/BigInteger;Ljava/math/BigInteger;JJJJ)V
    .locals 16
    .param p1, "chunckLen"    # Ljava/math/BigInteger;
    .param p2, "size"    # Ljava/math/BigInteger;
    .param p3, "fileTime"    # Ljava/math/BigInteger;
    .param p4, "pkgCount"    # Ljava/math/BigInteger;
    .param p5, "dur"    # Ljava/math/BigInteger;
    .param p6, "timestampStart"    # Ljava/math/BigInteger;
    .param p7, "timestampEnd"    # Ljava/math/BigInteger;
    .param p8, "headerFlags"    # J
    .param p10, "minPkgSize"    # J
    .param p12, "maxPkgSize"    # J
    .param p14, "uncmpVideoFrameSize"    # J

    .line 106
    move-object/from16 v0, p0

    sget-object v1, Lorg/jaudiotagger/audio/asf/data/GUID;->GUID_FILE:Lorg/jaudiotagger/audio/asf/data/GUID;

    move-object/from16 v2, p1

    invoke-direct {v0, v1, v2}, Lorg/jaudiotagger/audio/asf/data/Chunk;-><init>(Lorg/jaudiotagger/audio/asf/data/GUID;Ljava/math/BigInteger;)V

    .line 107
    move-object/from16 v1, p2

    iput-object v1, v0, Lorg/jaudiotagger/audio/asf/data/FileHeader;->fileSize:Ljava/math/BigInteger;

    .line 108
    move-object/from16 v3, p4

    iput-object v3, v0, Lorg/jaudiotagger/audio/asf/data/FileHeader;->packageCount:Ljava/math/BigInteger;

    .line 109
    move-object/from16 v4, p5

    iput-object v4, v0, Lorg/jaudiotagger/audio/asf/data/FileHeader;->duration:Ljava/math/BigInteger;

    .line 110
    move-object/from16 v5, p6

    iput-object v5, v0, Lorg/jaudiotagger/audio/asf/data/FileHeader;->timeStartPos:Ljava/math/BigInteger;

    .line 111
    move-object/from16 v6, p7

    iput-object v6, v0, Lorg/jaudiotagger/audio/asf/data/FileHeader;->timeEndPos:Ljava/math/BigInteger;

    .line 112
    move-wide/from16 v7, p8

    iput-wide v7, v0, Lorg/jaudiotagger/audio/asf/data/FileHeader;->flags:J

    .line 113
    move-wide/from16 v9, p10

    iput-wide v9, v0, Lorg/jaudiotagger/audio/asf/data/FileHeader;->minPackageSize:J

    .line 114
    move-wide/from16 v11, p12

    iput-wide v11, v0, Lorg/jaudiotagger/audio/asf/data/FileHeader;->maxPackageSize:J

    .line 115
    move-wide/from16 v13, p14

    iput-wide v13, v0, Lorg/jaudiotagger/audio/asf/data/FileHeader;->uncompressedFrameSize:J

    .line 116
    invoke-static/range {p3 .. p3}, Lorg/jaudiotagger/audio/asf/util/Utils;->getDateOf(Ljava/math/BigInteger;)Ljava/util/GregorianCalendar;

    move-result-object v15

    invoke-virtual {v15}, Ljava/util/GregorianCalendar;->getTime()Ljava/util/Date;

    move-result-object v15

    iput-object v15, v0, Lorg/jaudiotagger/audio/asf/data/FileHeader;->fileCreationTime:Ljava/util/Date;

    .line 117
    return-void
.end method


# virtual methods
.method public getDuration()Ljava/math/BigInteger;
    .locals 1

    .line 123
    iget-object v0, p0, Lorg/jaudiotagger/audio/asf/data/FileHeader;->duration:Ljava/math/BigInteger;

    return-object v0
.end method

.method public getDurationInSeconds()I
    .locals 3

    .line 133
    iget-object v0, p0, Lorg/jaudiotagger/audio/asf/data/FileHeader;->duration:Ljava/math/BigInteger;

    new-instance v1, Ljava/math/BigInteger;

    const-string v2, "10000000"

    invoke-direct {v1, v2}, Ljava/math/BigInteger;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Ljava/math/BigInteger;->divide(Ljava/math/BigInteger;)Ljava/math/BigInteger;

    move-result-object v0

    invoke-virtual {v0}, Ljava/math/BigInteger;->intValue()I

    move-result v0

    return v0
.end method

.method public getFileCreationTime()Ljava/util/Date;
    .locals 3

    .line 140
    new-instance v0, Ljava/util/Date;

    iget-object v1, p0, Lorg/jaudiotagger/audio/asf/data/FileHeader;->fileCreationTime:Ljava/util/Date;

    invoke-virtual {v1}, Ljava/util/Date;->getTime()J

    move-result-wide v1

    invoke-direct {v0, v1, v2}, Ljava/util/Date;-><init>(J)V

    return-object v0
.end method

.method public getFileSize()Ljava/math/BigInteger;
    .locals 1

    .line 147
    iget-object v0, p0, Lorg/jaudiotagger/audio/asf/data/FileHeader;->fileSize:Ljava/math/BigInteger;

    return-object v0
.end method

.method public getFlags()J
    .locals 2

    .line 154
    iget-wide v0, p0, Lorg/jaudiotagger/audio/asf/data/FileHeader;->flags:J

    return-wide v0
.end method

.method public getMaxPackageSize()J
    .locals 2

    .line 161
    iget-wide v0, p0, Lorg/jaudiotagger/audio/asf/data/FileHeader;->maxPackageSize:J

    return-wide v0
.end method

.method public getMinPackageSize()J
    .locals 2

    .line 168
    iget-wide v0, p0, Lorg/jaudiotagger/audio/asf/data/FileHeader;->minPackageSize:J

    return-wide v0
.end method

.method public getPackageCount()Ljava/math/BigInteger;
    .locals 1

    .line 175
    iget-object v0, p0, Lorg/jaudiotagger/audio/asf/data/FileHeader;->packageCount:Ljava/math/BigInteger;

    return-object v0
.end method

.method public getPreciseDuration()F
    .locals 4

    .line 186
    invoke-virtual {p0}, Lorg/jaudiotagger/audio/asf/data/FileHeader;->getDuration()Ljava/math/BigInteger;

    move-result-object v0

    invoke-virtual {v0}, Ljava/math/BigInteger;->doubleValue()D

    move-result-wide v0

    const-wide v2, 0x416312d000000000L    # 1.0E7

    div-double/2addr v0, v2

    double-to-float v0, v0

    return v0
.end method

.method public getTimeEndPos()Ljava/math/BigInteger;
    .locals 1

    .line 193
    iget-object v0, p0, Lorg/jaudiotagger/audio/asf/data/FileHeader;->timeEndPos:Ljava/math/BigInteger;

    return-object v0
.end method

.method public getTimeStartPos()Ljava/math/BigInteger;
    .locals 1

    .line 200
    iget-object v0, p0, Lorg/jaudiotagger/audio/asf/data/FileHeader;->timeStartPos:Ljava/math/BigInteger;

    return-object v0
.end method

.method public getUncompressedFrameSize()J
    .locals 2

    .line 207
    iget-wide v0, p0, Lorg/jaudiotagger/audio/asf/data/FileHeader;->uncompressedFrameSize:J

    return-wide v0
.end method

.method public prettyPrint(Ljava/lang/String;)Ljava/lang/String;
    .locals 5
    .param p1, "prefix"    # Ljava/lang/String;

    .line 217
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-super {p0, p1}, Lorg/jaudiotagger/audio/asf/data/Chunk;->prettyPrint(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 218
    .local v0, "result":Ljava/lang/StringBuilder;
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "  |-> Filesize      = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p0}, Lorg/jaudiotagger/audio/asf/data/FileHeader;->getFileSize()Ljava/math/BigInteger;

    move-result-object v2

    invoke-virtual {v2}, Ljava/math/BigInteger;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " Bytes"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget-object v2, Lorg/jaudiotagger/audio/asf/util/Utils;->LINE_SEPARATOR:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 219
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "  |-> Media duration= "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p0}, Lorg/jaudiotagger/audio/asf/data/FileHeader;->getDuration()Ljava/math/BigInteger;

    move-result-object v2

    new-instance v3, Ljava/math/BigInteger;

    const-string v4, "10000"

    invoke-direct {v3, v4}, Ljava/math/BigInteger;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v3}, Ljava/math/BigInteger;->divide(Ljava/math/BigInteger;)Ljava/math/BigInteger;

    move-result-object v2

    invoke-virtual {v2}, Ljava/math/BigInteger;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " ms"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget-object v2, Lorg/jaudiotagger/audio/asf/util/Utils;->LINE_SEPARATOR:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 220
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "  |-> Created at    = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p0}, Lorg/jaudiotagger/audio/asf/data/FileHeader;->getFileCreationTime()Ljava/util/Date;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget-object v2, Lorg/jaudiotagger/audio/asf/util/Utils;->LINE_SEPARATOR:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 221
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    return-object v1
.end method
