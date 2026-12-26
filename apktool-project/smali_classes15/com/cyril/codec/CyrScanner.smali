.class public final Lcom/cyril/codec/CyrScanner;
.super Ljava/lang/Object;
.source "CyrScanner.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/cyril/codec/CyrScanner$Item;,
        Lcom/cyril/codec/CyrScanner$Progress;,
        Lcom/cyril/codec/CyrScanner$OnFound;,
        Lcom/cyril/codec/CyrScanner$Stop;
    }
.end annotation


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 54
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static externalRoot()Ljava/io/File;
    .locals 1

    .line 187
    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v0

    .line 188
    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return-object v0
.end method

.method public static human(J)Ljava/lang/String;
    .locals 3

    .line 61
    const-wide/16 v0, 0x400

    cmp-long v0, p0, v0

    if-gez v0, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0, p1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, " B"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 62
    :cond_0
    const-wide/32 v0, 0x100000

    cmp-long v0, p0, v0

    if-gez v0, :cond_1

    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    long-to-double p0, p0

    const-wide/high16 v1, 0x4090000000000000L    # 1024.0

    div-double/2addr p0, v1

    invoke-static {p0, p1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string p1, "%.1f KB"

    invoke-static {v0, p1, p0}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 63
    :cond_1
    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    long-to-double p0, p0

    const-wide/high16 v1, 0x4130000000000000L    # 1048576.0

    div-double/2addr p0, v1

    invoke-static {p0, p1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string p1, "%.1f MB"

    invoke-static {v0, p1, p0}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static isCyr(Ljava/lang/String;)Z
    .locals 1

    .line 57
    if-eqz p0, :cond_0

    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {p0, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    const-string v0, ".cyr"

    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public static mimeOf(Landroid/net/Uri;)Ljava/lang/String;
    .locals 1

    .line 192
    invoke-virtual {p0}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Landroid/webkit/MimeTypeMap;->getFileExtensionFromUrl(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 193
    if-nez p0, :cond_0

    const/4 p0, 0x0

    goto :goto_0

    :cond_0
    invoke-static {}, Landroid/webkit/MimeTypeMap;->getSingleton()Landroid/webkit/MimeTypeMap;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/webkit/MimeTypeMap;->getMimeTypeFromExtension(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    :goto_0
    return-object p0
.end method

.method public static scanDirectory(Ljava/io/File;ILcom/cyril/codec/CyrScanner$Progress;)Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/File;",
            "I",
            "Lcom/cyril/codec/CyrScanner$Progress;",
            ")",
            "Ljava/util/List<",
            "Lcom/cyril/codec/CyrScanner$Item;",
            ">;"
        }
    .end annotation

    .line 93
    const/4 v0, 0x0

    invoke-static {p0, p1, p2, v0, v0}, Lcom/cyril/codec/CyrScanner;->scanDirectory(Ljava/io/File;ILcom/cyril/codec/CyrScanner$Progress;Lcom/cyril/codec/CyrScanner$OnFound;Lcom/cyril/codec/CyrScanner$Stop;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public static scanDirectory(Ljava/io/File;ILcom/cyril/codec/CyrScanner$Progress;Lcom/cyril/codec/CyrScanner$OnFound;Lcom/cyril/codec/CyrScanner$Stop;)Ljava/util/List;
    .locals 21
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/File;",
            "I",
            "Lcom/cyril/codec/CyrScanner$Progress;",
            "Lcom/cyril/codec/CyrScanner$OnFound;",
            "Lcom/cyril/codec/CyrScanner$Stop;",
            ")",
            "Ljava/util/List<",
            "Lcom/cyril/codec/CyrScanner$Item;",
            ">;"
        }
    .end annotation

    .line 102
    move-object/from16 v0, p0

    move/from16 v1, p1

    move-object/from16 v2, p2

    move-object/from16 v3, p3

    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    .line 103
    new-instance v5, Ljava/util/HashSet;

    invoke-direct {v5}, Ljava/util/HashSet;-><init>()V

    .line 104
    new-instance v6, Ljava/util/ArrayDeque;

    invoke-direct {v6}, Ljava/util/ArrayDeque;-><init>()V

    .line 105
    if-eqz v0, :cond_0

    invoke-virtual/range {p0 .. p0}, Ljava/io/File;->exists()Z

    move-result v7

    if-eqz v7, :cond_0

    invoke-virtual {v6, v0}, Ljava/util/ArrayDeque;->add(Ljava/lang/Object;)Z

    .line 106
    :cond_0
    const/4 v0, 0x0

    move v7, v0

    .line 107
    :goto_0
    invoke-virtual {v6}, Ljava/util/ArrayDeque;->isEmpty()Z

    move-result v8

    if-nez v8, :cond_b

    if-ge v7, v1, :cond_b

    .line 108
    if-eqz p4, :cond_1

    invoke-interface/range {p4 .. p4}, Lcom/cyril/codec/CyrScanner$Stop;->stopped()Z

    move-result v8

    if-eqz v8, :cond_1

    goto/16 :goto_4

    .line 109
    :cond_1
    invoke-virtual {v6}, Ljava/util/ArrayDeque;->poll()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/io/File;

    .line 110
    invoke-virtual {v8}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v8

    .line 111
    if-nez v8, :cond_2

    goto :goto_0

    .line 112
    :cond_2
    array-length v9, v8

    move v10, v0

    :goto_1
    if-ge v10, v9, :cond_a

    aget-object v11, v8, v10

    .line 113
    if-lt v7, v1, :cond_3

    goto/16 :goto_3

    .line 114
    :cond_3
    if-eqz p4, :cond_4

    invoke-interface/range {p4 .. p4}, Lcom/cyril/codec/CyrScanner$Stop;->stopped()Z

    move-result v12

    if-eqz v12, :cond_4

    goto/16 :goto_3

    .line 115
    :cond_4
    invoke-virtual {v11}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v15

    .line 116
    const-string v12, "."

    invoke-virtual {v15, v12}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v12

    if-eqz v12, :cond_5

    goto :goto_2

    .line 117
    :cond_5
    invoke-virtual {v11}, Ljava/io/File;->isDirectory()Z

    move-result v12

    if-eqz v12, :cond_7

    .line 118
    const-string v12, "Android"

    invoke-virtual {v15, v12}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v12

    if-nez v12, :cond_9

    const-string v12, "obb"

    invoke-virtual {v15, v12}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v12

    if-nez v12, :cond_9

    const-string v12, "LOST.DIR"

    invoke-virtual {v15, v12}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v12

    if-eqz v12, :cond_6

    goto :goto_2

    .line 119
    :cond_6
    invoke-virtual {v6, v11}, Ljava/util/ArrayDeque;->add(Ljava/lang/Object;)Z

    goto :goto_2

    .line 121
    :cond_7
    add-int/lit8 v7, v7, 0x1

    .line 122
    invoke-static {v15}, Lcom/cyril/codec/CyrScanner;->isCyr(Ljava/lang/String;)Z

    move-result v12

    if-eqz v12, :cond_9

    .line 123
    invoke-virtual {v11}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v12

    .line 124
    invoke-interface {v5, v12}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result v13

    if-eqz v13, :cond_9

    .line 125
    new-instance v14, Lcom/cyril/codec/CyrScanner$Item;

    invoke-static {v11}, Landroid/net/Uri;->fromFile(Ljava/io/File;)Landroid/net/Uri;

    move-result-object v16

    invoke-virtual {v11}, Ljava/io/File;->length()J

    move-result-wide v17

    invoke-virtual {v11}, Ljava/io/File;->lastModified()J

    move-result-wide v19

    move-object v13, v14

    move-object v11, v14

    move-object/from16 v14, v16

    move-wide/from16 v16, v17

    move-wide/from16 v18, v19

    invoke-direct/range {v13 .. v19}, Lcom/cyril/codec/CyrScanner$Item;-><init>(Landroid/net/Uri;Ljava/lang/String;JJ)V

    .line 126
    invoke-interface {v4, v11}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 127
    if-eqz v2, :cond_8

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v13

    invoke-interface {v2, v13, v12}, Lcom/cyril/codec/CyrScanner$Progress;->onProgress(ILjava/lang/String;)V

    .line 128
    :cond_8
    if-eqz v3, :cond_9

    invoke-interface {v3, v11}, Lcom/cyril/codec/CyrScanner$OnFound;->onFound(Lcom/cyril/codec/CyrScanner$Item;)V

    .line 112
    :cond_9
    :goto_2
    add-int/lit8 v10, v10, 0x1

    goto/16 :goto_1

    .line 133
    :cond_a
    :goto_3
    goto/16 :goto_0

    .line 134
    :cond_b
    :goto_4
    return-object v4
.end method

.method public static scanMediaStore(Landroid/content/Context;)Ljava/util/List;
    .locals 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            ")",
            "Ljava/util/List<",
            "Lcom/cyril/codec/CyrScanner$Item;",
            ">;"
        }
    .end annotation

    .line 68
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 69
    const-string v1, "external"

    invoke-static {v1}, Landroid/provider/MediaStore$Files;->getContentUri(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    .line 70
    const-string v2, "_size"

    const-string v3, "date_modified"

    const-string v4, "_id"

    const-string v5, "_display_name"

    filled-new-array {v4, v5, v2, v3}, [Ljava/lang/String;

    move-result-object v4

    .line 72
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    const-string v5, "_display_name LIKE ?"

    const-string p0, "%.cyr"

    filled-new-array {p0}, [Ljava/lang/String;

    move-result-object v6

    const-string v7, "date_modified DESC"

    move-object v3, v1

    invoke-virtual/range {v2 .. v7}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 75
    if-eqz p0, :cond_2

    .line 76
    :goto_0
    :try_start_1
    invoke-interface {p0}, Landroid/database/Cursor;->moveToNext()Z

    move-result v2

    if-eqz v2, :cond_2

    .line 77
    const/4 v2, 0x1

    invoke-interface {p0, v2}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v5

    .line 78
    invoke-static {v5}, Lcom/cyril/codec/CyrScanner;->isCyr(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_0

    goto :goto_0

    .line 79
    :cond_0
    const/4 v2, 0x0

    invoke-interface {p0, v2}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v2

    .line 80
    new-instance v10, Lcom/cyril/codec/CyrScanner$Item;

    invoke-static {v2, v3}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/net/Uri;->withAppendedPath(Landroid/net/Uri;Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v4

    const/4 v2, 0x2

    invoke-interface {p0, v2}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v6

    const/4 v2, 0x3

    invoke-interface {p0, v2}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v8

    move-object v3, v10

    invoke-direct/range {v3 .. v9}, Lcom/cyril/codec/CyrScanner$Item;-><init>(Landroid/net/Uri;Ljava/lang/String;JJ)V

    invoke-interface {v0, v10}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 81
    goto :goto_0

    .line 72
    :catchall_0
    move-exception v1

    if-eqz p0, :cond_1

    :try_start_2
    invoke-interface {p0}, Landroid/database/Cursor;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception p0

    :try_start_3
    invoke-virtual {v1, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_1
    :goto_1
    throw v1

    .line 83
    :cond_2
    if-eqz p0, :cond_3

    invoke-interface {p0}, Landroid/database/Cursor;->close()V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_0

    .line 84
    :cond_3
    goto :goto_2

    .line 83
    :catch_0
    move-exception p0

    .line 85
    :goto_2
    return-object v0
.end method

.method public static scanTree(Landroid/content/Context;Landroid/net/Uri;Lcom/cyril/codec/CyrScanner$Progress;)Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Landroid/net/Uri;",
            "Lcom/cyril/codec/CyrScanner$Progress;",
            ")",
            "Ljava/util/List<",
            "Lcom/cyril/codec/CyrScanner$Item;",
            ">;"
        }
    .end annotation

    .line 139
    const/4 v0, 0x0

    invoke-static {p0, p1, p2, v0, v0}, Lcom/cyril/codec/CyrScanner;->scanTree(Landroid/content/Context;Landroid/net/Uri;Lcom/cyril/codec/CyrScanner$Progress;Lcom/cyril/codec/CyrScanner$OnFound;Lcom/cyril/codec/CyrScanner$Stop;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public static scanTree(Landroid/content/Context;Landroid/net/Uri;Lcom/cyril/codec/CyrScanner$Progress;Lcom/cyril/codec/CyrScanner$OnFound;Lcom/cyril/codec/CyrScanner$Stop;)Ljava/util/List;
    .locals 22
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Landroid/net/Uri;",
            "Lcom/cyril/codec/CyrScanner$Progress;",
            "Lcom/cyril/codec/CyrScanner$OnFound;",
            "Lcom/cyril/codec/CyrScanner$Stop;",
            ")",
            "Ljava/util/List<",
            "Lcom/cyril/codec/CyrScanner$Item;",
            ">;"
        }
    .end annotation

    .line 144
    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move-object/from16 v3, p3

    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    .line 145
    invoke-virtual/range {p0 .. p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v11

    .line 146
    new-instance v12, Ljava/util/ArrayDeque;

    invoke-direct {v12}, Ljava/util/ArrayDeque;-><init>()V

    .line 148
    :try_start_0
    invoke-static/range {p1 .. p1}, Landroid/provider/DocumentsContract;->getTreeDocumentId(Landroid/net/Uri;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v12, v0}, Ljava/util/ArrayDeque;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    .line 151
    nop

    .line 152
    const/4 v13, 0x0

    move v0, v13

    .line 153
    :goto_0
    invoke-virtual {v12}, Ljava/util/ArrayDeque;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_b

    add-int/lit8 v14, v0, 0x1

    const/16 v5, 0xfa0

    if-ge v0, v5, :cond_b

    .line 154
    if-eqz p4, :cond_0

    invoke-interface/range {p4 .. p4}, Lcom/cyril/codec/CyrScanner$Stop;->stopped()Z

    move-result v0

    if-eqz v0, :cond_0

    goto/16 :goto_8

    .line 155
    :cond_0
    invoke-virtual {v12}, Ljava/util/ArrayDeque;->poll()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 156
    invoke-static {v1, v0}, Landroid/provider/DocumentsContract;->buildChildDocumentsUriUsingTree(Landroid/net/Uri;Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v6

    .line 157
    const-string v0, "_size"

    const-string v5, "last_modified"

    const-string v7, "document_id"

    const-string v8, "_display_name"

    const-string v9, "mime_type"

    filled-new-array {v7, v8, v9, v0, v5}, [Ljava/lang/String;

    move-result-object v7

    .line 162
    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v8, 0x0

    move-object v5, v11

    :try_start_1
    invoke-virtual/range {v5 .. v10}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v5

    .line 163
    if-nez v5, :cond_2

    .line 179
    if-eqz v5, :cond_1

    invoke-interface {v5}, Landroid/database/Cursor;->close()V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    .line 163
    :cond_1
    goto/16 :goto_7

    .line 164
    :cond_2
    :goto_1
    :try_start_2
    invoke-interface {v5}, Landroid/database/Cursor;->moveToNext()Z

    move-result v0

    if-eqz v0, :cond_8

    .line 165
    invoke-interface {v5, v13}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v0

    .line 166
    const/4 v6, 0x1

    invoke-interface {v5, v6}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v6

    .line 167
    const/4 v7, 0x2

    invoke-interface {v5, v7}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v7

    .line 168
    const/4 v8, 0x3

    invoke-interface {v5, v8}, Landroid/database/Cursor;->isNull(I)Z

    move-result v9

    const-wide/16 v15, 0x0

    if-eqz v9, :cond_3

    move-wide/from16 v18, v15

    goto :goto_2

    :cond_3
    invoke-interface {v5, v8}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v8

    move-wide/from16 v18, v8

    .line 169
    :goto_2
    const/4 v8, 0x4

    invoke-interface {v5, v8}, Landroid/database/Cursor;->isNull(I)Z

    move-result v9

    if-eqz v9, :cond_4

    move-wide/from16 v20, v15

    goto :goto_3

    :cond_4
    invoke-interface {v5, v8}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v8

    move-wide/from16 v20, v8

    .line 170
    :goto_3
    const-string v8, "vnd.android.document/directory"

    invoke-virtual {v8, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_5

    .line 171
    invoke-virtual {v12, v0}, Ljava/util/ArrayDeque;->add(Ljava/lang/Object;)Z

    goto :goto_4

    .line 172
    :cond_5
    invoke-static {v6}, Lcom/cyril/codec/CyrScanner;->isCyr(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_7

    .line 173
    new-instance v7, Lcom/cyril/codec/CyrScanner$Item;

    invoke-static {v1, v0}, Landroid/provider/DocumentsContract;->buildDocumentUriUsingTree(Landroid/net/Uri;Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v16

    move-object v15, v7

    move-object/from16 v17, v6

    invoke-direct/range {v15 .. v21}, Lcom/cyril/codec/CyrScanner$Item;-><init>(Landroid/net/Uri;Ljava/lang/String;JJ)V

    .line 174
    invoke-interface {v4, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 175
    if-eqz v2, :cond_6

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v0

    invoke-interface {v2, v0, v6}, Lcom/cyril/codec/CyrScanner$Progress;->onProgress(ILjava/lang/String;)V

    .line 176
    :cond_6
    if-eqz v3, :cond_7

    invoke-interface {v3, v7}, Lcom/cyril/codec/CyrScanner$OnFound;->onFound(Lcom/cyril/codec/CyrScanner$Item;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 178
    :cond_7
    :goto_4
    goto :goto_1

    .line 179
    :cond_8
    if-eqz v5, :cond_9

    :try_start_3
    invoke-interface {v5}, Landroid/database/Cursor;->close()V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_0

    .line 180
    :cond_9
    goto :goto_6

    .line 162
    :catchall_0
    move-exception v0

    move-object v6, v0

    if-eqz v5, :cond_a

    :try_start_4
    invoke-interface {v5}, Landroid/database/Cursor;->close()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    goto :goto_5

    :catchall_1
    move-exception v0

    move-object v5, v0

    :try_start_5
    invoke-virtual {v6, v5}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_a
    :goto_5
    throw v6
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_0

    .line 179
    :catch_0
    move-exception v0

    .line 181
    :goto_6
    nop

    .line 153
    :goto_7
    move v0, v14

    goto/16 :goto_0

    .line 182
    :cond_b
    :goto_8
    return-object v4

    .line 149
    :catch_1
    move-exception v0

    .line 150
    return-object v4
.end method
