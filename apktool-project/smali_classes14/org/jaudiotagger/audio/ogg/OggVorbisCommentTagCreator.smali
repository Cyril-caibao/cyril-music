.class public Lorg/jaudiotagger/audio/ogg/OggVorbisCommentTagCreator;
.super Ljava/lang/Object;
.source "OggVorbisCommentTagCreator.java"


# static fields
.field public static final FIELD_FRAMING_BIT_LENGTH:I = 0x1

.field public static final FRAMING_BIT_VALID_VALUE:B = 0x1t

.field public static logger:Ljava/util/logging/Logger;


# instance fields
.field private final capturePattern:[B

.field private creator:Lorg/jaudiotagger/tag/vorbiscomment/VorbisCommentCreator;

.field private final prefix:[B

.field private final shouldWriteFramingBit:Z


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 42
    const-string v0, "org.jaudiotagger.audio.ogg"

    invoke-static {v0}, Ljava/util/logging/Logger;->getLogger(Ljava/lang/String;)Ljava/util/logging/Logger;

    move-result-object v0

    sput-object v0, Lorg/jaudiotagger/audio/ogg/OggVorbisCommentTagCreator;->logger:Ljava/util/logging/Logger;

    return-void
.end method

.method public constructor <init>()V
    .locals 4

    .line 58
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 47
    new-instance v0, Lorg/jaudiotagger/tag/vorbiscomment/VorbisCommentCreator;

    invoke-direct {v0}, Lorg/jaudiotagger/tag/vorbiscomment/VorbisCommentCreator;-><init>()V

    iput-object v0, p0, Lorg/jaudiotagger/audio/ogg/OggVorbisCommentTagCreator;->creator:Lorg/jaudiotagger/tag/vorbiscomment/VorbisCommentCreator;

    .line 59
    sget-object v0, Lorg/jaudiotagger/audio/ogg/util/VorbisPacketType;->COMMENT_HEADER:Lorg/jaudiotagger/audio/ogg/util/VorbisPacketType;

    invoke-virtual {v0}, Lorg/jaudiotagger/audio/ogg/util/VorbisPacketType;->getType()I

    move-result v0

    int-to-byte v0, v0

    const/4 v1, 0x1

    new-array v2, v1, [B

    const/4 v3, 0x0

    aput-byte v0, v2, v3

    iput-object v2, p0, Lorg/jaudiotagger/audio/ogg/OggVorbisCommentTagCreator;->prefix:[B

    .line 60
    sget-object v0, Lorg/jaudiotagger/audio/ogg/util/VorbisHeader;->CAPTURE_PATTERN_AS_BYTES:[B

    iput-object v0, p0, Lorg/jaudiotagger/audio/ogg/OggVorbisCommentTagCreator;->capturePattern:[B

    .line 61
    iput-boolean v1, p0, Lorg/jaudiotagger/audio/ogg/OggVorbisCommentTagCreator;->shouldWriteFramingBit:Z

    .line 62
    return-void
.end method

.method public constructor <init>([B[BZ)V
    .locals 1
    .param p1, "prefix"    # [B
    .param p2, "pattern"    # [B
    .param p3, "shouldWriteFramingBit"    # Z

    .line 52
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 47
    new-instance v0, Lorg/jaudiotagger/tag/vorbiscomment/VorbisCommentCreator;

    invoke-direct {v0}, Lorg/jaudiotagger/tag/vorbiscomment/VorbisCommentCreator;-><init>()V

    iput-object v0, p0, Lorg/jaudiotagger/audio/ogg/OggVorbisCommentTagCreator;->creator:Lorg/jaudiotagger/tag/vorbiscomment/VorbisCommentCreator;

    .line 53
    iput-object p1, p0, Lorg/jaudiotagger/audio/ogg/OggVorbisCommentTagCreator;->prefix:[B

    .line 54
    iput-object p2, p0, Lorg/jaudiotagger/audio/ogg/OggVorbisCommentTagCreator;->capturePattern:[B

    .line 55
    iput-boolean p3, p0, Lorg/jaudiotagger/audio/ogg/OggVorbisCommentTagCreator;->shouldWriteFramingBit:Z

    .line 56
    return-void
.end method


# virtual methods
.method public convert(Lorg/jaudiotagger/tag/Tag;)Ljava/nio/ByteBuffer;
    .locals 4
    .param p1, "tag"    # Lorg/jaudiotagger/tag/Tag;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/UnsupportedEncodingException;
        }
    .end annotation

    .line 66
    iget-object v0, p0, Lorg/jaudiotagger/audio/ogg/OggVorbisCommentTagCreator;->creator:Lorg/jaudiotagger/tag/vorbiscomment/VorbisCommentCreator;

    invoke-virtual {v0, p1}, Lorg/jaudiotagger/tag/vorbiscomment/VorbisCommentCreator;->convert(Lorg/jaudiotagger/tag/Tag;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/nio/ByteBuffer;

    .line 67
    .local v0, "ogg":Ljava/nio/ByteBuffer;
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->capacity()I

    move-result v1

    iget-object v2, p0, Lorg/jaudiotagger/audio/ogg/OggVorbisCommentTagCreator;->prefix:[B

    array-length v2, v2

    add-int/2addr v1, v2

    iget-object v2, p0, Lorg/jaudiotagger/audio/ogg/OggVorbisCommentTagCreator;->capturePattern:[B

    array-length v2, v2

    add-int/2addr v1, v2

    .line 68
    .local v1, "tagLength":I
    iget-boolean v2, p0, Lorg/jaudiotagger/audio/ogg/OggVorbisCommentTagCreator;->shouldWriteFramingBit:Z

    if-eqz v2, :cond_0

    .line 69
    add-int/lit8 v1, v1, 0x1

    .line 72
    :cond_0
    invoke-static {v1}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v2

    .line 75
    .local v2, "buf":Ljava/nio/ByteBuffer;
    iget-object v3, p0, Lorg/jaudiotagger/audio/ogg/OggVorbisCommentTagCreator;->prefix:[B

    invoke-virtual {v2, v3}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    .line 76
    iget-object v3, p0, Lorg/jaudiotagger/audio/ogg/OggVorbisCommentTagCreator;->capturePattern:[B

    invoke-virtual {v2, v3}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    .line 79
    invoke-virtual {v2, v0}, Ljava/nio/ByteBuffer;->put(Ljava/nio/ByteBuffer;)Ljava/nio/ByteBuffer;

    .line 82
    iget-boolean v3, p0, Lorg/jaudiotagger/audio/ogg/OggVorbisCommentTagCreator;->shouldWriteFramingBit:Z

    if-eqz v3, :cond_1

    .line 83
    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    .line 86
    :cond_1
    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->rewind()Ljava/nio/Buffer;

    .line 87
    return-object v2
.end method
