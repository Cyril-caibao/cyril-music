.class public final enum Lorg/jaudiotagger/tag/mp4/Mp4RatingValue;
.super Ljava/lang/Enum;
.source "Mp4RatingValue.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lorg/jaudiotagger/tag/mp4/Mp4RatingValue;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lorg/jaudiotagger/tag/mp4/Mp4RatingValue;

.field public static final enum CLEAN:Lorg/jaudiotagger/tag/mp4/Mp4RatingValue;

.field public static final enum EXPLICIT:Lorg/jaudiotagger/tag/mp4/Mp4RatingValue;


# instance fields
.field private description:Ljava/lang/String;

.field private id:I


# direct methods
.method static constructor <clinit>()V
    .locals 5

    .line 11
    new-instance v0, Lorg/jaudiotagger/tag/mp4/Mp4RatingValue;

    const-string v1, "Clean"

    const/4 v2, 0x2

    const-string v3, "CLEAN"

    const/4 v4, 0x0

    invoke-direct {v0, v3, v4, v1, v2}, Lorg/jaudiotagger/tag/mp4/Mp4RatingValue;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    sput-object v0, Lorg/jaudiotagger/tag/mp4/Mp4RatingValue;->CLEAN:Lorg/jaudiotagger/tag/mp4/Mp4RatingValue;

    .line 12
    new-instance v0, Lorg/jaudiotagger/tag/mp4/Mp4RatingValue;

    const-string v1, "Explicit"

    const/4 v2, 0x4

    const-string v3, "EXPLICIT"

    const/4 v4, 0x1

    invoke-direct {v0, v3, v4, v1, v2}, Lorg/jaudiotagger/tag/mp4/Mp4RatingValue;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    sput-object v0, Lorg/jaudiotagger/tag/mp4/Mp4RatingValue;->EXPLICIT:Lorg/jaudiotagger/tag/mp4/Mp4RatingValue;

    .line 10
    sget-object v0, Lorg/jaudiotagger/tag/mp4/Mp4RatingValue;->CLEAN:Lorg/jaudiotagger/tag/mp4/Mp4RatingValue;

    sget-object v1, Lorg/jaudiotagger/tag/mp4/Mp4RatingValue;->EXPLICIT:Lorg/jaudiotagger/tag/mp4/Mp4RatingValue;

    filled-new-array {v0, v1}, [Lorg/jaudiotagger/tag/mp4/Mp4RatingValue;

    move-result-object v0

    sput-object v0, Lorg/jaudiotagger/tag/mp4/Mp4RatingValue;->$VALUES:[Lorg/jaudiotagger/tag/mp4/Mp4RatingValue;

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

    .line 22
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 23
    iput-object p3, p0, Lorg/jaudiotagger/tag/mp4/Mp4RatingValue;->description:Ljava/lang/String;

    .line 24
    iput p4, p0, Lorg/jaudiotagger/tag/mp4/Mp4RatingValue;->id:I

    .line 25
    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lorg/jaudiotagger/tag/mp4/Mp4RatingValue;
    .locals 1
    .param p0, "name"    # Ljava/lang/String;

    .line 10
    const-class v0, Lorg/jaudiotagger/tag/mp4/Mp4RatingValue;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lorg/jaudiotagger/tag/mp4/Mp4RatingValue;

    return-object v0
.end method

.method public static values()[Lorg/jaudiotagger/tag/mp4/Mp4RatingValue;
    .locals 1

    .line 10
    sget-object v0, Lorg/jaudiotagger/tag/mp4/Mp4RatingValue;->$VALUES:[Lorg/jaudiotagger/tag/mp4/Mp4RatingValue;

    invoke-virtual {v0}, [Lorg/jaudiotagger/tag/mp4/Mp4RatingValue;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lorg/jaudiotagger/tag/mp4/Mp4RatingValue;

    return-object v0
.end method


# virtual methods
.method public getDescription()Ljava/lang/String;
    .locals 1

    .line 42
    iget-object v0, p0, Lorg/jaudiotagger/tag/mp4/Mp4RatingValue;->description:Ljava/lang/String;

    return-object v0
.end method

.method public getId()I
    .locals 1

    .line 33
    iget v0, p0, Lorg/jaudiotagger/tag/mp4/Mp4RatingValue;->id:I

    return v0
.end method
