.class final Lorg/jaudiotagger/utils/DirectByteBufferUtils$OpenJdkReleaseStrategy;
.super Ljava/lang/Object;
.source "DirectByteBufferUtils.java"

# interfaces
.implements Lorg/jaudiotagger/utils/DirectByteBufferUtils$ReleaseStrategy;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/jaudiotagger/utils/DirectByteBufferUtils;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "OpenJdkReleaseStrategy"
.end annotation


# static fields
.field private static final INSTANCE:Lorg/jaudiotagger/utils/DirectByteBufferUtils$ReleaseStrategy;

.field private static final cleanMethod:Ljava/lang/reflect/Method;

.field private static final cleanerMethod:Ljava/lang/reflect/Method;

.field private static final viewedBufferMethod:Ljava/lang/reflect/Method;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 46
    new-instance v0, Lorg/jaudiotagger/utils/DirectByteBufferUtils$OpenJdkReleaseStrategy;

    invoke-direct {v0}, Lorg/jaudiotagger/utils/DirectByteBufferUtils$OpenJdkReleaseStrategy;-><init>()V

    sput-object v0, Lorg/jaudiotagger/utils/DirectByteBufferUtils$OpenJdkReleaseStrategy;->INSTANCE:Lorg/jaudiotagger/utils/DirectByteBufferUtils$ReleaseStrategy;

    .line 52
    const-string v0, "cleaner"

    const-string v1, "sun.nio.ch.DirectBuffer"

    invoke-static {v1, v0}, Lorg/jaudiotagger/utils/DirectByteBufferUtils;->access$000(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/reflect/Method;

    move-result-object v0

    sput-object v0, Lorg/jaudiotagger/utils/DirectByteBufferUtils$OpenJdkReleaseStrategy;->cleanerMethod:Ljava/lang/reflect/Method;

    .line 53
    const-string v0, "sun.misc.Cleaner"

    const-string v2, "clean"

    invoke-static {v0, v2}, Lorg/jaudiotagger/utils/DirectByteBufferUtils;->access$000(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/reflect/Method;

    move-result-object v0

    sput-object v0, Lorg/jaudiotagger/utils/DirectByteBufferUtils$OpenJdkReleaseStrategy;->cleanMethod:Ljava/lang/reflect/Method;

    .line 54
    const-string v0, "viewedBuffer"

    invoke-static {v1, v0}, Lorg/jaudiotagger/utils/DirectByteBufferUtils;->access$000(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/reflect/Method;

    move-result-object v0

    .line 55
    .local v0, "vbMethod":Ljava/lang/reflect/Method;
    if-nez v0, :cond_0

    .line 57
    const-string v2, "attachment"

    invoke-static {v1, v2}, Lorg/jaudiotagger/utils/DirectByteBufferUtils;->access$000(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/reflect/Method;

    move-result-object v0

    .line 59
    :cond_0
    sput-object v0, Lorg/jaudiotagger/utils/DirectByteBufferUtils$OpenJdkReleaseStrategy;->viewedBufferMethod:Ljava/lang/reflect/Method;

    .line 60
    .end local v0    # "vbMethod":Ljava/lang/reflect/Method;
    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 62
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 63
    return-void
.end method

.method static synthetic access$100()Lorg/jaudiotagger/utils/DirectByteBufferUtils$ReleaseStrategy;
    .locals 1

    .line 44
    sget-object v0, Lorg/jaudiotagger/utils/DirectByteBufferUtils$OpenJdkReleaseStrategy;->INSTANCE:Lorg/jaudiotagger/utils/DirectByteBufferUtils$ReleaseStrategy;

    return-object v0
.end method


# virtual methods
.method public release(Ljava/nio/Buffer;)V
    .locals 6
    .param p1, "bb"    # Ljava/nio/Buffer;

    .line 68
    :try_start_0
    sget-object v0, Lorg/jaudiotagger/utils/DirectByteBufferUtils$OpenJdkReleaseStrategy;->cleanerMethod:Ljava/lang/reflect/Method;

    const/4 v1, 0x0

    new-array v2, v1, [Ljava/lang/Object;

    invoke-virtual {v0, p1, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 69
    .local v0, "cleaner":Ljava/lang/Object;
    if-eqz v0, :cond_0

    .line 70
    sget-object v2, Lorg/jaudiotagger/utils/DirectByteBufferUtils$OpenJdkReleaseStrategy;->cleanMethod:Ljava/lang/reflect/Method;

    new-array v1, v1, [Ljava/lang/Object;

    invoke-virtual {v2, v0, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    .line 72
    :cond_0
    sget-object v2, Lorg/jaudiotagger/utils/DirectByteBufferUtils$OpenJdkReleaseStrategy;->viewedBufferMethod:Ljava/lang/reflect/Method;

    new-array v1, v1, [Ljava/lang/Object;

    invoke-virtual {v2, p1, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 73
    .local v1, "viewedBuffer":Ljava/lang/Object;
    if-eqz v1, :cond_1

    .line 74
    move-object v2, v1

    check-cast v2, Ljava/nio/Buffer;

    invoke-virtual {p0, v2}, Lorg/jaudiotagger/utils/DirectByteBufferUtils$OpenJdkReleaseStrategy;->release(Ljava/nio/Buffer;)V

    goto :goto_0

    .line 76
    :cond_1
    sget-object v2, Lorg/jaudiotagger/utils/DirectByteBufferUtils;->LOGGER:Ljava/util/logging/Logger;

    sget-object v3, Ljava/util/logging/Level;->WARNING:Ljava/util/logging/Level;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Can\'t release direct buffer as neither cleaner nor viewedBuffer were available on:"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Ljava/util/logging/Logger;->log(Ljava/util/logging/Level;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/IllegalAccessException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/reflect/InvocationTargetException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 81
    .end local v0    # "cleaner":Ljava/lang/Object;
    .end local v1    # "viewedBuffer":Ljava/lang/Object;
    :catch_0
    move-exception v0

    .line 82
    .local v0, "e":Ljava/lang/reflect/InvocationTargetException;
    sget-object v1, Lorg/jaudiotagger/utils/DirectByteBufferUtils;->LOGGER:Ljava/util/logging/Logger;

    sget-object v2, Ljava/util/logging/Level;->WARNING:Ljava/util/logging/Level;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Failed to release: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3, v0}, Ljava/util/logging/Logger;->log(Ljava/util/logging/Level;Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_1

    .line 79
    .end local v0    # "e":Ljava/lang/reflect/InvocationTargetException;
    :catch_1
    move-exception v0

    .line 80
    .local v0, "e":Ljava/lang/IllegalAccessException;
    sget-object v1, Lorg/jaudiotagger/utils/DirectByteBufferUtils;->LOGGER:Ljava/util/logging/Logger;

    sget-object v2, Ljava/util/logging/Level;->WARNING:Ljava/util/logging/Level;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Authorisation failed to invoke release on: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3, v0}, Ljava/util/logging/Logger;->log(Ljava/util/logging/Level;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 83
    .end local v0    # "e":Ljava/lang/IllegalAccessException;
    :goto_0
    nop

    .line 84
    :goto_1
    return-void
.end method
