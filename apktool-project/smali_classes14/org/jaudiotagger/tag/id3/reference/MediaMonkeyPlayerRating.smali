.class public Lorg/jaudiotagger/tag/id3/reference/MediaMonkeyPlayerRating;
.super Lorg/jaudiotagger/tag/id3/reference/ID3Rating;
.source "MediaMonkeyPlayerRating.java"


# static fields
.field private static rating:Lorg/jaudiotagger/tag/id3/reference/ID3Rating;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 31
    const/4 v0, 0x0

    sput-object v0, Lorg/jaudiotagger/tag/id3/reference/MediaMonkeyPlayerRating;->rating:Lorg/jaudiotagger/tag/id3/reference/ID3Rating;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 33
    invoke-direct {p0}, Lorg/jaudiotagger/tag/id3/reference/ID3Rating;-><init>()V

    .line 34
    return-void
.end method

.method public static getInstance()Lorg/jaudiotagger/tag/id3/reference/ID3Rating;
    .locals 1

    .line 107
    sget-object v0, Lorg/jaudiotagger/tag/id3/reference/MediaMonkeyPlayerRating;->rating:Lorg/jaudiotagger/tag/id3/reference/ID3Rating;

    if-nez v0, :cond_0

    .line 108
    new-instance v0, Lorg/jaudiotagger/tag/id3/reference/MediaMonkeyPlayerRating;

    invoke-direct {v0}, Lorg/jaudiotagger/tag/id3/reference/MediaMonkeyPlayerRating;-><init>()V

    sput-object v0, Lorg/jaudiotagger/tag/id3/reference/MediaMonkeyPlayerRating;->rating:Lorg/jaudiotagger/tag/id3/reference/ID3Rating;

    .line 110
    :cond_0
    sget-object v0, Lorg/jaudiotagger/tag/id3/reference/MediaMonkeyPlayerRating;->rating:Lorg/jaudiotagger/tag/id3/reference/ID3Rating;

    return-object v0
.end method


# virtual methods
.method public convertRatingFromFiveStarScale(I)I
    .locals 3
    .param p1, "value"    # I

    .line 37
    if-ltz p1, :cond_0

    const/4 v0, 0x5

    if-gt p1, v0, :cond_0

    .line 40
    const/4 v0, 0x0

    .line 42
    .local v0, "newValue":I
    packed-switch p1, :pswitch_data_0

    goto :goto_0

    .line 63
    :pswitch_0
    const/16 v0, 0xff

    goto :goto_0

    .line 59
    :pswitch_1
    const/16 v0, 0xc4

    .line 60
    goto :goto_0

    .line 55
    :pswitch_2
    const/16 v0, 0x80

    .line 56
    goto :goto_0

    .line 51
    :pswitch_3
    const/16 v0, 0x40

    .line 52
    goto :goto_0

    .line 47
    :pswitch_4
    const/4 v0, 0x1

    .line 48
    goto :goto_0

    .line 44
    :pswitch_5
    nop

    .line 67
    :goto_0
    return v0

    .line 38
    .end local v0    # "newValue":I
    :cond_0
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "convert Ratings from Five Star Scale accepts values from 0 to 5 not:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public convertRatingToFiveStarScale(I)I
    .locals 2
    .param p1, "value"    # I

    .line 71
    const/4 v0, 0x0

    .line 72
    .local v0, "newValue":I
    if-gtz p1, :cond_0

    .line 73
    const/4 v0, 0x0

    goto :goto_0

    .line 74
    :cond_0
    const/4 v1, 0x1

    if-gt p1, v1, :cond_1

    .line 75
    const/4 v0, 0x1

    goto :goto_0

    .line 76
    :cond_1
    const/16 v1, 0x8

    if-gt p1, v1, :cond_2

    .line 77
    const/4 v0, 0x0

    goto :goto_0

    .line 78
    :cond_2
    const/16 v1, 0x12

    if-gt p1, v1, :cond_3

    .line 79
    const/4 v0, 0x1

    goto :goto_0

    .line 80
    :cond_3
    const/16 v1, 0x1c

    if-gt p1, v1, :cond_4

    .line 81
    const/4 v0, 0x1

    goto :goto_0

    .line 82
    :cond_4
    if-gt p1, v1, :cond_5

    .line 83
    const/4 v0, 0x1

    goto :goto_0

    .line 84
    :cond_5
    if-gt p1, v1, :cond_6

    .line 85
    const/4 v0, 0x1

    goto :goto_0

    .line 86
    :cond_6
    if-gt p1, v1, :cond_7

    .line 87
    const/4 v0, 0x1

    goto :goto_0

    .line 88
    :cond_7
    const/16 v1, 0x1d

    if-gt p1, v1, :cond_8

    .line 89
    const/4 v0, 0x2

    goto :goto_0

    .line 90
    :cond_8
    const/16 v1, 0x27

    if-gt p1, v1, :cond_9

    .line 91
    const/4 v0, 0x1

    goto :goto_0

    .line 92
    :cond_9
    const/16 v1, 0x31

    if-gt p1, v1, :cond_a

    .line 93
    const/4 v0, 0x1

    goto :goto_0

    .line 94
    :cond_a
    const/16 v1, 0x71

    if-gt p1, v1, :cond_b

    .line 95
    const/4 v0, 0x2

    goto :goto_0

    .line 96
    :cond_b
    const/16 v1, 0xa7

    if-gt p1, v1, :cond_c

    .line 97
    const/4 v0, 0x3

    goto :goto_0

    .line 98
    :cond_c
    const/16 v1, 0xda

    if-gt p1, v1, :cond_d

    .line 99
    const/4 v0, 0x4

    goto :goto_0

    .line 101
    :cond_d
    const/4 v0, 0x5

    .line 103
    :goto_0
    return v0
.end method
