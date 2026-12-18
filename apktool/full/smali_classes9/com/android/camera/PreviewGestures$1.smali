.class Lcom/android/camera/PreviewGestures$1;
.super Landroid/view/GestureDetector$SimpleOnGestureListener;
.source "PreviewGestures.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/camera/PreviewGestures;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/camera/PreviewGestures;


# direct methods
.method constructor <init>(Lcom/android/camera/PreviewGestures;)V
    .locals 0

    .line 83
    iput-object p1, p0, Lcom/android/camera/PreviewGestures$1;->this$0:Lcom/android/camera/PreviewGestures;

    invoke-direct {p0}, Landroid/view/GestureDetector$SimpleOnGestureListener;-><init>()V

    return-void
.end method

.method private isLeftSwipe(II)Z
    .locals 1

    .line 174
    iget-object p0, p0, Lcom/android/camera/PreviewGestures$1;->this$0:Lcom/android/camera/PreviewGestures;

    invoke-static {p0}, Lcom/android/camera/PreviewGestures;->access$000(Lcom/android/camera/PreviewGestures;)Lcom/android/camera/CameraActivity;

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

    .line 178
    iget-object p0, p0, Lcom/android/camera/PreviewGestures$1;->this$0:Lcom/android/camera/PreviewGestures;

    invoke-static {p0}, Lcom/android/camera/PreviewGestures;->access$000(Lcom/android/camera/PreviewGestures;)Lcom/android/camera/CameraActivity;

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

    .line 182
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

    const-string v0, "CAM_gestures"

    const-string v1, "onDown,ret"

    .line 96
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 97
    invoke-super {p0, p1}, Landroid/view/GestureDetector$SimpleOnGestureListener;->onDown(Landroid/view/MotionEvent;)Z

    move-result p0

    return p0
.end method

.method public onLongPress(Landroid/view/MotionEvent;)V
    .locals 2

    .line 86
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onLongPress, isControlPanelShowInDelayedState = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/camera/PreviewGestures$1;->this$0:Lcom/android/camera/PreviewGestures;

    invoke-static {v1}, Lcom/android/camera/PreviewGestures;->access$000(Lcom/android/camera/PreviewGestures;)Lcom/android/camera/CameraActivity;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/camera/CameraActivity;->getCameraUI()Lcom/android/camera/CameraUI;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/camera/CameraUI;->isControlPanelShowInDelayedState()Z

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "CAM_gestures"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 87
    iget-object v0, p0, Lcom/android/camera/PreviewGestures$1;->this$0:Lcom/android/camera/PreviewGestures;

    invoke-static {v0}, Lcom/android/camera/PreviewGestures;->access$100(Lcom/android/camera/PreviewGestures;)Lcom/android/camera/PreviewGestures$SingleTapListener;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/android/camera/PreviewGestures$1;->this$0:Lcom/android/camera/PreviewGestures;

    invoke-static {v0}, Lcom/android/camera/PreviewGestures;->access$200(Lcom/android/camera/PreviewGestures;)Lcom/android/camera/CaptureUI;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/android/camera/PreviewGestures$1;->this$0:Lcom/android/camera/PreviewGestures;

    invoke-static {v0}, Lcom/android/camera/PreviewGestures;->access$000(Lcom/android/camera/PreviewGestures;)Lcom/android/camera/CameraActivity;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCameraUI()Lcom/android/camera/CameraUI;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/android/camera/PreviewGestures$1;->this$0:Lcom/android/camera/PreviewGestures;

    .line 88
    invoke-static {v0}, Lcom/android/camera/PreviewGestures;->access$200(Lcom/android/camera/PreviewGestures;)Lcom/android/camera/CaptureUI;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/CaptureUI;->isFocusViewInDraging()Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/android/camera/PreviewGestures$1;->this$0:Lcom/android/camera/PreviewGestures;

    .line 89
    invoke-static {v0}, Lcom/android/camera/PreviewGestures;->access$000(Lcom/android/camera/PreviewGestures;)Lcom/android/camera/CameraActivity;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCameraUI()Lcom/android/camera/CameraUI;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/CameraUI;->isControlPanelShowInDelayedState()Z

    move-result v0

    if-nez v0, :cond_0

    .line 90
    iget-object p0, p0, Lcom/android/camera/PreviewGestures$1;->this$0:Lcom/android/camera/PreviewGestures;

    invoke-static {p0}, Lcom/android/camera/PreviewGestures;->access$100(Lcom/android/camera/PreviewGestures;)Lcom/android/camera/PreviewGestures$SingleTapListener;

    move-result-object p0

    invoke-interface {p0, p1}, Lcom/android/camera/PreviewGestures$SingleTapListener;->onLongPress(Landroid/view/MotionEvent;)V

    :cond_0
    return-void
.end method

.method public onScroll(Landroid/view/MotionEvent;Landroid/view/MotionEvent;FF)Z
    .locals 10

    const/4 p3, 0x0

    if-nez p1, :cond_0

    return p3

    .line 115
    :cond_0
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result p4

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    sub-float/2addr p4, v0

    float-to-int p4, p4

    .line 116
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getY()F

    move-result v0

    sub-float/2addr p1, v0

    float-to-int p1, p1

    .line 118
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 119
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Before onScroll time = "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/android/camera/PreviewGestures$1;->this$0:Lcom/android/camera/PreviewGestures;

    invoke-static {v3}, Lcom/android/camera/PreviewGestures;->access$300(Lcom/android/camera/PreviewGestures;)J

    move-result-wide v3

    sub-long v3, v0, v3

    invoke-virtual {v2, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "CAM_gestures"

    invoke-static {v3, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 120
    iget-object v2, p0, Lcom/android/camera/PreviewGestures$1;->this$0:Lcom/android/camera/PreviewGestures;

    invoke-static {v2}, Lcom/android/camera/PreviewGestures;->access$300(Lcom/android/camera/PreviewGestures;)J

    move-result-wide v4

    sub-long v4, v0, v4

    const-wide/16 v6, 0x3e8

    cmp-long v2, v4, v6

    if-lez v2, :cond_1

    .line 121
    iget-object v2, p0, Lcom/android/camera/PreviewGestures$1;->this$0:Lcom/android/camera/PreviewGestures;

    const-wide/16 v4, 0x0

    invoke-static {v2, v4, v5}, Lcom/android/camera/PreviewGestures;->access$302(Lcom/android/camera/PreviewGestures;J)J

    .line 124
    :cond_1
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getPointerCount()I

    move-result v2

    const/4 v4, 0x1

    if-le v2, v4, :cond_2

    .line 125
    iget-object v2, p0, Lcom/android/camera/PreviewGestures$1;->this$0:Lcom/android/camera/PreviewGestures;

    invoke-static {v2, v0, v1}, Lcom/android/camera/PreviewGestures;->access$302(Lcom/android/camera/PreviewGestures;J)J

    .line 127
    :cond_2
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "After onScroll time = "

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, p0, Lcom/android/camera/PreviewGestures$1;->this$0:Lcom/android/camera/PreviewGestures;

    invoke-static {v5}, Lcom/android/camera/PreviewGestures;->access$300(Lcom/android/camera/PreviewGestures;)J

    move-result-wide v8

    sub-long v8, v0, v8

    invoke-virtual {v2, v8, v9}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v5, ", and e2.getPointerCount() = "

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getPointerCount()I

    move-result v5

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v3, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 130
    iget-object v2, p0, Lcom/android/camera/PreviewGestures$1;->this$0:Lcom/android/camera/PreviewGestures;

    invoke-static {v2}, Lcom/android/camera/PreviewGestures;->access$000(Lcom/android/camera/PreviewGestures;)Lcom/android/camera/CameraActivity;

    move-result-object v2

    invoke-virtual {v2}, Lcom/android/camera/CameraActivity;->getCameraUI()Lcom/android/camera/CameraUI;

    move-result-object v2

    invoke-virtual {v2}, Lcom/android/camera/CameraUI;->isControlPanelShow()Z

    move-result v2

    if-nez v2, :cond_3

    invoke-direct {p0, p3, p4, p1}, Lcom/android/camera/PreviewGestures$1;->isUpOrDownSwipe(III)Z

    move-result v2

    if-eqz v2, :cond_3

    if-gez p1, :cond_3

    .line 131
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getPointerCount()I

    move-result p2

    if-ne p2, v4, :cond_3

    iget-object p2, p0, Lcom/android/camera/PreviewGestures$1;->this$0:Lcom/android/camera/PreviewGestures;

    .line 133
    invoke-static {p2}, Lcom/android/camera/PreviewGestures;->access$300(Lcom/android/camera/PreviewGestures;)J

    move-result-wide v2

    sub-long/2addr v0, v2

    cmp-long p2, v0, v6

    if-lez p2, :cond_3

    iget-object p2, p0, Lcom/android/camera/PreviewGestures$1;->this$0:Lcom/android/camera/PreviewGestures;

    .line 135
    invoke-static {p2}, Lcom/android/camera/PreviewGestures;->access$000(Lcom/android/camera/PreviewGestures;)Lcom/android/camera/CameraActivity;

    move-result-object p2

    invoke-virtual {p2}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result p2

    const/16 v0, 0x32

    if-eq p2, v0, :cond_3

    iget-object p2, p0, Lcom/android/camera/PreviewGestures$1;->this$0:Lcom/android/camera/PreviewGestures;

    .line 136
    invoke-static {p2}, Lcom/android/camera/PreviewGestures;->access$000(Lcom/android/camera/PreviewGestures;)Lcom/android/camera/CameraActivity;

    move-result-object p2

    invoke-virtual {p2}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result p2

    const/16 v0, 0x15

    if-eq p2, v0, :cond_3

    iget-object p2, p0, Lcom/android/camera/PreviewGestures$1;->this$0:Lcom/android/camera/PreviewGestures;

    .line 137
    invoke-static {p2}, Lcom/android/camera/PreviewGestures;->access$000(Lcom/android/camera/PreviewGestures;)Lcom/android/camera/CameraActivity;

    move-result-object p2

    invoke-virtual {p2}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result p2

    const/16 v0, 0x23

    if-eq p2, v0, :cond_3

    .line 138
    iget-object p2, p0, Lcom/android/camera/PreviewGestures$1;->this$0:Lcom/android/camera/PreviewGestures;

    invoke-static {p2}, Lcom/android/camera/PreviewGestures;->access$000(Lcom/android/camera/PreviewGestures;)Lcom/android/camera/CameraActivity;

    move-result-object p2

    invoke-virtual {p2}, Lcom/android/camera/CameraActivity;->getCameraUI()Lcom/android/camera/CameraUI;

    move-result-object p2

    invoke-virtual {p2}, Lcom/android/camera/CameraUI;->onSlideViewButtonClick()V

    .line 140
    :cond_3
    iget-object p2, p0, Lcom/android/camera/PreviewGestures$1;->this$0:Lcom/android/camera/PreviewGestures;

    invoke-static {p2}, Lcom/android/camera/PreviewGestures;->access$400(Lcom/android/camera/PreviewGestures;)Z

    move-result p2

    if-nez p2, :cond_e

    iget-object p2, p0, Lcom/android/camera/PreviewGestures$1;->this$0:Lcom/android/camera/PreviewGestures;

    invoke-static {p2}, Lcom/android/camera/PreviewGestures;->access$500(Lcom/android/camera/PreviewGestures;)I

    move-result p2

    const/4 v0, 0x2

    if-ne p2, v0, :cond_4

    goto/16 :goto_2

    .line 141
    :cond_4
    iget-object p2, p0, Lcom/android/camera/PreviewGestures$1;->this$0:Lcom/android/camera/PreviewGestures;

    invoke-static {p2}, Lcom/android/camera/PreviewGestures;->access$200(Lcom/android/camera/PreviewGestures;)Lcom/android/camera/CaptureUI;

    move-result-object p2

    if-eqz p2, :cond_6

    .line 142
    iget-object p2, p0, Lcom/android/camera/PreviewGestures$1;->this$0:Lcom/android/camera/PreviewGestures;

    invoke-static {p2}, Lcom/android/camera/PreviewGestures;->access$200(Lcom/android/camera/PreviewGestures;)Lcom/android/camera/CaptureUI;

    move-result-object p2

    invoke-virtual {p2}, Lcom/android/camera/CaptureUI;->isFocusViewInDraging()Z

    move-result p2

    if-eqz p2, :cond_5

    return p3

    .line 143
    :cond_5
    iget-object p2, p0, Lcom/android/camera/PreviewGestures$1;->this$0:Lcom/android/camera/PreviewGestures;

    invoke-static {p2}, Lcom/android/camera/PreviewGestures;->access$200(Lcom/android/camera/PreviewGestures;)Lcom/android/camera/CaptureUI;

    move-result-object p2

    invoke-virtual {p2}, Lcom/android/camera/CaptureUI;->getOrientation()I

    move-result p2

    goto :goto_0

    :cond_6
    move p2, p3

    .line 146
    :goto_0
    iget-object v0, p0, Lcom/android/camera/PreviewGestures$1;->this$0:Lcom/android/camera/PreviewGestures;

    invoke-static {v0}, Lcom/android/camera/PreviewGestures;->access$600(Lcom/android/camera/PreviewGestures;)Z

    move-result v0

    if-nez v0, :cond_d

    invoke-direct {p0, p2, p4, p1}, Lcom/android/camera/PreviewGestures$1;->isUpOrDownSwipe(III)Z

    move-result p2

    if-eqz p2, :cond_7

    goto/16 :goto_1

    .line 151
    :cond_7
    iget-object p2, p0, Lcom/android/camera/PreviewGestures$1;->this$0:Lcom/android/camera/PreviewGestures;

    invoke-static {p2}, Lcom/android/camera/PreviewGestures;->access$000(Lcom/android/camera/PreviewGestures;)Lcom/android/camera/CameraActivity;

    move-result-object p2

    invoke-virtual {p2}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result p2

    if-eqz p2, :cond_8

    iget-object p2, p0, Lcom/android/camera/PreviewGestures$1;->this$0:Lcom/android/camera/PreviewGestures;

    .line 152
    invoke-static {p2}, Lcom/android/camera/PreviewGestures;->access$000(Lcom/android/camera/PreviewGestures;)Lcom/android/camera/CameraActivity;

    move-result-object p2

    invoke-virtual {p2}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result p2

    const/16 v0, 0x13

    if-eq p2, v0, :cond_8

    iget-object p2, p0, Lcom/android/camera/PreviewGestures$1;->this$0:Lcom/android/camera/PreviewGestures;

    .line 153
    invoke-static {p2}, Lcom/android/camera/PreviewGestures;->access$000(Lcom/android/camera/PreviewGestures;)Lcom/android/camera/CameraActivity;

    move-result-object p2

    invoke-virtual {p2}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result p2

    const/16 v0, 0xe

    if-ne p2, v0, :cond_a

    :cond_8
    iget-object p2, p0, Lcom/android/camera/PreviewGestures$1;->this$0:Lcom/android/camera/PreviewGestures;

    .line 154
    invoke-static {p2}, Lcom/android/camera/PreviewGestures;->access$000(Lcom/android/camera/PreviewGestures;)Lcom/android/camera/CameraActivity;

    move-result-object p2

    invoke-virtual {p2}, Lcom/android/camera/CameraActivity;->getCurrentModule()Lcom/android/camera/CaptureModule;

    move-result-object p2

    invoke-virtual {p2}, Lcom/android/camera/CaptureModule;->getCaptureUI()Lcom/android/camera/CaptureUI;

    move-result-object p2

    invoke-virtual {p2}, Lcom/android/camera/CaptureUI;->isExposeBarVisiable()Z

    move-result p2

    if-eqz p2, :cond_a

    iget-object p2, p0, Lcom/android/camera/PreviewGestures$1;->this$0:Lcom/android/camera/PreviewGestures;

    .line 155
    invoke-static {p2}, Lcom/android/camera/PreviewGestures;->access$000(Lcom/android/camera/PreviewGestures;)Lcom/android/camera/CameraActivity;

    move-result-object p2

    invoke-virtual {p2}, Lcom/android/camera/CameraActivity;->getCurrentModule()Lcom/android/camera/CaptureModule;

    move-result-object p2

    invoke-virtual {p2}, Lcom/android/camera/CaptureModule;->getDisplayOrientation()I

    move-result p2

    const/16 v0, 0x5a

    if-eq p2, v0, :cond_9

    iget-object p2, p0, Lcom/android/camera/PreviewGestures$1;->this$0:Lcom/android/camera/PreviewGestures;

    .line 156
    invoke-static {p2}, Lcom/android/camera/PreviewGestures;->access$000(Lcom/android/camera/PreviewGestures;)Lcom/android/camera/CameraActivity;

    move-result-object p2

    invoke-virtual {p2}, Lcom/android/camera/CameraActivity;->getCurrentModule()Lcom/android/camera/CaptureModule;

    move-result-object p2

    invoke-virtual {p2}, Lcom/android/camera/CaptureModule;->getDisplayOrientation()I

    move-result p2

    const/16 v0, 0x10e

    if-ne p2, v0, :cond_a

    :cond_9
    return p3

    .line 160
    :cond_a
    invoke-direct {p0, p4, p1}, Lcom/android/camera/PreviewGestures$1;->isLeftSwipe(II)Z

    move-result p2

    if-eqz p2, :cond_b

    .line 161
    iget-object p1, p0, Lcom/android/camera/PreviewGestures$1;->this$0:Lcom/android/camera/PreviewGestures;

    invoke-static {p1}, Lcom/android/camera/PreviewGestures;->access$000(Lcom/android/camera/PreviewGestures;)Lcom/android/camera/CameraActivity;

    move-result-object p1

    iget-object p2, p0, Lcom/android/camera/PreviewGestures$1;->this$0:Lcom/android/camera/PreviewGestures;

    invoke-static {p2}, Lcom/android/camera/PreviewGestures;->access$000(Lcom/android/camera/PreviewGestures;)Lcom/android/camera/CameraActivity;

    invoke-virtual {p1, p3}, Lcom/android/camera/CameraActivity;->previewSwipeChangeModule(I)V

    .line 162
    iget-object p0, p0, Lcom/android/camera/PreviewGestures$1;->this$0:Lcom/android/camera/PreviewGestures;

    invoke-static {p0, v4}, Lcom/android/camera/PreviewGestures;->access$702(Lcom/android/camera/PreviewGestures;Z)Z

    return v4

    .line 165
    :cond_b
    invoke-direct {p0, p4, p1}, Lcom/android/camera/PreviewGestures$1;->isRightSwipe(II)Z

    move-result p1

    if-eqz p1, :cond_c

    .line 166
    iget-object p1, p0, Lcom/android/camera/PreviewGestures$1;->this$0:Lcom/android/camera/PreviewGestures;

    invoke-static {p1}, Lcom/android/camera/PreviewGestures;->access$000(Lcom/android/camera/PreviewGestures;)Lcom/android/camera/CameraActivity;

    move-result-object p1

    iget-object p2, p0, Lcom/android/camera/PreviewGestures$1;->this$0:Lcom/android/camera/PreviewGestures;

    invoke-static {p2}, Lcom/android/camera/PreviewGestures;->access$000(Lcom/android/camera/PreviewGestures;)Lcom/android/camera/CameraActivity;

    invoke-virtual {p1, v4}, Lcom/android/camera/CameraActivity;->previewSwipeChangeModule(I)V

    .line 167
    iget-object p0, p0, Lcom/android/camera/PreviewGestures$1;->this$0:Lcom/android/camera/PreviewGestures;

    invoke-static {p0, v4}, Lcom/android/camera/PreviewGestures;->access$702(Lcom/android/camera/PreviewGestures;Z)Z

    return v4

    :cond_c
    return p3

    .line 147
    :cond_d
    :goto_1
    iget-object p0, p0, Lcom/android/camera/PreviewGestures$1;->this$0:Lcom/android/camera/PreviewGestures;

    invoke-static {p0, v4}, Lcom/android/camera/PreviewGestures;->access$602(Lcom/android/camera/PreviewGestures;Z)Z

    return v4

    :cond_e
    :goto_2
    return p3
.end method

.method public onSingleTapUp(Landroid/view/MotionEvent;)Z
    .locals 2

    const-string v0, "CAM_gestures"

    const-string v1, "onSingleTapUp"

    .line 104
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 105
    iget-object v0, p0, Lcom/android/camera/PreviewGestures$1;->this$0:Lcom/android/camera/PreviewGestures;

    invoke-static {v0}, Lcom/android/camera/PreviewGestures;->access$100(Lcom/android/camera/PreviewGestures;)Lcom/android/camera/PreviewGestures$SingleTapListener;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object p0, p0, Lcom/android/camera/PreviewGestures$1;->this$0:Lcom/android/camera/PreviewGestures;

    invoke-static {p0}, Lcom/android/camera/PreviewGestures;->access$100(Lcom/android/camera/PreviewGestures;)Lcom/android/camera/PreviewGestures$SingleTapListener;

    move-result-object p0

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    float-to-int v0, v0

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    float-to-int p1, p1

    const/4 v1, 0x0

    invoke-interface {p0, v1, v0, p1}, Lcom/android/camera/PreviewGestures$SingleTapListener;->onSingleTapUp(Landroid/view/View;II)V

    :cond_0
    const/4 p0, 0x1

    return p0
.end method
