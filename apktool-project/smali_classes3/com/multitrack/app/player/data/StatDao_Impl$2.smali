.class Lcom/multitrack/app/player/data/StatDao_Impl$2;
.super Ljava/lang/Object;
.source "StatDao_Impl.java"

# interfaces
.implements Ljava/util/concurrent/Callable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/multitrack/app/player/data/StatDao_Impl;->insert(Lcom/multitrack/app/player/data/StatEventEntity;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/concurrent/Callable<",
        "Lkotlin/Unit;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/multitrack/app/player/data/StatDao_Impl;

.field final synthetic val$e:Lcom/multitrack/app/player/data/StatEventEntity;


# direct methods
.method constructor <init>(Lcom/multitrack/app/player/data/StatDao_Impl;Lcom/multitrack/app/player/data/StatEventEntity;)V
    .locals 0
    .param p1, "this$0"    # Lcom/multitrack/app/player/data/StatDao_Impl;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010
        }
        names = {
            "this$0",
            "val$e"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 59
    iput-object p1, p0, Lcom/multitrack/app/player/data/StatDao_Impl$2;->this$0:Lcom/multitrack/app/player/data/StatDao_Impl;

    iput-object p2, p0, Lcom/multitrack/app/player/data/StatDao_Impl$2;->val$e:Lcom/multitrack/app/player/data/StatEventEntity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic call()Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 59
    invoke-virtual {p0}, Lcom/multitrack/app/player/data/StatDao_Impl$2;->call()Lkotlin/Unit;

    move-result-object v0

    return-object v0
.end method

.method public call()Lkotlin/Unit;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 63
    iget-object v0, p0, Lcom/multitrack/app/player/data/StatDao_Impl$2;->this$0:Lcom/multitrack/app/player/data/StatDao_Impl;

    invoke-static {v0}, Lcom/multitrack/app/player/data/StatDao_Impl;->-$$Nest$fget__db(Lcom/multitrack/app/player/data/StatDao_Impl;)Landroidx/room/RoomDatabase;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/room/RoomDatabase;->beginTransaction()V

    .line 65
    :try_start_0
    iget-object v0, p0, Lcom/multitrack/app/player/data/StatDao_Impl$2;->this$0:Lcom/multitrack/app/player/data/StatDao_Impl;

    invoke-static {v0}, Lcom/multitrack/app/player/data/StatDao_Impl;->-$$Nest$fget__insertionAdapterOfStatEventEntity(Lcom/multitrack/app/player/data/StatDao_Impl;)Landroidx/room/EntityInsertionAdapter;

    move-result-object v0

    iget-object v1, p0, Lcom/multitrack/app/player/data/StatDao_Impl$2;->val$e:Lcom/multitrack/app/player/data/StatEventEntity;

    invoke-virtual {v0, v1}, Landroidx/room/EntityInsertionAdapter;->insert(Ljava/lang/Object;)V

    .line 66
    iget-object v0, p0, Lcom/multitrack/app/player/data/StatDao_Impl$2;->this$0:Lcom/multitrack/app/player/data/StatDao_Impl;

    invoke-static {v0}, Lcom/multitrack/app/player/data/StatDao_Impl;->-$$Nest$fget__db(Lcom/multitrack/app/player/data/StatDao_Impl;)Landroidx/room/RoomDatabase;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/room/RoomDatabase;->setTransactionSuccessful()V

    .line 67
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 69
    iget-object v1, p0, Lcom/multitrack/app/player/data/StatDao_Impl$2;->this$0:Lcom/multitrack/app/player/data/StatDao_Impl;

    invoke-static {v1}, Lcom/multitrack/app/player/data/StatDao_Impl;->-$$Nest$fget__db(Lcom/multitrack/app/player/data/StatDao_Impl;)Landroidx/room/RoomDatabase;

    move-result-object v1

    invoke-virtual {v1}, Landroidx/room/RoomDatabase;->endTransaction()V

    .line 67
    return-object v0

    .line 69
    :catchall_0
    move-exception v0

    iget-object v1, p0, Lcom/multitrack/app/player/data/StatDao_Impl$2;->this$0:Lcom/multitrack/app/player/data/StatDao_Impl;

    invoke-static {v1}, Lcom/multitrack/app/player/data/StatDao_Impl;->-$$Nest$fget__db(Lcom/multitrack/app/player/data/StatDao_Impl;)Landroidx/room/RoomDatabase;

    move-result-object v1

    invoke-virtual {v1}, Landroidx/room/RoomDatabase;->endTransaction()V

    .line 70
    throw v0
.end method
