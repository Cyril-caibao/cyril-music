.class final Lcom/multitrack/app/audio/AudioBufferStore$Entry;
.super Ljava/lang/Object;
.source "AudioBufferStore.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/multitrack/app/audio/AudioBufferStore;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Entry"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0018\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\n\u0008\u0002\u0018\u00002\u00020\u0001B\u0017\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0008\u0008\u0002\u0010\u0004\u001a\u00020\u0005\u00a2\u0006\u0002\u0010\u0006R\u001a\u0010\u0002\u001a\u00020\u0003X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0007\u0010\u0008\"\u0004\u0008\t\u0010\nR\u001a\u0010\u0004\u001a\u00020\u0005X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u000b\u0010\u000c\"\u0004\u0008\r\u0010\u000e\u00a8\u0006\u000f"
    }
    d2 = {
        "Lcom/multitrack/app/audio/AudioBufferStore$Entry;",
        "",
        "buf",
        "Lcom/multitrack/app/audio/PcmBuffer;",
        "refs",
        "",
        "(Lcom/multitrack/app/audio/PcmBuffer;I)V",
        "getBuf",
        "()Lcom/multitrack/app/audio/PcmBuffer;",
        "setBuf",
        "(Lcom/multitrack/app/audio/PcmBuffer;)V",
        "getRefs",
        "()I",
        "setRefs",
        "(I)V",
        "app_debug"
    }
    k = 0x1
    mv = {
        0x1,
        0x9,
        0x0
    }
    xi = 0x30
.end annotation


# instance fields
.field private buf:Lcom/multitrack/app/audio/PcmBuffer;

.field private refs:I


# direct methods
.method public constructor <init>(Lcom/multitrack/app/audio/PcmBuffer;I)V
    .locals 1
    .param p1, "buf"    # Lcom/multitrack/app/audio/PcmBuffer;
    .param p2, "refs"    # I

    const-string v0, "buf"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 23
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/multitrack/app/audio/AudioBufferStore$Entry;->buf:Lcom/multitrack/app/audio/PcmBuffer;

    iput p2, p0, Lcom/multitrack/app/audio/AudioBufferStore$Entry;->refs:I

    return-void
.end method

.method public synthetic constructor <init>(Lcom/multitrack/app/audio/PcmBuffer;IILkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 0

    .line 23
    and-int/lit8 p3, p3, 0x2

    if-eqz p3, :cond_0

    const/4 p2, 0x0

    :cond_0
    invoke-direct {p0, p1, p2}, Lcom/multitrack/app/audio/AudioBufferStore$Entry;-><init>(Lcom/multitrack/app/audio/PcmBuffer;I)V

    return-void
.end method


# virtual methods
.method public final getBuf()Lcom/multitrack/app/audio/PcmBuffer;
    .locals 1

    .line 23
    iget-object v0, p0, Lcom/multitrack/app/audio/AudioBufferStore$Entry;->buf:Lcom/multitrack/app/audio/PcmBuffer;

    return-object v0
.end method

.method public final getRefs()I
    .locals 1

    .line 23
    iget v0, p0, Lcom/multitrack/app/audio/AudioBufferStore$Entry;->refs:I

    return v0
.end method

.method public final setBuf(Lcom/multitrack/app/audio/PcmBuffer;)V
    .locals 1
    .param p1, "<set-?>"    # Lcom/multitrack/app/audio/PcmBuffer;

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 23
    iput-object p1, p0, Lcom/multitrack/app/audio/AudioBufferStore$Entry;->buf:Lcom/multitrack/app/audio/PcmBuffer;

    return-void
.end method

.method public final setRefs(I)V
    .locals 0
    .param p1, "<set-?>"    # I

    .line 23
    iput p1, p0, Lcom/multitrack/app/audio/AudioBufferStore$Entry;->refs:I

    return-void
.end method
