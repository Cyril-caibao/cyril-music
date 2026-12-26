.class Lorg/jaudiotagger/audio/wav/WavTagWriter$InfoFieldWriterOrderComparator;
.super Ljava/lang/Object;
.source "WavTagWriter.java"

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/jaudiotagger/audio/wav/WavTagWriter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "InfoFieldWriterOrderComparator"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Comparator<",
        "Lorg/jaudiotagger/tag/TagField;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lorg/jaudiotagger/audio/wav/WavTagWriter;


# direct methods
.method constructor <init>(Lorg/jaudiotagger/audio/wav/WavTagWriter;)V
    .locals 0
    .param p1, "this$0"    # Lorg/jaudiotagger/audio/wav/WavTagWriter;

    .line 404
    iput-object p1, p0, Lorg/jaudiotagger/audio/wav/WavTagWriter$InfoFieldWriterOrderComparator;->this$0:Lorg/jaudiotagger/audio/wav/WavTagWriter;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 0

    .line 404
    check-cast p1, Lorg/jaudiotagger/tag/TagField;

    check-cast p2, Lorg/jaudiotagger/tag/TagField;

    invoke-virtual {p0, p1, p2}, Lorg/jaudiotagger/audio/wav/WavTagWriter$InfoFieldWriterOrderComparator;->compare(Lorg/jaudiotagger/tag/TagField;Lorg/jaudiotagger/tag/TagField;)I

    move-result p1

    return p1
.end method

.method public compare(Lorg/jaudiotagger/tag/TagField;Lorg/jaudiotagger/tag/TagField;)I
    .locals 5
    .param p1, "field1"    # Lorg/jaudiotagger/tag/TagField;
    .param p2, "field2"    # Lorg/jaudiotagger/tag/TagField;

    .line 406
    invoke-interface {p1}, Lorg/jaudiotagger/tag/TagField;->getId()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lorg/jaudiotagger/tag/FieldKey;->valueOf(Ljava/lang/String;)Lorg/jaudiotagger/tag/FieldKey;

    move-result-object v0

    invoke-static {v0}, Lorg/jaudiotagger/audio/wav/chunk/WavInfoIdentifier;->getByByFieldKey(Lorg/jaudiotagger/tag/FieldKey;)Lorg/jaudiotagger/audio/wav/chunk/WavInfoIdentifier;

    move-result-object v0

    .line 407
    .local v0, "code1":Lorg/jaudiotagger/audio/wav/chunk/WavInfoIdentifier;
    invoke-interface {p2}, Lorg/jaudiotagger/tag/TagField;->getId()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lorg/jaudiotagger/tag/FieldKey;->valueOf(Ljava/lang/String;)Lorg/jaudiotagger/tag/FieldKey;

    move-result-object v1

    invoke-static {v1}, Lorg/jaudiotagger/audio/wav/chunk/WavInfoIdentifier;->getByByFieldKey(Lorg/jaudiotagger/tag/FieldKey;)Lorg/jaudiotagger/audio/wav/chunk/WavInfoIdentifier;

    move-result-object v1

    .line 408
    .local v1, "code2":Lorg/jaudiotagger/audio/wav/chunk/WavInfoIdentifier;
    const v2, 0x7fffffff

    .line 409
    .local v2, "order1":I
    const v3, 0x7fffffff

    .line 410
    .local v3, "order2":I
    if-eqz v0, :cond_0

    .line 411
    invoke-virtual {v0}, Lorg/jaudiotagger/audio/wav/chunk/WavInfoIdentifier;->getPreferredWriteOrder()I

    move-result v2

    .line 413
    :cond_0
    if-eqz v1, :cond_1

    .line 414
    invoke-virtual {v1}, Lorg/jaudiotagger/audio/wav/chunk/WavInfoIdentifier;->getPreferredWriteOrder()I

    move-result v3

    .line 416
    :cond_1
    sub-int v4, v2, v3

    return v4
.end method
