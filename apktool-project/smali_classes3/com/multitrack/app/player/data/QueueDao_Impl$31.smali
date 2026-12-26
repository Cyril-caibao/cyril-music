.class Lcom/multitrack/app/player/data/QueueDao_Impl$31;
.super Ljava/lang/Object;
.source "QueueDao_Impl.java"

# interfaces
.implements Ljava/util/concurrent/Callable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/multitrack/app/player/data/QueueDao_Impl;->observeEntries(J)Lkotlinx/coroutines/flow/Flow;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/concurrent/Callable<",
        "Ljava/util/List<",
        "Lcom/multitrack/app/player/data/QueueEntry;",
        ">;>;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/multitrack/app/player/data/QueueDao_Impl;

.field final synthetic val$_statement:Landroidx/room/RoomSQLiteQuery;


# direct methods
.method constructor <init>(Lcom/multitrack/app/player/data/QueueDao_Impl;Landroidx/room/RoomSQLiteQuery;)V
    .locals 0
    .param p1, "this$0"    # Lcom/multitrack/app/player/data/QueueDao_Impl;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010
        }
        names = {
            "this$0",
            "val$_statement"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1159
    iput-object p1, p0, Lcom/multitrack/app/player/data/QueueDao_Impl$31;->this$0:Lcom/multitrack/app/player/data/QueueDao_Impl;

    iput-object p2, p0, Lcom/multitrack/app/player/data/QueueDao_Impl$31;->val$_statement:Landroidx/room/RoomSQLiteQuery;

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

    .line 1159
    invoke-virtual {p0}, Lcom/multitrack/app/player/data/QueueDao_Impl$31;->call()Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public call()Ljava/util/List;
    .locals 70
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/multitrack/app/player/data/QueueEntry;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 1163
    move-object/from16 v1, p0

    iget-object v0, v1, Lcom/multitrack/app/player/data/QueueDao_Impl$31;->this$0:Lcom/multitrack/app/player/data/QueueDao_Impl;

    invoke-static {v0}, Lcom/multitrack/app/player/data/QueueDao_Impl;->-$$Nest$fget__db(Lcom/multitrack/app/player/data/QueueDao_Impl;)Landroidx/room/RoomDatabase;

    move-result-object v0

    iget-object v2, v1, Lcom/multitrack/app/player/data/QueueDao_Impl$31;->val$_statement:Landroidx/room/RoomSQLiteQuery;

    const/4 v3, 0x0

    const/4 v4, 0x0

    invoke-static {v0, v2, v4, v3}, Landroidx/room/util/DBUtil;->query(Landroidx/room/RoomDatabase;Landroidx/sqlite/db/SupportSQLiteQuery;ZLandroid/os/CancellationSignal;)Landroid/database/Cursor;

    move-result-object v2

    .line 1165
    .local v2, "_cursor":Landroid/database/Cursor;
    :try_start_0
    const-string v0, "id"

    invoke-static {v2, v0}, Landroidx/room/util/CursorUtil;->getColumnIndexOrThrow(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v0

    .line 1166
    .local v0, "_cursorIndexOfId":I
    const-string v3, "uri"

    invoke-static {v2, v3}, Landroidx/room/util/CursorUtil;->getColumnIndexOrThrow(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v3

    .line 1167
    .local v3, "_cursorIndexOfUri":I
    const-string v5, "path"

    invoke-static {v2, v5}, Landroidx/room/util/CursorUtil;->getColumnIndexOrThrow(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v5

    .line 1168
    .local v5, "_cursorIndexOfPath":I
    const-string v6, "folderId"

    invoke-static {v2, v6}, Landroidx/room/util/CursorUtil;->getColumnIndexOrThrow(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v6

    .line 1169
    .local v6, "_cursorIndexOfFolderId":I
    const-string v7, "title"

    invoke-static {v2, v7}, Landroidx/room/util/CursorUtil;->getColumnIndexOrThrow(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v7

    .line 1170
    .local v7, "_cursorIndexOfTitle":I
    const-string v8, "artist"

    invoke-static {v2, v8}, Landroidx/room/util/CursorUtil;->getColumnIndexOrThrow(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v8

    .line 1171
    .local v8, "_cursorIndexOfArtist":I
    const-string v9, "album"

    invoke-static {v2, v9}, Landroidx/room/util/CursorUtil;->getColumnIndexOrThrow(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v9

    .line 1172
    .local v9, "_cursorIndexOfAlbum":I
    const-string v10, "albumArtist"

    invoke-static {v2, v10}, Landroidx/room/util/CursorUtil;->getColumnIndexOrThrow(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v10

    .line 1173
    .local v10, "_cursorIndexOfAlbumArtist":I
    const-string v11, "composer"

    invoke-static {v2, v11}, Landroidx/room/util/CursorUtil;->getColumnIndexOrThrow(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v11

    .line 1174
    .local v11, "_cursorIndexOfComposer":I
    const-string v12, "genre"

    invoke-static {v2, v12}, Landroidx/room/util/CursorUtil;->getColumnIndexOrThrow(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v12

    .line 1175
    .local v12, "_cursorIndexOfGenre":I
    const-string v13, "year"

    invoke-static {v2, v13}, Landroidx/room/util/CursorUtil;->getColumnIndexOrThrow(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v13

    .line 1176
    .local v13, "_cursorIndexOfYear":I
    const-string v14, "track"

    invoke-static {v2, v14}, Landroidx/room/util/CursorUtil;->getColumnIndexOrThrow(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v14

    .line 1177
    .local v14, "_cursorIndexOfTrack":I
    const-string v15, "disc"

    invoke-static {v2, v15}, Landroidx/room/util/CursorUtil;->getColumnIndexOrThrow(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v15

    .line 1178
    .local v15, "_cursorIndexOfDisc":I
    const-string v4, "durationMs"

    invoke-static {v2, v4}, Landroidx/room/util/CursorUtil;->getColumnIndexOrThrow(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v4

    .line 1179
    .local v4, "_cursorIndexOfDurationMs":I
    const-string v1, "sizeBytes"

    invoke-static {v2, v1}, Landroidx/room/util/CursorUtil;->getColumnIndexOrThrow(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v1

    .line 1180
    .local v1, "_cursorIndexOfSizeBytes":I
    move/from16 v16, v1

    .end local v1    # "_cursorIndexOfSizeBytes":I
    .local v16, "_cursorIndexOfSizeBytes":I
    const-string v1, "mtime"

    invoke-static {v2, v1}, Landroidx/room/util/CursorUtil;->getColumnIndexOrThrow(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v1

    .line 1181
    .local v1, "_cursorIndexOfMtime":I
    move/from16 v17, v1

    .end local v1    # "_cursorIndexOfMtime":I
    .local v17, "_cursorIndexOfMtime":I
    const-string v1, "artworkPath"

    invoke-static {v2, v1}, Landroidx/room/util/CursorUtil;->getColumnIndexOrThrow(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v1

    .line 1182
    .local v1, "_cursorIndexOfArtworkPath":I
    move/from16 v18, v1

    .end local v1    # "_cursorIndexOfArtworkPath":I
    .local v18, "_cursorIndexOfArtworkPath":I
    const-string v1, "hasEmbeddedLyrics"

    invoke-static {v2, v1}, Landroidx/room/util/CursorUtil;->getColumnIndexOrThrow(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v1

    .line 1183
    .local v1, "_cursorIndexOfHasEmbeddedLyrics":I
    move/from16 v19, v1

    .end local v1    # "_cursorIndexOfHasEmbeddedLyrics":I
    .local v19, "_cursorIndexOfHasEmbeddedLyrics":I
    const-string v1, "playCount"

    invoke-static {v2, v1}, Landroidx/room/util/CursorUtil;->getColumnIndexOrThrow(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v1

    .line 1184
    .local v1, "_cursorIndexOfPlayCount":I
    move/from16 v20, v1

    .end local v1    # "_cursorIndexOfPlayCount":I
    .local v20, "_cursorIndexOfPlayCount":I
    const-string v1, "skipCount"

    invoke-static {v2, v1}, Landroidx/room/util/CursorUtil;->getColumnIndexOrThrow(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v1

    .line 1185
    .local v1, "_cursorIndexOfSkipCount":I
    move/from16 v21, v1

    .end local v1    # "_cursorIndexOfSkipCount":I
    .local v21, "_cursorIndexOfSkipCount":I
    const-string v1, "lastPlayedAt"

    invoke-static {v2, v1}, Landroidx/room/util/CursorUtil;->getColumnIndexOrThrow(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v1

    .line 1186
    .local v1, "_cursorIndexOfLastPlayedAt":I
    move/from16 v22, v1

    .end local v1    # "_cursorIndexOfLastPlayedAt":I
    .local v22, "_cursorIndexOfLastPlayedAt":I
    const-string v1, "dateAdded"

    invoke-static {v2, v1}, Landroidx/room/util/CursorUtil;->getColumnIndexOrThrow(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v1

    .line 1187
    .local v1, "_cursorIndexOfDateAdded":I
    move/from16 v23, v1

    .end local v1    # "_cursorIndexOfDateAdded":I
    .local v23, "_cursorIndexOfDateAdded":I
    const-string v1, "itemId"

    invoke-static {v2, v1}, Landroidx/room/util/CursorUtil;->getColumnIndexOrThrow(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v1

    .line 1188
    .local v1, "_cursorIndexOfItemId":I
    move/from16 v24, v4

    .end local v4    # "_cursorIndexOfDurationMs":I
    .local v24, "_cursorIndexOfDurationMs":I
    const-string v4, "itemOrder"

    invoke-static {v2, v4}, Landroidx/room/util/CursorUtil;->getColumnIndexOrThrow(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v4

    .line 1189
    .local v4, "_cursorIndexOfItemOrder":I
    move/from16 v25, v15

    .end local v15    # "_cursorIndexOfDisc":I
    .local v25, "_cursorIndexOfDisc":I
    new-instance v15, Ljava/util/ArrayList;

    move/from16 v26, v14

    .end local v14    # "_cursorIndexOfTrack":I
    .local v26, "_cursorIndexOfTrack":I
    invoke-interface {v2}, Landroid/database/Cursor;->getCount()I

    move-result v14

    invoke-direct {v15, v14}, Ljava/util/ArrayList;-><init>(I)V

    move-object v14, v15

    .line 1190
    .local v14, "_result":Ljava/util/List;, "Ljava/util/List<Lcom/multitrack/app/player/data/QueueEntry;>;"
    :goto_0
    invoke-interface {v2}, Landroid/database/Cursor;->moveToNext()Z

    move-result v15

    if-eqz v15, :cond_a

    .line 1193
    invoke-interface {v2, v1}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v27

    move-wide/from16 v29, v27

    .line 1195
    .local v29, "_tmpItemId":J
    invoke-interface {v2, v4}, Landroid/database/Cursor;->getInt(I)I

    move-result v15

    .line 1198
    .local v15, "_tmpItemOrder":I
    invoke-interface {v2, v0}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v32

    .line 1200
    .local v32, "_tmpId":J
    invoke-interface {v2, v3}, Landroid/database/Cursor;->isNull(I)Z

    move-result v27

    if-eqz v27, :cond_0

    .line 1201
    const/16 v27, 0x0

    .local v27, "_tmpUri":Ljava/lang/String;
    goto :goto_1

    .line 1203
    .end local v27    # "_tmpUri":Ljava/lang/String;
    :cond_0
    invoke-interface {v2, v3}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v27

    .line 1206
    .restart local v27    # "_tmpUri":Ljava/lang/String;
    :goto_1
    invoke-interface {v2, v5}, Landroid/database/Cursor;->isNull(I)Z

    move-result v28

    if-eqz v28, :cond_1

    .line 1207
    const/16 v28, 0x0

    .local v28, "_tmpPath":Ljava/lang/String;
    goto :goto_2

    .line 1209
    .end local v28    # "_tmpPath":Ljava/lang/String;
    :cond_1
    invoke-interface {v2, v5}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v28

    .line 1212
    .restart local v28    # "_tmpPath":Ljava/lang/String;
    :goto_2
    invoke-interface {v2, v6}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v36

    .line 1214
    .local v36, "_tmpFolderId":J
    invoke-interface {v2, v7}, Landroid/database/Cursor;->isNull(I)Z

    move-result v31

    if-eqz v31, :cond_2

    .line 1215
    const/16 v31, 0x0

    move-object/from16 v61, v31

    .local v31, "_tmpTitle":Ljava/lang/String;
    goto :goto_3

    .line 1217
    .end local v31    # "_tmpTitle":Ljava/lang/String;
    :cond_2
    invoke-interface {v2, v7}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v31

    move-object/from16 v61, v31

    .line 1220
    .local v61, "_tmpTitle":Ljava/lang/String;
    :goto_3
    invoke-interface {v2, v8}, Landroid/database/Cursor;->isNull(I)Z

    move-result v31

    if-eqz v31, :cond_3

    .line 1221
    const/16 v31, 0x0

    move-object/from16 v62, v31

    .local v31, "_tmpArtist":Ljava/lang/String;
    goto :goto_4

    .line 1223
    .end local v31    # "_tmpArtist":Ljava/lang/String;
    :cond_3
    invoke-interface {v2, v8}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v31

    move-object/from16 v62, v31

    .line 1226
    .local v62, "_tmpArtist":Ljava/lang/String;
    :goto_4
    invoke-interface {v2, v9}, Landroid/database/Cursor;->isNull(I)Z

    move-result v31

    if-eqz v31, :cond_4

    .line 1227
    const/16 v31, 0x0

    move-object/from16 v63, v31

    .local v31, "_tmpAlbum":Ljava/lang/String;
    goto :goto_5

    .line 1229
    .end local v31    # "_tmpAlbum":Ljava/lang/String;
    :cond_4
    invoke-interface {v2, v9}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v31

    move-object/from16 v63, v31

    .line 1232
    .local v63, "_tmpAlbum":Ljava/lang/String;
    :goto_5
    invoke-interface {v2, v10}, Landroid/database/Cursor;->isNull(I)Z

    move-result v31

    if-eqz v31, :cond_5

    .line 1233
    const/16 v31, 0x0

    move-object/from16 v64, v31

    .local v31, "_tmpAlbumArtist":Ljava/lang/String;
    goto :goto_6

    .line 1235
    .end local v31    # "_tmpAlbumArtist":Ljava/lang/String;
    :cond_5
    invoke-interface {v2, v10}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v31

    move-object/from16 v64, v31

    .line 1238
    .local v64, "_tmpAlbumArtist":Ljava/lang/String;
    :goto_6
    invoke-interface {v2, v11}, Landroid/database/Cursor;->isNull(I)Z

    move-result v31

    if-eqz v31, :cond_6

    .line 1239
    const/16 v31, 0x0

    move-object/from16 v65, v31

    .local v31, "_tmpComposer":Ljava/lang/String;
    goto :goto_7

    .line 1241
    .end local v31    # "_tmpComposer":Ljava/lang/String;
    :cond_6
    invoke-interface {v2, v11}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v31

    move-object/from16 v65, v31

    .line 1244
    .local v65, "_tmpComposer":Ljava/lang/String;
    :goto_7
    invoke-interface {v2, v12}, Landroid/database/Cursor;->isNull(I)Z

    move-result v31

    if-eqz v31, :cond_7

    .line 1245
    const/16 v31, 0x0

    move-object/from16 v66, v31

    .local v31, "_tmpGenre":Ljava/lang/String;
    goto :goto_8

    .line 1247
    .end local v31    # "_tmpGenre":Ljava/lang/String;
    :cond_7
    invoke-interface {v2, v12}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v31

    move-object/from16 v66, v31

    .line 1250
    .local v66, "_tmpGenre":Ljava/lang/String;
    :goto_8
    invoke-interface {v2, v13}, Landroid/database/Cursor;->getInt(I)I

    move-result v44

    .line 1252
    .local v44, "_tmpYear":I
    move/from16 v67, v0

    move/from16 v0, v26

    .end local v26    # "_cursorIndexOfTrack":I
    .local v0, "_cursorIndexOfTrack":I
    .local v67, "_cursorIndexOfId":I
    invoke-interface {v2, v0}, Landroid/database/Cursor;->getInt(I)I

    move-result v45

    .line 1254
    .local v45, "_tmpTrack":I
    move/from16 v26, v0

    move/from16 v0, v25

    .end local v25    # "_cursorIndexOfDisc":I
    .local v0, "_cursorIndexOfDisc":I
    .restart local v26    # "_cursorIndexOfTrack":I
    invoke-interface {v2, v0}, Landroid/database/Cursor;->getInt(I)I

    move-result v46

    .line 1256
    .local v46, "_tmpDisc":I
    move/from16 v25, v0

    move/from16 v0, v24

    .end local v24    # "_cursorIndexOfDurationMs":I
    .local v0, "_cursorIndexOfDurationMs":I
    .restart local v25    # "_cursorIndexOfDisc":I
    invoke-interface {v2, v0}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v47

    .line 1258
    .local v47, "_tmpDurationMs":J
    move/from16 v24, v0

    move/from16 v0, v16

    .end local v16    # "_cursorIndexOfSizeBytes":I
    .local v0, "_cursorIndexOfSizeBytes":I
    .restart local v24    # "_cursorIndexOfDurationMs":I
    invoke-interface {v2, v0}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v49

    .line 1260
    .local v49, "_tmpSizeBytes":J
    move/from16 v16, v0

    move/from16 v0, v17

    .end local v17    # "_cursorIndexOfMtime":I
    .local v0, "_cursorIndexOfMtime":I
    .restart local v16    # "_cursorIndexOfSizeBytes":I
    invoke-interface {v2, v0}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v51

    .line 1262
    .local v51, "_tmpMtime":J
    move/from16 v17, v0

    move/from16 v0, v18

    .end local v18    # "_cursorIndexOfArtworkPath":I
    .local v0, "_cursorIndexOfArtworkPath":I
    .restart local v17    # "_cursorIndexOfMtime":I
    invoke-interface {v2, v0}, Landroid/database/Cursor;->isNull(I)Z

    move-result v18

    if-eqz v18, :cond_8

    .line 1263
    const/16 v18, 0x0

    .local v18, "_tmpArtworkPath":Ljava/lang/String;
    goto :goto_9

    .line 1265
    .end local v18    # "_tmpArtworkPath":Ljava/lang/String;
    :cond_8
    invoke-interface {v2, v0}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v18

    .line 1269
    .restart local v18    # "_tmpArtworkPath":Ljava/lang/String;
    :goto_9
    move/from16 v68, v0

    move/from16 v0, v19

    .end local v19    # "_cursorIndexOfHasEmbeddedLyrics":I
    .local v0, "_cursorIndexOfHasEmbeddedLyrics":I
    .local v68, "_cursorIndexOfArtworkPath":I
    invoke-interface {v2, v0}, Landroid/database/Cursor;->getInt(I)I

    move-result v19

    .line 1270
    .local v19, "_tmp":I
    if-eqz v19, :cond_9

    const/16 v31, 0x1

    move/from16 v54, v31

    goto :goto_a

    :cond_9
    const/16 v54, 0x0

    .line 1272
    .local v54, "_tmpHasEmbeddedLyrics":Z
    :goto_a
    move/from16 v69, v0

    move/from16 v0, v20

    .end local v20    # "_cursorIndexOfPlayCount":I
    .local v0, "_cursorIndexOfPlayCount":I
    .local v69, "_cursorIndexOfHasEmbeddedLyrics":I
    invoke-interface {v2, v0}, Landroid/database/Cursor;->getInt(I)I

    move-result v55

    .line 1274
    .local v55, "_tmpPlayCount":I
    move/from16 v20, v0

    move/from16 v0, v21

    .end local v21    # "_cursorIndexOfSkipCount":I
    .local v0, "_cursorIndexOfSkipCount":I
    .restart local v20    # "_cursorIndexOfPlayCount":I
    invoke-interface {v2, v0}, Landroid/database/Cursor;->getInt(I)I

    move-result v56

    .line 1276
    .local v56, "_tmpSkipCount":I
    move/from16 v21, v0

    move/from16 v0, v22

    .end local v22    # "_cursorIndexOfLastPlayedAt":I
    .local v0, "_cursorIndexOfLastPlayedAt":I
    .restart local v21    # "_cursorIndexOfSkipCount":I
    invoke-interface {v2, v0}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v57

    .line 1278
    .local v57, "_tmpLastPlayedAt":J
    move/from16 v22, v0

    move/from16 v0, v23

    .end local v23    # "_cursorIndexOfDateAdded":I
    .local v0, "_cursorIndexOfDateAdded":I
    .restart local v22    # "_cursorIndexOfLastPlayedAt":I
    invoke-interface {v2, v0}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v59

    .line 1279
    .local v59, "_tmpDateAdded":J
    new-instance v23, Lcom/multitrack/app/player/data/SongEntity;

    move-object/from16 v31, v23

    move-object/from16 v34, v27

    move-object/from16 v35, v28

    move-object/from16 v38, v61

    move-object/from16 v39, v62

    move-object/from16 v40, v63

    move-object/from16 v41, v64

    move-object/from16 v42, v65

    move-object/from16 v43, v66

    move-object/from16 v53, v18

    invoke-direct/range {v31 .. v60}, Lcom/multitrack/app/player/data/SongEntity;-><init>(JLjava/lang/String;Ljava/lang/String;JLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IIIJJJLjava/lang/String;ZIIJJ)V

    move-object/from16 v31, v23

    .line 1280
    .local v31, "_tmpSong":Lcom/multitrack/app/player/data/SongEntity;
    move/from16 v23, v0

    .end local v0    # "_cursorIndexOfDateAdded":I
    .restart local v23    # "_cursorIndexOfDateAdded":I
    new-instance v0, Lcom/multitrack/app/player/data/QueueEntry;

    move/from16 v34, v3

    move/from16 v35, v4

    move-wide/from16 v3, v29

    move/from16 v29, v1

    move-object/from16 v1, v31

    .end local v4    # "_cursorIndexOfItemOrder":I
    .end local v31    # "_tmpSong":Lcom/multitrack/app/player/data/SongEntity;
    .local v1, "_tmpSong":Lcom/multitrack/app/player/data/SongEntity;
    .local v3, "_tmpItemId":J
    .local v29, "_cursorIndexOfItemId":I
    .local v34, "_cursorIndexOfUri":I
    .local v35, "_cursorIndexOfItemOrder":I
    invoke-direct {v0, v1, v3, v4, v15}, Lcom/multitrack/app/player/data/QueueEntry;-><init>(Lcom/multitrack/app/player/data/SongEntity;JI)V

    .line 1281
    .local v0, "_item":Lcom/multitrack/app/player/data/QueueEntry;
    invoke-interface {v14, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1282
    move/from16 v1, v29

    move/from16 v3, v34

    move/from16 v4, v35

    move/from16 v0, v67

    move/from16 v18, v68

    move/from16 v19, v69

    .end local v0    # "_item":Lcom/multitrack/app/player/data/QueueEntry;
    .end local v1    # "_tmpSong":Lcom/multitrack/app/player/data/SongEntity;
    .end local v3    # "_tmpItemId":J
    .end local v15    # "_tmpItemOrder":I
    .end local v18    # "_tmpArtworkPath":Ljava/lang/String;
    .end local v19    # "_tmp":I
    .end local v27    # "_tmpUri":Ljava/lang/String;
    .end local v28    # "_tmpPath":Ljava/lang/String;
    .end local v32    # "_tmpId":J
    .end local v36    # "_tmpFolderId":J
    .end local v44    # "_tmpYear":I
    .end local v45    # "_tmpTrack":I
    .end local v46    # "_tmpDisc":I
    .end local v47    # "_tmpDurationMs":J
    .end local v49    # "_tmpSizeBytes":J
    .end local v51    # "_tmpMtime":J
    .end local v54    # "_tmpHasEmbeddedLyrics":Z
    .end local v55    # "_tmpPlayCount":I
    .end local v56    # "_tmpSkipCount":I
    .end local v57    # "_tmpLastPlayedAt":J
    .end local v59    # "_tmpDateAdded":J
    .end local v61    # "_tmpTitle":Ljava/lang/String;
    .end local v62    # "_tmpArtist":Ljava/lang/String;
    .end local v63    # "_tmpAlbum":Ljava/lang/String;
    .end local v64    # "_tmpAlbumArtist":Ljava/lang/String;
    .end local v65    # "_tmpComposer":Ljava/lang/String;
    .end local v66    # "_tmpGenre":Ljava/lang/String;
    goto/16 :goto_0

    .line 1283
    .end local v29    # "_cursorIndexOfItemId":I
    .end local v34    # "_cursorIndexOfUri":I
    .end local v35    # "_cursorIndexOfItemOrder":I
    .end local v67    # "_cursorIndexOfId":I
    .end local v68    # "_cursorIndexOfArtworkPath":I
    .end local v69    # "_cursorIndexOfHasEmbeddedLyrics":I
    .local v0, "_cursorIndexOfId":I
    .local v1, "_cursorIndexOfItemId":I
    .local v3, "_cursorIndexOfUri":I
    .restart local v4    # "_cursorIndexOfItemOrder":I
    .local v18, "_cursorIndexOfArtworkPath":I
    .local v19, "_cursorIndexOfHasEmbeddedLyrics":I
    :cond_a
    nop

    .line 1285
    invoke-interface {v2}, Landroid/database/Cursor;->close()V

    .line 1283
    return-object v14

    .line 1285
    .end local v0    # "_cursorIndexOfId":I
    .end local v1    # "_cursorIndexOfItemId":I
    .end local v3    # "_cursorIndexOfUri":I
    .end local v4    # "_cursorIndexOfItemOrder":I
    .end local v5    # "_cursorIndexOfPath":I
    .end local v6    # "_cursorIndexOfFolderId":I
    .end local v7    # "_cursorIndexOfTitle":I
    .end local v8    # "_cursorIndexOfArtist":I
    .end local v9    # "_cursorIndexOfAlbum":I
    .end local v10    # "_cursorIndexOfAlbumArtist":I
    .end local v11    # "_cursorIndexOfComposer":I
    .end local v12    # "_cursorIndexOfGenre":I
    .end local v13    # "_cursorIndexOfYear":I
    .end local v14    # "_result":Ljava/util/List;, "Ljava/util/List<Lcom/multitrack/app/player/data/QueueEntry;>;"
    .end local v16    # "_cursorIndexOfSizeBytes":I
    .end local v17    # "_cursorIndexOfMtime":I
    .end local v18    # "_cursorIndexOfArtworkPath":I
    .end local v19    # "_cursorIndexOfHasEmbeddedLyrics":I
    .end local v20    # "_cursorIndexOfPlayCount":I
    .end local v21    # "_cursorIndexOfSkipCount":I
    .end local v22    # "_cursorIndexOfLastPlayedAt":I
    .end local v23    # "_cursorIndexOfDateAdded":I
    .end local v24    # "_cursorIndexOfDurationMs":I
    .end local v25    # "_cursorIndexOfDisc":I
    .end local v26    # "_cursorIndexOfTrack":I
    :catchall_0
    move-exception v0

    invoke-interface {v2}, Landroid/database/Cursor;->close()V

    .line 1286
    throw v0
.end method

.method protected finalize()V
    .locals 1

    .line 1291
    iget-object v0, p0, Lcom/multitrack/app/player/data/QueueDao_Impl$31;->val$_statement:Landroidx/room/RoomSQLiteQuery;

    invoke-virtual {v0}, Landroidx/room/RoomSQLiteQuery;->release()V

    .line 1292
    return-void
.end method
