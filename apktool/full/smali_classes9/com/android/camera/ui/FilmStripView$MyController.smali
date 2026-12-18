.class Lcom/android/camera/ui/FilmStripView$MyController;
.super Ljava/lang/Object;
.source "FilmStripView.java"

# interfaces
.implements Lcom/android/camera/ui/FilmStripView$Controller;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/camera/ui/FilmStripView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "MyController"
.end annotation


# instance fields
.field private mCanStopScroll:Z

.field private mFlingAnimator:Landroid/animation/AnimatorSet;

.field private final mScaleAnimator:Landroid/animation/ValueAnimator;

.field private mScaleAnimatorUpdateListener:Landroid/animation/ValueAnimator$AnimatorUpdateListener;

.field private final mScroller:Lcom/android/camera/ui/FilmStripView$MyScroller;

.field private final mScrollerListener:Lcom/android/camera/ui/FilmStripView$MyScroller$Listener;

.field private mZoomAnimator:Landroid/animation/ValueAnimator;

.field final synthetic this$0:Lcom/android/camera/ui/FilmStripView;


# direct methods
.method constructor <init>(Lcom/android/camera/ui/FilmStripView;Landroid/content/Context;)V
    .locals 4

    .line 2235
    iput-object p1, p0, Lcom/android/camera/ui/FilmStripView$MyController;->this$0:Lcom/android/camera/ui/FilmStripView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2194
    new-instance p2, Lcom/android/camera/ui/FilmStripView$MyController$1;

    invoke-direct {p2, p0}, Lcom/android/camera/ui/FilmStripView$MyController$1;-><init>(Lcom/android/camera/ui/FilmStripView$MyController;)V

    iput-object p2, p0, Lcom/android/camera/ui/FilmStripView$MyController;->mScrollerListener:Lcom/android/camera/ui/FilmStripView$MyScroller$Listener;

    .line 2223
    new-instance v0, Lcom/android/camera/ui/FilmStripView$MyController$2;

    invoke-direct {v0, p0}, Lcom/android/camera/ui/FilmStripView$MyController$2;-><init>(Lcom/android/camera/ui/FilmStripView$MyController;)V

    iput-object v0, p0, Lcom/android/camera/ui/FilmStripView$MyController;->mScaleAnimatorUpdateListener:Landroid/animation/ValueAnimator$AnimatorUpdateListener;

    .line 2236
    new-instance v0, Landroid/view/animation/DecelerateInterpolator;

    const/high16 v1, 0x3fc00000    # 1.5f

    invoke-direct {v0, v1}, Landroid/view/animation/DecelerateInterpolator;-><init>(F)V

    .line 2237
    new-instance v1, Lcom/android/camera/ui/FilmStripView$MyScroller;

    invoke-static {p1}, Lcom/android/camera/ui/FilmStripView;->access$700(Lcom/android/camera/ui/FilmStripView;)Lcom/android/camera/CameraActivity;

    move-result-object v2

    new-instance v3, Landroid/os/Handler;

    .line 2238
    invoke-static {p1}, Lcom/android/camera/ui/FilmStripView;->access$700(Lcom/android/camera/ui/FilmStripView;)Lcom/android/camera/CameraActivity;

    move-result-object p1

    invoke-virtual {p1}, Landroid/app/Activity;->getMainLooper()Landroid/os/Looper;

    move-result-object p1

    invoke-direct {v3, p1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    invoke-direct {v1, v2, v3, p2, v0}, Lcom/android/camera/ui/FilmStripView$MyScroller;-><init>(Landroid/content/Context;Landroid/os/Handler;Lcom/android/camera/ui/FilmStripView$MyScroller$Listener;Landroid/animation/TimeInterpolator;)V

    iput-object v1, p0, Lcom/android/camera/ui/FilmStripView$MyController;->mScroller:Lcom/android/camera/ui/FilmStripView$MyScroller;

    const/4 p1, 0x1

    .line 2240
    iput-boolean p1, p0, Lcom/android/camera/ui/FilmStripView$MyController;->mCanStopScroll:Z

    .line 2242
    new-instance p1, Landroid/animation/ValueAnimator;

    invoke-direct {p1}, Landroid/animation/ValueAnimator;-><init>()V

    iput-object p1, p0, Lcom/android/camera/ui/FilmStripView$MyController;->mScaleAnimator:Landroid/animation/ValueAnimator;

    .line 2243
    iget-object p0, p0, Lcom/android/camera/ui/FilmStripView$MyController;->mScaleAnimatorUpdateListener:Landroid/animation/ValueAnimator$AnimatorUpdateListener;

    invoke-virtual {p1, p0}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 2244
    invoke-virtual {p1, v0}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    return-void
.end method

.method static synthetic access$1400(Lcom/android/camera/ui/FilmStripView$MyController;)V
    .locals 0

    .line 2185
    invoke-direct {p0}, Lcom/android/camera/ui/FilmStripView$MyController;->stopScale()V

    return-void
.end method

.method static synthetic access$1902(Lcom/android/camera/ui/FilmStripView$MyController;Z)Z
    .locals 0

    .line 2185
    iput-boolean p1, p0, Lcom/android/camera/ui/FilmStripView$MyController;->mCanStopScroll:Z

    return p1
.end method

.method static synthetic access$200(Lcom/android/camera/ui/FilmStripView$MyController;)V
    .locals 0

    .line 2185
    invoke-direct {p0}, Lcom/android/camera/ui/FilmStripView$MyController;->cancelZoomAnimation()V

    return-void
.end method

.method static synthetic access$2500(Lcom/android/camera/ui/FilmStripView$MyController;)V
    .locals 0

    .line 2185
    invoke-direct {p0}, Lcom/android/camera/ui/FilmStripView$MyController;->enterFullScreen()V

    return-void
.end method

.method static synthetic access$2800(Lcom/android/camera/ui/FilmStripView$MyController;)V
    .locals 0

    .line 2185
    invoke-direct {p0}, Lcom/android/camera/ui/FilmStripView$MyController;->loadZoomedImage()V

    return-void
.end method

.method static synthetic access$2902(Lcom/android/camera/ui/FilmStripView$MyController;Landroid/animation/ValueAnimator;)Landroid/animation/ValueAnimator;
    .locals 0

    .line 2185
    iput-object p1, p0, Lcom/android/camera/ui/FilmStripView$MyController;->mZoomAnimator:Landroid/animation/ValueAnimator;

    return-object p1
.end method

.method static synthetic access$300(Lcom/android/camera/ui/FilmStripView$MyController;)V
    .locals 0

    .line 2185
    invoke-direct {p0}, Lcom/android/camera/ui/FilmStripView$MyController;->cancelFlingAnimation()V

    return-void
.end method

.method static synthetic access$3002(Lcom/android/camera/ui/FilmStripView$MyController;Landroid/animation/AnimatorSet;)Landroid/animation/AnimatorSet;
    .locals 0

    .line 2185
    iput-object p1, p0, Lcom/android/camera/ui/FilmStripView$MyController;->mFlingAnimator:Landroid/animation/AnimatorSet;

    return-object p1
.end method

.method static synthetic access$3100(Lcom/android/camera/ui/FilmStripView$MyController;)Landroid/animation/ValueAnimator;
    .locals 0

    .line 2185
    iget-object p0, p0, Lcom/android/camera/ui/FilmStripView$MyController;->mScaleAnimator:Landroid/animation/ValueAnimator;

    return-object p0
.end method

.method static synthetic access$3900(Lcom/android/camera/ui/FilmStripView$MyController;Lcom/android/camera/ui/FilmStripView$ViewItem;FF)V
    .locals 0

    .line 2185
    invoke-direct {p0, p1, p2, p3}, Lcom/android/camera/ui/FilmStripView$MyController;->zoomAt(Lcom/android/camera/ui/FilmStripView$ViewItem;FF)V

    return-void
.end method

.method static synthetic access$400(Lcom/android/camera/ui/FilmStripView$MyController;)V
    .locals 0

    .line 2185
    invoke-direct {p0}, Lcom/android/camera/ui/FilmStripView$MyController;->cancelLoadingZoomedImage()V

    return-void
.end method

.method static synthetic access$500(Lcom/android/camera/ui/FilmStripView$MyController;Z)V
    .locals 0

    .line 2185
    invoke-direct {p0, p1}, Lcom/android/camera/ui/FilmStripView$MyController;->setSurroundingViewsVisible(Z)V

    return-void
.end method

.method static synthetic access$5100(Lcom/android/camera/ui/FilmStripView$MyController;Z)F
    .locals 0

    .line 2185
    invoke-direct {p0, p1}, Lcom/android/camera/ui/FilmStripView$MyController;->getCurrentDataMaxScale(Z)F

    move-result p0

    return p0
.end method

.method static synthetic access$5200(Lcom/android/camera/ui/FilmStripView$MyController;)V
    .locals 0

    .line 2185
    invoke-direct {p0}, Lcom/android/camera/ui/FilmStripView$MyController;->leaveFullScreen()V

    return-void
.end method

.method private cancelFlingAnimation()V
    .locals 1

    .line 2555
    invoke-virtual {p0}, Lcom/android/camera/ui/FilmStripView$MyController;->isFlingAnimationRunning()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 2556
    iget-object p0, p0, Lcom/android/camera/ui/FilmStripView$MyController;->mFlingAnimator:Landroid/animation/AnimatorSet;

    invoke-virtual {p0}, Landroid/animation/AnimatorSet;->cancel()V

    :cond_0
    return-void
.end method

.method private cancelLoadingZoomedImage()V
    .locals 0

    .line 2646
    iget-object p0, p0, Lcom/android/camera/ui/FilmStripView$MyController;->this$0:Lcom/android/camera/ui/FilmStripView;

    invoke-static {p0}, Lcom/android/camera/ui/FilmStripView;->access$2700(Lcom/android/camera/ui/FilmStripView;)Lcom/android/camera/ui/ZoomView;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/camera/ui/ZoomView;->cancelPartialDecodingTask()V

    return-void
.end method

.method private cancelZoomAnimation()V
    .locals 1

    .line 2561
    invoke-virtual {p0}, Lcom/android/camera/ui/FilmStripView$MyController;->isZoomAnimationRunning()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 2562
    iget-object p0, p0, Lcom/android/camera/ui/FilmStripView$MyController;->mZoomAnimator:Landroid/animation/ValueAnimator;

    invoke-virtual {p0}, Landroid/animation/ValueAnimator;->cancel()V

    :cond_0
    return-void
.end method

.method private enterFullScreen()V
    .locals 2

    .line 2567
    iget-object v0, p0, Lcom/android/camera/ui/FilmStripView$MyController;->this$0:Lcom/android/camera/ui/FilmStripView;

    invoke-static {v0}, Lcom/android/camera/ui/FilmStripView;->access$100(Lcom/android/camera/ui/FilmStripView;)Lcom/android/camera/ui/FilmStripView$Listener;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 2568
    iget-object v0, p0, Lcom/android/camera/ui/FilmStripView$MyController;->this$0:Lcom/android/camera/ui/FilmStripView;

    invoke-static {v0}, Lcom/android/camera/ui/FilmStripView;->access$100(Lcom/android/camera/ui/FilmStripView;)Lcom/android/camera/ui/FilmStripView$Listener;

    move-result-object v0

    iget-object p0, p0, Lcom/android/camera/ui/FilmStripView$MyController;->this$0:Lcom/android/camera/ui/FilmStripView;

    invoke-static {p0}, Lcom/android/camera/ui/FilmStripView;->access$1100(Lcom/android/camera/ui/FilmStripView;)[Lcom/android/camera/ui/FilmStripView$ViewItem;

    move-result-object p0

    const/4 v1, 0x2

    aget-object p0, p0, v1

    invoke-virtual {p0}, Lcom/android/camera/ui/FilmStripView$ViewItem;->getId()I

    move-result p0

    const/4 v1, 0x1

    invoke-interface {v0, p0, v1}, Lcom/android/camera/ui/FilmStripView$Listener;->onDataFullScreenChange(IZ)V

    :cond_0
    return-void
.end method

.method private estimateMaxX(III)I
    .locals 1

    .line 2262
    iget-object v0, p0, Lcom/android/camera/ui/FilmStripView$MyController;->this$0:Lcom/android/camera/ui/FilmStripView;

    .line 2263
    invoke-static {v0}, Lcom/android/camera/ui/FilmStripView;->access$2400(Lcom/android/camera/ui/FilmStripView;)Lcom/android/camera/ui/FilmStripView$DataAdapter;

    move-result-object v0

    invoke-interface {v0}, Lcom/android/camera/ui/FilmStripView$DataAdapter;->getTotalNumber()I

    move-result v0

    sub-int/2addr v0, p1

    add-int/lit8 v0, v0, 0x64

    iget-object p0, p0, Lcom/android/camera/ui/FilmStripView$MyController;->this$0:Lcom/android/camera/ui/FilmStripView;

    .line 2264
    invoke-static {p0}, Lcom/android/camera/ui/FilmStripView;->access$2300(Lcom/android/camera/ui/FilmStripView;)I

    move-result p0

    add-int/2addr p3, p0

    mul-int/2addr v0, p3

    add-int/2addr p2, v0

    return p2
.end method

.method private estimateMinX(III)I
    .locals 0

    add-int/lit8 p1, p1, 0x64

    .line 2258
    iget-object p0, p0, Lcom/android/camera/ui/FilmStripView$MyController;->this$0:Lcom/android/camera/ui/FilmStripView;

    invoke-static {p0}, Lcom/android/camera/ui/FilmStripView;->access$2300(Lcom/android/camera/ui/FilmStripView;)I

    move-result p0

    add-int/2addr p3, p0

    mul-int/2addr p1, p3

    sub-int/2addr p2, p1

    return p2
.end method

.method private getCurrentContentUri()Landroid/net/Uri;
    .locals 2

    .line 2591
    iget-object v0, p0, Lcom/android/camera/ui/FilmStripView$MyController;->this$0:Lcom/android/camera/ui/FilmStripView;

    invoke-static {v0}, Lcom/android/camera/ui/FilmStripView;->access$1100(Lcom/android/camera/ui/FilmStripView;)[Lcom/android/camera/ui/FilmStripView$ViewItem;

    move-result-object v0

    const/4 v1, 0x2

    aget-object v0, v0, v1

    if-nez v0, :cond_0

    .line 2593
    sget-object p0, Landroid/net/Uri;->EMPTY:Landroid/net/Uri;

    return-object p0

    .line 2595
    :cond_0
    iget-object p0, p0, Lcom/android/camera/ui/FilmStripView$MyController;->this$0:Lcom/android/camera/ui/FilmStripView;

    invoke-static {p0}, Lcom/android/camera/ui/FilmStripView;->access$2400(Lcom/android/camera/ui/FilmStripView;)Lcom/android/camera/ui/FilmStripView$DataAdapter;

    move-result-object p0

    invoke-virtual {v0}, Lcom/android/camera/ui/FilmStripView$ViewItem;->getId()I

    move-result v0

    invoke-interface {p0, v0}, Lcom/android/camera/ui/FilmStripView$DataAdapter;->getImageData(I)Lcom/android/camera/ui/FilmStripView$ImageData;

    move-result-object p0

    invoke-interface {p0}, Lcom/android/camera/ui/FilmStripView$ImageData;->getContentUri()Landroid/net/Uri;

    move-result-object p0

    return-object p0
.end method

.method private getCurrentDataMaxScale(Z)F
    .locals 5

    .line 2604
    iget-object v0, p0, Lcom/android/camera/ui/FilmStripView$MyController;->this$0:Lcom/android/camera/ui/FilmStripView;

    invoke-static {v0}, Lcom/android/camera/ui/FilmStripView;->access$1100(Lcom/android/camera/ui/FilmStripView;)[Lcom/android/camera/ui/FilmStripView$ViewItem;

    move-result-object v0

    const/4 v1, 0x2

    aget-object v0, v0, v1

    .line 2605
    iget-object v1, p0, Lcom/android/camera/ui/FilmStripView$MyController;->this$0:Lcom/android/camera/ui/FilmStripView;

    invoke-static {v1}, Lcom/android/camera/ui/FilmStripView;->access$2400(Lcom/android/camera/ui/FilmStripView;)Lcom/android/camera/ui/FilmStripView$DataAdapter;

    move-result-object v1

    invoke-virtual {v0}, Lcom/android/camera/ui/FilmStripView$ViewItem;->getId()I

    move-result v2

    invoke-interface {v1, v2}, Lcom/android/camera/ui/FilmStripView$DataAdapter;->getImageData(I)Lcom/android/camera/ui/FilmStripView$ImageData;

    move-result-object v1

    const/4 v2, 0x4

    .line 2607
    invoke-interface {v1, v2}, Lcom/android/camera/ui/FilmStripView$ImageData;->isUIActionSupported(I)Z

    move-result v2

    if-nez v2, :cond_0

    const/high16 p0, 0x3f800000    # 1.0f

    return p0

    .line 2610
    :cond_0
    invoke-interface {v1}, Lcom/android/camera/ui/FilmStripView$ImageData;->getWidth()I

    move-result v2

    int-to-float v2, v2

    .line 2611
    invoke-interface {v1}, Lcom/android/camera/ui/FilmStripView$ImageData;->getOrientation()I

    move-result v3

    const/16 v4, 0x5a

    if-eq v3, v4, :cond_1

    invoke-interface {v1}, Lcom/android/camera/ui/FilmStripView$ImageData;->getOrientation()I

    move-result v3

    const/16 v4, 0x10e

    if-ne v3, v4, :cond_2

    .line 2612
    :cond_1
    invoke-interface {v1}, Lcom/android/camera/ui/FilmStripView$ImageData;->getHeight()I

    move-result v1

    int-to-float v2, v1

    .line 2614
    :cond_2
    invoke-virtual {v0}, Lcom/android/camera/ui/FilmStripView$ViewItem;->getWidth()I

    move-result v0

    int-to-float v0, v0

    div-float/2addr v2, v0

    if-eqz p1, :cond_3

    .line 2619
    iget-object p0, p0, Lcom/android/camera/ui/FilmStripView$MyController;->this$0:Lcom/android/camera/ui/FilmStripView;

    invoke-static {p0}, Lcom/android/camera/ui/FilmStripView;->access$3200(Lcom/android/camera/ui/FilmStripView;)F

    move-result p0

    mul-float/2addr v2, p0

    :cond_3
    return v2
.end method

.method private leaveFullScreen()V
    .locals 2

    .line 2585
    iget-object v0, p0, Lcom/android/camera/ui/FilmStripView$MyController;->this$0:Lcom/android/camera/ui/FilmStripView;

    invoke-static {v0}, Lcom/android/camera/ui/FilmStripView;->access$100(Lcom/android/camera/ui/FilmStripView;)Lcom/android/camera/ui/FilmStripView$Listener;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 2586
    iget-object v0, p0, Lcom/android/camera/ui/FilmStripView$MyController;->this$0:Lcom/android/camera/ui/FilmStripView;

    invoke-static {v0}, Lcom/android/camera/ui/FilmStripView;->access$100(Lcom/android/camera/ui/FilmStripView;)Lcom/android/camera/ui/FilmStripView$Listener;

    move-result-object v0

    iget-object p0, p0, Lcom/android/camera/ui/FilmStripView$MyController;->this$0:Lcom/android/camera/ui/FilmStripView;

    invoke-static {p0}, Lcom/android/camera/ui/FilmStripView;->access$1100(Lcom/android/camera/ui/FilmStripView;)[Lcom/android/camera/ui/FilmStripView$ViewItem;

    move-result-object p0

    const/4 v1, 0x2

    aget-object p0, p0, v1

    invoke-virtual {p0}, Lcom/android/camera/ui/FilmStripView$ViewItem;->getId()I

    move-result p0

    const/4 v1, 0x0

    invoke-interface {v0, p0, v1}, Lcom/android/camera/ui/FilmStripView$Listener;->onDataFullScreenChange(IZ)V

    :cond_0
    return-void
.end method

.method private loadZoomedImage()V
    .locals 4

    .line 2625
    invoke-virtual {p0}, Lcom/android/camera/ui/FilmStripView$MyController;->isZoomStarted()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 2628
    :cond_0
    iget-object v0, p0, Lcom/android/camera/ui/FilmStripView$MyController;->this$0:Lcom/android/camera/ui/FilmStripView;

    invoke-static {v0}, Lcom/android/camera/ui/FilmStripView;->access$1100(Lcom/android/camera/ui/FilmStripView;)[Lcom/android/camera/ui/FilmStripView$ViewItem;

    move-result-object v0

    const/4 v1, 0x2

    aget-object v0, v0, v1

    if-nez v0, :cond_1

    return-void

    .line 2632
    :cond_1
    iget-object v1, p0, Lcom/android/camera/ui/FilmStripView$MyController;->this$0:Lcom/android/camera/ui/FilmStripView;

    invoke-static {v1}, Lcom/android/camera/ui/FilmStripView;->access$2400(Lcom/android/camera/ui/FilmStripView;)Lcom/android/camera/ui/FilmStripView$DataAdapter;

    move-result-object v1

    invoke-virtual {v0}, Lcom/android/camera/ui/FilmStripView$ViewItem;->getId()I

    move-result v2

    invoke-interface {v1, v2}, Lcom/android/camera/ui/FilmStripView$DataAdapter;->getImageData(I)Lcom/android/camera/ui/FilmStripView$ImageData;

    move-result-object v1

    const/4 v2, 0x4

    .line 2633
    invoke-interface {v1, v2}, Lcom/android/camera/ui/FilmStripView$ImageData;->isUIActionSupported(I)Z

    move-result v2

    if-nez v2, :cond_2

    return-void

    .line 2636
    :cond_2
    invoke-direct {p0}, Lcom/android/camera/ui/FilmStripView$MyController;->getCurrentContentUri()Landroid/net/Uri;

    move-result-object v2

    .line 2637
    invoke-virtual {v0}, Lcom/android/camera/ui/FilmStripView$ViewItem;->getViewRect()Landroid/graphics/RectF;

    move-result-object v0

    if-eqz v2, :cond_4

    .line 2638
    sget-object v3, Landroid/net/Uri;->EMPTY:Landroid/net/Uri;

    if-ne v2, v3, :cond_3

    goto :goto_0

    .line 2641
    :cond_3
    invoke-interface {v1}, Lcom/android/camera/ui/FilmStripView$ImageData;->getOrientation()I

    move-result v1

    .line 2642
    iget-object p0, p0, Lcom/android/camera/ui/FilmStripView$MyController;->this$0:Lcom/android/camera/ui/FilmStripView;

    invoke-static {p0}, Lcom/android/camera/ui/FilmStripView;->access$2700(Lcom/android/camera/ui/FilmStripView;)Lcom/android/camera/ui/ZoomView;

    move-result-object p0

    invoke-virtual {p0, v2, v1, v0}, Lcom/android/camera/ui/ZoomView;->loadBitmap(Landroid/net/Uri;ILandroid/graphics/RectF;)V

    :cond_4
    :goto_0
    return-void
.end method

.method private scaleTo(FI)V
    .locals 4

    .line 2518
    iget-object v0, p0, Lcom/android/camera/ui/FilmStripView$MyController;->this$0:Lcom/android/camera/ui/FilmStripView;

    invoke-static {v0}, Lcom/android/camera/ui/FilmStripView;->access$1100(Lcom/android/camera/ui/FilmStripView;)[Lcom/android/camera/ui/FilmStripView$ViewItem;

    move-result-object v0

    const/4 v1, 0x2

    aget-object v0, v0, v1

    if-nez v0, :cond_0

    return-void

    .line 2521
    :cond_0
    invoke-direct {p0}, Lcom/android/camera/ui/FilmStripView$MyController;->stopScale()V

    .line 2522
    iget-object v0, p0, Lcom/android/camera/ui/FilmStripView$MyController;->mScaleAnimator:Landroid/animation/ValueAnimator;

    int-to-long v2, p2

    invoke-virtual {v0, v2, v3}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 2523
    iget-object p2, p0, Lcom/android/camera/ui/FilmStripView$MyController;->mScaleAnimator:Landroid/animation/ValueAnimator;

    new-array v0, v1, [F

    iget-object v1, p0, Lcom/android/camera/ui/FilmStripView$MyController;->this$0:Lcom/android/camera/ui/FilmStripView;

    invoke-static {v1}, Lcom/android/camera/ui/FilmStripView;->access$2200(Lcom/android/camera/ui/FilmStripView;)F

    move-result v1

    const/4 v2, 0x0

    aput v1, v0, v2

    const/4 v1, 0x1

    aput p1, v0, v1

    invoke-virtual {p2, v0}, Landroid/animation/ValueAnimator;->setFloatValues([F)V

    .line 2524
    iget-object p0, p0, Lcom/android/camera/ui/FilmStripView$MyController;->mScaleAnimator:Landroid/animation/ValueAnimator;

    invoke-virtual {p0}, Landroid/animation/ValueAnimator;->start()V

    return-void
.end method

.method private setSurroundingViewsVisible(Z)V
    .locals 4

    const/4 v0, 0x0

    move v1, v0

    :goto_0
    const/4 v2, 0x2

    if-ge v1, v2, :cond_3

    if-eq v1, v2, :cond_2

    .line 2577
    iget-object v2, p0, Lcom/android/camera/ui/FilmStripView$MyController;->this$0:Lcom/android/camera/ui/FilmStripView;

    invoke-static {v2}, Lcom/android/camera/ui/FilmStripView;->access$1100(Lcom/android/camera/ui/FilmStripView;)[Lcom/android/camera/ui/FilmStripView$ViewItem;

    move-result-object v2

    aget-object v2, v2, v1

    if-nez v2, :cond_0

    goto :goto_2

    .line 2580
    :cond_0
    iget-object v2, p0, Lcom/android/camera/ui/FilmStripView$MyController;->this$0:Lcom/android/camera/ui/FilmStripView;

    invoke-static {v2}, Lcom/android/camera/ui/FilmStripView;->access$1100(Lcom/android/camera/ui/FilmStripView;)[Lcom/android/camera/ui/FilmStripView$ViewItem;

    move-result-object v2

    aget-object v2, v2, v1

    invoke-virtual {v2}, Lcom/android/camera/ui/FilmStripView$ViewItem;->getView()Landroid/view/View;

    move-result-object v2

    if-eqz p1, :cond_1

    move v3, v0

    goto :goto_1

    :cond_1
    const/4 v3, 0x4

    :goto_1
    invoke-virtual {v2, v3}, Landroid/view/View;->setVisibility(I)V

    :cond_2
    :goto_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_3
    return-void
.end method

.method private stopScale()V
    .locals 2

    .line 2481
    iget-object v0, p0, Lcom/android/camera/ui/FilmStripView$MyController;->this$0:Lcom/android/camera/ui/FilmStripView;

    invoke-static {v0}, Lcom/android/camera/ui/FilmStripView;->access$700(Lcom/android/camera/ui/FilmStripView;)Lcom/android/camera/CameraActivity;

    move-result-object v0

    new-instance v1, Lcom/android/camera/ui/FilmStripView$MyController$8;

    invoke-direct {v1, p0}, Lcom/android/camera/ui/FilmStripView$MyController$8;-><init>(Lcom/android/camera/ui/FilmStripView$MyController;)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method private zoomAt(Lcom/android/camera/ui/FilmStripView$ViewItem;FF)V
    .locals 8

    .line 2270
    iget-object v0, p0, Lcom/android/camera/ui/FilmStripView$MyController;->mZoomAnimator:Landroid/animation/ValueAnimator;

    if-eqz v0, :cond_0

    .line 2271
    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->end()V

    :cond_0
    const/4 v0, 0x0

    .line 2274
    invoke-direct {p0, v0}, Lcom/android/camera/ui/FilmStripView$MyController;->getCurrentDataMaxScale(Z)F

    move-result v1

    .line 2275
    iget-object v2, p0, Lcom/android/camera/ui/FilmStripView$MyController;->this$0:Lcom/android/camera/ui/FilmStripView;

    invoke-static {v2}, Lcom/android/camera/ui/FilmStripView;->access$2200(Lcom/android/camera/ui/FilmStripView;)F

    move-result v2

    const v3, 0x3dcccccd    # 0.1f

    mul-float/2addr v3, v1

    sub-float v3, v1, v3

    cmpg-float v2, v2, v3

    if-gez v2, :cond_1

    goto :goto_0

    :cond_1
    const/high16 v1, 0x3f800000    # 1.0f

    :goto_0
    move v4, v1

    .line 2278
    new-instance v1, Landroid/animation/ValueAnimator;

    invoke-direct {v1}, Landroid/animation/ValueAnimator;-><init>()V

    iput-object v1, p0, Lcom/android/camera/ui/FilmStripView$MyController;->mZoomAnimator:Landroid/animation/ValueAnimator;

    const/4 v2, 0x2

    new-array v2, v2, [F

    .line 2279
    iget-object v3, p0, Lcom/android/camera/ui/FilmStripView$MyController;->this$0:Lcom/android/camera/ui/FilmStripView;

    invoke-static {v3}, Lcom/android/camera/ui/FilmStripView;->access$2200(Lcom/android/camera/ui/FilmStripView;)F

    move-result v3

    aput v3, v2, v0

    const/4 v0, 0x1

    aput v4, v2, v0

    invoke-virtual {v1, v2}, Landroid/animation/ValueAnimator;->setFloatValues([F)V

    .line 2280
    iget-object v0, p0, Lcom/android/camera/ui/FilmStripView$MyController;->mZoomAnimator:Landroid/animation/ValueAnimator;

    const-wide/16 v1, 0xc8

    invoke-virtual {v0, v1, v2}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 2281
    iget-object v0, p0, Lcom/android/camera/ui/FilmStripView$MyController;->mZoomAnimator:Landroid/animation/ValueAnimator;

    new-instance v1, Lcom/android/camera/ui/FilmStripView$MyController$3;

    move-object v2, v1

    move-object v3, p0

    move-object v5, p1

    move v6, p2

    move v7, p3

    invoke-direct/range {v2 .. v7}, Lcom/android/camera/ui/FilmStripView$MyController$3;-><init>(Lcom/android/camera/ui/FilmStripView$MyController;FLcom/android/camera/ui/FilmStripView$ViewItem;FF)V

    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    .line 2322
    iget-object v0, p0, Lcom/android/camera/ui/FilmStripView$MyController;->mZoomAnimator:Landroid/animation/ValueAnimator;

    new-instance v1, Lcom/android/camera/ui/FilmStripView$MyController$4;

    invoke-direct {v1, p0, p1, p2, p3}, Lcom/android/camera/ui/FilmStripView$MyController$4;-><init>(Lcom/android/camera/ui/FilmStripView$MyController;Lcom/android/camera/ui/FilmStripView$ViewItem;FF)V

    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 2332
    iget-object p0, p0, Lcom/android/camera/ui/FilmStripView$MyController;->mZoomAnimator:Landroid/animation/ValueAnimator;

    invoke-virtual {p0}, Landroid/animation/ValueAnimator;->start()V

    return-void
.end method


# virtual methods
.method public fling(F)V
    .locals 13

    const/4 v0, 0x0

    .line 2355
    invoke-virtual {p0, v0}, Lcom/android/camera/ui/FilmStripView$MyController;->stopScrolling(Z)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 2358
    :cond_0
    iget-object v0, p0, Lcom/android/camera/ui/FilmStripView$MyController;->this$0:Lcom/android/camera/ui/FilmStripView;

    invoke-static {v0}, Lcom/android/camera/ui/FilmStripView;->access$1100(Lcom/android/camera/ui/FilmStripView;)[Lcom/android/camera/ui/FilmStripView$ViewItem;

    move-result-object v0

    const/4 v1, 0x2

    aget-object v0, v0, v1

    if-nez v0, :cond_1

    return-void

    .line 2363
    :cond_1
    iget-object v1, p0, Lcom/android/camera/ui/FilmStripView$MyController;->this$0:Lcom/android/camera/ui/FilmStripView;

    invoke-static {v1}, Lcom/android/camera/ui/FilmStripView;->access$2200(Lcom/android/camera/ui/FilmStripView;)F

    move-result v1

    div-float v1, p1, v1

    .line 2364
    iget-object v2, p0, Lcom/android/camera/ui/FilmStripView$MyController;->this$0:Lcom/android/camera/ui/FilmStripView;

    invoke-virtual {v2}, Lcom/android/camera/ui/FilmStripView;->inFullScreen()Z

    move-result v2

    if-eqz v2, :cond_2

    iget-object v2, p0, Lcom/android/camera/ui/FilmStripView$MyController;->this$0:Lcom/android/camera/ui/FilmStripView;

    invoke-static {v2}, Lcom/android/camera/ui/FilmStripView;->access$2100(Lcom/android/camera/ui/FilmStripView;)I

    move-result v2

    const/4 v3, 0x1

    if-ne v2, v3, :cond_2

    const/4 v2, 0x0

    cmpg-float v1, v1, v2

    if-gez v1, :cond_2

    .line 2367
    invoke-virtual {p0}, Lcom/android/camera/ui/FilmStripView$MyController;->goToFilmStrip()V

    .line 2370
    :cond_2
    iget-object v1, p0, Lcom/android/camera/ui/FilmStripView$MyController;->this$0:Lcom/android/camera/ui/FilmStripView;

    invoke-virtual {v1}, Landroid/view/ViewGroup;->getWidth()I

    move-result v1

    .line 2374
    invoke-virtual {v0}, Lcom/android/camera/ui/FilmStripView$ViewItem;->getId()I

    move-result v2

    invoke-virtual {v0}, Lcom/android/camera/ui/FilmStripView$ViewItem;->getLeftPosition()I

    move-result v3

    invoke-direct {p0, v2, v3, v1}, Lcom/android/camera/ui/FilmStripView$MyController;->estimateMinX(III)I

    move-result v9

    .line 2377
    invoke-virtual {v0}, Lcom/android/camera/ui/FilmStripView$ViewItem;->getId()I

    move-result v2

    invoke-virtual {v0}, Lcom/android/camera/ui/FilmStripView$ViewItem;->getLeftPosition()I

    move-result v0

    invoke-direct {p0, v2, v0, v1}, Lcom/android/camera/ui/FilmStripView$MyController;->estimateMaxX(III)I

    move-result v10

    .line 2378
    iget-object v4, p0, Lcom/android/camera/ui/FilmStripView$MyController;->mScroller:Lcom/android/camera/ui/FilmStripView$MyScroller;

    iget-object p0, p0, Lcom/android/camera/ui/FilmStripView$MyController;->this$0:Lcom/android/camera/ui/FilmStripView;

    invoke-static {p0}, Lcom/android/camera/ui/FilmStripView;->access$1500(Lcom/android/camera/ui/FilmStripView;)I

    move-result v5

    const/4 v6, 0x0

    neg-float p0, p1

    float-to-int v7, p0

    const/4 v8, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    invoke-virtual/range {v4 .. v12}, Lcom/android/camera/ui/FilmStripView$MyScroller;->fling(IIIIIIII)V

    return-void
.end method

.method public flingInsideZoomView(FF)V
    .locals 8

    .line 2383
    invoke-virtual {p0}, Lcom/android/camera/ui/FilmStripView$MyController;->isZoomStarted()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 2387
    :cond_0
    iget-object v0, p0, Lcom/android/camera/ui/FilmStripView$MyController;->this$0:Lcom/android/camera/ui/FilmStripView;

    invoke-static {v0}, Lcom/android/camera/ui/FilmStripView;->access$1100(Lcom/android/camera/ui/FilmStripView;)[Lcom/android/camera/ui/FilmStripView$ViewItem;

    move-result-object v0

    const/4 v1, 0x2

    aget-object v0, v0, v1

    if-nez v0, :cond_1

    return-void

    .line 2408
    :cond_1
    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result v2

    invoke-static {p2}, Ljava/lang/Math;->abs(F)F

    move-result v3

    invoke-static {v2, v3}, Ljava/lang/Math;->max(FF)F

    move-result v2

    float-to-double v2, v2

    const-wide v4, 0x3fd5555560000000L    # 0.3333333432674408

    .line 2411
    invoke-static {v2, v3, v4, v5}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v2

    const-wide v4, 0x3fa99999a0000000L    # 0.05000000074505806

    mul-double/2addr v2, v4

    double-to-float v2, v2

    .line 2413
    invoke-virtual {v0}, Lcom/android/camera/ui/FilmStripView$ViewItem;->getTranslationX()F

    move-result v3

    .line 2414
    invoke-virtual {v0}, Lcom/android/camera/ui/FilmStripView$ViewItem;->getTranslationY()F

    move-result v4

    new-array v5, v1, [F

    const/4 v6, 0x0

    aput v3, v5, v6

    const/high16 v7, 0x40800000    # 4.0f

    div-float v7, v2, v7

    mul-float/2addr p1, v7

    add-float/2addr v3, p1

    const/4 p1, 0x1

    aput v3, v5, p1

    .line 2416
    invoke-static {v5}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object v3

    new-array v1, v1, [F

    aput v4, v1, v6

    mul-float/2addr v7, p2

    add-float/2addr v4, v7

    aput v4, v1, p1

    .line 2418
    invoke-static {v1}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object p1

    .line 2421
    new-instance p2, Lcom/android/camera/ui/FilmStripView$MyController$5;

    invoke-direct {p2, p0, v3, p1, v0}, Lcom/android/camera/ui/FilmStripView$MyController$5;-><init>(Lcom/android/camera/ui/FilmStripView$MyController;Landroid/animation/ValueAnimator;Landroid/animation/ValueAnimator;Lcom/android/camera/ui/FilmStripView$ViewItem;)V

    invoke-virtual {p1, p2}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 2432
    new-instance p2, Landroid/animation/AnimatorSet;

    invoke-direct {p2}, Landroid/animation/AnimatorSet;-><init>()V

    iput-object p2, p0, Lcom/android/camera/ui/FilmStripView$MyController;->mFlingAnimator:Landroid/animation/AnimatorSet;

    .line 2433
    invoke-virtual {p2, v3}, Landroid/animation/AnimatorSet;->play(Landroid/animation/Animator;)Landroid/animation/AnimatorSet$Builder;

    move-result-object p2

    invoke-virtual {p2, p1}, Landroid/animation/AnimatorSet$Builder;->with(Landroid/animation/Animator;)Landroid/animation/AnimatorSet$Builder;

    .line 2434
    iget-object p1, p0, Lcom/android/camera/ui/FilmStripView$MyController;->mFlingAnimator:Landroid/animation/AnimatorSet;

    const/high16 p2, 0x447a0000    # 1000.0f

    mul-float/2addr v2, p2

    float-to-int p2, v2

    int-to-long v0, p2

    invoke-virtual {p1, v0, v1}, Landroid/animation/AnimatorSet;->setDuration(J)Landroid/animation/AnimatorSet;

    .line 2435
    iget-object p1, p0, Lcom/android/camera/ui/FilmStripView$MyController;->mFlingAnimator:Landroid/animation/AnimatorSet;

    new-instance p2, Lcom/android/camera/ui/FilmStripView$MyController$6;

    invoke-direct {p2, p0}, Lcom/android/camera/ui/FilmStripView$MyController$6;-><init>(Lcom/android/camera/ui/FilmStripView$MyController;)V

    invoke-virtual {p1, p2}, Landroid/animation/AnimatorSet;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 2441
    iget-object p1, p0, Lcom/android/camera/ui/FilmStripView$MyController;->mFlingAnimator:Landroid/animation/AnimatorSet;

    new-instance p2, Lcom/android/camera/ui/FilmStripView$MyController$7;

    invoke-direct {p2, p0}, Lcom/android/camera/ui/FilmStripView$MyController$7;-><init>(Lcom/android/camera/ui/FilmStripView$MyController;)V

    invoke-virtual {p1, p2}, Landroid/animation/AnimatorSet;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    .line 2466
    iget-object p0, p0, Lcom/android/camera/ui/FilmStripView$MyController;->mFlingAnimator:Landroid/animation/AnimatorSet;

    invoke-virtual {p0}, Landroid/animation/AnimatorSet;->start()V

    return-void
.end method

.method public goToFilmStrip()V
    .locals 6

    const/high16 v0, 0x3f000000    # 0.5f

    const/16 v1, 0x190

    .line 2529
    invoke-direct {p0, v0, v1}, Lcom/android/camera/ui/FilmStripView$MyController;->scaleTo(FI)V

    .line 2531
    iget-object v0, p0, Lcom/android/camera/ui/FilmStripView$MyController;->this$0:Lcom/android/camera/ui/FilmStripView;

    invoke-static {v0}, Lcom/android/camera/ui/FilmStripView;->access$1100(Lcom/android/camera/ui/FilmStripView;)[Lcom/android/camera/ui/FilmStripView$ViewItem;

    move-result-object v0

    const/4 v2, 0x3

    aget-object v0, v0, v2

    .line 2532
    iget-object v2, p0, Lcom/android/camera/ui/FilmStripView$MyController;->this$0:Lcom/android/camera/ui/FilmStripView;

    invoke-static {v2}, Lcom/android/camera/ui/FilmStripView;->access$1100(Lcom/android/camera/ui/FilmStripView;)[Lcom/android/camera/ui/FilmStripView$ViewItem;

    move-result-object v2

    const/4 v3, 0x2

    aget-object v2, v2, v3

    invoke-virtual {v2}, Lcom/android/camera/ui/FilmStripView$ViewItem;->getId()I

    move-result v2

    const/4 v4, 0x0

    if-nez v2, :cond_0

    iget-object v2, p0, Lcom/android/camera/ui/FilmStripView$MyController;->this$0:Lcom/android/camera/ui/FilmStripView;

    .line 2533
    invoke-static {v2}, Lcom/android/camera/ui/FilmStripView;->access$2100(Lcom/android/camera/ui/FilmStripView;)I

    move-result v2

    const/4 v5, 0x1

    if-ne v2, v5, :cond_0

    if-eqz v0, :cond_0

    .line 2536
    invoke-virtual {v0}, Lcom/android/camera/ui/FilmStripView$ViewItem;->getCenterX()I

    move-result v0

    invoke-virtual {p0, v0, v1, v4}, Lcom/android/camera/ui/FilmStripView$MyController;->scrollToPosition(IIZ)V

    .line 2539
    :cond_0
    iget-object v0, p0, Lcom/android/camera/ui/FilmStripView$MyController;->this$0:Lcom/android/camera/ui/FilmStripView;

    invoke-static {v0}, Lcom/android/camera/ui/FilmStripView;->access$100(Lcom/android/camera/ui/FilmStripView;)Lcom/android/camera/ui/FilmStripView$Listener;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 2540
    iget-object v0, p0, Lcom/android/camera/ui/FilmStripView$MyController;->this$0:Lcom/android/camera/ui/FilmStripView;

    invoke-static {v0}, Lcom/android/camera/ui/FilmStripView;->access$100(Lcom/android/camera/ui/FilmStripView;)Lcom/android/camera/ui/FilmStripView$Listener;

    move-result-object v0

    iget-object p0, p0, Lcom/android/camera/ui/FilmStripView$MyController;->this$0:Lcom/android/camera/ui/FilmStripView;

    invoke-static {p0}, Lcom/android/camera/ui/FilmStripView;->access$1100(Lcom/android/camera/ui/FilmStripView;)[Lcom/android/camera/ui/FilmStripView$ViewItem;

    move-result-object p0

    aget-object p0, p0, v3

    invoke-virtual {p0}, Lcom/android/camera/ui/FilmStripView$ViewItem;->getId()I

    move-result p0

    invoke-interface {v0, p0, v4}, Lcom/android/camera/ui/FilmStripView$Listener;->onDataFullScreenChange(IZ)V

    :cond_1
    return-void
.end method

.method public goToFirstItem()V
    .locals 1

    .line 2651
    iget-object v0, p0, Lcom/android/camera/ui/FilmStripView$MyController;->this$0:Lcom/android/camera/ui/FilmStripView;

    invoke-static {v0}, Lcom/android/camera/ui/FilmStripView;->access$3300(Lcom/android/camera/ui/FilmStripView;)V

    .line 2654
    iget-object p0, p0, Lcom/android/camera/ui/FilmStripView$MyController;->this$0:Lcom/android/camera/ui/FilmStripView;

    invoke-static {p0}, Lcom/android/camera/ui/FilmStripView;->access$900(Lcom/android/camera/ui/FilmStripView;)V

    return-void
.end method

.method public goToFullScreen()V
    .locals 2

    .line 2546
    iget-object v0, p0, Lcom/android/camera/ui/FilmStripView$MyController;->this$0:Lcom/android/camera/ui/FilmStripView;

    invoke-virtual {v0}, Lcom/android/camera/ui/FilmStripView;->inFullScreen()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 2549
    :cond_0
    invoke-direct {p0}, Lcom/android/camera/ui/FilmStripView$MyController;->enterFullScreen()V

    const/high16 v0, 0x3f800000    # 1.0f

    const/16 v1, 0x190

    .line 2550
    invoke-direct {p0, v0, v1}, Lcom/android/camera/ui/FilmStripView$MyController;->scaleTo(FI)V

    return-void
.end method

.method public goToNextItem()Z
    .locals 4

    .line 2503
    iget-object v0, p0, Lcom/android/camera/ui/FilmStripView$MyController;->this$0:Lcom/android/camera/ui/FilmStripView;

    invoke-static {v0}, Lcom/android/camera/ui/FilmStripView;->access$1100(Lcom/android/camera/ui/FilmStripView;)[Lcom/android/camera/ui/FilmStripView$ViewItem;

    move-result-object v0

    const/4 v1, 0x3

    aget-object v0, v0, v1

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    :cond_0
    const/4 v2, 0x1

    .line 2507
    invoke-virtual {p0, v2}, Lcom/android/camera/ui/FilmStripView$MyController;->stopScrolling(Z)Z

    .line 2508
    invoke-virtual {v0}, Lcom/android/camera/ui/FilmStripView$ViewItem;->getCenterX()I

    move-result v0

    const/16 v3, 0x320

    invoke-virtual {p0, v0, v3, v1}, Lcom/android/camera/ui/FilmStripView$MyController;->scrollToPosition(IIZ)V

    .line 2510
    iget-object v0, p0, Lcom/android/camera/ui/FilmStripView$MyController;->this$0:Lcom/android/camera/ui/FilmStripView;

    invoke-static {v0}, Lcom/android/camera/ui/FilmStripView;->access$2100(Lcom/android/camera/ui/FilmStripView;)I

    move-result v0

    if-ne v0, v2, :cond_1

    const/high16 v0, 0x3f000000    # 0.5f

    const/16 v1, 0x190

    .line 2512
    invoke-direct {p0, v0, v1}, Lcom/android/camera/ui/FilmStripView$MyController;->scaleTo(FI)V

    :cond_1
    return v2
.end method

.method public isFlingAnimationRunning()Z
    .locals 0

    .line 2662
    iget-object p0, p0, Lcom/android/camera/ui/FilmStripView$MyController;->mFlingAnimator:Landroid/animation/AnimatorSet;

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Landroid/animation/AnimatorSet;->isRunning()Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public isScaling()Z
    .locals 0

    .line 2254
    iget-object p0, p0, Lcom/android/camera/ui/FilmStripView$MyController;->mScaleAnimator:Landroid/animation/ValueAnimator;

    invoke-virtual {p0}, Landroid/animation/ValueAnimator;->isRunning()Z

    move-result p0

    return p0
.end method

.method public isScrolling()Z
    .locals 0

    .line 2249
    iget-object p0, p0, Lcom/android/camera/ui/FilmStripView$MyController;->mScroller:Lcom/android/camera/ui/FilmStripView$MyScroller;

    invoke-virtual {p0}, Lcom/android/camera/ui/FilmStripView$MyScroller;->isFinished()Z

    move-result p0

    xor-int/lit8 p0, p0, 0x1

    return p0
.end method

.method public isZoomAnimationRunning()Z
    .locals 0

    .line 2666
    iget-object p0, p0, Lcom/android/camera/ui/FilmStripView$MyController;->mZoomAnimator:Landroid/animation/ValueAnimator;

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Landroid/animation/ValueAnimator;->isRunning()Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public isZoomStarted()Z
    .locals 1

    .line 2658
    iget-object p0, p0, Lcom/android/camera/ui/FilmStripView$MyController;->this$0:Lcom/android/camera/ui/FilmStripView;

    invoke-static {p0}, Lcom/android/camera/ui/FilmStripView;->access$2200(Lcom/android/camera/ui/FilmStripView;)F

    move-result p0

    const/high16 v0, 0x3f800000    # 1.0f

    cmpl-float p0, p0, v0

    if-lez p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public scroll(F)V
    .locals 2

    const/4 v0, 0x0

    .line 2337
    invoke-virtual {p0, v0}, Lcom/android/camera/ui/FilmStripView$MyController;->stopScrolling(Z)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 2341
    :cond_0
    iget-object v0, p0, Lcom/android/camera/ui/FilmStripView$MyController;->this$0:Lcom/android/camera/ui/FilmStripView;

    invoke-virtual {v0}, Lcom/android/camera/ui/FilmStripView;->isCameraPreview()Z

    move-result v0

    if-nez v0, :cond_1

    .line 2342
    iget-object v0, p0, Lcom/android/camera/ui/FilmStripView$MyController;->this$0:Lcom/android/camera/ui/FilmStripView;

    invoke-static {v0, p1}, Lcom/android/camera/ui/FilmStripView;->access$1516(Lcom/android/camera/ui/FilmStripView;F)I

    .line 2345
    :cond_1
    iget-object p1, p0, Lcom/android/camera/ui/FilmStripView$MyController;->this$0:Lcom/android/camera/ui/FilmStripView;

    invoke-static {p1}, Lcom/android/camera/ui/FilmStripView;->access$1600(Lcom/android/camera/ui/FilmStripView;)Z

    move-result p1

    .line 2346
    iget-object v0, p0, Lcom/android/camera/ui/FilmStripView$MyController;->this$0:Lcom/android/camera/ui/FilmStripView;

    invoke-virtual {v0}, Lcom/android/camera/ui/FilmStripView;->getCurrentId()I

    move-result v1

    invoke-static {v0, v1}, Lcom/android/camera/ui/FilmStripView;->access$1700(Lcom/android/camera/ui/FilmStripView;I)V

    if-eqz p1, :cond_2

    .line 2348
    iget-object p1, p0, Lcom/android/camera/ui/FilmStripView$MyController;->this$0:Lcom/android/camera/ui/FilmStripView;

    invoke-static {p1}, Lcom/android/camera/ui/FilmStripView;->access$1800(Lcom/android/camera/ui/FilmStripView;)Lcom/android/camera/ui/FilmStripView$MyController;

    move-result-object p1

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Lcom/android/camera/ui/FilmStripView$MyController;->stopScrolling(Z)Z

    .line 2350
    :cond_2
    iget-object p0, p0, Lcom/android/camera/ui/FilmStripView$MyController;->this$0:Lcom/android/camera/ui/FilmStripView;

    invoke-virtual {p0}, Landroid/view/ViewGroup;->invalidate()V

    return-void
.end method

.method public scrollToPosition(IIZ)V
    .locals 8

    .line 2491
    iget-object v0, p0, Lcom/android/camera/ui/FilmStripView$MyController;->this$0:Lcom/android/camera/ui/FilmStripView;

    invoke-static {v0}, Lcom/android/camera/ui/FilmStripView;->access$1100(Lcom/android/camera/ui/FilmStripView;)[Lcom/android/camera/ui/FilmStripView$ViewItem;

    move-result-object v0

    const/4 v1, 0x2

    aget-object v0, v0, v1

    if-nez v0, :cond_0

    return-void

    .line 2494
    :cond_0
    iput-boolean p3, p0, Lcom/android/camera/ui/FilmStripView$MyController;->mCanStopScroll:Z

    .line 2495
    iget-object v2, p0, Lcom/android/camera/ui/FilmStripView$MyController;->mScroller:Lcom/android/camera/ui/FilmStripView$MyScroller;

    iget-object p3, p0, Lcom/android/camera/ui/FilmStripView$MyController;->this$0:Lcom/android/camera/ui/FilmStripView;

    invoke-static {p3}, Lcom/android/camera/ui/FilmStripView;->access$1500(Lcom/android/camera/ui/FilmStripView;)I

    move-result v3

    const/4 v4, 0x0

    iget-object p3, p0, Lcom/android/camera/ui/FilmStripView$MyController;->this$0:Lcom/android/camera/ui/FilmStripView;

    invoke-static {p3}, Lcom/android/camera/ui/FilmStripView;->access$1500(Lcom/android/camera/ui/FilmStripView;)I

    move-result p3

    sub-int v5, p1, p3

    const/4 v6, 0x0

    move v7, p2

    invoke-virtual/range {v2 .. v7}, Lcom/android/camera/ui/FilmStripView$MyScroller;->startScroll(IIIII)V

    .line 2498
    iget-object p0, p0, Lcom/android/camera/ui/FilmStripView$MyController;->this$0:Lcom/android/camera/ui/FilmStripView;

    invoke-static {p0}, Lcom/android/camera/ui/FilmStripView;->access$1100(Lcom/android/camera/ui/FilmStripView;)[Lcom/android/camera/ui/FilmStripView$ViewItem;

    move-result-object p1

    aget-object p1, p1, v1

    invoke-virtual {p1}, Lcom/android/camera/ui/FilmStripView$ViewItem;->getId()I

    move-result p1

    invoke-static {p0, p1}, Lcom/android/camera/ui/FilmStripView;->access$1700(Lcom/android/camera/ui/FilmStripView;I)V

    return-void
.end method

.method public stopScrolling(Z)Z
    .locals 2

    .line 2471
    invoke-virtual {p0}, Lcom/android/camera/ui/FilmStripView$MyController;->isScrolling()Z

    move-result v0

    const/4 v1, 0x1

    if-nez v0, :cond_0

    return v1

    .line 2473
    :cond_0
    iget-boolean v0, p0, Lcom/android/camera/ui/FilmStripView$MyController;->mCanStopScroll:Z

    if-nez v0, :cond_1

    if-nez p1, :cond_1

    const/4 p0, 0x0

    return p0

    .line 2476
    :cond_1
    iget-object p0, p0, Lcom/android/camera/ui/FilmStripView$MyController;->mScroller:Lcom/android/camera/ui/FilmStripView$MyScroller;

    invoke-virtual {p0, v1}, Lcom/android/camera/ui/FilmStripView$MyScroller;->forceFinished(Z)V

    return v1
.end method
