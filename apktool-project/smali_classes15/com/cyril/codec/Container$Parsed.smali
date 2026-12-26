.class public final Lcom/cyril/codec/Container$Parsed;
.super Ljava/lang/Object;
.source "Container.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/cyril/codec/Container;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Parsed"
.end annotation


# instance fields
.field public header:Lcom/cyril/codec/Container$Header;

.field public payload:[B

.field public raw:[B


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 31
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
