.class public Lorg/jaudiotagger/audio/asf/io/MetadataReader;
.super Ljava/lang/Object;
.source "MetadataReader.java"

# interfaces
.implements Lorg/jaudiotagger/audio/asf/io/ChunkReader;


# static fields
.field static final synthetic $assertionsDisabled:Z

.field private static final APPLYING:[Lorg/jaudiotagger/audio/asf/data/GUID;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 16
    nop

    .line 21
    const/4 v0, 0x3

    new-array v0, v0, [Lorg/jaudiotagger/audio/asf/data/GUID;

    sget-object v1, Lorg/jaudiotagger/audio/asf/data/ContainerType;->EXTENDED_CONTENT:Lorg/jaudiotagger/audio/asf/data/ContainerType;

    invoke-virtual {v1}, Lorg/jaudiotagger/audio/asf/data/ContainerType;->getContainerGUID()Lorg/jaudiotagger/audio/asf/data/GUID;

    move-result-object v1

    const/4 v2, 0x0

    aput-object v1, v0, v2

    sget-object v1, Lorg/jaudiotagger/audio/asf/data/ContainerType;->METADATA_OBJECT:Lorg/jaudiotagger/audio/asf/data/ContainerType;

    invoke-virtual {v1}, Lorg/jaudiotagger/audio/asf/data/ContainerType;->getContainerGUID()Lorg/jaudiotagger/audio/asf/data/GUID;

    move-result-object v1

    const/4 v2, 0x1

    aput-object v1, v0, v2

    sget-object v1, Lorg/jaudiotagger/audio/asf/data/ContainerType;->METADATA_LIBRARY_OBJECT:Lorg/jaudiotagger/audio/asf/data/ContainerType;

    invoke-virtual {v1}, Lorg/jaudiotagger/audio/asf/data/ContainerType;->getContainerGUID()Lorg/jaudiotagger/audio/asf/data/GUID;

    move-result-object v1

    const/4 v2, 0x2

    aput-object v1, v0, v2

    sput-object v0, Lorg/jaudiotagger/audio/asf/io/MetadataReader;->APPLYING:[Lorg/jaudiotagger/audio/asf/data/GUID;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 16
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private readBoolean(Ljava/io/InputStream;I)Z
    .locals 5
    .param p1, "stream"    # Ljava/io/InputStream;
    .param p2, "bytes"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 126
    new-array v0, p2, [B

    .line 127
    .local v0, "tmp":[B
    invoke-virtual {p1, v0}, Ljava/io/InputStream;->read([B)I

    .line 128
    const/4 v1, 0x0

    .line 129
    .local v1, "result":Z
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_0
    if-ge v2, p2, :cond_5

    .line 130
    add-int/lit8 v3, p2, -0x1

    if-ne v2, v3, :cond_2

    .line 131
    aget-byte v3, v0, v2

    const/4 v4, 0x1

    if-ne v3, v4, :cond_0

    move v3, v4

    goto :goto_1

    :cond_0
    const/4 v3, 0x0

    :goto_1
    move v1, v3

    .line 132
    aget-byte v3, v0, v2

    if-eqz v3, :cond_3

    aget-byte v3, v0, v2

    if-ne v3, v4, :cond_1

    goto :goto_2

    :cond_1
    new-instance v3, Ljava/lang/AssertionError;

    invoke-direct {v3}, Ljava/lang/AssertionError;-><init>()V

    throw v3

    .line 134
    :cond_2
    aget-byte v3, v0, v2

    if-nez v3, :cond_4

    .line 129
    :cond_3
    :goto_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 134
    :cond_4
    new-instance v3, Ljava/lang/AssertionError;

    invoke-direct {v3}, Ljava/lang/AssertionError;-><init>()V

    throw v3

    .line 137
    .end local v2    # "i":I
    :cond_5
    return v1
.end method


# virtual methods
.method public canFail()Z
    .locals 1

    .line 27
    const/4 v0, 0x0

    return v0
.end method

.method public getApplyingIds()[Lorg/jaudiotagger/audio/asf/data/GUID;
    .locals 1

    .line 34
    sget-object v0, Lorg/jaudiotagger/audio/asf/io/MetadataReader;->APPLYING:[Lorg/jaudiotagger/audio/asf/data/GUID;

    invoke-virtual {v0}, [Lorg/jaudiotagger/audio/asf/data/GUID;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lorg/jaudiotagger/audio/asf/data/GUID;

    return-object v0
.end method

.method public read(Lorg/jaudiotagger/audio/asf/data/GUID;Ljava/io/InputStream;J)Lorg/jaudiotagger/audio/asf/data/Chunk;
    .locals 20
    .param p1, "guid"    # Lorg/jaudiotagger/audio/asf/data/GUID;
    .param p2, "stream"    # Ljava/io/InputStream;
    .param p3, "streamPosition"    # J
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 41
    move-object/from16 v0, p2

    invoke-static/range {p2 .. p2}, Lorg/jaudiotagger/audio/asf/util/Utils;->readBig64(Ljava/io/InputStream;)Ljava/math/BigInteger;

    move-result-object v1

    .line 43
    .local v1, "chunkLen":Ljava/math/BigInteger;
    new-instance v2, Lorg/jaudiotagger/audio/asf/data/MetadataContainer;

    move-object/from16 v3, p1

    move-wide/from16 v4, p3

    invoke-direct {v2, v3, v4, v5, v1}, Lorg/jaudiotagger/audio/asf/data/MetadataContainer;-><init>(Lorg/jaudiotagger/audio/asf/data/GUID;JLjava/math/BigInteger;)V

    .line 47
    .local v2, "result":Lorg/jaudiotagger/audio/asf/data/MetadataContainer;
    invoke-virtual {v2}, Lorg/jaudiotagger/audio/asf/data/MetadataContainer;->getContainerType()Lorg/jaudiotagger/audio/asf/data/ContainerType;

    move-result-object v6

    sget-object v7, Lorg/jaudiotagger/audio/asf/data/ContainerType;->EXTENDED_CONTENT:Lorg/jaudiotagger/audio/asf/data/ContainerType;

    if-ne v6, v7, :cond_0

    const/4 v6, 0x1

    goto :goto_0

    :cond_0
    const/4 v6, 0x0

    .line 48
    .local v6, "isExtDesc":Z
    :goto_0
    invoke-static/range {p2 .. p2}, Lorg/jaudiotagger/audio/asf/util/Utils;->readUINT16(Ljava/io/InputStream;)I

    move-result v7

    .line 49
    .local v7, "recordCount":I
    const/4 v8, 0x0

    .local v8, "i":I
    :goto_1
    if-ge v8, v7, :cond_14

    .line 50
    const/4 v9, 0x0

    .line 51
    .local v9, "languageIndex":I
    const/4 v10, 0x0

    .line 52
    .local v10, "streamNumber":I
    if-nez v6, :cond_5

    .line 56
    invoke-static/range {p2 .. p2}, Lorg/jaudiotagger/audio/asf/util/Utils;->readUINT16(Ljava/io/InputStream;)I

    move-result v9

    .line 57
    if-ltz v9, :cond_4

    const/16 v11, 0x7f

    if-ge v9, v11, :cond_4

    .line 58
    invoke-virtual {v2}, Lorg/jaudiotagger/audio/asf/data/MetadataContainer;->getContainerType()Lorg/jaudiotagger/audio/asf/data/ContainerType;

    move-result-object v12

    sget-object v13, Lorg/jaudiotagger/audio/asf/data/ContainerType;->METADATA_LIBRARY_OBJECT:Lorg/jaudiotagger/audio/asf/data/ContainerType;

    if-eq v12, v13, :cond_2

    if-nez v9, :cond_1

    goto :goto_2

    :cond_1
    new-instance v11, Ljava/lang/AssertionError;

    invoke-direct {v11}, Ljava/lang/AssertionError;-><init>()V

    throw v11

    .line 59
    :cond_2
    :goto_2
    invoke-static/range {p2 .. p2}, Lorg/jaudiotagger/audio/asf/util/Utils;->readUINT16(Ljava/io/InputStream;)I

    move-result v10

    .line 60
    if-ltz v10, :cond_3

    if-gt v10, v11, :cond_3

    goto :goto_3

    :cond_3
    new-instance v11, Ljava/lang/AssertionError;

    invoke-direct {v11}, Ljava/lang/AssertionError;-><init>()V

    throw v11

    .line 57
    :cond_4
    new-instance v11, Ljava/lang/AssertionError;

    invoke-direct {v11}, Ljava/lang/AssertionError;-><init>()V

    throw v11

    .line 62
    :cond_5
    :goto_3
    invoke-static/range {p2 .. p2}, Lorg/jaudiotagger/audio/asf/util/Utils;->readUINT16(Ljava/io/InputStream;)I

    move-result v11

    .line 63
    .local v11, "nameLen":I
    const/4 v12, 0x0

    .line 64
    .local v12, "recordName":Ljava/lang/String;
    if-eqz v6, :cond_6

    .line 65
    invoke-static {v0, v11}, Lorg/jaudiotagger/audio/asf/util/Utils;->readFixedSizeUTF16Str(Ljava/io/InputStream;I)Ljava/lang/String;

    move-result-object v12

    .line 67
    :cond_6
    invoke-static/range {p2 .. p2}, Lorg/jaudiotagger/audio/asf/util/Utils;->readUINT16(Ljava/io/InputStream;)I

    move-result v15

    .line 68
    .local v15, "dataType":I
    if-ltz v15, :cond_13

    const/4 v13, 0x6

    if-gt v15, v13, :cond_13

    .line 69
    if-eqz v6, :cond_7

    invoke-static/range {p2 .. p2}, Lorg/jaudiotagger/audio/asf/util/Utils;->readUINT16(Ljava/io/InputStream;)I

    move-result v13

    int-to-long v13, v13

    goto :goto_4

    :cond_7
    invoke-static/range {p2 .. p2}, Lorg/jaudiotagger/audio/asf/util/Utils;->readUINT32(Ljava/io/InputStream;)J

    move-result-wide v13

    .line 70
    .local v13, "dataLen":J
    :goto_4
    const-wide/16 v16, 0x0

    cmp-long v16, v13, v16

    if-ltz v16, :cond_12

    .line 71
    move-object/from16 v18, v1

    .end local v1    # "chunkLen":Ljava/math/BigInteger;
    .local v18, "chunkLen":Ljava/math/BigInteger;
    invoke-virtual {v2}, Lorg/jaudiotagger/audio/asf/data/MetadataContainer;->getContainerType()Lorg/jaudiotagger/audio/asf/data/ContainerType;

    move-result-object v1

    sget-object v3, Lorg/jaudiotagger/audio/asf/data/ContainerType;->METADATA_LIBRARY_OBJECT:Lorg/jaudiotagger/audio/asf/data/ContainerType;

    if-eq v1, v3, :cond_9

    sget-wide v16, Lorg/jaudiotagger/audio/asf/data/MetadataDescriptor;->DWORD_MAXVALUE:J

    cmp-long v1, v13, v16

    if-gtz v1, :cond_8

    goto :goto_5

    :cond_8
    new-instance v1, Ljava/lang/AssertionError;

    invoke-direct {v1}, Ljava/lang/AssertionError;-><init>()V

    throw v1

    .line 72
    :cond_9
    :goto_5
    if-nez v6, :cond_a

    .line 73
    invoke-static {v0, v11}, Lorg/jaudiotagger/audio/asf/util/Utils;->readFixedSizeUTF16Str(Ljava/io/InputStream;I)Ljava/lang/String;

    move-result-object v12

    move-object v1, v12

    goto :goto_6

    .line 72
    :cond_a
    move-object v1, v12

    .line 75
    .end local v12    # "recordName":Ljava/lang/String;
    .local v1, "recordName":Ljava/lang/String;
    :goto_6
    new-instance v3, Lorg/jaudiotagger/audio/asf/data/MetadataDescriptor;

    invoke-virtual {v2}, Lorg/jaudiotagger/audio/asf/data/MetadataContainer;->getContainerType()Lorg/jaudiotagger/audio/asf/data/ContainerType;

    move-result-object v16

    move-object v12, v3

    move-wide v4, v13

    .end local v13    # "dataLen":J
    .local v4, "dataLen":J
    move-object/from16 v13, v16

    move-object v14, v1

    move/from16 v19, v15

    .end local v15    # "dataType":I
    .local v19, "dataType":I
    move/from16 v16, v10

    move/from16 v17, v9

    invoke-direct/range {v12 .. v17}, Lorg/jaudiotagger/audio/asf/data/MetadataDescriptor;-><init>(Lorg/jaudiotagger/audio/asf/data/ContainerType;Ljava/lang/String;III)V

    .line 77
    .local v3, "descriptor":Lorg/jaudiotagger/audio/asf/data/MetadataDescriptor;
    const-wide/16 v12, 0x2

    const-wide/16 v14, 0x4

    packed-switch v19, :pswitch_data_0

    .line 108
    move-object/from16 v13, p0

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    const-string v14, "Invalid datatype: "

    invoke-virtual {v12, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    new-instance v14, Ljava/lang/String;

    invoke-static {v0, v4, v5}, Lorg/jaudiotagger/audio/asf/util/Utils;->readBinary(Ljava/io/InputStream;J)[B

    move-result-object v15

    invoke-direct {v14, v15}, Ljava/lang/String;-><init>([B)V

    invoke-virtual {v12, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v3, v12}, Lorg/jaudiotagger/audio/asf/data/MetadataDescriptor;->setStringValue(Ljava/lang/String;)V

    goto/16 :goto_7

    .line 101
    :pswitch_0
    const-wide/16 v12, 0x10

    cmp-long v12, v4, v12

    if-nez v12, :cond_b

    .line 102
    invoke-static/range {p2 .. p2}, Lorg/jaudiotagger/audio/asf/util/Utils;->readGUID(Ljava/io/InputStream;)Lorg/jaudiotagger/audio/asf/data/GUID;

    move-result-object v12

    invoke-virtual {v3, v12}, Lorg/jaudiotagger/audio/asf/data/MetadataDescriptor;->setGUIDValue(Lorg/jaudiotagger/audio/asf/data/GUID;)V

    .line 103
    move-object/from16 v13, p0

    goto/16 :goto_7

    .line 101
    :cond_b
    new-instance v12, Ljava/lang/AssertionError;

    invoke-direct {v12}, Ljava/lang/AssertionError;-><init>()V

    throw v12

    .line 93
    :pswitch_1
    cmp-long v12, v4, v12

    if-nez v12, :cond_c

    .line 94
    invoke-static/range {p2 .. p2}, Lorg/jaudiotagger/audio/asf/util/Utils;->readUINT16(Ljava/io/InputStream;)I

    move-result v12

    invoke-virtual {v3, v12}, Lorg/jaudiotagger/audio/asf/data/MetadataDescriptor;->setWordValue(I)V

    .line 95
    move-object/from16 v13, p0

    goto :goto_7

    .line 93
    :cond_c
    new-instance v12, Ljava/lang/AssertionError;

    invoke-direct {v12}, Ljava/lang/AssertionError;-><init>()V

    throw v12

    .line 97
    :pswitch_2
    const-wide/16 v12, 0x8

    cmp-long v12, v4, v12

    if-nez v12, :cond_d

    .line 98
    invoke-static/range {p2 .. p2}, Lorg/jaudiotagger/audio/asf/util/Utils;->readUINT64(Ljava/io/InputStream;)J

    move-result-wide v12

    invoke-virtual {v3, v12, v13}, Lorg/jaudiotagger/audio/asf/data/MetadataDescriptor;->setQWordValue(J)V

    .line 99
    move-object/from16 v13, p0

    goto :goto_7

    .line 97
    :cond_d
    new-instance v12, Ljava/lang/AssertionError;

    invoke-direct {v12}, Ljava/lang/AssertionError;-><init>()V

    throw v12

    .line 89
    :pswitch_3
    cmp-long v12, v4, v14

    if-nez v12, :cond_e

    .line 90
    invoke-static/range {p2 .. p2}, Lorg/jaudiotagger/audio/asf/util/Utils;->readUINT32(Ljava/io/InputStream;)J

    move-result-wide v12

    invoke-virtual {v3, v12, v13}, Lorg/jaudiotagger/audio/asf/data/MetadataDescriptor;->setDWordValue(J)V

    .line 91
    move-object/from16 v13, p0

    goto :goto_7

    .line 89
    :cond_e
    new-instance v12, Ljava/lang/AssertionError;

    invoke-direct {v12}, Ljava/lang/AssertionError;-><init>()V

    throw v12

    .line 85
    :pswitch_4
    if-eqz v6, :cond_f

    cmp-long v14, v4, v14

    if-eqz v14, :cond_10

    :cond_f
    if-nez v6, :cond_11

    cmp-long v12, v4, v12

    if-nez v12, :cond_11

    .line 86
    :cond_10
    long-to-int v12, v4

    move-object/from16 v13, p0

    invoke-direct {v13, v0, v12}, Lorg/jaudiotagger/audio/asf/io/MetadataReader;->readBoolean(Ljava/io/InputStream;I)Z

    move-result v12

    invoke-virtual {v3, v12}, Lorg/jaudiotagger/audio/asf/data/MetadataDescriptor;->setBooleanValue(Z)V

    .line 87
    goto :goto_7

    .line 85
    :cond_11
    move-object/from16 v13, p0

    new-instance v12, Ljava/lang/AssertionError;

    invoke-direct {v12}, Ljava/lang/AssertionError;-><init>()V

    throw v12

    .line 82
    :pswitch_5
    move-object/from16 v13, p0

    invoke-static {v0, v4, v5}, Lorg/jaudiotagger/audio/asf/util/Utils;->readBinary(Ljava/io/InputStream;J)[B

    move-result-object v12

    invoke-virtual {v3, v12}, Lorg/jaudiotagger/audio/asf/data/MetadataDescriptor;->setBinaryValue([B)V

    .line 83
    goto :goto_7

    .line 79
    :pswitch_6
    move-object/from16 v13, p0

    long-to-int v12, v4

    invoke-static {v0, v12}, Lorg/jaudiotagger/audio/asf/util/Utils;->readFixedSizeUTF16Str(Ljava/io/InputStream;I)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v3, v12}, Lorg/jaudiotagger/audio/asf/data/MetadataDescriptor;->setStringValue(Ljava/lang/String;)V

    .line 80
    nop

    .line 110
    :goto_7
    invoke-virtual {v2, v3}, Lorg/jaudiotagger/audio/asf/data/MetadataContainer;->addDescriptor(Lorg/jaudiotagger/audio/asf/data/MetadataDescriptor;)V

    .line 49
    .end local v1    # "recordName":Ljava/lang/String;
    .end local v3    # "descriptor":Lorg/jaudiotagger/audio/asf/data/MetadataDescriptor;
    .end local v4    # "dataLen":J
    .end local v9    # "languageIndex":I
    .end local v10    # "streamNumber":I
    .end local v11    # "nameLen":I
    .end local v19    # "dataType":I
    add-int/lit8 v8, v8, 0x1

    move-object/from16 v3, p1

    move-wide/from16 v4, p3

    move-object/from16 v1, v18

    goto/16 :goto_1

    .line 70
    .end local v18    # "chunkLen":Ljava/math/BigInteger;
    .local v1, "chunkLen":Ljava/math/BigInteger;
    .restart local v9    # "languageIndex":I
    .restart local v10    # "streamNumber":I
    .restart local v11    # "nameLen":I
    .restart local v12    # "recordName":Ljava/lang/String;
    .restart local v13    # "dataLen":J
    .restart local v15    # "dataType":I
    :cond_12
    move-object/from16 v18, v1

    .end local v1    # "chunkLen":Ljava/math/BigInteger;
    .restart local v18    # "chunkLen":Ljava/math/BigInteger;
    new-instance v1, Ljava/lang/AssertionError;

    invoke-direct {v1}, Ljava/lang/AssertionError;-><init>()V

    throw v1

    .line 68
    .end local v13    # "dataLen":J
    .end local v18    # "chunkLen":Ljava/math/BigInteger;
    .restart local v1    # "chunkLen":Ljava/math/BigInteger;
    :cond_13
    move-object/from16 v13, p0

    move-object/from16 v18, v1

    move/from16 v19, v15

    .end local v1    # "chunkLen":Ljava/math/BigInteger;
    .end local v15    # "dataType":I
    .restart local v18    # "chunkLen":Ljava/math/BigInteger;
    .restart local v19    # "dataType":I
    new-instance v1, Ljava/lang/AssertionError;

    invoke-direct {v1}, Ljava/lang/AssertionError;-><init>()V

    throw v1

    .line 112
    .end local v8    # "i":I
    .end local v9    # "languageIndex":I
    .end local v10    # "streamNumber":I
    .end local v11    # "nameLen":I
    .end local v12    # "recordName":Ljava/lang/String;
    .end local v18    # "chunkLen":Ljava/math/BigInteger;
    .end local v19    # "dataType":I
    .restart local v1    # "chunkLen":Ljava/math/BigInteger;
    :cond_14
    return-object v2

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
