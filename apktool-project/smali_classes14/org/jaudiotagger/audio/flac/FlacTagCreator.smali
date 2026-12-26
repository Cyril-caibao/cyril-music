.class public Lorg/jaudiotagger/audio/flac/FlacTagCreator;
.super Lorg/jaudiotagger/audio/generic/AbstractTagCreator;
.source "FlacTagCreator.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lorg/jaudiotagger/audio/generic/AbstractTagCreator<",
        "Ljava/nio/ByteBuffer;",
        ">;"
    }
.end annotation


# static fields
.field public static final DEFAULT_PADDING:I = 0xfa0

.field private static final creator:Lorg/jaudiotagger/tag/vorbiscomment/VorbisCommentCreator;

.field public static logger:Ljava/util/logging/Logger;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 40
    const-string v0, "org.jaudiotagger.audio.flac"

    invoke-static {v0}, Ljava/util/logging/Logger;->getLogger(Ljava/lang/String;)Ljava/util/logging/Logger;

    move-result-object v0

    sput-object v0, Lorg/jaudiotagger/audio/flac/FlacTagCreator;->logger:Ljava/util/logging/Logger;

    .line 45
    new-instance v0, Lorg/jaudiotagger/tag/vorbiscomment/VorbisCommentCreator;

    invoke-direct {v0}, Lorg/jaudiotagger/tag/vorbiscomment/VorbisCommentCreator;-><init>()V

    sput-object v0, Lorg/jaudiotagger/audio/flac/FlacTagCreator;->creator:Lorg/jaudiotagger/tag/vorbiscomment/VorbisCommentCreator;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 38
    invoke-direct {p0}, Lorg/jaudiotagger/audio/generic/AbstractTagCreator;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic convert(Lorg/jaudiotagger/tag/Tag;I)Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/UnsupportedEncodingException;
        }
    .end annotation

    .line 38
    invoke-virtual {p0, p1, p2}, Lorg/jaudiotagger/audio/flac/FlacTagCreator;->convert(Lorg/jaudiotagger/tag/Tag;I)Ljava/nio/ByteBuffer;

    move-result-object p1

    return-object p1
.end method

.method public convert(Lorg/jaudiotagger/tag/Tag;I)Ljava/nio/ByteBuffer;
    .locals 11
    .param p1, "tag"    # Lorg/jaudiotagger/tag/Tag;
    .param p2, "paddingSize"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/UnsupportedEncodingException;
        }
    .end annotation

    .line 54
    sget-object v0, Lorg/jaudiotagger/audio/flac/FlacTagCreator;->logger:Ljava/util/logging/Logger;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Convert flac tag:padding:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/logging/Logger;->config(Ljava/lang/String;)V

    .line 55
    move-object v0, p1

    check-cast v0, Lorg/jaudiotagger/tag/flac/FlacTag;

    .line 57
    .local v0, "flacTag":Lorg/jaudiotagger/tag/flac/FlacTag;
    const/4 v1, 0x0

    .line 58
    .local v1, "tagLength":I
    const/4 v2, 0x0

    .line 59
    .local v2, "vorbiscomment":Ljava/nio/ByteBuffer;
    invoke-virtual {v0}, Lorg/jaudiotagger/tag/flac/FlacTag;->getVorbisCommentTag()Lorg/jaudiotagger/tag/vorbiscomment/VorbisCommentTag;

    move-result-object v3

    if-eqz v3, :cond_0

    .line 60
    sget-object v3, Lorg/jaudiotagger/audio/flac/FlacTagCreator;->creator:Lorg/jaudiotagger/tag/vorbiscomment/VorbisCommentCreator;

    invoke-virtual {v0}, Lorg/jaudiotagger/tag/flac/FlacTag;->getVorbisCommentTag()Lorg/jaudiotagger/tag/vorbiscomment/VorbisCommentTag;

    move-result-object v4

    invoke-virtual {v3, v4}, Lorg/jaudiotagger/tag/vorbiscomment/VorbisCommentCreator;->convert(Lorg/jaudiotagger/tag/Tag;)Ljava/lang/Object;

    move-result-object v3

    move-object v2, v3

    check-cast v2, Ljava/nio/ByteBuffer;

    .line 61
    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->capacity()I

    move-result v3

    add-int/lit8 v1, v3, 0x4

    .line 63
    :cond_0
    invoke-virtual {v0}, Lorg/jaudiotagger/tag/flac/FlacTag;->getImages()Ljava/util/List;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_1

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lorg/jaudiotagger/audio/flac/metadatablock/MetadataBlockDataPicture;

    .line 64
    .local v4, "image":Lorg/jaudiotagger/audio/flac/metadatablock/MetadataBlockDataPicture;
    invoke-virtual {v4}, Lorg/jaudiotagger/audio/flac/metadatablock/MetadataBlockDataPicture;->getBytes()Ljava/nio/ByteBuffer;

    move-result-object v5

    invoke-virtual {v5}, Ljava/nio/ByteBuffer;->limit()I

    move-result v5

    add-int/lit8 v5, v5, 0x4

    add-int/2addr v1, v5

    .line 65
    .end local v4    # "image":Lorg/jaudiotagger/audio/flac/metadatablock/MetadataBlockDataPicture;
    goto :goto_0

    .line 67
    :cond_1
    sget-object v3, Lorg/jaudiotagger/audio/flac/FlacTagCreator;->logger:Ljava/util/logging/Logger;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Convert flac tag:taglength:"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/util/logging/Logger;->config(Ljava/lang/String;)V

    .line 68
    add-int v3, v1, p2

    invoke-static {v3}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v3

    .line 72
    .local v3, "buf":Ljava/nio/ByteBuffer;
    invoke-virtual {v0}, Lorg/jaudiotagger/tag/flac/FlacTag;->getVorbisCommentTag()Lorg/jaudiotagger/tag/vorbiscomment/VorbisCommentTag;

    move-result-object v4

    const/4 v5, 0x0

    const/4 v6, 0x1

    if-eqz v4, :cond_4

    .line 73
    if-gtz p2, :cond_3

    invoke-virtual {v0}, Lorg/jaudiotagger/tag/flac/FlacTag;->getImages()Ljava/util/List;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v4

    if-lez v4, :cond_2

    goto :goto_1

    .line 76
    :cond_2
    new-instance v4, Lorg/jaudiotagger/audio/flac/metadatablock/MetadataBlockHeader;

    sget-object v7, Lorg/jaudiotagger/audio/flac/metadatablock/BlockType;->VORBIS_COMMENT:Lorg/jaudiotagger/audio/flac/metadatablock/BlockType;

    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->capacity()I

    move-result v8

    invoke-direct {v4, v6, v7, v8}, Lorg/jaudiotagger/audio/flac/metadatablock/MetadataBlockHeader;-><init>(ZLorg/jaudiotagger/audio/flac/metadatablock/BlockType;I)V

    .local v4, "vorbisHeader":Lorg/jaudiotagger/audio/flac/metadatablock/MetadataBlockHeader;
    goto :goto_2

    .line 74
    .end local v4    # "vorbisHeader":Lorg/jaudiotagger/audio/flac/metadatablock/MetadataBlockHeader;
    :cond_3
    :goto_1
    new-instance v4, Lorg/jaudiotagger/audio/flac/metadatablock/MetadataBlockHeader;

    sget-object v7, Lorg/jaudiotagger/audio/flac/metadatablock/BlockType;->VORBIS_COMMENT:Lorg/jaudiotagger/audio/flac/metadatablock/BlockType;

    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->capacity()I

    move-result v8

    invoke-direct {v4, v5, v7, v8}, Lorg/jaudiotagger/audio/flac/metadatablock/MetadataBlockHeader;-><init>(ZLorg/jaudiotagger/audio/flac/metadatablock/BlockType;I)V

    .line 78
    .restart local v4    # "vorbisHeader":Lorg/jaudiotagger/audio/flac/metadatablock/MetadataBlockHeader;
    :goto_2
    invoke-virtual {v4}, Lorg/jaudiotagger/audio/flac/metadatablock/MetadataBlockHeader;->getBytes()[B

    move-result-object v7

    invoke-virtual {v3, v7}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    .line 79
    invoke-virtual {v3, v2}, Ljava/nio/ByteBuffer;->put(Ljava/nio/ByteBuffer;)Ljava/nio/ByteBuffer;

    .line 83
    .end local v4    # "vorbisHeader":Lorg/jaudiotagger/audio/flac/metadatablock/MetadataBlockHeader;
    :cond_4
    invoke-virtual {v0}, Lorg/jaudiotagger/tag/flac/FlacTag;->getImages()Ljava/util/List;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/List;->listIterator()Ljava/util/ListIterator;

    move-result-object v4

    .line 84
    .local v4, "li":Ljava/util/ListIterator;, "Ljava/util/ListIterator<Lorg/jaudiotagger/audio/flac/metadatablock/MetadataBlockDataPicture;>;"
    :goto_3
    invoke-interface {v4}, Ljava/util/ListIterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_7

    .line 85
    invoke-interface {v4}, Ljava/util/ListIterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lorg/jaudiotagger/audio/flac/metadatablock/MetadataBlockDataPicture;

    .line 88
    .local v7, "imageField":Lorg/jaudiotagger/audio/flac/metadatablock/MetadataBlockDataPicture;
    if-gtz p2, :cond_6

    invoke-interface {v4}, Ljava/util/ListIterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_5

    goto :goto_4

    .line 91
    :cond_5
    new-instance v8, Lorg/jaudiotagger/audio/flac/metadatablock/MetadataBlockHeader;

    sget-object v9, Lorg/jaudiotagger/audio/flac/metadatablock/BlockType;->PICTURE:Lorg/jaudiotagger/audio/flac/metadatablock/BlockType;

    invoke-virtual {v7}, Lorg/jaudiotagger/audio/flac/metadatablock/MetadataBlockDataPicture;->getLength()I

    move-result v10

    invoke-direct {v8, v6, v9, v10}, Lorg/jaudiotagger/audio/flac/metadatablock/MetadataBlockHeader;-><init>(ZLorg/jaudiotagger/audio/flac/metadatablock/BlockType;I)V

    .local v8, "imageHeader":Lorg/jaudiotagger/audio/flac/metadatablock/MetadataBlockHeader;
    goto :goto_5

    .line 89
    .end local v8    # "imageHeader":Lorg/jaudiotagger/audio/flac/metadatablock/MetadataBlockHeader;
    :cond_6
    :goto_4
    new-instance v8, Lorg/jaudiotagger/audio/flac/metadatablock/MetadataBlockHeader;

    sget-object v9, Lorg/jaudiotagger/audio/flac/metadatablock/BlockType;->PICTURE:Lorg/jaudiotagger/audio/flac/metadatablock/BlockType;

    invoke-virtual {v7}, Lorg/jaudiotagger/audio/flac/metadatablock/MetadataBlockDataPicture;->getLength()I

    move-result v10

    invoke-direct {v8, v5, v9, v10}, Lorg/jaudiotagger/audio/flac/metadatablock/MetadataBlockHeader;-><init>(ZLorg/jaudiotagger/audio/flac/metadatablock/BlockType;I)V

    .line 93
    .restart local v8    # "imageHeader":Lorg/jaudiotagger/audio/flac/metadatablock/MetadataBlockHeader;
    :goto_5
    invoke-virtual {v8}, Lorg/jaudiotagger/audio/flac/metadatablock/MetadataBlockHeader;->getBytes()[B

    move-result-object v9

    invoke-virtual {v3, v9}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    .line 94
    invoke-virtual {v7}, Lorg/jaudiotagger/audio/flac/metadatablock/MetadataBlockDataPicture;->getBytes()Ljava/nio/ByteBuffer;

    move-result-object v9

    invoke-virtual {v3, v9}, Ljava/nio/ByteBuffer;->put(Ljava/nio/ByteBuffer;)Ljava/nio/ByteBuffer;

    .line 95
    .end local v7    # "imageField":Lorg/jaudiotagger/audio/flac/metadatablock/MetadataBlockDataPicture;
    .end local v8    # "imageHeader":Lorg/jaudiotagger/audio/flac/metadatablock/MetadataBlockHeader;
    goto :goto_3

    .line 98
    :cond_7
    sget-object v5, Lorg/jaudiotagger/audio/flac/FlacTagCreator;->logger:Ljava/util/logging/Logger;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "Convert flac tag at"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v3}, Ljava/nio/ByteBuffer;->position()I

    move-result v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v5, v7}, Ljava/util/logging/Logger;->config(Ljava/lang/String;)V

    .line 99
    if-lez p2, :cond_8

    .line 100
    add-int/lit8 v5, p2, -0x4

    .line 101
    .local v5, "paddingDataSize":I
    new-instance v7, Lorg/jaudiotagger/audio/flac/metadatablock/MetadataBlockHeader;

    sget-object v8, Lorg/jaudiotagger/audio/flac/metadatablock/BlockType;->PADDING:Lorg/jaudiotagger/audio/flac/metadatablock/BlockType;

    invoke-direct {v7, v6, v8, v5}, Lorg/jaudiotagger/audio/flac/metadatablock/MetadataBlockHeader;-><init>(ZLorg/jaudiotagger/audio/flac/metadatablock/BlockType;I)V

    move-object v6, v7

    .line 102
    .local v6, "paddingHeader":Lorg/jaudiotagger/audio/flac/metadatablock/MetadataBlockHeader;
    new-instance v7, Lorg/jaudiotagger/audio/flac/metadatablock/MetadataBlockDataPadding;

    invoke-direct {v7, v5}, Lorg/jaudiotagger/audio/flac/metadatablock/MetadataBlockDataPadding;-><init>(I)V

    .line 103
    .local v7, "padding":Lorg/jaudiotagger/audio/flac/metadatablock/MetadataBlockDataPadding;
    invoke-virtual {v6}, Lorg/jaudiotagger/audio/flac/metadatablock/MetadataBlockHeader;->getBytes()[B

    move-result-object v8

    invoke-virtual {v3, v8}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    .line 104
    invoke-virtual {v7}, Lorg/jaudiotagger/audio/flac/metadatablock/MetadataBlockDataPadding;->getBytes()Ljava/nio/ByteBuffer;

    move-result-object v8

    invoke-virtual {v3, v8}, Ljava/nio/ByteBuffer;->put(Ljava/nio/ByteBuffer;)Ljava/nio/ByteBuffer;

    .line 106
    .end local v5    # "paddingDataSize":I
    .end local v6    # "paddingHeader":Lorg/jaudiotagger/audio/flac/metadatablock/MetadataBlockHeader;
    .end local v7    # "padding":Lorg/jaudiotagger/audio/flac/metadatablock/MetadataBlockDataPadding;
    :cond_8
    invoke-virtual {v3}, Ljava/nio/ByteBuffer;->rewind()Ljava/nio/Buffer;

    .line 107
    return-object v3
.end method
