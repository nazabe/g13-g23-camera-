.class Lcom/android/camera/DualViewCaptureUI$1;
.super Ljava/lang/Object;
.source "DualViewCaptureUI.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/DualViewCaptureUI;->initPrivateUI()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/camera/DualViewCaptureUI;


# direct methods
.method constructor <init>(Lcom/android/camera/DualViewCaptureUI;)V
    .locals 0

    .line 204
    iput-object p1, p0, Lcom/android/camera/DualViewCaptureUI$1;->this$0:Lcom/android/camera/DualViewCaptureUI;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 207
    iget-object v0, p0, Lcom/android/camera/DualViewCaptureUI$1;->this$0:Lcom/android/camera/DualViewCaptureUI;

    invoke-static {v0}, Lcom/android/camera/DualViewCaptureUI;->access$000(Lcom/android/camera/DualViewCaptureUI;)Lcom/android/camera/CameraActivity;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/android/camera/CameraActivity;->setModeSwipeNavVisible(Z)V

    .line 208
    iget-object p0, p0, Lcom/android/camera/DualViewCaptureUI$1;->this$0:Lcom/android/camera/DualViewCaptureUI;

    invoke-virtual {p0}, Lcom/android/camera/DualViewCaptureUI;->initNewUI()V

    return-void
.end method
