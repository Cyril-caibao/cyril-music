.class public final Lcom/cyril/codec/HiFi$Result;
.super Ljava/lang/Object;
.source "HiFi.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/cyril/codec/HiFi;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Result"
.end annotation


# instance fields
.field public channels:I

.field public cyr:[B

.field public mode:Ljava/lang/String;

.field public rate:I

.field public seconds:D

.field public source:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 38
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
