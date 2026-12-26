.class public interface abstract Lorg/jaudiotagger/audio/opus/OpusHeader;
.super Ljava/lang/Object;
.source "OpusHeader.java"


# static fields
.field public static final HEAD_CAPTURE_PATTERN:Ljava/lang/String; = "OpusHead"

.field public static final HEAD_CAPTURE_PATTERN_AS_BYTES:[B

.field public static final HEAD_CAPTURE_PATTERN_LENGTH:I

.field public static final HEAD_CAPTURE_PATTERN_POS:I = 0x0

.field public static final TAGS_CAPTURE_PATTERN:Ljava/lang/String; = "OpusTags"

.field public static final TAGS_CAPTURE_PATTERN_AS_BYTES:[B

.field public static final TAGS_CAPTURE_PATTERN_LENGTH:I

.field public static final TAGS_CAPTURE_PATTERN_POS:I


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 13
    const-string v0, "ISO-8859-1"

    invoke-static {v0}, Ljava/nio/charset/Charset;->forName(Ljava/lang/String;)Ljava/nio/charset/Charset;

    move-result-object v1

    const-string v2, "OpusHead"

    invoke-virtual {v2, v1}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v1

    sput-object v1, Lorg/jaudiotagger/audio/opus/OpusHeader;->HEAD_CAPTURE_PATTERN_AS_BYTES:[B

    .line 16
    sget-object v1, Lorg/jaudiotagger/audio/opus/OpusHeader;->HEAD_CAPTURE_PATTERN_AS_BYTES:[B

    array-length v1, v1

    sput v1, Lorg/jaudiotagger/audio/opus/OpusHeader;->HEAD_CAPTURE_PATTERN_LENGTH:I

    .line 20
    const-string v1, "OpusTags"

    invoke-static {v0}, Ljava/nio/charset/Charset;->forName(Ljava/lang/String;)Ljava/nio/charset/Charset;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v0

    sput-object v0, Lorg/jaudiotagger/audio/opus/OpusHeader;->TAGS_CAPTURE_PATTERN_AS_BYTES:[B

    .line 23
    sget-object v0, Lorg/jaudiotagger/audio/opus/OpusHeader;->TAGS_CAPTURE_PATTERN_AS_BYTES:[B

    array-length v0, v0

    sput v0, Lorg/jaudiotagger/audio/opus/OpusHeader;->TAGS_CAPTURE_PATTERN_LENGTH:I

    return-void
.end method
