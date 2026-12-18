.class Lcom/android/camera/ui/FilmStripView$MyScroller$3;
.super Ljava/lang/Object;
.source "FilmStripView.java"

# interfaces
.implements Landroid/animation/Animator$AnimatorListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/camera/ui/FilmStripView$MyScroller;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/camera/ui/FilmStripView$MyScroller;


# direct methods
.method constructor <init>(Lcom/android/camera/ui/FilmStripView$MyScroller;)V
    .locals 0

    .line 2708
    iput-object p1, p0, Lcom/android/camera/ui/FilmStripView$MyScroller$3;->this$0:Lcom/android/camera/ui/FilmStripView$MyScroller;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationCancel(Landroid/animation/Animator;)V
    .locals 0

    .line 0
    return-void
.end method

.method public onAnimationEnd(Landroid/animation/Animator;)V
    .locals 5

    .line 2716
    iget-object p1, p0, Lcom/android/camera/ui/FilmStripView$MyScroller$3;->this$0:Lcom/android/camera/ui/FilmStripView$MyScroller;

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    invoke-static {p1, v0, v1}, Lcom/android/camera/ui/FilmStripView$MyScroller;->access$3702(Lcom/android/camera/ui/FilmStripView$MyScroller;J)J

    .line 2717
    iget-object p1, p0, Lcom/android/camera/ui/FilmStripView$MyScroller$3;->this$0:Lcom/android/camera/ui/FilmStripView$MyScroller;

    invoke-static {p1}, Lcom/android/camera/ui/FilmStripView$MyScroller;->access$3700(Lcom/android/camera/ui/FilmStripView$MyScroller;)J

    move-result-wide v0

    iget-object p1, p0, Lcom/android/camera/ui/FilmStripView$MyScroller$3;->this$0:Lcom/android/camera/ui/FilmStripView$MyScroller;

    invoke-static {p1}, Lcom/android/camera/ui/FilmStripView$MyScroller;->access$3800(Lcom/android/camera/ui/FilmStripView$MyScroller;)J

    move-result-wide v2

    sub-long/2addr v0, v2

    const-wide/16 v2, 0x0

    cmp-long p1, v0, v2

    if-lez p1, :cond_0

    const-wide/16 v2, 0x320

    cmp-long p1, v0, v2

    if-gez p1, :cond_0

    .line 2719
    iget-object p1, p0, Lcom/android/camera/ui/FilmStripView$MyScroller$3;->this$0:Lcom/android/camera/ui/FilmStripView$MyScroller;

    invoke-static {p1}, Lcom/android/camera/ui/FilmStripView$MyScroller;->access$3600(Lcom/android/camera/ui/FilmStripView$MyScroller;)Landroid/os/Handler;

    move-result-object p1

    new-instance v4, Lcom/android/camera/ui/FilmStripView$MyScroller$3$1;

    invoke-direct {v4, p0}, Lcom/android/camera/ui/FilmStripView$MyScroller$3$1;-><init>(Lcom/android/camera/ui/FilmStripView$MyScroller$3;)V

    sub-long/2addr v2, v0

    invoke-virtual {p1, v4, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_0

    .line 2725
    :cond_0
    iget-object p0, p0, Lcom/android/camera/ui/FilmStripView$MyScroller$3;->this$0:Lcom/android/camera/ui/FilmStripView$MyScroller;

    invoke-static {p0}, Lcom/android/camera/ui/FilmStripView$MyScroller;->access$3500(Lcom/android/camera/ui/FilmStripView$MyScroller;)Lcom/android/camera/ui/FilmStripView$MyScroller$Listener;

    move-result-object p0

    invoke-interface {p0}, Lcom/android/camera/ui/FilmStripView$MyScroller$Listener;->onScrollEnd()V

    :goto_0
    return-void
.end method

.method public onAnimationRepeat(Landroid/animation/Animator;)V
    .locals 0

    .line 0
    return-void
.end method

.method public onAnimationStart(Landroid/animation/Animator;)V
    .locals 2

    .line 2736
    iget-object p0, p0, Lcom/android/camera/ui/FilmStripView$MyScroller$3;->this$0:Lcom/android/camera/ui/FilmStripView$MyScroller;

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    invoke-static {p0, v0, v1}, Lcom/android/camera/ui/FilmStripView$MyScroller;->access$3802(Lcom/android/camera/ui/FilmStripView$MyScroller;J)J

    return-void
.end method
