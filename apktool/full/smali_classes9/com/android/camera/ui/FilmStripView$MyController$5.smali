.class Lcom/android/camera/ui/FilmStripView$MyController$5;
.super Ljava/lang/Object;
.source "FilmStripView.java"

# interfaces
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/ui/FilmStripView$MyController;->flingInsideZoomView(FF)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/android/camera/ui/FilmStripView$MyController;

.field final synthetic val$current:Lcom/android/camera/ui/FilmStripView$ViewItem;

.field final synthetic val$decelerationX:Landroid/animation/ValueAnimator;

.field final synthetic val$decelerationY:Landroid/animation/ValueAnimator;


# direct methods
.method constructor <init>(Lcom/android/camera/ui/FilmStripView$MyController;Landroid/animation/ValueAnimator;Landroid/animation/ValueAnimator;Lcom/android/camera/ui/FilmStripView$ViewItem;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 2421
    iput-object p1, p0, Lcom/android/camera/ui/FilmStripView$MyController$5;->this$1:Lcom/android/camera/ui/FilmStripView$MyController;

    iput-object p2, p0, Lcom/android/camera/ui/FilmStripView$MyController$5;->val$decelerationX:Landroid/animation/ValueAnimator;

    iput-object p3, p0, Lcom/android/camera/ui/FilmStripView$MyController$5;->val$decelerationY:Landroid/animation/ValueAnimator;

    iput-object p4, p0, Lcom/android/camera/ui/FilmStripView$MyController$5;->val$current:Lcom/android/camera/ui/FilmStripView$ViewItem;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationUpdate(Landroid/animation/ValueAnimator;)V
    .locals 7

    .line 2424
    iget-object p1, p0, Lcom/android/camera/ui/FilmStripView$MyController$5;->val$decelerationX:Landroid/animation/ValueAnimator;

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Float;

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result v1

    .line 2425
    iget-object p1, p0, Lcom/android/camera/ui/FilmStripView$MyController$5;->val$decelerationY:Landroid/animation/ValueAnimator;

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Float;

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result v2

    .line 2427
    iget-object v0, p0, Lcom/android/camera/ui/FilmStripView$MyController$5;->val$current:Lcom/android/camera/ui/FilmStripView$ViewItem;

    iget-object p1, p0, Lcom/android/camera/ui/FilmStripView$MyController$5;->this$1:Lcom/android/camera/ui/FilmStripView$MyController;

    iget-object p1, p1, Lcom/android/camera/ui/FilmStripView$MyController;->this$0:Lcom/android/camera/ui/FilmStripView;

    invoke-static {p1}, Lcom/android/camera/ui/FilmStripView;->access$2200(Lcom/android/camera/ui/FilmStripView;)F

    move-result v3

    iget-object p1, p0, Lcom/android/camera/ui/FilmStripView$MyController$5;->this$1:Lcom/android/camera/ui/FilmStripView$MyController;

    iget-object p1, p1, Lcom/android/camera/ui/FilmStripView$MyController;->this$0:Lcom/android/camera/ui/FilmStripView;

    .line 2428
    invoke-static {p1}, Lcom/android/camera/ui/FilmStripView;->access$2200(Lcom/android/camera/ui/FilmStripView;)F

    move-result v4

    iget-object p1, p0, Lcom/android/camera/ui/FilmStripView$MyController$5;->this$1:Lcom/android/camera/ui/FilmStripView$MyController;

    iget-object p1, p1, Lcom/android/camera/ui/FilmStripView$MyController;->this$0:Lcom/android/camera/ui/FilmStripView;

    invoke-static {p1}, Lcom/android/camera/ui/FilmStripView;->access$2600(Lcom/android/camera/ui/FilmStripView;)Landroid/graphics/Rect;

    move-result-object p1

    invoke-virtual {p1}, Landroid/graphics/Rect;->width()I

    move-result v5

    iget-object p0, p0, Lcom/android/camera/ui/FilmStripView$MyController$5;->this$1:Lcom/android/camera/ui/FilmStripView$MyController;

    iget-object p0, p0, Lcom/android/camera/ui/FilmStripView$MyController;->this$0:Lcom/android/camera/ui/FilmStripView;

    invoke-static {p0}, Lcom/android/camera/ui/FilmStripView;->access$2600(Lcom/android/camera/ui/FilmStripView;)Landroid/graphics/Rect;

    move-result-object p0

    invoke-virtual {p0}, Landroid/graphics/Rect;->height()I

    move-result v6

    .line 2427
    invoke-virtual/range {v0 .. v6}, Lcom/android/camera/ui/FilmStripView$ViewItem;->updateTransform(FFFFII)V

    return-void
.end method
