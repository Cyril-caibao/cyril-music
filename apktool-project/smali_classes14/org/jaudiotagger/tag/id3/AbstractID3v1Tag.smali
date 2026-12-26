.class public abstract Lorg/jaudiotagger/tag/id3/AbstractID3v1Tag;
.super Lorg/jaudiotagger/tag/id3/AbstractID3Tag;
.source "AbstractID3v1Tag.java"


# static fields
.field protected static final END_OF_FIELD:B = 0x0t

.field protected static final FIELD_ALBUM_LENGTH:I = 0x1e

.field protected static final FIELD_ALBUM_POS:I = 0x3f

.field protected static final FIELD_ARTIST_LENGTH:I = 0x1e

.field protected static final FIELD_ARTIST_POS:I = 0x21

.field protected static final FIELD_GENRE_LENGTH:I = 0x1

.field protected static final FIELD_GENRE_POS:I = 0x7f

.field protected static final FIELD_TAGID_LENGTH:I = 0x3

.field protected static final FIELD_TAGID_POS:I = 0x0

.field protected static final FIELD_TITLE_LENGTH:I = 0x1e

.field protected static final FIELD_TITLE_POS:I = 0x3

.field protected static final FIELD_YEAR_LENGTH:I = 0x4

.field protected static final FIELD_YEAR_POS:I = 0x5d

.field public static final TAG:Ljava/lang/String; = "TAG"

.field protected static final TAG_DATA_LENGTH:I = 0x7d

.field protected static final TAG_ID:[B

.field protected static final TAG_LENGTH:I = 0x80

.field protected static final TYPE_ALBUM:Ljava/lang/String; = "album"

.field protected static final TYPE_ARTIST:Ljava/lang/String; = "artist"

.field protected static final TYPE_GENRE:Ljava/lang/String; = "genre"

.field protected static final TYPE_TITLE:Ljava/lang/String; = "title"

.field protected static final TYPE_YEAR:Ljava/lang/String; = "year"

.field protected static endofStringPattern:Ljava/util/regex/Pattern;

.field public static logger:Ljava/util/logging/Logger;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 43
    const-string v0, "org.jaudiotagger.tag.id3"

    invoke-static {v0}, Ljava/util/logging/Logger;->getLogger(Ljava/lang/String;)Ljava/util/logging/Logger;

    move-result-object v0

    sput-object v0, Lorg/jaudiotagger/tag/id3/AbstractID3v1Tag;->logger:Ljava/util/logging/Logger;

    .line 57
    const-string v0, "\\x00"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lorg/jaudiotagger/tag/id3/AbstractID3v1Tag;->endofStringPattern:Ljava/util/regex/Pattern;

    .line 61
    const/4 v0, 0x3

    new-array v0, v0, [B

    fill-array-data v0, :array_0

    sput-object v0, Lorg/jaudiotagger/tag/id3/AbstractID3v1Tag;->TAG_ID:[B

    return-void

    nop

    :array_0
    .array-data 1
        0x54t
        0x41t
        0x47t
    .end array-data
.end method

.method public constructor <init>()V
    .locals 0

    .line 46
    invoke-direct {p0}, Lorg/jaudiotagger/tag/id3/AbstractID3Tag;-><init>()V

    .line 47
    return-void
.end method

.method public constructor <init>(Lorg/jaudiotagger/tag/id3/AbstractID3v1Tag;)V
    .locals 0
    .param p1, "copyObject"    # Lorg/jaudiotagger/tag/id3/AbstractID3v1Tag;

    .line 50
    invoke-direct {p0, p1}, Lorg/jaudiotagger/tag/id3/AbstractID3Tag;-><init>(Lorg/jaudiotagger/tag/id3/AbstractID3Tag;)V

    .line 51
    return-void
.end method

.method public static seekForV1OrV11Tag(Ljava/nio/ByteBuffer;)Z
    .locals 3
    .param p0, "byteBuffer"    # Ljava/nio/ByteBuffer;

    .line 103
    const/4 v0, 0x3

    new-array v1, v0, [B

    .line 105
    .local v1, "buffer":[B
    const/4 v2, 0x0

    invoke-virtual {p0, v1, v2, v0}, Ljava/nio/ByteBuffer;->get([BII)Ljava/nio/ByteBuffer;

    .line 106
    sget-object v0, Lorg/jaudiotagger/tag/id3/AbstractID3v1Tag;->TAG_ID:[B

    invoke-static {v1, v0}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v0

    return v0
.end method


# virtual methods
.method public delete(Ljava/io/RandomAccessFile;)V
    .locals 7
    .param p1, "file"    # Ljava/io/RandomAccessFile;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 118
    sget-object v0, Lorg/jaudiotagger/tag/id3/AbstractID3v1Tag;->logger:Ljava/util/logging/Logger;

    const-string v1, "Deleting ID3v1 from file if exists"

    invoke-virtual {v0, v1}, Ljava/util/logging/Logger;->config(Ljava/lang/String;)V

    .line 122
    invoke-virtual {p1}, Ljava/io/RandomAccessFile;->getChannel()Ljava/nio/channels/FileChannel;

    move-result-object v0

    .line 124
    .local v0, "fc":Ljava/nio/channels/FileChannel;
    invoke-virtual {p1}, Ljava/io/RandomAccessFile;->length()J

    move-result-wide v1

    const-wide/16 v3, 0x80

    cmp-long v1, v1, v3

    if-ltz v1, :cond_1

    .line 127
    invoke-virtual {p1}, Ljava/io/RandomAccessFile;->length()J

    move-result-wide v1

    sub-long/2addr v1, v3

    invoke-virtual {v0, v1, v2}, Ljava/nio/channels/FileChannel;->position(J)Ljava/nio/channels/FileChannel;

    .line 128
    const/16 v1, 0x80

    invoke-static {v1}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v1

    .line 129
    .local v1, "byteBuffer":Ljava/nio/ByteBuffer;
    invoke-virtual {v0, v1}, Ljava/nio/channels/FileChannel;->read(Ljava/nio/ByteBuffer;)I

    .line 130
    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->rewind()Ljava/nio/Buffer;

    .line 131
    invoke-static {v1}, Lorg/jaudiotagger/tag/id3/AbstractID3v1Tag;->seekForV1OrV11Tag(Ljava/nio/ByteBuffer;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 133
    :try_start_0
    sget-object v2, Lorg/jaudiotagger/tag/id3/AbstractID3v1Tag;->logger:Ljava/util/logging/Logger;

    const-string v5, "Deleted ID3v1 tag"

    invoke-virtual {v2, v5}, Ljava/util/logging/Logger;->config(Ljava/lang/String;)V

    .line 134
    invoke-virtual {p1}, Ljava/io/RandomAccessFile;->length()J

    move-result-wide v5

    sub-long/2addr v5, v3

    invoke-virtual {p1, v5, v6}, Ljava/io/RandomAccessFile;->setLength(J)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 135
    :catch_0
    move-exception v2

    .line 136
    .local v2, "ex":Ljava/io/IOException;
    sget-object v3, Lorg/jaudiotagger/tag/id3/AbstractID3v1Tag;->logger:Ljava/util/logging/Logger;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Unable to delete existing ID3v1 Tag:"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v2}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/util/logging/Logger;->severe(Ljava/lang/String;)V

    .line 137
    .end local v2    # "ex":Ljava/io/IOException;
    :goto_0
    goto :goto_1

    .line 139
    :cond_0
    sget-object v2, Lorg/jaudiotagger/tag/id3/AbstractID3v1Tag;->logger:Ljava/util/logging/Logger;

    const-string v3, "Unable to find ID3v1 tag to deleteField"

    invoke-virtual {v2, v3}, Ljava/util/logging/Logger;->config(Ljava/lang/String;)V

    .line 141
    :goto_1
    return-void

    .line 125
    .end local v1    # "byteBuffer":Ljava/nio/ByteBuffer;
    :cond_1
    new-instance v1, Ljava/io/IOException;

    const-string v2, "File not not appear large enough to contain a tag"

    invoke-direct {v1, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method public getSize()I
    .locals 1

    .line 94
    const/16 v0, 0x80

    return v0
.end method
