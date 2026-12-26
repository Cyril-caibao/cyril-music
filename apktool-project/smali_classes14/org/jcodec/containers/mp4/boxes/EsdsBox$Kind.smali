.class public final enum Lorg/jcodec/containers/mp4/boxes/EsdsBox$Kind;
.super Ljava/lang/Enum;
.source "EsdsBox.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/jcodec/containers/mp4/boxes/EsdsBox;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "Kind"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lorg/jcodec/containers/mp4/boxes/EsdsBox$Kind;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lorg/jcodec/containers/mp4/boxes/EsdsBox$Kind;

.field public static final enum ADPCM_AUDIO:Lorg/jcodec/containers/mp4/boxes/EsdsBox$Kind;

.field public static final enum ALAW_AUDIO:Lorg/jcodec/containers/mp4/boxes/EsdsBox$Kind;

.field public static final enum DOLBY_V3_AUDIO:Lorg/jcodec/containers/mp4/boxes/EsdsBox$Kind;

.field public static final enum H261_VIDEO:Lorg/jcodec/containers/mp4/boxes/EsdsBox$Kind;

.field public static final enum H263_VIDEO:Lorg/jcodec/containers/mp4/boxes/EsdsBox$Kind;

.field public static final enum H264_VIDEO:Lorg/jcodec/containers/mp4/boxes/EsdsBox$Kind;

.field public static final enum JPEG_VIDEO:Lorg/jcodec/containers/mp4/boxes/EsdsBox$Kind;

.field public static final enum MPEG1_ADTS:Lorg/jcodec/containers/mp4/boxes/EsdsBox$Kind;

.field public static final enum MPEG1_VIDEO:Lorg/jcodec/containers/mp4/boxes/EsdsBox$Kind;

.field public static final enum MPEG2_422_VIDEO:Lorg/jcodec/containers/mp4/boxes/EsdsBox$Kind;

.field public static final enum MPEG2_ADTS_MAIN:Lorg/jcodec/containers/mp4/boxes/EsdsBox$Kind;

.field public static final enum MPEG2_HIGH_VIDEO:Lorg/jcodec/containers/mp4/boxes/EsdsBox$Kind;

.field public static final enum MPEG2_MAIN_VIDEO:Lorg/jcodec/containers/mp4/boxes/EsdsBox$Kind;

.field public static final enum MPEG2_SIMPLE_VIDEO:Lorg/jcodec/containers/mp4/boxes/EsdsBox$Kind;

.field public static final enum MPEG2_SNR_VIDEO:Lorg/jcodec/containers/mp4/boxes/EsdsBox$Kind;

.field public static final enum MPEG2_SPATIAL_VIDEO:Lorg/jcodec/containers/mp4/boxes/EsdsBox$Kind;

.field public static final enum MPEG4_ADTS_LOW_COMPLEXITY:Lorg/jcodec/containers/mp4/boxes/EsdsBox$Kind;

.field public static final enum MPEG4_ADTS_MAIN:Lorg/jcodec/containers/mp4/boxes/EsdsBox$Kind;

.field public static final enum MPEG4_ADTS_SCALEABLE_SAMPLING:Lorg/jcodec/containers/mp4/boxes/EsdsBox$Kind;

.field public static final enum MPEG4_AUDIO:Lorg/jcodec/containers/mp4/boxes/EsdsBox$Kind;

.field public static final enum MPEG4_AVC_PPS:Lorg/jcodec/containers/mp4/boxes/EsdsBox$Kind;

.field public static final enum MPEG4_AVC_SPS:Lorg/jcodec/containers/mp4/boxes/EsdsBox$Kind;

.field public static final enum MPEG4_VIDEO:Lorg/jcodec/containers/mp4/boxes/EsdsBox$Kind;

.field public static final enum MULAW_AUDIO:Lorg/jcodec/containers/mp4/boxes/EsdsBox$Kind;

.field public static final enum PCM_BIG_ENDIAN_AUDIO:Lorg/jcodec/containers/mp4/boxes/EsdsBox$Kind;

.field public static final enum PCM_LITTLE_ENDIAN_AUDIO:Lorg/jcodec/containers/mp4/boxes/EsdsBox$Kind;

.field public static final enum PRIVATE_AUDIO:Lorg/jcodec/containers/mp4/boxes/EsdsBox$Kind;

.field public static final enum PRIVATE_VIDEO:Lorg/jcodec/containers/mp4/boxes/EsdsBox$Kind;

.field public static final enum V1:Lorg/jcodec/containers/mp4/boxes/EsdsBox$Kind;

.field public static final enum V2:Lorg/jcodec/containers/mp4/boxes/EsdsBox$Kind;

.field public static final enum VORBIS_AUDIO:Lorg/jcodec/containers/mp4/boxes/EsdsBox$Kind;

.field public static final enum YV12_VIDEO:Lorg/jcodec/containers/mp4/boxes/EsdsBox$Kind;


# instance fields
.field private id:I


# direct methods
.method static constructor <clinit>()V
    .locals 36

    .line 260
    new-instance v0, Lorg/jcodec/containers/mp4/boxes/EsdsBox$Kind;

    const-string v1, "V1"

    const/4 v2, 0x0

    const/4 v3, 0x1

    invoke-direct {v0, v1, v2, v3}, Lorg/jcodec/containers/mp4/boxes/EsdsBox$Kind;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/jcodec/containers/mp4/boxes/EsdsBox$Kind;->V1:Lorg/jcodec/containers/mp4/boxes/EsdsBox$Kind;

    .line 261
    new-instance v0, Lorg/jcodec/containers/mp4/boxes/EsdsBox$Kind;

    const-string v1, "V2"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v3, v2}, Lorg/jcodec/containers/mp4/boxes/EsdsBox$Kind;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/jcodec/containers/mp4/boxes/EsdsBox$Kind;->V2:Lorg/jcodec/containers/mp4/boxes/EsdsBox$Kind;

    .line 262
    new-instance v0, Lorg/jcodec/containers/mp4/boxes/EsdsBox$Kind;

    const-string v1, "MPEG4_VIDEO"

    const/16 v3, 0x20

    invoke-direct {v0, v1, v2, v3}, Lorg/jcodec/containers/mp4/boxes/EsdsBox$Kind;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/jcodec/containers/mp4/boxes/EsdsBox$Kind;->MPEG4_VIDEO:Lorg/jcodec/containers/mp4/boxes/EsdsBox$Kind;

    .line 263
    new-instance v0, Lorg/jcodec/containers/mp4/boxes/EsdsBox$Kind;

    const/4 v1, 0x3

    const/16 v2, 0x21

    const-string v3, "MPEG4_AVC_SPS"

    invoke-direct {v0, v3, v1, v2}, Lorg/jcodec/containers/mp4/boxes/EsdsBox$Kind;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/jcodec/containers/mp4/boxes/EsdsBox$Kind;->MPEG4_AVC_SPS:Lorg/jcodec/containers/mp4/boxes/EsdsBox$Kind;

    .line 264
    new-instance v0, Lorg/jcodec/containers/mp4/boxes/EsdsBox$Kind;

    const/4 v1, 0x4

    const/16 v2, 0x22

    const-string v3, "MPEG4_AVC_PPS"

    invoke-direct {v0, v3, v1, v2}, Lorg/jcodec/containers/mp4/boxes/EsdsBox$Kind;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/jcodec/containers/mp4/boxes/EsdsBox$Kind;->MPEG4_AVC_PPS:Lorg/jcodec/containers/mp4/boxes/EsdsBox$Kind;

    .line 265
    new-instance v0, Lorg/jcodec/containers/mp4/boxes/EsdsBox$Kind;

    const/4 v1, 0x5

    const/16 v2, 0x40

    const-string v3, "MPEG4_AUDIO"

    invoke-direct {v0, v3, v1, v2}, Lorg/jcodec/containers/mp4/boxes/EsdsBox$Kind;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/jcodec/containers/mp4/boxes/EsdsBox$Kind;->MPEG4_AUDIO:Lorg/jcodec/containers/mp4/boxes/EsdsBox$Kind;

    .line 266
    new-instance v0, Lorg/jcodec/containers/mp4/boxes/EsdsBox$Kind;

    const/4 v1, 0x6

    const/16 v2, 0x60

    const-string v3, "MPEG2_SIMPLE_VIDEO"

    invoke-direct {v0, v3, v1, v2}, Lorg/jcodec/containers/mp4/boxes/EsdsBox$Kind;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/jcodec/containers/mp4/boxes/EsdsBox$Kind;->MPEG2_SIMPLE_VIDEO:Lorg/jcodec/containers/mp4/boxes/EsdsBox$Kind;

    .line 267
    new-instance v0, Lorg/jcodec/containers/mp4/boxes/EsdsBox$Kind;

    const/4 v1, 0x7

    const/16 v2, 0x61

    const-string v3, "MPEG2_MAIN_VIDEO"

    invoke-direct {v0, v3, v1, v2}, Lorg/jcodec/containers/mp4/boxes/EsdsBox$Kind;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/jcodec/containers/mp4/boxes/EsdsBox$Kind;->MPEG2_MAIN_VIDEO:Lorg/jcodec/containers/mp4/boxes/EsdsBox$Kind;

    .line 268
    new-instance v0, Lorg/jcodec/containers/mp4/boxes/EsdsBox$Kind;

    const/16 v1, 0x8

    const/16 v2, 0x62

    const-string v3, "MPEG2_SNR_VIDEO"

    invoke-direct {v0, v3, v1, v2}, Lorg/jcodec/containers/mp4/boxes/EsdsBox$Kind;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/jcodec/containers/mp4/boxes/EsdsBox$Kind;->MPEG2_SNR_VIDEO:Lorg/jcodec/containers/mp4/boxes/EsdsBox$Kind;

    .line 269
    new-instance v0, Lorg/jcodec/containers/mp4/boxes/EsdsBox$Kind;

    const/16 v1, 0x9

    const/16 v2, 0x63

    const-string v3, "MPEG2_SPATIAL_VIDEO"

    invoke-direct {v0, v3, v1, v2}, Lorg/jcodec/containers/mp4/boxes/EsdsBox$Kind;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/jcodec/containers/mp4/boxes/EsdsBox$Kind;->MPEG2_SPATIAL_VIDEO:Lorg/jcodec/containers/mp4/boxes/EsdsBox$Kind;

    .line 270
    new-instance v0, Lorg/jcodec/containers/mp4/boxes/EsdsBox$Kind;

    const/16 v1, 0xa

    const/16 v2, 0x64

    const-string v3, "MPEG2_HIGH_VIDEO"

    invoke-direct {v0, v3, v1, v2}, Lorg/jcodec/containers/mp4/boxes/EsdsBox$Kind;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/jcodec/containers/mp4/boxes/EsdsBox$Kind;->MPEG2_HIGH_VIDEO:Lorg/jcodec/containers/mp4/boxes/EsdsBox$Kind;

    .line 271
    new-instance v0, Lorg/jcodec/containers/mp4/boxes/EsdsBox$Kind;

    const/16 v1, 0xb

    const/16 v2, 0x65

    const-string v3, "MPEG2_422_VIDEO"

    invoke-direct {v0, v3, v1, v2}, Lorg/jcodec/containers/mp4/boxes/EsdsBox$Kind;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/jcodec/containers/mp4/boxes/EsdsBox$Kind;->MPEG2_422_VIDEO:Lorg/jcodec/containers/mp4/boxes/EsdsBox$Kind;

    .line 272
    new-instance v0, Lorg/jcodec/containers/mp4/boxes/EsdsBox$Kind;

    const/16 v1, 0xc

    const/16 v2, 0x66

    const-string v3, "MPEG4_ADTS_MAIN"

    invoke-direct {v0, v3, v1, v2}, Lorg/jcodec/containers/mp4/boxes/EsdsBox$Kind;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/jcodec/containers/mp4/boxes/EsdsBox$Kind;->MPEG4_ADTS_MAIN:Lorg/jcodec/containers/mp4/boxes/EsdsBox$Kind;

    .line 273
    new-instance v0, Lorg/jcodec/containers/mp4/boxes/EsdsBox$Kind;

    const/16 v1, 0xd

    const/16 v2, 0x67

    const-string v3, "MPEG4_ADTS_LOW_COMPLEXITY"

    invoke-direct {v0, v3, v1, v2}, Lorg/jcodec/containers/mp4/boxes/EsdsBox$Kind;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/jcodec/containers/mp4/boxes/EsdsBox$Kind;->MPEG4_ADTS_LOW_COMPLEXITY:Lorg/jcodec/containers/mp4/boxes/EsdsBox$Kind;

    .line 274
    new-instance v0, Lorg/jcodec/containers/mp4/boxes/EsdsBox$Kind;

    const/16 v1, 0xe

    const/16 v2, 0x68

    const-string v3, "MPEG4_ADTS_SCALEABLE_SAMPLING"

    invoke-direct {v0, v3, v1, v2}, Lorg/jcodec/containers/mp4/boxes/EsdsBox$Kind;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/jcodec/containers/mp4/boxes/EsdsBox$Kind;->MPEG4_ADTS_SCALEABLE_SAMPLING:Lorg/jcodec/containers/mp4/boxes/EsdsBox$Kind;

    .line 275
    new-instance v0, Lorg/jcodec/containers/mp4/boxes/EsdsBox$Kind;

    const/16 v1, 0xf

    const/16 v2, 0x69

    const-string v3, "MPEG2_ADTS_MAIN"

    invoke-direct {v0, v3, v1, v2}, Lorg/jcodec/containers/mp4/boxes/EsdsBox$Kind;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/jcodec/containers/mp4/boxes/EsdsBox$Kind;->MPEG2_ADTS_MAIN:Lorg/jcodec/containers/mp4/boxes/EsdsBox$Kind;

    .line 276
    new-instance v0, Lorg/jcodec/containers/mp4/boxes/EsdsBox$Kind;

    const/16 v1, 0x10

    const/16 v2, 0x6a

    const-string v3, "MPEG1_VIDEO"

    invoke-direct {v0, v3, v1, v2}, Lorg/jcodec/containers/mp4/boxes/EsdsBox$Kind;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/jcodec/containers/mp4/boxes/EsdsBox$Kind;->MPEG1_VIDEO:Lorg/jcodec/containers/mp4/boxes/EsdsBox$Kind;

    .line 277
    new-instance v0, Lorg/jcodec/containers/mp4/boxes/EsdsBox$Kind;

    const/16 v1, 0x11

    const/16 v2, 0x6b

    const-string v3, "MPEG1_ADTS"

    invoke-direct {v0, v3, v1, v2}, Lorg/jcodec/containers/mp4/boxes/EsdsBox$Kind;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/jcodec/containers/mp4/boxes/EsdsBox$Kind;->MPEG1_ADTS:Lorg/jcodec/containers/mp4/boxes/EsdsBox$Kind;

    .line 278
    new-instance v0, Lorg/jcodec/containers/mp4/boxes/EsdsBox$Kind;

    const/16 v1, 0x12

    const/16 v2, 0x6c

    const-string v3, "JPEG_VIDEO"

    invoke-direct {v0, v3, v1, v2}, Lorg/jcodec/containers/mp4/boxes/EsdsBox$Kind;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/jcodec/containers/mp4/boxes/EsdsBox$Kind;->JPEG_VIDEO:Lorg/jcodec/containers/mp4/boxes/EsdsBox$Kind;

    .line 279
    new-instance v0, Lorg/jcodec/containers/mp4/boxes/EsdsBox$Kind;

    const/16 v1, 0x13

    const/16 v2, 0xc0

    const-string v3, "PRIVATE_AUDIO"

    invoke-direct {v0, v3, v1, v2}, Lorg/jcodec/containers/mp4/boxes/EsdsBox$Kind;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/jcodec/containers/mp4/boxes/EsdsBox$Kind;->PRIVATE_AUDIO:Lorg/jcodec/containers/mp4/boxes/EsdsBox$Kind;

    .line 280
    new-instance v0, Lorg/jcodec/containers/mp4/boxes/EsdsBox$Kind;

    const/16 v1, 0x14

    const/16 v2, 0xd0

    const-string v3, "PRIVATE_VIDEO"

    invoke-direct {v0, v3, v1, v2}, Lorg/jcodec/containers/mp4/boxes/EsdsBox$Kind;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/jcodec/containers/mp4/boxes/EsdsBox$Kind;->PRIVATE_VIDEO:Lorg/jcodec/containers/mp4/boxes/EsdsBox$Kind;

    .line 281
    new-instance v0, Lorg/jcodec/containers/mp4/boxes/EsdsBox$Kind;

    const/16 v1, 0x15

    const/16 v2, 0xe0

    const-string v3, "PCM_LITTLE_ENDIAN_AUDIO"

    invoke-direct {v0, v3, v1, v2}, Lorg/jcodec/containers/mp4/boxes/EsdsBox$Kind;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/jcodec/containers/mp4/boxes/EsdsBox$Kind;->PCM_LITTLE_ENDIAN_AUDIO:Lorg/jcodec/containers/mp4/boxes/EsdsBox$Kind;

    .line 282
    new-instance v0, Lorg/jcodec/containers/mp4/boxes/EsdsBox$Kind;

    const/16 v1, 0x16

    const/16 v2, 0xe1

    const-string v3, "VORBIS_AUDIO"

    invoke-direct {v0, v3, v1, v2}, Lorg/jcodec/containers/mp4/boxes/EsdsBox$Kind;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/jcodec/containers/mp4/boxes/EsdsBox$Kind;->VORBIS_AUDIO:Lorg/jcodec/containers/mp4/boxes/EsdsBox$Kind;

    .line 283
    new-instance v0, Lorg/jcodec/containers/mp4/boxes/EsdsBox$Kind;

    const/16 v1, 0x17

    const/16 v2, 0xe2

    const-string v3, "DOLBY_V3_AUDIO"

    invoke-direct {v0, v3, v1, v2}, Lorg/jcodec/containers/mp4/boxes/EsdsBox$Kind;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/jcodec/containers/mp4/boxes/EsdsBox$Kind;->DOLBY_V3_AUDIO:Lorg/jcodec/containers/mp4/boxes/EsdsBox$Kind;

    .line 284
    new-instance v0, Lorg/jcodec/containers/mp4/boxes/EsdsBox$Kind;

    const/16 v1, 0x18

    const/16 v2, 0xe3

    const-string v3, "ALAW_AUDIO"

    invoke-direct {v0, v3, v1, v2}, Lorg/jcodec/containers/mp4/boxes/EsdsBox$Kind;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/jcodec/containers/mp4/boxes/EsdsBox$Kind;->ALAW_AUDIO:Lorg/jcodec/containers/mp4/boxes/EsdsBox$Kind;

    .line 285
    new-instance v0, Lorg/jcodec/containers/mp4/boxes/EsdsBox$Kind;

    const/16 v1, 0x19

    const/16 v2, 0xe4

    const-string v3, "MULAW_AUDIO"

    invoke-direct {v0, v3, v1, v2}, Lorg/jcodec/containers/mp4/boxes/EsdsBox$Kind;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/jcodec/containers/mp4/boxes/EsdsBox$Kind;->MULAW_AUDIO:Lorg/jcodec/containers/mp4/boxes/EsdsBox$Kind;

    .line 286
    new-instance v0, Lorg/jcodec/containers/mp4/boxes/EsdsBox$Kind;

    const/16 v1, 0x1a

    const/16 v2, 0xe5

    const-string v3, "ADPCM_AUDIO"

    invoke-direct {v0, v3, v1, v2}, Lorg/jcodec/containers/mp4/boxes/EsdsBox$Kind;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/jcodec/containers/mp4/boxes/EsdsBox$Kind;->ADPCM_AUDIO:Lorg/jcodec/containers/mp4/boxes/EsdsBox$Kind;

    .line 287
    new-instance v0, Lorg/jcodec/containers/mp4/boxes/EsdsBox$Kind;

    const/16 v1, 0x1b

    const/16 v2, 0xe6

    const-string v3, "PCM_BIG_ENDIAN_AUDIO"

    invoke-direct {v0, v3, v1, v2}, Lorg/jcodec/containers/mp4/boxes/EsdsBox$Kind;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/jcodec/containers/mp4/boxes/EsdsBox$Kind;->PCM_BIG_ENDIAN_AUDIO:Lorg/jcodec/containers/mp4/boxes/EsdsBox$Kind;

    .line 288
    new-instance v0, Lorg/jcodec/containers/mp4/boxes/EsdsBox$Kind;

    const/16 v1, 0x1c

    const/16 v2, 0xf0

    const-string v3, "YV12_VIDEO"

    invoke-direct {v0, v3, v1, v2}, Lorg/jcodec/containers/mp4/boxes/EsdsBox$Kind;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/jcodec/containers/mp4/boxes/EsdsBox$Kind;->YV12_VIDEO:Lorg/jcodec/containers/mp4/boxes/EsdsBox$Kind;

    .line 289
    new-instance v0, Lorg/jcodec/containers/mp4/boxes/EsdsBox$Kind;

    const/16 v1, 0x1d

    const/16 v2, 0xf1

    const-string v3, "H264_VIDEO"

    invoke-direct {v0, v3, v1, v2}, Lorg/jcodec/containers/mp4/boxes/EsdsBox$Kind;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/jcodec/containers/mp4/boxes/EsdsBox$Kind;->H264_VIDEO:Lorg/jcodec/containers/mp4/boxes/EsdsBox$Kind;

    .line 290
    new-instance v0, Lorg/jcodec/containers/mp4/boxes/EsdsBox$Kind;

    const/16 v1, 0x1e

    const/16 v2, 0xf2

    const-string v3, "H263_VIDEO"

    invoke-direct {v0, v3, v1, v2}, Lorg/jcodec/containers/mp4/boxes/EsdsBox$Kind;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/jcodec/containers/mp4/boxes/EsdsBox$Kind;->H263_VIDEO:Lorg/jcodec/containers/mp4/boxes/EsdsBox$Kind;

    .line 291
    new-instance v0, Lorg/jcodec/containers/mp4/boxes/EsdsBox$Kind;

    const/16 v1, 0x1f

    const/16 v2, 0xf3

    const-string v3, "H261_VIDEO"

    invoke-direct {v0, v3, v1, v2}, Lorg/jcodec/containers/mp4/boxes/EsdsBox$Kind;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/jcodec/containers/mp4/boxes/EsdsBox$Kind;->H261_VIDEO:Lorg/jcodec/containers/mp4/boxes/EsdsBox$Kind;

    .line 258
    sget-object v4, Lorg/jcodec/containers/mp4/boxes/EsdsBox$Kind;->V1:Lorg/jcodec/containers/mp4/boxes/EsdsBox$Kind;

    sget-object v5, Lorg/jcodec/containers/mp4/boxes/EsdsBox$Kind;->V2:Lorg/jcodec/containers/mp4/boxes/EsdsBox$Kind;

    sget-object v6, Lorg/jcodec/containers/mp4/boxes/EsdsBox$Kind;->MPEG4_VIDEO:Lorg/jcodec/containers/mp4/boxes/EsdsBox$Kind;

    sget-object v7, Lorg/jcodec/containers/mp4/boxes/EsdsBox$Kind;->MPEG4_AVC_SPS:Lorg/jcodec/containers/mp4/boxes/EsdsBox$Kind;

    sget-object v8, Lorg/jcodec/containers/mp4/boxes/EsdsBox$Kind;->MPEG4_AVC_PPS:Lorg/jcodec/containers/mp4/boxes/EsdsBox$Kind;

    sget-object v9, Lorg/jcodec/containers/mp4/boxes/EsdsBox$Kind;->MPEG4_AUDIO:Lorg/jcodec/containers/mp4/boxes/EsdsBox$Kind;

    sget-object v10, Lorg/jcodec/containers/mp4/boxes/EsdsBox$Kind;->MPEG2_SIMPLE_VIDEO:Lorg/jcodec/containers/mp4/boxes/EsdsBox$Kind;

    sget-object v11, Lorg/jcodec/containers/mp4/boxes/EsdsBox$Kind;->MPEG2_MAIN_VIDEO:Lorg/jcodec/containers/mp4/boxes/EsdsBox$Kind;

    sget-object v12, Lorg/jcodec/containers/mp4/boxes/EsdsBox$Kind;->MPEG2_SNR_VIDEO:Lorg/jcodec/containers/mp4/boxes/EsdsBox$Kind;

    sget-object v13, Lorg/jcodec/containers/mp4/boxes/EsdsBox$Kind;->MPEG2_SPATIAL_VIDEO:Lorg/jcodec/containers/mp4/boxes/EsdsBox$Kind;

    sget-object v14, Lorg/jcodec/containers/mp4/boxes/EsdsBox$Kind;->MPEG2_HIGH_VIDEO:Lorg/jcodec/containers/mp4/boxes/EsdsBox$Kind;

    sget-object v15, Lorg/jcodec/containers/mp4/boxes/EsdsBox$Kind;->MPEG2_422_VIDEO:Lorg/jcodec/containers/mp4/boxes/EsdsBox$Kind;

    sget-object v16, Lorg/jcodec/containers/mp4/boxes/EsdsBox$Kind;->MPEG4_ADTS_MAIN:Lorg/jcodec/containers/mp4/boxes/EsdsBox$Kind;

    sget-object v17, Lorg/jcodec/containers/mp4/boxes/EsdsBox$Kind;->MPEG4_ADTS_LOW_COMPLEXITY:Lorg/jcodec/containers/mp4/boxes/EsdsBox$Kind;

    sget-object v18, Lorg/jcodec/containers/mp4/boxes/EsdsBox$Kind;->MPEG4_ADTS_SCALEABLE_SAMPLING:Lorg/jcodec/containers/mp4/boxes/EsdsBox$Kind;

    sget-object v19, Lorg/jcodec/containers/mp4/boxes/EsdsBox$Kind;->MPEG2_ADTS_MAIN:Lorg/jcodec/containers/mp4/boxes/EsdsBox$Kind;

    sget-object v20, Lorg/jcodec/containers/mp4/boxes/EsdsBox$Kind;->MPEG1_VIDEO:Lorg/jcodec/containers/mp4/boxes/EsdsBox$Kind;

    sget-object v21, Lorg/jcodec/containers/mp4/boxes/EsdsBox$Kind;->MPEG1_ADTS:Lorg/jcodec/containers/mp4/boxes/EsdsBox$Kind;

    sget-object v22, Lorg/jcodec/containers/mp4/boxes/EsdsBox$Kind;->JPEG_VIDEO:Lorg/jcodec/containers/mp4/boxes/EsdsBox$Kind;

    sget-object v23, Lorg/jcodec/containers/mp4/boxes/EsdsBox$Kind;->PRIVATE_AUDIO:Lorg/jcodec/containers/mp4/boxes/EsdsBox$Kind;

    sget-object v24, Lorg/jcodec/containers/mp4/boxes/EsdsBox$Kind;->PRIVATE_VIDEO:Lorg/jcodec/containers/mp4/boxes/EsdsBox$Kind;

    sget-object v25, Lorg/jcodec/containers/mp4/boxes/EsdsBox$Kind;->PCM_LITTLE_ENDIAN_AUDIO:Lorg/jcodec/containers/mp4/boxes/EsdsBox$Kind;

    sget-object v26, Lorg/jcodec/containers/mp4/boxes/EsdsBox$Kind;->VORBIS_AUDIO:Lorg/jcodec/containers/mp4/boxes/EsdsBox$Kind;

    sget-object v27, Lorg/jcodec/containers/mp4/boxes/EsdsBox$Kind;->DOLBY_V3_AUDIO:Lorg/jcodec/containers/mp4/boxes/EsdsBox$Kind;

    sget-object v28, Lorg/jcodec/containers/mp4/boxes/EsdsBox$Kind;->ALAW_AUDIO:Lorg/jcodec/containers/mp4/boxes/EsdsBox$Kind;

    sget-object v29, Lorg/jcodec/containers/mp4/boxes/EsdsBox$Kind;->MULAW_AUDIO:Lorg/jcodec/containers/mp4/boxes/EsdsBox$Kind;

    sget-object v30, Lorg/jcodec/containers/mp4/boxes/EsdsBox$Kind;->ADPCM_AUDIO:Lorg/jcodec/containers/mp4/boxes/EsdsBox$Kind;

    sget-object v31, Lorg/jcodec/containers/mp4/boxes/EsdsBox$Kind;->PCM_BIG_ENDIAN_AUDIO:Lorg/jcodec/containers/mp4/boxes/EsdsBox$Kind;

    sget-object v32, Lorg/jcodec/containers/mp4/boxes/EsdsBox$Kind;->YV12_VIDEO:Lorg/jcodec/containers/mp4/boxes/EsdsBox$Kind;

    sget-object v33, Lorg/jcodec/containers/mp4/boxes/EsdsBox$Kind;->H264_VIDEO:Lorg/jcodec/containers/mp4/boxes/EsdsBox$Kind;

    sget-object v34, Lorg/jcodec/containers/mp4/boxes/EsdsBox$Kind;->H263_VIDEO:Lorg/jcodec/containers/mp4/boxes/EsdsBox$Kind;

    sget-object v35, Lorg/jcodec/containers/mp4/boxes/EsdsBox$Kind;->H261_VIDEO:Lorg/jcodec/containers/mp4/boxes/EsdsBox$Kind;

    filled-new-array/range {v4 .. v35}, [Lorg/jcodec/containers/mp4/boxes/EsdsBox$Kind;

    move-result-object v0

    sput-object v0, Lorg/jcodec/containers/mp4/boxes/EsdsBox$Kind;->$VALUES:[Lorg/jcodec/containers/mp4/boxes/EsdsBox$Kind;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;II)V
    .locals 0
    .param p3, "id"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)V"
        }
    .end annotation

    .line 296
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 297
    iput p3, p0, Lorg/jcodec/containers/mp4/boxes/EsdsBox$Kind;->id:I

    .line 298
    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lorg/jcodec/containers/mp4/boxes/EsdsBox$Kind;
    .locals 1
    .param p0, "name"    # Ljava/lang/String;

    .line 258
    const-class v0, Lorg/jcodec/containers/mp4/boxes/EsdsBox$Kind;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lorg/jcodec/containers/mp4/boxes/EsdsBox$Kind;

    return-object v0
.end method

.method public static values()[Lorg/jcodec/containers/mp4/boxes/EsdsBox$Kind;
    .locals 1

    .line 258
    sget-object v0, Lorg/jcodec/containers/mp4/boxes/EsdsBox$Kind;->$VALUES:[Lorg/jcodec/containers/mp4/boxes/EsdsBox$Kind;

    invoke-virtual {v0}, [Lorg/jcodec/containers/mp4/boxes/EsdsBox$Kind;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lorg/jcodec/containers/mp4/boxes/EsdsBox$Kind;

    return-object v0
.end method


# virtual methods
.method public getId()I
    .locals 1

    .line 302
    iget v0, p0, Lorg/jcodec/containers/mp4/boxes/EsdsBox$Kind;->id:I

    return v0
.end method
