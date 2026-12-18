.class Lcom/android/camera/CameraActivity$MyOrientationEventListener;
.super Landroid/view/OrientationEventListener;
.source "CameraActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/camera/CameraActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "MyOrientationEventListener"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/camera/CameraActivity;


# direct methods
.method public constructor <init>(Lcom/android/camera/CameraActivity;Landroid/content/Context;)V
    .locals 0

    .line 712
    iput-object p1, p0, Lcom/android/camera/CameraActivity$MyOrientationEventListener;->this$0:Lcom/android/camera/CameraActivity;

    .line 713
    invoke-direct {p0, p2}, Landroid/view/OrientationEventListener;-><init>(Landroid/content/Context;)V

    return-void
.end method


# virtual methods
.method public onOrientationChanged(I)V
    .locals 3

    const/4 v0, -0x1

    if-ne p1, v0, :cond_0

    return-void

    .line 724
    :cond_0
    iget-object v0, p0, Lcom/android/camera/CameraActivity$MyOrientationEventListener;->this$0:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->isCaptureIntent()Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/android/camera/CameraActivity$MyOrientationEventListener;->this$0:Lcom/android/camera/CameraActivity;

    invoke-static {v0}, Lcom/android/camera/util/CameraUtil;->isCameraInFloatWindow(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/android/camera/CameraActivity$MyOrientationEventListener;->this$0:Lcom/android/camera/CameraActivity;

    .line 725
    invoke-static {v0}, Lcom/android/camera/CameraActivity;->access$1200(Lcom/android/camera/CameraActivity;)I

    move-result v0

    iget-object v1, p0, Lcom/android/camera/CameraActivity$MyOrientationEventListener;->this$0:Lcom/android/camera/CameraActivity;

    invoke-static {v1}, Lcom/android/camera/util/CameraUtil;->getDisplayRotationFromId0(Landroid/content/Context;)I

    move-result v1

    if-eq v0, v1, :cond_1

    .line 726
    iget-object p0, p0, Lcom/android/camera/CameraActivity$MyOrientationEventListener;->this$0:Lcom/android/camera/CameraActivity;

    invoke-virtual {p0}, Landroid/app/Activity;->finish()V

    return-void

    .line 729
    :cond_1
    iget-object v0, p0, Lcom/android/camera/CameraActivity$MyOrientationEventListener;->this$0:Lcom/android/camera/CameraActivity;

    iget v0, v0, Lcom/android/camera/CameraActivity;->mLastRawOrientation:I

    invoke-static {p1, v0}, Lcom/android/camera/util/CameraUtil;->roundOrientation(II)I

    move-result v0

    .line 730
    iget-object v1, p0, Lcom/android/camera/CameraActivity$MyOrientationEventListener;->this$0:Lcom/android/camera/CameraActivity;

    iget v2, v1, Lcom/android/camera/CameraActivity;->mLastRawOrientation:I

    if-ne v0, v2, :cond_2

    return-void

    .line 731
    :cond_2
    iput v0, v1, Lcom/android/camera/CameraActivity;->mLastRawOrientation:I

    .line 732
    invoke-static {v1}, Lcom/android/camera/CameraActivity;->access$900(Lcom/android/camera/CameraActivity;)Lcom/android/camera/CaptureModule;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/android/camera/CaptureModule;->onOrientationChanged(I)V

    .line 733
    iget-object p0, p0, Lcom/android/camera/CameraActivity$MyOrientationEventListener;->this$0:Lcom/android/camera/CameraActivity;

    invoke-static {p0}, Lcom/android/camera/CameraActivity;->access$1300(Lcom/android/camera/CameraActivity;)Landroid/widget/FrameLayout;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/android/camera/CameraActivity;->access$1400(Lcom/android/camera/CameraActivity;Landroid/view/ViewGroup;)V

    return-void
.end method
