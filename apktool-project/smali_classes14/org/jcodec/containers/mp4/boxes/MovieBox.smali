.class public Lorg/jcodec/containers/mp4/boxes/MovieBox;
.super Lorg/jcodec/containers/mp4/boxes/NodeBox;
.source "MovieBox.java"


# direct methods
.method public constructor <init>(Lorg/jcodec/containers/mp4/boxes/Header;)V
    .locals 0
    .param p1, "atom"    # Lorg/jcodec/containers/mp4/boxes/Header;

    .line 19
    invoke-direct {p0, p1}, Lorg/jcodec/containers/mp4/boxes/NodeBox;-><init>(Lorg/jcodec/containers/mp4/boxes/Header;)V

    .line 20
    return-void
.end method

.method public static createMovieBox()Lorg/jcodec/containers/mp4/boxes/MovieBox;
    .locals 3

    .line 27
    new-instance v0, Lorg/jcodec/containers/mp4/boxes/MovieBox;

    new-instance v1, Lorg/jcodec/containers/mp4/boxes/Header;

    invoke-static {}, Lorg/jcodec/containers/mp4/boxes/MovieBox;->fourcc()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Lorg/jcodec/containers/mp4/boxes/Header;-><init>(Ljava/lang/String;)V

    invoke-direct {v0, v1}, Lorg/jcodec/containers/mp4/boxes/MovieBox;-><init>(Lorg/jcodec/containers/mp4/boxes/Header;)V

    return-object v0
.end method

.method public static fourcc()Ljava/lang/String;
    .locals 1

    .line 23
    const-string v0, "moov"

    return-object v0
.end method

.method private setTimescale(I)V
    .locals 2
    .param p1, "newTs"    # I

    .line 85
    const-class v0, Lorg/jcodec/containers/mp4/boxes/MovieHeaderBox;

    const-string v1, "mvhd"

    invoke-static {p0, v0, v1}, Lorg/jcodec/containers/mp4/boxes/NodeBox;->findFirst(Lorg/jcodec/containers/mp4/boxes/NodeBox;Ljava/lang/Class;Ljava/lang/String;)Lorg/jcodec/containers/mp4/boxes/Box;

    move-result-object v0

    check-cast v0, Lorg/jcodec/containers/mp4/boxes/MovieHeaderBox;

    invoke-virtual {v0, p1}, Lorg/jcodec/containers/mp4/boxes/MovieHeaderBox;->setTimescale(I)V

    .line 86
    return-void
.end method


# virtual methods
.method public appendTrack(Lorg/jcodec/containers/mp4/boxes/TrakBox;)V
    .locals 2
    .param p1, "newTrack"    # Lorg/jcodec/containers/mp4/boxes/TrakBox;

    .line 129
    invoke-virtual {p1}, Lorg/jcodec/containers/mp4/boxes/TrakBox;->getTrackHeader()Lorg/jcodec/containers/mp4/boxes/TrackHeaderBox;

    move-result-object v0

    invoke-virtual {p0}, Lorg/jcodec/containers/mp4/boxes/MovieBox;->getMovieHeader()Lorg/jcodec/containers/mp4/boxes/MovieHeaderBox;

    move-result-object v1

    invoke-virtual {v1}, Lorg/jcodec/containers/mp4/boxes/MovieHeaderBox;->getNextTrackId()I

    move-result v1

    invoke-virtual {v0, v1}, Lorg/jcodec/containers/mp4/boxes/TrackHeaderBox;->setNo(I)V

    .line 130
    invoke-virtual {p0}, Lorg/jcodec/containers/mp4/boxes/MovieBox;->getMovieHeader()Lorg/jcodec/containers/mp4/boxes/MovieHeaderBox;

    move-result-object v0

    invoke-virtual {p0}, Lorg/jcodec/containers/mp4/boxes/MovieBox;->getMovieHeader()Lorg/jcodec/containers/mp4/boxes/MovieHeaderBox;

    move-result-object v1

    invoke-virtual {v1}, Lorg/jcodec/containers/mp4/boxes/MovieHeaderBox;->getNextTrackId()I

    move-result v1

    add-int/lit8 v1, v1, 0x1

    invoke-virtual {v0, v1}, Lorg/jcodec/containers/mp4/boxes/MovieHeaderBox;->setNextTrackId(I)V

    .line 131
    iget-object v0, p0, Lorg/jcodec/containers/mp4/boxes/MovieBox;->boxes:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 132
    return-void
.end method

.method public fixTimescale(I)V
    .locals 14
    .param p1, "newTs"    # I

    .line 63
    invoke-virtual {p0}, Lorg/jcodec/containers/mp4/boxes/MovieBox;->getTimescale()I

    move-result v0

    .line 64
    .local v0, "oldTs":I
    invoke-direct {p0, p1}, Lorg/jcodec/containers/mp4/boxes/MovieBox;->setTimescale(I)V

    .line 66
    invoke-virtual {p0}, Lorg/jcodec/containers/mp4/boxes/MovieBox;->getTracks()[Lorg/jcodec/containers/mp4/boxes/TrakBox;

    move-result-object v1

    .line 67
    .local v1, "tracks":[Lorg/jcodec/containers/mp4/boxes/TrakBox;
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_0
    array-length v3, v1

    if-ge v2, v3, :cond_2

    .line 68
    aget-object v3, v1, v2

    .line 69
    .local v3, "trakBox":Lorg/jcodec/containers/mp4/boxes/TrakBox;
    invoke-virtual {v3}, Lorg/jcodec/containers/mp4/boxes/TrakBox;->getDuration()J

    move-result-wide v4

    int-to-long v6, v0

    invoke-virtual {p0, v4, v5, v6, v7}, Lorg/jcodec/containers/mp4/boxes/MovieBox;->rescale(JJ)J

    move-result-wide v4

    invoke-virtual {v3, v4, v5}, Lorg/jcodec/containers/mp4/boxes/TrakBox;->setDuration(J)V

    .line 71
    invoke-virtual {v3}, Lorg/jcodec/containers/mp4/boxes/TrakBox;->getEdits()Ljava/util/List;

    move-result-object v4

    .line 72
    .local v4, "edits":Ljava/util/List;, "Ljava/util/List<Lorg/jcodec/containers/mp4/boxes/Edit;>;"
    if-nez v4, :cond_0

    .line 73
    goto :goto_2

    .line 74
    :cond_0
    invoke-interface {v4}, Ljava/util/List;->listIterator()Ljava/util/ListIterator;

    move-result-object v5

    .line 75
    .local v5, "lit":Ljava/util/ListIterator;, "Ljava/util/ListIterator<Lorg/jcodec/containers/mp4/boxes/Edit;>;"
    :goto_1
    invoke-interface {v5}, Ljava/util/ListIterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_1

    .line 76
    invoke-interface {v5}, Ljava/util/ListIterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lorg/jcodec/containers/mp4/boxes/Edit;

    .line 77
    .local v6, "edit":Lorg/jcodec/containers/mp4/boxes/Edit;
    new-instance v13, Lorg/jcodec/containers/mp4/boxes/Edit;

    invoke-virtual {v6}, Lorg/jcodec/containers/mp4/boxes/Edit;->getDuration()J

    move-result-wide v7

    int-to-long v9, v0

    invoke-virtual {p0, v7, v8, v9, v10}, Lorg/jcodec/containers/mp4/boxes/MovieBox;->rescale(JJ)J

    move-result-wide v8

    invoke-virtual {v6}, Lorg/jcodec/containers/mp4/boxes/Edit;->getMediaTime()J

    move-result-wide v10

    invoke-virtual {v6}, Lorg/jcodec/containers/mp4/boxes/Edit;->getRate()F

    move-result v12

    move-object v7, v13

    invoke-direct/range {v7 .. v12}, Lorg/jcodec/containers/mp4/boxes/Edit;-><init>(JJF)V

    invoke-interface {v5, v13}, Ljava/util/ListIterator;->set(Ljava/lang/Object;)V

    .line 78
    .end local v6    # "edit":Lorg/jcodec/containers/mp4/boxes/Edit;
    goto :goto_1

    .line 67
    .end local v3    # "trakBox":Lorg/jcodec/containers/mp4/boxes/TrakBox;
    .end local v4    # "edits":Ljava/util/List;, "Ljava/util/List<Lorg/jcodec/containers/mp4/boxes/Edit;>;"
    .end local v5    # "lit":Ljava/util/ListIterator;, "Ljava/util/ListIterator<Lorg/jcodec/containers/mp4/boxes/Edit;>;"
    :cond_1
    :goto_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 81
    .end local v2    # "i":I
    :cond_2
    invoke-virtual {p0}, Lorg/jcodec/containers/mp4/boxes/MovieBox;->getDuration()J

    move-result-wide v2

    int-to-long v4, v0

    invoke-virtual {p0, v2, v3, v4, v5}, Lorg/jcodec/containers/mp4/boxes/MovieBox;->rescale(JJ)J

    move-result-wide v2

    invoke-virtual {p0, v2, v3}, Lorg/jcodec/containers/mp4/boxes/MovieBox;->setDuration(J)V

    .line 82
    return-void
.end method

.method public getAudioTracks()Ljava/util/List;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lorg/jcodec/containers/mp4/boxes/TrakBox;",
            ">;"
        }
    .end annotation

    .line 97
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 98
    .local v0, "result":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lorg/jcodec/containers/mp4/boxes/TrakBox;>;"
    invoke-virtual {p0}, Lorg/jcodec/containers/mp4/boxes/MovieBox;->getTracks()[Lorg/jcodec/containers/mp4/boxes/TrakBox;

    move-result-object v1

    .line 99
    .local v1, "tracks":[Lorg/jcodec/containers/mp4/boxes/TrakBox;
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_0
    array-length v3, v1

    if-ge v2, v3, :cond_1

    .line 100
    aget-object v3, v1, v2

    .line 101
    .local v3, "trakBox":Lorg/jcodec/containers/mp4/boxes/TrakBox;
    invoke-virtual {v3}, Lorg/jcodec/containers/mp4/boxes/TrakBox;->isAudio()Z

    move-result v4

    if-eqz v4, :cond_0

    .line 102
    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 99
    .end local v3    # "trakBox":Lorg/jcodec/containers/mp4/boxes/TrakBox;
    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 104
    .end local v2    # "i":I
    :cond_1
    return-object v0
.end method

.method public getDuration()J
    .locals 2

    .line 108
    invoke-virtual {p0}, Lorg/jcodec/containers/mp4/boxes/MovieBox;->getMovieHeader()Lorg/jcodec/containers/mp4/boxes/MovieHeaderBox;

    move-result-object v0

    invoke-virtual {v0}, Lorg/jcodec/containers/mp4/boxes/MovieHeaderBox;->getDuration()J

    move-result-wide v0

    return-wide v0
.end method

.method public getMovieHeader()Lorg/jcodec/containers/mp4/boxes/MovieHeaderBox;
    .locals 2

    .line 93
    const-class v0, Lorg/jcodec/containers/mp4/boxes/MovieHeaderBox;

    const-string v1, "mvhd"

    invoke-static {p0, v0, v1}, Lorg/jcodec/containers/mp4/boxes/NodeBox;->findFirst(Lorg/jcodec/containers/mp4/boxes/NodeBox;Ljava/lang/Class;Ljava/lang/String;)Lorg/jcodec/containers/mp4/boxes/Box;

    move-result-object v0

    check-cast v0, Lorg/jcodec/containers/mp4/boxes/MovieHeaderBox;

    return-object v0
.end method

.method public getTimecodeTrack()Lorg/jcodec/containers/mp4/boxes/TrakBox;
    .locals 4

    .line 45
    invoke-virtual {p0}, Lorg/jcodec/containers/mp4/boxes/MovieBox;->getTracks()[Lorg/jcodec/containers/mp4/boxes/TrakBox;

    move-result-object v0

    .line 46
    .local v0, "tracks":[Lorg/jcodec/containers/mp4/boxes/TrakBox;
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    array-length v2, v0

    if-ge v1, v2, :cond_1

    .line 47
    aget-object v2, v0, v1

    .line 48
    .local v2, "trakBox":Lorg/jcodec/containers/mp4/boxes/TrakBox;
    invoke-virtual {v2}, Lorg/jcodec/containers/mp4/boxes/TrakBox;->isTimecode()Z

    move-result v3

    if-eqz v3, :cond_0

    .line 49
    return-object v2

    .line 46
    .end local v2    # "trakBox":Lorg/jcodec/containers/mp4/boxes/TrakBox;
    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 51
    .end local v1    # "i":I
    :cond_1
    const/4 v1, 0x0

    return-object v1
.end method

.method public getTimescale()I
    .locals 1

    .line 55
    invoke-virtual {p0}, Lorg/jcodec/containers/mp4/boxes/MovieBox;->getMovieHeader()Lorg/jcodec/containers/mp4/boxes/MovieHeaderBox;

    move-result-object v0

    invoke-virtual {v0}, Lorg/jcodec/containers/mp4/boxes/MovieHeaderBox;->getTimescale()I

    move-result v0

    return v0
.end method

.method public getTracks()[Lorg/jcodec/containers/mp4/boxes/TrakBox;
    .locals 2

    .line 31
    const-class v0, Lorg/jcodec/containers/mp4/boxes/TrakBox;

    const-string v1, "trak"

    invoke-static {p0, v0, v1}, Lorg/jcodec/containers/mp4/boxes/NodeBox;->findAll(Lorg/jcodec/containers/mp4/boxes/Box;Ljava/lang/Class;Ljava/lang/String;)[Lorg/jcodec/containers/mp4/boxes/Box;

    move-result-object v0

    check-cast v0, [Lorg/jcodec/containers/mp4/boxes/TrakBox;

    return-object v0
.end method

.method public getVideoTrack()Lorg/jcodec/containers/mp4/boxes/TrakBox;
    .locals 4

    .line 35
    invoke-virtual {p0}, Lorg/jcodec/containers/mp4/boxes/MovieBox;->getTracks()[Lorg/jcodec/containers/mp4/boxes/TrakBox;

    move-result-object v0

    .line 36
    .local v0, "tracks":[Lorg/jcodec/containers/mp4/boxes/TrakBox;
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    array-length v2, v0

    if-ge v1, v2, :cond_1

    .line 37
    aget-object v2, v0, v1

    .line 38
    .local v2, "trakBox":Lorg/jcodec/containers/mp4/boxes/TrakBox;
    invoke-virtual {v2}, Lorg/jcodec/containers/mp4/boxes/TrakBox;->isVideo()Z

    move-result v3

    if-eqz v3, :cond_0

    .line 39
    return-object v2

    .line 36
    .end local v2    # "trakBox":Lorg/jcodec/containers/mp4/boxes/TrakBox;
    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 41
    .end local v1    # "i":I
    :cond_1
    const/4 v1, 0x0

    return-object v1
.end method

.method public importTrack(Lorg/jcodec/containers/mp4/boxes/MovieBox;Lorg/jcodec/containers/mp4/boxes/TrakBox;)Lorg/jcodec/containers/mp4/boxes/TrakBox;
    .locals 12
    .param p1, "movie"    # Lorg/jcodec/containers/mp4/boxes/MovieBox;
    .param p2, "track"    # Lorg/jcodec/containers/mp4/boxes/TrakBox;

    .line 112
    const/high16 v0, 0x100000

    iget-object v1, p0, Lorg/jcodec/containers/mp4/boxes/MovieBox;->factory:Lorg/jcodec/containers/mp4/IBoxFactory;

    invoke-static {p2, v0, v1}, Lorg/jcodec/containers/mp4/boxes/NodeBox;->cloneBox(Lorg/jcodec/containers/mp4/boxes/Box;ILorg/jcodec/containers/mp4/IBoxFactory;)Lorg/jcodec/containers/mp4/boxes/Box;

    move-result-object v0

    check-cast v0, Lorg/jcodec/containers/mp4/boxes/TrakBox;

    .line 114
    .local v0, "newTrack":Lorg/jcodec/containers/mp4/boxes/TrakBox;
    invoke-virtual {v0}, Lorg/jcodec/containers/mp4/boxes/TrakBox;->getEdits()Ljava/util/List;

    move-result-object v1

    .line 116
    .local v1, "edits":Ljava/util/List;, "Ljava/util/List<Lorg/jcodec/containers/mp4/boxes/Edit;>;"
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 117
    .local v2, "result":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lorg/jcodec/containers/mp4/boxes/Edit;>;"
    if-eqz v1, :cond_0

    .line 118
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_0

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lorg/jcodec/containers/mp4/boxes/Edit;

    .line 119
    .local v4, "edit":Lorg/jcodec/containers/mp4/boxes/Edit;
    new-instance v11, Lorg/jcodec/containers/mp4/boxes/Edit;

    invoke-virtual {v4}, Lorg/jcodec/containers/mp4/boxes/Edit;->getDuration()J

    move-result-wide v5

    invoke-virtual {p1}, Lorg/jcodec/containers/mp4/boxes/MovieBox;->getTimescale()I

    move-result v7

    int-to-long v7, v7

    invoke-virtual {p0, v5, v6, v7, v8}, Lorg/jcodec/containers/mp4/boxes/MovieBox;->rescale(JJ)J

    move-result-wide v6

    invoke-virtual {v4}, Lorg/jcodec/containers/mp4/boxes/Edit;->getMediaTime()J

    move-result-wide v8

    .line 120
    invoke-virtual {v4}, Lorg/jcodec/containers/mp4/boxes/Edit;->getRate()F

    move-result v10

    move-object v5, v11

    invoke-direct/range {v5 .. v10}, Lorg/jcodec/containers/mp4/boxes/Edit;-><init>(JJF)V

    .line 119
    invoke-virtual {v2, v11}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 121
    .end local v4    # "edit":Lorg/jcodec/containers/mp4/boxes/Edit;
    goto :goto_0

    .line 123
    :cond_0
    invoke-virtual {v0, v2}, Lorg/jcodec/containers/mp4/boxes/TrakBox;->setEdits(Ljava/util/List;)V

    .line 125
    return-object v0
.end method

.method public isPureRefMovie()Z
    .locals 5

    .line 135
    const/4 v0, 0x1

    .line 136
    .local v0, "pureRef":Z
    invoke-virtual {p0}, Lorg/jcodec/containers/mp4/boxes/MovieBox;->getTracks()[Lorg/jcodec/containers/mp4/boxes/TrakBox;

    move-result-object v1

    .line 137
    .local v1, "tracks":[Lorg/jcodec/containers/mp4/boxes/TrakBox;
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_0
    array-length v3, v1

    if-ge v2, v3, :cond_0

    .line 138
    aget-object v3, v1, v2

    .line 139
    .local v3, "trakBox":Lorg/jcodec/containers/mp4/boxes/TrakBox;
    invoke-virtual {v3}, Lorg/jcodec/containers/mp4/boxes/TrakBox;->isPureRef()Z

    move-result v4

    and-int/2addr v0, v4

    .line 137
    .end local v3    # "trakBox":Lorg/jcodec/containers/mp4/boxes/TrakBox;
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 141
    .end local v2    # "i":I
    :cond_0
    return v0
.end method

.method public rescale(JJ)J
    .locals 2
    .param p1, "tv"    # J
    .param p3, "ts"    # J

    .line 59
    invoke-virtual {p0}, Lorg/jcodec/containers/mp4/boxes/MovieBox;->getTimescale()I

    move-result v0

    int-to-long v0, v0

    mul-long/2addr v0, p1

    div-long/2addr v0, p3

    return-wide v0
.end method

.method public setDuration(J)V
    .locals 1
    .param p1, "movDuration"    # J

    .line 89
    invoke-virtual {p0}, Lorg/jcodec/containers/mp4/boxes/MovieBox;->getMovieHeader()Lorg/jcodec/containers/mp4/boxes/MovieHeaderBox;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lorg/jcodec/containers/mp4/boxes/MovieHeaderBox;->setDuration(J)V

    .line 90
    return-void
.end method

.method public updateDuration()V
    .locals 7

    .line 145
    invoke-virtual {p0}, Lorg/jcodec/containers/mp4/boxes/MovieBox;->getTracks()[Lorg/jcodec/containers/mp4/boxes/TrakBox;

    move-result-object v0

    .line 146
    .local v0, "tracks":[Lorg/jcodec/containers/mp4/boxes/TrakBox;
    const-wide/32 v1, 0x7fffffff

    .line 147
    .local v1, "min":J
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_0
    array-length v4, v0

    if-ge v3, v4, :cond_1

    .line 148
    aget-object v4, v0, v3

    .line 149
    .local v4, "trakBox":Lorg/jcodec/containers/mp4/boxes/TrakBox;
    invoke-virtual {v4}, Lorg/jcodec/containers/mp4/boxes/TrakBox;->getDuration()J

    move-result-wide v5

    cmp-long v5, v5, v1

    if-gez v5, :cond_0

    .line 150
    invoke-virtual {v4}, Lorg/jcodec/containers/mp4/boxes/TrakBox;->getDuration()J

    move-result-wide v1

    .line 147
    .end local v4    # "trakBox":Lorg/jcodec/containers/mp4/boxes/TrakBox;
    :cond_0
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 152
    .end local v3    # "i":I
    :cond_1
    invoke-virtual {p0}, Lorg/jcodec/containers/mp4/boxes/MovieBox;->getMovieHeader()Lorg/jcodec/containers/mp4/boxes/MovieHeaderBox;

    move-result-object v3

    invoke-virtual {v3, v1, v2}, Lorg/jcodec/containers/mp4/boxes/MovieHeaderBox;->setDuration(J)V

    .line 153
    return-void
.end method
