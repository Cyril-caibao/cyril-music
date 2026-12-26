.class Lorg/jaudiotagger/tag/id3/AbstractID3v2Frame$EncodingFlags;
.super Ljava/lang/Object;
.source "AbstractID3v2Frame.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/jaudiotagger/tag/id3/AbstractID3v2Frame;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "EncodingFlags"
.end annotation


# static fields
.field protected static final TYPE_FLAGS:Ljava/lang/String; = "encodingFlags"


# instance fields
.field protected flags:B

.field final synthetic this$0:Lorg/jaudiotagger/tag/id3/AbstractID3v2Frame;


# direct methods
.method protected constructor <init>(Lorg/jaudiotagger/tag/id3/AbstractID3v2Frame;)V
    .locals 0
    .param p1, "this$0"    # Lorg/jaudiotagger/tag/id3/AbstractID3v2Frame;

    .line 472
    iput-object p1, p0, Lorg/jaudiotagger/tag/id3/AbstractID3v2Frame$EncodingFlags;->this$0:Lorg/jaudiotagger/tag/id3/AbstractID3v2Frame;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 473
    invoke-virtual {p0}, Lorg/jaudiotagger/tag/id3/AbstractID3v2Frame$EncodingFlags;->resetFlags()V

    .line 474
    return-void
.end method

.method protected constructor <init>(Lorg/jaudiotagger/tag/id3/AbstractID3v2Frame;B)V
    .locals 0
    .param p1, "this$0"    # Lorg/jaudiotagger/tag/id3/AbstractID3v2Frame;
    .param p2, "flags"    # B

    .line 476
    iput-object p1, p0, Lorg/jaudiotagger/tag/id3/AbstractID3v2Frame$EncodingFlags;->this$0:Lorg/jaudiotagger/tag/id3/AbstractID3v2Frame;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 477
    invoke-virtual {p0, p2}, Lorg/jaudiotagger/tag/id3/AbstractID3v2Frame$EncodingFlags;->setFlags(B)V

    .line 478
    return-void
.end method


# virtual methods
.method public createStructure()V
    .locals 0

    .line 493
    return-void
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 5
    .param p1, "obj"    # Ljava/lang/Object;

    .line 496
    if-ne p0, p1, :cond_0

    const/4 v0, 0x1

    return v0

    .line 498
    :cond_0
    instance-of v0, p1, Lorg/jaudiotagger/tag/id3/AbstractID3v2Frame$EncodingFlags;

    if-nez v0, :cond_1

    .line 499
    const/4 v0, 0x0

    return v0

    .line 501
    :cond_1
    move-object v0, p1

    check-cast v0, Lorg/jaudiotagger/tag/id3/AbstractID3v2Frame$EncodingFlags;

    .line 504
    .local v0, "that":Lorg/jaudiotagger/tag/id3/AbstractID3v2Frame$EncodingFlags;
    invoke-virtual {p0}, Lorg/jaudiotagger/tag/id3/AbstractID3v2Frame$EncodingFlags;->getFlags()B

    move-result v1

    int-to-long v1, v1

    invoke-virtual {v0}, Lorg/jaudiotagger/tag/id3/AbstractID3v2Frame$EncodingFlags;->getFlags()B

    move-result v3

    int-to-long v3, v3

    invoke-static {v1, v2, v3, v4}, Lorg/jaudiotagger/utils/EqualsUtil;->areEqual(JJ)Z

    move-result v1

    return v1
.end method

.method public getFlags()B
    .locals 1

    .line 481
    iget-byte v0, p0, Lorg/jaudiotagger/tag/id3/AbstractID3v2Frame$EncodingFlags;->flags:B

    return v0
.end method

.method public resetFlags()V
    .locals 1

    .line 489
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lorg/jaudiotagger/tag/id3/AbstractID3v2Frame$EncodingFlags;->setFlags(B)V

    .line 490
    return-void
.end method

.method public setFlags(B)V
    .locals 0
    .param p1, "flags"    # B

    .line 485
    iput-byte p1, p0, Lorg/jaudiotagger/tag/id3/AbstractID3v2Frame$EncodingFlags;->flags:B

    .line 486
    return-void
.end method
