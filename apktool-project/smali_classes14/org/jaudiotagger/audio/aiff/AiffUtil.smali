.class public Lorg/jaudiotagger/audio/aiff/AiffUtil;
.super Ljava/lang/Object;
.source "AiffUtil.java"


# static fields
.field private static final dateFmt:Ljava/text/SimpleDateFormat;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 14
    new-instance v0, Ljava/text/SimpleDateFormat;

    const-string v1, "yyyy-MM-dd\'T\'HH:mm:ss.SSSZ"

    invoke-direct {v0, v1}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;)V

    sput-object v0, Lorg/jaudiotagger/audio/aiff/AiffUtil;->dateFmt:Ljava/text/SimpleDateFormat;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static formatDate(Ljava/util/Date;)Ljava/lang/String;
    .locals 1
    .param p0, "dat"    # Ljava/util/Date;

    .line 51
    sget-object v0, Lorg/jaudiotagger/audio/aiff/AiffUtil;->dateFmt:Ljava/text/SimpleDateFormat;

    invoke-virtual {v0, p0}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static read80BitDouble(Ljava/nio/ByteBuffer;)D
    .locals 4
    .param p0, "chunkData"    # Ljava/nio/ByteBuffer;

    .line 18
    const/16 v0, 0xa

    new-array v0, v0, [B

    .line 19
    .local v0, "buf":[B
    invoke-virtual {p0, v0}, Ljava/nio/ByteBuffer;->get([B)Ljava/nio/ByteBuffer;

    .line 20
    new-instance v1, Lorg/jaudiotagger/audio/aiff/ExtDouble;

    invoke-direct {v1, v0}, Lorg/jaudiotagger/audio/aiff/ExtDouble;-><init>([B)V

    .line 21
    .local v1, "xd":Lorg/jaudiotagger/audio/aiff/ExtDouble;
    invoke-virtual {v1}, Lorg/jaudiotagger/audio/aiff/ExtDouble;->toDouble()D

    move-result-wide v2

    return-wide v2
.end method

.method public static timestampToDate(J)Ljava/util/Date;
    .locals 8
    .param p0, "timestamp"    # J

    .line 33
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v7

    .line 34
    .local v7, "cal":Ljava/util/Calendar;
    const/4 v5, 0x0

    const/4 v6, 0x0

    const/16 v1, 0x770

    const/4 v2, 0x0

    const/4 v3, 0x1

    const/4 v4, 0x0

    move-object v0, v7

    invoke-virtual/range {v0 .. v6}, Ljava/util/Calendar;->set(IIIIII)V

    .line 39
    const-wide/16 v0, 0xe10

    div-long v2, p0, v0

    long-to-int v2, v2

    .line 40
    .local v2, "hours":I
    int-to-long v3, v2

    mul-long/2addr v3, v0

    sub-long v0, p0, v3

    long-to-int v0, v0

    .line 41
    .local v0, "seconds":I
    const/16 v1, 0xb

    invoke-virtual {v7, v1, v2}, Ljava/util/Calendar;->add(II)V

    .line 42
    const/16 v1, 0xd

    invoke-virtual {v7, v1, v0}, Ljava/util/Calendar;->add(II)V

    .line 43
    invoke-virtual {v7}, Ljava/util/Calendar;->getTime()Ljava/util/Date;

    move-result-object v1

    .line 44
    .local v1, "dat":Ljava/util/Date;
    return-object v1
.end method
