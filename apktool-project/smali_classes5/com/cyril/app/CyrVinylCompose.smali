.class public final Lcom/cyril/app/CyrVinylCompose;
.super Ljava/lang/Object;
.source "CyrVinylCompose.smali"

# 4.1.6：Compose 封面包装。
# 关闭唱片机时原样调用 CommonKt.CoverArt；开启时直接调用 AndroidView 组合函数嵌入 CyrVinylView。
# 关键：NowPlayingScreen 调用 CoverArt 时可能把 modifier 传成 null 并用 changed2 的 bit 3(0x8)
# 表示“使用默认 Modifier”，把 cornerDp 传 0 并用 bit 2(0x4) 表示“默认 4dp”。
# 必须在调用 SizeKt.size / AndroidView 前补全默认值，否则 Modifier.then 会 NPE。
.method public constructor <init>()V
    .locals 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public static final Cover(Ljava/io/File;FFLandroidx/compose/ui/Modifier;Landroidx/compose/runtime/Composer;II)V
    .locals 6
    # .locals 6 → 参数寄存器 v6..v12：
    # v6=File(p0)  v7=sizeDp(p1)  v8=cornerDp(p2)  v9=Modifier(p3)
    # v10=Composer(p4)  v11=changed(p5)  v12=changed2/defaults(p6)

    # 4.1.7：读取 Compose 状态（而非仅读 SharedPreferences），设置页开关切换后播放页
    # 立即重组并在原 Activity 内切换「黑胶唱片机 ↔ 以前版本的普通方形封面」。
    invoke-static {}, Lcom/cyril/app/CyrVinylUi;->isEnabledState()Z
    move-result v0
    if-eqz v0, :cond_off

    # 默认参数 bit3 (0x8)：modifier 用 Modifier.Companion
    and-int/lit8 v0, v12, 0x8
    if-nez v0, :mod_given
    sget-object v0, Landroidx/compose/ui/Modifier;->Companion:Landroidx/compose/ui/Modifier$Companion;
    move-object v9, v0
    goto :mod_done
    :mod_given
    if-nez v9, :mod_done
    sget-object v0, Landroidx/compose/ui/Modifier;->Companion:Landroidx/compose/ui/Modifier$Companion;
    move-object v9, v0
    :mod_done

    # 默认参数 bit2 (0x4)：cornerDp = 4dp
    and-int/lit8 v0, v12, 0x4
    if-nez v0, :corner_done
    const/high16 v8, 0x40800000
    :corner_done

    # sized = Modifier.size(sizeDp)
    invoke-static {v9, v7}, Landroidx/compose/foundation/layout/SizeKt;->size-3ABfNKs(Landroidx/compose/ui/Modifier;F)Landroidx/compose/ui/Modifier;
    move-result-object v1

    # factory = new CyrVinylFactory(file, cornerDp)
    new-instance v0, Lcom/cyril/app/CyrVinylFactory;
    invoke-direct {v0, v6, v8}, Lcom/cyril/app/CyrVinylFactory;-><init>(Ljava/io/File;F)V

    # update = new CyrVinylFactory$Updater(file, cornerDp)
    new-instance v2, Lcom/cyril/app/CyrVinylFactory$Updater;
    invoke-direct {v2, v6, v8}, Lcom/cyril/app/CyrVinylFactory$Updater;-><init>(Ljava/io/File;F)V

    move-object v3, v10
    const/4 v4, 0x0
    const/4 v5, 0x0
    invoke-static/range {v0 .. v5}, Landroidx/compose/ui/viewinterop/AndroidView_androidKt;->AndroidView(Lkotlin/jvm/functions/Function1;Landroidx/compose/ui/Modifier;Lkotlin/jvm/functions/Function1;Landroidx/compose/runtime/Composer;II)V
    return-void

    :cond_off
    invoke-static/range {v6 .. v12}, Lcom/multitrack/app/player/ui/CommonKt;->CoverArt-djqs-MU(Ljava/io/File;FFLandroidx/compose/ui/Modifier;Landroidx/compose/runtime/Composer;II)V
    return-void
.end method
