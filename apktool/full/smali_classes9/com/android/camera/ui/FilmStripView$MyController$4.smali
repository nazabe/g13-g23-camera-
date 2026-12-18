.class Lcom/android/camera/ui/FilmStripView$MyController$4;
.super Ljava/lang/Object;
.source "FilmStripView.java"

# interfaces
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;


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

.field final synthetic val$focusX:F

.field final synthetic val$focusY:F


# direct methods
.method constructor <init>(Lcom/android/camera/ui/FilmStripView$MyController;Lcom/android/camera/ui/FilmStripView$ViewItem;FF)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 2322
    iput-object p1, p0, Lcom/android/camera/ui/FilmStripView$MyController$4;->this$1:Lcom/android/camera/ui/FilmStripView$MyController;

    iput-object p2, p0, Lcom/android/camera/ui/FilmStripView$MyController$4;->val$current:Lcom/android/camera/ui/FilmStripView$ViewItem;

    iput p3, p0, Lcom/android/camera/ui/FilmStripView$MyController$4;->val$focusX:F

    iput p4, p0, Lcom/android/camera/ui/FilmStripView$MyController$4;->val$focusY:F

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationUpdate(Landroid/animation/ValueAnimator;)V
    .locals 7

    .line 2325
    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Float;

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    .line 2326
    iget-object v0, p0, Lcom/android/camera/ui/FilmStripView$MyController$4;->this$1:Lcom/android/camera/ui/FilmStripView$MyController;

    iget-object v0, v0, Lcom/android/camera/ui/FilmStripView$MyController;->this$0:Lcom/android/camera/ui/FilmStripView;

    invoke-static {v0}, Lcom/android/camera/ui/FilmStripView;->access$2200(Lcom/android/camera/ui/FilmStripView;)F

    move-result v0

    div-float v4, p1, v0

    .line 2327
    iget-object v0, p0, Lcom/android/camera/ui/FilmStripView$MyController$4;->this$1:Lcom/android/camera/ui/FilmStripView$MyController;

    iget-object v0, v0, Lcom/android/camera/ui/FilmStripView$MyController;->this$0:Lcom/android/camera/ui/FilmStripView;

    invoke-static {v0, p1}, Lcom/android/camera/ui/FilmStripView;->access$2202(Lcom/android/camera/ui/FilmStripView;F)F

    .line 2328
    iget-object v1, p0, Lcom/android/camera/ui/FilmStripView$MyController$4;->val$current:Lcom/android/camera/ui/FilmStripView$ViewItem;

    iget v2, p0, Lcom/android/camera/ui/FilmStripView$MyController$4;->val$focusX:F

    iget v3, p0, Lcom/android/camera/ui/FilmStripView$MyController$4;->val$focusY:F

    iget-object p1, p0, Lcom/android/camera/ui/FilmStripView$MyController$4;->this$1:Lcom/android/camera/ui/FilmStripView$MyController;

    iget-object p1, p1, Lcom/android/camera/ui/FilmStripView$MyController;->this$0:Lcom/android/camera/ui/FilmStripView;

    invoke-static {p1}, Lcom/android/camera/ui/FilmStripView;->access$2600(Lcom/android/camera/ui/FilmStripView;)Landroid/graphics/Rect;

    move-result-object p1

    invoke-virtual {p1}, Landroid/graphics/Rect;->width()I

    move-result v5

    iget-object p0, p0, Lcom/android/camera/ui/FilmStripView$MyController$4;->this$1:Lcom/android/camera/ui/FilmStripView$MyController;

    iget-object p0, p0, Lcom/android/camera/ui/FilmStripView$MyController;->this$0:Lcom/android/camera/ui/FilmStripView;

    .line 2329
    invoke-static {p0}, Lcom/android/camera/ui/FilmStripView;->access$2600(Lcom/android/camera/ui/FilmStripView;)Landroid/graphics/Rect;

    move-result-object p0

    invoke-virtual {p0}, Landroid/graphics/Rect;->height()I

    move-result v6

    .line 2328
    invoke-virtual/range {v1 .. v6}, Lcom/android/camera/ui/FilmStripView$ViewItem;->postScale(FFFII)V

    return-void
.end method
