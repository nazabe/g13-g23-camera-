.class Lcom/android/camera/DualViewCaptureUI$7;
.super Landroid/view/GestureDetector$SimpleOnGestureListener;
.source "DualViewCaptureUI.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/camera/DualViewCaptureUI;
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

    .line 498
    iput-object p1, p0, Lcom/android/camera/DualViewCaptureUI$7;->this$0:Lcom/android/camera/DualViewCaptureUI;

    invoke-direct {p0}, Landroid/view/GestureDetector$SimpleOnGestureListener;-><init>()V

    return-void
.end method

.method private isLeftSwipe(II)Z
    .locals 1

    .line 565
    iget-object p0, p0, Lcom/android/camera/DualViewCaptureUI$7;->this$0:Lcom/android/camera/DualViewCaptureUI;

    invoke-static {p0}, Lcom/android/camera/DualViewCaptureUI;->access$000(Lcom/android/camera/DualViewCaptureUI;)Lcom/android/camera/CameraActivity;

    move-result-object p0

    const/high16 v0, 0x41f00000    # 30.0f

    invoke-static {p0, v0}, Lcom/android/camera/util/CameraUtil;->dip2px(Landroid/content/Context;F)I

    move-result p0

    if-le p1, p0, :cond_0

    invoke-static {p1}, Ljava/lang/Math;->abs(I)I

    move-result p0

    invoke-static {p2}, Ljava/lang/Math;->abs(I)I

    move-result p1

    if-le p0, p1, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private isRightSwipe(II)Z
    .locals 1

    .line 569
    iget-object p0, p0, Lcom/android/camera/DualViewCaptureUI$7;->this$0:Lcom/android/camera/DualViewCaptureUI;

    invoke-static {p0}, Lcom/android/camera/DualViewCaptureUI;->access$000(Lcom/android/camera/DualViewCaptureUI;)Lcom/android/camera/CameraActivity;

    move-result-object p0

    const/high16 v0, 0x41f00000    # 30.0f

    invoke-static {p0, v0}, Lcom/android/camera/util/CameraUtil;->dip2px(Landroid/content/Context;F)I

    move-result p0

    neg-int p0, p0

    if-ge p1, p0, :cond_0

    invoke-static {p1}, Ljava/lang/Math;->abs(I)I

    move-result p0

    invoke-static {p2}, Ljava/lang/Math;->abs(I)I

    move-result p1

    if-le p0, p1, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private isUpOrDownSwipe(III)Z
    .locals 0

    .line 573
    invoke-static {p2}, Ljava/lang/Math;->abs(I)I

    move-result p0

    invoke-static {p3}, Ljava/lang/Math;->abs(I)I

    move-result p1

    if-ge p0, p1, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method


# virtual methods
.method public onDown(Landroid/view/MotionEvent;)Z
    .locals 2

    const-string v0, "MOTOCAM_DualViewCaptureUI"

    const-string v1, "onDown,ret"

    .line 506
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 507
    invoke-super {p0, p1}, Landroid/view/GestureDetector$SimpleOnGestureListener;->onDown(Landroid/view/MotionEvent;)Z

    move-result p0

    return p0
.end method

.method public onLongPress(Landroid/view/MotionEvent;)V
    .locals 0

    .line 0
    return-void
.end method

.method public onScroll(Landroid/view/MotionEvent;Landroid/view/MotionEvent;FF)Z
    .locals 2

    const/4 p3, 0x0

    if-nez p1, :cond_0

    return p3

    .line 525
    :cond_0
    iget-object p4, p0, Lcom/android/camera/DualViewCaptureUI$7;->this$0:Lcom/android/camera/DualViewCaptureUI;

    invoke-static {p4}, Lcom/android/camera/DualViewCaptureUI;->access$2200(Lcom/android/camera/DualViewCaptureUI;)Z

    move-result p4

    if-eqz p4, :cond_1

    return p3

    .line 527
    :cond_1
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result p4

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    sub-float/2addr p4, v0

    float-to-int p4, p4

    .line 528
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getY()F

    move-result p2

    sub-float/2addr p1, p2

    float-to-int p1, p1

    .line 530
    iget-object p2, p0, Lcom/android/camera/DualViewCaptureUI$7;->this$0:Lcom/android/camera/DualViewCaptureUI;

    invoke-static {p2}, Lcom/android/camera/DualViewCaptureUI;->access$000(Lcom/android/camera/DualViewCaptureUI;)Lcom/android/camera/CameraActivity;

    move-result-object p2

    invoke-virtual {p2}, Lcom/android/camera/CameraActivity;->getCurrentModule()Lcom/android/camera/CaptureModule;

    move-result-object p2

    invoke-virtual {p2}, Lcom/android/camera/CaptureModule;->getCaptureUI()Lcom/android/camera/CaptureUI;

    move-result-object p2

    if-eqz p2, :cond_3

    .line 531
    iget-object p2, p0, Lcom/android/camera/DualViewCaptureUI$7;->this$0:Lcom/android/camera/DualViewCaptureUI;

    invoke-static {p2}, Lcom/android/camera/DualViewCaptureUI;->access$000(Lcom/android/camera/DualViewCaptureUI;)Lcom/android/camera/CameraActivity;

    move-result-object p2

    invoke-virtual {p2}, Lcom/android/camera/CameraActivity;->getCurrentModule()Lcom/android/camera/CaptureModule;

    move-result-object p2

    invoke-virtual {p2}, Lcom/android/camera/CaptureModule;->getCaptureUI()Lcom/android/camera/CaptureUI;

    move-result-object p2

    invoke-virtual {p2}, Lcom/android/camera/CaptureUI;->isFocusViewInDraging()Z

    move-result p2

    if-eqz p2, :cond_2

    return p3

    .line 532
    :cond_2
    iget-object p2, p0, Lcom/android/camera/DualViewCaptureUI$7;->this$0:Lcom/android/camera/DualViewCaptureUI;

    invoke-static {p2}, Lcom/android/camera/DualViewCaptureUI;->access$000(Lcom/android/camera/DualViewCaptureUI;)Lcom/android/camera/CameraActivity;

    move-result-object p2

    invoke-virtual {p2}, Lcom/android/camera/CameraActivity;->getCurrentModule()Lcom/android/camera/CaptureModule;

    move-result-object p2

    invoke-virtual {p2}, Lcom/android/camera/CaptureModule;->getCaptureUI()Lcom/android/camera/CaptureUI;

    move-result-object p2

    invoke-virtual {p2}, Lcom/android/camera/CaptureUI;->getOrientation()I

    .line 540
    :cond_3
    iget-object p2, p0, Lcom/android/camera/DualViewCaptureUI$7;->this$0:Lcom/android/camera/DualViewCaptureUI;

    invoke-static {p2}, Lcom/android/camera/DualViewCaptureUI;->access$000(Lcom/android/camera/DualViewCaptureUI;)Lcom/android/camera/CameraActivity;

    move-result-object p2

    invoke-virtual {p2}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result p2

    if-eqz p2, :cond_4

    iget-object p2, p0, Lcom/android/camera/DualViewCaptureUI$7;->this$0:Lcom/android/camera/DualViewCaptureUI;

    .line 541
    invoke-static {p2}, Lcom/android/camera/DualViewCaptureUI;->access$000(Lcom/android/camera/DualViewCaptureUI;)Lcom/android/camera/CameraActivity;

    move-result-object p2

    invoke-virtual {p2}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result p2

    const/16 v0, 0x13

    if-eq p2, v0, :cond_4

    iget-object p2, p0, Lcom/android/camera/DualViewCaptureUI$7;->this$0:Lcom/android/camera/DualViewCaptureUI;

    .line 542
    invoke-static {p2}, Lcom/android/camera/DualViewCaptureUI;->access$000(Lcom/android/camera/DualViewCaptureUI;)Lcom/android/camera/CameraActivity;

    move-result-object p2

    invoke-virtual {p2}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result p2

    const/16 v0, 0xe

    if-ne p2, v0, :cond_6

    :cond_4
    iget-object p2, p0, Lcom/android/camera/DualViewCaptureUI$7;->this$0:Lcom/android/camera/DualViewCaptureUI;

    .line 543
    invoke-static {p2}, Lcom/android/camera/DualViewCaptureUI;->access$000(Lcom/android/camera/DualViewCaptureUI;)Lcom/android/camera/CameraActivity;

    move-result-object p2

    invoke-virtual {p2}, Lcom/android/camera/CameraActivity;->getCurrentModule()Lcom/android/camera/CaptureModule;

    move-result-object p2

    invoke-virtual {p2}, Lcom/android/camera/CaptureModule;->getCaptureUI()Lcom/android/camera/CaptureUI;

    move-result-object p2

    invoke-virtual {p2}, Lcom/android/camera/CaptureUI;->isExposeBarVisiable()Z

    move-result p2

    if-eqz p2, :cond_6

    iget-object p2, p0, Lcom/android/camera/DualViewCaptureUI$7;->this$0:Lcom/android/camera/DualViewCaptureUI;

    .line 544
    invoke-static {p2}, Lcom/android/camera/DualViewCaptureUI;->access$000(Lcom/android/camera/DualViewCaptureUI;)Lcom/android/camera/CameraActivity;

    move-result-object p2

    invoke-virtual {p2}, Lcom/android/camera/CameraActivity;->getCurrentModule()Lcom/android/camera/CaptureModule;

    move-result-object p2

    invoke-virtual {p2}, Lcom/android/camera/CaptureModule;->getDisplayOrientation()I

    move-result p2

    const/16 v0, 0x5a

    if-eq p2, v0, :cond_5

    iget-object p2, p0, Lcom/android/camera/DualViewCaptureUI$7;->this$0:Lcom/android/camera/DualViewCaptureUI;

    .line 545
    invoke-static {p2}, Lcom/android/camera/DualViewCaptureUI;->access$000(Lcom/android/camera/DualViewCaptureUI;)Lcom/android/camera/CameraActivity;

    move-result-object p2

    invoke-virtual {p2}, Lcom/android/camera/CameraActivity;->getCurrentModule()Lcom/android/camera/CaptureModule;

    move-result-object p2

    invoke-virtual {p2}, Lcom/android/camera/CaptureModule;->getDisplayOrientation()I

    move-result p2

    const/16 v0, 0x10e

    if-ne p2, v0, :cond_6

    :cond_5
    return p3

    .line 549
    :cond_6
    invoke-direct {p0, p4, p1}, Lcom/android/camera/DualViewCaptureUI$7;->isLeftSwipe(II)Z

    move-result p2

    const-string v0, "MOTOCAM_DualViewCaptureUI"

    const/4 v1, 0x1

    if-eqz p2, :cond_7

    const-string p1, "isLeftSwipe"

    .line 550
    invoke-static {v0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 551
    iget-object p1, p0, Lcom/android/camera/DualViewCaptureUI$7;->this$0:Lcom/android/camera/DualViewCaptureUI;

    invoke-static {p1}, Lcom/android/camera/DualViewCaptureUI;->access$000(Lcom/android/camera/DualViewCaptureUI;)Lcom/android/camera/CameraActivity;

    move-result-object p1

    iget-object p2, p0, Lcom/android/camera/DualViewCaptureUI$7;->this$0:Lcom/android/camera/DualViewCaptureUI;

    invoke-static {p2}, Lcom/android/camera/DualViewCaptureUI;->access$000(Lcom/android/camera/DualViewCaptureUI;)Lcom/android/camera/CameraActivity;

    invoke-virtual {p1, p3}, Lcom/android/camera/CameraActivity;->previewSwipeChangeModule(I)V

    .line 552
    iget-object p0, p0, Lcom/android/camera/DualViewCaptureUI$7;->this$0:Lcom/android/camera/DualViewCaptureUI;

    invoke-static {p0, v1}, Lcom/android/camera/DualViewCaptureUI;->access$2202(Lcom/android/camera/DualViewCaptureUI;Z)Z

    return v1

    .line 555
    :cond_7
    invoke-direct {p0, p4, p1}, Lcom/android/camera/DualViewCaptureUI$7;->isRightSwipe(II)Z

    move-result p1

    if-eqz p1, :cond_8

    const-string p1, "isRightSwipe"

    .line 556
    invoke-static {v0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 557
    iget-object p1, p0, Lcom/android/camera/DualViewCaptureUI$7;->this$0:Lcom/android/camera/DualViewCaptureUI;

    invoke-static {p1}, Lcom/android/camera/DualViewCaptureUI;->access$000(Lcom/android/camera/DualViewCaptureUI;)Lcom/android/camera/CameraActivity;

    move-result-object p1

    iget-object p2, p0, Lcom/android/camera/DualViewCaptureUI$7;->this$0:Lcom/android/camera/DualViewCaptureUI;

    invoke-static {p2}, Lcom/android/camera/DualViewCaptureUI;->access$000(Lcom/android/camera/DualViewCaptureUI;)Lcom/android/camera/CameraActivity;

    invoke-virtual {p1, v1}, Lcom/android/camera/CameraActivity;->previewSwipeChangeModule(I)V

    .line 558
    iget-object p0, p0, Lcom/android/camera/DualViewCaptureUI$7;->this$0:Lcom/android/camera/DualViewCaptureUI;

    invoke-static {p0, v1}, Lcom/android/camera/DualViewCaptureUI;->access$2202(Lcom/android/camera/DualViewCaptureUI;Z)Z

    return v1

    :cond_8
    return p3
.end method

.method public onSingleTapUp(Landroid/view/MotionEvent;)Z
    .locals 1

    const-string p1, "MOTOCAM_DualViewCaptureUI"

    const-string v0, "onSingleTapUp"

    .line 514
    invoke-static {p1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 515
    iget-object p0, p0, Lcom/android/camera/DualViewCaptureUI$7;->this$0:Lcom/android/camera/DualViewCaptureUI;

    const/4 p1, 0x0

    invoke-static {p0, p1}, Lcom/android/camera/DualViewCaptureUI;->access$2202(Lcom/android/camera/DualViewCaptureUI;Z)Z

    const/4 p0, 0x1

    return p0
.end method
