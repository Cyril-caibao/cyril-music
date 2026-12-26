.class public interface abstract Lorg/jaudiotagger/audio/mp4/Flatten$SampleProcessor;
.super Ljava/lang/Object;
.source "Flatten.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/jaudiotagger/audio/mp4/Flatten;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "SampleProcessor"
.end annotation


# virtual methods
.method public abstract processSample(Ljava/nio/ByteBuffer;DD)Ljava/nio/ByteBuffer;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method
