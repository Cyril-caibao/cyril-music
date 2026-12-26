.class public Lorg/jaudiotagger/tag/id3/reference/ITunesRating;
.super Lorg/jaudiotagger/tag/id3/reference/ID3Rating;
.source "ITunesRating.java"


# static fields
.field private static rating:Lorg/jaudiotagger/tag/id3/reference/ID3Rating;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 14
    const/4 v0, 0x0

    sput-object v0, Lorg/jaudiotagger/tag/id3/reference/ITunesRating;->rating:Lorg/jaudiotagger/tag/id3/reference/ID3Rating;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 16
    invoke-direct {p0}, Lorg/jaudiotagger/tag/id3/reference/ID3Rating;-><init>()V

    .line 17
    return-void
.end method

.method public static getInstance()Lorg/jaudiotagger/tag/id3/reference/ID3Rating;
    .locals 1

    .line 74
    sget-object v0, Lorg/jaudiotagger/tag/id3/reference/ITunesRating;->rating:Lorg/jaudiotagger/tag/id3/reference/ID3Rating;

    if-nez v0, :cond_0

    .line 75
    new-instance v0, Lorg/jaudiotagger/tag/id3/reference/ITunesRating;

    invoke-direct {v0}, Lorg/jaudiotagger/tag/id3/reference/ITunesRating;-><init>()V

    sput-object v0, Lorg/jaudiotagger/tag/id3/reference/ITunesRating;->rating:Lorg/jaudiotagger/tag/id3/reference/ID3Rating;

    .line 77
    :cond_0
    sget-object v0, Lorg/jaudiotagger/tag/id3/reference/ITunesRating;->rating:Lorg/jaudiotagger/tag/id3/reference/ID3Rating;

    return-object v0
.end method


# virtual methods
.method public convertRatingFromFiveStarScale(I)I
    .locals 3
    .param p1, "value"    # I

    .line 20
    if-ltz p1, :cond_0

    const/4 v0, 0x5

    if-gt p1, v0, :cond_0

    .line 23
    const/4 v0, 0x0

    .line 25
    .local v0, "newValue":I
    packed-switch p1, :pswitch_data_0

    goto :goto_0

    .line 46
    :pswitch_0
    const/16 v0, 0x64

    goto :goto_0

    .line 42
    :pswitch_1
    const/16 v0, 0x50

    .line 43
    goto :goto_0

    .line 38
    :pswitch_2
    const/16 v0, 0x3c

    .line 39
    goto :goto_0

    .line 34
    :pswitch_3
    const/16 v0, 0x28

    .line 35
    goto :goto_0

    .line 30
    :pswitch_4
    const/16 v0, 0x14

    .line 31
    goto :goto_0

    .line 27
    :pswitch_5
    nop

    .line 50
    :goto_0
    return v0

    .line 21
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

    .line 54
    const/4 v0, 0x0

    .line 55
    .local v0, "newValue":I
    if-gtz p1, :cond_0

    .line 56
    const/4 v0, 0x0

    goto :goto_0

    .line 57
    :cond_0
    const/16 v1, 0x14

    if-gt p1, v1, :cond_1

    .line 58
    const/4 v0, 0x1

    goto :goto_0

    .line 59
    :cond_1
    const/16 v1, 0x28

    if-gt p1, v1, :cond_2

    .line 60
    const/4 v0, 0x2

    goto :goto_0

    .line 61
    :cond_2
    const/16 v1, 0x3c

    if-gt p1, v1, :cond_3

    .line 62
    const/4 v0, 0x3

    goto :goto_0

    .line 63
    :cond_3
    const/16 v1, 0x50

    if-gt p1, v1, :cond_4

    .line 64
    const/4 v0, 0x4

    goto :goto_0

    .line 65
    :cond_4
    const/16 v1, 0x64

    if-gt p1, v1, :cond_5

    .line 66
    const/4 v0, 0x5

    goto :goto_0

    .line 68
    :cond_5
    const/4 v0, 0x5

    .line 70
    :goto_0
    return v0
.end method
