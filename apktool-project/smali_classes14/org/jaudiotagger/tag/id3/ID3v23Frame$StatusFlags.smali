.class Lorg/jaudiotagger/tag/id3/ID3v23Frame$StatusFlags;
.super Lorg/jaudiotagger/tag/id3/AbstractID3v2Frame$StatusFlags;
.source "ID3v23Frame.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/jaudiotagger/tag/id3/ID3v23Frame;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "StatusFlags"
.end annotation


# static fields
.field public static final MASK_FILE_ALTER_PRESERVATION:I = 0x40

.field public static final MASK_READ_ONLY:I = 0x20

.field public static final MASK_TAG_ALTER_PRESERVATION:I = 0x80

.field public static final TYPE_FILEALTERPRESERVATION:Ljava/lang/String; = "typeFileAlterPreservation"

.field public static final TYPE_READONLY:Ljava/lang/String; = "typeReadOnly"

.field public static final TYPE_TAGALTERPRESERVATION:Ljava/lang/String; = "typeTagAlterPreservation"


# instance fields
.field final synthetic this$0:Lorg/jaudiotagger/tag/id3/ID3v23Frame;


# direct methods
.method public constructor <init>(Lorg/jaudiotagger/tag/id3/ID3v23Frame;)V
    .locals 1
    .param p1, "this$0"    # Lorg/jaudiotagger/tag/id3/ID3v23Frame;

    .line 538
    iput-object p1, p0, Lorg/jaudiotagger/tag/id3/ID3v23Frame$StatusFlags;->this$0:Lorg/jaudiotagger/tag/id3/ID3v23Frame;

    invoke-direct {p0, p1}, Lorg/jaudiotagger/tag/id3/AbstractID3v2Frame$StatusFlags;-><init>(Lorg/jaudiotagger/tag/id3/AbstractID3v2Frame;)V

    .line 539
    const/4 v0, 0x0

    iput-byte v0, p0, Lorg/jaudiotagger/tag/id3/ID3v23Frame$StatusFlags;->originalFlags:B

    .line 540
    iput-byte v0, p0, Lorg/jaudiotagger/tag/id3/ID3v23Frame$StatusFlags;->writeFlags:B

    .line 541
    return-void
.end method

.method constructor <init>(Lorg/jaudiotagger/tag/id3/ID3v23Frame;B)V
    .locals 0
    .param p1, "this$0"    # Lorg/jaudiotagger/tag/id3/ID3v23Frame;
    .param p2, "flags"    # B

    .line 543
    iput-object p1, p0, Lorg/jaudiotagger/tag/id3/ID3v23Frame$StatusFlags;->this$0:Lorg/jaudiotagger/tag/id3/ID3v23Frame;

    invoke-direct {p0, p1}, Lorg/jaudiotagger/tag/id3/AbstractID3v2Frame$StatusFlags;-><init>(Lorg/jaudiotagger/tag/id3/AbstractID3v2Frame;)V

    .line 544
    iput-byte p2, p0, Lorg/jaudiotagger/tag/id3/ID3v23Frame$StatusFlags;->originalFlags:B

    .line 545
    iput-byte p2, p0, Lorg/jaudiotagger/tag/id3/ID3v23Frame$StatusFlags;->writeFlags:B

    .line 546
    invoke-virtual {p0}, Lorg/jaudiotagger/tag/id3/ID3v23Frame$StatusFlags;->modifyFlags()V

    .line 547
    return-void
.end method

.method constructor <init>(Lorg/jaudiotagger/tag/id3/ID3v23Frame;Lorg/jaudiotagger/tag/id3/ID3v24Frame$StatusFlags;)V
    .locals 1
    .param p1, "this$0"    # Lorg/jaudiotagger/tag/id3/ID3v23Frame;
    .param p2, "statusFlags"    # Lorg/jaudiotagger/tag/id3/ID3v24Frame$StatusFlags;

    .line 555
    iput-object p1, p0, Lorg/jaudiotagger/tag/id3/ID3v23Frame$StatusFlags;->this$0:Lorg/jaudiotagger/tag/id3/ID3v23Frame;

    invoke-direct {p0, p1}, Lorg/jaudiotagger/tag/id3/AbstractID3v2Frame$StatusFlags;-><init>(Lorg/jaudiotagger/tag/id3/AbstractID3v2Frame;)V

    .line 556
    invoke-virtual {p2}, Lorg/jaudiotagger/tag/id3/ID3v24Frame$StatusFlags;->getOriginalFlags()B

    move-result v0

    invoke-direct {p0, v0}, Lorg/jaudiotagger/tag/id3/ID3v23Frame$StatusFlags;->convertV4ToV3Flags(B)B

    move-result v0

    iput-byte v0, p0, Lorg/jaudiotagger/tag/id3/ID3v23Frame$StatusFlags;->originalFlags:B

    .line 557
    iget-byte v0, p0, Lorg/jaudiotagger/tag/id3/ID3v23Frame$StatusFlags;->originalFlags:B

    iput-byte v0, p0, Lorg/jaudiotagger/tag/id3/ID3v23Frame$StatusFlags;->writeFlags:B

    .line 558
    invoke-virtual {p0}, Lorg/jaudiotagger/tag/id3/ID3v23Frame$StatusFlags;->modifyFlags()V

    .line 559
    return-void
.end method

.method private convertV4ToV3Flags(B)B
    .locals 2
    .param p1, "v4Flag"    # B

    .line 562
    const/4 v0, 0x0

    .line 563
    .local v0, "v3Flag":B
    and-int/lit8 v1, p1, 0x20

    if-eqz v1, :cond_0

    .line 564
    or-int/lit8 v1, v0, 0x40

    int-to-byte v0, v1

    .line 566
    :cond_0
    and-int/lit8 v1, p1, 0x40

    if-eqz v1, :cond_1

    .line 567
    or-int/lit8 v1, v0, -0x80

    int-to-byte v0, v1

    .line 569
    :cond_1
    return v0
.end method


# virtual methods
.method public createStructure()V
    .locals 4

    .line 584
    invoke-static {}, Lorg/jaudiotagger/audio/mp3/MP3File;->getStructureFormatter()Lorg/jaudiotagger/logging/AbstractTagDisplayFormatter;

    move-result-object v0

    const-string v1, ""

    const-string v2, "statusFlags"

    invoke-virtual {v0, v2, v1}, Lorg/jaudiotagger/logging/AbstractTagDisplayFormatter;->openHeadingElement(Ljava/lang/String;Ljava/lang/String;)V

    .line 585
    invoke-static {}, Lorg/jaudiotagger/audio/mp3/MP3File;->getStructureFormatter()Lorg/jaudiotagger/logging/AbstractTagDisplayFormatter;

    move-result-object v0

    iget-byte v1, p0, Lorg/jaudiotagger/tag/id3/ID3v23Frame$StatusFlags;->originalFlags:B

    and-int/lit16 v1, v1, 0x80

    const-string v3, "typeTagAlterPreservation"

    invoke-virtual {v0, v3, v1}, Lorg/jaudiotagger/logging/AbstractTagDisplayFormatter;->addElement(Ljava/lang/String;I)V

    .line 586
    invoke-static {}, Lorg/jaudiotagger/audio/mp3/MP3File;->getStructureFormatter()Lorg/jaudiotagger/logging/AbstractTagDisplayFormatter;

    move-result-object v0

    iget-byte v1, p0, Lorg/jaudiotagger/tag/id3/ID3v23Frame$StatusFlags;->originalFlags:B

    and-int/lit8 v1, v1, 0x40

    const-string v3, "typeFileAlterPreservation"

    invoke-virtual {v0, v3, v1}, Lorg/jaudiotagger/logging/AbstractTagDisplayFormatter;->addElement(Ljava/lang/String;I)V

    .line 587
    invoke-static {}, Lorg/jaudiotagger/audio/mp3/MP3File;->getStructureFormatter()Lorg/jaudiotagger/logging/AbstractTagDisplayFormatter;

    move-result-object v0

    iget-byte v1, p0, Lorg/jaudiotagger/tag/id3/ID3v23Frame$StatusFlags;->originalFlags:B

    and-int/lit8 v1, v1, 0x20

    const-string v3, "typeReadOnly"

    invoke-virtual {v0, v3, v1}, Lorg/jaudiotagger/logging/AbstractTagDisplayFormatter;->addElement(Ljava/lang/String;I)V

    .line 588
    invoke-static {}, Lorg/jaudiotagger/audio/mp3/MP3File;->getStructureFormatter()Lorg/jaudiotagger/logging/AbstractTagDisplayFormatter;

    move-result-object v0

    invoke-virtual {v0, v2}, Lorg/jaudiotagger/logging/AbstractTagDisplayFormatter;->closeHeadingElement(Ljava/lang/String;)V

    .line 589
    return-void
.end method

.method protected modifyFlags()V
    .locals 2

    .line 573
    iget-object v0, p0, Lorg/jaudiotagger/tag/id3/ID3v23Frame$StatusFlags;->this$0:Lorg/jaudiotagger/tag/id3/ID3v23Frame;

    invoke-virtual {v0}, Lorg/jaudiotagger/tag/id3/ID3v23Frame;->getIdentifier()Ljava/lang/String;

    move-result-object v0

    .line 574
    .local v0, "str":Ljava/lang/String;
    invoke-static {}, Lorg/jaudiotagger/tag/id3/ID3v23Frames;->getInstanceOf()Lorg/jaudiotagger/tag/id3/ID3v23Frames;

    move-result-object v1

    invoke-virtual {v1, v0}, Lorg/jaudiotagger/tag/id3/ID3v23Frames;->isDiscardIfFileAltered(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 575
    iget-byte v1, p0, Lorg/jaudiotagger/tag/id3/ID3v23Frame$StatusFlags;->writeFlags:B

    or-int/lit8 v1, v1, 0x40

    int-to-byte v1, v1

    iput-byte v1, p0, Lorg/jaudiotagger/tag/id3/ID3v23Frame$StatusFlags;->writeFlags:B

    .line 576
    iget-byte v1, p0, Lorg/jaudiotagger/tag/id3/ID3v23Frame$StatusFlags;->writeFlags:B

    and-int/lit8 v1, v1, 0x7f

    int-to-byte v1, v1

    iput-byte v1, p0, Lorg/jaudiotagger/tag/id3/ID3v23Frame$StatusFlags;->writeFlags:B

    goto :goto_0

    .line 578
    :cond_0
    iget-byte v1, p0, Lorg/jaudiotagger/tag/id3/ID3v23Frame$StatusFlags;->writeFlags:B

    and-int/lit8 v1, v1, -0x41

    int-to-byte v1, v1

    iput-byte v1, p0, Lorg/jaudiotagger/tag/id3/ID3v23Frame$StatusFlags;->writeFlags:B

    .line 579
    iget-byte v1, p0, Lorg/jaudiotagger/tag/id3/ID3v23Frame$StatusFlags;->writeFlags:B

    and-int/lit8 v1, v1, 0x7f

    int-to-byte v1, v1

    iput-byte v1, p0, Lorg/jaudiotagger/tag/id3/ID3v23Frame$StatusFlags;->writeFlags:B

    .line 581
    :goto_0
    return-void
.end method
