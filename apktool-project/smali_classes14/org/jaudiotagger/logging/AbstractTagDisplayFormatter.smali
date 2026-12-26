.class public abstract Lorg/jaudiotagger/logging/AbstractTagDisplayFormatter;
.super Ljava/lang/Object;
.source "AbstractTagDisplayFormatter.java"


# static fields
.field private static hexBinaryMap:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field protected level:I


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 36
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lorg/jaudiotagger/logging/AbstractTagDisplayFormatter;->hexBinaryMap:Ljava/util/HashMap;

    .line 83
    sget-object v0, Lorg/jaudiotagger/logging/AbstractTagDisplayFormatter;->hexBinaryMap:Ljava/util/HashMap;

    const-string v1, "0"

    const-string v2, "0000"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 84
    sget-object v0, Lorg/jaudiotagger/logging/AbstractTagDisplayFormatter;->hexBinaryMap:Ljava/util/HashMap;

    const-string v1, "1"

    const-string v2, "0001"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 85
    sget-object v0, Lorg/jaudiotagger/logging/AbstractTagDisplayFormatter;->hexBinaryMap:Ljava/util/HashMap;

    const-string v1, "2"

    const-string v2, "0010"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 86
    sget-object v0, Lorg/jaudiotagger/logging/AbstractTagDisplayFormatter;->hexBinaryMap:Ljava/util/HashMap;

    const-string v1, "3"

    const-string v2, "0011"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 87
    sget-object v0, Lorg/jaudiotagger/logging/AbstractTagDisplayFormatter;->hexBinaryMap:Ljava/util/HashMap;

    const-string v1, "4"

    const-string v2, "0100"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 88
    sget-object v0, Lorg/jaudiotagger/logging/AbstractTagDisplayFormatter;->hexBinaryMap:Ljava/util/HashMap;

    const-string v1, "5"

    const-string v2, "0101"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 89
    sget-object v0, Lorg/jaudiotagger/logging/AbstractTagDisplayFormatter;->hexBinaryMap:Ljava/util/HashMap;

    const-string v1, "6"

    const-string v2, "0110"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 90
    sget-object v0, Lorg/jaudiotagger/logging/AbstractTagDisplayFormatter;->hexBinaryMap:Ljava/util/HashMap;

    const-string v1, "7"

    const-string v2, "0111"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 91
    sget-object v0, Lorg/jaudiotagger/logging/AbstractTagDisplayFormatter;->hexBinaryMap:Ljava/util/HashMap;

    const-string v1, "8"

    const-string v2, "1000"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 92
    sget-object v0, Lorg/jaudiotagger/logging/AbstractTagDisplayFormatter;->hexBinaryMap:Ljava/util/HashMap;

    const-string v1, "9"

    const-string v2, "1001"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 93
    sget-object v0, Lorg/jaudiotagger/logging/AbstractTagDisplayFormatter;->hexBinaryMap:Ljava/util/HashMap;

    const-string v1, "a"

    const-string v2, "1010"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 94
    sget-object v0, Lorg/jaudiotagger/logging/AbstractTagDisplayFormatter;->hexBinaryMap:Ljava/util/HashMap;

    const-string v1, "b"

    const-string v2, "1011"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 95
    sget-object v0, Lorg/jaudiotagger/logging/AbstractTagDisplayFormatter;->hexBinaryMap:Ljava/util/HashMap;

    const-string v1, "c"

    const-string v2, "1100"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 96
    sget-object v0, Lorg/jaudiotagger/logging/AbstractTagDisplayFormatter;->hexBinaryMap:Ljava/util/HashMap;

    const-string v1, "d"

    const-string v2, "1101"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 97
    sget-object v0, Lorg/jaudiotagger/logging/AbstractTagDisplayFormatter;->hexBinaryMap:Ljava/util/HashMap;

    const-string v1, "e"

    const-string v2, "1110"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 98
    sget-object v0, Lorg/jaudiotagger/logging/AbstractTagDisplayFormatter;->hexBinaryMap:Ljava/util/HashMap;

    const-string v1, "f"

    const-string v2, "1111"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 99
    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 33
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static displayAsBinary(B)Ljava/lang/String;
    .locals 7
    .param p0, "buffer"    # B

    .line 62
    invoke-static {p0}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v0

    .line 63
    .local v0, "hexValue":Ljava/lang/String;
    const-string v1, ""

    .line 64
    .local v1, "char1":Ljava/lang/String;
    const-string v2, ""

    .line 66
    .local v2, "char2":Ljava/lang/String;
    :try_start_0
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v3

    const/16 v4, 0x8

    if-ne v3, v4, :cond_0

    .line 67
    const/4 v3, 0x6

    const/4 v5, 0x7

    invoke-virtual {v0, v3, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    move-object v1, v3

    .line 68
    invoke-virtual {v0, v5, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    move-object v2, v3

    goto :goto_0

    .line 69
    :cond_0
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v3

    const/4 v4, 0x0

    const/4 v5, 0x2

    const/4 v6, 0x1

    if-ne v3, v5, :cond_1

    .line 70
    invoke-virtual {v0, v4, v6}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    move-object v1, v3

    .line 71
    invoke-virtual {v0, v6, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    move-object v2, v3

    goto :goto_0

    .line 72
    :cond_1
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v3

    if-ne v3, v6, :cond_2

    .line 73
    const-string v3, "0"

    move-object v1, v3

    .line 74
    invoke-virtual {v0, v4, v6}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3
    :try_end_0
    .catch Ljava/lang/StringIndexOutOfBoundsException; {:try_start_0 .. :try_end_0} :catch_0

    move-object v2, v3

    .line 78
    :cond_2
    :goto_0
    nop

    .line 79
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v4, Lorg/jaudiotagger/logging/AbstractTagDisplayFormatter;->hexBinaryMap:Ljava/util/HashMap;

    invoke-virtual {v4, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    sget-object v4, Lorg/jaudiotagger/logging/AbstractTagDisplayFormatter;->hexBinaryMap:Ljava/util/HashMap;

    invoke-virtual {v4, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    return-object v3

    .line 76
    :catch_0
    move-exception v3

    .line 77
    .local v3, "se":Ljava/lang/StringIndexOutOfBoundsException;
    const-string v4, ""

    return-object v4
.end method


# virtual methods
.method public abstract addElement(Ljava/lang/String;I)V
.end method

.method public abstract addElement(Ljava/lang/String;Ljava/lang/String;)V
.end method

.method public abstract addElement(Ljava/lang/String;Z)V
.end method

.method public abstract closeHeadingElement(Ljava/lang/String;)V
.end method

.method public abstract openHeadingElement(Ljava/lang/String;I)V
.end method

.method public abstract openHeadingElement(Ljava/lang/String;Ljava/lang/String;)V
.end method

.method public abstract openHeadingElement(Ljava/lang/String;Z)V
.end method

.method public abstract toString()Ljava/lang/String;
.end method
