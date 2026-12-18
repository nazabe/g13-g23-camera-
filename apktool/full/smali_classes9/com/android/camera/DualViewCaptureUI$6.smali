.class Lcom/android/camera/DualViewCaptureUI$6;
.super Ljava/lang/Object;
.source "DualViewCaptureUI.java"

# interfaces
.implements Landroid/view/View$OnTouchListener;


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

    .line 419
    iput-object p1, p0, Lcom/android/camera/DualViewCaptureUI$6;->this$0:Lcom/android/camera/DualViewCaptureUI;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 6

    .line 422
    iget-object p1, p0, Lcom/android/camera/DualViewCaptureUI$6;->this$0:Lcom/android/camera/DualViewCaptureUI;

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    invoke-static {p1, v0}, Lcom/android/camera/DualViewCaptureUI;->access$802(Lcom/android/camera/DualViewCaptureUI;F)F

    .line 423
    iget-object p1, p0, Lcom/android/camera/DualViewCaptureUI$6;->this$0:Lcom/android/camera/DualViewCaptureUI;

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getY()F

    move-result v0

    invoke-static {p1, v0}, Lcom/android/camera/DualViewCaptureUI;->access$902(Lcom/android/camera/DualViewCaptureUI;F)F

    .line 424
    iget-object p1, p0, Lcom/android/camera/DualViewCaptureUI$6;->this$0:Lcom/android/camera/DualViewCaptureUI;

    invoke-static {p1}, Lcom/android/camera/DualViewCaptureUI;->access$800(Lcom/android/camera/DualViewCaptureUI;)F

    move-result v0

    invoke-virtual {p1, v0}, Lcom/android/camera/DualViewCaptureUI;->convertToTextureViewX(F)F

    move-result v0

    invoke-static {p1, v0}, Lcom/android/camera/DualViewCaptureUI;->access$1002(Lcom/android/camera/DualViewCaptureUI;F)F

    .line 425
    iget-object p1, p0, Lcom/android/camera/DualViewCaptureUI$6;->this$0:Lcom/android/camera/DualViewCaptureUI;

    invoke-static {p1}, Lcom/android/camera/DualViewCaptureUI;->access$900(Lcom/android/camera/DualViewCaptureUI;)F

    move-result v0

    invoke-virtual {p1, v0}, Lcom/android/camera/DualViewCaptureUI;->convertToTextureViewY(F)F

    move-result v0

    invoke-static {p1, v0}, Lcom/android/camera/DualViewCaptureUI;->access$1102(Lcom/android/camera/DualViewCaptureUI;F)F

    .line 426
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object p1

    const-string v0, "pref_camera2_dualview_pipswap_key"

    invoke-virtual {p1, v0}, Lcom/android/camera/SettingsManager;->getValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 428
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v0

    const-string v1, "pref_camera2_dualview_layoutswap_key"

    invoke-virtual {v0, v1}, Lcom/android/camera/SettingsManager;->getValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 429
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getPointerCount()I

    move-result v1

    const-string v2, "on"

    const/4 v3, 0x1

    if-le v1, v3, :cond_1

    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_0

    const-string p1, "SS"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 430
    :cond_0
    iget-object p0, p0, Lcom/android/camera/DualViewCaptureUI$6;->this$0:Lcom/android/camera/DualViewCaptureUI;

    invoke-static {p0}, Lcom/android/camera/DualViewCaptureUI;->access$1200(Lcom/android/camera/DualViewCaptureUI;)Landroid/view/ScaleGestureDetector;

    move-result-object p0

    invoke-virtual {p0, p2}, Landroid/view/ScaleGestureDetector;->onTouchEvent(Landroid/view/MotionEvent;)Z

    return v3

    .line 432
    :cond_1
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getPointerCount()I

    move-result p1

    if-ne p1, v3, :cond_2

    iget-object p1, p0, Lcom/android/camera/DualViewCaptureUI$6;->this$0:Lcom/android/camera/DualViewCaptureUI;

    invoke-static {p1}, Lcom/android/camera/DualViewCaptureUI;->access$1000(Lcom/android/camera/DualViewCaptureUI;)F

    move-result v0

    iget-object v1, p0, Lcom/android/camera/DualViewCaptureUI$6;->this$0:Lcom/android/camera/DualViewCaptureUI;

    invoke-static {v1}, Lcom/android/camera/DualViewCaptureUI;->access$1100(Lcom/android/camera/DualViewCaptureUI;)F

    move-result v1

    invoke-virtual {p1, v0, v1}, Lcom/android/camera/DualViewCaptureUI;->isTouchingSmallView(FF)Z

    move-result p1

    if-nez p1, :cond_2

    iget-object p1, p0, Lcom/android/camera/DualViewCaptureUI$6;->this$0:Lcom/android/camera/DualViewCaptureUI;

    iget-object p1, p1, Lcom/android/camera/DualViewCaptureUI;->mDualViewPreviewSwapLayout:Landroid/widget/LinearLayout;

    invoke-virtual {p1}, Landroid/widget/LinearLayout;->getVisibility()I

    move-result p1

    if-nez p1, :cond_2

    .line 433
    iget-object p1, p0, Lcom/android/camera/DualViewCaptureUI$6;->this$0:Lcom/android/camera/DualViewCaptureUI;

    invoke-static {p1}, Lcom/android/camera/DualViewCaptureUI;->access$1300(Lcom/android/camera/DualViewCaptureUI;)Landroid/view/GestureDetector;

    move-result-object p1

    invoke-virtual {p1, p2}, Landroid/view/GestureDetector;->onTouchEvent(Landroid/view/MotionEvent;)Z

    .line 436
    :cond_2
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getAction()I

    move-result p1

    if-eqz p1, :cond_8

    const-string v0, "MOTOCAM_DualViewCaptureUI"

    if-eq p1, v3, :cond_6

    const/4 v1, 0x2

    if-eq p1, v1, :cond_3

    goto/16 :goto_0

    .line 447
    :cond_3
    iget-object p1, p0, Lcom/android/camera/DualViewCaptureUI$6;->this$0:Lcom/android/camera/DualViewCaptureUI;

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getX()F

    move-result v1

    invoke-static {p1, v1}, Lcom/android/camera/DualViewCaptureUI;->access$802(Lcom/android/camera/DualViewCaptureUI;F)F

    .line 448
    iget-object p1, p0, Lcom/android/camera/DualViewCaptureUI$6;->this$0:Lcom/android/camera/DualViewCaptureUI;

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getY()F

    move-result p2

    invoke-static {p1, p2}, Lcom/android/camera/DualViewCaptureUI;->access$902(Lcom/android/camera/DualViewCaptureUI;F)F

    .line 449
    iget-object p1, p0, Lcom/android/camera/DualViewCaptureUI$6;->this$0:Lcom/android/camera/DualViewCaptureUI;

    invoke-static {p1}, Lcom/android/camera/DualViewCaptureUI;->access$800(Lcom/android/camera/DualViewCaptureUI;)F

    move-result p2

    invoke-virtual {p1, p2}, Lcom/android/camera/DualViewCaptureUI;->convertToTextureViewX(F)F

    move-result p2

    invoke-static {p1, p2}, Lcom/android/camera/DualViewCaptureUI;->access$1002(Lcom/android/camera/DualViewCaptureUI;F)F

    .line 450
    iget-object p1, p0, Lcom/android/camera/DualViewCaptureUI$6;->this$0:Lcom/android/camera/DualViewCaptureUI;

    invoke-static {p1}, Lcom/android/camera/DualViewCaptureUI;->access$900(Lcom/android/camera/DualViewCaptureUI;)F

    move-result p2

    invoke-virtual {p1, p2}, Lcom/android/camera/DualViewCaptureUI;->convertToTextureViewY(F)F

    move-result p2

    invoke-static {p1, p2}, Lcom/android/camera/DualViewCaptureUI;->access$1102(Lcom/android/camera/DualViewCaptureUI;F)F

    .line 451
    iget-object p1, p0, Lcom/android/camera/DualViewCaptureUI$6;->this$0:Lcom/android/camera/DualViewCaptureUI;

    invoke-static {p1}, Lcom/android/camera/DualViewCaptureUI;->access$1000(Lcom/android/camera/DualViewCaptureUI;)F

    move-result p2

    iget-object v1, p0, Lcom/android/camera/DualViewCaptureUI$6;->this$0:Lcom/android/camera/DualViewCaptureUI;

    invoke-static {v1}, Lcom/android/camera/DualViewCaptureUI;->access$1100(Lcom/android/camera/DualViewCaptureUI;)F

    move-result v1

    invoke-virtual {p1, p2, v1}, Lcom/android/camera/DualViewCaptureUI;->isTouchingSmallView(FF)Z

    move-result p1

    if-nez p1, :cond_4

    const-string p0, "not touching small view, return"

    .line 452
    invoke-static {v0, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_0

    .line 455
    :cond_4
    iget-object p1, p0, Lcom/android/camera/DualViewCaptureUI$6;->this$0:Lcom/android/camera/DualViewCaptureUI;

    iget-object p1, p1, Lcom/android/camera/DualViewCaptureUI;->mDualViewPreviewSwapLayout:Landroid/widget/LinearLayout;

    invoke-virtual {p1}, Landroid/widget/LinearLayout;->getVisibility()I

    move-result p1

    if-nez p1, :cond_5

    .line 456
    iget-object p1, p0, Lcom/android/camera/DualViewCaptureUI$6;->this$0:Lcom/android/camera/DualViewCaptureUI;

    iget-object p1, p1, Lcom/android/camera/DualViewCaptureUI;->mDualViewPreviewSwapLayout:Landroid/widget/LinearLayout;

    const/4 p2, 0x4

    invoke-virtual {p1, p2}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 457
    :cond_5
    iget-object p1, p0, Lcom/android/camera/DualViewCaptureUI$6;->this$0:Lcom/android/camera/DualViewCaptureUI;

    invoke-static {p1}, Lcom/android/camera/DualViewCaptureUI;->access$1500(Lcom/android/camera/DualViewCaptureUI;)F

    move-result p2

    iget-object v0, p0, Lcom/android/camera/DualViewCaptureUI$6;->this$0:Lcom/android/camera/DualViewCaptureUI;

    invoke-static {v0}, Lcom/android/camera/DualViewCaptureUI;->access$800(Lcom/android/camera/DualViewCaptureUI;)F

    move-result v0

    invoke-virtual {p1, p2, v0}, Lcom/android/camera/DualViewCaptureUI;->calculateMoveX(FF)F

    .line 458
    iget-object p1, p0, Lcom/android/camera/DualViewCaptureUI$6;->this$0:Lcom/android/camera/DualViewCaptureUI;

    invoke-static {p1}, Lcom/android/camera/DualViewCaptureUI;->access$1600(Lcom/android/camera/DualViewCaptureUI;)F

    move-result p2

    iget-object v0, p0, Lcom/android/camera/DualViewCaptureUI$6;->this$0:Lcom/android/camera/DualViewCaptureUI;

    invoke-static {v0}, Lcom/android/camera/DualViewCaptureUI;->access$900(Lcom/android/camera/DualViewCaptureUI;)F

    move-result v0

    invoke-virtual {p1, p2, v0}, Lcom/android/camera/DualViewCaptureUI;->calculateMoveY(FF)F

    .line 460
    iget-object p1, p0, Lcom/android/camera/DualViewCaptureUI$6;->this$0:Lcom/android/camera/DualViewCaptureUI;

    invoke-static {p1}, Lcom/android/camera/DualViewCaptureUI;->access$100(Lcom/android/camera/DualViewCaptureUI;)Lcom/android/camera/DualViewCaptureModuleProxy;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/camera/DualViewCaptureModuleProxy;->getGLRenderer()Lcom/android/camera/GLUtils/GLRenderer;

    move-result-object p1

    if-eqz p1, :cond_9

    .line 461
    iget-object p1, p0, Lcom/android/camera/DualViewCaptureUI$6;->this$0:Lcom/android/camera/DualViewCaptureUI;

    invoke-static {p1}, Lcom/android/camera/DualViewCaptureUI;->access$100(Lcom/android/camera/DualViewCaptureUI;)Lcom/android/camera/DualViewCaptureModuleProxy;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/camera/DualViewCaptureModuleProxy;->getGLRenderer()Lcom/android/camera/GLUtils/GLRenderer;

    move-result-object p1

    iget-object p2, p0, Lcom/android/camera/DualViewCaptureUI$6;->this$0:Lcom/android/camera/DualViewCaptureUI;

    invoke-static {p2}, Lcom/android/camera/DualViewCaptureUI;->access$300(Lcom/android/camera/DualViewCaptureUI;)F

    move-result p2

    iget-object v0, p0, Lcom/android/camera/DualViewCaptureUI$6;->this$0:Lcom/android/camera/DualViewCaptureUI;

    invoke-static {v0}, Lcom/android/camera/DualViewCaptureUI;->access$400(Lcom/android/camera/DualViewCaptureUI;)F

    move-result v0

    iget-object v1, p0, Lcom/android/camera/DualViewCaptureUI$6;->this$0:Lcom/android/camera/DualViewCaptureUI;

    invoke-static {v1}, Lcom/android/camera/DualViewCaptureUI;->access$500(Lcom/android/camera/DualViewCaptureUI;)F

    move-result v1

    iget-object p0, p0, Lcom/android/camera/DualViewCaptureUI$6;->this$0:Lcom/android/camera/DualViewCaptureUI;

    invoke-static {p0}, Lcom/android/camera/DualViewCaptureUI;->access$600(Lcom/android/camera/DualViewCaptureUI;)F

    move-result p0

    invoke-virtual {p1, p2, v0, v1, p0}, Lcom/android/camera/GLUtils/GLRenderer;->onTextureViewTouch(FFFF)V

    goto/16 :goto_0

    .line 465
    :cond_6
    iget-object p1, p0, Lcom/android/camera/DualViewCaptureUI$6;->this$0:Lcom/android/camera/DualViewCaptureUI;

    iget-object p1, p1, Lcom/android/camera/DualViewCaptureUI;->mDualViewPreviewSwapLayout:Landroid/widget/LinearLayout;

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 466
    iget-object p1, p0, Lcom/android/camera/DualViewCaptureUI$6;->this$0:Lcom/android/camera/DualViewCaptureUI;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    invoke-static {p1, v4, v5}, Lcom/android/camera/DualViewCaptureUI;->access$2102(Lcom/android/camera/DualViewCaptureUI;J)J

    .line 467
    iget-object p1, p0, Lcom/android/camera/DualViewCaptureUI$6;->this$0:Lcom/android/camera/DualViewCaptureUI;

    invoke-static {p1}, Lcom/android/camera/DualViewCaptureUI;->access$2100(Lcom/android/camera/DualViewCaptureUI;)J

    move-result-wide p1

    iget-object v1, p0, Lcom/android/camera/DualViewCaptureUI$6;->this$0:Lcom/android/camera/DualViewCaptureUI;

    invoke-static {v1}, Lcom/android/camera/DualViewCaptureUI;->access$1400(Lcom/android/camera/DualViewCaptureUI;)J

    move-result-wide v4

    sub-long/2addr p1, v4

    const-wide/16 v4, 0xfa

    cmp-long p1, p1, v4

    if-gez p1, :cond_7

    .line 468
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object p1

    const-string p2, "pref_camera2_screen_capture_key"

    invoke-virtual {p1, p2}, Lcom/android/camera/SettingsManager;->getValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_7

    const-string p1, "[DualView] onClick"

    .line 469
    invoke-static {v0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 470
    iget-object p1, p0, Lcom/android/camera/DualViewCaptureUI$6;->this$0:Lcom/android/camera/DualViewCaptureUI;

    invoke-static {p1}, Lcom/android/camera/DualViewCaptureUI;->access$100(Lcom/android/camera/DualViewCaptureUI;)Lcom/android/camera/DualViewCaptureModuleProxy;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/camera/DualViewCaptureModuleProxy;->onShutterButtonClick()V

    .line 473
    :cond_7
    iget-object p1, p0, Lcom/android/camera/DualViewCaptureUI$6;->this$0:Lcom/android/camera/DualViewCaptureUI;

    invoke-static {p1}, Lcom/android/camera/DualViewCaptureUI;->access$300(Lcom/android/camera/DualViewCaptureUI;)F

    move-result p2

    iget-object v0, p0, Lcom/android/camera/DualViewCaptureUI$6;->this$0:Lcom/android/camera/DualViewCaptureUI;

    invoke-static {v0}, Lcom/android/camera/DualViewCaptureUI;->access$400(Lcom/android/camera/DualViewCaptureUI;)F

    move-result v0

    iget-object v1, p0, Lcom/android/camera/DualViewCaptureUI$6;->this$0:Lcom/android/camera/DualViewCaptureUI;

    invoke-static {v1}, Lcom/android/camera/DualViewCaptureUI;->access$500(Lcom/android/camera/DualViewCaptureUI;)F

    move-result v1

    iget-object p0, p0, Lcom/android/camera/DualViewCaptureUI$6;->this$0:Lcom/android/camera/DualViewCaptureUI;

    invoke-static {p0}, Lcom/android/camera/DualViewCaptureUI;->access$600(Lcom/android/camera/DualViewCaptureUI;)F

    move-result p0

    invoke-static {p1, p2, v0, v1, p0}, Lcom/android/camera/DualViewCaptureUI;->access$200(Lcom/android/camera/DualViewCaptureUI;FFFF)V

    goto :goto_0

    .line 438
    :cond_8
    iget-object p1, p0, Lcom/android/camera/DualViewCaptureUI$6;->this$0:Lcom/android/camera/DualViewCaptureUI;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    invoke-static {p1, v0, v1}, Lcom/android/camera/DualViewCaptureUI;->access$1402(Lcom/android/camera/DualViewCaptureUI;J)J

    .line 439
    iget-object p1, p0, Lcom/android/camera/DualViewCaptureUI$6;->this$0:Lcom/android/camera/DualViewCaptureUI;

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    invoke-static {p1, v0}, Lcom/android/camera/DualViewCaptureUI;->access$1502(Lcom/android/camera/DualViewCaptureUI;F)F

    .line 440
    iget-object p1, p0, Lcom/android/camera/DualViewCaptureUI$6;->this$0:Lcom/android/camera/DualViewCaptureUI;

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getY()F

    move-result p2

    invoke-static {p1, p2}, Lcom/android/camera/DualViewCaptureUI;->access$1602(Lcom/android/camera/DualViewCaptureUI;F)F

    .line 441
    iget-object p1, p0, Lcom/android/camera/DualViewCaptureUI$6;->this$0:Lcom/android/camera/DualViewCaptureUI;

    invoke-static {p1}, Lcom/android/camera/DualViewCaptureUI;->access$300(Lcom/android/camera/DualViewCaptureUI;)F

    move-result p2

    invoke-static {p1, p2}, Lcom/android/camera/DualViewCaptureUI;->access$1702(Lcom/android/camera/DualViewCaptureUI;F)F

    .line 442
    iget-object p1, p0, Lcom/android/camera/DualViewCaptureUI$6;->this$0:Lcom/android/camera/DualViewCaptureUI;

    invoke-static {p1}, Lcom/android/camera/DualViewCaptureUI;->access$400(Lcom/android/camera/DualViewCaptureUI;)F

    move-result p2

    invoke-static {p1, p2}, Lcom/android/camera/DualViewCaptureUI;->access$1802(Lcom/android/camera/DualViewCaptureUI;F)F

    .line 443
    iget-object p1, p0, Lcom/android/camera/DualViewCaptureUI$6;->this$0:Lcom/android/camera/DualViewCaptureUI;

    invoke-static {p1}, Lcom/android/camera/DualViewCaptureUI;->access$500(Lcom/android/camera/DualViewCaptureUI;)F

    move-result p2

    invoke-static {p1, p2}, Lcom/android/camera/DualViewCaptureUI;->access$1902(Lcom/android/camera/DualViewCaptureUI;F)F

    .line 444
    iget-object p0, p0, Lcom/android/camera/DualViewCaptureUI$6;->this$0:Lcom/android/camera/DualViewCaptureUI;

    invoke-static {p0}, Lcom/android/camera/DualViewCaptureUI;->access$600(Lcom/android/camera/DualViewCaptureUI;)F

    move-result p1

    invoke-static {p0, p1}, Lcom/android/camera/DualViewCaptureUI;->access$2002(Lcom/android/camera/DualViewCaptureUI;F)F

    :cond_9
    :goto_0
    return v3
.end method
