.class public final enum Lorg/jaudiotagger/tag/mp4/Mp4ContentTypeValue;
.super Ljava/lang/Enum;
.source "Mp4ContentTypeValue.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lorg/jaudiotagger/tag/mp4/Mp4ContentTypeValue;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lorg/jaudiotagger/tag/mp4/Mp4ContentTypeValue;

.field public static final enum AUDIO_BOOK:Lorg/jaudiotagger/tag/mp4/Mp4ContentTypeValue;

.field public static final enum BOOKLET:Lorg/jaudiotagger/tag/mp4/Mp4ContentTypeValue;

.field public static final enum BOOKMARK:Lorg/jaudiotagger/tag/mp4/Mp4ContentTypeValue;

.field public static final enum MOVIE:Lorg/jaudiotagger/tag/mp4/Mp4ContentTypeValue;

.field public static final enum MUSIC_VIDEO:Lorg/jaudiotagger/tag/mp4/Mp4ContentTypeValue;

.field public static final enum NORMAL:Lorg/jaudiotagger/tag/mp4/Mp4ContentTypeValue;

.field public static final enum SHORT_FILM:Lorg/jaudiotagger/tag/mp4/Mp4ContentTypeValue;

.field public static final enum TV_SHOW:Lorg/jaudiotagger/tag/mp4/Mp4ContentTypeValue;


# instance fields
.field private description:Ljava/lang/String;

.field private id:I


# direct methods
.method static constructor <clinit>()V
    .locals 13

    .line 10
    new-instance v0, Lorg/jaudiotagger/tag/mp4/Mp4ContentTypeValue;

    const/4 v1, 0x0

    const-string v2, "Movie"

    const-string v3, "MOVIE"

    invoke-direct {v0, v3, v1, v2, v1}, Lorg/jaudiotagger/tag/mp4/Mp4ContentTypeValue;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    sput-object v0, Lorg/jaudiotagger/tag/mp4/Mp4ContentTypeValue;->MOVIE:Lorg/jaudiotagger/tag/mp4/Mp4ContentTypeValue;

    .line 11
    new-instance v0, Lorg/jaudiotagger/tag/mp4/Mp4ContentTypeValue;

    const/4 v1, 0x1

    const-string v2, "Normal"

    const-string v3, "NORMAL"

    invoke-direct {v0, v3, v1, v2, v1}, Lorg/jaudiotagger/tag/mp4/Mp4ContentTypeValue;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    sput-object v0, Lorg/jaudiotagger/tag/mp4/Mp4ContentTypeValue;->NORMAL:Lorg/jaudiotagger/tag/mp4/Mp4ContentTypeValue;

    .line 12
    new-instance v0, Lorg/jaudiotagger/tag/mp4/Mp4ContentTypeValue;

    const/4 v1, 0x2

    const-string v2, "AudioBook"

    const-string v3, "AUDIO_BOOK"

    invoke-direct {v0, v3, v1, v2, v1}, Lorg/jaudiotagger/tag/mp4/Mp4ContentTypeValue;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    sput-object v0, Lorg/jaudiotagger/tag/mp4/Mp4ContentTypeValue;->AUDIO_BOOK:Lorg/jaudiotagger/tag/mp4/Mp4ContentTypeValue;

    .line 13
    new-instance v0, Lorg/jaudiotagger/tag/mp4/Mp4ContentTypeValue;

    const-string v1, "BOOKMARK"

    const/4 v2, 0x3

    const-string v3, "Whacked Bookmark"

    const/4 v4, 0x5

    invoke-direct {v0, v1, v2, v3, v4}, Lorg/jaudiotagger/tag/mp4/Mp4ContentTypeValue;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    sput-object v0, Lorg/jaudiotagger/tag/mp4/Mp4ContentTypeValue;->BOOKMARK:Lorg/jaudiotagger/tag/mp4/Mp4ContentTypeValue;

    .line 14
    new-instance v0, Lorg/jaudiotagger/tag/mp4/Mp4ContentTypeValue;

    const-string v1, "MUSIC_VIDEO"

    const/4 v2, 0x4

    const-string v3, "Music Video"

    const/4 v5, 0x6

    invoke-direct {v0, v1, v2, v3, v5}, Lorg/jaudiotagger/tag/mp4/Mp4ContentTypeValue;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    sput-object v0, Lorg/jaudiotagger/tag/mp4/Mp4ContentTypeValue;->MUSIC_VIDEO:Lorg/jaudiotagger/tag/mp4/Mp4ContentTypeValue;

    .line 15
    new-instance v0, Lorg/jaudiotagger/tag/mp4/Mp4ContentTypeValue;

    const-string v1, "Short Film"

    const/16 v2, 0x9

    const-string v3, "SHORT_FILM"

    invoke-direct {v0, v3, v4, v1, v2}, Lorg/jaudiotagger/tag/mp4/Mp4ContentTypeValue;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    sput-object v0, Lorg/jaudiotagger/tag/mp4/Mp4ContentTypeValue;->SHORT_FILM:Lorg/jaudiotagger/tag/mp4/Mp4ContentTypeValue;

    .line 16
    new-instance v0, Lorg/jaudiotagger/tag/mp4/Mp4ContentTypeValue;

    const-string v1, "TV Show"

    const/16 v2, 0xa

    const-string v3, "TV_SHOW"

    invoke-direct {v0, v3, v5, v1, v2}, Lorg/jaudiotagger/tag/mp4/Mp4ContentTypeValue;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    sput-object v0, Lorg/jaudiotagger/tag/mp4/Mp4ContentTypeValue;->TV_SHOW:Lorg/jaudiotagger/tag/mp4/Mp4ContentTypeValue;

    .line 17
    new-instance v0, Lorg/jaudiotagger/tag/mp4/Mp4ContentTypeValue;

    const-string v1, "Booklet"

    const/16 v2, 0xb

    const-string v3, "BOOKLET"

    const/4 v4, 0x7

    invoke-direct {v0, v3, v4, v1, v2}, Lorg/jaudiotagger/tag/mp4/Mp4ContentTypeValue;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    sput-object v0, Lorg/jaudiotagger/tag/mp4/Mp4ContentTypeValue;->BOOKLET:Lorg/jaudiotagger/tag/mp4/Mp4ContentTypeValue;

    .line 9
    sget-object v5, Lorg/jaudiotagger/tag/mp4/Mp4ContentTypeValue;->MOVIE:Lorg/jaudiotagger/tag/mp4/Mp4ContentTypeValue;

    sget-object v6, Lorg/jaudiotagger/tag/mp4/Mp4ContentTypeValue;->NORMAL:Lorg/jaudiotagger/tag/mp4/Mp4ContentTypeValue;

    sget-object v7, Lorg/jaudiotagger/tag/mp4/Mp4ContentTypeValue;->AUDIO_BOOK:Lorg/jaudiotagger/tag/mp4/Mp4ContentTypeValue;

    sget-object v8, Lorg/jaudiotagger/tag/mp4/Mp4ContentTypeValue;->BOOKMARK:Lorg/jaudiotagger/tag/mp4/Mp4ContentTypeValue;

    sget-object v9, Lorg/jaudiotagger/tag/mp4/Mp4ContentTypeValue;->MUSIC_VIDEO:Lorg/jaudiotagger/tag/mp4/Mp4ContentTypeValue;

    sget-object v10, Lorg/jaudiotagger/tag/mp4/Mp4ContentTypeValue;->SHORT_FILM:Lorg/jaudiotagger/tag/mp4/Mp4ContentTypeValue;

    sget-object v11, Lorg/jaudiotagger/tag/mp4/Mp4ContentTypeValue;->TV_SHOW:Lorg/jaudiotagger/tag/mp4/Mp4ContentTypeValue;

    sget-object v12, Lorg/jaudiotagger/tag/mp4/Mp4ContentTypeValue;->BOOKLET:Lorg/jaudiotagger/tag/mp4/Mp4ContentTypeValue;

    filled-new-array/range {v5 .. v12}, [Lorg/jaudiotagger/tag/mp4/Mp4ContentTypeValue;

    move-result-object v0

    sput-object v0, Lorg/jaudiotagger/tag/mp4/Mp4ContentTypeValue;->$VALUES:[Lorg/jaudiotagger/tag/mp4/Mp4ContentTypeValue;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;ILjava/lang/String;I)V
    .locals 0
    .param p3, "description"    # Ljava/lang/String;
    .param p4, "id"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "I)V"
        }
    .end annotation

    .line 27
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 28
    iput-object p3, p0, Lorg/jaudiotagger/tag/mp4/Mp4ContentTypeValue;->description:Ljava/lang/String;

    .line 29
    iput p4, p0, Lorg/jaudiotagger/tag/mp4/Mp4ContentTypeValue;->id:I

    .line 30
    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lorg/jaudiotagger/tag/mp4/Mp4ContentTypeValue;
    .locals 1
    .param p0, "name"    # Ljava/lang/String;

    .line 9
    const-class v0, Lorg/jaudiotagger/tag/mp4/Mp4ContentTypeValue;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lorg/jaudiotagger/tag/mp4/Mp4ContentTypeValue;

    return-object v0
.end method

.method public static values()[Lorg/jaudiotagger/tag/mp4/Mp4ContentTypeValue;
    .locals 1

    .line 9
    sget-object v0, Lorg/jaudiotagger/tag/mp4/Mp4ContentTypeValue;->$VALUES:[Lorg/jaudiotagger/tag/mp4/Mp4ContentTypeValue;

    invoke-virtual {v0}, [Lorg/jaudiotagger/tag/mp4/Mp4ContentTypeValue;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lorg/jaudiotagger/tag/mp4/Mp4ContentTypeValue;

    return-object v0
.end method


# virtual methods
.method public getDescription()Ljava/lang/String;
    .locals 1

    .line 54
    iget-object v0, p0, Lorg/jaudiotagger/tag/mp4/Mp4ContentTypeValue;->description:Ljava/lang/String;

    return-object v0
.end method

.method public getId()I
    .locals 1

    .line 38
    iget v0, p0, Lorg/jaudiotagger/tag/mp4/Mp4ContentTypeValue;->id:I

    return v0
.end method

.method public getIdAsString()Ljava/lang/String;
    .locals 1

    .line 45
    iget v0, p0, Lorg/jaudiotagger/tag/mp4/Mp4ContentTypeValue;->id:I

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
