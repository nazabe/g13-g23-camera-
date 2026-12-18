.class Lcom/android/camera/CaptureUI$13;
.super Ljava/lang/Object;
.source "CaptureUI.java"

# interfaces
.implements Landroid/view/View$OnLongClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/CaptureUI;->initZoomView()V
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

    .line 902
    iput-object p1, p0, Lcom/android/camera/CaptureUI$13;->this$0:Lcom/android/camera/CaptureUI;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onLongClick(Landroid/view/View;)Z
    .locals 2

    .line 905
    iget-object p1, p0, Lcom/android/camera/CaptureUI$13;->this$0:Lcom/android/camera/CaptureUI;

    invoke-static {p1}, Lcom/android/camera/CaptureUI;->access$500(Lcom/android/camera/CaptureUI;)Lcom/android/camera/CaptureModule;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/camera/CaptureModule;->getCameraId()I

    move-result p1

    const/4 v0, 0x3

    const/4 v1, 0x1

    if-ne p1, v0, :cond_0

    return v1

    .line 906
    :cond_0
    iget-object p1, p0, Lcom/android/camera/CaptureUI$13;->this$0:Lcom/android/camera/CaptureUI;

    invoke-static {p1}, Lcom/android/camera/CaptureUI;->access$300(Lcom/android/camera/CaptureUI;)Lcom/android/camera/CameraActivity;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/camera/CameraActivity;->isSwitchingMode()Z

    move-result p1

    if-nez p1, :cond_2

    iget-object p1, p0, Lcom/android/camera/CaptureUI$13;->this$0:Lcom/android/camera/CaptureUI;

    invoke-static {p1}, Lcom/android/camera/CaptureUI;->access$500(Lcom/android/camera/CaptureUI;)Lcom/android/camera/CaptureModule;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/camera/CaptureModule;->isTakingPicture()Z

    move-result p1

    if-eqz p1, :cond_1

    goto :goto_0

    .line 910
    :cond_1
    iget-object p0, p0, Lcom/android/camera/CaptureUI$13;->this$0:Lcom/android/camera/CaptureUI;

    invoke-virtual {p0}, Lcom/android/camera/CaptureUI;->setTouchControl()V

    return v1

    :cond_2
    :goto_0
    const-string p0, "CAM_CaptureUI"

    const-string p1, "mWideZoomView Longclick return for capturing or switching mode"

    .line 907
    invoke-static {p0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return v1
.end method
