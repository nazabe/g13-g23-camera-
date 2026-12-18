.class Lcom/android/camera/ui/tabedit/CameraTabEditView$2;
.super Ljava/lang/Object;
.source "CameraTabEditView.java"

# interfaces
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/ui/tabedit/CameraTabEditView;->translateWholeViewAnimator(FF)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/camera/ui/tabedit/CameraTabEditView;

.field final synthetic val$diff:F

.field final synthetic val$startValue:F


# direct methods
.method constructor <init>(Lcom/android/camera/ui/tabedit/CameraTabEditView;FF)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 801
    iput-object p1, p0, Lcom/android/camera/ui/tabedit/CameraTabEditView$2;->this$0:Lcom/android/camera/ui/tabedit/CameraTabEditView;

    iput p2, p0, Lcom/android/camera/ui/tabedit/CameraTabEditView$2;->val$startValue:F

    iput p3, p0, Lcom/android/camera/ui/tabedit/CameraTabEditView$2;->val$diff:F

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationUpdate(Landroid/animation/ValueAnimator;)V
    .locals 3

    .line 804
    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedFraction()F

    move-result p1

    .line 805
    iget-object v0, p0, Lcom/android/camera/ui/tabedit/CameraTabEditView$2;->this$0:Lcom/android/camera/ui/tabedit/CameraTabEditView;

    iget-boolean v1, v0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mIsUpdateTranslateWholeView:Z

    if-eqz v1, :cond_0

    .line 806
    iget v1, p0, Lcom/android/camera/ui/tabedit/CameraTabEditView$2;->val$startValue:F

    iget v2, p0, Lcom/android/camera/ui/tabedit/CameraTabEditView$2;->val$diff:F

    mul-float/2addr p1, v2

    add-float/2addr v1, p1

    invoke-static {v0, v1}, Lcom/android/camera/ui/tabedit/CameraTabEditView;->access$102(Lcom/android/camera/ui/tabedit/CameraTabEditView;F)F

    .line 807
    iget-object p1, p0, Lcom/android/camera/ui/tabedit/CameraTabEditView$2;->this$0:Lcom/android/camera/ui/tabedit/CameraTabEditView;

    invoke-virtual {p1}, Lcom/android/camera/ui/tabedit/CameraTabEditView;->resetSize()V

    .line 808
    iget-object p1, p0, Lcom/android/camera/ui/tabedit/CameraTabEditView$2;->this$0:Lcom/android/camera/ui/tabedit/CameraTabEditView;

    invoke-static {p1}, Lcom/android/camera/ui/tabedit/CameraTabEditView;->access$200(Lcom/android/camera/ui/tabedit/CameraTabEditView;)V

    .line 809
    iget-object p0, p0, Lcom/android/camera/ui/tabedit/CameraTabEditView$2;->this$0:Lcom/android/camera/ui/tabedit/CameraTabEditView;

    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    :cond_0
    return-void
.end method
