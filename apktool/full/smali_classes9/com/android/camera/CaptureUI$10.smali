.class Lcom/android/camera/CaptureUI$10;
.super Ljava/lang/Object;
.source "CaptureUI.java"

# interfaces
.implements Landroid/view/View$OnTouchListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/CaptureUI;->setOnTouchListener(Landroid/view/View;)Z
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

    .line 810
    iput-object p1, p0, Lcom/android/camera/CaptureUI$10;->this$0:Lcom/android/camera/CaptureUI;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 3

    .line 813
    iget-object p1, p0, Lcom/android/camera/CaptureUI$10;->this$0:Lcom/android/camera/CaptureUI;

    invoke-static {p1}, Lcom/android/camera/CaptureUI;->access$300(Lcom/android/camera/CaptureUI;)Lcom/android/camera/CameraActivity;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/camera/CameraActivity;->isSwitchingMode()Z

    move-result p1

    const/4 v0, 0x1

    if-nez p1, :cond_7

    iget-object p1, p0, Lcom/android/camera/CaptureUI$10;->this$0:Lcom/android/camera/CaptureUI;

    invoke-static {p1}, Lcom/android/camera/CaptureUI;->access$500(Lcom/android/camera/CaptureUI;)Lcom/android/camera/CaptureModule;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/camera/CaptureModule;->isTakingPicture()Z

    move-result p1

    if-eqz p1, :cond_0

    goto/16 :goto_1

    .line 817
    :cond_0
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getAction()I

    move-result p1

    if-eqz p1, :cond_5

    if-eq p1, v0, :cond_4

    const/4 v1, 0x2

    if-eq p1, v1, :cond_1

    goto :goto_0

    .line 827
    :cond_1
    iget-object p1, p0, Lcom/android/camera/CaptureUI$10;->this$0:Lcom/android/camera/CaptureUI;

    invoke-static {p1}, Lcom/android/camera/CaptureUI;->access$500(Lcom/android/camera/CaptureUI;)Lcom/android/camera/CaptureModule;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/camera/CaptureModule;->getCameraId()I

    move-result p1

    const/4 v1, 0x3

    if-ne p1, v1, :cond_2

    return v0

    .line 828
    :cond_2
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getX()F

    move-result p1

    .line 829
    iget-object v1, p0, Lcom/android/camera/CaptureUI$10;->this$0:Lcom/android/camera/CaptureUI;

    invoke-static {v1}, Lcom/android/camera/CaptureUI;->access$800(Lcom/android/camera/CaptureUI;)F

    move-result v1

    sub-float/2addr p1, v1

    .line 830
    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result p1

    const/high16 v1, 0x41200000    # 10.0f

    cmpg-float p1, p1, v1

    if-gez p1, :cond_3

    return v0

    .line 831
    :cond_3
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getHistorySize()I

    move-result p1

    .line 832
    iget-object v1, p0, Lcom/android/camera/CaptureUI$10;->this$0:Lcom/android/camera/CaptureUI;

    invoke-static {v1}, Lcom/android/camera/CaptureUI;->access$1000(Lcom/android/camera/CaptureUI;)Z

    move-result v1

    if-eqz v1, :cond_6

    if-lez p1, :cond_6

    .line 833
    iget-object p1, p0, Lcom/android/camera/CaptureUI$10;->this$0:Lcom/android/camera/CaptureUI;

    invoke-virtual {p1}, Lcom/android/camera/CaptureUI;->setTouchControl()V

    .line 834
    iget-object p1, p0, Lcom/android/camera/CaptureUI$10;->this$0:Lcom/android/camera/CaptureUI;

    invoke-static {p1, v0}, Lcom/android/camera/CaptureUI;->access$902(Lcom/android/camera/CaptureUI;Z)Z

    goto :goto_0

    .line 820
    :cond_4
    iget-object p1, p0, Lcom/android/camera/CaptureUI$10;->this$0:Lcom/android/camera/CaptureUI;

    invoke-static {p1}, Lcom/android/camera/CaptureUI;->access$300(Lcom/android/camera/CaptureUI;)Lcom/android/camera/CameraActivity;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/camera/CameraActivity;->getMainHandler()Landroid/os/Handler;

    move-result-object p1

    const/16 v0, 0xcc

    const-wide/16 v1, 0x5dc

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/Handler;->sendEmptyMessageDelayed(IJ)Z

    goto :goto_0

    .line 823
    :cond_5
    iget-object p1, p0, Lcom/android/camera/CaptureUI$10;->this$0:Lcom/android/camera/CaptureUI;

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    invoke-static {p1, v0}, Lcom/android/camera/CaptureUI;->access$802(Lcom/android/camera/CaptureUI;F)F

    .line 824
    iget-object p1, p0, Lcom/android/camera/CaptureUI$10;->this$0:Lcom/android/camera/CaptureUI;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lcom/android/camera/CaptureUI;->access$902(Lcom/android/camera/CaptureUI;Z)Z

    .line 838
    :cond_6
    :goto_0
    iget-object p1, p0, Lcom/android/camera/CaptureUI$10;->this$0:Lcom/android/camera/CaptureUI;

    invoke-static {p1}, Lcom/android/camera/CaptureUI;->access$300(Lcom/android/camera/CaptureUI;)Lcom/android/camera/CameraActivity;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object p1

    iget-object p1, p1, Lcom/android/camera/CaptureUI;->mRulerView:Lcom/android/camera/ui/RulerView;

    invoke-virtual {p1, p2}, Lcom/android/camera/ui/RulerView;->onTouchEvent(Landroid/view/MotionEvent;)Z

    .line 839
    iget-object p0, p0, Lcom/android/camera/CaptureUI$10;->this$0:Lcom/android/camera/CaptureUI;

    invoke-static {p0}, Lcom/android/camera/CaptureUI;->access$900(Lcom/android/camera/CaptureUI;)Z

    move-result p0

    return p0

    :cond_7
    :goto_1
    const-string p0, "CAM_CaptureUI"

    const-string p1, "ZoomView touch return for capturing or switching mode"

    .line 814
    invoke-static {p0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return v0
.end method
