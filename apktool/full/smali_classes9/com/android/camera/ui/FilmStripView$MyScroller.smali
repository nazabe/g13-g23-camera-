.class Lcom/android/camera/ui/FilmStripView$MyScroller;
.super Ljava/lang/Object;
.source "FilmStripView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/camera/ui/FilmStripView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "MyScroller"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/camera/ui/FilmStripView$MyScroller$Listener;
    }
.end annotation


# instance fields
.field private mAnimaStartTime:J

.field private mAnimaStopTime:J

.field private mHandler:Landroid/os/Handler;

.field private mListener:Lcom/android/camera/ui/FilmStripView$MyScroller$Listener;

.field private mScrollChecker:Ljava/lang/Runnable;

.field private final mScroller:Landroid/widget/Scroller;

.field private final mXScrollAnimator:Landroid/animation/ValueAnimator;

.field private mXScrollAnimatorListener:Landroid/animation/Animator$AnimatorListener;

.field private mXScrollAnimatorUpdateListener:Landroid/animation/ValueAnimator$AnimatorUpdateListener;


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/os/Handler;Lcom/android/camera/ui/FilmStripView$MyScroller$Listener;Landroid/animation/TimeInterpolator;)V
    .locals 1

    .line 2743
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2685
    new-instance v0, Lcom/android/camera/ui/FilmStripView$MyScroller$1;

    invoke-direct {v0, p0}, Lcom/android/camera/ui/FilmStripView$MyScroller$1;-><init>(Lcom/android/camera/ui/FilmStripView$MyScroller;)V

    iput-object v0, p0, Lcom/android/camera/ui/FilmStripView$MyScroller;->mScrollChecker:Ljava/lang/Runnable;

    .line 2699
    new-instance v0, Lcom/android/camera/ui/FilmStripView$MyScroller$2;

    invoke-direct {v0, p0}, Lcom/android/camera/ui/FilmStripView$MyScroller$2;-><init>(Lcom/android/camera/ui/FilmStripView$MyScroller;)V

    iput-object v0, p0, Lcom/android/camera/ui/FilmStripView$MyScroller;->mXScrollAnimatorUpdateListener:Landroid/animation/ValueAnimator$AnimatorUpdateListener;

    .line 2707
    new-instance v0, Lcom/android/camera/ui/FilmStripView$MyScroller$3;

    invoke-direct {v0, p0}, Lcom/android/camera/ui/FilmStripView$MyScroller$3;-><init>(Lcom/android/camera/ui/FilmStripView$MyScroller;)V

    iput-object v0, p0, Lcom/android/camera/ui/FilmStripView$MyScroller;->mXScrollAnimatorListener:Landroid/animation/Animator$AnimatorListener;

    .line 2744
    iput-object p2, p0, Lcom/android/camera/ui/FilmStripView$MyScroller;->mHandler:Landroid/os/Handler;

    .line 2745
    iput-object p3, p0, Lcom/android/camera/ui/FilmStripView$MyScroller;->mListener:Lcom/android/camera/ui/FilmStripView$MyScroller$Listener;

    .line 2746
    new-instance p2, Landroid/widget/Scroller;

    invoke-direct {p2, p1}, Landroid/widget/Scroller;-><init>(Landroid/content/Context;)V

    iput-object p2, p0, Lcom/android/camera/ui/FilmStripView$MyScroller;->mScroller:Landroid/widget/Scroller;

    .line 2747
    new-instance p1, Landroid/animation/ValueAnimator;

    invoke-direct {p1}, Landroid/animation/ValueAnimator;-><init>()V

    iput-object p1, p0, Lcom/android/camera/ui/FilmStripView$MyScroller;->mXScrollAnimator:Landroid/animation/ValueAnimator;

    .line 2748
    iget-object p2, p0, Lcom/android/camera/ui/FilmStripView$MyScroller;->mXScrollAnimatorUpdateListener:Landroid/animation/ValueAnimator$AnimatorUpdateListener;

    invoke-virtual {p1, p2}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 2749
    iget-object p0, p0, Lcom/android/camera/ui/FilmStripView$MyScroller;->mXScrollAnimatorListener:Landroid/animation/Animator$AnimatorListener;

    invoke-virtual {p1, p0}, Landroid/animation/ValueAnimator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    .line 2750
    invoke-virtual {p1, p4}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    return-void
.end method

.method static synthetic access$3400(Lcom/android/camera/ui/FilmStripView$MyScroller;)Landroid/widget/Scroller;
    .locals 0

    .line 2670
    iget-object p0, p0, Lcom/android/camera/ui/FilmStripView$MyScroller;->mScroller:Landroid/widget/Scroller;

    return-object p0
.end method

.method static synthetic access$3500(Lcom/android/camera/ui/FilmStripView$MyScroller;)Lcom/android/camera/ui/FilmStripView$MyScroller$Listener;
    .locals 0

    .line 2670
    iget-object p0, p0, Lcom/android/camera/ui/FilmStripView$MyScroller;->mListener:Lcom/android/camera/ui/FilmStripView$MyScroller$Listener;

    return-object p0
.end method

.method static synthetic access$3600(Lcom/android/camera/ui/FilmStripView$MyScroller;)Landroid/os/Handler;
    .locals 0

    .line 2670
    iget-object p0, p0, Lcom/android/camera/ui/FilmStripView$MyScroller;->mHandler:Landroid/os/Handler;

    return-object p0
.end method

.method static synthetic access$3700(Lcom/android/camera/ui/FilmStripView$MyScroller;)J
    .locals 2

    .line 2670
    iget-wide v0, p0, Lcom/android/camera/ui/FilmStripView$MyScroller;->mAnimaStopTime:J

    return-wide v0
.end method

.method static synthetic access$3702(Lcom/android/camera/ui/FilmStripView$MyScroller;J)J
    .locals 0

    .line 2670
    iput-wide p1, p0, Lcom/android/camera/ui/FilmStripView$MyScroller;->mAnimaStopTime:J

    return-wide p1
.end method

.method static synthetic access$3800(Lcom/android/camera/ui/FilmStripView$MyScroller;)J
    .locals 2

    .line 2670
    iget-wide v0, p0, Lcom/android/camera/ui/FilmStripView$MyScroller;->mAnimaStartTime:J

    return-wide v0
.end method

.method static synthetic access$3802(Lcom/android/camera/ui/FilmStripView$MyScroller;J)J
    .locals 0

    .line 2670
    iput-wide p1, p0, Lcom/android/camera/ui/FilmStripView$MyScroller;->mAnimaStartTime:J

    return-wide p1
.end method

.method private runChecker()V
    .locals 2

    .line 2787
    iget-object v0, p0, Lcom/android/camera/ui/FilmStripView$MyScroller;->mHandler:Landroid/os/Handler;

    if-eqz v0, :cond_1

    iget-object v1, p0, Lcom/android/camera/ui/FilmStripView$MyScroller;->mListener:Lcom/android/camera/ui/FilmStripView$MyScroller$Listener;

    if-nez v1, :cond_0

    goto :goto_0

    .line 2790
    :cond_0
    iget-object v1, p0, Lcom/android/camera/ui/FilmStripView$MyScroller;->mScrollChecker:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 2791
    iget-object v0, p0, Lcom/android/camera/ui/FilmStripView$MyScroller;->mHandler:Landroid/os/Handler;

    iget-object p0, p0, Lcom/android/camera/ui/FilmStripView$MyScroller;->mScrollChecker:Ljava/lang/Runnable;

    invoke-virtual {v0, p0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_1
    :goto_0
    return-void
.end method


# virtual methods
.method public fling(IIIIIIII)V
    .locals 10

    move-object v0, p0

    .line 2758
    iget-object v1, v0, Lcom/android/camera/ui/FilmStripView$MyScroller;->mScroller:Landroid/widget/Scroller;

    move v2, p1

    move v3, p2

    move v4, p3

    move v5, p4

    move v6, p5

    move/from16 v7, p6

    move/from16 v8, p7

    move/from16 v9, p8

    invoke-virtual/range {v1 .. v9}, Landroid/widget/Scroller;->fling(IIIIIIII)V

    .line 2759
    invoke-direct {p0}, Lcom/android/camera/ui/FilmStripView$MyScroller;->runChecker()V

    return-void
.end method

.method public forceFinished(Z)V
    .locals 1

    .line 2780
    iget-object v0, p0, Lcom/android/camera/ui/FilmStripView$MyScroller;->mScroller:Landroid/widget/Scroller;

    invoke-virtual {v0, p1}, Landroid/widget/Scroller;->forceFinished(Z)V

    if-eqz p1, :cond_0

    .line 2782
    iget-object p0, p0, Lcom/android/camera/ui/FilmStripView$MyScroller;->mXScrollAnimator:Landroid/animation/ValueAnimator;

    invoke-virtual {p0}, Landroid/animation/ValueAnimator;->cancel()V

    :cond_0
    return-void
.end method

.method public isFinished()Z
    .locals 1

    .line 2776
    iget-object v0, p0, Lcom/android/camera/ui/FilmStripView$MyScroller;->mScroller:Landroid/widget/Scroller;

    invoke-virtual {v0}, Landroid/widget/Scroller;->isFinished()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object p0, p0, Lcom/android/camera/ui/FilmStripView$MyScroller;->mXScrollAnimator:Landroid/animation/ValueAnimator;

    invoke-virtual {p0}, Landroid/animation/ValueAnimator;->isRunning()Z

    move-result p0

    if-nez p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public startScroll(IIII)V
    .locals 1

    .line 2763
    iget-object v0, p0, Lcom/android/camera/ui/FilmStripView$MyScroller;->mScroller:Landroid/widget/Scroller;

    invoke-virtual {v0, p1, p2, p3, p4}, Landroid/widget/Scroller;->startScroll(IIII)V

    .line 2764
    invoke-direct {p0}, Lcom/android/camera/ui/FilmStripView$MyScroller;->runChecker()V

    return-void
.end method

.method public startScroll(IIIII)V
    .locals 0

    .line 2769
    iget-object p2, p0, Lcom/android/camera/ui/FilmStripView$MyScroller;->mXScrollAnimator:Landroid/animation/ValueAnimator;

    invoke-virtual {p2}, Landroid/animation/ValueAnimator;->cancel()V

    .line 2770
    iget-object p2, p0, Lcom/android/camera/ui/FilmStripView$MyScroller;->mXScrollAnimator:Landroid/animation/ValueAnimator;

    int-to-long p4, p5

    invoke-virtual {p2, p4, p5}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 2771
    iget-object p2, p0, Lcom/android/camera/ui/FilmStripView$MyScroller;->mXScrollAnimator:Landroid/animation/ValueAnimator;

    add-int/2addr p3, p1

    filled-new-array {p1, p3}, [I

    move-result-object p1

    invoke-virtual {p2, p1}, Landroid/animation/ValueAnimator;->setIntValues([I)V

    .line 2772
    iget-object p0, p0, Lcom/android/camera/ui/FilmStripView$MyScroller;->mXScrollAnimator:Landroid/animation/ValueAnimator;

    invoke-virtual {p0}, Landroid/animation/ValueAnimator;->start()V

    return-void
.end method
