.class public interface abstract Lorg/jaudiotagger/audio/ogg/util/VorbisHeader;
.super Ljava/lang/Object;
.source "VorbisHeader.java"


# static fields
.field public static final CAPTURE_PATTERN:Ljava/lang/String; = "vorbis"

.field public static final CAPTURE_PATTERN_AS_BYTES:[B

.field public static final FIELD_CAPTURE_PATTERN_LENGTH:I

.field public static final FIELD_CAPTURE_PATTERN_POS:I = 0x1

.field public static final FIELD_PACKET_TYPE_LENGTH:I = 0x1

.field public static final FIELD_PACKET_TYPE_POS:I


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 13
    const-string v0, "ISO-8859-1"

    invoke-static {v0}, Ljava/nio/charset/Charset;->forName(Ljava/lang/String;)Ljava/nio/charset/Charset;

    move-result-object v0

    const-string v1, "vorbis"

    invoke-virtual {v1, v0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v0

    sput-object v0, Lorg/jaudiotagger/audio/ogg/util/VorbisHeader;->CAPTURE_PATTERN_AS_BYTES:[B

    .line 19
    sget-object v0, Lorg/jaudiotagger/audio/ogg/util/VorbisHeader;->CAPTURE_PATTERN_AS_BYTES:[B

    array-length v0, v0

    sput v0, Lorg/jaudiotagger/audio/ogg/util/VorbisHeader;->FIELD_CAPTURE_PATTERN_LENGTH:I

    return-void
.end method
