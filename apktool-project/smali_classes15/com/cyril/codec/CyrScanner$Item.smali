.class public final Lcom/cyril/codec/CyrScanner$Item;
.super Ljava/lang/Object;
.source "CyrScanner.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/cyril/codec/CyrScanner;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Item"
.end annotation


# instance fields
.field public final modified:J

.field public final name:Ljava/lang/String;

.field public final size:J

.field public final uri:Landroid/net/Uri;


# direct methods
.method public constructor <init>(Landroid/net/Uri;Ljava/lang/String;JJ)V
    .locals 0

    .line 28
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 29
    iput-object p1, p0, Lcom/cyril/codec/CyrScanner$Item;->uri:Landroid/net/Uri;

    .line 30
    iput-object p2, p0, Lcom/cyril/codec/CyrScanner$Item;->name:Ljava/lang/String;

    .line 31
    iput-wide p3, p0, Lcom/cyril/codec/CyrScanner$Item;->size:J

    .line 32
    iput-wide p5, p0, Lcom/cyril/codec/CyrScanner$Item;->modified:J

    .line 33
    return-void
.end method


# virtual methods
.method public sub()Ljava/lang/String;
    .locals 3

    .line 36
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-wide v1, p0, Lcom/cyril/codec/CyrScanner$Item;->size:J

    invoke-static {v1, v2}, Lcom/cyril/codec/CyrScanner;->human(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "  \u00b7  "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/cyril/codec/CyrScanner$Item;->name:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
