.class Lcom/android/camera/qrcode/QrCaptureUiManager$6;
.super Ljava/lang/Object;
.source "QrCaptureUiManager.java"

# interfaces
.implements Landroid/transition/Transition$TransitionListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/qrcode/QrCaptureUiManager;->setEnterTransition(Landroid/view/ViewGroup;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/camera/qrcode/QrCaptureUiManager;


# direct methods
.method constructor <init>(Lcom/android/camera/qrcode/QrCaptureUiManager;)V
    .locals 0

    .line 493
    iput-object p1, p0, Lcom/android/camera/qrcode/QrCaptureUiManager$6;->this$0:Lcom/android/camera/qrcode/QrCaptureUiManager;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onTransitionCancel(Landroid/transition/Transition;)V
    .locals 0

    .line 0
    return-void
.end method

.method public onTransitionEnd(Landroid/transition/Transition;)V
    .locals 0

    .line 499
    iget-object p1, p0, Lcom/android/camera/qrcode/QrCaptureUiManager$6;->this$0:Lcom/android/camera/qrcode/QrCaptureUiManager;

    invoke-static {p1}, Lcom/android/camera/qrcode/QrCaptureUiManager;->access$600(Lcom/android/camera/qrcode/QrCaptureUiManager;)Landroid/widget/ImageView;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 500
    iget-object p0, p0, Lcom/android/camera/qrcode/QrCaptureUiManager$6;->this$0:Lcom/android/camera/qrcode/QrCaptureUiManager;

    invoke-static {p0}, Lcom/android/camera/qrcode/QrCaptureUiManager;->access$600(Lcom/android/camera/qrcode/QrCaptureUiManager;)Landroid/widget/ImageView;

    move-result-object p0

    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Landroid/widget/ImageView;->setVisibility(I)V

    :cond_0
    return-void
.end method

.method public onTransitionPause(Landroid/transition/Transition;)V
    .locals 0

    .line 0
    return-void
.end method

.method public onTransitionResume(Landroid/transition/Transition;)V
    .locals 0

    .line 0
    return-void
.end method

.method public onTransitionStart(Landroid/transition/Transition;)V
    .locals 0

    .line 0
    return-void
.end method
