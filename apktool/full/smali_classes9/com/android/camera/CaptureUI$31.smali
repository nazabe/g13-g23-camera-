.class Lcom/android/camera/CaptureUI$31;
.super Ljava/lang/Object;
.source "CaptureUI.java"

# interfaces
.implements Landroid/view/View$OnTouchListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/CaptureUI;->setHyxZoomSelecterGestureListener()V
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

    .line 1518
    iput-object p1, p0, Lcom/android/camera/CaptureUI$31;->this$0:Lcom/android/camera/CaptureUI;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 4

    .line 1522
    iget-object p1, p0, Lcom/android/camera/CaptureUI$31;->this$0:Lcom/android/camera/CaptureUI;

    invoke-static {p1}, Lcom/android/camera/CaptureUI;->access$300(Lcom/android/camera/CaptureUI;)Lcom/android/camera/CameraActivity;

    move-result-object p1

    const/4 v0, 0x1

    iput-boolean v0, p1, Lcom/android/camera/CameraActivity;->mSwipIntercept:Z

    .line 1523
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getAction()I

    move-result p1

    const/4 v1, 0x0

    if-eqz p1, :cond_2

    if-eq p1, v0, :cond_1

    const/4 v2, 0x2

    if-eq p1, v2, :cond_0

    goto :goto_0

    .line 1533
    :cond_0
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getHistorySize()I

    move-result p1

    .line 1534
    iget-object v2, p0, Lcom/android/camera/CaptureUI$31;->this$0:Lcom/android/camera/CaptureUI;

    invoke-static {v2}, Lcom/android/camera/CaptureUI;->access$1000(Lcom/android/camera/CaptureUI;)Z

    move-result v2

    if-eqz v2, :cond_3

    if-lez p1, :cond_3

    .line 1535
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object p1

    const-string v2, "pref_camera2_quick_zoom_key"

    const-string v3, "off"

    invoke-virtual {p1, v2, v3}, Lcom/android/camera/SettingsManager;->setValue(Ljava/lang/String;Ljava/lang/String;)Z

    .line 1536
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object p1

    const-string v2, "pref_camera2_ruler_view_key"

    const-string v3, "on"

    invoke-virtual {p1, v2, v3}, Lcom/android/camera/SettingsManager;->setValue(Ljava/lang/String;Ljava/lang/String;)Z

    .line 1537
    iget-object p1, p0, Lcom/android/camera/CaptureUI$31;->this$0:Lcom/android/camera/CaptureUI;

    invoke-static {p1}, Lcom/android/camera/CaptureUI;->access$300(Lcom/android/camera/CaptureUI;)Lcom/android/camera/CameraActivity;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/camera/CaptureUI;->setRulerValue()V

    .line 1538
    iget-object p1, p0, Lcom/android/camera/CaptureUI$31;->this$0:Lcom/android/camera/CaptureUI;

    invoke-static {p1, v0}, Lcom/android/camera/CaptureUI;->access$902(Lcom/android/camera/CaptureUI;Z)Z

    .line 1539
    iget-object p1, p0, Lcom/android/camera/CaptureUI$31;->this$0:Lcom/android/camera/CaptureUI;

    invoke-static {p1, v1}, Lcom/android/camera/CaptureUI;->access$1002(Lcom/android/camera/CaptureUI;Z)Z

    goto :goto_0

    .line 1526
    :cond_1
    iget-object p1, p0, Lcom/android/camera/CaptureUI$31;->this$0:Lcom/android/camera/CaptureUI;

    invoke-static {p1, v0}, Lcom/android/camera/CaptureUI;->access$1002(Lcom/android/camera/CaptureUI;Z)Z

    .line 1527
    iget-object p1, p0, Lcom/android/camera/CaptureUI$31;->this$0:Lcom/android/camera/CaptureUI;

    invoke-static {p1}, Lcom/android/camera/CaptureUI;->access$300(Lcom/android/camera/CaptureUI;)Lcom/android/camera/CameraActivity;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/camera/CameraActivity;->getMainHandler()Landroid/os/Handler;

    move-result-object p1

    const/16 v0, 0xcc

    const-wide/16 v1, 0x5dc

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/Handler;->sendEmptyMessageDelayed(IJ)Z

    goto :goto_0

    .line 1530
    :cond_2
    iget-object p1, p0, Lcom/android/camera/CaptureUI$31;->this$0:Lcom/android/camera/CaptureUI;

    invoke-static {p1, v1}, Lcom/android/camera/CaptureUI;->access$902(Lcom/android/camera/CaptureUI;Z)Z

    .line 1543
    :cond_3
    :goto_0
    iget-object p1, p0, Lcom/android/camera/CaptureUI$31;->this$0:Lcom/android/camera/CaptureUI;

    invoke-static {p1}, Lcom/android/camera/CaptureUI;->access$300(Lcom/android/camera/CaptureUI;)Lcom/android/camera/CameraActivity;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object p1

    iget-object p1, p1, Lcom/android/camera/CaptureUI;->mRulerView:Lcom/android/camera/ui/RulerView;

    invoke-virtual {p1, p2}, Lcom/android/camera/ui/RulerView;->onTouchEvent(Landroid/view/MotionEvent;)Z

    .line 1544
    iget-object p0, p0, Lcom/android/camera/CaptureUI$31;->this$0:Lcom/android/camera/CaptureUI;

    invoke-static {p0}, Lcom/android/camera/CaptureUI;->access$900(Lcom/android/camera/CaptureUI;)Z

    move-result p0

    return p0
.end method
