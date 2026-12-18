.class Lcom/android/camera/CaptureUI$56;
.super Ljava/lang/Object;
.source "CaptureUI.java"

# interfaces
.implements Landroid/animation/Animator$AnimatorListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/CaptureUI;->animateSlideOut(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/camera/CaptureUI;


# direct methods
.method constructor <init>(Lcom/android/camera/CaptureUI;)V
    .locals 0

    .line 3157
    iput-object p1, p0, Lcom/android/camera/CaptureUI$56;->this$0:Lcom/android/camera/CaptureUI;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationCancel(Landroid/animation/Animator;)V
    .locals 0

    .line 3174
    iget-object p0, p0, Lcom/android/camera/CaptureUI$56;->this$0:Lcom/android/camera/CaptureUI;

    invoke-virtual {p0}, Lcom/android/camera/CaptureUI;->removeAndCleanUpFilterMenu()V

    return-void
.end method

.method public onAnimationEnd(Landroid/animation/Animator;)V
    .locals 0

    .line 3169
    iget-object p0, p0, Lcom/android/camera/CaptureUI$56;->this$0:Lcom/android/camera/CaptureUI;

    invoke-virtual {p0}, Lcom/android/camera/CaptureUI;->removeAndCleanUpFilterMenu()V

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
