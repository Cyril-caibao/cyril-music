.class Lcom/multitrack/app/player/data/SongDao_Impl$13;
.super Ljava/lang/Object;
.source "SongDao_Impl.java"

# interfaces
.implements Ljava/util/concurrent/Callable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/multitrack/app/player/data/SongDao_Impl;->byArtist(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
        "Lcom/multitrack/app/player/data/SongEntity;",
        ">;>;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/multitrack/app/player/data/SongDao_Impl;

.field final synthetic val$_statement:Landroidx/room/RoomSQLiteQuery;


# direct methods
.method constructor <init>(Lcom/multitrack/app/player/data/SongDao_Impl;Landroidx/room/RoomSQLiteQuery;)V
    .locals 0
    .param p1, "this$0"    # Lcom/multitrack/app/player/data/SongDao_Impl;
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

    .line 1112
    iput-object p1, p0, Lcom/multitrack/app/player/data/SongDao_Impl$13;->this$0:Lcom/multitrack/app/player/data/SongDao_Impl;

    iput-object p2, p0, Lcom/multitrack/app/player/data/SongDao_Impl$13;->val$_statement:Landroidx/room/RoomSQLiteQuery;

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

    .line 1112
    invoke-virtual {p0}, Lcom/multitrack/app/player/data/SongDao_Impl$13;->call()Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public call()Ljava/util/List;
    .locals 65
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/multitrack/app/player/data/SongEntity;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 1116
    move-object/from16 v1, p0

    iget-object v0, v1, Lcom/multitrack/app/player/data/SongDao_Impl$13;->this$0:Lcom/multitrack/app/player/data/SongDao_Impl;

    invoke-static {v0}, Lcom/multitrack/app/player/data/SongDao_Impl;->-$$Nest$fget__db(Lcom/multitrack/app/player/data/SongDao_Impl;)Landroidx/room/RoomDatabase;

    move-result-object v0

    iget-object v2, v1, Lcom/multitrack/app/player/data/SongDao_Impl$13;->val$_statement:Landroidx/room/RoomSQLiteQuery;

    const/4 v3, 0x0

    const/4 v4, 0x0

    invoke-static {v0, v2, v4, v3}, Landroidx/room/util/DBUtil;->query(Landroidx/room/RoomDatabase;Landroidx/sqlite/db/SupportSQLiteQuery;ZLandroid/os/CancellationSignal;)Landroid/database/Cursor;

    move-result-object v2

    .line 1118
    .local v2, "_cursor":Landroid/database/Cursor;
    :try_start_0
    const-string v0, "id"

    invoke-static {v2, v0}, Landroidx/room/util/CursorUtil;->getColumnIndexOrThrow(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v0

    .line 1119
    .local v0, "_cursorIndexOfId":I
    const-string v3, "uri"

    invoke-static {v2, v3}, Landroidx/room/util/CursorUtil;->getColumnIndexOrThrow(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v3

    .line 1120
    .local v3, "_cursorIndexOfUri":I
    const-string v5, "path"

    invoke-static {v2, v5}, Landroidx/room/util/CursorUtil;->getColumnIndexOrThrow(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v5

    .line 1121
    .local v5, "_cursorIndexOfPath":I
    const-string v6, "folderId"

    invoke-static {v2, v6}, Landroidx/room/util/CursorUtil;->getColumnIndexOrThrow(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v6

    .line 1122
    .local v6, "_cursorIndexOfFolderId":I
    const-string v7, "title"

    invoke-static {v2, v7}, Landroidx/room/util/CursorUtil;->getColumnIndexOrThrow(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v7

    .line 1123
    .local v7, "_cursorIndexOfTitle":I
    const-string v8, "artist"

    invoke-static {v2, v8}, Landroidx/room/util/CursorUtil;->getColumnIndexOrThrow(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v8

    .line 1124
    .local v8, "_cursorIndexOfArtist":I
    const-string v9, "album"

    invoke-static {v2, v9}, Landroidx/room/util/CursorUtil;->getColumnIndexOrThrow(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v9

    .line 1125
    .local v9, "_cursorIndexOfAlbum":I
    const-string v10, "albumArtist"

    invoke-static {v2, v10}, Landroidx/room/util/CursorUtil;->getColumnIndexOrThrow(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v10

    .line 1126
    .local v10, "_cursorIndexOfAlbumArtist":I
    const-string v11, "composer"

    invoke-static {v2, v11}, Landroidx/room/util/CursorUtil;->getColumnIndexOrThrow(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v11

    .line 1127
    .local v11, "_cursorIndexOfComposer":I
    const-string v12, "genre"

    invoke-static {v2, v12}, Landroidx/room/util/CursorUtil;->getColumnIndexOrThrow(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v12

    .line 1128
    .local v12, "_cursorIndexOfGenre":I
    const-string v13, "year"

    invoke-static {v2, v13}, Landroidx/room/util/CursorUtil;->getColumnIndexOrThrow(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v13

    .line 1129
    .local v13, "_cursorIndexOfYear":I
    const-string v14, "track"

    invoke-static {v2, v14}, Landroidx/room/util/CursorUtil;->getColumnIndexOrThrow(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v14

    .line 1130
    .local v14, "_cursorIndexOfTrack":I
    const-string v15, "disc"

    invoke-static {v2, v15}, Landroidx/room/util/CursorUtil;->getColumnIndexOrThrow(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v15

    .line 1131
    .local v15, "_cursorIndexOfDisc":I
    const-string v4, "durationMs"

    invoke-static {v2, v4}, Landroidx/room/util/CursorUtil;->getColumnIndexOrThrow(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v4
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 1132
    .local v4, "_cursorIndexOfDurationMs":I
    :try_start_1
    const-string v1, "sizeBytes"

    invoke-static {v2, v1}, Landroidx/room/util/CursorUtil;->getColumnIndexOrThrow(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v1

    .line 1133
    .local v1, "_cursorIndexOfSizeBytes":I
    move/from16 v16, v1

    .end local v1    # "_cursorIndexOfSizeBytes":I
    .local v16, "_cursorIndexOfSizeBytes":I
    const-string v1, "mtime"

    invoke-static {v2, v1}, Landroidx/room/util/CursorUtil;->getColumnIndexOrThrow(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v1

    .line 1134
    .local v1, "_cursorIndexOfMtime":I
    move/from16 v17, v1

    .end local v1    # "_cursorIndexOfMtime":I
    .local v17, "_cursorIndexOfMtime":I
    const-string v1, "artworkPath"

    invoke-static {v2, v1}, Landroidx/room/util/CursorUtil;->getColumnIndexOrThrow(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v1

    .line 1135
    .local v1, "_cursorIndexOfArtworkPath":I
    move/from16 v18, v1

    .end local v1    # "_cursorIndexOfArtworkPath":I
    .local v18, "_cursorIndexOfArtworkPath":I
    const-string v1, "hasEmbeddedLyrics"

    invoke-static {v2, v1}, Landroidx/room/util/CursorUtil;->getColumnIndexOrThrow(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v1

    .line 1136
    .local v1, "_cursorIndexOfHasEmbeddedLyrics":I
    move/from16 v19, v1

    .end local v1    # "_cursorIndexOfHasEmbeddedLyrics":I
    .local v19, "_cursorIndexOfHasEmbeddedLyrics":I
    const-string v1, "playCount"

    invoke-static {v2, v1}, Landroidx/room/util/CursorUtil;->getColumnIndexOrThrow(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v1

    .line 1137
    .local v1, "_cursorIndexOfPlayCount":I
    move/from16 v20, v1

    .end local v1    # "_cursorIndexOfPlayCount":I
    .local v20, "_cursorIndexOfPlayCount":I
    const-string v1, "skipCount"

    invoke-static {v2, v1}, Landroidx/room/util/CursorUtil;->getColumnIndexOrThrow(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v1

    .line 1138
    .local v1, "_cursorIndexOfSkipCount":I
    move/from16 v21, v1

    .end local v1    # "_cursorIndexOfSkipCount":I
    .local v21, "_cursorIndexOfSkipCount":I
    const-string v1, "lastPlayedAt"

    invoke-static {v2, v1}, Landroidx/room/util/CursorUtil;->getColumnIndexOrThrow(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v1

    .line 1139
    .local v1, "_cursorIndexOfLastPlayedAt":I
    move/from16 v22, v1

    .end local v1    # "_cursorIndexOfLastPlayedAt":I
    .local v22, "_cursorIndexOfLastPlayedAt":I
    const-string v1, "dateAdded"

    invoke-static {v2, v1}, Landroidx/room/util/CursorUtil;->getColumnIndexOrThrow(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v1

    .line 1140
    .local v1, "_cursorIndexOfDateAdded":I
    move/from16 v23, v1

    .end local v1    # "_cursorIndexOfDateAdded":I
    .local v23, "_cursorIndexOfDateAdded":I
    new-instance v1, Ljava/util/ArrayList;

    move/from16 v24, v4

    .end local v4    # "_cursorIndexOfDurationMs":I
    .local v24, "_cursorIndexOfDurationMs":I
    invoke-interface {v2}, Landroid/database/Cursor;->getCount()I

    move-result v4

    invoke-direct {v1, v4}, Ljava/util/ArrayList;-><init>(I)V

    .line 1141
    .local v1, "_result":Ljava/util/List;, "Ljava/util/List<Lcom/multitrack/app/player/data/SongEntity;>;"
    :goto_0
    invoke-interface {v2}, Landroid/database/Cursor;->moveToNext()Z

    move-result v4

    if-eqz v4, :cond_a

    .line 1144
    invoke-interface {v2, v0}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v26

    .line 1146
    .local v26, "_tmpId":J
    invoke-interface {v2, v3}, Landroid/database/Cursor;->isNull(I)Z

    move-result v4

    if-eqz v4, :cond_0

    .line 1147
    const/4 v4, 0x0

    .local v4, "_tmpUri":Ljava/lang/String;
    goto :goto_1

    .line 1149
    .end local v4    # "_tmpUri":Ljava/lang/String;
    :cond_0
    invoke-interface {v2, v3}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v4

    .line 1152
    .restart local v4    # "_tmpUri":Ljava/lang/String;
    :goto_1
    invoke-interface {v2, v5}, Landroid/database/Cursor;->isNull(I)Z

    move-result v25

    if-eqz v25, :cond_1

    .line 1153
    const/16 v25, 0x0

    move-object/from16 v55, v25

    .local v25, "_tmpPath":Ljava/lang/String;
    goto :goto_2

    .line 1155
    .end local v25    # "_tmpPath":Ljava/lang/String;
    :cond_1
    invoke-interface {v2, v5}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v25

    move-object/from16 v55, v25

    .line 1158
    .local v55, "_tmpPath":Ljava/lang/String;
    :goto_2
    invoke-interface {v2, v6}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v30

    .line 1160
    .local v30, "_tmpFolderId":J
    invoke-interface {v2, v7}, Landroid/database/Cursor;->isNull(I)Z

    move-result v25

    if-eqz v25, :cond_2

    .line 1161
    const/16 v25, 0x0

    move-object/from16 v56, v25

    .local v25, "_tmpTitle":Ljava/lang/String;
    goto :goto_3

    .line 1163
    .end local v25    # "_tmpTitle":Ljava/lang/String;
    :cond_2
    invoke-interface {v2, v7}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v25

    move-object/from16 v56, v25

    .line 1166
    .local v56, "_tmpTitle":Ljava/lang/String;
    :goto_3
    invoke-interface {v2, v8}, Landroid/database/Cursor;->isNull(I)Z

    move-result v25

    if-eqz v25, :cond_3

    .line 1167
    const/16 v25, 0x0

    move-object/from16 v57, v25

    .local v25, "_tmpArtist":Ljava/lang/String;
    goto :goto_4

    .line 1169
    .end local v25    # "_tmpArtist":Ljava/lang/String;
    :cond_3
    invoke-interface {v2, v8}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v25

    move-object/from16 v57, v25

    .line 1172
    .local v57, "_tmpArtist":Ljava/lang/String;
    :goto_4
    invoke-interface {v2, v9}, Landroid/database/Cursor;->isNull(I)Z

    move-result v25

    if-eqz v25, :cond_4

    .line 1173
    const/16 v25, 0x0

    move-object/from16 v58, v25

    .local v25, "_tmpAlbum":Ljava/lang/String;
    goto :goto_5

    .line 1175
    .end local v25    # "_tmpAlbum":Ljava/lang/String;
    :cond_4
    invoke-interface {v2, v9}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v25

    move-object/from16 v58, v25

    .line 1178
    .local v58, "_tmpAlbum":Ljava/lang/String;
    :goto_5
    invoke-interface {v2, v10}, Landroid/database/Cursor;->isNull(I)Z

    move-result v25

    if-eqz v25, :cond_5

    .line 1179
    const/16 v25, 0x0

    move-object/from16 v59, v25

    .local v25, "_tmpAlbumArtist":Ljava/lang/String;
    goto :goto_6

    .line 1181
    .end local v25    # "_tmpAlbumArtist":Ljava/lang/String;
    :cond_5
    invoke-interface {v2, v10}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v25

    move-object/from16 v59, v25

    .line 1184
    .local v59, "_tmpAlbumArtist":Ljava/lang/String;
    :goto_6
    invoke-interface {v2, v11}, Landroid/database/Cursor;->isNull(I)Z

    move-result v25

    if-eqz v25, :cond_6

    .line 1185
    const/16 v25, 0x0

    move-object/from16 v60, v25

    .local v25, "_tmpComposer":Ljava/lang/String;
    goto :goto_7

    .line 1187
    .end local v25    # "_tmpComposer":Ljava/lang/String;
    :cond_6
    invoke-interface {v2, v11}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v25

    move-object/from16 v60, v25

    .line 1190
    .local v60, "_tmpComposer":Ljava/lang/String;
    :goto_7
    invoke-interface {v2, v12}, Landroid/database/Cursor;->isNull(I)Z

    move-result v25

    if-eqz v25, :cond_7

    .line 1191
    const/16 v25, 0x0

    move-object/from16 v61, v25

    .local v25, "_tmpGenre":Ljava/lang/String;
    goto :goto_8

    .line 1193
    .end local v25    # "_tmpGenre":Ljava/lang/String;
    :cond_7
    invoke-interface {v2, v12}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v25

    move-object/from16 v61, v25

    .line 1196
    .local v61, "_tmpGenre":Ljava/lang/String;
    :goto_8
    invoke-interface {v2, v13}, Landroid/database/Cursor;->getInt(I)I

    move-result v38

    .line 1198
    .local v38, "_tmpYear":I
    invoke-interface {v2, v14}, Landroid/database/Cursor;->getInt(I)I

    move-result v39

    .line 1200
    .local v39, "_tmpTrack":I
    invoke-interface {v2, v15}, Landroid/database/Cursor;->getInt(I)I

    move-result v40

    .line 1202
    .local v40, "_tmpDisc":I
    move/from16 v62, v0

    move/from16 v0, v24

    .end local v24    # "_cursorIndexOfDurationMs":I
    .local v0, "_cursorIndexOfDurationMs":I
    .local v62, "_cursorIndexOfId":I
    invoke-interface {v2, v0}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v41

    .line 1204
    .local v41, "_tmpDurationMs":J
    move/from16 v24, v0

    move/from16 v0, v16

    .end local v16    # "_cursorIndexOfSizeBytes":I
    .local v0, "_cursorIndexOfSizeBytes":I
    .restart local v24    # "_cursorIndexOfDurationMs":I
    invoke-interface {v2, v0}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v43

    .line 1206
    .local v43, "_tmpSizeBytes":J
    move/from16 v16, v0

    move/from16 v0, v17

    .end local v17    # "_cursorIndexOfMtime":I
    .local v0, "_cursorIndexOfMtime":I
    .restart local v16    # "_cursorIndexOfSizeBytes":I
    invoke-interface {v2, v0}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v45

    .line 1208
    .local v45, "_tmpMtime":J
    move/from16 v17, v0

    move/from16 v0, v18

    .end local v18    # "_cursorIndexOfArtworkPath":I
    .local v0, "_cursorIndexOfArtworkPath":I
    .restart local v17    # "_cursorIndexOfMtime":I
    invoke-interface {v2, v0}, Landroid/database/Cursor;->isNull(I)Z

    move-result v18

    if-eqz v18, :cond_8

    .line 1209
    const/16 v18, 0x0

    .local v18, "_tmpArtworkPath":Ljava/lang/String;
    goto :goto_9

    .line 1211
    .end local v18    # "_tmpArtworkPath":Ljava/lang/String;
    :cond_8
    invoke-interface {v2, v0}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v18

    .line 1215
    .restart local v18    # "_tmpArtworkPath":Ljava/lang/String;
    :goto_9
    move/from16 v63, v0

    move/from16 v0, v19

    .end local v19    # "_cursorIndexOfHasEmbeddedLyrics":I
    .local v0, "_cursorIndexOfHasEmbeddedLyrics":I
    .local v63, "_cursorIndexOfArtworkPath":I
    invoke-interface {v2, v0}, Landroid/database/Cursor;->getInt(I)I

    move-result v19

    .line 1216
    .local v19, "_tmp":I
    if-eqz v19, :cond_9

    const/16 v25, 0x1

    move/from16 v48, v25

    goto :goto_a

    :cond_9
    const/16 v48, 0x0

    .line 1218
    .local v48, "_tmpHasEmbeddedLyrics":Z
    :goto_a
    move/from16 v64, v0

    move/from16 v0, v20

    .end local v20    # "_cursorIndexOfPlayCount":I
    .local v0, "_cursorIndexOfPlayCount":I
    .local v64, "_cursorIndexOfHasEmbeddedLyrics":I
    invoke-interface {v2, v0}, Landroid/database/Cursor;->getInt(I)I

    move-result v49

    .line 1220
    .local v49, "_tmpPlayCount":I
    move/from16 v20, v0

    move/from16 v0, v21

    .end local v21    # "_cursorIndexOfSkipCount":I
    .local v0, "_cursorIndexOfSkipCount":I
    .restart local v20    # "_cursorIndexOfPlayCount":I
    invoke-interface {v2, v0}, Landroid/database/Cursor;->getInt(I)I

    move-result v50

    .line 1222
    .local v50, "_tmpSkipCount":I
    move/from16 v21, v0

    move/from16 v0, v22

    .end local v22    # "_cursorIndexOfLastPlayedAt":I
    .local v0, "_cursorIndexOfLastPlayedAt":I
    .restart local v21    # "_cursorIndexOfSkipCount":I
    invoke-interface {v2, v0}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v51

    .line 1224
    .local v51, "_tmpLastPlayedAt":J
    move/from16 v22, v0

    move/from16 v0, v23

    .end local v23    # "_cursorIndexOfDateAdded":I
    .local v0, "_cursorIndexOfDateAdded":I
    .restart local v22    # "_cursorIndexOfLastPlayedAt":I
    invoke-interface {v2, v0}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v53

    .line 1225
    .local v53, "_tmpDateAdded":J
    new-instance v23, Lcom/multitrack/app/player/data/SongEntity;

    move-object/from16 v25, v23

    move-object/from16 v28, v4

    move-object/from16 v29, v55

    move-object/from16 v32, v56

    move-object/from16 v33, v57

    move-object/from16 v34, v58

    move-object/from16 v35, v59

    move-object/from16 v36, v60

    move-object/from16 v37, v61

    move-object/from16 v47, v18

    invoke-direct/range {v25 .. v54}, Lcom/multitrack/app/player/data/SongEntity;-><init>(JLjava/lang/String;Ljava/lang/String;JLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IIIJJJLjava/lang/String;ZIIJJ)V

    move-object/from16 v25, v23

    .line 1226
    .local v25, "_item":Lcom/multitrack/app/player/data/SongEntity;
    move/from16 v23, v0

    move-object/from16 v0, v25

    .end local v25    # "_item":Lcom/multitrack/app/player/data/SongEntity;
    .local v0, "_item":Lcom/multitrack/app/player/data/SongEntity;
    .restart local v23    # "_cursorIndexOfDateAdded":I
    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 1227
    move/from16 v0, v62

    move/from16 v18, v63

    move/from16 v19, v64

    .end local v0    # "_item":Lcom/multitrack/app/player/data/SongEntity;
    .end local v4    # "_tmpUri":Ljava/lang/String;
    .end local v18    # "_tmpArtworkPath":Ljava/lang/String;
    .end local v19    # "_tmp":I
    .end local v26    # "_tmpId":J
    .end local v30    # "_tmpFolderId":J
    .end local v38    # "_tmpYear":I
    .end local v39    # "_tmpTrack":I
    .end local v40    # "_tmpDisc":I
    .end local v41    # "_tmpDurationMs":J
    .end local v43    # "_tmpSizeBytes":J
    .end local v45    # "_tmpMtime":J
    .end local v48    # "_tmpHasEmbeddedLyrics":Z
    .end local v49    # "_tmpPlayCount":I
    .end local v50    # "_tmpSkipCount":I
    .end local v51    # "_tmpLastPlayedAt":J
    .end local v53    # "_tmpDateAdded":J
    .end local v55    # "_tmpPath":Ljava/lang/String;
    .end local v56    # "_tmpTitle":Ljava/lang/String;
    .end local v57    # "_tmpArtist":Ljava/lang/String;
    .end local v58    # "_tmpAlbum":Ljava/lang/String;
    .end local v59    # "_tmpAlbumArtist":Ljava/lang/String;
    .end local v60    # "_tmpComposer":Ljava/lang/String;
    .end local v61    # "_tmpGenre":Ljava/lang/String;
    goto/16 :goto_0

    .line 1228
    .end local v62    # "_cursorIndexOfId":I
    .end local v63    # "_cursorIndexOfArtworkPath":I
    .end local v64    # "_cursorIndexOfHasEmbeddedLyrics":I
    .local v0, "_cursorIndexOfId":I
    .local v18, "_cursorIndexOfArtworkPath":I
    .local v19, "_cursorIndexOfHasEmbeddedLyrics":I
    :cond_a
    move/from16 v62, v0

    .line 1230
    .end local v0    # "_cursorIndexOfId":I
    .restart local v62    # "_cursorIndexOfId":I
    invoke-interface {v2}, Landroid/database/Cursor;->close()V

    .line 1231
    move-object/from16 v4, p0

    iget-object v0, v4, Lcom/multitrack/app/player/data/SongDao_Impl$13;->val$_statement:Landroidx/room/RoomSQLiteQuery;

    invoke-virtual {v0}, Landroidx/room/RoomSQLiteQuery;->release()V

    .line 1228
    return-object v1

    .line 1230
    .end local v1    # "_result":Ljava/util/List;, "Ljava/util/List<Lcom/multitrack/app/player/data/SongEntity;>;"
    .end local v3    # "_cursorIndexOfUri":I
    .end local v5    # "_cursorIndexOfPath":I
    .end local v6    # "_cursorIndexOfFolderId":I
    .end local v7    # "_cursorIndexOfTitle":I
    .end local v8    # "_cursorIndexOfArtist":I
    .end local v9    # "_cursorIndexOfAlbum":I
    .end local v10    # "_cursorIndexOfAlbumArtist":I
    .end local v11    # "_cursorIndexOfComposer":I
    .end local v12    # "_cursorIndexOfGenre":I
    .end local v13    # "_cursorIndexOfYear":I
    .end local v14    # "_cursorIndexOfTrack":I
    .end local v15    # "_cursorIndexOfDisc":I
    .end local v16    # "_cursorIndexOfSizeBytes":I
    .end local v17    # "_cursorIndexOfMtime":I
    .end local v18    # "_cursorIndexOfArtworkPath":I
    .end local v19    # "_cursorIndexOfHasEmbeddedLyrics":I
    .end local v20    # "_cursorIndexOfPlayCount":I
    .end local v21    # "_cursorIndexOfSkipCount":I
    .end local v22    # "_cursorIndexOfLastPlayedAt":I
    .end local v23    # "_cursorIndexOfDateAdded":I
    .end local v24    # "_cursorIndexOfDurationMs":I
    .end local v62    # "_cursorIndexOfId":I
    :catchall_0
    move-exception v0

    move-object/from16 v4, p0

    goto :goto_b

    :catchall_1
    move-exception v0

    move-object v4, v1

    :goto_b
    invoke-interface {v2}, Landroid/database/Cursor;->close()V

    .line 1231
    iget-object v1, v4, Lcom/multitrack/app/player/data/SongDao_Impl$13;->val$_statement:Landroidx/room/RoomSQLiteQuery;

    invoke-virtual {v1}, Landroidx/room/RoomSQLiteQuery;->release()V

    .line 1232
    throw v0
.end method
