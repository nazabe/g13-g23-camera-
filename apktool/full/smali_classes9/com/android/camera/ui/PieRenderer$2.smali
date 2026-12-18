.class Lcom/android/camera/ui/PieRenderer$2;
.super Ljava/lang/Object;
.source "PieRenderer.java"

# interfaces
.implements Landroid/animation/Animator$AnimatorListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/ui/PieRenderer;->startAnimation(JZFF)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/camera/ui/PieRenderer;

.field final synthetic val$timeout:Z


# direct methods
.method constructor <init>(Lcom/android/camera/ui/PieRenderer;Z)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 383
    iput-object p1, p0, Lcom/android/camera/ui/PieRenderer$2;->this$0:Lcom/android/camera/ui/PieRenderer;

    iput-boolean p2, p0, Lcom/android/camera/ui/PieRenderer$2;->val$timeout:Z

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
    .locals 0

    .line 390
    iget-boolean p1, p0, Lcom/android/camera/ui/PieRenderer$2;->val$timeout:Z

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/android/camera/ui/PieRenderer$2;->this$0:Lcom/android/camera/ui/PieRenderer;

    invoke-static {p1}, Lcom/android/camera/ui/PieRenderer;->access$600(Lcom/android/camera/ui/PieRenderer;)Z

    move-result p1

    if-nez p1, :cond_0

    .line 392
    iget-object p0, p0, Lcom/android/camera/ui/PieRenderer$2;->this$0:Lcom/android/camera/ui/PieRenderer;

    iget-object p0, p0, Lcom/android/camera/ui/PieRenderer;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getCurrentModule()Lcom/android/camera/CaptureModule;

    move-result-object p0

    const/4 p1, 0x0

    iput p1, p0, Lcom/android/camera/CaptureModule;->focusNum:I

    :cond_0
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
