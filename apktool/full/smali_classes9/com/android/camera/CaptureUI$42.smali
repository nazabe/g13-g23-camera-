.class Lcom/android/camera/CaptureUI$42;
.super Ljava/lang/Object;
.source "CaptureUI.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/CaptureUI;->setVideoSnapshotBtnVisible(Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/camera/CaptureUI;

.field final synthetic val$visible:Z


# direct methods
.method constructor <init>(Lcom/android/camera/CaptureUI;Z)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 2468
    iput-object p1, p0, Lcom/android/camera/CaptureUI$42;->this$0:Lcom/android/camera/CaptureUI;

    iput-boolean p2, p0, Lcom/android/camera/CaptureUI$42;->val$visible:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 2472
    :try_start_0
    iget-object v0, p0, Lcom/android/camera/CaptureUI$42;->this$0:Lcom/android/camera/CaptureUI;

    invoke-static {v0}, Lcom/android/camera/CaptureUI;->access$300(Lcom/android/camera/CaptureUI;)Lcom/android/camera/CameraActivity;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxy()Lcom/android/camera/IModuleProxy;

    move-result-object v0

    check-cast v0, Lcom/android/camera/VideoModuleProxy;

    invoke-virtual {v0}, Lcom/android/camera/VideoModuleProxy;->getSnapshotButtonView()Lcom/android/camera/ui/RotateImageView;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 2473
    iget-boolean p0, p0, Lcom/android/camera/CaptureUI$42;->val$visible:Z

    if-eqz p0, :cond_0

    const/4 p0, 0x0

    goto :goto_0

    :cond_0
    const/16 p0, 0x8

    :goto_0
    invoke-virtual {v0, p0}, Landroid/widget/ImageView;->setVisibility(I)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    const-string p0, "CAM_CaptureUI"

    const-string v0, "setVideoSnapshotBtnVisible error."

    .line 2475
    invoke-static {p0, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1
    :goto_1
    return-void
.end method
