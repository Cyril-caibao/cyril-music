.class public Lcom/cyril/app/MainActivity;
.super Landroid/app/Activity;
.source "MainActivity.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/cyril/app/MainActivity$CyrAdapter;
    }
.end annotation


# static fields
.field private static final H_BR:[I

.field private static final H_LABEL:[Ljava/lang/String;

.field private static final KEY_BG:Ljava/lang/String; = "bg"

.field private static final KEY_BLUR:Ljava/lang/String; = "blur"

.field private static final KEY_TREE:Ljava/lang/String; = "tree"

.field private static final PREFS:Ljava/lang/String; = "cyr"

.field private static final Q_LABEL:[Ljava/lang/String;

.field private static final REQ_ALL_FILES:I = 0x3ee

.field private static final REQ_AUDIO:I = 0x3e9

.field private static final REQ_BG:I = 0x3f0

.field private static final REQ_CYR:I = 0x3ea

.field private static final REQ_READ:I = 0x3ef

.field private static final REQ_SAVE_CYR:I = 0x3eb

.field private static final REQ_SAVE_WAV:I = 0x3ec

.field private static final REQ_TREE:I = 0x3ed


# instance fields
.field private adapter:Lcom/cyril/app/MainActivity$CyrAdapter;

.field private bg:Landroid/widget/ImageView;

.field private btnBg:Landroid/widget/TextView;

.field private btnNavCyl:Landroid/widget/Button;

.field private btnNavCyr:Landroid/widget/Button;

.field private btnNavPlay:Landroid/widget/Button;

.field private btnPickAudio:Landroid/widget/Button;

.field private btnPickCyr:Landroid/widget/Button;

.field private btnPlay:Landroid/widget/Button;

.field private btnSaveWav:Landroid/widget/Button;

.field private btnScan:Landroid/widget/Button;

.field private btnScanFolder:Landroid/widget/Button;

.field private btnStop:Landroid/widget/Button;

.field private btnStopScan:Landroid/widget/TextView;

.field private volatile busy:Z

.field private cache:Lcom/cyril/app/PcmCache;

.field private curHiFi:Z

.field private currentName:Ljava/lang/String;

.field private currentUri:Landroid/net/Uri;

.field private fabNote:Landroid/widget/TextView;

.field private hifi:Lcom/cyril/app/HiFiPlayer;

.field private final items:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/cyril/codec/CyrScanner$Item;",
            ">;"
        }
    .end annotation
.end field

.field private final keys:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private list:Landroid/widget/ListView;

.field private final log:Ljava/lang/StringBuilder;

.field private final metaCache:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private neural:Lcom/cyril/codec/NeuralCodec;

.field private volatile openGen:I

.field private pendingBytes:[B

.field private pendingName:Ljava/lang/String;

.field private playBar:Landroid/widget/SeekBar;

.field private player:Lcom/cyril/app/CyPlayer;

.field private final pool:Ljava/util/concurrent/ExecutorService;

.field private progress:Landroid/widget/ProgressBar;

.field private rbClassic:Landroid/widget/RadioButton;

.field private rbNeural:Landroid/widget/RadioButton;

.field private refreshScheduled:Z

.field private ring:Lcom/cyril/app/RingView;

.field private scanBar:Landroid/widget/ProgressBar;

.field private volatile scanGen:I

.field private volatile scanning:Z

.field private spQuality:Landroid/widget/Spinner;

.field private tvInfo:Landroid/widget/TextView;

.field private tvNow:Landroid/widget/TextView;

.field private tvScan:Landroid/widget/TextView;

.field private tvStatus:Landroid/widget/TextView;

.field private tvTime:Landroid/widget/TextView;

.field private tvTitle:Landroid/widget/TextView;

.field private final ui:Landroid/os/Handler;


# direct methods
.method public static synthetic $r8$lambda$7jTRhA2O0oc8wX3AI5Fnok7QSTQ(Lcom/cyril/app/MainActivity;)V
    .locals 0

    invoke-direct {p0}, Lcom/cyril/app/MainActivity;->askSaveWav()V

    return-void
.end method

.method public static synthetic $r8$lambda$AzwkZ9vskDLGqeOcRPMuispKgFU(Lcom/cyril/app/MainActivity;)V
    .locals 0

    invoke-direct {p0}, Lcom/cyril/app/MainActivity;->autoScan()V

    return-void
.end method

.method public static synthetic $r8$lambda$pqLrtB7k21coA1A4EaotecLSaxQ(Lcom/cyril/app/MainActivity;)V
    .locals 0

    invoke-direct {p0}, Lcom/cyril/app/MainActivity;->askSaveCyr()V

    return-void
.end method

.method static constructor <clinit>()V
    .locals 5

    .line 82
    const-string v0, "\u611f\u77e5\u95e8\u63a7 \u00b7 \u542c\u5f97\u89c1\u7684\u7cbe\u786e\u4fdd\u7559\uff08\u552f\u4e00\u6863\uff09"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/cyril/app/MainActivity;->Q_LABEL:[Ljava/lang/String;

    .line 84
    const-string v0, "AAC 128 kbps\uff08\u6700\u5c0f\uff09"

    const-string v1, "\u76f4\u63a5\u5c01\u88c5\uff08\u96f6\u635f\u5931 \u00b7 \u4f53\u79ef\u540c\u6e90\u6587\u4ef6\uff09"

    const-string v2, "AAC 320 kbps\uff08\u63a8\u8350 \u00b7 \u63a5\u8fd1\u539f\u97f3\uff09"

    const-string v3, "AAC 256 kbps\uff08\u66f4\u5c0f\uff09"

    const-string v4, "AAC 192 kbps\uff08\u66f4\u5c0f\uff09"

    filled-new-array {v2, v3, v4, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/cyril/app/MainActivity;->H_LABEL:[Ljava/lang/String;

    .line 89
    const v0, 0x1f400

    const/4 v1, 0x0

    const v2, 0x4e200

    const v3, 0x3e800

    const v4, 0x2ee00

    filled-new-array {v2, v3, v4, v0, v1}, [I

    move-result-object v0

    sput-object v0, Lcom/cyril/app/MainActivity;->H_BR:[I

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    .line 66
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    .line 91
    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    iput-object v0, p0, Lcom/cyril/app/MainActivity;->pool:Ljava/util/concurrent/ExecutorService;

    .line 92
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/cyril/app/MainActivity;->ui:Landroid/os/Handler;

    .line 105
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iput-object v0, p0, Lcom/cyril/app/MainActivity;->log:Ljava/lang/StringBuilder;

    .line 106
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/cyril/app/MainActivity;->items:Ljava/util/List;

    .line 107
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lcom/cyril/app/MainActivity;->keys:Ljava/util/Set;

    .line 120
    const-string v0, ""

    iput-object v0, p0, Lcom/cyril/app/MainActivity;->currentName:Ljava/lang/String;

    .line 1124
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/cyril/app/MainActivity;->metaCache:Ljava/util/HashMap;

    return-void
.end method

.method static synthetic access$100(Lcom/cyril/app/MainActivity;ILjava/lang/String;)V
    .locals 0

    .line 66
    invoke-direct {p0, p1, p2}, Lcom/cyril/app/MainActivity;->applyUiState(ILjava/lang/String;)V

    return-void
.end method

.method static synthetic access$1000(Lcom/cyril/app/MainActivity;Lcom/cyril/codec/CyrScanner$Item;)Ljava/lang/String;
    .locals 0

    .line 66
    invoke-direct {p0, p1}, Lcom/cyril/app/MainActivity;->metaFor(Lcom/cyril/codec/CyrScanner$Item;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$200(Lcom/cyril/app/MainActivity;)V
    .locals 0

    .line 66
    invoke-direct {p0}, Lcom/cyril/app/MainActivity;->autoNext()V

    return-void
.end method

.method static synthetic access$300(Lcom/cyril/app/MainActivity;)Landroid/widget/SeekBar;
    .locals 0

    .line 66
    iget-object p0, p0, Lcom/cyril/app/MainActivity;->playBar:Landroid/widget/SeekBar;

    return-object p0
.end method

.method static synthetic access$400(J)Ljava/lang/String;
    .locals 0

    .line 66
    invoke-static {p0, p1}, Lcom/cyril/app/MainActivity;->fmt(J)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$500(Lcom/cyril/app/MainActivity;)Landroid/widget/TextView;
    .locals 0

    .line 66
    iget-object p0, p0, Lcom/cyril/app/MainActivity;->tvTime:Landroid/widget/TextView;

    return-object p0
.end method

.method static synthetic access$600(Lcom/cyril/app/MainActivity;)Z
    .locals 0

    .line 66
    iget-boolean p0, p0, Lcom/cyril/app/MainActivity;->curHiFi:Z

    return p0
.end method

.method static synthetic access$700(Lcom/cyril/app/MainActivity;)Lcom/cyril/app/HiFiPlayer;
    .locals 0

    .line 66
    iget-object p0, p0, Lcom/cyril/app/MainActivity;->hifi:Lcom/cyril/app/HiFiPlayer;

    return-object p0
.end method

.method static synthetic access$800(Lcom/cyril/app/MainActivity;)Lcom/cyril/app/CyPlayer;
    .locals 0

    .line 66
    iget-object p0, p0, Lcom/cyril/app/MainActivity;->player:Lcom/cyril/app/CyPlayer;

    return-object p0
.end method

.method static synthetic access$900(Lcom/cyril/app/MainActivity;)Ljava/util/List;
    .locals 0

    .line 66
    iget-object p0, p0, Lcom/cyril/app/MainActivity;->items:Ljava/util/List;

    return-object p0
.end method

.method private appendLog(Ljava/lang/String;)V
    .locals 2

    .line 1536
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    if-ne v0, v1, :cond_0

    .line 1537
    invoke-direct {p0, p1}, Lcom/cyril/app/MainActivity;->appendLogOnUi(Ljava/lang/String;)V

    goto :goto_0

    .line 1539
    :cond_0
    iget-object v0, p0, Lcom/cyril/app/MainActivity;->ui:Landroid/os/Handler;

    new-instance v1, Lcom/cyril/app/MainActivity$$ExternalSyntheticLambda57;

    invoke-direct {v1, p0, p1}, Lcom/cyril/app/MainActivity$$ExternalSyntheticLambda57;-><init>(Lcom/cyril/app/MainActivity;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 1541
    :goto_0
    return-void
.end method

.method private appendLogOnUi(Ljava/lang/String;)V
    .locals 2

    .line 1544
    iget-object v0, p0, Lcom/cyril/app/MainActivity;->log:Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1545
    iget-object p1, p0, Lcom/cyril/app/MainActivity;->log:Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->length()I

    move-result p1

    const/16 v0, 0x7d0

    if-le p1, v0, :cond_0

    iget-object p1, p0, Lcom/cyril/app/MainActivity;->log:Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/cyril/app/MainActivity;->log:Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->length()I

    move-result v1

    sub-int/2addr v1, v0

    const/4 v0, 0x0

    invoke-virtual {p1, v0, v1}, Ljava/lang/StringBuilder;->delete(II)Ljava/lang/StringBuilder;

    .line 1546
    :cond_0
    iget-object p1, p0, Lcom/cyril/app/MainActivity;->tvInfo:Landroid/widget/TextView;

    iget-object v0, p0, Lcom/cyril/app/MainActivity;->log:Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1547
    return-void
.end method

.method private applyBackground()V
    .locals 7

    .line 448
    const-string v0, "cyr"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Lcom/cyril/app/MainActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 449
    const-string v1, "bg"

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 450
    const-string v3, "blur"

    const/4 v4, 0x1

    invoke-interface {v0, v3, v4}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    .line 452
    invoke-virtual {p0}, Lcom/cyril/app/MainActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v3

    iget v3, v3, Landroid/util/DisplayMetrics;->widthPixels:I

    .line 453
    invoke-virtual {p0}, Lcom/cyril/app/MainActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    invoke-virtual {v4}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v4

    iget v4, v4, Landroid/util/DisplayMetrics;->heightPixels:I

    .line 454
    const/16 v5, 0x500

    invoke-static {v3, v4}, Ljava/lang/Math;->max(II)I

    move-result v6

    invoke-static {v5, v6}, Ljava/lang/Math;->min(II)I

    move-result v5

    .line 456
    nop

    .line 457
    if-eqz v1, :cond_0

    .line 459
    :try_start_0
    invoke-static {v1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    invoke-static {p0, v1, v5}, Lcom/cyril/app/Wallpaper;->load(Landroid/content/Context;Landroid/net/Uri;I)Landroid/graphics/Bitmap;

    move-result-object v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 462
    goto :goto_0

    .line 460
    :catchall_0
    move-exception v1

    .line 461
    nop

    .line 464
    :cond_0
    :goto_0
    if-nez v2, :cond_1

    .line 465
    int-to-float v1, v3

    const v2, 0x3f19999a    # 0.6f

    mul-float/2addr v1, v2

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    int-to-float v3, v4

    mul-float/2addr v3, v2

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v2

    invoke-static {v1, v2}, Lcom/cyril/app/Wallpaper;->generated(II)Landroid/graphics/Bitmap;

    move-result-object v2

    .line 467
    :cond_1
    invoke-static {v2, v0}, Lcom/cyril/app/Wallpaper;->blur(Landroid/graphics/Bitmap;I)Landroid/graphics/Bitmap;

    move-result-object v0

    iget-object v1, p0, Lcom/cyril/app/MainActivity;->bg:Landroid/widget/ImageView;

    invoke-static {v2, v1}, Lcom/cyril/app/CyrBackdropSharp;->setFromRaw(Landroid/graphics/Bitmap;Landroid/view/View;)V

    .line 468
    iget-object v1, p0, Lcom/cyril/app/MainActivity;->bg:Landroid/widget/ImageView;

    invoke-virtual {v1, v0}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 469
    iget-object v1, p0, Lcom/cyril/app/MainActivity;->bg:Landroid/widget/ImageView;

    const v2, 0x3fd9999a    # 1.7f

    const v3, 0x3f87ae14    # 1.06f

    invoke-static {v2, v3}, Lcom/cyril/app/Wallpaper;->vivid(FF)Landroid/graphics/ColorMatrixColorFilter;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/ImageView;->setColorFilter(Landroid/graphics/ColorFilter;)V

    .line 471
    iget-object v1, p0, Lcom/cyril/app/MainActivity;->bg:Landroid/widget/ImageView;

    new-instance v2, Lcom/cyril/app/MainActivity$$ExternalSyntheticLambda45;

    invoke-direct {v2, p0, v0}, Lcom/cyril/app/MainActivity$$ExternalSyntheticLambda45;-><init>(Lcom/cyril/app/MainActivity;Landroid/graphics/Bitmap;)V

    invoke-virtual {v1, v2}, Landroid/widget/ImageView;->post(Ljava/lang/Runnable;)Z

    .line 476
    return-void
.end method

.method private applyInsets()V
    .locals 6

    .line 434
    const v0, 0x7f0800bc

    invoke-virtual {p0, v0}, Lcom/cyril/app/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 435
    invoke-virtual {v0}, Landroid/view/View;->getPaddingLeft()I

    move-result v1

    .line 436
    invoke-virtual {v0}, Landroid/view/View;->getPaddingRight()I

    move-result v2

    .line 437
    invoke-virtual {v0}, Landroid/view/View;->getPaddingTop()I

    move-result v3

    .line 438
    invoke-virtual {v0}, Landroid/view/View;->getPaddingBottom()I

    move-result v4

    .line 439
    new-instance v5, Lcom/cyril/app/MainActivity$$ExternalSyntheticLambda56;

    invoke-direct {v5, v1, v3, v2, v4}, Lcom/cyril/app/MainActivity$$ExternalSyntheticLambda56;-><init>(IIII)V

    invoke-virtual {v0, v5}, Landroid/view/View;->setOnApplyWindowInsetsListener(Landroid/view/View$OnApplyWindowInsetsListener;)V

    .line 444
    return-void
.end method

.method private applyUiState(ILjava/lang/String;)V
    .locals 5

    .line 362
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    if-eq v0, v1, :cond_0

    .line 363
    iget-object v0, p0, Lcom/cyril/app/MainActivity;->ui:Landroid/os/Handler;

    new-instance v1, Lcom/cyril/app/MainActivity$$ExternalSyntheticLambda52;

    invoke-direct {v1, p0, p1, p2}, Lcom/cyril/app/MainActivity$$ExternalSyntheticLambda52;-><init>(Lcom/cyril/app/MainActivity;ILjava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 364
    return-void

    .line 366
    :cond_0
    iget-object v0, p0, Lcom/cyril/app/MainActivity;->ring:Lcom/cyril/app/RingView;

    const/4 v1, 0x2

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/cyril/app/MainActivity;->ring:Lcom/cyril/app/RingView;

    if-eq p1, v1, :cond_2

    if-ne p1, v2, :cond_1

    goto :goto_0

    :cond_1
    move v4, v3

    goto :goto_1

    :cond_2
    :goto_0
    move v4, v2

    :goto_1
    invoke-virtual {v0, v4}, Lcom/cyril/app/RingView;->setActive(Z)V

    .line 367
    :cond_3
    iget-object v0, p0, Lcom/cyril/app/MainActivity;->tvStatus:Landroid/widget/TextView;

    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 368
    if-eqz p1, :cond_4

    const/4 v0, 0x5

    if-eq p1, v0, :cond_4

    move v0, v2

    goto :goto_2

    :cond_4
    move v0, v3

    .line 369
    :goto_2
    iget-object v4, p0, Lcom/cyril/app/MainActivity;->btnPlay:Landroid/widget/Button;

    invoke-virtual {v4, v0}, Landroid/widget/Button;->setEnabled(Z)V

    .line 370
    iget-object v4, p0, Lcom/cyril/app/MainActivity;->btnStop:Landroid/widget/Button;

    if-eq p1, v2, :cond_6

    if-eq p1, v1, :cond_6

    const/4 v1, 0x3

    if-ne p1, v1, :cond_5

    goto :goto_3

    :cond_5
    move v2, v3

    :cond_6
    :goto_3
    invoke-virtual {v4, v2}, Landroid/widget/Button;->setEnabled(Z)V

    .line 371
    iget-object v1, p0, Lcom/cyril/app/MainActivity;->btnSaveWav:Landroid/widget/Button;

    invoke-virtual {v1, v0}, Landroid/widget/Button;->setEnabled(Z)V

    .line 372
    const-string v0, "\n"

    const-string v1, "\u25b6 \u64ad\u653e"

    packed-switch p1, :pswitch_data_0

    .line 399
    iget-object p1, p0, Lcom/cyril/app/MainActivity;->btnPlay:Landroid/widget/Button;

    invoke-virtual {p1, v1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 400
    iget-object p1, p0, Lcom/cyril/app/MainActivity;->playBar:Landroid/widget/SeekBar;

    invoke-virtual {p1, v3}, Landroid/widget/SeekBar;->setProgress(I)V

    goto/16 :goto_4

    .line 394
    :pswitch_0
    iget-object p1, p0, Lcom/cyril/app/MainActivity;->btnPlay:Landroid/widget/Button;

    invoke-virtual {p1, v1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 395
    iget-object p1, p0, Lcom/cyril/app/MainActivity;->btnPlay:Landroid/widget/Button;

    invoke-virtual {p1, v3}, Landroid/widget/Button;->setEnabled(Z)V

    .line 396
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/cyril/app/MainActivity;->appendLog(Ljava/lang/String;)V

    .line 397
    goto/16 :goto_4

    .line 380
    :pswitch_1
    iget-object p1, p0, Lcom/cyril/app/MainActivity;->btnPlay:Landroid/widget/Button;

    const-string p2, "\u21bb \u91cd\u653e"

    invoke-virtual {p1, p2}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 381
    iget-object p1, p0, Lcom/cyril/app/MainActivity;->playBar:Landroid/widget/SeekBar;

    const/16 p2, 0x3e8

    invoke-virtual {p1, p2}, Landroid/widget/SeekBar;->setProgress(I)V

    .line 382
    iget-boolean p1, p0, Lcom/cyril/app/MainActivity;->curHiFi:Z

    if-eqz p1, :cond_7

    .line 383
    const-string p1, "\u64ad\u653e\u5b8c\u6bd5 \u00b7 \u9ad8\u4fdd\u771f\n"

    invoke-direct {p0, p1}, Lcom/cyril/app/MainActivity;->appendLog(Ljava/lang/String;)V

    goto :goto_4

    .line 385
    :cond_7
    iget-object p1, p0, Lcom/cyril/app/MainActivity;->tvTime:Landroid/widget/TextView;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/cyril/app/MainActivity;->player:Lcom/cyril/app/CyPlayer;

    invoke-virtual {v1}, Lcom/cyril/app/CyPlayer;->totalMs()J

    move-result-wide v1

    invoke-static {v1, v2}, Lcom/cyril/app/MainActivity;->fmt(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v1, " / "

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    iget-object v1, p0, Lcom/cyril/app/MainActivity;->player:Lcom/cyril/app/CyPlayer;

    invoke-virtual {v1}, Lcom/cyril/app/CyPlayer;->totalMs()J

    move-result-wide v1

    invoke-static {v1, v2}, Lcom/cyril/app/MainActivity;->fmt(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 386
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "\u64ad\u653e\u5b8c\u6bd5 \u00b7 "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget-object p2, p0, Lcom/cyril/app/MainActivity;->player:Lcom/cyril/app/CyPlayer;

    invoke-virtual {p2}, Lcom/cyril/app/CyPlayer;->describe()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/cyril/app/MainActivity;->appendLog(Ljava/lang/String;)V

    .line 388
    goto :goto_4

    .line 377
    :pswitch_2
    iget-object p1, p0, Lcom/cyril/app/MainActivity;->btnPlay:Landroid/widget/Button;

    const-string p2, "\u25b6 \u7ee7\u7eed"

    invoke-virtual {p1, p2}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 378
    goto :goto_4

    .line 374
    :pswitch_3
    iget-object p1, p0, Lcom/cyril/app/MainActivity;->btnPlay:Landroid/widget/Button;

    const-string p2, "\u23f8 \u6682\u505c"

    invoke-virtual {p1, p2}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 375
    goto :goto_4

    .line 390
    :pswitch_4
    iget-object p1, p0, Lcom/cyril/app/MainActivity;->btnPlay:Landroid/widget/Button;

    const-string p2, "\u2026 \u8f7d\u5165"

    invoke-virtual {p1, p2}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 391
    iget-object p1, p0, Lcom/cyril/app/MainActivity;->playBar:Landroid/widget/SeekBar;

    invoke-virtual {p1, v3}, Landroid/widget/SeekBar;->setProgress(I)V

    .line 392
    nop

    .line 403
    :goto_4
    return-void

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private askSaveCyr()V
    .locals 3

    .line 1322
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.CREATE_DOCUMENT"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 1323
    const-string v1, "android.intent.category.OPENABLE"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 1324
    const-string v1, "application/octet-stream"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    .line 1325
    const-string v1, "android.intent.extra.TITLE"

    iget-object v2, p0, Lcom/cyril/app/MainActivity;->pendingName:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 1326
    const/16 v1, 0x3eb

    invoke-virtual {p0, v0, v1}, Lcom/cyril/app/MainActivity;->startActivityForResult(Landroid/content/Intent;I)V

    .line 1327
    return-void
.end method

.method private askSaveCyrOf(Lcom/cyril/codec/CyrScanner$Item;)V
    .locals 2

    .line 1127
    iget-object v0, p0, Lcom/cyril/app/MainActivity;->pool:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lcom/cyril/app/MainActivity$$ExternalSyntheticLambda43;

    invoke-direct {v1, p0, p1}, Lcom/cyril/app/MainActivity$$ExternalSyntheticLambda43;-><init>(Lcom/cyril/app/MainActivity;Lcom/cyril/codec/CyrScanner$Item;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 1140
    return-void
.end method

.method private askSaveWav()V
    .locals 7

    .line 1330
    iget-boolean v0, p0, Lcom/cyril/app/MainActivity;->curHiFi:Z

    const-string v1, "\u5148\u64ad\u4e00\u9996 .cyr"

    const/16 v2, 0x3ec

    const-string v3, "android.intent.extra.TITLE"

    const-string v4, "audio/wav"

    const-string v5, "android.intent.category.OPENABLE"

    const-string v6, "android.intent.action.CREATE_DOCUMENT"

    if-eqz v0, :cond_1

    .line 1331
    iget-object v0, p0, Lcom/cyril/app/MainActivity;->hifi:Lcom/cyril/app/HiFiPlayer;

    invoke-virtual {v0}, Lcom/cyril/app/HiFiPlayer;->current()Ljava/io/File;

    move-result-object v0

    if-nez v0, :cond_0

    .line 1332
    invoke-direct {p0, v1}, Lcom/cyril/app/MainActivity;->toast(Ljava/lang/String;)V

    .line 1333
    return-void

    .line 1335
    :cond_0
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0, v6}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 1336
    invoke-virtual {v0, v5}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 1337
    invoke-virtual {v0, v4}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    .line 1338
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v4, p0, Lcom/cyril/app/MainActivity;->currentName:Ljava/lang/String;

    invoke-static {v4}, Lcom/cyril/app/MainActivity;->stripExt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v4, "_hifi.wav"

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v3, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 1339
    invoke-virtual {p0, v0, v2}, Lcom/cyril/app/MainActivity;->startActivityForResult(Landroid/content/Intent;I)V

    .line 1340
    return-void

    .line 1342
    :cond_1
    iget-object v0, p0, Lcom/cyril/app/MainActivity;->player:Lcom/cyril/app/CyPlayer;

    invoke-virtual {v0}, Lcom/cyril/app/CyPlayer;->key()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_2

    iget-object v0, p0, Lcom/cyril/app/MainActivity;->player:Lcom/cyril/app/CyPlayer;

    invoke-virtual {v0}, Lcom/cyril/app/CyPlayer;->codes()[I

    move-result-object v0

    if-nez v0, :cond_2

    .line 1343
    invoke-direct {p0, v1}, Lcom/cyril/app/MainActivity;->toast(Ljava/lang/String;)V

    .line 1344
    return-void

    .line 1346
    :cond_2
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0, v6}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 1347
    invoke-virtual {v0, v5}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 1348
    invoke-virtual {v0, v4}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    .line 1349
    iget-object v1, p0, Lcom/cyril/app/MainActivity;->player:Lcom/cyril/app/CyPlayer;

    invoke-virtual {v1}, Lcom/cyril/app/CyPlayer;->title()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_3

    const-string v1, "cyrilcodec"

    goto :goto_0

    :cond_3
    iget-object v1, p0, Lcom/cyril/app/MainActivity;->player:Lcom/cyril/app/CyPlayer;

    invoke-virtual {v1}, Lcom/cyril/app/CyPlayer;->title()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/cyril/app/MainActivity;->stripExt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 1350
    :goto_0
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v4, "_decoded.wav"

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v3, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 1351
    invoke-virtual {p0, v0, v2}, Lcom/cyril/app/MainActivity;->startActivityForResult(Landroid/content/Intent;I)V

    .line 1352
    return-void
.end method

.method private askSaveWavOf(Lcom/cyril/codec/CyrScanner$Item;)V
    .locals 3

    .line 1196
    iget-object v0, p1, Lcom/cyril/codec/CyrScanner$Item;->uri:Landroid/net/Uri;

    iget-object p1, p1, Lcom/cyril/codec/CyrScanner$Item;->name:Ljava/lang/String;

    invoke-direct {p0, v0, p1}, Lcom/cyril/app/MainActivity;->openCyr(Landroid/net/Uri;Ljava/lang/String;)V

    .line 1197
    iget-object p1, p0, Lcom/cyril/app/MainActivity;->ui:Landroid/os/Handler;

    new-instance v0, Lcom/cyril/app/MainActivity$$ExternalSyntheticLambda33;

    invoke-direct {v0, p0}, Lcom/cyril/app/MainActivity$$ExternalSyntheticLambda33;-><init>(Lcom/cyril/app/MainActivity;)V

    const-wide/16 v1, 0x258

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 1198
    return-void
.end method

.method private autoNext()V
    .locals 5

    .line 1305
    iget-object v0, p0, Lcom/cyril/app/MainActivity;->items:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_5

    iget-object v0, p0, Lcom/cyril/app/MainActivity;->currentName:Ljava/lang/String;

    if-nez v0, :cond_0

    goto :goto_3

    .line 1306
    :cond_0
    nop

    .line 1307
    const/4 v0, 0x0

    :goto_0
    iget-object v1, p0, Lcom/cyril/app/MainActivity;->items:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_2

    .line 1308
    iget-object v1, p0, Lcom/cyril/app/MainActivity;->currentName:Ljava/lang/String;

    iget-object v2, p0, Lcom/cyril/app/MainActivity;->items:Ljava/util/List;

    invoke-interface {v2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/cyril/codec/CyrScanner$Item;

    iget-object v2, v2, Lcom/cyril/codec/CyrScanner$Item;->name:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 1309
    nop

    .line 1310
    goto :goto_1

    .line 1307
    :cond_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_2
    const/4 v0, -0x1

    .line 1313
    :goto_1
    if-ltz v0, :cond_4

    add-int/lit8 v0, v0, 0x1

    iget-object v1, p0, Lcom/cyril/app/MainActivity;->items:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-lt v0, v1, :cond_3

    goto :goto_2

    .line 1314
    :cond_3
    iget-object v1, p0, Lcom/cyril/app/MainActivity;->items:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/cyril/codec/CyrScanner$Item;

    .line 1315
    iget-object v1, p0, Lcom/cyril/app/MainActivity;->ui:Landroid/os/Handler;

    new-instance v2, Lcom/cyril/app/MainActivity$$ExternalSyntheticLambda54;

    invoke-direct {v2, p0, v0}, Lcom/cyril/app/MainActivity$$ExternalSyntheticLambda54;-><init>(Lcom/cyril/app/MainActivity;Lcom/cyril/codec/CyrScanner$Item;)V

    const-wide/16 v3, 0x15e

    invoke-virtual {v1, v2, v3, v4}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 1319
    return-void

    .line 1313
    :cond_4
    :goto_2
    return-void

    .line 1305
    :cond_5
    :goto_3
    return-void
.end method

.method private autoScan()V
    .locals 3

    .line 579
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1e

    if-lt v0, v1, :cond_0

    .line 580
    invoke-static {}, Landroid/os/Environment;->isExternalStorageManager()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 581
    invoke-direct {p0}, Lcom/cyril/app/MainActivity;->startFullScan()V

    .line 582
    return-void

    .line 584
    :cond_0
    const-string v0, "android.permission.READ_EXTERNAL_STORAGE"

    invoke-virtual {p0, v0}, Lcom/cyril/app/MainActivity;->checkSelfPermission(Ljava/lang/String;)I

    move-result v0

    if-nez v0, :cond_1

    .line 585
    invoke-direct {p0}, Lcom/cyril/app/MainActivity;->startFullScan()V

    .line 586
    return-void

    .line 588
    :cond_1
    const-string v0, "cyr"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Lcom/cyril/app/MainActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "tree"

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 589
    if-eqz v0, :cond_2

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/cyril/app/MainActivity;->startTreeScan(Landroid/net/Uri;)V

    goto :goto_0

    .line 591
    :cond_2
    invoke-direct {p0}, Lcom/cyril/app/MainActivity;->startMediaStoreScan()V

    .line 592
    iget-object v0, p0, Lcom/cyril/app/MainActivity;->tvScan:Landroid/widget/TextView;

    const-string v1, "\u53ea\u7d22\u5f15\u4e86\u7cfb\u7edf\u5a92\u4f53\u5e93 \u00b7 \u70b9\u300c\u626b\u63cf .cyr\u300d\u626b\u5168\u76d8"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 594
    :goto_0
    return-void
.end method

.method private beginScanUi()V
    .locals 2

    .line 683
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/cyril/app/MainActivity;->scanning:Z

    .line 684
    iget-object v0, p0, Lcom/cyril/app/MainActivity;->ui:Landroid/os/Handler;

    new-instance v1, Lcom/cyril/app/MainActivity$$ExternalSyntheticLambda38;

    invoke-direct {v1, p0}, Lcom/cyril/app/MainActivity$$ExternalSyntheticLambda38;-><init>(Lcom/cyril/app/MainActivity;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 689
    return-void
.end method

.method private blurLevel()I
    .locals 3

    .line 479
    const-string v0, "cyr"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Lcom/cyril/app/MainActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "blur"

    const/4 v2, 0x1

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    return v0
.end method

.method private cyrDir()Ljava/io/File;
    .locals 3

    .line 1106
    new-instance v0, Ljava/io/File;

    invoke-virtual {p0}, Lcom/cyril/app/MainActivity;->getFilesDir()Ljava/io/File;

    move-result-object v1

    const-string v2, "cyr"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object v0
.end method

.method private deleteItem(Lcom/cyril/codec/CyrScanner$Item;)V
    .locals 3

    .line 1144
    :try_start_0
    iget-object v0, p1, Lcom/cyril/codec/CyrScanner$Item;->uri:Landroid/net/Uri;

    invoke-virtual {v0}, Landroid/net/Uri;->getScheme()Ljava/lang/String;

    move-result-object v0

    .line 1146
    const-string v1, "file"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1147
    new-instance v0, Ljava/io/File;

    iget-object v1, p1, Lcom/cyril/codec/CyrScanner$Item;->uri:Landroid/net/Uri;

    invoke-virtual {v1}, Landroid/net/Uri;->getPath()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 1148
    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    move-result v0

    .line 1149
    goto :goto_0

    .line 1150
    :cond_0
    invoke-virtual {p0}, Lcom/cyril/app/MainActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    iget-object v1, p1, Lcom/cyril/codec/CyrScanner$Item;->uri:Landroid/net/Uri;

    invoke-static {v0, v1}, Landroid/provider/DocumentsContract;->deleteDocument(Landroid/content/ContentResolver;Landroid/net/Uri;)Z

    move-result v0

    .line 1152
    :goto_0
    if-eqz v0, :cond_2

    .line 1153
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p1, Lcom/cyril/codec/CyrScanner$Item;->uri:Landroid/net/Uri;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "|"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-wide v1, p1, Lcom/cyril/codec/CyrScanner$Item;->size:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1154
    iget-object v1, p0, Lcom/cyril/app/MainActivity;->metaCache:Ljava/util/HashMap;

    invoke-virtual {v1, v0}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1155
    iget-object v0, p0, Lcom/cyril/app/MainActivity;->items:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    .line 1156
    iget-object v0, p0, Lcom/cyril/app/MainActivity;->adapter:Lcom/cyril/app/MainActivity$CyrAdapter;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/cyril/app/MainActivity;->adapter:Lcom/cyril/app/MainActivity$CyrAdapter;

    invoke-virtual {v0}, Lcom/cyril/app/MainActivity$CyrAdapter;->notifyDataSetChanged()V

    .line 1157
    :cond_1
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u5df2\u5220\u9664 "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object p1, p1, Lcom/cyril/codec/CyrScanner$Item;->name:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "\n"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/cyril/app/MainActivity;->appendLog(Ljava/lang/String;)V

    .line 1158
    goto :goto_1

    .line 1159
    :cond_2
    const-string p1, "\u5220\u9664\u5931\u8d25\uff08\u7cfb\u7edf\u4e0d\u5141\u8bb8\uff09"

    invoke-direct {p0, p1}, Lcom/cyril/app/MainActivity;->toast(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1163
    :goto_1
    goto :goto_2

    .line 1161
    :catchall_0
    move-exception p1

    .line 1162
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u5220\u9664\u5931\u8d25\uff1a"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {p1}, Lcom/cyril/app/MainActivity;->msg(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/cyril/app/MainActivity;->toast(Ljava/lang/String;)V

    .line 1164
    :goto_2
    return-void
.end method

.method private displayName(Landroid/net/Uri;)Ljava/lang/String;
    .locals 6

    .line 1563
    :try_start_0
    invoke-virtual {p0}, Lcom/cyril/app/MainActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    move-object v1, p1

    invoke-virtual/range {v0 .. v5}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 1564
    if-eqz v0, :cond_2

    :try_start_1
    invoke-interface {v0}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v1

    if-eqz v1, :cond_2

    .line 1565
    const-string v1, "_display_name"

    invoke-interface {v0, v1}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v1

    .line 1566
    if-ltz v1, :cond_2

    .line 1567
    invoke-interface {v0, v1}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v1

    .line 1568
    if-eqz v1, :cond_2

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-nez v2, :cond_2

    .line 1571
    if-eqz v0, :cond_0

    :try_start_2
    invoke-interface {v0}, Landroid/database/Cursor;->close()V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    .line 1568
    :cond_0
    return-object v1

    .line 1563
    :catchall_0
    move-exception v1

    if-eqz v0, :cond_1

    :try_start_3
    invoke-interface {v0}, Landroid/database/Cursor;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception v0

    :try_start_4
    invoke-virtual {v1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_1
    :goto_0
    throw v1

    .line 1571
    :cond_2
    if-eqz v0, :cond_3

    invoke-interface {v0}, Landroid/database/Cursor;->close()V
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0

    .line 1572
    :cond_3
    goto :goto_1

    .line 1571
    :catch_0
    move-exception v0

    .line 1573
    :goto_1
    invoke-virtual {p1}, Landroid/net/Uri;->getLastPathSegment()Ljava/lang/String;

    move-result-object p1

    .line 1574
    if-nez p1, :cond_4

    const-string p1, "audio"

    :cond_4
    return-object p1
.end method

.method private doEncode(Landroid/net/Uri;)V
    .locals 4

    .line 840
    iget-boolean v0, p0, Lcom/cyril/app/MainActivity;->busy:Z

    if-eqz v0, :cond_0

    .line 841
    const-string p1, "\u5df2\u6709\u4efb\u52a1\u5728\u8dd1\uff0c\u7b49\u5b83\u7ed3\u675f"

    invoke-direct {p0, p1}, Lcom/cyril/app/MainActivity;->toast(Ljava/lang/String;)V

    .line 842
    return-void

    .line 844
    :cond_0
    invoke-direct {p0, p1}, Lcom/cyril/app/MainActivity;->displayName(Landroid/net/Uri;)Ljava/lang/String;

    move-result-object v0

    .line 845
    iget-object v1, p0, Lcom/cyril/app/MainActivity;->rbNeural:Landroid/widget/RadioButton;

    invoke-virtual {v1}, Landroid/widget/RadioButton;->isChecked()Z

    move-result v1

    .line 846
    nop

    .line 848
    if-eqz v1, :cond_1

    const-string v2, "\u8bfb\u53d6\u97f3\u9891\u2026"

    goto :goto_0

    :cond_1
    const-string v2, "\u9ad8\u4fdd\u771f\uff1a\u8bfb\u53d6\u97f3\u9891\u2026"

    :goto_0
    const/4 v3, 0x1

    invoke-direct {p0, v3, v2}, Lcom/cyril/app/MainActivity;->setBusy(ZLjava/lang/String;)V

    .line 849
    iget-object v2, p0, Lcom/cyril/app/MainActivity;->pool:Ljava/util/concurrent/ExecutorService;

    new-instance v3, Lcom/cyril/app/MainActivity$$ExternalSyntheticLambda68;

    invoke-direct {v3, p0, v1, p1, v0}, Lcom/cyril/app/MainActivity$$ExternalSyntheticLambda68;-><init>(Lcom/cyril/app/MainActivity;ZLandroid/net/Uri;Ljava/lang/String;)V

    invoke-interface {v2, v3}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 947
    return-void
.end method

.method private dpi(F)I
    .locals 0

    .line 1559
    invoke-static {p0, p1}, Lcom/cyril/app/Glass;->dp(Landroid/content/Context;F)F

    move-result p1

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    return p1
.end method

.method private endScan(I)V
    .locals 1

    .line 692
    iget v0, p0, Lcom/cyril/app/MainActivity;->scanGen:I

    if-eq p1, v0, :cond_0

    return-void

    .line 693
    :cond_0
    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/cyril/app/MainActivity;->scanning:Z

    .line 694
    iget-object p1, p0, Lcom/cyril/app/MainActivity;->ui:Landroid/os/Handler;

    new-instance v0, Lcom/cyril/app/MainActivity$$ExternalSyntheticLambda37;

    invoke-direct {v0, p0}, Lcom/cyril/app/MainActivity$$ExternalSyntheticLambda37;-><init>(Lcom/cyril/app/MainActivity;)V

    invoke-virtual {p1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 702
    return-void
.end method

.method private exportWav(Landroid/net/Uri;)V
    .locals 10

    .line 1381
    iget-boolean v0, p0, Lcom/cyril/app/MainActivity;->curHiFi:Z

    const-string v1, "\u5148\u64ad\u4e00\u9996 .cyr"

    const-string v2, "\u5bfc\u51fa WAV\u2026"

    if-eqz v0, :cond_1

    .line 1382
    iget-object v0, p0, Lcom/cyril/app/MainActivity;->hifi:Lcom/cyril/app/HiFiPlayer;

    invoke-virtual {v0}, Lcom/cyril/app/HiFiPlayer;->current()Ljava/io/File;

    move-result-object v0

    .line 1383
    if-nez v0, :cond_0

    .line 1384
    invoke-direct {p0, v1}, Lcom/cyril/app/MainActivity;->toast(Ljava/lang/String;)V

    .line 1385
    return-void

    .line 1387
    :cond_0
    iget-object v1, p0, Lcom/cyril/app/MainActivity;->tvStatus:Landroid/widget/TextView;

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1388
    iget-object v1, p0, Lcom/cyril/app/MainActivity;->pool:Ljava/util/concurrent/ExecutorService;

    new-instance v2, Lcom/cyril/app/MainActivity$$ExternalSyntheticLambda61;

    invoke-direct {v2, p0, v0, p1}, Lcom/cyril/app/MainActivity$$ExternalSyntheticLambda61;-><init>(Lcom/cyril/app/MainActivity;Ljava/io/File;Landroid/net/Uri;)V

    invoke-interface {v1, v2}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 1402
    return-void

    .line 1404
    :cond_1
    iget-object v0, p0, Lcom/cyril/app/MainActivity;->player:Lcom/cyril/app/CyPlayer;

    invoke-virtual {v0}, Lcom/cyril/app/CyPlayer;->key()Ljava/lang/String;

    move-result-object v5

    .line 1405
    iget-object v0, p0, Lcom/cyril/app/MainActivity;->player:Lcom/cyril/app/CyPlayer;

    invoke-virtual {v0}, Lcom/cyril/app/CyPlayer;->codes()[I

    move-result-object v6

    .line 1406
    iget-object v0, p0, Lcom/cyril/app/MainActivity;->player:Lcom/cyril/app/CyPlayer;

    invoke-virtual {v0}, Lcom/cyril/app/CyPlayer;->codebooks()I

    move-result v7

    .line 1407
    iget-object v0, p0, Lcom/cyril/app/MainActivity;->player:Lcom/cyril/app/CyPlayer;

    invoke-virtual {v0}, Lcom/cyril/app/CyPlayer;->sampleRate()I

    move-result v8

    .line 1408
    if-nez v5, :cond_2

    if-nez v6, :cond_2

    .line 1409
    invoke-direct {p0, v1}, Lcom/cyril/app/MainActivity;->toast(Ljava/lang/String;)V

    .line 1410
    return-void

    .line 1412
    :cond_2
    iget-object v0, p0, Lcom/cyril/app/MainActivity;->tvStatus:Landroid/widget/TextView;

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1413
    iget-object v0, p0, Lcom/cyril/app/MainActivity;->pool:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lcom/cyril/app/MainActivity$$ExternalSyntheticLambda62;

    move-object v3, v1

    move-object v4, p0

    move-object v9, p1

    invoke-direct/range {v3 .. v9}, Lcom/cyril/app/MainActivity$$ExternalSyntheticLambda62;-><init>(Lcom/cyril/app/MainActivity;Ljava/lang/String;[IIILandroid/net/Uri;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 1486
    return-void
.end method

.method private fail(Ljava/lang/String;)V
    .locals 2

    .line 1503
    iget-object v0, p0, Lcom/cyril/app/MainActivity;->ui:Landroid/os/Handler;

    new-instance v1, Lcom/cyril/app/MainActivity$$ExternalSyntheticLambda63;

    invoke-direct {v1, p0, p1}, Lcom/cyril/app/MainActivity$$ExternalSyntheticLambda63;-><init>(Lcom/cyril/app/MainActivity;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 1509
    return-void
.end method

.method private static findLag([S[FII)I
    .locals 20

    .line 1074
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v2, p2

    const/4 v3, 0x0

    if-eqz v0, :cond_b

    if-eqz v1, :cond_b

    array-length v4, v1

    add-int/lit8 v5, v2, 0x8

    if-ge v4, v5, :cond_0

    goto/16 :goto_4

    .line 1075
    :cond_0
    array-length v4, v0

    div-int/lit8 v4, v4, 0x3

    invoke-static {v3, v4}, Ljava/lang/Math;->max(II)I

    move-result v4

    .line 1076
    add-int v5, v4, v2

    array-length v6, v0

    if-le v5, v6, :cond_1

    array-length v4, v0

    sub-int/2addr v4, v2

    invoke-static {v3, v4}, Ljava/lang/Math;->max(II)I

    move-result v4

    .line 1077
    :cond_1
    add-int v5, v4, v2

    array-length v6, v0

    if-le v5, v6, :cond_2

    return v3

    .line 1078
    :cond_2
    nop

    .line 1079
    nop

    .line 1080
    const-wide/high16 v8, -0x4010000000000000L    # -1.0

    move v10, v3

    move v13, v10

    const-wide/16 v11, 0x0

    :goto_0
    move/from16 v14, p3

    if-gt v10, v14, :cond_8

    .line 1081
    add-int v15, v5, v10

    array-length v3, v1

    if-le v15, v3, :cond_3

    goto :goto_3

    .line 1082
    :cond_3
    nop

    .line 1083
    const/4 v3, 0x0

    const-wide/16 v16, 0x0

    const-wide/16 v18, 0x0

    :goto_1
    if-ge v3, v2, :cond_4

    .line 1084
    add-int v15, v4, v3

    aget-short v6, v0, v15

    int-to-double v6, v6

    .line 1085
    add-int/2addr v15, v10

    aget v15, v1, v15

    float-to-double v0, v15

    .line 1086
    mul-double/2addr v6, v0

    add-double v18, v18, v6

    .line 1087
    mul-double/2addr v0, v0

    add-double v16, v16, v0

    .line 1083
    add-int/lit8 v3, v3, 0x2

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    goto :goto_1

    .line 1089
    :cond_4
    const-wide v0, 0x3e112e0be826d695L    # 1.0E-9

    cmpg-double v0, v16, v0

    if-gez v0, :cond_5

    goto :goto_2

    .line 1090
    :cond_5
    invoke-static/range {v16 .. v17}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v0

    div-double v18, v18, v0

    .line 1091
    cmpl-double v0, v18, v8

    if-lez v0, :cond_6

    .line 1092
    nop

    .line 1093
    nop

    .line 1094
    move-wide v11, v8

    move v13, v10

    move-wide/from16 v8, v18

    goto :goto_2

    .line 1095
    :cond_6
    cmpl-double v0, v18, v11

    if-lez v0, :cond_7

    sub-int v0, v10, v13

    invoke-static {v0}, Ljava/lang/Math;->abs(I)I

    move-result v0

    const/16 v1, 0x40

    if-le v0, v1, :cond_7

    .line 1096
    move-wide/from16 v11, v18

    .line 1080
    :cond_7
    :goto_2
    add-int/lit8 v10, v10, 0x1

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    const/4 v3, 0x0

    goto :goto_0

    .line 1099
    :cond_8
    :goto_3
    const-wide/16 v0, 0x0

    cmpg-double v2, v8, v0

    const/4 v3, -0x1

    if-gtz v2, :cond_9

    return v3

    .line 1101
    :cond_9
    cmpl-double v0, v11, v0

    if-lez v0, :cond_a

    const-wide v0, 0x3ff199999999999aL    # 1.1

    mul-double/2addr v11, v0

    cmpg-double v0, v8, v11

    if-gez v0, :cond_a

    return v3

    .line 1102
    :cond_a
    return v13

    .line 1074
    :cond_b
    :goto_4
    const/4 v0, 0x0

    return v0
.end method

.method private finishEncode([BLjava/lang/String;Ljava/lang/String;)V
    .locals 7

    .line 951
    invoke-direct {p0, p1, p2}, Lcom/cyril/app/MainActivity;->landFile([BLjava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 952
    new-instance v4, Ljava/io/File;

    invoke-direct {p0}, Lcom/cyril/app/MainActivity;->cyrDir()Ljava/io/File;

    move-result-object v0

    invoke-direct {v4, v0, p2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 953
    iput-object p1, p0, Lcom/cyril/app/MainActivity;->pendingBytes:[B

    .line 954
    iput-object p2, p0, Lcom/cyril/app/MainActivity;->pendingName:Ljava/lang/String;

    .line 955
    invoke-virtual {v4}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 956
    invoke-static {v4}, Landroid/net/Uri;->fromFile(Ljava/io/File;)Landroid/net/Uri;

    move-result-object v0

    iput-object v0, p0, Lcom/cyril/app/MainActivity;->currentUri:Landroid/net/Uri;

    .line 957
    iput-object p2, p0, Lcom/cyril/app/MainActivity;->currentName:Ljava/lang/String;

    .line 959
    :cond_0
    iget-object p2, p0, Lcom/cyril/app/MainActivity;->ui:Landroid/os/Handler;

    new-instance v6, Lcom/cyril/app/MainActivity$$ExternalSyntheticLambda55;

    move-object v0, v6

    move-object v1, p0

    move-object v2, p3

    move-object v5, p1

    invoke-direct/range {v0 .. v5}, Lcom/cyril/app/MainActivity$$ExternalSyntheticLambda55;-><init>(Lcom/cyril/app/MainActivity;Ljava/lang/String;Ljava/lang/String;Ljava/io/File;[B)V

    invoke-virtual {p2, v6}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 967
    return-void
.end method

.method private static fmt(J)Ljava/lang/String;
    .locals 5

    .line 1529
    const-wide/16 v0, 0x0

    invoke-static {v0, v1, p0, p1}, Ljava/lang/Math;->max(JJ)J

    move-result-wide p0

    const-wide/16 v0, 0x3e8

    div-long/2addr p0, v0

    .line 1530
    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    const-wide/16 v1, 0x3c

    div-long v3, p0, v1

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    rem-long/2addr p0, v1

    invoke-static {p0, p1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p0

    filled-new-array {v3, p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string p1, "%02d:%02d"

    invoke-static {v0, p1, p0}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private handleIntent(Landroid/content/Intent;)V
    .locals 2

    .line 331
    if-eqz p1, :cond_1

    const-string v0, "android.intent.action.VIEW"

    invoke-virtual {p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-virtual {p1}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 332
    :cond_0
    invoke-virtual {p1}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p1

    .line 333
    invoke-direct {p0, p1}, Lcom/cyril/app/MainActivity;->displayName(Landroid/net/Uri;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, p1, v0}, Lcom/cyril/app/MainActivity;->openCyr(Landroid/net/Uri;Ljava/lang/String;)V

    .line 334
    return-void

    .line 331
    :cond_1
    :goto_0
    return-void
.end method

.method private hifiDir()Ljava/io/File;
    .locals 3

    .line 354
    new-instance v0, Ljava/io/File;

    invoke-virtual {p0}, Lcom/cyril/app/MainActivity;->getCacheDir()Ljava/io/File;

    move-result-object v1

    const-string v2, "hifi"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 356
    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    .line 357
    return-object v0
.end method

.method private humanKb(J)Ljava/lang/String;
    .locals 3

    .line 1298
    const-wide/32 v0, 0x100000

    cmp-long v0, p1, v0

    if-ltz v0, :cond_0

    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    long-to-double p1, p1

    const-wide/high16 v1, 0x4130000000000000L    # 1048576.0

    div-double/2addr p1, v1

    invoke-static {p1, p2}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    const-string p2, "%.1f MB"

    invoke-static {v0, p2, p1}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 1299
    :cond_0
    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    long-to-double p1, p1

    const-wide/high16 v1, 0x4090000000000000L    # 1024.0

    div-double/2addr p1, v1

    invoke-static {p1, p2}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    const-string p2, "%.0f KB"

    invoke-static {v0, p2, p1}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method static synthetic lambda$applyInsets$22(IIIILandroid/view/View;Landroid/view/WindowInsets;)Landroid/view/WindowInsets;
    .locals 1

    .line 440
    invoke-virtual {p5}, Landroid/view/WindowInsets;->getSystemWindowInsetTop()I

    move-result v0

    add-int/2addr p1, v0

    .line 441
    invoke-virtual {p5}, Landroid/view/WindowInsets;->getSystemWindowInsetBottom()I

    move-result v0

    add-int/2addr p3, v0

    .line 440
    invoke-virtual {p4, p0, p1, p2, p3}, Landroid/view/View;->setPadding(IIII)V

    .line 442
    return-object p5
.end method

.method static synthetic lambda$loadLocalCyr$46(Ljava/io/File;Ljava/io/File;)I
    .locals 2

    .line 1037
    invoke-virtual {p1}, Ljava/io/File;->lastModified()J

    move-result-wide v0

    invoke-virtual {p0}, Ljava/io/File;->lastModified()J

    move-result-wide p0

    invoke-static {v0, v1, p0, p1}, Ljava/lang/Long;->compare(JJ)I

    move-result p0

    return p0
.end method

.method static synthetic lambda$onCreate$10(Landroid/view/View;)V
    .locals 0

    .line 284
    return-void
.end method

.method static synthetic lambda$onCreate$2(Lcom/cyril/app/RingView;F)V
    .locals 0

    .line 212
    invoke-virtual {p0, p1}, Lcom/cyril/app/RingView;->push(F)V

    return-void
.end method

.method static synthetic lambda$sortAndRefresh$39(Lcom/cyril/codec/CyrScanner$Item;Lcom/cyril/codec/CyrScanner$Item;)I
    .locals 2

    .line 739
    iget-wide v0, p1, Lcom/cyril/codec/CyrScanner$Item;->modified:J

    iget-wide p0, p0, Lcom/cyril/codec/CyrScanner$Item;->modified:J

    invoke-static {v0, v1, p0, p1}, Ljava/lang/Long;->compare(JJ)I

    move-result p0

    return p0
.end method

.method private landFile([BLjava/lang/String;)Ljava/lang/String;
    .locals 7

    .line 974
    const-string v0, "is_pending"

    const-string v1, "\n"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    .line 977
    :try_start_0
    invoke-direct {p0}, Lcom/cyril/app/MainActivity;->cyrDir()Ljava/io/File;

    move-result-object v3

    .line 978
    invoke-virtual {v3}, Ljava/io/File;->exists()Z

    move-result v4

    if-nez v4, :cond_0

    invoke-virtual {v3}, Ljava/io/File;->mkdirs()Z

    .line 979
    :cond_0
    new-instance v4, Ljava/io/File;

    invoke-direct {v4, v3, p2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 980
    new-instance v3, Ljava/io/FileOutputStream;

    invoke-direct {v3, v4}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 981
    :try_start_1
    invoke-virtual {v3, p1}, Ljava/io/FileOutputStream;->write([B)V

    .line 982
    invoke-virtual {v3}, Ljava/io/FileOutputStream;->flush()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 983
    :try_start_2
    invoke-virtual {v3}, Ljava/io/FileOutputStream;->close()V

    .line 984
    invoke-virtual {v4}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 987
    goto :goto_1

    .line 980
    :catchall_0
    move-exception v4

    :try_start_3
    invoke-virtual {v3}, Ljava/io/FileOutputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception v3

    :try_start_4
    invoke-virtual {v4, v3}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_0
    throw v4
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    .line 985
    :catchall_2
    move-exception v3

    .line 986
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "\u5199\u5165\u5e94\u7528\u76ee\u5f55\u5931\u8d25\uff1a"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-static {v3}, Lcom/cyril/app/MainActivity;->msg(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {p0, v3}, Lcom/cyril/app/MainActivity;->appendLog(Ljava/lang/String;)V

    .line 990
    :goto_1
    :try_start_5
    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v4, 0x1d

    if-lt v3, v4, :cond_6

    .line 991
    new-instance v3, Landroid/content/ContentValues;

    invoke-direct {v3}, Landroid/content/ContentValues;-><init>()V

    .line 992
    const-string v4, "_display_name"

    invoke-virtual {v3, v4, p2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 993
    const-string v4, "mime_type"

    const-string v5, "application/octet-stream"

    invoke-virtual {v3, v4, v5}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 994
    const-string v4, "relative_path"

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v6, Landroid/os/Environment;->DIRECTORY_DOWNLOADS:Ljava/lang/String;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, "/CyrilCodec"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v4, v5}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 996
    const/4 v4, 0x1

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v3, v0, v4}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 997
    invoke-virtual {p0}, Lcom/cyril/app/MainActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v4

    sget-object v5, Landroid/provider/MediaStore$Downloads;->EXTERNAL_CONTENT_URI:Landroid/net/Uri;

    .line 998
    invoke-virtual {v4, v5, v3}, Landroid/content/ContentResolver;->insert(Landroid/net/Uri;Landroid/content/ContentValues;)Landroid/net/Uri;

    move-result-object v4

    .line 999
    if-eqz v4, :cond_5

    .line 1000
    invoke-virtual {p0}, Lcom/cyril/app/MainActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v5

    invoke-virtual {v5, v4}, Landroid/content/ContentResolver;->openOutputStream(Landroid/net/Uri;)Ljava/io/OutputStream;

    move-result-object v5
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_7

    .line 1001
    if-eqz v5, :cond_2

    .line 1002
    :try_start_6
    invoke-virtual {v5, p1}, Ljava/io/OutputStream;->write([B)V

    .line 1003
    invoke-virtual {v5}, Ljava/io/OutputStream;->flush()V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_3

    goto :goto_3

    .line 1000
    :catchall_3
    move-exception p1

    if-eqz v5, :cond_1

    :try_start_7
    invoke-virtual {v5}, Ljava/io/OutputStream;->close()V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_4

    goto :goto_2

    :catchall_4
    move-exception p2

    :try_start_8
    invoke-virtual {p1, p2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_1
    :goto_2
    throw p1

    .line 1005
    :cond_2
    :goto_3
    if-eqz v5, :cond_3

    invoke-virtual {v5}, Ljava/io/OutputStream;->close()V

    .line 1006
    :cond_3
    invoke-virtual {v3}, Landroid/content/ContentValues;->clear()V

    .line 1007
    const/4 p1, 0x0

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v3, v0, p1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 1008
    invoke-virtual {p0}, Lcom/cyril/app/MainActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p1

    const/4 v0, 0x0

    invoke-virtual {p1, v4, v3, v0, v0}, Landroid/content/ContentResolver;->update(Landroid/net/Uri;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    .line 1009
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->length()I

    move-result p1

    if-lez p1, :cond_4

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1010
    :cond_4
    const-string p1, "Download/CyrilCodec/"

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1012
    :cond_5
    goto :goto_4

    .line 1013
    :cond_6
    new-instance v0, Ljava/io/File;

    sget-object v3, Landroid/os/Environment;->DIRECTORY_DOWNLOADS:Ljava/lang/String;

    invoke-static {v3}, Landroid/os/Environment;->getExternalStoragePublicDirectory(Ljava/lang/String;)Ljava/io/File;

    move-result-object v3

    const-string v4, "CyrilCodec"

    invoke-direct {v0, v3, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 1015
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v3

    if-nez v3, :cond_7

    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    .line 1016
    :cond_7
    new-instance v3, Ljava/io/File;

    invoke-direct {v3, v0, p2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 1017
    new-instance p2, Ljava/io/FileOutputStream;

    invoke-direct {p2, v3}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_7

    .line 1018
    :try_start_9
    invoke-virtual {p2, p1}, Ljava/io/FileOutputStream;->write([B)V

    .line 1019
    invoke-virtual {p2}, Ljava/io/FileOutputStream;->flush()V
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_5

    .line 1020
    :try_start_a
    invoke-virtual {p2}, Ljava/io/FileOutputStream;->close()V

    .line 1021
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->length()I

    move-result p1

    if-lez p1, :cond_8

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1022
    :cond_8
    invoke-virtual {v3}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_7

    .line 1026
    :goto_4
    goto :goto_6

    .line 1017
    :catchall_5
    move-exception p1

    :try_start_b
    invoke-virtual {p2}, Ljava/io/FileOutputStream;->close()V
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_6

    goto :goto_5

    :catchall_6
    move-exception p2

    :try_start_c
    invoke-virtual {p1, p2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_5
    throw p1
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_7

    .line 1024
    :catchall_7
    move-exception p1

    .line 1025
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "\u5199\u5165\u4e0b\u8f7d\u76ee\u5f55\u5931\u8d25\uff08\u4e0d\u5f71\u54cd\u79c1\u6709\u76ee\u5f55\uff09\uff1a"

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-static {p1}, Lcom/cyril/app/MainActivity;->msg(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/cyril/app/MainActivity;->appendLog(Ljava/lang/String;)V

    .line 1028
    :goto_6
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->length()I

    move-result p1

    if-nez p1, :cond_9

    const-string p1, "\uff08\u5199\u5165\u5931\u8d25\uff0c\u8bf7\u68c0\u67e5\u5b58\u50a8\u6743\u9650\uff09"

    goto :goto_7

    :cond_9
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    :goto_7
    return-object p1
.end method

.method private loadLocalCyr()V
    .locals 14

    .line 1034
    :try_start_0
    invoke-direct {p0}, Lcom/cyril/app/MainActivity;->cyrDir()Ljava/io/File;

    move-result-object v0

    .line 1035
    invoke-virtual {v0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0

    .line 1036
    if-nez v0, :cond_0

    return-void

    .line 1037
    :cond_0
    new-instance v1, Lcom/cyril/app/MainActivity$$ExternalSyntheticLambda53;

    invoke-direct {v1}, Lcom/cyril/app/MainActivity$$ExternalSyntheticLambda53;-><init>()V

    invoke-static {v0, v1}, Ljava/util/Arrays;->sort([Ljava/lang/Object;Ljava/util/Comparator;)V

    .line 1038
    array-length v1, v0

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    if-ge v3, v1, :cond_5

    aget-object v4, v0, v3

    .line 1039
    invoke-virtual {v4}, Ljava/io/File;->isFile()Z

    move-result v5

    if-eqz v5, :cond_4

    invoke-virtual {v4}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v5

    sget-object v6, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v5, v6}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v5

    const-string v6, ".cyr"

    invoke-virtual {v5, v6}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_1

    goto :goto_3

    .line 1040
    :cond_1
    nop

    .line 1041
    move v5, v2

    :goto_1
    iget-object v6, p0, Lcom/cyril/app/MainActivity;->items:Ljava/util/List;

    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v6

    if-ge v5, v6, :cond_3

    .line 1042
    invoke-virtual {v4}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v6

    iget-object v7, p0, Lcom/cyril/app/MainActivity;->items:Ljava/util/List;

    invoke-interface {v7, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/cyril/codec/CyrScanner$Item;

    iget-object v7, v7, Lcom/cyril/codec/CyrScanner$Item;->name:Ljava/lang/String;

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_2

    .line 1043
    nop

    .line 1044
    const/4 v5, 0x1

    goto :goto_2

    .line 1041
    :cond_2
    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    :cond_3
    move v5, v2

    .line 1047
    :goto_2
    if-nez v5, :cond_4

    iget-object v5, p0, Lcom/cyril/app/MainActivity;->items:Ljava/util/List;

    new-instance v13, Lcom/cyril/codec/CyrScanner$Item;

    invoke-static {v4}, Landroid/net/Uri;->fromFile(Ljava/io/File;)Landroid/net/Uri;

    move-result-object v7

    invoke-virtual {v4}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v4}, Ljava/io/File;->length()J

    move-result-wide v9

    invoke-virtual {v4}, Ljava/io/File;->lastModified()J

    move-result-wide v11

    move-object v6, v13

    invoke-direct/range {v6 .. v12}, Lcom/cyril/codec/CyrScanner$Item;-><init>(Landroid/net/Uri;Ljava/lang/String;JJ)V

    invoke-interface {v5, v13}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1038
    :cond_4
    :goto_3
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 1049
    :cond_5
    iget-object v0, p0, Lcom/cyril/app/MainActivity;->adapter:Lcom/cyril/app/MainActivity$CyrAdapter;

    if-eqz v0, :cond_6

    iget-object v0, p0, Lcom/cyril/app/MainActivity;->items:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_6

    iget-object v0, p0, Lcom/cyril/app/MainActivity;->adapter:Lcom/cyril/app/MainActivity$CyrAdapter;

    invoke-virtual {v0}, Lcom/cyril/app/MainActivity$CyrAdapter;->notifyDataSetChanged()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1051
    :cond_6
    goto :goto_4

    .line 1050
    :catchall_0
    move-exception v0

    .line 1052
    :goto_4
    return-void
.end method

.method private measureResidualDelay([S[B)I
    .locals 5

    .line 1056
    new-instance v0, Ljava/io/File;

    invoke-virtual {p0}, Lcom/cyril/app/MainActivity;->getCacheDir()Ljava/io/File;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "resprobe_"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v3

    invoke-virtual {v2, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ".m4a"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 1058
    :try_start_0
    new-instance v1, Ljava/io/FileOutputStream;

    invoke-direct {v1, v0}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 1059
    :try_start_1
    invoke-virtual {v1, p2}, Ljava/io/FileOutputStream;->write([B)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 1060
    :try_start_2
    invoke-virtual {v1}, Ljava/io/FileOutputStream;->close()V

    .line 1061
    invoke-static {v0}, Landroid/net/Uri;->fromFile(Ljava/io/File;)Landroid/net/Uri;

    move-result-object p2

    const-string v1, "resprobe.m4a"

    const/16 v2, 0x5dc0

    invoke-static {p0, p2, v2, v1}, Lcom/cyril/codec/AudioImport;->decode(Landroid/content/Context;Landroid/net/Uri;ILjava/lang/String;)Lcom/cyril/codec/AudioImport$Result;

    move-result-object p2

    .line 1062
    iget-object p2, p2, Lcom/cyril/codec/AudioImport$Result;->pcm:[F

    const/16 v1, 0x1000

    invoke-static {p1, p2, v1, v1}, Lcom/cyril/app/MainActivity;->findLag([S[FII)I

    move-result p1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 1063
    nop

    .line 1068
    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    .line 1063
    return p1

    .line 1058
    :catchall_0
    move-exception p1

    :try_start_3
    invoke-virtual {v1}, Ljava/io/FileOutputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception p2

    :try_start_4
    invoke-virtual {p1, p2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_0
    throw p1
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    .line 1064
    :catchall_2
    move-exception p1

    .line 1065
    nop

    .line 1068
    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    .line 1065
    const/4 p1, 0x0

    return p1
.end method

.method private metaFor(Lcom/cyril/codec/CyrScanner$Item;)Ljava/lang/String;
    .locals 18

    .line 1202
    move-object/from16 v1, p0

    move-object/from16 v0, p1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v3, v0, Lcom/cyril/codec/CyrScanner$Item;->uri:Landroid/net/Uri;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "|"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-wide v3, v0, Lcom/cyril/codec/CyrScanner$Item;->size:J

    invoke-virtual {v2, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 1203
    iget-object v3, v1, Lcom/cyril/app/MainActivity;->metaCache:Ljava/util/HashMap;

    invoke-virtual {v3, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 1204
    if-eqz v3, :cond_0

    return-object v3

    .line 1205
    :cond_0
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    iget-wide v4, v0, Lcom/cyril/codec/CyrScanner$Item;->size:J

    invoke-static {v4, v5}, Lcom/cyril/codec/CyrScanner;->human(J)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "   \u89e3\u6790\u4e2d\u2026"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 1206
    :try_start_0
    invoke-virtual/range {p0 .. p0}, Lcom/cyril/app/MainActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v4

    iget-object v5, v0, Lcom/cyril/codec/CyrScanner$Item;->uri:Landroid/net/Uri;

    invoke-virtual {v4, v5}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    move-result-object v4
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 1207
    const/16 v5, 0x30

    :try_start_1
    new-array v6, v5, [B

    .line 1208
    const/4 v7, 0x0

    .line 1209
    :goto_0
    if-ge v7, v5, :cond_2

    .line 1210
    rsub-int/lit8 v8, v7, 0x30

    invoke-virtual {v4, v6, v7, v8}, Ljava/io/InputStream;->read([BII)I

    move-result v8

    .line 1211
    if-gtz v8, :cond_1

    goto :goto_1

    .line 1212
    :cond_1
    add-int/2addr v7, v8

    .line 1213
    goto :goto_0

    .line 1214
    :cond_2
    :goto_1
    if-ne v7, v5, :cond_9

    .line 1215
    invoke-static {v6}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object v5

    sget-object v6, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {v5, v6}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v5

    .line 1216
    const/4 v6, 0x4

    invoke-virtual {v5, v6}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    move-result-object v7

    check-cast v7, Ljava/nio/ByteBuffer;

    .line 1217
    invoke-virtual {v5}, Ljava/nio/ByteBuffer;->getShort()S

    .line 1218
    invoke-virtual {v5}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v7

    const v8, 0xffff

    and-int/2addr v7, v8

    .line 1219
    invoke-virtual {v5}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v9

    and-int/2addr v9, v8

    .line 1220
    invoke-virtual {v5}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v10

    .line 1221
    invoke-virtual {v5}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v11

    and-int/2addr v11, v8

    .line 1222
    invoke-virtual {v5}, Ljava/nio/ByteBuffer;->getShort()S

    .line 1223
    invoke-virtual {v5}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v12

    and-int/2addr v8, v12

    .line 1224
    invoke-virtual {v5}, Ljava/nio/ByteBuffer;->getShort()S

    .line 1225
    invoke-virtual {v5}, Ljava/nio/ByteBuffer;->getInt()I

    .line 1226
    invoke-virtual {v5}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v12

    .line 1227
    invoke-virtual {v5}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v5

    .line 1228
    if-lez v10, :cond_3

    move v15, v7

    int-to-double v6, v12

    int-to-double v13, v10

    div-double/2addr v6, v13

    goto :goto_2

    :cond_3
    move v15, v7

    const-wide/16 v6, 0x0

    .line 1229
    :goto_2
    const-wide/16 v12, 0x0

    cmpl-double v10, v6, v12

    const-wide v16, 0x408f400000000000L    # 1000.0

    if-lez v10, :cond_4

    mul-int/lit8 v5, v5, 0x8

    int-to-double v12, v5

    div-double/2addr v12, v6

    div-double v13, v12, v16

    goto :goto_3

    :cond_4
    move-wide v13, v12

    .line 1230
    :goto_3
    and-int/lit8 v5, v15, 0x2

    if-eqz v5, :cond_5

    const-string v5, "\u9ad8\u4fdd\u771f"

    goto :goto_5

    .line 1231
    :cond_5
    const/4 v5, 0x4

    and-int/2addr v5, v15

    if-eqz v5, :cond_7

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "\u795e\u7ecf+"

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    if-nez v9, :cond_6

    const-string v8, "\u7ec6\u8282"

    goto :goto_4

    :cond_6
    const-string v8, "\u6b8b\u5dee"

    :goto_4
    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    goto :goto_5

    .line 1232
    :cond_7
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "\u795e\u7ecf "

    invoke-virtual {v5, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v8, " \u7ea7"

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 1233
    :goto_5
    sget-object v8, Ljava/util/Locale;->US:Ljava/util/Locale;

    const-string v9, "%s \u00b7 %.1f kbps \u00b7 %s%s \u00b7 %s"

    mul-double v6, v6, v16

    double-to-long v6, v6

    .line 1234
    invoke-static {v6, v7}, Lcom/cyril/app/MainActivity;->fmt(J)Ljava/lang/String;

    move-result-object v6

    invoke-static {v13, v14}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v7

    const/4 v10, 0x2

    if-ne v11, v10, :cond_8

    const-string v10, " \u7acb\u4f53\u58f0"

    goto :goto_6

    :cond_8
    const-string v10, ""

    :goto_6
    iget-wide v11, v0, Lcom/cyril/codec/CyrScanner$Item;->size:J

    .line 1235
    invoke-static {v11, v12}, Lcom/cyril/codec/CyrScanner;->human(J)Ljava/lang/String;

    move-result-object v0

    filled-new-array {v6, v7, v5, v10, v0}, [Ljava/lang/Object;

    move-result-object v0

    .line 1233
    invoke-static {v8, v9, v0}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    move-object v3, v0

    .line 1237
    :cond_9
    if-eqz v4, :cond_a

    :try_start_2
    invoke-virtual {v4}, Ljava/io/InputStream;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 1238
    :cond_a
    goto :goto_8

    .line 1206
    :catchall_0
    move-exception v0

    move-object v5, v0

    if-eqz v4, :cond_b

    :try_start_3
    invoke-virtual {v4}, Ljava/io/InputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_7

    :catchall_1
    move-exception v0

    move-object v4, v0

    :try_start_4
    invoke-virtual {v5, v4}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_b
    :goto_7
    throw v5
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    .line 1237
    :catchall_2
    move-exception v0

    .line 1239
    :goto_8
    iget-object v0, v1, Lcom/cyril/app/MainActivity;->metaCache:Ljava/util/HashMap;

    invoke-virtual {v0, v2, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1240
    return-object v3
.end method

.method private static msg(Ljava/lang/Throwable;)Ljava/lang/String;
    .locals 1

    .line 1524
    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    .line 1525
    if-nez v0, :cond_0

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    :cond_0
    return-object v0
.end method

.method private openCyr(Landroid/net/Uri;Ljava/lang/String;)V
    .locals 3

    .line 1247
    iget v0, p0, Lcom/cyril/app/MainActivity;->openGen:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/cyril/app/MainActivity;->openGen:I

    .line 1248
    iget-boolean v1, p0, Lcom/cyril/app/MainActivity;->busy:Z

    if-eqz v1, :cond_0

    .line 1249
    const-string p1, "\u6b63\u5728\u7f16\u7801\uff0c\u7b49\u5b83\u5b8c\u6210\u518d\u64ad"

    invoke-direct {p0, p1}, Lcom/cyril/app/MainActivity;->toast(Ljava/lang/String;)V

    .line 1250
    return-void

    .line 1252
    :cond_0
    iput-object p1, p0, Lcom/cyril/app/MainActivity;->currentUri:Landroid/net/Uri;

    .line 1253
    iput-object p2, p0, Lcom/cyril/app/MainActivity;->currentName:Ljava/lang/String;

    .line 1254
    iget-object v1, p0, Lcom/cyril/app/MainActivity;->tvNow:Landroid/widget/TextView;

    invoke-static {p2}, Lcom/cyril/app/MainActivity;->stripExt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1255
    iget-object v1, p0, Lcom/cyril/app/MainActivity;->tvTime:Landroid/widget/TextView;

    const-string v2, "00:00 / 00:00"

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1256
    iget-object v1, p0, Lcom/cyril/app/MainActivity;->playBar:Landroid/widget/SeekBar;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/widget/SeekBar;->setProgress(I)V

    .line 1258
    invoke-static {p0, p1}, Lcom/cyril/codec/HiFi;->isHiFi(Landroid/content/Context;Landroid/net/Uri;)Z

    move-result v1

    .line 1259
    iput-boolean v1, p0, Lcom/cyril/app/MainActivity;->curHiFi:Z

    .line 1260
    if-eqz v1, :cond_1

    .line 1261
    iget-object v1, p0, Lcom/cyril/app/MainActivity;->player:Lcom/cyril/app/CyPlayer;

    invoke-virtual {v1}, Lcom/cyril/app/CyPlayer;->stop()V

    .line 1262
    iget-object v1, p0, Lcom/cyril/app/MainActivity;->tvStatus:Landroid/widget/TextView;

    const-string v2, "\u9ad8\u4fdd\u771f\u6863\uff1a\u62bd\u53d6\u97f3\u8f68\u2026"

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1263
    iget-object v1, p0, Lcom/cyril/app/MainActivity;->pool:Ljava/util/concurrent/ExecutorService;

    new-instance v2, Lcom/cyril/app/MainActivity$$ExternalSyntheticLambda64;

    invoke-direct {v2, p0, p1, v0, p2}, Lcom/cyril/app/MainActivity$$ExternalSyntheticLambda64;-><init>(Lcom/cyril/app/MainActivity;Landroid/net/Uri;ILjava/lang/String;)V

    invoke-interface {v1, v2}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    goto :goto_0

    .line 1276
    :cond_1
    iget-object v1, p0, Lcom/cyril/app/MainActivity;->hifi:Lcom/cyril/app/HiFiPlayer;

    invoke-virtual {v1}, Lcom/cyril/app/HiFiPlayer;->stop()V

    .line 1277
    iget-object v1, p0, Lcom/cyril/app/MainActivity;->neural:Lcom/cyril/codec/NeuralCodec;

    invoke-virtual {v1}, Lcom/cyril/codec/NeuralCodec;->isLoaded()Z

    move-result v1

    if-eqz v1, :cond_2

    .line 1278
    iget-object v0, p0, Lcom/cyril/app/MainActivity;->player:Lcom/cyril/app/CyPlayer;

    invoke-virtual {v0, p1, p2}, Lcom/cyril/app/CyPlayer;->open(Landroid/net/Uri;Ljava/lang/String;)V

    goto :goto_0

    .line 1281
    :cond_2
    iget-object v1, p0, Lcom/cyril/app/MainActivity;->tvStatus:Landroid/widget/TextView;

    const-string v2, "\u6b63\u5728\u52a0\u8f7d\u795e\u7ecf\u6a21\u578b\uff08\u9996\u6b21\u7ea6\u51e0\u79d2\uff09\u2026"

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1282
    iget-object v1, p0, Lcom/cyril/app/MainActivity;->pool:Ljava/util/concurrent/ExecutorService;

    new-instance v2, Lcom/cyril/app/MainActivity$$ExternalSyntheticLambda65;

    invoke-direct {v2, p0, v0, p1, p2}, Lcom/cyril/app/MainActivity$$ExternalSyntheticLambda65;-><init>(Lcom/cyril/app/MainActivity;ILandroid/net/Uri;Ljava/lang/String;)V

    invoke-interface {v1, v2}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 1295
    :goto_0
    return-void
.end method

.method private pickAudio()V
    .locals 4

    .line 751
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.OPEN_DOCUMENT"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 752
    const-string v1, "android.intent.category.OPENABLE"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 753
    const-string v1, "*/*"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    .line 754
    const-string v1, "application/ogg"

    const-string v2, "application/octet-stream"

    const-string v3, "audio/*"

    filled-new-array {v3, v1, v2}, [Ljava/lang/String;

    move-result-object v1

    const-string v2, "android.intent.extra.MIME_TYPES"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;[Ljava/lang/String;)Landroid/content/Intent;

    .line 755
    const/16 v1, 0x3e9

    invoke-virtual {p0, v0, v1}, Lcom/cyril/app/MainActivity;->startActivityForResult(Landroid/content/Intent;I)V

    .line 756
    return-void
.end method

.method private pickBackground()V
    .locals 2

    .line 570
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.OPEN_DOCUMENT"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 571
    const-string v1, "android.intent.category.OPENABLE"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 572
    const-string v1, "image/*"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    .line 573
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 574
    const/16 v1, 0x3f0

    invoke-virtual {p0, v0, v1}, Lcom/cyril/app/MainActivity;->startActivityForResult(Landroid/content/Intent;I)V

    .line 575
    return-void
.end method

.method private pickCyr()V
    .locals 2

    .line 759
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.OPEN_DOCUMENT"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 760
    const-string v1, "android.intent.category.OPENABLE"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 761
    const-string v1, "*/*"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    .line 762
    const/16 v1, 0x3ea

    invoke-virtual {p0, v0, v1}, Lcom/cyril/app/MainActivity;->startActivityForResult(Landroid/content/Intent;I)V

    .line 763
    return-void
.end method

.method private pickFolder()V
    .locals 2

    .line 744
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.OPEN_DOCUMENT_TREE"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 745
    const/16 v1, 0x41

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 746
    const/16 v1, 0x3ed

    invoke-virtual {p0, v0, v1}, Lcom/cyril/app/MainActivity;->startActivityForResult(Landroid/content/Intent;I)V

    .line 747
    return-void
.end method

.method private progressPost(I)V
    .locals 2

    .line 1516
    iget-object v0, p0, Lcom/cyril/app/MainActivity;->ui:Landroid/os/Handler;

    new-instance v1, Lcom/cyril/app/MainActivity$$ExternalSyntheticLambda46;

    invoke-direct {v1, p0, p1}, Lcom/cyril/app/MainActivity$$ExternalSyntheticLambda46;-><init>(Lcom/cyril/app/MainActivity;I)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 1517
    return-void
.end method

.method private push(ILcom/cyril/codec/CyrScanner$Item;)V
    .locals 2

    .line 717
    iget v0, p0, Lcom/cyril/app/MainActivity;->scanGen:I

    if-eq p1, v0, :cond_0

    return-void

    .line 718
    :cond_0
    iget-object v0, p0, Lcom/cyril/app/MainActivity;->ui:Landroid/os/Handler;

    new-instance v1, Lcom/cyril/app/MainActivity$$ExternalSyntheticLambda58;

    invoke-direct {v1, p0, p1, p2}, Lcom/cyril/app/MainActivity$$ExternalSyntheticLambda58;-><init>(Lcom/cyril/app/MainActivity;ILcom/cyril/codec/CyrScanner$Item;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 725
    return-void
.end method

.method private refreshLocalList(Ljava/io/File;J)V
    .locals 10

    .line 1111
    if-eqz p1, :cond_4

    invoke-virtual {p1}, Ljava/io/File;->exists()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_2

    .line 1112
    :cond_0
    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v3

    .line 1113
    const/4 v0, 0x0

    move v1, v0

    :goto_0
    iget-object v2, p0, Lcom/cyril/app/MainActivity;->items:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_2

    .line 1114
    iget-object v2, p0, Lcom/cyril/app/MainActivity;->items:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/cyril/codec/CyrScanner$Item;

    iget-object v2, v2, Lcom/cyril/codec/CyrScanner$Item;->name:Ljava/lang/String;

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 1115
    iget-object v2, p0, Lcom/cyril/app/MainActivity;->items:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    .line 1116
    goto :goto_1

    .line 1113
    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 1119
    :cond_2
    :goto_1
    iget-object v8, p0, Lcom/cyril/app/MainActivity;->items:Ljava/util/List;

    new-instance v9, Lcom/cyril/codec/CyrScanner$Item;

    invoke-static {p1}, Landroid/net/Uri;->fromFile(Ljava/io/File;)Landroid/net/Uri;

    move-result-object v2

    invoke-virtual {p1}, Ljava/io/File;->lastModified()J

    move-result-wide v6

    move-object v1, v9

    move-wide v4, p2

    invoke-direct/range {v1 .. v7}, Lcom/cyril/codec/CyrScanner$Item;-><init>(Landroid/net/Uri;Ljava/lang/String;JJ)V

    invoke-interface {v8, v0, v9}, Ljava/util/List;->add(ILjava/lang/Object;)V

    .line 1120
    iget-object p1, p0, Lcom/cyril/app/MainActivity;->adapter:Lcom/cyril/app/MainActivity$CyrAdapter;

    if-eqz p1, :cond_3

    iget-object p1, p0, Lcom/cyril/app/MainActivity;->adapter:Lcom/cyril/app/MainActivity$CyrAdapter;

    invoke-virtual {p1}, Lcom/cyril/app/MainActivity$CyrAdapter;->notifyDataSetChanged()V

    .line 1121
    :cond_3
    iget-object p1, p0, Lcom/cyril/app/MainActivity;->list:Landroid/widget/ListView;

    invoke-virtual {p1, v0}, Landroid/widget/ListView;->setSelection(I)V

    .line 1122
    return-void

    .line 1111
    :cond_4
    :goto_2
    return-void
.end method

.method private renameItem(Lcom/cyril/codec/CyrScanner$Item;)V
    .locals 4

    .line 1167
    iget-object v0, p1, Lcom/cyril/codec/CyrScanner$Item;->uri:Landroid/net/Uri;

    invoke-virtual {v0}, Landroid/net/Uri;->getScheme()Ljava/lang/String;

    move-result-object v0

    const-string v1, "file"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 1168
    const-string p1, "\u53ea\u6709\u5e94\u7528\u76ee\u5f55\u91cc\u7684\u6587\u4ef6\u80fd\u6539\u540d"

    invoke-direct {p0, p1}, Lcom/cyril/app/MainActivity;->toast(Ljava/lang/String;)V

    .line 1169
    return-void

    .line 1171
    :cond_0
    new-instance v0, Ljava/io/File;

    iget-object v1, p1, Lcom/cyril/codec/CyrScanner$Item;->uri:Landroid/net/Uri;

    invoke-virtual {v1}, Landroid/net/Uri;->getPath()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 1172
    new-instance v1, Landroid/widget/EditText;

    invoke-direct {v1, p0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 1173
    invoke-virtual {v0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 1174
    invoke-virtual {v1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v2

    invoke-interface {v2}, Landroid/text/Editable;->length()I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/widget/EditText;->setSelection(I)V

    .line 1175
    new-instance v2, Landroid/app/AlertDialog$Builder;

    invoke-direct {v2, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 1176
    const-string v3, "\u91cd\u547d\u540d"

    invoke-virtual {v2, v3}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v2

    .line 1177
    invoke-virtual {v2, v1}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object v2

    new-instance v3, Lcom/cyril/app/MainActivity$$ExternalSyntheticLambda3;

    invoke-direct {v3, p0, v1, v0, p1}, Lcom/cyril/app/MainActivity$$ExternalSyntheticLambda3;-><init>(Lcom/cyril/app/MainActivity;Landroid/widget/EditText;Ljava/io/File;Lcom/cyril/codec/CyrScanner$Item;)V

    .line 1178
    const-string p1, "\u786e\u5b9a"

    invoke-virtual {v2, p1, v3}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 1191
    const-string v0, "\u53d6\u6d88"

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 1192
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 1193
    return-void
.end method

.method private requestStorageThenScan()V
    .locals 5

    .line 597
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1e

    if-lt v0, v1, :cond_1

    .line 598
    invoke-static {}, Landroid/os/Environment;->isExternalStorageManager()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 599
    invoke-direct {p0}, Lcom/cyril/app/MainActivity;->startFullScan()V

    .line 600
    return-void

    .line 602
    :cond_0
    const-string v0, "\u7ed9\u4e00\u6b21\u300c\u6240\u6709\u6587\u4ef6\u8bbf\u95ee\u300d\uff0c\u4ee5\u540e\u5168\u76d8\u79d2\u626b"

    invoke-direct {p0, v0}, Lcom/cyril/app/MainActivity;->toast(Ljava/lang/String;)V

    .line 604
    const/16 v0, 0x3ee

    :try_start_0
    new-instance v1, Landroid/content/Intent;

    const-string v2, "android.settings.MANAGE_APP_ALL_FILES_ACCESS_PERMISSION"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "package:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    .line 605
    invoke-virtual {p0}, Lcom/cyril/app/MainActivity;->getPackageName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v3

    invoke-direct {v1, v2, v3}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    .line 604
    invoke-virtual {p0, v1, v0}, Lcom/cyril/app/MainActivity;->startActivityForResult(Landroid/content/Intent;I)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 606
    :catch_0
    move-exception v1

    .line 607
    new-instance v1, Landroid/content/Intent;

    const-string v2, "android.settings.MANAGE_ALL_FILES_ACCESS_PERMISSION"

    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v1, v0}, Lcom/cyril/app/MainActivity;->startActivityForResult(Landroid/content/Intent;I)V

    .line 608
    :goto_0
    goto :goto_1

    .line 609
    :cond_1
    const-string v0, "android.permission.READ_EXTERNAL_STORAGE"

    invoke-virtual {p0, v0}, Lcom/cyril/app/MainActivity;->checkSelfPermission(Ljava/lang/String;)I

    move-result v1

    if-nez v1, :cond_2

    .line 610
    invoke-direct {p0}, Lcom/cyril/app/MainActivity;->startFullScan()V

    goto :goto_1

    .line 612
    :cond_2
    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0x3ef

    invoke-virtual {p0, v0, v1}, Lcom/cyril/app/MainActivity;->requestPermissions([Ljava/lang/String;I)V

    .line 614
    :goto_1
    return-void
.end method

.method private row(Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/view/View;
    .locals 5

    .line 555
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 556
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 557
    const/4 p1, -0x1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 558
    const/high16 v1, 0x41600000    # 14.0f

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 559
    const/16 v2, 0x10

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setGravity(I)V

    .line 560
    const/high16 v2, 0x41500000    # 13.0f

    const/high16 v3, 0x41300000    # 11.0f

    const/16 v4, 0x1c

    invoke-static {v0, v1, v4, v2, v3}, Lcom/cyril/app/Glass;->button(Landroid/widget/TextView;FIFF)V

    .line 561
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x2

    invoke-direct {v1, p1, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 563
    const/high16 p1, 0x40c00000    # 6.0f

    invoke-direct {p0, p1}, Lcom/cyril/app/MainActivity;->dpi(F)I

    move-result p1

    iput p1, v1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 564
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 565
    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 566
    return-object v0
.end method

.method private scheduleRefresh()V
    .locals 4

    .line 730
    iget-boolean v0, p0, Lcom/cyril/app/MainActivity;->refreshScheduled:Z

    if-eqz v0, :cond_0

    return-void

    .line 731
    :cond_0
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/cyril/app/MainActivity;->refreshScheduled:Z

    .line 732
    iget-object v0, p0, Lcom/cyril/app/MainActivity;->list:Landroid/widget/ListView;

    new-instance v1, Lcom/cyril/app/MainActivity$$ExternalSyntheticLambda44;

    invoke-direct {v1, p0}, Lcom/cyril/app/MainActivity$$ExternalSyntheticLambda44;-><init>(Lcom/cyril/app/MainActivity;)V

    const-wide/16 v2, 0xdc

    invoke-virtual {v0, v1, v2, v3}, Landroid/widget/ListView;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 736
    return-void
.end method

.method private setBusy(ZLjava/lang/String;)V
    .locals 3

    .line 1490
    iput-boolean p1, p0, Lcom/cyril/app/MainActivity;->busy:Z

    .line 1491
    if-eqz p1, :cond_0

    iget-object v0, p0, Lcom/cyril/app/MainActivity;->player:Lcom/cyril/app/CyPlayer;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/cyril/app/MainActivity;->player:Lcom/cyril/app/CyPlayer;

    invoke-virtual {v0}, Lcom/cyril/app/CyPlayer;->stop()V

    .line 1492
    :cond_0
    iget-object v0, p0, Lcom/cyril/app/MainActivity;->progress:Landroid/widget/ProgressBar;

    const/4 v1, 0x0

    if-eqz p1, :cond_1

    move v2, v1

    goto :goto_0

    :cond_1
    const/4 v2, 0x4

    :goto_0
    invoke-virtual {v0, v2}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 1493
    if-eqz p1, :cond_2

    iget-object v0, p0, Lcom/cyril/app/MainActivity;->progress:Landroid/widget/ProgressBar;

    invoke-virtual {v0, v1}, Landroid/widget/ProgressBar;->setProgress(I)V

    .line 1494
    :cond_2
    iget-object v0, p0, Lcom/cyril/app/MainActivity;->btnPickAudio:Landroid/widget/Button;

    xor-int/lit8 v1, p1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setEnabled(Z)V

    .line 1495
    iget-object v0, p0, Lcom/cyril/app/MainActivity;->btnPickCyr:Landroid/widget/Button;

    xor-int/lit8 v1, p1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setEnabled(Z)V

    .line 1496
    iget-object v0, p0, Lcom/cyril/app/MainActivity;->rbNeural:Landroid/widget/RadioButton;

    xor-int/lit8 v1, p1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/RadioButton;->setEnabled(Z)V

    .line 1497
    iget-object v0, p0, Lcom/cyril/app/MainActivity;->rbClassic:Landroid/widget/RadioButton;

    xor-int/lit8 v1, p1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/RadioButton;->setEnabled(Z)V

    .line 1498
    iget-object v0, p0, Lcom/cyril/app/MainActivity;->spQuality:Landroid/widget/Spinner;

    xor-int/lit8 p1, p1, 0x1

    invoke-virtual {v0, p1}, Landroid/widget/Spinner;->setEnabled(Z)V

    .line 1499
    if-eqz p2, :cond_3

    iget-object p1, p0, Lcom/cyril/app/MainActivity;->tvStatus:Landroid/widget/TextView;

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1500
    :cond_3
    return-void
.end method

.method private setQualityAdapter(Z)V
    .locals 2

    .line 813
    new-instance v0, Landroid/widget/ArrayAdapter;

    .line 814
    if-eqz p1, :cond_0

    sget-object p1, Lcom/cyril/app/MainActivity;->Q_LABEL:[Ljava/lang/String;

    goto :goto_0

    :cond_0
    sget-object p1, Lcom/cyril/app/MainActivity;->H_LABEL:[Ljava/lang/String;

    :goto_0
    const v1, 0x1090008

    invoke-direct {v0, p0, v1, p1}, Landroid/widget/ArrayAdapter;-><init>(Landroid/content/Context;I[Ljava/lang/Object;)V

    .line 815
    const p1, 0x1090009

    invoke-virtual {v0, p1}, Landroid/widget/ArrayAdapter;->setDropDownViewResource(I)V

    .line 816
    iget-object p1, p0, Lcom/cyril/app/MainActivity;->spQuality:Landroid/widget/Spinner;

    invoke-virtual {p1, v0}, Landroid/widget/Spinner;->setAdapter(Landroid/widget/SpinnerAdapter;)V

    .line 817
    iget-object p1, p0, Lcom/cyril/app/MainActivity;->spQuality:Landroid/widget/Spinner;

    iget-boolean v0, p0, Lcom/cyril/app/MainActivity;->busy:Z

    xor-int/lit8 v0, v0, 0x1

    invoke-virtual {p1, v0}, Landroid/widget/Spinner;->setEnabled(Z)V

    .line 818
    iget-object p1, p0, Lcom/cyril/app/MainActivity;->spQuality:Landroid/widget/Spinner;

    const/high16 v0, 0x3f800000    # 1.0f

    invoke-virtual {p1, v0}, Landroid/widget/Spinner;->setAlpha(F)V

    .line 819
    return-void
.end method

.method private showBgDialog()V
    .locals 7

    .line 483
    new-instance v0, Landroid/app/Dialog;

    invoke-direct {v0, p0}, Landroid/app/Dialog;-><init>(Landroid/content/Context;)V

    .line 484
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/app/Dialog;->requestWindowFeature(I)Z

    .line 486
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 487
    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 488
    const/high16 v3, 0x41700000    # 15.0f

    invoke-direct {p0, v3}, Lcom/cyril/app/MainActivity;->dpi(F)I

    move-result v3

    .line 489
    const/high16 v4, 0x41300000    # 11.0f

    invoke-direct {p0, v4}, Lcom/cyril/app/MainActivity;->dpi(F)I

    move-result v4

    invoke-virtual {v2, v3, v3, v3, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 490
    const/high16 v3, 0x41d00000    # 26.0f

    const/16 v4, 0x22

    invoke-static {v2, v3, v4}, Lcom/cyril/app/Glass;->pane(Landroid/view/View;FI)Landroid/graphics/drawable/Drawable;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 492
    new-instance v3, Landroid/widget/TextView;

    invoke-direct {v3, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 493
    const-string v4, "\u80cc\u666f"

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 494
    const/4 v4, -0x1

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTextColor(I)V

    .line 495
    const/high16 v4, 0x41800000    # 16.0f

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTextSize(F)V

    .line 496
    const/4 v4, 0x0

    invoke-virtual {v3, v4, v1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 497
    const/high16 v1, 0x40800000    # 4.0f

    invoke-direct {p0, v1}, Lcom/cyril/app/MainActivity;->dpi(F)I

    move-result v4

    invoke-direct {p0, v1}, Lcom/cyril/app/MainActivity;->dpi(F)I

    move-result v5

    const/4 v6, 0x0

    invoke-virtual {v3, v4, v6, v6, v5}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 498
    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 500
    new-instance v3, Landroid/widget/TextView;

    invoke-direct {v3, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 501
    const-string v4, "\u73bb\u7483\u4f1a\u900f\u51fa\u58c1\u7eb8\uff0c\u6a21\u7cca\u8d8a\u5f3a\u8d8a\u50cf\u78e8\u7802"

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 502
    const v4, -0x66000001

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTextColor(I)V

    .line 503
    const/high16 v4, 0x41200000    # 10.0f

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTextSize(F)V

    .line 504
    invoke-direct {p0, v1}, Lcom/cyril/app/MainActivity;->dpi(F)I

    move-result v4

    invoke-direct {p0, v1}, Lcom/cyril/app/MainActivity;->dpi(F)I

    move-result v1

    invoke-virtual {v3, v4, v6, v6, v1}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 505
    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 507
    new-instance v1, Lcom/cyril/app/MainActivity$$ExternalSyntheticLambda39;

    invoke-direct {v1, p0, v0}, Lcom/cyril/app/MainActivity$$ExternalSyntheticLambda39;-><init>(Lcom/cyril/app/MainActivity;Landroid/app/Dialog;)V

    const-string v3, "\ud83d\uddbc  \u4ece\u76f8\u518c\u9009\u4e00\u5f20"

    invoke-direct {p0, v3, v1}, Lcom/cyril/app/MainActivity;->row(Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 512
    new-instance v1, Lcom/cyril/app/MainActivity$$ExternalSyntheticLambda40;

    invoke-direct {v1, p0, v0}, Lcom/cyril/app/MainActivity$$ExternalSyntheticLambda40;-><init>(Lcom/cyril/app/MainActivity;Landroid/app/Dialog;)V

    const-string v3, "\u2728  \u6062\u590d\u9ed8\u8ba4\u6e10\u53d8"

    invoke-direct {p0, v3, v1}, Lcom/cyril/app/MainActivity;->row(Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 519
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\ud83e\uddca  \u6298\u5c04\u73bb\u7483\uff1a"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget-boolean v3, Lcom/cyril/app/GlassShader;->forceFallback:Z

    if-eqz v3, :cond_0

    const-string v3, "\u5173\uff08\u7eaf\u6e10\u53d8\u515c\u5e95\uff09"

    goto :goto_0

    .line 520
    :cond_0
    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v4, 0x21

    if-lt v3, v4, :cond_1

    const-string v3, "\u5f00\uff08\u771f\u6298\u5c04\uff09"

    goto :goto_0

    :cond_1
    const-string v3, "\u7cfb\u7edf\u4e0d\u652f\u6301\uff08<Android 13\uff09"

    :goto_0
    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    new-instance v3, Lcom/cyril/app/MainActivity$$ExternalSyntheticLambda41;

    invoke-direct {v3, p0, v0}, Lcom/cyril/app/MainActivity$$ExternalSyntheticLambda41;-><init>(Lcom/cyril/app/MainActivity;Landroid/app/Dialog;)V

    .line 519
    invoke-direct {p0, v1, v3}, Lcom/cyril/app/MainActivity;->row(Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 531
    const-string v1, "\u4e2d\u7b49\u6a21\u7cca"

    const-string v3, "\u5f3a\u6a21\u7cca"

    const-string v4, "\u4e0d\u6a21\u7cca"

    const-string v5, "\u8f7b\u5fae\u6a21\u7cca"

    filled-new-array {v4, v5, v1, v3}, [Ljava/lang/String;

    move-result-object v1

    .line 532
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "\ud83c\udf00  \u6a21\u7cca\u5f3a\u5ea6\uff1a"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const/4 v4, 0x3

    invoke-direct {p0}, Lcom/cyril/app/MainActivity;->blurLevel()I

    move-result v5

    invoke-static {v4, v5}, Ljava/lang/Math;->min(II)I

    move-result v4

    invoke-static {v6, v4}, Ljava/lang/Math;->max(II)I

    move-result v4

    aget-object v4, v1, v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    new-instance v4, Lcom/cyril/app/MainActivity$$ExternalSyntheticLambda42;

    invoke-direct {v4, p0, v0, v1}, Lcom/cyril/app/MainActivity$$ExternalSyntheticLambda42;-><init>(Lcom/cyril/app/MainActivity;Landroid/app/Dialog;[Ljava/lang/String;)V

    invoke-direct {p0, v3, v4}, Lcom/cyril/app/MainActivity;->row(Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 540
    invoke-virtual {v0, v2}, Landroid/app/Dialog;->setContentView(Landroid/view/View;)V

    .line 541
    invoke-virtual {v0}, Landroid/app/Dialog;->show()V

    .line 542
    invoke-virtual {v0}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    .line 543
    if-eqz v0, :cond_2

    .line 544
    new-instance v1, Landroid/graphics/drawable/ColorDrawable;

    invoke-direct {v1, v6}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-virtual {v0, v1}, Landroid/view/Window;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 545
    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Landroid/view/Window;->addFlags(I)V

    .line 546
    invoke-virtual {v0}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v1

    .line 547
    const v2, 0x3ed70a3d    # 0.42f

    iput v2, v1, Landroid/view/WindowManager$LayoutParams;->dimAmount:F

    .line 548
    invoke-virtual {p0}, Lcom/cyril/app/MainActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v2

    iget v2, v2, Landroid/util/DisplayMetrics;->widthPixels:I

    int-to-float v2, v2

    const v3, 0x3f6147ae    # 0.88f

    mul-float/2addr v2, v3

    float-to-int v2, v2

    iput v2, v1, Landroid/view/WindowManager$LayoutParams;->width:I

    .line 549
    const/4 v2, -0x2

    iput v2, v1, Landroid/view/WindowManager$LayoutParams;->height:I

    .line 550
    invoke-virtual {v0, v1}, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V

    .line 552
    :cond_2
    return-void
.end method

.method private sortAndRefresh()V
    .locals 2

    .line 739
    iget-object v0, p0, Lcom/cyril/app/MainActivity;->items:Ljava/util/List;

    new-instance v1, Lcom/cyril/app/MainActivity$$ExternalSyntheticLambda67;

    invoke-direct {v1}, Lcom/cyril/app/MainActivity$$ExternalSyntheticLambda67;-><init>()V

    invoke-static {v0, v1}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 740
    iget-object v0, p0, Lcom/cyril/app/MainActivity;->adapter:Lcom/cyril/app/MainActivity$CyrAdapter;

    invoke-virtual {v0}, Lcom/cyril/app/MainActivity$CyrAdapter;->notifyDataSetChanged()V

    .line 741
    return-void
.end method

.method private startFullScan()V
    .locals 2

    .line 632
    iget v0, p0, Lcom/cyril/app/MainActivity;->scanGen:I

    const/4 v1, 0x1

    add-int/2addr v0, v1

    iput v0, p0, Lcom/cyril/app/MainActivity;->scanGen:I

    .line 633
    invoke-direct {p0}, Lcom/cyril/app/MainActivity;->beginScanUi()V

    .line 634
    invoke-direct {p0, v0, v1}, Lcom/cyril/app/MainActivity;->worker(IZ)Ljava/lang/Thread;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 635
    return-void
.end method

.method private startMediaStoreScan()V
    .locals 2

    .line 626
    iget v0, p0, Lcom/cyril/app/MainActivity;->scanGen:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/cyril/app/MainActivity;->scanGen:I

    .line 627
    invoke-direct {p0}, Lcom/cyril/app/MainActivity;->beginScanUi()V

    .line 628
    const/4 v1, 0x0

    invoke-direct {p0, v0, v1}, Lcom/cyril/app/MainActivity;->worker(IZ)Ljava/lang/Thread;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 629
    return-void
.end method

.method private startTreeScan(Landroid/net/Uri;)V
    .locals 4

    .line 638
    iget v0, p0, Lcom/cyril/app/MainActivity;->scanGen:I

    const/4 v1, 0x1

    add-int/2addr v0, v1

    iput v0, p0, Lcom/cyril/app/MainActivity;->scanGen:I

    .line 639
    invoke-direct {p0}, Lcom/cyril/app/MainActivity;->beginScanUi()V

    .line 640
    new-instance v2, Ljava/lang/Thread;

    new-instance v3, Lcom/cyril/app/MainActivity$$ExternalSyntheticLambda71;

    invoke-direct {v3, p0, p1, v0}, Lcom/cyril/app/MainActivity$$ExternalSyntheticLambda71;-><init>(Lcom/cyril/app/MainActivity;Landroid/net/Uri;I)V

    const-string p1, "cyr-scan-tree"

    invoke-direct {v2, v3, p1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 651
    invoke-virtual {v2, v1}, Ljava/lang/Thread;->setPriority(I)V

    .line 652
    invoke-virtual {v2}, Ljava/lang/Thread;->start()V

    .line 653
    return-void
.end method

.method private stopAll()V
    .locals 1

    .line 406
    iget-object v0, p0, Lcom/cyril/app/MainActivity;->player:Lcom/cyril/app/CyPlayer;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/cyril/app/MainActivity;->player:Lcom/cyril/app/CyPlayer;

    invoke-virtual {v0}, Lcom/cyril/app/CyPlayer;->stop()V

    .line 407
    :cond_0
    iget-object v0, p0, Lcom/cyril/app/MainActivity;->hifi:Lcom/cyril/app/HiFiPlayer;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/cyril/app/MainActivity;->hifi:Lcom/cyril/app/HiFiPlayer;

    invoke-virtual {v0}, Lcom/cyril/app/HiFiPlayer;->stop()V

    .line 408
    :cond_1
    return-void
.end method

.method private stopScan()V
    .locals 3

    .line 705
    iget v0, p0, Lcom/cyril/app/MainActivity;->scanGen:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/cyril/app/MainActivity;->scanGen:I

    .line 706
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/cyril/app/MainActivity;->scanning:Z

    .line 707
    iget-object v0, p0, Lcom/cyril/app/MainActivity;->scanBar:Landroid/widget/ProgressBar;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 708
    iget-object v0, p0, Lcom/cyril/app/MainActivity;->btnStopScan:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 709
    iget-object v0, p0, Lcom/cyril/app/MainActivity;->tvScan:Landroid/widget/TextView;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u5df2\u505c\u6b62 \u00b7 \u5df2\u627e\u5230 "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/cyril/app/MainActivity;->items:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " \u4e2a"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 710
    return-void
.end method

.method private static stripExt(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 1578
    const/16 v0, 0x2e

    invoke-virtual {p0, v0}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v0

    .line 1579
    if-lez v0, :cond_0

    const/4 v1, 0x0

    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    :cond_0
    return-object p0
.end method

.method private styleAll()V
    .locals 10

    .line 412
    iget-object v0, p0, Lcom/cyril/app/MainActivity;->tvTitle:Landroid/widget/TextView;

    const/high16 v1, 0x41000000    # 8.0f

    invoke-static {p0, v1}, Lcom/cyril/app/Glass;->dp(Landroid/content/Context;F)F

    move-result v2

    const/high16 v3, 0x40000000    # 2.0f

    invoke-static {p0, v3}, Lcom/cyril/app/Glass;->dp(Landroid/content/Context;F)F

    move-result v3

    const/high16 v4, 0x66000000

    const/4 v5, 0x0

    invoke-virtual {v0, v2, v5, v3, v4}, Landroid/widget/TextView;->setShadowLayer(FFFI)V

    .line 413
    iget-object v0, p0, Lcom/cyril/app/MainActivity;->btnBg:Landroid/widget/TextView;

    const/high16 v2, 0x41600000    # 14.0f

    const/16 v3, 0xc

    const/high16 v4, 0x41400000    # 12.0f

    const/high16 v5, 0x40e00000    # 7.0f

    invoke-static {v0, v2, v3, v4, v5}, Lcom/cyril/app/Glass;->button(Landroid/widget/TextView;FIFF)V

    .line 416
    const v0, 0x7f0800ba

    invoke-virtual {p0, v0}, Lcom/cyril/app/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const/high16 v3, 0x41a00000    # 20.0f

    const/16 v6, 0x9

    invoke-static {v0, v3, v6, v4}, Lcom/cyril/app/Glass;->card(Landroid/view/View;FIF)V

    .line 417
    const v0, 0x7f0800b9

    invoke-virtual {p0, v0}, Lcom/cyril/app/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-static {v0, v3, v6, v5}, Lcom/cyril/app/Glass;->card(Landroid/view/View;FIF)V

    .line 418
    const v0, 0x7f0800bb

    invoke-virtual {p0, v0}, Lcom/cyril/app/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const/high16 v3, 0x41b00000    # 22.0f

    const/16 v6, 0xb

    const/high16 v7, 0x41300000    # 11.0f

    invoke-static {v0, v3, v6, v7}, Lcom/cyril/app/Glass;->card(Landroid/view/View;FIF)V

    .line 420
    iget-object v0, p0, Lcom/cyril/app/MainActivity;->btnPickAudio:Landroid/widget/Button;

    const/4 v3, 0x7

    const/high16 v6, 0x41500000    # 13.0f

    const/high16 v8, 0x41200000    # 10.0f

    invoke-static {v0, v2, v3, v6, v8}, Lcom/cyril/app/Glass;->button(Landroid/widget/TextView;FIFF)V

    .line 421
    iget-object v0, p0, Lcom/cyril/app/MainActivity;->btnPickCyr:Landroid/widget/Button;

    invoke-static {v0, v2, v3, v6, v8}, Lcom/cyril/app/Glass;->button(Landroid/widget/TextView;FIFF)V

    .line 422
    iget-object v0, p0, Lcom/cyril/app/MainActivity;->btnPlay:Landroid/widget/Button;

    const/high16 v2, 0x41700000    # 15.0f

    const/16 v6, 0xa

    const/high16 v9, 0x41100000    # 9.0f

    invoke-static {v0, v2, v6, v4, v9}, Lcom/cyril/app/Glass;->button(Landroid/widget/TextView;FIFF)V

    .line 423
    iget-object v0, p0, Lcom/cyril/app/MainActivity;->btnStop:Landroid/widget/Button;

    invoke-static {v0, v2, v3, v4, v9}, Lcom/cyril/app/Glass;->button(Landroid/widget/TextView;FIFF)V

    .line 424
    iget-object v0, p0, Lcom/cyril/app/MainActivity;->btnSaveWav:Landroid/widget/Button;

    invoke-static {v0, v2, v3, v4, v9}, Lcom/cyril/app/Glass;->button(Landroid/widget/TextView;FIFF)V

    .line 425
    iget-object v0, p0, Lcom/cyril/app/MainActivity;->btnScan:Landroid/widget/Button;

    const/4 v2, 0x6

    invoke-static {v0, v4, v2, v8, v5}, Lcom/cyril/app/Glass;->button(Landroid/widget/TextView;FIFF)V

    .line 426
    iget-object v0, p0, Lcom/cyril/app/MainActivity;->btnScanFolder:Landroid/widget/Button;

    invoke-static {v0, v4, v2, v8, v5}, Lcom/cyril/app/Glass;->button(Landroid/widget/TextView;FIFF)V

    .line 427
    iget-object v0, p0, Lcom/cyril/app/MainActivity;->btnStopScan:Landroid/widget/TextView;

    const/16 v2, 0xe

    const/high16 v3, 0x40400000    # 3.0f

    invoke-static {v0, v7, v2, v9, v3}, Lcom/cyril/app/Glass;->button(Landroid/widget/TextView;FIFF)V

    .line 429
    iget-object v0, p0, Lcom/cyril/app/MainActivity;->tvInfo:Landroid/widget/TextView;

    invoke-direct {p0, v1}, Lcom/cyril/app/MainActivity;->dpi(F)I

    move-result v2

    const/high16 v4, 0x40800000    # 4.0f

    invoke-direct {p0, v4}, Lcom/cyril/app/MainActivity;->dpi(F)I

    move-result v5

    invoke-direct {p0, v1}, Lcom/cyril/app/MainActivity;->dpi(F)I

    move-result v6

    invoke-direct {p0, v4}, Lcom/cyril/app/MainActivity;->dpi(F)I

    move-result v4

    invoke-virtual {v0, v2, v5, v6, v4}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 430
    iget-object v0, p0, Lcom/cyril/app/MainActivity;->tvStatus:Landroid/widget/TextView;

    invoke-direct {p0, v1}, Lcom/cyril/app/MainActivity;->dpi(F)I

    move-result v2

    invoke-direct {p0, v3}, Lcom/cyril/app/MainActivity;->dpi(F)I

    move-result v4

    invoke-direct {p0, v1}, Lcom/cyril/app/MainActivity;->dpi(F)I

    move-result v1

    invoke-direct {p0, v3}, Lcom/cyril/app/MainActivity;->dpi(F)I

    move-result v3

    invoke-virtual {v0, v2, v4, v1, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 431
    return-void
.end method

.method private static toShort([F)[S
    .locals 4

    .line 1550
    array-length v0, p0

    new-array v0, v0, [S

    .line 1551
    const/4 v1, 0x0

    :goto_0
    array-length v2, p0

    if-ge v1, v2, :cond_0

    .line 1552
    const/high16 v2, 0x3f800000    # 1.0f

    aget v3, p0, v1

    invoke-static {v2, v3}, Ljava/lang/Math;->min(FF)F

    move-result v2

    const/high16 v3, -0x40800000    # -1.0f

    invoke-static {v3, v2}, Ljava/lang/Math;->max(FF)F

    move-result v2

    .line 1553
    const v3, 0x46fffe00    # 32767.0f

    mul-float/2addr v2, v3

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    int-to-short v2, v2

    aput-short v2, v0, v1

    .line 1551
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 1555
    :cond_0
    return-object v0
.end method

.method private toast(Ljava/lang/String;)V
    .locals 2

    .line 1520
    iget-object v0, p0, Lcom/cyril/app/MainActivity;->ui:Landroid/os/Handler;

    new-instance v1, Lcom/cyril/app/MainActivity$$ExternalSyntheticLambda4;

    invoke-direct {v1, p0, p1}, Lcom/cyril/app/MainActivity$$ExternalSyntheticLambda4;-><init>(Lcom/cyril/app/MainActivity;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 1521
    return-void
.end method

.method private tvScanPost(Ljava/lang/String;)V
    .locals 2

    .line 713
    iget-object v0, p0, Lcom/cyril/app/MainActivity;->ui:Landroid/os/Handler;

    new-instance v1, Lcom/cyril/app/MainActivity$$ExternalSyntheticLambda35;

    invoke-direct {v1, p0, p1}, Lcom/cyril/app/MainActivity$$ExternalSyntheticLambda35;-><init>(Lcom/cyril/app/MainActivity;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 714
    return-void
.end method

.method private tvStatusEta(Ljava/lang/String;JLjava/lang/String;)V
    .locals 6

    .line 823
    nop

    .line 825
    :try_start_0
    const-string p4, "(\\d+)\\s*/\\s*(\\d+)"

    .line 826
    invoke-static {p4}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object p4

    invoke-virtual {p4, p1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p4

    .line 827
    invoke-virtual {p4}, Ljava/util/regex/Matcher;->find()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 828
    const/4 v0, 0x1

    invoke-virtual {p4, v0}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    const/4 v1, 0x2

    invoke-virtual {p4, v1}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p4

    invoke-static {p4}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p4

    .line 829
    if-lez v0, :cond_0

    if-le p4, v0, :cond_0

    .line 830
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    sub-long/2addr v1, p2

    long-to-double p2, v1

    const-wide v1, 0x408f400000000000L    # 1000.0

    div-double/2addr p2, v1

    .line 831
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget-object v2, Ljava/util/Locale;->US:Ljava/util/Locale;

    const-string v3, "  \u5269\u4f59\u7ea6 %.0f s"

    int-to-double v4, v0

    div-double/2addr p2, v4

    sub-int/2addr p4, v0

    int-to-double v4, p4

    mul-double/2addr p2, v4

    invoke-static {p2, p3}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p2

    filled-new-array {p2}, [Ljava/lang/Object;

    move-result-object p2

    invoke-static {v2, v3, p2}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 835
    :cond_0
    goto :goto_0

    .line 834
    :catchall_0
    move-exception p2

    .line 836
    :goto_0
    invoke-direct {p0, p1}, Lcom/cyril/app/MainActivity;->tvStatusPost(Ljava/lang/String;)V

    .line 837
    return-void
.end method

.method private tvStatusPost(Ljava/lang/String;)V
    .locals 2

    .line 1512
    iget-object v0, p0, Lcom/cyril/app/MainActivity;->ui:Landroid/os/Handler;

    new-instance v1, Lcom/cyril/app/MainActivity$$ExternalSyntheticLambda32;

    invoke-direct {v1, p0, p1}, Lcom/cyril/app/MainActivity$$ExternalSyntheticLambda32;-><init>(Lcom/cyril/app/MainActivity;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 1513
    return-void
.end method

.method private worker(IZ)Ljava/lang/Thread;
    .locals 2

    .line 656
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/cyril/app/MainActivity$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, p1, p2}, Lcom/cyril/app/MainActivity$$ExternalSyntheticLambda0;-><init>(Lcom/cyril/app/MainActivity;IZ)V

    const-string p1, "cyr-scan"

    invoke-direct {v0, v1, p1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 678
    const/4 p1, 0x1

    invoke-virtual {v0, p1}, Ljava/lang/Thread;->setPriority(I)V

    .line 679
    return-object v0
.end method

.method private writeOut(Landroid/net/Uri;[BZ)V
    .locals 8

    .line 1355
    if-nez p2, :cond_0

    return-void

    .line 1356
    :cond_0
    invoke-direct {p0, p1}, Lcom/cyril/app/MainActivity;->displayName(Landroid/net/Uri;)Ljava/lang/String;

    move-result-object v5

    .line 1357
    iget-object v6, p0, Lcom/cyril/app/MainActivity;->pool:Ljava/util/concurrent/ExecutorService;

    new-instance v7, Lcom/cyril/app/MainActivity$$ExternalSyntheticLambda2;

    move-object v0, v7

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move v4, p3

    invoke-direct/range {v0 .. v5}, Lcom/cyril/app/MainActivity$$ExternalSyntheticLambda2;-><init>(Lcom/cyril/app/MainActivity;Landroid/net/Uri;[BZLjava/lang/String;)V

    invoke-interface {v6, v7}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 1377
    return-void
.end method


# virtual methods
.method synthetic lambda$appendLog$68$com-cyril-app-MainActivity(Ljava/lang/String;)V
    .locals 0

    .line 1539
    invoke-direct {p0, p1}, Lcom/cyril/app/MainActivity;->appendLogOnUi(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$applyBackground$23$com-cyril-app-MainActivity(Landroid/graphics/Bitmap;)V
    .locals 1

    .line 472
    iget-object v0, p0, Lcom/cyril/app/MainActivity;->bg:Landroid/widget/ImageView;

    invoke-static {v0, p1}, Lcom/cyril/app/Backdrop;->set(Landroid/widget/ImageView;Landroid/graphics/Bitmap;)V

    .line 473
    const p1, 0x7f0800bc

    invoke-virtual {p0, p1}, Lcom/cyril/app/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    .line 474
    if-eqz p1, :cond_0

    invoke-virtual {p1}, Landroid/view/View;->invalidate()V

    .line 475
    :cond_0
    return-void
.end method

.method synthetic lambda$applyUiState$21$com-cyril-app-MainActivity(ILjava/lang/String;)V
    .locals 0

    .line 363
    invoke-direct {p0, p1, p2}, Lcom/cyril/app/MainActivity;->applyUiState(ILjava/lang/String;)V

    return-void
.end method

.method synthetic lambda$askSaveCyrOf$47$com-cyril-app-MainActivity(Lcom/cyril/codec/CyrScanner$Item;)V
    .locals 6

    .line 1128
    const-string v0, ".cyr"

    :try_start_0
    invoke-virtual {p0}, Lcom/cyril/app/MainActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    iget-object v2, p1, Lcom/cyril/codec/CyrScanner$Item;->uri:Landroid/net/Uri;

    invoke-virtual {v1, v2}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    move-result-object v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 1129
    :try_start_1
    new-instance v2, Ljava/io/ByteArrayOutputStream;

    const/high16 v3, 0x100000

    invoke-direct {v2, v3}, Ljava/io/ByteArrayOutputStream;-><init>(I)V

    .line 1130
    const/high16 v3, 0x10000

    new-array v3, v3, [B

    .line 1132
    :goto_0
    invoke-virtual {v1, v3}, Ljava/io/InputStream;->read([B)I

    move-result v4

    if-lez v4, :cond_0

    const/4 v5, 0x0

    invoke-virtual {v2, v3, v5, v4}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_0

    .line 1133
    :cond_0
    invoke-virtual {v2}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v2

    iput-object v2, p0, Lcom/cyril/app/MainActivity;->pendingBytes:[B

    .line 1134
    iget-object v2, p1, Lcom/cyril/codec/CyrScanner$Item;->name:Ljava/lang/String;

    invoke-virtual {v2, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_1

    iget-object p1, p1, Lcom/cyril/codec/CyrScanner$Item;->name:Ljava/lang/String;

    goto :goto_1

    :cond_1
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object p1, p1, Lcom/cyril/codec/CyrScanner$Item;->name:Ljava/lang/String;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    :goto_1
    iput-object p1, p0, Lcom/cyril/app/MainActivity;->pendingName:Ljava/lang/String;

    .line 1135
    iget-object p1, p0, Lcom/cyril/app/MainActivity;->ui:Landroid/os/Handler;

    new-instance v0, Lcom/cyril/app/MainActivity$$ExternalSyntheticLambda31;

    invoke-direct {v0, p0}, Lcom/cyril/app/MainActivity$$ExternalSyntheticLambda31;-><init>(Lcom/cyril/app/MainActivity;)V

    invoke-virtual {p1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 1136
    if-eqz v1, :cond_2

    :try_start_2
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 1138
    :cond_2
    goto :goto_3

    .line 1128
    :catchall_0
    move-exception p1

    if-eqz v1, :cond_3

    :try_start_3
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_2

    :catchall_1
    move-exception v0

    :try_start_4
    invoke-virtual {p1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_3
    :goto_2
    throw p1
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    .line 1136
    :catchall_2
    move-exception p1

    .line 1137
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u5bfc\u51fa\u5931\u8d25\uff1a"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {p1}, Lcom/cyril/app/MainActivity;->msg(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/cyril/app/MainActivity;->fail(Ljava/lang/String;)V

    .line 1139
    :goto_3
    return-void
.end method

.method synthetic lambda$autoNext$54$com-cyril-app-MainActivity(Lcom/cyril/codec/CyrScanner$Item;)V
    .locals 2

    .line 1316
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u81ea\u52a8\u7eed\u64ad\uff1a"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p1, Lcom/cyril/codec/CyrScanner$Item;->name:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/cyril/app/MainActivity;->appendLog(Ljava/lang/String;)V

    .line 1317
    iget-object v0, p1, Lcom/cyril/codec/CyrScanner$Item;->uri:Landroid/net/Uri;

    iget-object p1, p1, Lcom/cyril/codec/CyrScanner$Item;->name:Ljava/lang/String;

    invoke-direct {p0, v0, p1}, Lcom/cyril/app/MainActivity;->openCyr(Landroid/net/Uri;Ljava/lang/String;)V

    .line 1318
    return-void
.end method

.method synthetic lambda$beginScanUi$34$com-cyril-app-MainActivity()V
    .locals 2

    .line 685
    iget-object v0, p0, Lcom/cyril/app/MainActivity;->scanBar:Landroid/widget/ProgressBar;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 686
    iget-object v0, p0, Lcom/cyril/app/MainActivity;->btnStopScan:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 687
    iget-object v0, p0, Lcom/cyril/app/MainActivity;->tvScan:Landroid/widget/TextView;

    const-string v1, "\u626b\u63cf\u4e2d\u2026\u4e0d\u5f71\u54cd\u5176\u4ed6\u64cd\u4f5c"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 688
    return-void
.end method

.method synthetic lambda$doEncode$40$com-cyril-app-MainActivity(Ljava/lang/String;)V
    .locals 0

    .line 854
    invoke-direct {p0, p1}, Lcom/cyril/app/MainActivity;->tvStatusPost(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$doEncode$41$com-cyril-app-MainActivity(Ljava/lang/String;)V
    .locals 0

    .line 871
    invoke-direct {p0, p1}, Lcom/cyril/app/MainActivity;->tvStatusPost(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$doEncode$42$com-cyril-app-MainActivity(JLjava/lang/String;)V
    .locals 1

    .line 877
    const-string v0, "\u7a97"

    invoke-direct {p0, p3, p1, p2, v0}, Lcom/cyril/app/MainActivity;->tvStatusEta(Ljava/lang/String;JLjava/lang/String;)V

    return-void
.end method

.method synthetic lambda$doEncode$43$com-cyril-app-MainActivity(JLjava/lang/String;)V
    .locals 1

    .line 885
    const-string v0, "\u7a97"

    invoke-direct {p0, p3, p1, p2, v0}, Lcom/cyril/app/MainActivity;->tvStatusEta(Ljava/lang/String;JLjava/lang/String;)V

    return-void
.end method

.method synthetic lambda$doEncode$44$com-cyril-app-MainActivity(ZLandroid/net/Uri;Ljava/lang/String;)V
    .locals 30

    .line 851
    move-object/from16 v7, p0

    :try_start_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v8
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 852
    const-string v0, ".cyr"

    const-wide v10, 0x408f400000000000L    # 1000.0

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-nez p1, :cond_0

    .line 853
    :try_start_1
    sget-object v3, Lcom/cyril/app/MainActivity;->H_BR:[I

    sget-object v4, Lcom/cyril/app/MainActivity;->H_BR:[I

    array-length v4, v4

    sub-int/2addr v4, v1

    iget-object v1, v7, Lcom/cyril/app/MainActivity;->spQuality:Landroid/widget/Spinner;

    invoke-virtual {v1}, Landroid/widget/Spinner;->getSelectedItemPosition()I

    move-result v1

    invoke-static {v4, v1}, Ljava/lang/Math;->min(II)I

    move-result v1

    invoke-static {v2, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    aget v5, v3, v1

    .line 854
    invoke-virtual/range {p0 .. p0}, Lcom/cyril/app/MainActivity;->getCacheDir()Ljava/io/File;

    move-result-object v4

    new-instance v6, Lcom/cyril/app/MainActivity$$ExternalSyntheticLambda48;

    invoke-direct {v6, v7}, Lcom/cyril/app/MainActivity$$ExternalSyntheticLambda48;-><init>(Lcom/cyril/app/MainActivity;)V

    move-object/from16 v1, p0

    move-object/from16 v2, p2

    move-object/from16 v3, p3

    invoke-static/range {v1 .. v6}, Lcom/cyril/codec/HiFi;->encode(Landroid/content/Context;Landroid/net/Uri;Ljava/lang/String;Ljava/io/File;ILcom/cyril/codec/HiFi$Progress;)Lcom/cyril/codec/HiFi$Result;

    move-result-object v1

    .line 855
    sget-object v2, Ljava/util/Locale;->US:Ljava/util/Locale;

    const-string v3, "\u6e90 %s\n%s \u00b7 \u5bb9\u5668 .cyr\uff08\u9ad8\u4fdd\u771f\uff09\n\u8f93\u51fa %d \u5b57\u8282 \u00b7 \u7528\u65f6 %.1f s\n"

    iget-object v4, v1, Lcom/cyril/codec/HiFi$Result;->source:Ljava/lang/String;

    iget-object v5, v1, Lcom/cyril/codec/HiFi$Result;->mode:Ljava/lang/String;

    iget-object v6, v1, Lcom/cyril/codec/HiFi$Result;->cyr:[B

    array-length v6, v6

    .line 857
    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v12

    sub-long/2addr v12, v8

    long-to-double v8, v12

    div-double/2addr v8, v10

    invoke-static {v8, v9}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v8

    filled-new-array {v4, v5, v6, v8}, [Ljava/lang/Object;

    move-result-object v4

    .line 855
    invoke-static {v2, v3, v4}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    .line 858
    iget-object v1, v1, Lcom/cyril/codec/HiFi$Result;->cyr:[B

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static/range {p3 .. p3}, Lcom/cyril/app/MainActivity;->stripExt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v7, v1, v0, v2}, Lcom/cyril/app/MainActivity;->finishEncode([BLjava/lang/String;Ljava/lang/String;)V

    .line 859
    return-void

    .line 863
    :cond_0
    nop

    .line 864
    nop

    .line 865
    nop

    .line 867
    const/16 v3, 0x5dc0

    move-object/from16 v4, p2

    move-object/from16 v5, p3

    invoke-static {v7, v4, v3, v5}, Lcom/cyril/codec/AudioImport;->decodeStereo(Landroid/content/Context;Landroid/net/Uri;ILjava/lang/String;)Lcom/cyril/codec/AudioImport$Stereo;

    move-result-object v4

    .line 868
    iget-object v6, v4, Lcom/cyril/codec/AudioImport$Stereo;->left:[F

    .line 869
    array-length v12, v6

    .line 871
    iget-object v13, v7, Lcom/cyril/app/MainActivity;->neural:Lcom/cyril/codec/NeuralCodec;

    new-instance v14, Lcom/cyril/app/MainActivity$$ExternalSyntheticLambda49;

    invoke-direct {v14, v7}, Lcom/cyril/app/MainActivity$$ExternalSyntheticLambda49;-><init>(Lcom/cyril/app/MainActivity;)V

    invoke-virtual {v13, v14}, Lcom/cyril/codec/NeuralCodec;->load(Lcom/cyril/codec/NeuralCodec$Progress;)V

    .line 872
    invoke-static {v6}, Lcom/cyril/codec/NeuralCodec;->gainFor([F)F

    move-result v13

    .line 873
    new-array v14, v12, [F

    .line 874
    move v15, v2

    :goto_0
    if-ge v15, v12, :cond_1

    aget v16, v6, v15

    mul-float v16, v16, v13

    aput v16, v14, v15

    add-int/lit8 v15, v15, 0x1

    goto :goto_0

    .line 876
    :cond_1
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v10

    .line 877
    iget-object v15, v7, Lcom/cyril/app/MainActivity;->neural:Lcom/cyril/codec/NeuralCodec;

    new-instance v1, Lcom/cyril/app/MainActivity$$ExternalSyntheticLambda50;

    invoke-direct {v1, v7, v10, v11}, Lcom/cyril/app/MainActivity$$ExternalSyntheticLambda50;-><init>(Lcom/cyril/app/MainActivity;J)V

    invoke-virtual {v15, v14, v1}, Lcom/cyril/codec/NeuralCodec;->encode([FLcom/cyril/codec/NeuralCodec$Progress;)[[I

    move-result-object v1

    .line 878
    aget-object v14, v1, v2

    array-length v14, v14

    .line 879
    array-length v15, v1

    const/16 v3, 0x20

    invoke-static {v3, v15}, Ljava/lang/Math;->min(II)I

    move-result v3

    .line 880
    mul-int v15, v3, v14

    new-array v15, v15, [I

    .line 881
    nop

    :goto_1
    if-ge v2, v3, :cond_2

    aget-object v5, v1, v2

    move-object/from16 v16, v1

    mul-int v1, v2, v14

    move-object/from16 v19, v0

    const/4 v0, 0x0

    invoke-static {v5, v0, v15, v1, v14}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    add-int/lit8 v2, v2, 0x1

    move-object/from16 v5, p3

    move-object/from16 v1, v16

    move-object/from16 v0, v19

    goto :goto_1

    .line 883
    :cond_2
    move-object/from16 v19, v0

    const-string v0, "\u8ba1\u7b97\u53ef\u542c\u4fee\u6b63\u91cf\uff08\u795e\u7ecf\u89e3\u7801\u4e00\u904d\uff09\u2026"

    invoke-direct {v7, v0}, Lcom/cyril/app/MainActivity;->tvStatusPost(Ljava/lang/String;)V

    .line 884
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 885
    iget-object v2, v7, Lcom/cyril/app/MainActivity;->neural:Lcom/cyril/codec/NeuralCodec;

    new-instance v5, Lcom/cyril/app/MainActivity$$ExternalSyntheticLambda51;

    invoke-direct {v5, v7, v0, v1}, Lcom/cyril/app/MainActivity$$ExternalSyntheticLambda51;-><init>(Lcom/cyril/app/MainActivity;J)V

    invoke-virtual {v2, v15, v3, v14, v5}, Lcom/cyril/codec/NeuralCodec;->decode([IIILcom/cyril/codec/NeuralCodec$Progress;)[F

    move-result-object v0

    .line 886
    array-length v1, v0

    invoke-static {v1, v12}, Ljava/lang/Math;->min(II)I

    move-result v1

    .line 887
    const v2, 0x358637bd    # 1.0E-6f

    invoke-static {v2, v13}, Ljava/lang/Math;->max(FF)F

    move-result v2

    const/high16 v5, 0x3f800000    # 1.0f

    div-float v2, v5, v2

    .line 889
    new-array v5, v1, [I

    .line 890
    move-object/from16 v16, v15

    new-array v15, v1, [I

    .line 891
    move-wide/from16 v20, v8

    const/4 v8, 0x0

    :goto_2
    if-ge v8, v1, :cond_7

    .line 892
    aget v9, v6, v8

    const/high16 v22, 0x47000000    # 32768.0f

    mul-float v9, v9, v22

    invoke-static {v9}, Ljava/lang/Math;->round(F)I

    move-result v9

    .line 893
    aget v23, v0, v8

    mul-float v23, v23, v2

    mul-float v23, v23, v22

    move-object/from16 v22, v0

    invoke-static/range {v23 .. v23}, Ljava/lang/Math;->round(F)I

    move-result v0

    .line 894
    move/from16 v23, v1

    const/16 v1, 0x7fff

    if-le v9, v1, :cond_3

    move v9, v1

    const/16 v1, -0x8000

    goto :goto_3

    :cond_3
    const/16 v1, -0x8000

    if-ge v9, v1, :cond_4

    move v9, v1

    .line 895
    :cond_4
    :goto_3
    const/16 v1, 0x7fff

    if-le v0, v1, :cond_5

    :goto_4
    move v0, v1

    goto :goto_5

    :cond_5
    const/16 v1, -0x8000

    if-ge v0, v1, :cond_6

    goto :goto_4

    .line 896
    :cond_6
    :goto_5
    aput v9, v5, v8

    .line 897
    aput v0, v15, v8

    .line 891
    add-int/lit8 v8, v8, 0x1

    move-object/from16 v0, v22

    move/from16 v1, v23

    goto :goto_2

    .line 899
    :cond_7
    invoke-static {v5, v15}, Lcom/cyril/codec/Gated;->encode([I[I)Lcom/cyril/codec/Gated$Encoded;

    move-result-object v0

    .line 900
    iget-object v1, v0, Lcom/cyril/codec/Gated$Encoded;->data:[B

    .line 901
    nop

    .line 902
    nop

    .line 903
    iget-object v2, v7, Lcom/cyril/app/MainActivity;->neural:Lcom/cyril/codec/NeuralCodec;

    invoke-virtual {v2}, Lcom/cyril/codec/NeuralCodec;->lastSilentWindows()I

    move-result v2

    .line 904
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v6, Ljava/util/Locale;->US:Ljava/util/Locale;

    const-string v8, "\u611f\u77e5\u95e8\u63a7\uff1a\u7cbe\u786e\u4fdd\u7559 %d/%d \u91c7\u6837\uff08%.1f%%\uff09\u00b7 %.1f kbps\n"

    iget v9, v0, Lcom/cyril/codec/Gated$Encoded;->kept:I

    .line 906
    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    iget v15, v0, Lcom/cyril/codec/Gated$Encoded;->total:I

    invoke-static {v15}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v15

    invoke-virtual {v0}, Lcom/cyril/codec/Gated$Encoded;->ratio()D

    move-result-wide v22

    const-wide/high16 v24, 0x4059000000000000L    # 100.0

    mul-double v22, v22, v24

    move-object/from16 v24, v15

    invoke-static/range {v22 .. v23}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v15

    iget-object v0, v0, Lcom/cyril/codec/Gated$Encoded;->data:[B

    array-length v0, v0

    move-wide/from16 v22, v10

    int-to-double v10, v0

    const-wide/high16 v25, 0x4020000000000000L    # 8.0

    mul-double v10, v10, v25

    .line 907
    move-object/from16 v27, v1

    invoke-virtual {v4}, Lcom/cyril/codec/AudioImport$Stereo;->seconds()D

    move-result-wide v0

    move/from16 v28, v12

    move/from16 v29, v13

    const-wide v12, 0x3f50624dd2f1a9fcL    # 0.001

    invoke-static {v12, v13, v0, v1}, Ljava/lang/Math;->max(DD)D

    move-result-wide v0

    div-double/2addr v10, v0

    const-wide v0, 0x408f400000000000L    # 1000.0

    div-double/2addr v10, v0

    move-object/from16 v0, v16

    move-object/from16 v1, v24

    invoke-static {v10, v11}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v10

    filled-new-array {v9, v1, v15, v10}, [Ljava/lang/Object;

    move-result-object v1

    .line 904
    invoke-static {v6, v8, v1}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 908
    if-lez v2, :cond_8

    .line 909
    sget-object v5, Ljava/util/Locale;->US:Ljava/util/Locale;

    const-string v6, "\u9759\u97f3\u63a2\u6d4b\uff1a%d/%d \u7a97\u542c\u4e0d\u89c1\uff0c\u8df3\u8fc7\u6a21\u578b\n"

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-static {v14}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    filled-new-array {v2, v8}, [Ljava/lang/Object;

    move-result-object v2

    invoke-static {v5, v6, v2}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    goto :goto_6

    .line 910
    :cond_8
    const-string v2, ""

    :goto_6
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 904
    invoke-direct {v7, v1}, Lcom/cyril/app/MainActivity;->appendLog(Ljava/lang/String;)V

    .line 911
    const-string v1, "\u95e8\u63a7\u6b8b\u5dee\u5df2\u751f\u6210"

    invoke-direct {v7, v1}, Lcom/cyril/app/MainActivity;->tvStatusPost(Ljava/lang/String;)V

    .line 913
    new-instance v1, Lcom/cyril/codec/NeuralContainer$Header;

    invoke-direct {v1}, Lcom/cyril/codec/NeuralContainer$Header;-><init>()V

    .line 914
    const/4 v2, 0x0

    iput v2, v1, Lcom/cyril/codec/NeuralContainer$Header;->preset:I

    .line 915
    const/16 v2, 0x5dc0

    iput v2, v1, Lcom/cyril/codec/NeuralContainer$Header;->sampleRate:I

    .line 916
    const/4 v2, 0x1

    iput v2, v1, Lcom/cyril/codec/NeuralContainer$Header;->channels:I

    .line 917
    const/16 v2, 0x140

    iput v2, v1, Lcom/cyril/codec/NeuralContainer$Header;->hop:I

    .line 918
    iput v3, v1, Lcom/cyril/codec/NeuralContainer$Header;->codebooks:I

    .line 919
    const/16 v2, 0x400

    iput v2, v1, Lcom/cyril/codec/NeuralContainer$Header;->codebookSize:I

    .line 920
    iput v14, v1, Lcom/cyril/codec/NeuralContainer$Header;->frameCount:I

    .line 921
    move/from16 v2, v28

    iput v2, v1, Lcom/cyril/codec/NeuralContainer$Header;->pcmSamples:I

    .line 922
    const/4 v5, 0x1

    iput v5, v1, Lcom/cyril/codec/NeuralContainer$Header;->modelId:I

    .line 923
    move/from16 v6, v29

    iput v6, v1, Lcom/cyril/codec/NeuralContainer$Header;->gain:F

    .line 924
    const/4 v6, 0x0

    iput v6, v1, Lcom/cyril/codec/NeuralContainer$Header;->resDelay:I

    .line 925
    iput-boolean v5, v1, Lcom/cyril/codec/NeuralContainer$Header;->gated:Z

    .line 926
    const/4 v5, 0x0

    move-object/from16 v6, v27

    const/high16 v8, 0x3f800000    # 1.0f

    invoke-static {v1, v0, v5, v6, v8}, Lcom/cyril/codec/NeuralContainer;->write(Lcom/cyril/codec/NeuralContainer$Header;[I[I[BF)[B

    move-result-object v0

    .line 928
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    sub-long v5, v5, v22

    long-to-double v5, v5

    const-wide v8, 0x408f400000000000L    # 1000.0

    div-double/2addr v5, v8

    .line 929
    sget-object v1, Ljava/util/Locale;->US:Ljava/util/Locale;

    const-string v8, "\u6e90 %s \u00b7 %.1f s \u00b7 %d Hz\nEnCodec RVQ %d \u7ea7 \u00b7 \u611f\u77e5\u95e8\u63a7\uff08\u542c\u5f97\u89c1\u7684\u7cbe\u786e\uff0c\u542c\u4e0d\u6e05\u7684\u4ea4\u6a21\u578b\uff09\u00b7 %.1f\u00d7 \u5b9e\u65f6\n"

    iget-object v9, v4, Lcom/cyril/codec/AudioImport$Stereo;->source:Ljava/lang/String;

    .line 932
    invoke-virtual {v4}, Lcom/cyril/codec/AudioImport$Stereo;->seconds()D

    move-result-wide v10

    invoke-static {v10, v11}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v10

    iget v11, v4, Lcom/cyril/codec/AudioImport$Stereo;->sampleRate:I

    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    .line 933
    invoke-virtual {v4}, Lcom/cyril/codec/AudioImport$Stereo;->seconds()D

    move-result-wide v17

    const-wide v12, 0x3f847ae147ae147bL    # 0.01

    invoke-static {v12, v13, v5, v6}, Ljava/lang/Math;->max(DD)D

    move-result-wide v5

    div-double v17, v17, v5

    invoke-static/range {v17 .. v18}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v5

    filled-new-array {v9, v10, v11, v3, v5}, [Ljava/lang/Object;

    move-result-object v3

    .line 929
    invoke-static {v1, v8, v3}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    .line 935
    invoke-virtual {v4}, Lcom/cyril/codec/AudioImport$Stereo;->seconds()D

    move-result-wide v3

    .line 936
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget-object v5, Ljava/util/Locale;->US:Ljava/util/Locale;

    const-string v6, "\u8f93\u51fa %d \u5b57\u8282 \u00b7 %.1f kbps \u00b7 \u538b\u7f29\u6bd4 %.1f\u00d7 \u00b7 \u7528\u65f6 %.1f s\n"

    array-length v8, v0

    .line 938
    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    array-length v9, v0

    int-to-double v9, v9

    mul-double v9, v9, v25

    const-wide v11, 0x3f50624dd2f1a9fcL    # 0.001

    invoke-static {v11, v12, v3, v4}, Ljava/lang/Math;->max(DD)D

    move-result-wide v3

    div-double/2addr v9, v3

    const-wide v3, 0x408f400000000000L    # 1000.0

    div-double/2addr v9, v3

    invoke-static {v9, v10}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v3

    int-to-double v9, v2

    const-wide/high16 v11, 0x4000000000000000L    # 2.0

    mul-double/2addr v9, v11

    array-length v2, v0

    int-to-double v11, v2

    div-double/2addr v9, v11

    .line 939
    invoke-static {v9, v10}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v2

    .line 940
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v9

    sub-long v9, v9, v20

    long-to-double v9, v9

    const-wide v11, 0x408f400000000000L    # 1000.0

    div-double/2addr v9, v11

    invoke-static {v9, v10}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v4

    filled-new-array {v8, v3, v2, v4}, [Ljava/lang/Object;

    move-result-object v2

    .line 936
    invoke-static {v5, v6, v2}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 942
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static/range {p3 .. p3}, Lcom/cyril/app/MainActivity;->stripExt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    move-object/from16 v3, v19

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v7, v0, v2, v1}, Lcom/cyril/app/MainActivity;->finishEncode([BLjava/lang/String;Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 945
    goto :goto_7

    .line 943
    :catchall_0
    move-exception v0

    .line 944
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u7f16\u7801\u5931\u8d25\uff1a"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-static {v0}, Lcom/cyril/app/MainActivity;->msg(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v7, v0}, Lcom/cyril/app/MainActivity;->fail(Ljava/lang/String;)V

    .line 946
    :goto_7
    return-void
.end method

.method synthetic lambda$endScan$35$com-cyril-app-MainActivity()V
    .locals 3

    .line 695
    iget-object v0, p0, Lcom/cyril/app/MainActivity;->scanBar:Landroid/widget/ProgressBar;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 696
    iget-object v0, p0, Lcom/cyril/app/MainActivity;->btnStopScan:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 697
    invoke-direct {p0}, Lcom/cyril/app/MainActivity;->sortAndRefresh()V

    .line 698
    iget-object v0, p0, Lcom/cyril/app/MainActivity;->tvScan:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/cyril/app/MainActivity;->items:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 699
    const-string v1, "\u8fd8\u6ca1\u627e\u5230 .cyr \u00b7 \u70b9\u300c\u626b\u63cf .cyr\u300d\u6216\u300c\u9009\u6587\u4ef6\u5939\u300d"

    goto :goto_0

    .line 700
    :cond_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/cyril/app/MainActivity;->items:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " \u4e2a .cyr \u00b7 \u70b9\u4e00\u4e0b\u5c31\u64ad"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 698
    :goto_0
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 701
    return-void
.end method

.method synthetic lambda$exportWav$57$com-cyril-app-MainActivity([B)V
    .locals 4

    .line 1397
    iget-object v0, p0, Lcom/cyril/app/MainActivity;->tvStatus:Landroid/widget/TextView;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "WAV \u5df2\u5bfc\u51fa \u00b7 "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    array-length p1, p1

    int-to-long v2, p1

    invoke-direct {p0, v2, v3}, Lcom/cyril/app/MainActivity;->humanKb(J)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method synthetic lambda$exportWav$58$com-cyril-app-MainActivity(Ljava/io/File;Landroid/net/Uri;)V
    .locals 2

    .line 1390
    :try_start_0
    invoke-static {p1}, Landroid/net/Uri;->fromFile(Ljava/io/File;)Landroid/net/Uri;

    move-result-object v0

    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p1

    const v1, 0xbb80

    invoke-static {p0, v0, v1, p1}, Lcom/cyril/codec/AudioImport;->decode(Landroid/content/Context;Landroid/net/Uri;ILjava/lang/String;)Lcom/cyril/codec/AudioImport$Result;

    move-result-object p1

    .line 1391
    iget-object v0, p1, Lcom/cyril/codec/AudioImport$Result;->pcm:[F

    invoke-static {v0}, Lcom/cyril/app/MainActivity;->toShort([F)[S

    move-result-object v0

    .line 1392
    iget p1, p1, Lcom/cyril/codec/AudioImport$Result;->sampleRate:I

    const/4 v1, 0x1

    invoke-static {v0, p1, v1}, Lcom/cyril/codec/WavIo;->write([SII)[B

    move-result-object p1

    .line 1393
    invoke-virtual {p0}, Lcom/cyril/app/MainActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    invoke-virtual {v0, p2}, Landroid/content/ContentResolver;->openOutputStream(Landroid/net/Uri;)Ljava/io/OutputStream;

    move-result-object p2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 1394
    if-eqz p2, :cond_1

    .line 1395
    :try_start_1
    invoke-virtual {p2, p1}, Ljava/io/OutputStream;->write([B)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 1396
    if-eqz p2, :cond_0

    :try_start_2
    invoke-virtual {p2}, Ljava/io/OutputStream;->close()V

    .line 1397
    :cond_0
    iget-object p2, p0, Lcom/cyril/app/MainActivity;->ui:Landroid/os/Handler;

    new-instance v0, Lcom/cyril/app/MainActivity$$ExternalSyntheticLambda34;

    invoke-direct {v0, p0, p1}, Lcom/cyril/app/MainActivity$$ExternalSyntheticLambda34;-><init>(Lcom/cyril/app/MainActivity;[B)V

    invoke-virtual {p2, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 1400
    goto :goto_2

    .line 1393
    :catchall_0
    move-exception p1

    goto :goto_0

    .line 1394
    :cond_1
    :try_start_3
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "\u6253\u4e0d\u5f00\u8f93\u51fa\u6d41"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 1393
    :goto_0
    if-eqz p2, :cond_2

    :try_start_4
    invoke-virtual {p2}, Ljava/io/OutputStream;->close()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception p2

    :try_start_5
    invoke-virtual {p1, p2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_2
    :goto_1
    throw p1
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    .line 1398
    :catchall_2
    move-exception p1

    .line 1399
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "\u5bfc\u51fa\u5931\u8d25\uff1a"

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-static {p1}, Lcom/cyril/app/MainActivity;->msg(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/cyril/app/MainActivity;->fail(Ljava/lang/String;)V

    .line 1401
    :goto_2
    return-void
.end method

.method synthetic lambda$exportWav$59$com-cyril-app-MainActivity()V
    .locals 1

    .line 1420
    const-string v0, "\u5148\u628a\u8fd9\u9996\u64ad\u5b8c\u4e00\u904d\uff08\u4f1a\u81ea\u52a8\u7f13\u5b58\uff09\uff0c\u518d\u5bfc\u51fa"

    invoke-direct {p0, v0}, Lcom/cyril/app/MainActivity;->toast(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$exportWav$60$com-cyril-app-MainActivity(Ljava/lang/String;)V
    .locals 0

    .line 1423
    invoke-direct {p0, p1}, Lcom/cyril/app/MainActivity;->tvStatusPost(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$exportWav$61$com-cyril-app-MainActivity(Ljava/lang/String;)V
    .locals 0

    .line 1424
    invoke-direct {p0, p1}, Lcom/cyril/app/MainActivity;->tvStatusPost(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$exportWav$62$com-cyril-app-MainActivity([BI)V
    .locals 3

    .line 1479
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "WAV \u5df2\u5bfc\u51fa \u00b7 "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    array-length p1, p1

    int-to-long v1, p1

    invoke-static {v1, v2}, Lcom/cyril/codec/CyrScanner;->human(J)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, " \u00b7 "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " \u91c7\u6837\n"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/cyril/app/MainActivity;->appendLog(Ljava/lang/String;)V

    .line 1480
    iget-object p1, p0, Lcom/cyril/app/MainActivity;->tvStatus:Landroid/widget/TextView;

    const-string p2, "WAV \u5df2\u5bfc\u51fa"

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1481
    return-void
.end method

.method synthetic lambda$exportWav$63$com-cyril-app-MainActivity(Ljava/lang/String;[IIILandroid/net/Uri;)V
    .locals 16

    .line 1415
    move-object/from16 v1, p0

    move-object/from16 v0, p1

    move-object/from16 v2, p2

    move/from16 v3, p3

    const/4 v4, 0x0

    if-eqz v0, :cond_0

    :try_start_0
    iget-object v5, v1, Lcom/cyril/app/MainActivity;->cache:Lcom/cyril/app/PcmCache;

    invoke-virtual {v5, v0}, Lcom/cyril/app/PcmCache;->has(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_0

    iget-object v5, v1, Lcom/cyril/app/MainActivity;->cache:Lcom/cyril/app/PcmCache;

    invoke-virtual {v5, v0}, Lcom/cyril/app/PcmCache;->readAll(Ljava/lang/String;)[S

    move-result-object v0

    goto :goto_0

    .line 1482
    :catchall_0
    move-exception v0

    goto/16 :goto_b

    .line 1415
    :cond_0
    move-object v0, v4

    .line 1416
    :goto_0
    if-nez v0, :cond_10

    .line 1417
    if-eqz v2, :cond_f

    .line 1418
    iget-object v5, v1, Lcom/cyril/app/MainActivity;->player:Lcom/cyril/app/CyPlayer;

    invoke-virtual {v5}, Lcom/cyril/app/CyPlayer;->state()I

    move-result v5

    const/4 v6, 0x2

    if-eq v5, v6, :cond_e

    iget-object v5, v1, Lcom/cyril/app/MainActivity;->player:Lcom/cyril/app/CyPlayer;

    invoke-virtual {v5}, Lcom/cyril/app/CyPlayer;->state()I

    move-result v5

    const/4 v7, 0x1

    if-eq v5, v7, :cond_e

    iget-object v5, v1, Lcom/cyril/app/MainActivity;->player:Lcom/cyril/app/CyPlayer;

    .line 1419
    invoke-virtual {v5}, Lcom/cyril/app/CyPlayer;->state()I

    move-result v5

    const/4 v7, 0x3

    if-ne v5, v7, :cond_1

    goto/16 :goto_7

    .line 1423
    :cond_1
    iget-object v5, v1, Lcom/cyril/app/MainActivity;->neural:Lcom/cyril/codec/NeuralCodec;

    new-instance v7, Lcom/cyril/app/MainActivity$$ExternalSyntheticLambda26;

    invoke-direct {v7, v1}, Lcom/cyril/app/MainActivity$$ExternalSyntheticLambda26;-><init>(Lcom/cyril/app/MainActivity;)V

    invoke-virtual {v5, v7}, Lcom/cyril/codec/NeuralCodec;->load(Lcom/cyril/codec/NeuralCodec$Progress;)V

    .line 1424
    iget-object v5, v1, Lcom/cyril/app/MainActivity;->neural:Lcom/cyril/codec/NeuralCodec;

    iget-object v7, v1, Lcom/cyril/app/MainActivity;->player:Lcom/cyril/app/CyPlayer;

    invoke-virtual {v7}, Lcom/cyril/app/CyPlayer;->frames()I

    move-result v7

    new-instance v8, Lcom/cyril/app/MainActivity$$ExternalSyntheticLambda27;

    invoke-direct {v8, v1}, Lcom/cyril/app/MainActivity$$ExternalSyntheticLambda27;-><init>(Lcom/cyril/app/MainActivity;)V

    invoke-virtual {v5, v2, v3, v7, v8}, Lcom/cyril/codec/NeuralCodec;->decode([IIILcom/cyril/codec/NeuralCodec$Progress;)[F

    move-result-object v2

    .line 1425
    iget-object v5, v1, Lcom/cyril/app/MainActivity;->player:Lcom/cyril/app/CyPlayer;

    invoke-virtual {v5}, Lcom/cyril/app/CyPlayer;->gain()F

    move-result v5

    const v7, 0x358637bd    # 1.0E-6f

    invoke-static {v7, v5}, Ljava/lang/Math;->max(FF)F

    move-result v5

    const/high16 v7, 0x3f800000    # 1.0f

    div-float v5, v7, v5

    .line 1427
    iget-object v8, v1, Lcom/cyril/app/MainActivity;->player:Lcom/cyril/app/CyPlayer;

    invoke-virtual {v8}, Lcom/cyril/app/CyPlayer;->gatedResidual()[I

    move-result-object v8

    .line 1428
    const-wide/16 v9, 0x0

    const/4 v11, 0x0

    if-eqz v8, :cond_7

    .line 1429
    array-length v0, v2

    .line 1430
    array-length v12, v8

    if-ge v12, v0, :cond_2

    array-length v0, v8

    .line 1431
    :cond_2
    iget-object v12, v1, Lcom/cyril/app/MainActivity;->player:Lcom/cyril/app/CyPlayer;

    invoke-virtual {v12}, Lcom/cyril/app/CyPlayer;->totalSamples()J

    move-result-wide v12

    .line 1432
    cmp-long v14, v12, v9

    if-lez v14, :cond_3

    int-to-long v14, v0

    cmp-long v14, v12, v14

    if-gez v14, :cond_3

    long-to-int v0, v12

    .line 1433
    :cond_3
    new-array v12, v0, [S

    .line 1434
    move v13, v11

    :goto_1
    if-ge v13, v0, :cond_6

    .line 1435
    aget v14, v2, v13

    mul-float/2addr v14, v5

    const/high16 v15, 0x47000000    # 32768.0f

    mul-float/2addr v14, v15

    invoke-static {v14}, Ljava/lang/Math;->round(F)I

    move-result v14

    .line 1436
    aget v15, v8, v13

    add-int/2addr v14, v15

    .line 1437
    const/16 v15, 0x7fff

    if-le v14, v15, :cond_4

    move v14, v15

    goto :goto_2

    .line 1438
    :cond_4
    const/16 v15, -0x8000

    if-ge v14, v15, :cond_5

    move v14, v15

    .line 1439
    :cond_5
    :goto_2
    int-to-short v14, v14

    aput-short v14, v12, v13

    .line 1434
    add-int/lit8 v13, v13, 0x1

    goto :goto_1

    :cond_6
    move-object v0, v12

    .line 1442
    :cond_7
    if-nez v0, :cond_10

    .line 1443
    iget-object v0, v1, Lcom/cyril/app/MainActivity;->player:Lcom/cyril/app/CyPlayer;

    invoke-virtual {v0}, Lcom/cyril/app/CyPlayer;->residualPcm()[F

    move-result-object v0

    .line 1444
    if-eqz v0, :cond_9

    .line 1445
    iget-object v8, v1, Lcom/cyril/app/MainActivity;->player:Lcom/cyril/app/CyPlayer;

    invoke-virtual {v8}, Lcom/cyril/app/CyPlayer;->residualGain()F

    move-result v8

    const/4 v12, 0x0

    cmpl-float v8, v8, v12

    if-nez v8, :cond_8

    move v8, v7

    goto :goto_3

    :cond_8
    iget-object v8, v1, Lcom/cyril/app/MainActivity;->player:Lcom/cyril/app/CyPlayer;

    invoke-virtual {v8}, Lcom/cyril/app/CyPlayer;->residualGain()F

    move-result v8

    .line 1446
    :goto_3
    array-length v12, v2

    array-length v13, v0

    invoke-static {v12, v13}, Ljava/lang/Math;->min(II)I

    move-result v12

    .line 1447
    move v13, v11

    :goto_4
    if-ge v13, v12, :cond_9

    aget v14, v2, v13

    aget v15, v0, v13

    div-float/2addr v15, v8

    add-float/2addr v14, v15

    aput v14, v2, v13

    add-int/lit8 v13, v13, 0x1

    goto :goto_4

    .line 1449
    :cond_9
    iget-object v0, v1, Lcom/cyril/app/MainActivity;->player:Lcom/cyril/app/CyPlayer;

    invoke-virtual {v0}, Lcom/cyril/app/CyPlayer;->channels()I

    move-result v0

    .line 1450
    iget-object v8, v1, Lcom/cyril/app/MainActivity;->player:Lcom/cyril/app/CyPlayer;

    invoke-virtual {v8}, Lcom/cyril/app/CyPlayer;->codesRight()[I

    move-result-object v8

    .line 1451
    const v12, 0x46fffe00    # 32767.0f

    const/high16 v13, -0x40800000    # -1.0f

    if-ne v0, v6, :cond_b

    if-eqz v8, :cond_b

    .line 1452
    iget-object v0, v1, Lcom/cyril/app/MainActivity;->neural:Lcom/cyril/codec/NeuralCodec;

    iget-object v6, v1, Lcom/cyril/app/MainActivity;->player:Lcom/cyril/app/CyPlayer;

    invoke-virtual {v6}, Lcom/cyril/app/CyPlayer;->frames()I

    move-result v6

    invoke-virtual {v0, v8, v3, v6, v4}, Lcom/cyril/codec/NeuralCodec;->decode([IIILcom/cyril/codec/NeuralCodec$Progress;)[F

    move-result-object v0

    .line 1453
    array-length v3, v2

    array-length v4, v0

    invoke-static {v3, v4}, Ljava/lang/Math;->min(II)I

    move-result v3

    .line 1454
    mul-int/lit8 v4, v3, 0x2

    new-array v4, v4, [S

    .line 1455
    nop

    :goto_5
    if-ge v11, v3, :cond_a

    .line 1456
    mul-int/lit8 v6, v11, 0x2

    aget v8, v2, v11

    mul-float/2addr v8, v5

    invoke-static {v7, v8}, Ljava/lang/Math;->min(FF)F

    move-result v8

    invoke-static {v13, v8}, Ljava/lang/Math;->max(FF)F

    move-result v8

    mul-float/2addr v8, v12

    invoke-static {v8}, Ljava/lang/Math;->round(F)I

    move-result v8

    int-to-short v8, v8

    aput-short v8, v4, v6

    .line 1457
    add-int/lit8 v6, v6, 0x1

    aget v8, v0, v11

    mul-float/2addr v8, v5

    invoke-static {v7, v8}, Ljava/lang/Math;->min(FF)F

    move-result v8

    invoke-static {v13, v8}, Ljava/lang/Math;->max(FF)F

    move-result v8

    mul-float/2addr v8, v12

    invoke-static {v8}, Ljava/lang/Math;->round(F)I

    move-result v8

    int-to-short v8, v8

    aput-short v8, v4, v6

    .line 1455
    add-int/lit8 v11, v11, 0x1

    goto :goto_5

    .line 1459
    :cond_a
    move-object v0, v4

    goto :goto_8

    .line 1460
    :cond_b
    array-length v0, v2

    .line 1461
    iget-object v3, v1, Lcom/cyril/app/MainActivity;->player:Lcom/cyril/app/CyPlayer;

    invoke-virtual {v3}, Lcom/cyril/app/CyPlayer;->totalSamples()J

    move-result-wide v3

    .line 1462
    cmp-long v6, v3, v9

    if-lez v6, :cond_c

    int-to-long v8, v0

    cmp-long v6, v3, v8

    if-gez v6, :cond_c

    long-to-int v0, v3

    .line 1463
    :cond_c
    new-array v3, v0, [S

    .line 1464
    nop

    :goto_6
    if-ge v11, v0, :cond_d

    .line 1465
    aget v4, v2, v11

    mul-float/2addr v4, v5

    invoke-static {v7, v4}, Ljava/lang/Math;->min(FF)F

    move-result v4

    invoke-static {v13, v4}, Ljava/lang/Math;->max(FF)F

    move-result v4

    .line 1466
    mul-float/2addr v4, v12

    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v4

    int-to-short v4, v4

    aput-short v4, v3, v11

    .line 1464
    add-int/lit8 v11, v11, 0x1

    goto :goto_6

    :cond_d
    move-object v0, v3

    goto :goto_8

    .line 1420
    :cond_e
    :goto_7
    iget-object v0, v1, Lcom/cyril/app/MainActivity;->ui:Landroid/os/Handler;

    new-instance v2, Lcom/cyril/app/MainActivity$$ExternalSyntheticLambda25;

    invoke-direct {v2, v1}, Lcom/cyril/app/MainActivity$$ExternalSyntheticLambda25;-><init>(Lcom/cyril/app/MainActivity;)V

    invoke-virtual {v0, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 1421
    return-void

    .line 1417
    :cond_f
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v2, "\u6ca1\u6709\u53ef\u5bfc\u51fa\u7684\u6570\u636e"

    invoke-direct {v0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 1471
    :cond_10
    :goto_8
    iget-object v2, v1, Lcom/cyril/app/MainActivity;->player:Lcom/cyril/app/CyPlayer;

    invoke-virtual {v2}, Lcom/cyril/app/CyPlayer;->channels()I

    move-result v2

    move/from16 v3, p4

    invoke-static {v0, v3, v2}, Lcom/cyril/codec/WavIo;->write([SII)[B

    move-result-object v2

    .line 1472
    array-length v0, v0

    .line 1473
    invoke-virtual/range {p0 .. p0}, Lcom/cyril/app/MainActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v3

    move-object/from16 v4, p5

    invoke-virtual {v3, v4}, Landroid/content/ContentResolver;->openOutputStream(Landroid/net/Uri;)Ljava/io/OutputStream;

    move-result-object v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1474
    if-eqz v3, :cond_12

    .line 1475
    :try_start_1
    invoke-virtual {v3, v2}, Ljava/io/OutputStream;->write([B)V

    .line 1476
    invoke-virtual {v3}, Ljava/io/OutputStream;->flush()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 1477
    if-eqz v3, :cond_11

    :try_start_2
    invoke-virtual {v3}, Ljava/io/OutputStream;->close()V

    .line 1478
    :cond_11
    iget-object v3, v1, Lcom/cyril/app/MainActivity;->ui:Landroid/os/Handler;

    new-instance v4, Lcom/cyril/app/MainActivity$$ExternalSyntheticLambda28;

    invoke-direct {v4, v1, v2, v0}, Lcom/cyril/app/MainActivity$$ExternalSyntheticLambda28;-><init>(Lcom/cyril/app/MainActivity;[BI)V

    invoke-virtual {v3, v4}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 1484
    goto :goto_c

    .line 1473
    :catchall_1
    move-exception v0

    move-object v2, v0

    goto :goto_9

    .line 1474
    :cond_12
    :try_start_3
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v2, "\u6253\u4e0d\u5f00\u8f93\u51fa\u6d41"

    invoke-direct {v0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 1473
    :goto_9
    if-eqz v3, :cond_13

    :try_start_4
    invoke-virtual {v3}, Ljava/io/OutputStream;->close()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    goto :goto_a

    :catchall_2
    move-exception v0

    move-object v3, v0

    :try_start_5
    invoke-virtual {v2, v3}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_13
    :goto_a
    throw v2
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    .line 1483
    :goto_b
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u5bfc\u51fa\u5931\u8d25\uff1a"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-static {v0}, Lcom/cyril/app/MainActivity;->msg(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Lcom/cyril/app/MainActivity;->fail(Ljava/lang/String;)V

    .line 1485
    :goto_c
    return-void
.end method

.method synthetic lambda$fail$64$com-cyril-app-MainActivity(Ljava/lang/String;)V
    .locals 2

    .line 1504
    iget-object v0, p0, Lcom/cyril/app/MainActivity;->tvStatus:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1505
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/cyril/app/MainActivity;->appendLog(Ljava/lang/String;)V

    .line 1506
    const/4 v0, 0x0

    const/4 v1, 0x0

    invoke-direct {p0, v0, v1}, Lcom/cyril/app/MainActivity;->setBusy(ZLjava/lang/String;)V

    .line 1507
    const/4 v0, 0x1

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 1508
    return-void
.end method

.method synthetic lambda$finishEncode$45$com-cyril-app-MainActivity(Ljava/lang/String;Ljava/lang/String;Ljava/io/File;[B)V
    .locals 2

    .line 960
    invoke-direct {p0, p1}, Lcom/cyril/app/MainActivity;->appendLog(Ljava/lang/String;)V

    .line 961
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "\u5df2\u843d\u5730\uff1a"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "\n"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/cyril/app/MainActivity;->appendLog(Ljava/lang/String;)V

    .line 962
    iget-object p1, p0, Lcom/cyril/app/MainActivity;->tvStatus:Landroid/widget/TextView;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u7f16\u7801\u5b8c\u6210 \u00b7 "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 963
    const/4 p1, 0x0

    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Lcom/cyril/app/MainActivity;->setBusy(ZLjava/lang/String;)V

    .line 964
    invoke-virtual {p3}, Ljava/io/File;->exists()Z

    move-result p1

    if-eqz p1, :cond_0

    array-length p1, p4

    int-to-long v0, p1

    invoke-direct {p0, p3, v0, v1}, Lcom/cyril/app/MainActivity;->refreshLocalList(Ljava/io/File;J)V

    .line 965
    :cond_0
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "\u5df2\u4fdd\u5b58 \u2192 "

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/cyril/app/MainActivity;->toast(Ljava/lang/String;)V

    .line 966
    return-void
.end method

.method synthetic lambda$onCreate$0$com-cyril-app-MainActivity(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .locals 0

    .line 182
    iget-object p1, p0, Lcom/cyril/app/MainActivity;->items:Ljava/util/List;

    invoke-interface {p1, p3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/cyril/codec/CyrScanner$Item;

    .line 183
    iget-object p2, p1, Lcom/cyril/codec/CyrScanner$Item;->uri:Landroid/net/Uri;

    iget-object p1, p1, Lcom/cyril/codec/CyrScanner$Item;->name:Ljava/lang/String;

    invoke-direct {p0, p2, p1}, Lcom/cyril/app/MainActivity;->openCyr(Landroid/net/Uri;Ljava/lang/String;)V

    .line 184
    return-void
.end method

.method synthetic lambda$onCreate$1$com-cyril-app-MainActivity(Landroid/widget/CompoundButton;Z)V
    .locals 0

    .line 187
    invoke-direct {p0, p2}, Lcom/cyril/app/MainActivity;->setQualityAdapter(Z)V

    .line 188
    if-eqz p2, :cond_0

    .line 189
    iget-object p1, p0, Lcom/cyril/app/MainActivity;->tvStatus:Landroid/widget/TextView;

    const-string p2, "\u795e\u7ecf\u6863 24 kbps\uff1a\u8bed\u97f3\u6e05\u6670\uff0c\u97f3\u4e50\u4f1a\u6709\u660e\u663e\u97f3\u67d3"

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_0

    .line 191
    :cond_0
    iget-object p1, p0, Lcom/cyril/app/MainActivity;->tvStatus:Landroid/widget/TextView;

    const-string p2, "\u9ad8\u4fdd\u771f\u6863\uff1aAAC \u8f6c\u7801\u6216\u539f\u6837\u5c01\u88c5\uff0c\u97f3\u8d28\u8fdc\u597d\u4e8e\u795e\u7ecf\u6863"

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 193
    :goto_0
    return-void
.end method

.method synthetic lambda$onCreate$11$com-cyril-app-MainActivity(Landroid/view/View;)V
    .locals 0

    .line 285
    invoke-static {p0}, Lcom/cyril/app/Nav;->openPlayer(Landroid/content/Context;)V

    return-void
.end method

.method synthetic lambda$onCreate$12$com-cyril-app-MainActivity(Landroid/view/View;)V
    .locals 0

    .line 291
    const/4 p1, 0x2

    invoke-static {p0, p1}, Lcom/cyril/app/Nav;->choose(Landroid/content/Context;I)V

    return-void
.end method

.method synthetic lambda$onCreate$13$com-cyril-app-MainActivity(Landroid/view/View;)Z
    .locals 0

    .line 292
    const/4 p1, 0x2

    invoke-static {p0, p1}, Lcom/cyril/app/Nav;->choose(Landroid/content/Context;I)V

    const/4 p1, 0x1

    return p1
.end method

.method synthetic lambda$onCreate$14$com-cyril-app-MainActivity(Landroid/view/View;)V
    .locals 0

    .line 293
    invoke-direct {p0}, Lcom/cyril/app/MainActivity;->requestStorageThenScan()V

    return-void
.end method

.method synthetic lambda$onCreate$15$com-cyril-app-MainActivity(Landroid/view/View;)V
    .locals 0

    .line 294
    invoke-direct {p0}, Lcom/cyril/app/MainActivity;->pickFolder()V

    return-void
.end method

.method synthetic lambda$onCreate$16$com-cyril-app-MainActivity(Landroid/view/View;)V
    .locals 0

    .line 295
    invoke-direct {p0}, Lcom/cyril/app/MainActivity;->stopScan()V

    return-void
.end method

.method synthetic lambda$onCreate$17$com-cyril-app-MainActivity(Landroid/view/View;)V
    .locals 0

    .line 296
    invoke-direct {p0}, Lcom/cyril/app/MainActivity;->showBgDialog()V

    return-void
.end method

.method synthetic lambda$onCreate$18$com-cyril-app-MainActivity(Landroid/view/View;)V
    .locals 0

    .line 297
    invoke-direct {p0}, Lcom/cyril/app/MainActivity;->askSaveWav()V

    return-void
.end method

.method synthetic lambda$onCreate$19$com-cyril-app-MainActivity(Landroid/view/View;)V
    .locals 0

    .line 298
    invoke-direct {p0}, Lcom/cyril/app/MainActivity;->stopAll()V

    return-void
.end method

.method synthetic lambda$onCreate$20$com-cyril-app-MainActivity(Landroid/view/View;)V
    .locals 2

    .line 300
    iget-boolean p1, p0, Lcom/cyril/app/MainActivity;->curHiFi:Z

    const/4 v0, 0x4

    if-eqz p1, :cond_1

    .line 301
    iget-object p1, p0, Lcom/cyril/app/MainActivity;->hifi:Lcom/cyril/app/HiFiPlayer;

    invoke-virtual {p1}, Lcom/cyril/app/HiFiPlayer;->state()I

    move-result p1

    if-ne p1, v0, :cond_0

    iget-object p1, p0, Lcom/cyril/app/MainActivity;->hifi:Lcom/cyril/app/HiFiPlayer;

    invoke-virtual {p1}, Lcom/cyril/app/HiFiPlayer;->current()Ljava/io/File;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 302
    iget-object p1, p0, Lcom/cyril/app/MainActivity;->hifi:Lcom/cyril/app/HiFiPlayer;

    iget-object v0, p0, Lcom/cyril/app/MainActivity;->hifi:Lcom/cyril/app/HiFiPlayer;

    invoke-virtual {v0}, Lcom/cyril/app/HiFiPlayer;->current()Ljava/io/File;

    move-result-object v0

    iget-object v1, p0, Lcom/cyril/app/MainActivity;->currentName:Ljava/lang/String;

    invoke-virtual {p1, v0, v1}, Lcom/cyril/app/HiFiPlayer;->open(Ljava/io/File;Ljava/lang/String;)V

    goto :goto_0

    .line 304
    :cond_0
    iget-object p1, p0, Lcom/cyril/app/MainActivity;->hifi:Lcom/cyril/app/HiFiPlayer;

    invoke-virtual {p1}, Lcom/cyril/app/HiFiPlayer;->toggle()V

    .line 306
    :goto_0
    return-void

    .line 308
    :cond_1
    iget-object p1, p0, Lcom/cyril/app/MainActivity;->player:Lcom/cyril/app/CyPlayer;

    invoke-virtual {p1}, Lcom/cyril/app/CyPlayer;->state()I

    move-result p1

    if-ne p1, v0, :cond_2

    iget-object p1, p0, Lcom/cyril/app/MainActivity;->currentUri:Landroid/net/Uri;

    if-eqz p1, :cond_2

    .line 309
    iget-object p1, p0, Lcom/cyril/app/MainActivity;->currentUri:Landroid/net/Uri;

    iget-object v0, p0, Lcom/cyril/app/MainActivity;->currentName:Ljava/lang/String;

    invoke-direct {p0, p1, v0}, Lcom/cyril/app/MainActivity;->openCyr(Landroid/net/Uri;Ljava/lang/String;)V

    goto :goto_1

    .line 311
    :cond_2
    iget-object p1, p0, Lcom/cyril/app/MainActivity;->player:Lcom/cyril/app/CyPlayer;

    invoke-virtual {p1}, Lcom/cyril/app/CyPlayer;->toggle()V

    .line 313
    :goto_1
    return-void
.end method

.method synthetic lambda$onCreate$3$com-cyril-app-MainActivity(F)V
    .locals 2

    .line 211
    iget-object v0, p0, Lcom/cyril/app/MainActivity;->ring:Lcom/cyril/app/RingView;

    .line 212
    if-eqz v0, :cond_0

    new-instance v1, Lcom/cyril/app/MainActivity$$ExternalSyntheticLambda47;

    invoke-direct {v1, v0, p1}, Lcom/cyril/app/MainActivity$$ExternalSyntheticLambda47;-><init>(Lcom/cyril/app/RingView;F)V

    invoke-virtual {v0, v1}, Lcom/cyril/app/RingView;->post(Ljava/lang/Runnable;)Z

    .line 213
    :cond_0
    return-void
.end method

.method synthetic lambda$onCreate$4$com-cyril-app-MainActivity(Lcom/cyril/codec/CyrScanner$Item;Landroid/content/DialogInterface;I)V
    .locals 0

    .line 267
    if-nez p3, :cond_0

    invoke-direct {p0, p1}, Lcom/cyril/app/MainActivity;->askSaveCyrOf(Lcom/cyril/codec/CyrScanner$Item;)V

    goto :goto_0

    .line 268
    :cond_0
    const/4 p2, 0x1

    if-ne p3, p2, :cond_1

    invoke-direct {p0, p1}, Lcom/cyril/app/MainActivity;->askSaveWavOf(Lcom/cyril/codec/CyrScanner$Item;)V

    goto :goto_0

    .line 269
    :cond_1
    const/4 p2, 0x2

    if-ne p3, p2, :cond_2

    invoke-direct {p0, p1}, Lcom/cyril/app/MainActivity;->renameItem(Lcom/cyril/codec/CyrScanner$Item;)V

    goto :goto_0

    .line 270
    :cond_2
    const/4 p2, 0x3

    if-ne p3, p2, :cond_3

    invoke-direct {p0, p1}, Lcom/cyril/app/MainActivity;->deleteItem(Lcom/cyril/codec/CyrScanner$Item;)V

    .line 271
    :cond_3
    :goto_0
    return-void
.end method

.method synthetic lambda$onCreate$5$com-cyril-app-MainActivity(Landroid/widget/AdapterView;Landroid/view/View;IJ)Z
    .locals 2

    .line 261
    if-ltz p3, :cond_1

    iget-object p1, p0, Lcom/cyril/app/MainActivity;->items:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    if-lt p3, p1, :cond_0

    goto :goto_0

    .line 262
    :cond_0
    iget-object p1, p0, Lcom/cyril/app/MainActivity;->items:Ljava/util/List;

    invoke-interface {p1, p3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/cyril/codec/CyrScanner$Item;

    .line 263
    new-instance p2, Landroid/app/AlertDialog$Builder;

    invoke-direct {p2, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    iget-object p3, p1, Lcom/cyril/codec/CyrScanner$Item;->name:Ljava/lang/String;

    .line 264
    invoke-virtual {p2, p3}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p2

    const-string p3, "\u5220\u9664"

    const-string p4, "\u53d6\u6d88"

    const-string p5, "\u5bfc\u51fa .cyr \u5230\u2026"

    const-string v0, "\u5bfc\u51fa WAV\u2026"

    const-string v1, "\u91cd\u547d\u540d"

    filled-new-array {p5, v0, v1, p3, p4}, [Ljava/lang/String;

    move-result-object p3

    new-instance p4, Lcom/cyril/app/MainActivity$$ExternalSyntheticLambda1;

    invoke-direct {p4, p0, p1}, Lcom/cyril/app/MainActivity$$ExternalSyntheticLambda1;-><init>(Lcom/cyril/app/MainActivity;Lcom/cyril/codec/CyrScanner$Item;)V

    .line 265
    invoke-virtual {p2, p3, p4}, Landroid/app/AlertDialog$Builder;->setItems([Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 272
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 273
    const/4 p1, 0x1

    return p1

    .line 261
    :cond_1
    :goto_0
    const/4 p1, 0x0

    return p1
.end method

.method synthetic lambda$onCreate$6$com-cyril-app-MainActivity(Landroid/view/View;)V
    .locals 0

    .line 276
    invoke-direct {p0}, Lcom/cyril/app/MainActivity;->pickAudio()V

    return-void
.end method

.method synthetic lambda$onCreate$7$com-cyril-app-MainActivity(Landroid/view/View;)V
    .locals 0

    .line 277
    invoke-direct {p0}, Lcom/cyril/app/MainActivity;->pickCyr()V

    return-void
.end method

.method synthetic lambda$onCreate$8$com-cyril-app-MainActivity(Landroid/view/View;)V
    .locals 0

    .line 278
    invoke-static {p0}, Lcom/cyril/app/Nav;->openDaw(Landroid/content/Context;)V

    return-void
.end method

.method synthetic lambda$onCreate$9$com-cyril-app-MainActivity(Landroid/view/View;)Z
    .locals 1

    .line 280
    new-instance p1, Landroid/content/Intent;

    const-class v0, Lcom/cyril/app/StemEditorActivity;

    invoke-direct {p1, p0, v0}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p0, p1}, Lcom/cyril/app/MainActivity;->startActivity(Landroid/content/Intent;)V

    .line 281
    const-string p1, "\u8f7b\u91cf CYL \u7f16\u8f91\u5668"

    const/4 v0, 0x0

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 282
    const/4 p1, 0x1

    return p1
.end method

.method synthetic lambda$openCyr$49$com-cyril-app-MainActivity(ILjava/io/File;Ljava/lang/String;)V
    .locals 3

    .line 1267
    iget v0, p0, Lcom/cyril/app/MainActivity;->openGen:I

    if-eq p1, v0, :cond_0

    return-void

    .line 1268
    :cond_0
    iget-object p1, p0, Lcom/cyril/app/MainActivity;->tvStatus:Landroid/widget/TextView;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u9ad8\u4fdd\u771f \u00b7 "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p2}, Ljava/io/File;->length()J

    move-result-wide v1

    invoke-direct {p0, v1, v2}, Lcom/cyril/app/MainActivity;->humanKb(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1269
    iget-object p1, p0, Lcom/cyril/app/MainActivity;->hifi:Lcom/cyril/app/HiFiPlayer;

    invoke-virtual {p1, p2, p3}, Lcom/cyril/app/HiFiPlayer;->open(Ljava/io/File;Ljava/lang/String;)V

    .line 1270
    return-void
.end method

.method synthetic lambda$openCyr$50$com-cyril-app-MainActivity(Landroid/net/Uri;ILjava/lang/String;)V
    .locals 2

    .line 1265
    :try_start_0
    invoke-direct {p0}, Lcom/cyril/app/MainActivity;->hifiDir()Ljava/io/File;

    move-result-object v0

    invoke-static {p0, p1, v0}, Lcom/cyril/codec/HiFi;->extract(Landroid/content/Context;Landroid/net/Uri;Ljava/io/File;)Ljava/io/File;

    move-result-object p1

    .line 1266
    iget-object v0, p0, Lcom/cyril/app/MainActivity;->ui:Landroid/os/Handler;

    new-instance v1, Lcom/cyril/app/MainActivity$$ExternalSyntheticLambda66;

    invoke-direct {v1, p0, p2, p1, p3}, Lcom/cyril/app/MainActivity$$ExternalSyntheticLambda66;-><init>(Lcom/cyril/app/MainActivity;ILjava/io/File;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1273
    goto :goto_0

    .line 1271
    :catchall_0
    move-exception p1

    .line 1272
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "\u6253\u5f00\u9ad8\u4fdd\u771f .cyr \u5931\u8d25\uff1a"

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-static {p1}, Lcom/cyril/app/MainActivity;->msg(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/cyril/app/MainActivity;->fail(Ljava/lang/String;)V

    .line 1274
    :goto_0
    return-void
.end method

.method synthetic lambda$openCyr$51$com-cyril-app-MainActivity(Ljava/lang/String;)V
    .locals 0

    .line 1284
    invoke-direct {p0, p1}, Lcom/cyril/app/MainActivity;->tvStatusPost(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$openCyr$52$com-cyril-app-MainActivity(ILandroid/net/Uri;Ljava/lang/String;)V
    .locals 1

    .line 1286
    iget v0, p0, Lcom/cyril/app/MainActivity;->openGen:I

    if-eq p1, v0, :cond_0

    return-void

    .line 1287
    :cond_0
    iget-object p1, p0, Lcom/cyril/app/MainActivity;->player:Lcom/cyril/app/CyPlayer;

    invoke-virtual {p1, p2, p3}, Lcom/cyril/app/CyPlayer;->open(Landroid/net/Uri;Ljava/lang/String;)V

    .line 1288
    return-void
.end method

.method synthetic lambda$openCyr$53$com-cyril-app-MainActivity(ILandroid/net/Uri;Ljava/lang/String;)V
    .locals 2

    .line 1284
    :try_start_0
    iget-object v0, p0, Lcom/cyril/app/MainActivity;->neural:Lcom/cyril/codec/NeuralCodec;

    new-instance v1, Lcom/cyril/app/MainActivity$$ExternalSyntheticLambda59;

    invoke-direct {v1, p0}, Lcom/cyril/app/MainActivity$$ExternalSyntheticLambda59;-><init>(Lcom/cyril/app/MainActivity;)V

    invoke-virtual {v0, v1}, Lcom/cyril/codec/NeuralCodec;->load(Lcom/cyril/codec/NeuralCodec$Progress;)V

    .line 1285
    iget-object v0, p0, Lcom/cyril/app/MainActivity;->ui:Landroid/os/Handler;

    new-instance v1, Lcom/cyril/app/MainActivity$$ExternalSyntheticLambda60;

    invoke-direct {v1, p0, p1, p2, p3}, Lcom/cyril/app/MainActivity$$ExternalSyntheticLambda60;-><init>(Lcom/cyril/app/MainActivity;ILandroid/net/Uri;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1291
    goto :goto_0

    .line 1289
    :catchall_0
    move-exception p1

    .line 1290
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "\u6a21\u578b\u52a0\u8f7d\u5931\u8d25\uff1a"

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-static {p1}, Lcom/cyril/app/MainActivity;->msg(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/cyril/app/MainActivity;->fail(Ljava/lang/String;)V

    .line 1292
    :goto_0
    return-void
.end method

.method synthetic lambda$progressPost$66$com-cyril-app-MainActivity(I)V
    .locals 1

    .line 1516
    iget-object v0, p0, Lcom/cyril/app/MainActivity;->progress:Landroid/widget/ProgressBar;

    invoke-virtual {v0, p1}, Landroid/widget/ProgressBar;->setProgress(I)V

    return-void
.end method

.method synthetic lambda$push$37$com-cyril-app-MainActivity(ILcom/cyril/codec/CyrScanner$Item;)V
    .locals 2

    .line 719
    iget v0, p0, Lcom/cyril/app/MainActivity;->scanGen:I

    if-eq p1, v0, :cond_0

    return-void

    .line 720
    :cond_0
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v0, p2, Lcom/cyril/codec/CyrScanner$Item;->name:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "|"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget-wide v0, p2, Lcom/cyril/codec/CyrScanner$Item;->size:J

    invoke-virtual {p1, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 721
    iget-object v0, p0, Lcom/cyril/app/MainActivity;->keys:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_1

    return-void

    .line 722
    :cond_1
    iget-object p1, p0, Lcom/cyril/app/MainActivity;->items:Ljava/util/List;

    invoke-interface {p1, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 723
    invoke-direct {p0}, Lcom/cyril/app/MainActivity;->scheduleRefresh()V

    .line 724
    return-void
.end method

.method synthetic lambda$renameItem$48$com-cyril-app-MainActivity(Landroid/widget/EditText;Ljava/io/File;Lcom/cyril/codec/CyrScanner$Item;Landroid/content/DialogInterface;I)V
    .locals 0

    .line 1179
    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    .line 1180
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p4

    if-eqz p4, :cond_0

    return-void

    .line 1181
    :cond_0
    const-string p4, ".cyr"

    invoke-virtual {p1, p4}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p5

    if-nez p5, :cond_1

    new-instance p5, Ljava/lang/StringBuilder;

    invoke-direct {p5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 1182
    :cond_1
    new-instance p4, Ljava/io/File;

    invoke-virtual {p2}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object p5

    invoke-direct {p4, p5, p1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 1183
    invoke-virtual {p2, p4}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result p1

    if-eqz p1, :cond_2

    .line 1184
    iget-object p1, p0, Lcom/cyril/app/MainActivity;->items:Ljava/util/List;

    invoke-interface {p1, p3}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    .line 1185
    iget-object p1, p0, Lcom/cyril/app/MainActivity;->metaCache:Ljava/util/HashMap;

    invoke-virtual {p1}, Ljava/util/HashMap;->clear()V

    .line 1186
    invoke-virtual {p4}, Ljava/io/File;->length()J

    move-result-wide p1

    invoke-direct {p0, p4, p1, p2}, Lcom/cyril/app/MainActivity;->refreshLocalList(Ljava/io/File;J)V

    goto :goto_0

    .line 1188
    :cond_2
    const-string p1, "\u6539\u540d\u5931\u8d25"

    invoke-direct {p0, p1}, Lcom/cyril/app/MainActivity;->toast(Ljava/lang/String;)V

    .line 1190
    :goto_0
    return-void
.end method

.method synthetic lambda$scheduleRefresh$38$com-cyril-app-MainActivity()V
    .locals 1

    .line 733
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/cyril/app/MainActivity;->refreshScheduled:Z

    .line 734
    iget-object v0, p0, Lcom/cyril/app/MainActivity;->adapter:Lcom/cyril/app/MainActivity$CyrAdapter;

    invoke-virtual {v0}, Lcom/cyril/app/MainActivity$CyrAdapter;->notifyDataSetChanged()V

    .line 735
    return-void
.end method

.method synthetic lambda$showBgDialog$24$com-cyril-app-MainActivity(Landroid/app/Dialog;Landroid/view/View;)V
    .locals 0

    .line 508
    invoke-virtual {p1}, Landroid/app/Dialog;->dismiss()V

    .line 509
    invoke-direct {p0}, Lcom/cyril/app/MainActivity;->pickBackground()V

    .line 510
    return-void
.end method

.method synthetic lambda$showBgDialog$25$com-cyril-app-MainActivity(Landroid/app/Dialog;Landroid/view/View;)V
    .locals 0

    .line 513
    invoke-virtual {p1}, Landroid/app/Dialog;->dismiss()V

    .line 514
    const-string p1, "cyr"

    const/4 p2, 0x0

    invoke-virtual {p0, p1, p2}, Lcom/cyril/app/MainActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string p2, "bg"

    invoke-interface {p1, p2}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 515
    invoke-direct {p0}, Lcom/cyril/app/MainActivity;->applyBackground()V

    .line 516
    const-string p1, "\u5df2\u6062\u590d\u9ed8\u8ba4\u80cc\u666f"

    invoke-direct {p0, p1}, Lcom/cyril/app/MainActivity;->toast(Ljava/lang/String;)V

    .line 517
    return-void
.end method

.method synthetic lambda$showBgDialog$26$com-cyril-app-MainActivity(Landroid/app/Dialog;Landroid/view/View;)V
    .locals 0

    .line 521
    sget-boolean p2, Lcom/cyril/app/GlassShader;->forceFallback:Z

    if-eqz p2, :cond_0

    .line 522
    const/4 p2, 0x0

    sput-boolean p2, Lcom/cyril/app/GlassShader;->forceFallback:Z

    goto :goto_0

    .line 524
    :cond_0
    const/4 p2, 0x1

    sput-boolean p2, Lcom/cyril/app/GlassShader;->forceFallback:Z

    .line 526
    :goto_0
    invoke-virtual {p1}, Landroid/app/Dialog;->dismiss()V

    .line 527
    sget-boolean p1, Lcom/cyril/app/GlassShader;->forceFallback:Z

    if-eqz p1, :cond_1

    const-string p1, "\u5df2\u5207\u5230\u517c\u5bb9\u6a21\u5f0f"

    goto :goto_1

    :cond_1
    const-string p1, "\u6298\u5c04\u5df2\u5f00\u542f"

    :goto_1
    invoke-direct {p0, p1}, Lcom/cyril/app/MainActivity;->toast(Ljava/lang/String;)V

    .line 528
    invoke-virtual {p0}, Lcom/cyril/app/MainActivity;->recreate()V

    .line 529
    return-void
.end method

.method synthetic lambda$showBgDialog$27$com-cyril-app-MainActivity(Landroid/app/Dialog;[Ljava/lang/String;Landroid/view/View;)V
    .locals 2

    .line 533
    invoke-direct {p0}, Lcom/cyril/app/MainActivity;->blurLevel()I

    move-result p3

    add-int/lit8 p3, p3, 0x1

    rem-int/lit8 p3, p3, 0x4

    .line 534
    const-string v0, "cyr"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Lcom/cyril/app/MainActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "blur"

    invoke-interface {v0, v1, p3}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 535
    invoke-direct {p0}, Lcom/cyril/app/MainActivity;->applyBackground()V

    .line 536
    invoke-virtual {p1}, Landroid/app/Dialog;->dismiss()V

    .line 537
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "\u6a21\u7cca\u5f3a\u5ea6\uff1a"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    aget-object p2, p2, p3

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/cyril/app/MainActivity;->toast(Ljava/lang/String;)V

    .line 538
    return-void
.end method

.method synthetic lambda$startTreeScan$28$com-cyril-app-MainActivity(ILcom/cyril/codec/CyrScanner$Item;)V
    .locals 0

    .line 644
    invoke-direct {p0, p1, p2}, Lcom/cyril/app/MainActivity;->push(ILcom/cyril/codec/CyrScanner$Item;)V

    return-void
.end method

.method synthetic lambda$startTreeScan$29$com-cyril-app-MainActivity(I)Z
    .locals 1

    .line 644
    iget v0, p0, Lcom/cyril/app/MainActivity;->scanGen:I

    if-eq p1, v0, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method synthetic lambda$startTreeScan$30$com-cyril-app-MainActivity(Landroid/net/Uri;I)V
    .locals 3

    .line 642
    :try_start_0
    const-string v0, "\u626b\u63cf\u6240\u9009\u6587\u4ef6\u5939\u2026"

    invoke-direct {p0, v0}, Lcom/cyril/app/MainActivity;->tvScanPost(Ljava/lang/String;)V

    .line 643
    new-instance v0, Lcom/cyril/app/MainActivity$$ExternalSyntheticLambda69;

    invoke-direct {v0, p0, p2}, Lcom/cyril/app/MainActivity$$ExternalSyntheticLambda69;-><init>(Lcom/cyril/app/MainActivity;I)V

    new-instance v1, Lcom/cyril/app/MainActivity$$ExternalSyntheticLambda70;

    invoke-direct {v1, p0, p2}, Lcom/cyril/app/MainActivity$$ExternalSyntheticLambda70;-><init>(Lcom/cyril/app/MainActivity;I)V

    const/4 v2, 0x0

    invoke-static {p0, p1, v2, v0, v1}, Lcom/cyril/codec/CyrScanner;->scanTree(Landroid/content/Context;Landroid/net/Uri;Lcom/cyril/codec/CyrScanner$Progress;Lcom/cyril/codec/CyrScanner$OnFound;Lcom/cyril/codec/CyrScanner$Stop;)Ljava/util/List;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 648
    :goto_0
    invoke-direct {p0, p2}, Lcom/cyril/app/MainActivity;->endScan(I)V

    .line 649
    goto :goto_1

    .line 645
    :catchall_0
    move-exception p1

    .line 646
    :try_start_1
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u626b\u63cf\u51fa\u9519\uff1a"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {p1}, Lcom/cyril/app/MainActivity;->msg(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/cyril/app/MainActivity;->tvScanPost(Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_0

    .line 650
    :goto_1
    return-void

    .line 648
    :catchall_1
    move-exception p1

    invoke-direct {p0, p2}, Lcom/cyril/app/MainActivity;->endScan(I)V

    .line 649
    throw p1
.end method

.method synthetic lambda$toast$67$com-cyril-app-MainActivity(Ljava/lang/String;)V
    .locals 1

    .line 1520
    const/4 v0, 0x1

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method synthetic lambda$tvScanPost$36$com-cyril-app-MainActivity(Ljava/lang/String;)V
    .locals 1

    .line 713
    iget-object v0, p0, Lcom/cyril/app/MainActivity;->tvScan:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method synthetic lambda$tvStatusPost$65$com-cyril-app-MainActivity(Ljava/lang/String;)V
    .locals 1

    .line 1512
    iget-object v0, p0, Lcom/cyril/app/MainActivity;->tvStatus:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method synthetic lambda$worker$31$com-cyril-app-MainActivity(ILcom/cyril/codec/CyrScanner$Item;)V
    .locals 0

    .line 668
    invoke-direct {p0, p1, p2}, Lcom/cyril/app/MainActivity;->push(ILcom/cyril/codec/CyrScanner$Item;)V

    return-void
.end method

.method synthetic lambda$worker$32$com-cyril-app-MainActivity(I)Z
    .locals 1

    .line 668
    iget v0, p0, Lcom/cyril/app/MainActivity;->scanGen:I

    if-eq p1, v0, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method synthetic lambda$worker$33$com-cyril-app-MainActivity(IZ)V
    .locals 6

    .line 657
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 659
    :try_start_0
    invoke-static {p0}, Lcom/cyril/codec/CyrScanner;->scanMediaStore(Landroid/content/Context;)Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/cyril/codec/CyrScanner$Item;

    .line 660
    iget v4, p0, Lcom/cyril/app/MainActivity;->scanGen:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eq p1, v4, :cond_0

    .line 674
    invoke-direct {p0, p1}, Lcom/cyril/app/MainActivity;->endScan(I)V

    .line 660
    return-void

    .line 661
    :cond_0
    :try_start_1
    invoke-direct {p0, p1, v3}, Lcom/cyril/app/MainActivity;->push(ILcom/cyril/codec/CyrScanner$Item;)V

    .line 662
    goto :goto_0

    .line 663
    :cond_1
    if-eqz p2, :cond_2

    const-string v2, "\u7ee7\u7eed\u904d\u5386\u78c1\u76d8\u2026"

    goto :goto_1

    :cond_2
    const-string v2, "\u8bfb\u7cfb\u7edf\u5a92\u4f53\u5e93\u2026"

    :goto_1
    invoke-direct {p0, v2}, Lcom/cyril/app/MainActivity;->tvScanPost(Ljava/lang/String;)V

    .line 664
    if-eqz p2, :cond_3

    .line 665
    invoke-static {}, Lcom/cyril/codec/CyrScanner;->externalRoot()Ljava/io/File;

    move-result-object p2

    .line 666
    if-eqz p2, :cond_3

    .line 667
    new-instance v2, Lcom/cyril/app/MainActivity$$ExternalSyntheticLambda29;

    invoke-direct {v2, p0, p1}, Lcom/cyril/app/MainActivity$$ExternalSyntheticLambda29;-><init>(Lcom/cyril/app/MainActivity;I)V

    new-instance v3, Lcom/cyril/app/MainActivity$$ExternalSyntheticLambda30;

    invoke-direct {v3, p0, p1}, Lcom/cyril/app/MainActivity$$ExternalSyntheticLambda30;-><init>(Lcom/cyril/app/MainActivity;I)V

    const v4, 0x13880

    const/4 v5, 0x0

    invoke-static {p2, v4, v5, v2, v3}, Lcom/cyril/codec/CyrScanner;->scanDirectory(Ljava/io/File;ILcom/cyril/codec/CyrScanner$Progress;Lcom/cyril/codec/CyrScanner$OnFound;Lcom/cyril/codec/CyrScanner$Stop;)Ljava/util/List;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 674
    :cond_3
    :goto_2
    invoke-direct {p0, p1}, Lcom/cyril/app/MainActivity;->endScan(I)V

    .line 675
    goto :goto_3

    .line 671
    :catchall_0
    move-exception p2

    .line 672
    :try_start_2
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u626b\u63cf\u51fa\u9519\uff1a"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-static {p2}, Lcom/cyril/app/MainActivity;->msg(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p0, p2}, Lcom/cyril/app/MainActivity;->tvScanPost(Ljava/lang/String;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    goto :goto_2

    .line 676
    :goto_3
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "\u626b\u63cf\u5b8c\u6210 \u00b7 "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    sub-long/2addr v2, v0

    const-wide/16 v0, 0x3e8

    div-long/2addr v2, v0

    invoke-virtual {p1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " s"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/cyril/app/MainActivity;->tvScanPost(Ljava/lang/String;)V

    .line 677
    return-void

    .line 674
    :catchall_1
    move-exception p2

    invoke-direct {p0, p1}, Lcom/cyril/app/MainActivity;->endScan(I)V

    .line 675
    throw p2
.end method

.method synthetic lambda$writeOut$55$com-cyril-app-MainActivity(Z[BLjava/lang/String;Landroid/net/Uri;)V
    .locals 8

    .line 1363
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u5df2\u4fdd\u5b58 "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    if-eqz p1, :cond_0

    const-string v1, ".cyr"

    goto :goto_0

    :cond_0
    const-string v1, ".wav"

    :goto_0
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " \u00b7 "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    array-length v1, p2

    int-to-long v1, v1

    invoke-static {v1, v2}, Lcom/cyril/codec/CyrScanner;->human(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/cyril/app/MainActivity;->appendLog(Ljava/lang/String;)V

    .line 1364
    if-eqz p1, :cond_2

    .line 1365
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "|"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    array-length v0, p2

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 1366
    iget-object v0, p0, Lcom/cyril/app/MainActivity;->keys:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    iget-object p1, p0, Lcom/cyril/app/MainActivity;->items:Ljava/util/List;

    new-instance v7, Lcom/cyril/codec/CyrScanner$Item;

    array-length p2, p2

    int-to-long v3, p2

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    move-object v0, v7

    move-object v1, p4

    move-object v2, p3

    invoke-direct/range {v0 .. v6}, Lcom/cyril/codec/CyrScanner$Item;-><init>(Landroid/net/Uri;Ljava/lang/String;JJ)V

    const/4 p2, 0x0

    invoke-interface {p1, p2, v7}, Ljava/util/List;->add(ILjava/lang/Object;)V

    .line 1367
    :cond_1
    iget-object p1, p0, Lcom/cyril/app/MainActivity;->adapter:Lcom/cyril/app/MainActivity$CyrAdapter;

    invoke-virtual {p1}, Lcom/cyril/app/MainActivity$CyrAdapter;->notifyDataSetChanged()V

    .line 1368
    iget-object p1, p0, Lcom/cyril/app/MainActivity;->tvStatus:Landroid/widget/TextView;

    const-string p2, "\u5df2\u4fdd\u5b58 \u00b7 \u70b9\u5217\u8868\u7b2c\u4e00\u9879\u5c31\u80fd\u64ad"

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1369
    goto :goto_1

    .line 1370
    :cond_2
    iget-object p1, p0, Lcom/cyril/app/MainActivity;->tvStatus:Landroid/widget/TextView;

    const-string p2, "WAV \u5df2\u4fdd\u5b58"

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1372
    :goto_1
    return-void
.end method

.method synthetic lambda$writeOut$56$com-cyril-app-MainActivity(Landroid/net/Uri;[BZLjava/lang/String;)V
    .locals 9

    .line 1358
    :try_start_0
    invoke-virtual {p0}, Lcom/cyril/app/MainActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/content/ContentResolver;->openOutputStream(Landroid/net/Uri;)Ljava/io/OutputStream;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 1359
    if-eqz v0, :cond_1

    .line 1360
    :try_start_1
    invoke-virtual {v0, p2}, Ljava/io/OutputStream;->write([B)V

    .line 1361
    invoke-virtual {v0}, Ljava/io/OutputStream;->flush()V

    .line 1362
    iget-object v1, p0, Lcom/cyril/app/MainActivity;->ui:Landroid/os/Handler;

    new-instance v8, Lcom/cyril/app/MainActivity$$ExternalSyntheticLambda36;

    move-object v2, v8

    move-object v3, p0

    move v4, p3

    move-object v5, p2

    move-object v6, p4

    move-object v7, p1

    invoke-direct/range {v2 .. v7}, Lcom/cyril/app/MainActivity$$ExternalSyntheticLambda36;-><init>(Lcom/cyril/app/MainActivity;Z[BLjava/lang/String;Landroid/net/Uri;)V

    invoke-virtual {v1, v8}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 1373
    if-eqz v0, :cond_0

    :try_start_2
    invoke-virtual {v0}, Ljava/io/OutputStream;->close()V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    .line 1375
    :cond_0
    goto :goto_2

    .line 1358
    :catchall_0
    move-exception p1

    goto :goto_0

    .line 1359
    :cond_1
    :try_start_3
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "\u6253\u4e0d\u5f00\u8f93\u51fa\u6d41"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 1358
    :goto_0
    if-eqz v0, :cond_2

    :try_start_4
    invoke-virtual {v0}, Ljava/io/OutputStream;->close()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception p2

    :try_start_5
    invoke-virtual {p1, p2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_2
    :goto_1
    throw p1
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_0

    .line 1373
    :catch_0
    move-exception p1

    .line 1374
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "\u4fdd\u5b58\u5931\u8d25\uff1a"

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-static {p1}, Lcom/cyril/app/MainActivity;->msg(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/cyril/app/MainActivity;->fail(Ljava/lang/String;)V

    .line 1376
    :goto_2
    return-void
.end method

.method protected onActivityResult(IILandroid/content/Intent;)V
    .locals 3

    .line 767
    invoke-super {p0, p1, p2, p3}, Landroid/app/Activity;->onActivityResult(IILandroid/content/Intent;)V

    .line 769
    const/16 v0, 0x3ee

    if-ne p1, v0, :cond_1

    .line 770
    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 p2, 0x1e

    if-lt p1, p2, :cond_0

    invoke-static {}, Landroid/os/Environment;->isExternalStorageManager()Z

    move-result p1

    if-eqz p1, :cond_0

    invoke-direct {p0}, Lcom/cyril/app/MainActivity;->startFullScan()V

    goto :goto_0

    .line 771
    :cond_0
    const-string p1, "\u6ca1\u7ed9\u6743\u9650\uff0c\u53ef\u4ee5\u7528\u300c\u9009\u6587\u4ef6\u5939\u300d\u626b\u6307\u5b9a\u76ee\u5f55"

    invoke-direct {p0, p1}, Lcom/cyril/app/MainActivity;->toast(Ljava/lang/String;)V

    .line 772
    :goto_0
    return-void

    .line 774
    :cond_1
    const/4 v0, -0x1

    if-ne p2, v0, :cond_a

    if-nez p3, :cond_2

    goto/16 :goto_4

    .line 776
    :cond_2
    const/16 p2, 0x3ed

    const/4 v0, 0x0

    const-string v1, "cyr"

    const/4 v2, 0x1

    if-ne p1, p2, :cond_3

    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p2

    if-eqz p2, :cond_3

    .line 777
    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p1

    .line 779
    :try_start_0
    invoke-virtual {p0}, Lcom/cyril/app/MainActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p2

    invoke-virtual {p2, p1, v2}, Landroid/content/ContentResolver;->takePersistableUriPermission(Landroid/net/Uri;I)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 781
    goto :goto_1

    .line 780
    :catch_0
    move-exception p2

    .line 782
    :goto_1
    invoke-virtual {p0, v1, v0}, Lcom/cyril/app/MainActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p2

    invoke-interface {p2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p2

    const-string p3, "tree"

    invoke-virtual {p1}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p2, p3, v0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p2

    invoke-interface {p2}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 783
    invoke-direct {p0, p1}, Lcom/cyril/app/MainActivity;->startTreeScan(Landroid/net/Uri;)V

    .line 784
    return-void

    .line 786
    :cond_3
    const/16 p2, 0x3f0

    if-ne p1, p2, :cond_4

    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p2

    if-eqz p2, :cond_4

    .line 787
    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p1

    .line 789
    :try_start_1
    invoke-virtual {p0}, Lcom/cyril/app/MainActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p2

    invoke-virtual {p2, p1, v2}, Landroid/content/ContentResolver;->takePersistableUriPermission(Landroid/net/Uri;I)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    .line 791
    goto :goto_2

    .line 790
    :catch_1
    move-exception p2

    .line 792
    :goto_2
    invoke-virtual {p0, v1, v0}, Lcom/cyril/app/MainActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p2

    invoke-interface {p2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p2

    const-string p3, "bg"

    invoke-virtual {p1}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-interface {p2, p3, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 793
    invoke-direct {p0}, Lcom/cyril/app/MainActivity;->applyBackground()V

    .line 794
    const-string p1, "\u80cc\u666f\u5df2\u6362"

    invoke-direct {p0, p1}, Lcom/cyril/app/MainActivity;->toast(Ljava/lang/String;)V

    .line 795
    return-void

    .line 797
    :cond_4
    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p2

    if-nez p2, :cond_5

    return-void

    .line 799
    :cond_5
    const/16 p2, 0x3e9

    if-ne p1, p2, :cond_6

    .line 800
    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/cyril/app/MainActivity;->doEncode(Landroid/net/Uri;)V

    goto :goto_3

    .line 801
    :cond_6
    const/16 p2, 0x3ea

    if-ne p1, p2, :cond_7

    .line 802
    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p1

    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p2

    invoke-direct {p0, p2}, Lcom/cyril/app/MainActivity;->displayName(Landroid/net/Uri;)Ljava/lang/String;

    move-result-object p2

    invoke-direct {p0, p1, p2}, Lcom/cyril/app/MainActivity;->openCyr(Landroid/net/Uri;Ljava/lang/String;)V

    goto :goto_3

    .line 803
    :cond_7
    const/16 p2, 0x3eb

    if-ne p1, p2, :cond_8

    .line 804
    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p1

    iget-object p2, p0, Lcom/cyril/app/MainActivity;->pendingBytes:[B

    invoke-direct {p0, p1, p2, v2}, Lcom/cyril/app/MainActivity;->writeOut(Landroid/net/Uri;[BZ)V

    goto :goto_3

    .line 805
    :cond_8
    const/16 p2, 0x3ec

    if-ne p1, p2, :cond_9

    .line 806
    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/cyril/app/MainActivity;->exportWav(Landroid/net/Uri;)V

    .line 808
    :cond_9
    :goto_3
    return-void

    .line 774
    :cond_a
    :goto_4
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 4

    .line 128
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 129
    const p1, 0x7f0a0025

    invoke-virtual {p0, p1}, Lcom/cyril/app/MainActivity;->setContentView(I)V

    .line 131
    invoke-virtual {p0}, Lcom/cyril/app/MainActivity;->getWindow()Landroid/view/Window;

    move-result-object p1

    .line 132
    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/view/Window;->setStatusBarColor(I)V

    .line 133
    const/high16 v1, 0x40000000    # 2.0f

    invoke-virtual {p1, v1}, Landroid/view/Window;->setNavigationBarColor(I)V

    .line 134
    invoke-virtual {p1}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object p1

    const/16 v1, 0x500

    invoke-virtual {p1, v1}, Landroid/view/View;->setSystemUiVisibility(I)V

    .line 137
    new-instance p1, Lcom/cyril/codec/NeuralCodec;

    invoke-direct {p1, p0}, Lcom/cyril/codec/NeuralCodec;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lcom/cyril/app/MainActivity;->neural:Lcom/cyril/codec/NeuralCodec;

    .line 138
    new-instance p1, Lcom/cyril/app/PcmCache;

    invoke-direct {p1, p0}, Lcom/cyril/app/PcmCache;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lcom/cyril/app/MainActivity;->cache:Lcom/cyril/app/PcmCache;

    .line 140
    const p1, 0x7f0800a3

    invoke-virtual {p0, p1}, Lcom/cyril/app/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    iput-object p1, p0, Lcom/cyril/app/MainActivity;->bg:Landroid/widget/ImageView;

    .line 141
    const p1, 0x7f0800c6

    invoke-virtual {p0, p1}, Lcom/cyril/app/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/RadioButton;

    iput-object p1, p0, Lcom/cyril/app/MainActivity;->rbNeural:Landroid/widget/RadioButton;

    .line 142
    const p1, 0x7f0800c5

    invoke-virtual {p0, p1}, Lcom/cyril/app/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/RadioButton;

    iput-object p1, p0, Lcom/cyril/app/MainActivity;->rbClassic:Landroid/widget/RadioButton;

    .line 143
    const p1, 0x7f0800cd

    invoke-virtual {p0, p1}, Lcom/cyril/app/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/Spinner;

    iput-object p1, p0, Lcom/cyril/app/MainActivity;->spQuality:Landroid/widget/Spinner;

    .line 144
    const p1, 0x7f0800af

    invoke-virtual {p0, p1}, Lcom/cyril/app/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/Button;

    iput-object p1, p0, Lcom/cyril/app/MainActivity;->btnPickAudio:Landroid/widget/Button;

    .line 145
    const p1, 0x7f0800b0

    invoke-virtual {p0, p1}, Lcom/cyril/app/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/Button;

    iput-object p1, p0, Lcom/cyril/app/MainActivity;->btnPickCyr:Landroid/widget/Button;

    .line 146
    const p1, 0x7f0800ad

    invoke-virtual {p0, p1}, Lcom/cyril/app/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/Button;

    iput-object p1, p0, Lcom/cyril/app/MainActivity;->btnNavPlay:Landroid/widget/Button;

    .line 147
    const p1, 0x7f0800ab

    invoke-virtual {p0, p1}, Lcom/cyril/app/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/Button;

    iput-object p1, p0, Lcom/cyril/app/MainActivity;->btnNavCyl:Landroid/widget/Button;

    .line 148
    const p1, 0x7f0800ac

    invoke-virtual {p0, p1}, Lcom/cyril/app/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/Button;

    iput-object p1, p0, Lcom/cyril/app/MainActivity;->btnNavCyr:Landroid/widget/Button;

    .line 149
    const p1, 0x7f0800bd

    invoke-virtual {p0, p1}, Lcom/cyril/app/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/cyril/app/MainActivity;->fabNote:Landroid/widget/TextView;

    .line 150
    const p1, 0x7f0800b4

    invoke-virtual {p0, p1}, Lcom/cyril/app/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/Button;

    iput-object p1, p0, Lcom/cyril/app/MainActivity;->btnScan:Landroid/widget/Button;

    .line 151
    const p1, 0x7f0800b5

    invoke-virtual {p0, p1}, Lcom/cyril/app/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/Button;

    iput-object p1, p0, Lcom/cyril/app/MainActivity;->btnScanFolder:Landroid/widget/Button;

    .line 152
    const p1, 0x7f0800b1

    invoke-virtual {p0, p1}, Lcom/cyril/app/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/Button;

    iput-object p1, p0, Lcom/cyril/app/MainActivity;->btnPlay:Landroid/widget/Button;

    .line 153
    const p1, 0x7f0800b6

    invoke-virtual {p0, p1}, Lcom/cyril/app/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/Button;

    iput-object p1, p0, Lcom/cyril/app/MainActivity;->btnStop:Landroid/widget/Button;

    .line 154
    const p1, 0x7f0800b3

    invoke-virtual {p0, p1}, Lcom/cyril/app/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/Button;

    iput-object p1, p0, Lcom/cyril/app/MainActivity;->btnSaveWav:Landroid/widget/Button;

    .line 155
    const p1, 0x7f0800a5

    invoke-virtual {p0, p1}, Lcom/cyril/app/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/cyril/app/MainActivity;->btnBg:Landroid/widget/TextView;

    .line 156
    const p1, 0x7f0800b7

    invoke-virtual {p0, p1}, Lcom/cyril/app/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/cyril/app/MainActivity;->btnStopScan:Landroid/widget/TextView;

    .line 157
    const p1, 0x7f0800c4

    invoke-virtual {p0, p1}, Lcom/cyril/app/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ProgressBar;

    iput-object p1, p0, Lcom/cyril/app/MainActivity;->progress:Landroid/widget/ProgressBar;

    .line 158
    const p1, 0x7f0800ca

    invoke-virtual {p0, p1}, Lcom/cyril/app/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ProgressBar;

    iput-object p1, p0, Lcom/cyril/app/MainActivity;->scanBar:Landroid/widget/ProgressBar;

    .line 159
    const p1, 0x7f0800c3

    invoke-virtual {p0, p1}, Lcom/cyril/app/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/SeekBar;

    iput-object p1, p0, Lcom/cyril/app/MainActivity;->playBar:Landroid/widget/SeekBar;

    .line 160
    const p1, 0x7f0800c8

    invoke-virtual {p0, p1}, Lcom/cyril/app/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lcom/cyril/app/RingView;

    iput-object p1, p0, Lcom/cyril/app/MainActivity;->ring:Lcom/cyril/app/RingView;

    .line 161
    const p1, 0x7f0800d3

    invoke-virtual {p0, p1}, Lcom/cyril/app/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/cyril/app/MainActivity;->tvStatus:Landroid/widget/TextView;

    .line 162
    const p1, 0x7f0800d2

    invoke-virtual {p0, p1}, Lcom/cyril/app/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/cyril/app/MainActivity;->tvScan:Landroid/widget/TextView;

    .line 163
    const p1, 0x7f0800d0

    invoke-virtual {p0, p1}, Lcom/cyril/app/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/cyril/app/MainActivity;->tvInfo:Landroid/widget/TextView;

    .line 164
    const p1, 0x7f0800d7

    invoke-virtual {p0, p1}, Lcom/cyril/app/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/cyril/app/MainActivity;->tvTitle:Landroid/widget/TextView;

    .line 165
    const p1, 0x7f0800d1

    invoke-virtual {p0, p1}, Lcom/cyril/app/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/cyril/app/MainActivity;->tvNow:Landroid/widget/TextView;

    .line 166
    const p1, 0x7f0800d6

    invoke-virtual {p0, p1}, Lcom/cyril/app/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/cyril/app/MainActivity;->tvTime:Landroid/widget/TextView;

    .line 167
    const p1, 0x7f0800c0

    invoke-virtual {p0, p1}, Lcom/cyril/app/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ListView;

    iput-object p1, p0, Lcom/cyril/app/MainActivity;->list:Landroid/widget/ListView;

    .line 169
    invoke-direct {p0}, Lcom/cyril/app/MainActivity;->styleAll()V

    .line 170
    invoke-direct {p0}, Lcom/cyril/app/MainActivity;->applyInsets()V

    .line 172
    iget-object p1, p0, Lcom/cyril/app/MainActivity;->rbNeural:Landroid/widget/RadioButton;

    invoke-virtual {p1}, Landroid/widget/RadioButton;->isChecked()Z

    move-result p1

    invoke-direct {p0, p1}, Lcom/cyril/app/MainActivity;->setQualityAdapter(Z)V

    .line 173
    iget-object p1, p0, Lcom/cyril/app/MainActivity;->spQuality:Landroid/widget/Spinner;

    iget-object v1, p0, Lcom/cyril/app/MainActivity;->spQuality:Landroid/widget/Spinner;

    const/high16 v2, 0x41400000    # 12.0f

    const/16 v3, 0xc

    invoke-static {v1, v2, v3}, Lcom/cyril/app/Glass;->pane(Landroid/view/View;FI)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {p1, v1}, Landroid/widget/Spinner;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 175
    new-instance p1, Lcom/cyril/app/MainActivity$CyrAdapter;

    const/4 v1, 0x0

    invoke-direct {p1, p0, v1}, Lcom/cyril/app/MainActivity$CyrAdapter;-><init>(Lcom/cyril/app/MainActivity;Lcom/cyril/app/MainActivity$1;)V

    iput-object p1, p0, Lcom/cyril/app/MainActivity;->adapter:Lcom/cyril/app/MainActivity$CyrAdapter;

    .line 176
    iget-object p1, p0, Lcom/cyril/app/MainActivity;->list:Landroid/widget/ListView;

    iget-object v1, p0, Lcom/cyril/app/MainActivity;->adapter:Lcom/cyril/app/MainActivity$CyrAdapter;

    invoke-virtual {p1, v1}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 177
    invoke-direct {p0}, Lcom/cyril/app/MainActivity;->loadLocalCyr()V

    .line 178
    iget-object p1, p0, Lcom/cyril/app/MainActivity;->list:Landroid/widget/ListView;

    new-instance v1, Landroid/graphics/drawable/ColorDrawable;

    invoke-direct {v1, v0}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-virtual {p1, v1}, Landroid/widget/ListView;->setDivider(Landroid/graphics/drawable/Drawable;)V

    .line 179
    iget-object p1, p0, Lcom/cyril/app/MainActivity;->list:Landroid/widget/ListView;

    const/high16 v1, 0x40a00000    # 5.0f

    invoke-direct {p0, v1}, Lcom/cyril/app/MainActivity;->dpi(F)I

    move-result v1

    invoke-virtual {p1, v1}, Landroid/widget/ListView;->setDividerHeight(I)V

    .line 180
    iget-object p1, p0, Lcom/cyril/app/MainActivity;->list:Landroid/widget/ListView;

    new-instance v1, Landroid/graphics/drawable/ColorDrawable;

    invoke-direct {v1, v0}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-virtual {p1, v1}, Landroid/widget/ListView;->setSelector(Landroid/graphics/drawable/Drawable;)V

    .line 181
    iget-object p1, p0, Lcom/cyril/app/MainActivity;->list:Landroid/widget/ListView;

    new-instance v1, Lcom/cyril/app/MainActivity$$ExternalSyntheticLambda5;

    invoke-direct {v1, p0}, Lcom/cyril/app/MainActivity$$ExternalSyntheticLambda5;-><init>(Lcom/cyril/app/MainActivity;)V

    invoke-virtual {p1, v1}, Landroid/widget/ListView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    .line 186
    iget-object p1, p0, Lcom/cyril/app/MainActivity;->rbNeural:Landroid/widget/RadioButton;

    new-instance v1, Lcom/cyril/app/MainActivity$$ExternalSyntheticLambda16;

    invoke-direct {v1, p0}, Lcom/cyril/app/MainActivity$$ExternalSyntheticLambda16;-><init>(Lcom/cyril/app/MainActivity;)V

    invoke-virtual {p1, v1}, Landroid/widget/RadioButton;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 195
    new-instance p1, Lcom/cyril/app/CyPlayer;

    iget-object v1, p0, Lcom/cyril/app/MainActivity;->neural:Lcom/cyril/codec/NeuralCodec;

    iget-object v2, p0, Lcom/cyril/app/MainActivity;->cache:Lcom/cyril/app/PcmCache;

    new-instance v3, Lcom/cyril/app/MainActivity$1;

    invoke-direct {v3, p0}, Lcom/cyril/app/MainActivity$1;-><init>(Lcom/cyril/app/MainActivity;)V

    invoke-direct {p1, p0, v1, v2, v3}, Lcom/cyril/app/CyPlayer;-><init>(Landroid/content/Context;Lcom/cyril/codec/NeuralCodec;Lcom/cyril/app/PcmCache;Lcom/cyril/app/CyPlayer$Listener;)V

    iput-object p1, p0, Lcom/cyril/app/MainActivity;->player:Lcom/cyril/app/CyPlayer;

    .line 210
    iget-object p1, p0, Lcom/cyril/app/MainActivity;->player:Lcom/cyril/app/CyPlayer;

    new-instance v1, Lcom/cyril/app/MainActivity$$ExternalSyntheticLambda17;

    invoke-direct {v1, p0}, Lcom/cyril/app/MainActivity$$ExternalSyntheticLambda17;-><init>(Lcom/cyril/app/MainActivity;)V

    invoke-virtual {p1, v1}, Lcom/cyril/app/CyPlayer;->setLevelSink(Lcom/cyril/app/CyPlayer$LevelSink;)V

    .line 215
    new-instance p1, Lcom/cyril/app/HiFiPlayer;

    invoke-direct {p0}, Lcom/cyril/app/MainActivity;->hifiDir()Ljava/io/File;

    move-result-object v1

    new-instance v2, Lcom/cyril/app/MainActivity$2;

    invoke-direct {v2, p0}, Lcom/cyril/app/MainActivity$2;-><init>(Lcom/cyril/app/MainActivity;)V

    invoke-direct {p1, p0, v1, v2}, Lcom/cyril/app/HiFiPlayer;-><init>(Landroid/content/Context;Ljava/io/File;Lcom/cyril/app/HiFiPlayer$Listener;)V

    iput-object p1, p0, Lcom/cyril/app/MainActivity;->hifi:Lcom/cyril/app/HiFiPlayer;

    .line 229
    iget-object p1, p0, Lcom/cyril/app/MainActivity;->playBar:Landroid/widget/SeekBar;

    new-instance v1, Lcom/cyril/app/MainActivity$3;

    invoke-direct {v1, p0}, Lcom/cyril/app/MainActivity$3;-><init>(Lcom/cyril/app/MainActivity;)V

    invoke-virtual {p1, v1}, Landroid/widget/SeekBar;->setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V

    .line 260
    iget-object p1, p0, Lcom/cyril/app/MainActivity;->list:Landroid/widget/ListView;

    new-instance v1, Lcom/cyril/app/MainActivity$$ExternalSyntheticLambda18;

    invoke-direct {v1, p0}, Lcom/cyril/app/MainActivity$$ExternalSyntheticLambda18;-><init>(Lcom/cyril/app/MainActivity;)V

    invoke-virtual {p1, v1}, Landroid/widget/ListView;->setOnItemLongClickListener(Landroid/widget/AdapterView$OnItemLongClickListener;)V

    .line 276
    iget-object p1, p0, Lcom/cyril/app/MainActivity;->btnPickAudio:Landroid/widget/Button;

    new-instance v1, Lcom/cyril/app/MainActivity$$ExternalSyntheticLambda19;

    invoke-direct {v1, p0}, Lcom/cyril/app/MainActivity$$ExternalSyntheticLambda19;-><init>(Lcom/cyril/app/MainActivity;)V

    invoke-virtual {p1, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 277
    iget-object p1, p0, Lcom/cyril/app/MainActivity;->btnPickCyr:Landroid/widget/Button;

    new-instance v1, Lcom/cyril/app/MainActivity$$ExternalSyntheticLambda20;

    invoke-direct {v1, p0}, Lcom/cyril/app/MainActivity$$ExternalSyntheticLambda20;-><init>(Lcom/cyril/app/MainActivity;)V

    invoke-virtual {p1, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 278
    iget-object p1, p0, Lcom/cyril/app/MainActivity;->btnNavCyl:Landroid/widget/Button;

    new-instance v1, Lcom/cyril/app/MainActivity$$ExternalSyntheticLambda21;

    invoke-direct {v1, p0}, Lcom/cyril/app/MainActivity$$ExternalSyntheticLambda21;-><init>(Lcom/cyril/app/MainActivity;)V

    invoke-virtual {p1, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 279
    iget-object p1, p0, Lcom/cyril/app/MainActivity;->btnNavCyl:Landroid/widget/Button;

    new-instance v1, Lcom/cyril/app/MainActivity$$ExternalSyntheticLambda22;

    invoke-direct {v1, p0}, Lcom/cyril/app/MainActivity$$ExternalSyntheticLambda22;-><init>(Lcom/cyril/app/MainActivity;)V

    invoke-virtual {p1, v1}, Landroid/widget/Button;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    .line 284
    iget-object p1, p0, Lcom/cyril/app/MainActivity;->btnNavCyr:Landroid/widget/Button;

    new-instance v1, Lcom/cyril/app/MainActivity$$ExternalSyntheticLambda23;

    invoke-direct {v1}, Lcom/cyril/app/MainActivity$$ExternalSyntheticLambda23;-><init>()V

    invoke-virtual {p1, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 285
    iget-object p1, p0, Lcom/cyril/app/MainActivity;->btnNavPlay:Landroid/widget/Button;

    new-instance v1, Lcom/cyril/app/MainActivity$$ExternalSyntheticLambda24;

    invoke-direct {v1, p0}, Lcom/cyril/app/MainActivity$$ExternalSyntheticLambda24;-><init>(Lcom/cyril/app/MainActivity;)V

    invoke-virtual {p1, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 286
    iget-object p1, p0, Lcom/cyril/app/MainActivity;->btnNavPlay:Landroid/widget/Button;

    iget-object v1, p0, Lcom/cyril/app/MainActivity;->btnNavCyl:Landroid/widget/Button;

    iget-object v2, p0, Lcom/cyril/app/MainActivity;->btnNavCyr:Landroid/widget/Button;

    const/4 v3, 0x2

    invoke-static {v3, p1, v1, v2}, Lcom/cyril/app/Nav;->mark(ILandroid/widget/Button;Landroid/widget/Button;Landroid/widget/Button;)V

    .line 289
    iget-object p1, p0, Lcom/cyril/app/MainActivity;->fabNote:Landroid/widget/TextView;

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    .line 290
    iget-object p1, p0, Lcom/cyril/app/MainActivity;->fabNote:Landroid/widget/TextView;

    invoke-virtual {p1}, Landroid/widget/TextView;->bringToFront()V

    .line 291
    iget-object p1, p0, Lcom/cyril/app/MainActivity;->fabNote:Landroid/widget/TextView;

    new-instance v0, Lcom/cyril/app/MainActivity$$ExternalSyntheticLambda6;

    invoke-direct {v0, p0}, Lcom/cyril/app/MainActivity$$ExternalSyntheticLambda6;-><init>(Lcom/cyril/app/MainActivity;)V

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 292
    iget-object p1, p0, Lcom/cyril/app/MainActivity;->fabNote:Landroid/widget/TextView;

    new-instance v0, Lcom/cyril/app/MainActivity$$ExternalSyntheticLambda7;

    invoke-direct {v0, p0}, Lcom/cyril/app/MainActivity$$ExternalSyntheticLambda7;-><init>(Lcom/cyril/app/MainActivity;)V

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    .line 293
    iget-object p1, p0, Lcom/cyril/app/MainActivity;->btnScan:Landroid/widget/Button;

    new-instance v0, Lcom/cyril/app/MainActivity$$ExternalSyntheticLambda8;

    invoke-direct {v0, p0}, Lcom/cyril/app/MainActivity$$ExternalSyntheticLambda8;-><init>(Lcom/cyril/app/MainActivity;)V

    invoke-virtual {p1, v0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 294
    iget-object p1, p0, Lcom/cyril/app/MainActivity;->btnScanFolder:Landroid/widget/Button;

    new-instance v0, Lcom/cyril/app/MainActivity$$ExternalSyntheticLambda9;

    invoke-direct {v0, p0}, Lcom/cyril/app/MainActivity$$ExternalSyntheticLambda9;-><init>(Lcom/cyril/app/MainActivity;)V

    invoke-virtual {p1, v0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 295
    iget-object p1, p0, Lcom/cyril/app/MainActivity;->btnStopScan:Landroid/widget/TextView;

    new-instance v0, Lcom/cyril/app/MainActivity$$ExternalSyntheticLambda10;

    invoke-direct {v0, p0}, Lcom/cyril/app/MainActivity$$ExternalSyntheticLambda10;-><init>(Lcom/cyril/app/MainActivity;)V

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 296
    iget-object p1, p0, Lcom/cyril/app/MainActivity;->btnBg:Landroid/widget/TextView;

    new-instance v0, Lcom/cyril/app/MainActivity$$ExternalSyntheticLambda11;

    invoke-direct {v0, p0}, Lcom/cyril/app/MainActivity$$ExternalSyntheticLambda11;-><init>(Lcom/cyril/app/MainActivity;)V

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 297
    iget-object p1, p0, Lcom/cyril/app/MainActivity;->btnSaveWav:Landroid/widget/Button;

    new-instance v0, Lcom/cyril/app/MainActivity$$ExternalSyntheticLambda12;

    invoke-direct {v0, p0}, Lcom/cyril/app/MainActivity$$ExternalSyntheticLambda12;-><init>(Lcom/cyril/app/MainActivity;)V

    invoke-virtual {p1, v0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 298
    iget-object p1, p0, Lcom/cyril/app/MainActivity;->btnStop:Landroid/widget/Button;

    new-instance v0, Lcom/cyril/app/MainActivity$$ExternalSyntheticLambda13;

    invoke-direct {v0, p0}, Lcom/cyril/app/MainActivity$$ExternalSyntheticLambda13;-><init>(Lcom/cyril/app/MainActivity;)V

    invoke-virtual {p1, v0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 299
    iget-object p1, p0, Lcom/cyril/app/MainActivity;->btnPlay:Landroid/widget/Button;

    new-instance v0, Lcom/cyril/app/MainActivity$$ExternalSyntheticLambda14;

    invoke-direct {v0, p0}, Lcom/cyril/app/MainActivity$$ExternalSyntheticLambda14;-><init>(Lcom/cyril/app/MainActivity;)V

    invoke-virtual {p1, v0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 315
    const-string p1, "CyrilCodec v2.2.1 \u00b7 CYR \u611f\u77e5\u95e8\u63a7 + CYL \u65e0\u635f\u591a\u8f68\n"

    invoke-direct {p0, p1}, Lcom/cyril/app/MainActivity;->appendLog(Ljava/lang/String;)V

    .line 316
    iget-object p1, p0, Lcom/cyril/app/MainActivity;->tvStatus:Landroid/widget/TextView;

    const-string v0, "\u5c31\u7eea"

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 318
    invoke-direct {p0}, Lcom/cyril/app/MainActivity;->applyBackground()V

    .line 319
    invoke-virtual {p0}, Lcom/cyril/app/MainActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/cyril/app/MainActivity;->handleIntent(Landroid/content/Intent;)V

    .line 320
    iget-object p1, p0, Lcom/cyril/app/MainActivity;->ui:Landroid/os/Handler;

    new-instance v0, Lcom/cyril/app/MainActivity$$ExternalSyntheticLambda15;

    invoke-direct {v0, p0}, Lcom/cyril/app/MainActivity$$ExternalSyntheticLambda15;-><init>(Lcom/cyril/app/MainActivity;)V

    const-wide/16 v1, 0x258

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 321
    invoke-static {p0}, Lcom/cyril/app/CyrEditorEntry;->attach(Landroid/app/Activity;)V

    invoke-static {p0}, Lcom/cyril/app/CyrLiquidGlass;->install(Landroid/app/Activity;)V
    invoke-static {p0}, Lcom/cyril/app/CyrGlassSettingsEntry;->install(Landroid/app/Activity;)V
    return-void
.end method

.method protected onDestroy()V
    .locals 1

    .line 338
    invoke-super {p0}, Landroid/app/Activity;->onDestroy()V

    .line 339
    iget v0, p0, Lcom/cyril/app/MainActivity;->scanGen:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/cyril/app/MainActivity;->scanGen:I

    .line 340
    iget-object v0, p0, Lcom/cyril/app/MainActivity;->player:Lcom/cyril/app/CyPlayer;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/cyril/app/MainActivity;->player:Lcom/cyril/app/CyPlayer;

    invoke-virtual {v0}, Lcom/cyril/app/CyPlayer;->release()V

    .line 341
    :cond_0
    iget-object v0, p0, Lcom/cyril/app/MainActivity;->hifi:Lcom/cyril/app/HiFiPlayer;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/cyril/app/MainActivity;->hifi:Lcom/cyril/app/HiFiPlayer;

    invoke-virtual {v0}, Lcom/cyril/app/HiFiPlayer;->release()V

    .line 342
    :cond_1
    iget-object v0, p0, Lcom/cyril/app/MainActivity;->neural:Lcom/cyril/codec/NeuralCodec;

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/cyril/app/MainActivity;->neural:Lcom/cyril/codec/NeuralCodec;

    invoke-virtual {v0}, Lcom/cyril/codec/NeuralCodec;->close()V

    .line 343
    :cond_2
    iget-object v0, p0, Lcom/cyril/app/MainActivity;->pool:Ljava/util/concurrent/ExecutorService;

    invoke-interface {v0}, Ljava/util/concurrent/ExecutorService;->shutdownNow()Ljava/util/List;

    .line 344
    return-void
.end method

.method protected onNewIntent(Landroid/content/Intent;)V
    .locals 0

    .line 325
    invoke-super {p0, p1}, Landroid/app/Activity;->onNewIntent(Landroid/content/Intent;)V

    .line 326
    invoke-virtual {p0, p1}, Lcom/cyril/app/MainActivity;->setIntent(Landroid/content/Intent;)V

    .line 327
    invoke-direct {p0, p1}, Lcom/cyril/app/MainActivity;->handleIntent(Landroid/content/Intent;)V

    .line 328
    return-void
.end method

.method protected onPause()V
    .locals 2

    .line 348
    invoke-super {p0}, Landroid/app/Activity;->onPause()V

    .line 349
    iget-object v0, p0, Lcom/cyril/app/MainActivity;->player:Lcom/cyril/app/CyPlayer;

    const/4 v1, 0x2

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/cyril/app/MainActivity;->player:Lcom/cyril/app/CyPlayer;

    invoke-virtual {v0}, Lcom/cyril/app/CyPlayer;->state()I

    move-result v0

    if-ne v0, v1, :cond_0

    iget-object v0, p0, Lcom/cyril/app/MainActivity;->player:Lcom/cyril/app/CyPlayer;

    invoke-virtual {v0}, Lcom/cyril/app/CyPlayer;->pause()V

    .line 350
    :cond_0
    iget-object v0, p0, Lcom/cyril/app/MainActivity;->hifi:Lcom/cyril/app/HiFiPlayer;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/cyril/app/MainActivity;->hifi:Lcom/cyril/app/HiFiPlayer;

    invoke-virtual {v0}, Lcom/cyril/app/HiFiPlayer;->state()I

    move-result v0

    if-ne v0, v1, :cond_1

    iget-object v0, p0, Lcom/cyril/app/MainActivity;->hifi:Lcom/cyril/app/HiFiPlayer;

    invoke-virtual {v0}, Lcom/cyril/app/HiFiPlayer;->pause()V

    .line 351
    :cond_1
    return-void
.end method

.method public onRequestPermissionsResult(I[Ljava/lang/String;[I)V
    .locals 0

    .line 618
    invoke-super {p0, p1, p2, p3}, Landroid/app/Activity;->onRequestPermissionsResult(I[Ljava/lang/String;[I)V

    .line 619
    const/16 p2, 0x3ef

    if-ne p1, p2, :cond_1

    .line 620
    array-length p1, p3

    if-lez p1, :cond_0

    const/4 p1, 0x0

    aget p1, p3, p1

    if-nez p1, :cond_0

    invoke-direct {p0}, Lcom/cyril/app/MainActivity;->startFullScan()V

    goto :goto_0

    .line 621
    :cond_0
    const-string p1, "\u6ca1\u7ed9\u6743\u9650\uff0c\u6539\u7528\u300c\u9009\u6587\u4ef6\u5939\u300d\u626b\u6307\u5b9a\u76ee\u5f55"

    invoke-direct {p0, p1}, Lcom/cyril/app/MainActivity;->toast(Ljava/lang/String;)V

    .line 623
    :cond_1
    :goto_0
    return-void
.end method
