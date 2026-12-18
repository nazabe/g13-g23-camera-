.class Lcom/android/camera/ui/FilmStripView$MyController$3;
.super Ljava/lang/Object;
.source "FilmStripView.java"

# interfaces
.implements Landroid/animation/Animator$AnimatorListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/ui/FilmStripView$MyController;->zoomAt(Lcom/android/camera/ui/FilmStripView$ViewItem;FF)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/android/camera/ui/FilmStripView$MyController;

.field final synthetic val$current:Lcom/android/camera/ui/FilmStripView$ViewItem;

.field final synthetic val$endScale:F

.field final synthetic val$focusX:F

.field final synthetic val$focusY:F


# direct methods
.method constructor <init>(Lcom/android/camera/ui/FilmStripView$MyController;FLcom/android/camera/ui/FilmStripView$ViewItem;FF)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 2281
    iput-object p1, p0, Lcom/android/camera/ui/FilmStripView$MyController$3;->this$1:Lcom/android/camera/ui/FilmStripView$MyController;

    iput p2, p0, Lcom/android/camera/ui/FilmStripView$MyController$3;->val$endScale:F

    iput-object p3, p0, Lcom/android/camera/ui/FilmStripView$MyController$3;->val$current:Lcom/android/camera/ui/FilmStripView$ViewItem;

    iput p4, p0, Lcom/android/camera/ui/FilmStripView$MyController$3;->val$focusX:F

    iput p5, p0, Lcom/android/camera/ui/FilmStripView$MyController$3;->val$focusY:F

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
    .locals 7

    .line 2295
    iget-object p1, p0, Lcom/android/camera/ui/FilmStripView$MyController$3;->this$1:Lcom/android/camera/ui/FilmStripView$MyController;

    iget-object p1, p1, Lcom/android/camera/ui/FilmStripView$MyController;->this$0:Lcom/android/camera/ui/FilmStripView;

    invoke-static {p1}, Lcom/android/camera/ui/FilmStripView;->access$2200(Lcom/android/camera/ui/FilmStripView;)F

    move-result p1

    iget v0, p0, Lcom/android/camera/ui/FilmStripView$MyController$3;->val$endScale:F

    cmpl-float p1, p1, v0

    if-eqz p1, :cond_0

    .line 2296
    iget-object v1, p0, Lcom/android/camera/ui/FilmStripView$MyController$3;->val$current:Lcom/android/camera/ui/FilmStripView$ViewItem;

    iget v2, p0, Lcom/android/camera/ui/FilmStripView$MyController$3;->val$focusX:F

    iget v3, p0, Lcom/android/camera/ui/FilmStripView$MyController$3;->val$focusY:F

    iget-object p1, p0, Lcom/android/camera/ui/FilmStripView$MyController$3;->this$1:Lcom/android/camera/ui/FilmStripView$MyController;

    iget-object p1, p1, Lcom/android/camera/ui/FilmStripView$MyController;->this$0:Lcom/android/camera/ui/FilmStripView;

    invoke-static {p1}, Lcom/android/camera/ui/FilmStripView;->access$2200(Lcom/android/camera/ui/FilmStripView;)F

    move-result p1

    div-float v4, v0, p1

    iget-object p1, p0, Lcom/android/camera/ui/FilmStripView$MyController$3;->this$1:Lcom/android/camera/ui/FilmStripView$MyController;

    iget-object p1, p1, Lcom/android/camera/ui/FilmStripView$MyController;->this$0:Lcom/android/camera/ui/FilmStripView;

    invoke-static {p1}, Lcom/android/camera/ui/FilmStripView;->access$2600(Lcom/android/camera/ui/FilmStripView;)Landroid/graphics/Rect;

    move-result-object p1

    invoke-virtual {p1}, Landroid/graphics/Rect;->width()I

    move-result v5

    iget-object p1, p0, Lcom/android/camera/ui/FilmStripView$MyController$3;->this$1:Lcom/android/camera/ui/FilmStripView$MyController;

    iget-object p1, p1, Lcom/android/camera/ui/FilmStripView$MyController;->this$0:Lcom/android/camera/ui/FilmStripView;

    .line 2297
    invoke-static {p1}, Lcom/android/camera/ui/FilmStripView;->access$2600(Lcom/android/camera/ui/FilmStripView;)Landroid/graphics/Rect;

    move-result-object p1

    invoke-virtual {p1}, Landroid/graphics/Rect;->height()I

    move-result v6

    .line 2296
    invoke-virtual/range {v1 .. v6}, Lcom/android/camera/ui/FilmStripView$ViewItem;->postScale(FFFII)V

    .line 2298
    iget-object p1, p0, Lcom/android/camera/ui/FilmStripView$MyController$3;->this$1:Lcom/android/camera/ui/FilmStripView$MyController;

    iget-object p1, p1, Lcom/android/camera/ui/FilmStripView$MyController;->this$0:Lcom/android/camera/ui/FilmStripView;

    iget v0, p0, Lcom/android/camera/ui/FilmStripView$MyController$3;->val$endScale:F

    invoke-static {p1, v0}, Lcom/android/camera/ui/FilmStripView;->access$2202(Lcom/android/camera/ui/FilmStripView;F)F

    .line 2301
    :cond_0
    iget-object p1, p0, Lcom/android/camera/ui/FilmStripView$MyController$3;->this$1:Lcom/android/camera/ui/FilmStripView$MyController;

    iget-object p1, p1, Lcom/android/camera/ui/FilmStripView$MyController;->this$0:Lcom/android/camera/ui/FilmStripView;

    invoke-static {p1}, Lcom/android/camera/ui/FilmStripView;->access$2200(Lcom/android/camera/ui/FilmStripView;)F

    move-result p1

    const/high16 v0, 0x3f800000    # 1.0f

    cmpl-float p1, p1, v0

    if-nez p1, :cond_1

    .line 2302
    iget-object p1, p0, Lcom/android/camera/ui/FilmStripView$MyController$3;->this$1:Lcom/android/camera/ui/FilmStripView$MyController;

    const/4 v0, 0x1

    invoke-static {p1, v0}, Lcom/android/camera/ui/FilmStripView$MyController;->access$500(Lcom/android/camera/ui/FilmStripView$MyController;Z)V

    .line 2303
    iget-object p1, p0, Lcom/android/camera/ui/FilmStripView$MyController$3;->this$1:Lcom/android/camera/ui/FilmStripView$MyController;

    iget-object p1, p1, Lcom/android/camera/ui/FilmStripView$MyController;->this$0:Lcom/android/camera/ui/FilmStripView;

    invoke-static {p1}, Lcom/android/camera/ui/FilmStripView;->access$2700(Lcom/android/camera/ui/FilmStripView;)Lcom/android/camera/ui/ZoomView;

    move-result-object p1

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 2304
    iget-object p1, p0, Lcom/android/camera/ui/FilmStripView$MyController$3;->val$current:Lcom/android/camera/ui/FilmStripView$ViewItem;

    invoke-virtual {p1}, Lcom/android/camera/ui/FilmStripView$ViewItem;->resetTransform()V

    goto :goto_0

    .line 2306
    :cond_1
    iget-object p1, p0, Lcom/android/camera/ui/FilmStripView$MyController$3;->this$1:Lcom/android/camera/ui/FilmStripView$MyController;

    iget-object p1, p1, Lcom/android/camera/ui/FilmStripView$MyController;->this$0:Lcom/android/camera/ui/FilmStripView;

    invoke-static {p1}, Lcom/android/camera/ui/FilmStripView;->access$1800(Lcom/android/camera/ui/FilmStripView;)Lcom/android/camera/ui/FilmStripView$MyController;

    move-result-object p1

    invoke-static {p1}, Lcom/android/camera/ui/FilmStripView$MyController;->access$2800(Lcom/android/camera/ui/FilmStripView$MyController;)V

    .line 2308
    :goto_0
    iget-object p0, p0, Lcom/android/camera/ui/FilmStripView$MyController$3;->this$1:Lcom/android/camera/ui/FilmStripView$MyController;

    const/4 p1, 0x0

    invoke-static {p0, p1}, Lcom/android/camera/ui/FilmStripView$MyController;->access$2902(Lcom/android/camera/ui/FilmStripView$MyController;Landroid/animation/ValueAnimator;)Landroid/animation/ValueAnimator;

    return-void
.end method

.method public onAnimationRepeat(Landroid/animation/Animator;)V
    .locals 0

    .line 0
    return-void
.end method

.method public onAnimationStart(Landroid/animation/Animator;)V
    .locals 1

    .line 2284
    iget-object p1, p0, Lcom/android/camera/ui/FilmStripView$MyController$3;->this$1:Lcom/android/camera/ui/FilmStripView$MyController;

    iget-object p1, p1, Lcom/android/camera/ui/FilmStripView$MyController;->this$0:Lcom/android/camera/ui/FilmStripView;

    invoke-static {p1}, Lcom/android/camera/ui/FilmStripView;->access$2200(Lcom/android/camera/ui/FilmStripView;)F

    move-result p1

    const/high16 v0, 0x3f800000    # 1.0f

    cmpl-float p1, p1, v0

    if-nez p1, :cond_0

    .line 2285
    iget-object p1, p0, Lcom/android/camera/ui/FilmStripView$MyController$3;->this$1:Lcom/android/camera/ui/FilmStripView$MyController;

    invoke-static {p1}, Lcom/android/camera/ui/FilmStripView$MyController;->access$2500(Lcom/android/camera/ui/FilmStripView$MyController;)V

    .line 2286
    iget-object p1, p0, Lcom/android/camera/ui/FilmStripView$MyController$3;->this$1:Lcom/android/camera/ui/FilmStripView$MyController;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lcom/android/camera/ui/FilmStripView$MyController;->access$500(Lcom/android/camera/ui/FilmStripView$MyController;Z)V

    .line 2288
    :cond_0
    iget-object p0, p0, Lcom/android/camera/ui/FilmStripView$MyController$3;->this$1:Lcom/android/camera/ui/FilmStripView$MyController;

    invoke-static {p0}, Lcom/android/camera/ui/FilmStripView$MyController;->access$400(Lcom/android/camera/ui/FilmStripView$MyController;)V

    return-void
.end method
