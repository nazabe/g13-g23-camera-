.class Lcom/android/camera/ui/FilmStripView$MyController$7;
.super Ljava/lang/Object;
.source "FilmStripView.java"

# interfaces
.implements Landroid/animation/Animator$AnimatorListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/ui/FilmStripView$MyController;->flingInsideZoomView(FF)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field private mCancelled:Z

.field final synthetic this$1:Lcom/android/camera/ui/FilmStripView$MyController;


# direct methods
.method constructor <init>(Lcom/android/camera/ui/FilmStripView$MyController;)V
    .locals 0

    .line 2441
    iput-object p1, p0, Lcom/android/camera/ui/FilmStripView$MyController$7;->this$1:Lcom/android/camera/ui/FilmStripView$MyController;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 p1, 0x0

    .line 2442
    iput-boolean p1, p0, Lcom/android/camera/ui/FilmStripView$MyController$7;->mCancelled:Z

    return-void
.end method


# virtual methods
.method public onAnimationCancel(Landroid/animation/Animator;)V
    .locals 0

    const/4 p1, 0x1

    .line 2458
    iput-boolean p1, p0, Lcom/android/camera/ui/FilmStripView$MyController$7;->mCancelled:Z

    return-void
.end method

.method public onAnimationEnd(Landroid/animation/Animator;)V
    .locals 0

    .line 2450
    iget-boolean p1, p0, Lcom/android/camera/ui/FilmStripView$MyController$7;->mCancelled:Z

    if-nez p1, :cond_0

    .line 2451
    iget-object p1, p0, Lcom/android/camera/ui/FilmStripView$MyController$7;->this$1:Lcom/android/camera/ui/FilmStripView$MyController;

    invoke-static {p1}, Lcom/android/camera/ui/FilmStripView$MyController;->access$2800(Lcom/android/camera/ui/FilmStripView$MyController;)V

    .line 2453
    :cond_0
    iget-object p0, p0, Lcom/android/camera/ui/FilmStripView$MyController$7;->this$1:Lcom/android/camera/ui/FilmStripView$MyController;

    const/4 p1, 0x0

    invoke-static {p0, p1}, Lcom/android/camera/ui/FilmStripView$MyController;->access$3002(Lcom/android/camera/ui/FilmStripView$MyController;Landroid/animation/AnimatorSet;)Landroid/animation/AnimatorSet;

    return-void
.end method

.method public onAnimationRepeat(Landroid/animation/Animator;)V
    .locals 0

    .line 0
    return-void
.end method

.method public onAnimationStart(Landroid/animation/Animator;)V
    .locals 0

    .line 0
    return-void
.end method
