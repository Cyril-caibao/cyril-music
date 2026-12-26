.class public final Lcom/multitrack/app/player/data/PlayerDb_Impl;
.super Lcom/multitrack/app/player/data/PlayerDb;
.source "PlayerDb_Impl.java"


# instance fields
.field private volatile _folderDao:Lcom/multitrack/app/player/data/FolderDao;

.field private volatile _playlistDao:Lcom/multitrack/app/player/data/PlaylistDao;

.field private volatile _queueDao:Lcom/multitrack/app/player/data/QueueDao;

.field private volatile _songDao:Lcom/multitrack/app/player/data/SongDao;

.field private volatile _statDao:Lcom/multitrack/app/player/data/StatDao;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 29
    invoke-direct {p0}, Lcom/multitrack/app/player/data/PlayerDb;-><init>()V

    return-void
.end method

.method static synthetic access$000(Lcom/multitrack/app/player/data/PlayerDb_Impl;)Ljava/util/List;
    .locals 1
    .param p0, "x0"    # Lcom/multitrack/app/player/data/PlayerDb_Impl;

    .line 29
    iget-object v0, p0, Lcom/multitrack/app/player/data/PlayerDb_Impl;->mCallbacks:Ljava/util/List;

    return-object v0
.end method

.method static synthetic access$100(Lcom/multitrack/app/player/data/PlayerDb_Impl;)Ljava/util/List;
    .locals 1
    .param p0, "x0"    # Lcom/multitrack/app/player/data/PlayerDb_Impl;

    .line 29
    iget-object v0, p0, Lcom/multitrack/app/player/data/PlayerDb_Impl;->mCallbacks:Ljava/util/List;

    return-object v0
.end method

.method static synthetic access$202(Lcom/multitrack/app/player/data/PlayerDb_Impl;Landroidx/sqlite/db/SupportSQLiteDatabase;)Landroidx/sqlite/db/SupportSQLiteDatabase;
    .locals 0
    .param p0, "x0"    # Lcom/multitrack/app/player/data/PlayerDb_Impl;
    .param p1, "x1"    # Landroidx/sqlite/db/SupportSQLiteDatabase;

    .line 29
    iput-object p1, p0, Lcom/multitrack/app/player/data/PlayerDb_Impl;->mDatabase:Landroidx/sqlite/db/SupportSQLiteDatabase;

    return-object p1
.end method

.method static synthetic access$300(Lcom/multitrack/app/player/data/PlayerDb_Impl;Landroidx/sqlite/db/SupportSQLiteDatabase;)V
    .locals 0
    .param p0, "x0"    # Lcom/multitrack/app/player/data/PlayerDb_Impl;
    .param p1, "x1"    # Landroidx/sqlite/db/SupportSQLiteDatabase;

    .line 29
    invoke-virtual {p0, p1}, Lcom/multitrack/app/player/data/PlayerDb_Impl;->internalInitInvalidationTracker(Landroidx/sqlite/db/SupportSQLiteDatabase;)V

    return-void
.end method

.method static synthetic access$400(Lcom/multitrack/app/player/data/PlayerDb_Impl;)Ljava/util/List;
    .locals 1
    .param p0, "x0"    # Lcom/multitrack/app/player/data/PlayerDb_Impl;

    .line 29
    iget-object v0, p0, Lcom/multitrack/app/player/data/PlayerDb_Impl;->mCallbacks:Ljava/util/List;

    return-object v0
.end method


# virtual methods
.method public clearAllTables()V
    .locals 4

    .line 296
    const-string v0, "VACUUM"

    const-string v1, "PRAGMA wal_checkpoint(FULL)"

    invoke-super {p0}, Lcom/multitrack/app/player/data/PlayerDb;->assertNotMainThread()V

    .line 297
    invoke-super {p0}, Lcom/multitrack/app/player/data/PlayerDb;->getOpenHelper()Landroidx/sqlite/db/SupportSQLiteOpenHelper;

    move-result-object v2

    invoke-interface {v2}, Landroidx/sqlite/db/SupportSQLiteOpenHelper;->getWritableDatabase()Landroidx/sqlite/db/SupportSQLiteDatabase;

    move-result-object v2

    .line 299
    .local v2, "_db":Landroidx/sqlite/db/SupportSQLiteDatabase;
    :try_start_0
    invoke-super {p0}, Lcom/multitrack/app/player/data/PlayerDb;->beginTransaction()V

    .line 300
    const-string v3, "DELETE FROM `songs`"

    invoke-interface {v2, v3}, Landroidx/sqlite/db/SupportSQLiteDatabase;->execSQL(Ljava/lang/String;)V

    .line 301
    const-string v3, "DELETE FROM `folders`"

    invoke-interface {v2, v3}, Landroidx/sqlite/db/SupportSQLiteDatabase;->execSQL(Ljava/lang/String;)V

    .line 302
    const-string v3, "DELETE FROM `playlists`"

    invoke-interface {v2, v3}, Landroidx/sqlite/db/SupportSQLiteDatabase;->execSQL(Ljava/lang/String;)V

    .line 303
    const-string v3, "DELETE FROM `playlist_items`"

    invoke-interface {v2, v3}, Landroidx/sqlite/db/SupportSQLiteDatabase;->execSQL(Ljava/lang/String;)V

    .line 304
    const-string v3, "DELETE FROM `queues`"

    invoke-interface {v2, v3}, Landroidx/sqlite/db/SupportSQLiteDatabase;->execSQL(Ljava/lang/String;)V

    .line 305
    const-string v3, "DELETE FROM `queue_items`"

    invoke-interface {v2, v3}, Landroidx/sqlite/db/SupportSQLiteDatabase;->execSQL(Ljava/lang/String;)V

    .line 306
    const-string v3, "DELETE FROM `bookmarks`"

    invoke-interface {v2, v3}, Landroidx/sqlite/db/SupportSQLiteDatabase;->execSQL(Ljava/lang/String;)V

    .line 307
    const-string v3, "DELETE FROM `eq_profiles`"

    invoke-interface {v2, v3}, Landroidx/sqlite/db/SupportSQLiteDatabase;->execSQL(Ljava/lang/String;)V

    .line 308
    const-string v3, "DELETE FROM `stat_events`"

    invoke-interface {v2, v3}, Landroidx/sqlite/db/SupportSQLiteDatabase;->execSQL(Ljava/lang/String;)V

    .line 309
    invoke-super {p0}, Lcom/multitrack/app/player/data/PlayerDb;->setTransactionSuccessful()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 311
    invoke-super {p0}, Lcom/multitrack/app/player/data/PlayerDb;->endTransaction()V

    .line 312
    invoke-interface {v2, v1}, Landroidx/sqlite/db/SupportSQLiteDatabase;->query(Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v1

    invoke-interface {v1}, Landroid/database/Cursor;->close()V

    .line 313
    invoke-interface {v2}, Landroidx/sqlite/db/SupportSQLiteDatabase;->inTransaction()Z

    move-result v1

    if-nez v1, :cond_0

    .line 314
    invoke-interface {v2, v0}, Landroidx/sqlite/db/SupportSQLiteDatabase;->execSQL(Ljava/lang/String;)V

    .line 317
    :cond_0
    return-void

    .line 311
    :catchall_0
    move-exception v3

    invoke-super {p0}, Lcom/multitrack/app/player/data/PlayerDb;->endTransaction()V

    .line 312
    invoke-interface {v2, v1}, Landroidx/sqlite/db/SupportSQLiteDatabase;->query(Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v1

    invoke-interface {v1}, Landroid/database/Cursor;->close()V

    .line 313
    invoke-interface {v2}, Landroidx/sqlite/db/SupportSQLiteDatabase;->inTransaction()Z

    move-result v1

    if-nez v1, :cond_1

    .line 314
    invoke-interface {v2, v0}, Landroidx/sqlite/db/SupportSQLiteDatabase;->execSQL(Ljava/lang/String;)V

    .line 316
    :cond_1
    throw v3
.end method

.method protected createInvalidationTracker()Landroidx/room/InvalidationTracker;
    .locals 6

    .line 289
    new-instance v0, Ljava/util/HashMap;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/util/HashMap;-><init>(I)V

    .line 290
    .local v0, "_shadowTablesMap":Ljava/util/HashMap;, "Ljava/util/HashMap<Ljava/lang/String;Ljava/lang/String;>;"
    new-instance v2, Ljava/util/HashMap;

    invoke-direct {v2, v1}, Ljava/util/HashMap;-><init>(I)V

    .line 291
    .local v2, "_viewTables":Ljava/util/HashMap;, "Ljava/util/HashMap<Ljava/lang/String;Ljava/util/Set<Ljava/lang/String;>;>;"
    new-instance v3, Landroidx/room/InvalidationTracker;

    const/16 v4, 0x9

    new-array v4, v4, [Ljava/lang/String;

    const-string v5, "songs"

    aput-object v5, v4, v1

    const/4 v1, 0x1

    const-string v5, "folders"

    aput-object v5, v4, v1

    const/4 v1, 0x2

    const-string v5, "playlists"

    aput-object v5, v4, v1

    const/4 v1, 0x3

    const-string v5, "playlist_items"

    aput-object v5, v4, v1

    const/4 v1, 0x4

    const-string v5, "queues"

    aput-object v5, v4, v1

    const/4 v1, 0x5

    const-string v5, "queue_items"

    aput-object v5, v4, v1

    const/4 v1, 0x6

    const-string v5, "bookmarks"

    aput-object v5, v4, v1

    const/4 v1, 0x7

    const-string v5, "eq_profiles"

    aput-object v5, v4, v1

    const/16 v1, 0x8

    const-string v5, "stat_events"

    aput-object v5, v4, v1

    invoke-direct {v3, p0, v0, v2, v4}, Landroidx/room/InvalidationTracker;-><init>(Landroidx/room/RoomDatabase;Ljava/util/Map;Ljava/util/Map;[Ljava/lang/String;)V

    return-object v3
.end method

.method protected createOpenHelper(Landroidx/room/DatabaseConfiguration;)Landroidx/sqlite/db/SupportSQLiteOpenHelper;
    .locals 4
    .param p1, "config"    # Landroidx/room/DatabaseConfiguration;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x10
        }
        names = {
            "config"
        }
    .end annotation

    .line 43
    new-instance v0, Landroidx/room/RoomOpenHelper;

    new-instance v1, Lcom/multitrack/app/player/data/PlayerDb_Impl$1;

    const/4 v2, 0x1

    invoke-direct {v1, p0, v2}, Lcom/multitrack/app/player/data/PlayerDb_Impl$1;-><init>(Lcom/multitrack/app/player/data/PlayerDb_Impl;I)V

    const-string v2, "8c38d6d3fdd1a3dc26dd4e38fa3bf679"

    const-string v3, "0e7a17c0facde22fb71b4c306ef0c4ff"

    invoke-direct {v0, p1, v1, v2, v3}, Landroidx/room/RoomOpenHelper;-><init>(Landroidx/room/DatabaseConfiguration;Landroidx/room/RoomOpenHelper$Delegate;Ljava/lang/String;Ljava/lang/String;)V

    .line 281
    .local v0, "_openCallback":Landroidx/sqlite/db/SupportSQLiteOpenHelper$Callback;
    iget-object v1, p1, Landroidx/room/DatabaseConfiguration;->context:Landroid/content/Context;

    invoke-static {v1}, Landroidx/sqlite/db/SupportSQLiteOpenHelper$Configuration;->builder(Landroid/content/Context;)Landroidx/sqlite/db/SupportSQLiteOpenHelper$Configuration$Builder;

    move-result-object v1

    iget-object v2, p1, Landroidx/room/DatabaseConfiguration;->name:Ljava/lang/String;

    invoke-virtual {v1, v2}, Landroidx/sqlite/db/SupportSQLiteOpenHelper$Configuration$Builder;->name(Ljava/lang/String;)Landroidx/sqlite/db/SupportSQLiteOpenHelper$Configuration$Builder;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroidx/sqlite/db/SupportSQLiteOpenHelper$Configuration$Builder;->callback(Landroidx/sqlite/db/SupportSQLiteOpenHelper$Callback;)Landroidx/sqlite/db/SupportSQLiteOpenHelper$Configuration$Builder;

    move-result-object v1

    invoke-virtual {v1}, Landroidx/sqlite/db/SupportSQLiteOpenHelper$Configuration$Builder;->build()Landroidx/sqlite/db/SupportSQLiteOpenHelper$Configuration;

    move-result-object v1

    .line 282
    .local v1, "_sqliteConfig":Landroidx/sqlite/db/SupportSQLiteOpenHelper$Configuration;
    iget-object v2, p1, Landroidx/room/DatabaseConfiguration;->sqliteOpenHelperFactory:Landroidx/sqlite/db/SupportSQLiteOpenHelper$Factory;

    invoke-interface {v2, v1}, Landroidx/sqlite/db/SupportSQLiteOpenHelper$Factory;->create(Landroidx/sqlite/db/SupportSQLiteOpenHelper$Configuration;)Landroidx/sqlite/db/SupportSQLiteOpenHelper;

    move-result-object v2

    .line 283
    .local v2, "_helper":Landroidx/sqlite/db/SupportSQLiteOpenHelper;
    return-object v2
.end method

.method public folderDao()Lcom/multitrack/app/player/data/FolderDao;
    .locals 1

    .line 362
    iget-object v0, p0, Lcom/multitrack/app/player/data/PlayerDb_Impl;->_folderDao:Lcom/multitrack/app/player/data/FolderDao;

    if-eqz v0, :cond_0

    .line 363
    iget-object v0, p0, Lcom/multitrack/app/player/data/PlayerDb_Impl;->_folderDao:Lcom/multitrack/app/player/data/FolderDao;

    return-object v0

    .line 365
    :cond_0
    monitor-enter p0

    .line 366
    :try_start_0
    iget-object v0, p0, Lcom/multitrack/app/player/data/PlayerDb_Impl;->_folderDao:Lcom/multitrack/app/player/data/FolderDao;

    if-nez v0, :cond_1

    .line 367
    new-instance v0, Lcom/multitrack/app/player/data/FolderDao_Impl;

    invoke-direct {v0, p0}, Lcom/multitrack/app/player/data/FolderDao_Impl;-><init>(Landroidx/room/RoomDatabase;)V

    iput-object v0, p0, Lcom/multitrack/app/player/data/PlayerDb_Impl;->_folderDao:Lcom/multitrack/app/player/data/FolderDao;

    .line 369
    :cond_1
    iget-object v0, p0, Lcom/multitrack/app/player/data/PlayerDb_Impl;->_folderDao:Lcom/multitrack/app/player/data/FolderDao;

    monitor-exit p0

    return-object v0

    .line 370
    :catchall_0
    move-exception v0

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0
.end method

.method public getAutoMigrations(Ljava/util/Map;)Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x10
        }
        names = {
            "autoMigrationSpecs"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/Class<",
            "+",
            "Landroidx/room/migration/AutoMigrationSpec;",
            ">;",
            "Landroidx/room/migration/AutoMigrationSpec;",
            ">;)",
            "Ljava/util/List<",
            "Landroidx/room/migration/Migration;",
            ">;"
        }
    .end annotation

    .line 342
    .local p1, "autoMigrationSpecs":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/Class<+Landroidx/room/migration/AutoMigrationSpec;>;Landroidx/room/migration/AutoMigrationSpec;>;"
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 343
    .local v0, "_autoMigrations":Ljava/util/List;, "Ljava/util/List<Landroidx/room/migration/Migration;>;"
    return-object v0
.end method

.method public getRequiredAutoMigrationSpecs()Ljava/util/Set;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Ljava/lang/Class<",
            "+",
            "Landroidx/room/migration/AutoMigrationSpec;",
            ">;>;"
        }
    .end annotation

    .line 334
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    .line 335
    .local v0, "_autoMigrationSpecsSet":Ljava/util/HashSet;, "Ljava/util/HashSet<Ljava/lang/Class<+Landroidx/room/migration/AutoMigrationSpec;>;>;"
    return-object v0
.end method

.method protected getRequiredTypeConverters()Ljava/util/Map;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/Class<",
            "*>;",
            "Ljava/util/List<",
            "Ljava/lang/Class<",
            "*>;>;>;"
        }
    .end annotation

    .line 322
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 323
    .local v0, "_typeConvertersMap":Ljava/util/HashMap;, "Ljava/util/HashMap<Ljava/lang/Class<*>;Ljava/util/List<Ljava/lang/Class<*>;>;>;"
    const-class v1, Lcom/multitrack/app/player/data/SongDao;

    invoke-static {}, Lcom/multitrack/app/player/data/SongDao_Impl;->getRequiredConverters()Ljava/util/List;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 324
    const-class v1, Lcom/multitrack/app/player/data/FolderDao;

    invoke-static {}, Lcom/multitrack/app/player/data/FolderDao_Impl;->getRequiredConverters()Ljava/util/List;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 325
    const-class v1, Lcom/multitrack/app/player/data/PlaylistDao;

    invoke-static {}, Lcom/multitrack/app/player/data/PlaylistDao_Impl;->getRequiredConverters()Ljava/util/List;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 326
    const-class v1, Lcom/multitrack/app/player/data/QueueDao;

    invoke-static {}, Lcom/multitrack/app/player/data/QueueDao_Impl;->getRequiredConverters()Ljava/util/List;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 327
    const-class v1, Lcom/multitrack/app/player/data/StatDao;

    invoke-static {}, Lcom/multitrack/app/player/data/StatDao_Impl;->getRequiredConverters()Ljava/util/List;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 328
    return-object v0
.end method

.method public playlistDao()Lcom/multitrack/app/player/data/PlaylistDao;
    .locals 1

    .line 376
    iget-object v0, p0, Lcom/multitrack/app/player/data/PlayerDb_Impl;->_playlistDao:Lcom/multitrack/app/player/data/PlaylistDao;

    if-eqz v0, :cond_0

    .line 377
    iget-object v0, p0, Lcom/multitrack/app/player/data/PlayerDb_Impl;->_playlistDao:Lcom/multitrack/app/player/data/PlaylistDao;

    return-object v0

    .line 379
    :cond_0
    monitor-enter p0

    .line 380
    :try_start_0
    iget-object v0, p0, Lcom/multitrack/app/player/data/PlayerDb_Impl;->_playlistDao:Lcom/multitrack/app/player/data/PlaylistDao;

    if-nez v0, :cond_1

    .line 381
    new-instance v0, Lcom/multitrack/app/player/data/PlaylistDao_Impl;

    invoke-direct {v0, p0}, Lcom/multitrack/app/player/data/PlaylistDao_Impl;-><init>(Landroidx/room/RoomDatabase;)V

    iput-object v0, p0, Lcom/multitrack/app/player/data/PlayerDb_Impl;->_playlistDao:Lcom/multitrack/app/player/data/PlaylistDao;

    .line 383
    :cond_1
    iget-object v0, p0, Lcom/multitrack/app/player/data/PlayerDb_Impl;->_playlistDao:Lcom/multitrack/app/player/data/PlaylistDao;

    monitor-exit p0

    return-object v0

    .line 384
    :catchall_0
    move-exception v0

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0
.end method

.method public queueDao()Lcom/multitrack/app/player/data/QueueDao;
    .locals 1

    .line 390
    iget-object v0, p0, Lcom/multitrack/app/player/data/PlayerDb_Impl;->_queueDao:Lcom/multitrack/app/player/data/QueueDao;

    if-eqz v0, :cond_0

    .line 391
    iget-object v0, p0, Lcom/multitrack/app/player/data/PlayerDb_Impl;->_queueDao:Lcom/multitrack/app/player/data/QueueDao;

    return-object v0

    .line 393
    :cond_0
    monitor-enter p0

    .line 394
    :try_start_0
    iget-object v0, p0, Lcom/multitrack/app/player/data/PlayerDb_Impl;->_queueDao:Lcom/multitrack/app/player/data/QueueDao;

    if-nez v0, :cond_1

    .line 395
    new-instance v0, Lcom/multitrack/app/player/data/QueueDao_Impl;

    invoke-direct {v0, p0}, Lcom/multitrack/app/player/data/QueueDao_Impl;-><init>(Landroidx/room/RoomDatabase;)V

    iput-object v0, p0, Lcom/multitrack/app/player/data/PlayerDb_Impl;->_queueDao:Lcom/multitrack/app/player/data/QueueDao;

    .line 397
    :cond_1
    iget-object v0, p0, Lcom/multitrack/app/player/data/PlayerDb_Impl;->_queueDao:Lcom/multitrack/app/player/data/QueueDao;

    monitor-exit p0

    return-object v0

    .line 398
    :catchall_0
    move-exception v0

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0
.end method

.method public songDao()Lcom/multitrack/app/player/data/SongDao;
    .locals 1

    .line 348
    iget-object v0, p0, Lcom/multitrack/app/player/data/PlayerDb_Impl;->_songDao:Lcom/multitrack/app/player/data/SongDao;

    if-eqz v0, :cond_0

    .line 349
    iget-object v0, p0, Lcom/multitrack/app/player/data/PlayerDb_Impl;->_songDao:Lcom/multitrack/app/player/data/SongDao;

    return-object v0

    .line 351
    :cond_0
    monitor-enter p0

    .line 352
    :try_start_0
    iget-object v0, p0, Lcom/multitrack/app/player/data/PlayerDb_Impl;->_songDao:Lcom/multitrack/app/player/data/SongDao;

    if-nez v0, :cond_1

    .line 353
    new-instance v0, Lcom/multitrack/app/player/data/SongDao_Impl;

    invoke-direct {v0, p0}, Lcom/multitrack/app/player/data/SongDao_Impl;-><init>(Landroidx/room/RoomDatabase;)V

    iput-object v0, p0, Lcom/multitrack/app/player/data/PlayerDb_Impl;->_songDao:Lcom/multitrack/app/player/data/SongDao;

    .line 355
    :cond_1
    iget-object v0, p0, Lcom/multitrack/app/player/data/PlayerDb_Impl;->_songDao:Lcom/multitrack/app/player/data/SongDao;

    monitor-exit p0

    return-object v0

    .line 356
    :catchall_0
    move-exception v0

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0
.end method

.method public statDao()Lcom/multitrack/app/player/data/StatDao;
    .locals 1

    .line 404
    iget-object v0, p0, Lcom/multitrack/app/player/data/PlayerDb_Impl;->_statDao:Lcom/multitrack/app/player/data/StatDao;

    if-eqz v0, :cond_0

    .line 405
    iget-object v0, p0, Lcom/multitrack/app/player/data/PlayerDb_Impl;->_statDao:Lcom/multitrack/app/player/data/StatDao;

    return-object v0

    .line 407
    :cond_0
    monitor-enter p0

    .line 408
    :try_start_0
    iget-object v0, p0, Lcom/multitrack/app/player/data/PlayerDb_Impl;->_statDao:Lcom/multitrack/app/player/data/StatDao;

    if-nez v0, :cond_1

    .line 409
    new-instance v0, Lcom/multitrack/app/player/data/StatDao_Impl;

    invoke-direct {v0, p0}, Lcom/multitrack/app/player/data/StatDao_Impl;-><init>(Landroidx/room/RoomDatabase;)V

    iput-object v0, p0, Lcom/multitrack/app/player/data/PlayerDb_Impl;->_statDao:Lcom/multitrack/app/player/data/StatDao;

    .line 411
    :cond_1
    iget-object v0, p0, Lcom/multitrack/app/player/data/PlayerDb_Impl;->_statDao:Lcom/multitrack/app/player/data/StatDao;

    monitor-exit p0

    return-object v0

    .line 412
    :catchall_0
    move-exception v0

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0
.end method
