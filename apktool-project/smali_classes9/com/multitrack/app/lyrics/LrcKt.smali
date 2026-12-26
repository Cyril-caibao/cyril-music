.class public final Lcom/multitrack/app/lyrics/LrcKt;
.super Ljava/lang/Object;
.source "Lrc.kt"


# annotations
.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nLrc.kt\nKotlin\n*S Kotlin\n*F\n+ 1 Lrc.kt\ncom/multitrack/app/lyrics/LrcKt\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n*L\n1#1,65:1\n1045#2:66\n*S KotlinDebug\n*F\n+ 1 Lrc.kt\ncom/multitrack/app/lyrics/LrcKt\n*L\n47#1:66\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000 \n\u0000\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0007\n\u0002\u0008\u0002\n\u0002\u0010\u000e\n\u0000\u001a\u001c\u0010\u0000\u001a\u00020\u00012\u000c\u0010\u0002\u001a\u0008\u0012\u0004\u0012\u00020\u00040\u00032\u0006\u0010\u0005\u001a\u00020\u0006\u001a\u0014\u0010\u0007\u001a\u0008\u0012\u0004\u0012\u00020\u00040\u00032\u0006\u0010\u0008\u001a\u00020\t\u00a8\u0006\n"
    }
    d2 = {
        "currentLineIndex",
        "",
        "lines",
        "",
        "Lcom/multitrack/app/lyrics/LrcLine;",
        "sec",
        "",
        "parseLrc",
        "raw",
        "",
        "app_debug"
    }
    k = 0x2
    mv = {
        0x1,
        0x9,
        0x0
    }
    xi = 0x30
.end annotation


# direct methods
.method public static final currentLineIndex(Ljava/util/List;F)I
    .locals 5
    .param p0, "lines"    # Ljava/util/List;
    .param p1, "sec"    # F
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/multitrack/app/lyrics/LrcLine;",
            ">;F)I"
        }
    .end annotation

    const-string v0, "lines"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 52
    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, -0x1

    return v0

    .line 53
    :cond_0
    const/4 v0, 0x0

    .line 54
    .local v0, "lo":I
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    .line 55
    .local v1, "hi":I
    const/4 v2, -0x1

    .line 56
    .local v2, "ans":I
    :goto_0
    if-gt v0, v1, :cond_2

    .line 57
    add-int v3, v0, v1

    div-int/lit8 v3, v3, 0x2

    .line 58
    .local v3, "mid":I
    invoke-interface {p0, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/multitrack/app/lyrics/LrcLine;

    invoke-virtual {v4}, Lcom/multitrack/app/lyrics/LrcLine;->getAtSec()F

    move-result v4

    cmpg-float v4, v4, p1

    if-gtz v4, :cond_1

    .line 59
    move v2, v3

    .line 60
    add-int/lit8 v0, v3, 0x1

    goto :goto_0

    .line 61
    :cond_1
    add-int/lit8 v1, v3, -0x1

    .end local v3    # "mid":I
    goto :goto_0

    .line 63
    :cond_2
    return v2
.end method

.method public static final parseLrc(Ljava/lang/String;)Ljava/util/List;
    .locals 21
    .param p0, "raw"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Lcom/multitrack/app/lyrics/LrcLine;",
            ">;"
        }
    .end annotation

    move-object/from16 v0, p0

    const-string v1, "raw"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 12
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 13
    .local v1, "out":Ljava/util/ArrayList;
    const-wide/16 v2, 0x0

    .line 14
    .local v2, "offsetMs":J
    new-instance v4, Lkotlin/text/Regex;

    const-string v5, "\\[(\\d{1,3}):(\\d{1,2})(?:[.:](\\d{1,3}))?]"

    invoke-direct {v4, v5}, Lkotlin/text/Regex;-><init>(Ljava/lang/String;)V

    .line 15
    .local v4, "tag":Lkotlin/text/Regex;
    move-object v5, v0

    check-cast v5, Ljava/lang/CharSequence;

    invoke-static {v5}, Lkotlin/text/StringsKt;->lineSequence(Ljava/lang/CharSequence;)Lkotlin/sequences/Sequence;

    move-result-object v5

    invoke-interface {v5}, Lkotlin/sequences/Sequence;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_0
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_a

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    .line 16
    .local v6, "line0":Ljava/lang/String;
    move-object v7, v6

    check-cast v7, Ljava/lang/CharSequence;

    invoke-static {v7}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v7

    .line 17
    .local v7, "line":Ljava/lang/String;
    move-object v8, v7

    check-cast v8, Ljava/lang/CharSequence;

    invoke-interface {v8}, Ljava/lang/CharSequence;->length()I

    move-result v8

    const/4 v9, 0x0

    const/4 v10, 0x1

    if-nez v8, :cond_0

    move v8, v10

    goto :goto_1

    :cond_0
    move v8, v9

    :goto_1
    if-nez v8, :cond_8

    .line 18
    new-instance v8, Lkotlin/text/Regex;

    const-string v11, "^\\[(ti|ar|al|by|offset):(.*)]$"

    sget-object v12, Lkotlin/text/RegexOption;->IGNORE_CASE:Lkotlin/text/RegexOption;

    invoke-direct {v8, v11, v12}, Lkotlin/text/Regex;-><init>(Ljava/lang/String;Lkotlin/text/RegexOption;)V

    .line 19
    .local v8, "meta":Lkotlin/text/Regex;
    move-object v11, v7

    check-cast v11, Ljava/lang/CharSequence;

    const/4 v12, 0x0

    const/4 v13, 0x2

    invoke-static {v8, v11, v9, v13, v12}, Lkotlin/text/Regex;->find$default(Lkotlin/text/Regex;Ljava/lang/CharSequence;IILjava/lang/Object;)Lkotlin/text/MatchResult;

    move-result-object v11

    .line 20
    .local v11, "mm":Lkotlin/text/MatchResult;
    if-eqz v11, :cond_3

    .line 21
    invoke-interface {v11}, Lkotlin/text/MatchResult;->getGroupValues()Ljava/util/List;

    move-result-object v9

    invoke-interface {v9, v10}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/String;

    const-string v12, "offset"

    invoke-static {v9, v12, v10}, Lkotlin/text/StringsKt;->equals(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v9

    if-eqz v9, :cond_2

    .line 22
    invoke-interface {v11}, Lkotlin/text/MatchResult;->getGroupValues()Ljava/util/List;

    move-result-object v9

    invoke-interface {v9, v13}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/String;

    check-cast v9, Ljava/lang/CharSequence;

    invoke-static {v9}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-static {v9}, Lkotlin/text/StringsKt;->toLongOrNull(Ljava/lang/String;)Ljava/lang/Long;

    move-result-object v9

    if-eqz v9, :cond_1

    invoke-virtual {v9}, Ljava/lang/Long;->longValue()J

    move-result-wide v9

    goto :goto_2

    :cond_1
    const-wide/16 v9, 0x0

    :goto_2
    move-wide v2, v9

    .line 24
    :cond_2
    goto :goto_0

    .line 26
    :cond_3
    new-instance v12, Ljava/util/ArrayList;

    invoke-direct {v12}, Ljava/util/ArrayList;-><init>()V

    .line 27
    .local v12, "times":Ljava/util/ArrayList;
    const/4 v14, 0x0

    .line 28
    .local v14, "cursor":I
    :goto_3
    nop

    .line 29
    move-object v15, v7

    check-cast v15, Ljava/lang/CharSequence;

    invoke-virtual {v4, v15, v14}, Lkotlin/text/Regex;->find(Ljava/lang/CharSequence;I)Lkotlin/text/MatchResult;

    move-result-object v15

    if-nez v15, :cond_4

    move-object/from16 v18, v4

    move-object/from16 v20, v5

    goto/16 :goto_7

    .line 30
    .local v15, "m":Lkotlin/text/MatchResult;
    :cond_4
    invoke-interface {v15}, Lkotlin/text/MatchResult;->getRange()Lkotlin/ranges/IntRange;

    move-result-object v16

    invoke-virtual/range {v16 .. v16}, Lkotlin/ranges/IntRange;->getFirst()I

    move-result v9

    if-ne v9, v14, :cond_7

    .line 31
    invoke-interface {v15}, Lkotlin/text/MatchResult;->getGroupValues()Ljava/util/List;

    move-result-object v9

    invoke-interface {v9, v10}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/String;

    invoke-static {v9}, Lkotlin/text/StringsKt;->toIntOrNull(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v9

    if-eqz v9, :cond_5

    invoke-virtual {v9}, Ljava/lang/Integer;->intValue()I

    move-result v9

    goto :goto_4

    :cond_5
    const/4 v9, 0x0

    .line 32
    .local v9, "min":I
    :goto_4
    invoke-interface {v15}, Lkotlin/text/MatchResult;->getGroupValues()Ljava/util/List;

    move-result-object v10

    invoke-interface {v10, v13}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/String;

    invoke-static {v10}, Lkotlin/text/StringsKt;->toIntOrNull(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v10

    if-eqz v10, :cond_6

    invoke-virtual {v10}, Ljava/lang/Integer;->intValue()I

    move-result v10

    goto :goto_5

    :cond_6
    const/4 v10, 0x0

    .line 33
    .local v10, "sec":I
    :goto_5
    invoke-interface {v15}, Lkotlin/text/MatchResult;->getGroupValues()Ljava/util/List;

    move-result-object v13

    const/4 v0, 0x3

    invoke-interface {v13, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Ljava/lang/String;

    .line 34
    .local v13, "fracRaw":Ljava/lang/String;
    invoke-virtual {v13}, Ljava/lang/String;->length()I

    move-result v18

    const/high16 v19, 0x447a0000    # 1000.0f

    packed-switch v18, :pswitch_data_0

    .line 38
    invoke-static {v13, v0}, Lkotlin/text/StringsKt;->take(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v0

    div-float v0, v0, v19

    goto :goto_6

    .line 37
    :pswitch_0
    invoke-static {v13}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v0

    const/high16 v17, 0x42c80000    # 100.0f

    div-float v0, v0, v17

    goto :goto_6

    .line 36
    :pswitch_1
    invoke-static {v13}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v0

    const/high16 v17, 0x41200000    # 10.0f

    div-float v0, v0, v17

    goto :goto_6

    .line 35
    :pswitch_2
    const/4 v0, 0x0

    .line 34
    :goto_6
    nop

    .line 40
    .local v0, "frac":F
    move-object/from16 v18, v4

    .end local v4    # "tag":Lkotlin/text/Regex;
    .local v18, "tag":Lkotlin/text/Regex;
    int-to-float v4, v9

    const/high16 v17, 0x42700000    # 60.0f

    mul-float v4, v4, v17

    move-object/from16 v20, v5

    int-to-float v5, v10

    add-float/2addr v4, v5

    add-float/2addr v4, v0

    long-to-float v5, v2

    div-float v5, v5, v19

    add-float/2addr v4, v5

    invoke-static {v4}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v4

    invoke-virtual {v12, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 41
    invoke-interface {v15}, Lkotlin/text/MatchResult;->getRange()Lkotlin/ranges/IntRange;

    move-result-object v4

    invoke-virtual {v4}, Lkotlin/ranges/IntRange;->getLast()I

    move-result v4

    const/4 v5, 0x1

    add-int/lit8 v14, v4, 0x1

    move-object/from16 v0, p0

    move v10, v5

    move-object/from16 v4, v18

    move-object/from16 v5, v20

    const/4 v9, 0x0

    const/4 v13, 0x2

    .end local v0    # "frac":F
    .end local v9    # "min":I
    .end local v10    # "sec":I
    .end local v13    # "fracRaw":Ljava/lang/String;
    .end local v15    # "m":Lkotlin/text/MatchResult;
    goto/16 :goto_3

    .line 30
    .end local v18    # "tag":Lkotlin/text/Regex;
    .restart local v4    # "tag":Lkotlin/text/Regex;
    .restart local v15    # "m":Lkotlin/text/MatchResult;
    :cond_7
    move-object/from16 v18, v4

    move-object/from16 v20, v5

    .line 43
    .end local v4    # "tag":Lkotlin/text/Regex;
    .end local v15    # "m":Lkotlin/text/MatchResult;
    .restart local v18    # "tag":Lkotlin/text/Regex;
    :goto_7
    invoke-virtual {v7, v14}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    const-string v4, "substring(...)"

    invoke-static {v0, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v0}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    .line 44
    .local v0, "text":Ljava/lang/String;
    invoke-virtual {v12}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_9

    .line 45
    invoke-virtual {v12}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_8
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_9

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Float;

    .local v5, "t":Ljava/lang/Float;
    new-instance v9, Lcom/multitrack/app/lyrics/LrcLine;

    invoke-static {v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {v5}, Ljava/lang/Float;->floatValue()F

    move-result v10

    const/4 v13, 0x0

    invoke-static {v10, v13}, Lkotlin/ranges/RangesKt;->coerceAtLeast(FF)F

    move-result v10

    invoke-direct {v9, v10, v0}, Lcom/multitrack/app/lyrics/LrcLine;-><init>(FLjava/lang/String;)V

    invoke-virtual {v1, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_8

    .line 17
    .end local v0    # "text":Ljava/lang/String;
    .end local v5    # "t":Ljava/lang/Float;
    .end local v8    # "meta":Lkotlin/text/Regex;
    .end local v11    # "mm":Lkotlin/text/MatchResult;
    .end local v12    # "times":Ljava/util/ArrayList;
    .end local v14    # "cursor":I
    .end local v18    # "tag":Lkotlin/text/Regex;
    .restart local v4    # "tag":Lkotlin/text/Regex;
    :cond_8
    move-object/from16 v18, v4

    move-object/from16 v20, v5

    .line 15
    .end local v4    # "tag":Lkotlin/text/Regex;
    .end local v6    # "line0":Ljava/lang/String;
    .end local v7    # "line":Ljava/lang/String;
    .restart local v18    # "tag":Lkotlin/text/Regex;
    :cond_9
    move-object/from16 v0, p0

    move-object/from16 v4, v18

    move-object/from16 v5, v20

    goto/16 :goto_0

    .line 47
    .end local v18    # "tag":Lkotlin/text/Regex;
    .restart local v4    # "tag":Lkotlin/text/Regex;
    :cond_a
    move-object/from16 v18, v4

    .end local v4    # "tag":Lkotlin/text/Regex;
    .restart local v18    # "tag":Lkotlin/text/Regex;
    move-object v0, v1

    check-cast v0, Ljava/lang/Iterable;

    .local v0, "$this$sortedBy$iv":Ljava/lang/Iterable;
    const/4 v4, 0x0

    .line 66
    .local v4, "$i$f$sortedBy":I
    new-instance v5, Lcom/multitrack/app/lyrics/LrcKt$parseLrc$$inlined$sortedBy$1;

    invoke-direct {v5}, Lcom/multitrack/app/lyrics/LrcKt$parseLrc$$inlined$sortedBy$1;-><init>()V

    check-cast v5, Ljava/util/Comparator;

    invoke-static {v0, v5}, Lkotlin/collections/CollectionsKt;->sortedWith(Ljava/lang/Iterable;Ljava/util/Comparator;)Ljava/util/List;

    move-result-object v0

    .line 47
    .end local v0    # "$this$sortedBy$iv":Ljava/lang/Iterable;
    .end local v4    # "$i$f$sortedBy":I
    return-object v0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
