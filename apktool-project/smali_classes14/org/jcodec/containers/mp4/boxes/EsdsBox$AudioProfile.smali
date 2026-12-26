.class public final enum Lorg/jcodec/containers/mp4/boxes/EsdsBox$AudioProfile;
.super Ljava/lang/Enum;
.source "EsdsBox.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/jcodec/containers/mp4/boxes/EsdsBox;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "AudioProfile"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lorg/jcodec/containers/mp4/boxes/EsdsBox$AudioProfile;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lorg/jcodec/containers/mp4/boxes/EsdsBox$AudioProfile;

.field public static final enum CELP:Lorg/jcodec/containers/mp4/boxes/EsdsBox$AudioProfile;

.field public static final enum HILN:Lorg/jcodec/containers/mp4/boxes/EsdsBox$AudioProfile;

.field public static final enum HVXC:Lorg/jcodec/containers/mp4/boxes/EsdsBox$AudioProfile;

.field public static final enum LOW_COMPLEXITY:Lorg/jcodec/containers/mp4/boxes/EsdsBox$AudioProfile;

.field public static final enum MAIN:Lorg/jcodec/containers/mp4/boxes/EsdsBox$AudioProfile;

.field public static final enum MAIN_SYNTHESIS:Lorg/jcodec/containers/mp4/boxes/EsdsBox$AudioProfile;

.field public static final enum SCALEABLE:Lorg/jcodec/containers/mp4/boxes/EsdsBox$AudioProfile;

.field public static final enum TTSI:Lorg/jcodec/containers/mp4/boxes/EsdsBox$AudioProfile;

.field public static final enum TWIN_VQ:Lorg/jcodec/containers/mp4/boxes/EsdsBox$AudioProfile;

.field public static final enum T_F:Lorg/jcodec/containers/mp4/boxes/EsdsBox$AudioProfile;

.field public static final enum T_F_LC:Lorg/jcodec/containers/mp4/boxes/EsdsBox$AudioProfile;

.field public static final enum T_F_MAIN:Lorg/jcodec/containers/mp4/boxes/EsdsBox$AudioProfile;

.field public static final enum WAVETABLE:Lorg/jcodec/containers/mp4/boxes/EsdsBox$AudioProfile;


# instance fields
.field private description:Ljava/lang/String;

.field private id:I


# direct methods
.method static constructor <clinit>()V
    .locals 17

    .line 311
    new-instance v0, Lorg/jcodec/containers/mp4/boxes/EsdsBox$AudioProfile;

    const-string v1, "Main"

    const-string v2, "MAIN"

    const/4 v3, 0x0

    const/4 v4, 0x1

    invoke-direct {v0, v2, v3, v4, v1}, Lorg/jcodec/containers/mp4/boxes/EsdsBox$AudioProfile;-><init>(Ljava/lang/String;IILjava/lang/String;)V

    sput-object v0, Lorg/jcodec/containers/mp4/boxes/EsdsBox$AudioProfile;->MAIN:Lorg/jcodec/containers/mp4/boxes/EsdsBox$AudioProfile;

    .line 312
    new-instance v0, Lorg/jcodec/containers/mp4/boxes/EsdsBox$AudioProfile;

    const-string v1, "Low Complexity"

    const-string v2, "LOW_COMPLEXITY"

    const/4 v3, 0x2

    invoke-direct {v0, v2, v4, v3, v1}, Lorg/jcodec/containers/mp4/boxes/EsdsBox$AudioProfile;-><init>(Ljava/lang/String;IILjava/lang/String;)V

    sput-object v0, Lorg/jcodec/containers/mp4/boxes/EsdsBox$AudioProfile;->LOW_COMPLEXITY:Lorg/jcodec/containers/mp4/boxes/EsdsBox$AudioProfile;

    .line 313
    new-instance v0, Lorg/jcodec/containers/mp4/boxes/EsdsBox$AudioProfile;

    const-string v1, "Scaleable Sample rate"

    const-string v2, "SCALEABLE"

    const/4 v4, 0x3

    invoke-direct {v0, v2, v3, v4, v1}, Lorg/jcodec/containers/mp4/boxes/EsdsBox$AudioProfile;-><init>(Ljava/lang/String;IILjava/lang/String;)V

    sput-object v0, Lorg/jcodec/containers/mp4/boxes/EsdsBox$AudioProfile;->SCALEABLE:Lorg/jcodec/containers/mp4/boxes/EsdsBox$AudioProfile;

    .line 314
    new-instance v0, Lorg/jcodec/containers/mp4/boxes/EsdsBox$AudioProfile;

    const-string v1, "T/F"

    const-string v2, "T_F"

    const/4 v3, 0x4

    invoke-direct {v0, v2, v4, v3, v1}, Lorg/jcodec/containers/mp4/boxes/EsdsBox$AudioProfile;-><init>(Ljava/lang/String;IILjava/lang/String;)V

    sput-object v0, Lorg/jcodec/containers/mp4/boxes/EsdsBox$AudioProfile;->T_F:Lorg/jcodec/containers/mp4/boxes/EsdsBox$AudioProfile;

    .line 315
    new-instance v0, Lorg/jcodec/containers/mp4/boxes/EsdsBox$AudioProfile;

    const-string v1, "T/F Main"

    const-string v2, "T_F_MAIN"

    const/4 v4, 0x5

    invoke-direct {v0, v2, v3, v4, v1}, Lorg/jcodec/containers/mp4/boxes/EsdsBox$AudioProfile;-><init>(Ljava/lang/String;IILjava/lang/String;)V

    sput-object v0, Lorg/jcodec/containers/mp4/boxes/EsdsBox$AudioProfile;->T_F_MAIN:Lorg/jcodec/containers/mp4/boxes/EsdsBox$AudioProfile;

    .line 316
    new-instance v0, Lorg/jcodec/containers/mp4/boxes/EsdsBox$AudioProfile;

    const-string v1, "T/F LC"

    const-string v2, "T_F_LC"

    const/4 v3, 0x6

    invoke-direct {v0, v2, v4, v3, v1}, Lorg/jcodec/containers/mp4/boxes/EsdsBox$AudioProfile;-><init>(Ljava/lang/String;IILjava/lang/String;)V

    sput-object v0, Lorg/jcodec/containers/mp4/boxes/EsdsBox$AudioProfile;->T_F_LC:Lorg/jcodec/containers/mp4/boxes/EsdsBox$AudioProfile;

    .line 317
    new-instance v0, Lorg/jcodec/containers/mp4/boxes/EsdsBox$AudioProfile;

    const-string v1, "TWIN"

    const-string v2, "TWIN_VQ"

    const/4 v4, 0x7

    invoke-direct {v0, v2, v3, v4, v1}, Lorg/jcodec/containers/mp4/boxes/EsdsBox$AudioProfile;-><init>(Ljava/lang/String;IILjava/lang/String;)V

    sput-object v0, Lorg/jcodec/containers/mp4/boxes/EsdsBox$AudioProfile;->TWIN_VQ:Lorg/jcodec/containers/mp4/boxes/EsdsBox$AudioProfile;

    .line 318
    new-instance v0, Lorg/jcodec/containers/mp4/boxes/EsdsBox$AudioProfile;

    const-string v1, "CELP"

    const/16 v2, 0x8

    invoke-direct {v0, v1, v4, v2, v1}, Lorg/jcodec/containers/mp4/boxes/EsdsBox$AudioProfile;-><init>(Ljava/lang/String;IILjava/lang/String;)V

    sput-object v0, Lorg/jcodec/containers/mp4/boxes/EsdsBox$AudioProfile;->CELP:Lorg/jcodec/containers/mp4/boxes/EsdsBox$AudioProfile;

    .line 319
    new-instance v0, Lorg/jcodec/containers/mp4/boxes/EsdsBox$AudioProfile;

    const-string v1, "HVXC"

    const/16 v3, 0x9

    invoke-direct {v0, v1, v2, v3, v1}, Lorg/jcodec/containers/mp4/boxes/EsdsBox$AudioProfile;-><init>(Ljava/lang/String;IILjava/lang/String;)V

    sput-object v0, Lorg/jcodec/containers/mp4/boxes/EsdsBox$AudioProfile;->HVXC:Lorg/jcodec/containers/mp4/boxes/EsdsBox$AudioProfile;

    .line 320
    new-instance v0, Lorg/jcodec/containers/mp4/boxes/EsdsBox$AudioProfile;

    const-string v1, "HILN"

    const/16 v2, 0xa

    invoke-direct {v0, v1, v3, v2, v1}, Lorg/jcodec/containers/mp4/boxes/EsdsBox$AudioProfile;-><init>(Ljava/lang/String;IILjava/lang/String;)V

    sput-object v0, Lorg/jcodec/containers/mp4/boxes/EsdsBox$AudioProfile;->HILN:Lorg/jcodec/containers/mp4/boxes/EsdsBox$AudioProfile;

    .line 321
    new-instance v0, Lorg/jcodec/containers/mp4/boxes/EsdsBox$AudioProfile;

    const-string v1, "TTSI"

    const/16 v3, 0xb

    invoke-direct {v0, v1, v2, v3, v1}, Lorg/jcodec/containers/mp4/boxes/EsdsBox$AudioProfile;-><init>(Ljava/lang/String;IILjava/lang/String;)V

    sput-object v0, Lorg/jcodec/containers/mp4/boxes/EsdsBox$AudioProfile;->TTSI:Lorg/jcodec/containers/mp4/boxes/EsdsBox$AudioProfile;

    .line 322
    new-instance v0, Lorg/jcodec/containers/mp4/boxes/EsdsBox$AudioProfile;

    const-string v1, "MAIN_SYNTHESIS"

    const/16 v2, 0xc

    invoke-direct {v0, v1, v3, v2, v1}, Lorg/jcodec/containers/mp4/boxes/EsdsBox$AudioProfile;-><init>(Ljava/lang/String;IILjava/lang/String;)V

    sput-object v0, Lorg/jcodec/containers/mp4/boxes/EsdsBox$AudioProfile;->MAIN_SYNTHESIS:Lorg/jcodec/containers/mp4/boxes/EsdsBox$AudioProfile;

    .line 323
    new-instance v0, Lorg/jcodec/containers/mp4/boxes/EsdsBox$AudioProfile;

    const-string v1, "WAVETABLE"

    const/16 v3, 0xd

    invoke-direct {v0, v1, v2, v3, v1}, Lorg/jcodec/containers/mp4/boxes/EsdsBox$AudioProfile;-><init>(Ljava/lang/String;IILjava/lang/String;)V

    sput-object v0, Lorg/jcodec/containers/mp4/boxes/EsdsBox$AudioProfile;->WAVETABLE:Lorg/jcodec/containers/mp4/boxes/EsdsBox$AudioProfile;

    .line 309
    sget-object v4, Lorg/jcodec/containers/mp4/boxes/EsdsBox$AudioProfile;->MAIN:Lorg/jcodec/containers/mp4/boxes/EsdsBox$AudioProfile;

    sget-object v5, Lorg/jcodec/containers/mp4/boxes/EsdsBox$AudioProfile;->LOW_COMPLEXITY:Lorg/jcodec/containers/mp4/boxes/EsdsBox$AudioProfile;

    sget-object v6, Lorg/jcodec/containers/mp4/boxes/EsdsBox$AudioProfile;->SCALEABLE:Lorg/jcodec/containers/mp4/boxes/EsdsBox$AudioProfile;

    sget-object v7, Lorg/jcodec/containers/mp4/boxes/EsdsBox$AudioProfile;->T_F:Lorg/jcodec/containers/mp4/boxes/EsdsBox$AudioProfile;

    sget-object v8, Lorg/jcodec/containers/mp4/boxes/EsdsBox$AudioProfile;->T_F_MAIN:Lorg/jcodec/containers/mp4/boxes/EsdsBox$AudioProfile;

    sget-object v9, Lorg/jcodec/containers/mp4/boxes/EsdsBox$AudioProfile;->T_F_LC:Lorg/jcodec/containers/mp4/boxes/EsdsBox$AudioProfile;

    sget-object v10, Lorg/jcodec/containers/mp4/boxes/EsdsBox$AudioProfile;->TWIN_VQ:Lorg/jcodec/containers/mp4/boxes/EsdsBox$AudioProfile;

    sget-object v11, Lorg/jcodec/containers/mp4/boxes/EsdsBox$AudioProfile;->CELP:Lorg/jcodec/containers/mp4/boxes/EsdsBox$AudioProfile;

    sget-object v12, Lorg/jcodec/containers/mp4/boxes/EsdsBox$AudioProfile;->HVXC:Lorg/jcodec/containers/mp4/boxes/EsdsBox$AudioProfile;

    sget-object v13, Lorg/jcodec/containers/mp4/boxes/EsdsBox$AudioProfile;->HILN:Lorg/jcodec/containers/mp4/boxes/EsdsBox$AudioProfile;

    sget-object v14, Lorg/jcodec/containers/mp4/boxes/EsdsBox$AudioProfile;->TTSI:Lorg/jcodec/containers/mp4/boxes/EsdsBox$AudioProfile;

    sget-object v15, Lorg/jcodec/containers/mp4/boxes/EsdsBox$AudioProfile;->MAIN_SYNTHESIS:Lorg/jcodec/containers/mp4/boxes/EsdsBox$AudioProfile;

    sget-object v16, Lorg/jcodec/containers/mp4/boxes/EsdsBox$AudioProfile;->WAVETABLE:Lorg/jcodec/containers/mp4/boxes/EsdsBox$AudioProfile;

    filled-new-array/range {v4 .. v16}, [Lorg/jcodec/containers/mp4/boxes/EsdsBox$AudioProfile;

    move-result-object v0

    sput-object v0, Lorg/jcodec/containers/mp4/boxes/EsdsBox$AudioProfile;->$VALUES:[Lorg/jcodec/containers/mp4/boxes/EsdsBox$AudioProfile;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;IILjava/lang/String;)V
    .locals 0
    .param p3, "id"    # I
    .param p4, "description"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .line 333
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 334
    iput p3, p0, Lorg/jcodec/containers/mp4/boxes/EsdsBox$AudioProfile;->id:I

    .line 335
    iput-object p4, p0, Lorg/jcodec/containers/mp4/boxes/EsdsBox$AudioProfile;->description:Ljava/lang/String;

    .line 336
    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lorg/jcodec/containers/mp4/boxes/EsdsBox$AudioProfile;
    .locals 1
    .param p0, "name"    # Ljava/lang/String;

    .line 309
    const-class v0, Lorg/jcodec/containers/mp4/boxes/EsdsBox$AudioProfile;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lorg/jcodec/containers/mp4/boxes/EsdsBox$AudioProfile;

    return-object v0
.end method

.method public static values()[Lorg/jcodec/containers/mp4/boxes/EsdsBox$AudioProfile;
    .locals 1

    .line 309
    sget-object v0, Lorg/jcodec/containers/mp4/boxes/EsdsBox$AudioProfile;->$VALUES:[Lorg/jcodec/containers/mp4/boxes/EsdsBox$AudioProfile;

    invoke-virtual {v0}, [Lorg/jcodec/containers/mp4/boxes/EsdsBox$AudioProfile;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lorg/jcodec/containers/mp4/boxes/EsdsBox$AudioProfile;

    return-object v0
.end method


# virtual methods
.method public getDescription()Ljava/lang/String;
    .locals 1

    .line 345
    iget-object v0, p0, Lorg/jcodec/containers/mp4/boxes/EsdsBox$AudioProfile;->description:Ljava/lang/String;

    return-object v0
.end method

.method public getId()I
    .locals 1

    .line 340
    iget v0, p0, Lorg/jcodec/containers/mp4/boxes/EsdsBox$AudioProfile;->id:I

    return v0
.end method
