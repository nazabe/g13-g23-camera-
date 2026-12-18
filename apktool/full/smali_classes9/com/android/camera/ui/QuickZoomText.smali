.class public Lcom/android/camera/ui/QuickZoomText;
.super Lcom/android/camera/ui/RotateTextView;
.source "QuickZoomText.java"

# interfaces
.implements Landroid/view/View$OnTouchListener;
.implements Lcom/android/camera/SettingsManager$Listener;
.implements Landroid/view/View$OnClickListener;
.implements Landroid/view/View$OnLongClickListener;


# static fields
.field private static final TAG:Ljava/lang/String; = "CAM_QuickZoomText"


# instance fields
.field private context:Landroid/content/Context;

.field private firstDown:Z

.field private intercepted:Z

.field private mLastClickTime:J


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 2

    .line 50
    invoke-direct {p0, p1}, Lcom/android/camera/ui/RotateTextView;-><init>(Landroid/content/Context;)V

    const/4 v0, 0x0

    .line 45
    iput-boolean v0, p0, Lcom/android/camera/ui/QuickZoomText;->intercepted:Z

    const-wide/16 v0, 0x0

    .line 46
    iput-wide v0, p0, Lcom/android/camera/ui/QuickZoomText;->mLastClickTime:J

    const/4 v0, 0x1

    .line 47
    iput-boolean v0, p0, Lcom/android/camera/ui/QuickZoomText;->firstDown:Z

    .line 52
    iput-object p1, p0, Lcom/android/camera/ui/QuickZoomText;->context:Landroid/content/Context;

    .line 53
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object p1

    invoke-virtual {p1, p0}, Lcom/android/camera/SettingsManager;->registerListener(Lcom/android/camera/SettingsManager$Listener;)V

    .line 54
    invoke-virtual {p0}, Lcom/android/camera/ui/QuickZoomText;->initUI()V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    .line 58
    invoke-direct {p0, p1, p2}, Lcom/android/camera/ui/RotateTextView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/4 p1, 0x0

    .line 45
    iput-boolean p1, p0, Lcom/android/camera/ui/QuickZoomText;->intercepted:Z

    const-wide/16 p1, 0x0

    .line 46
    iput-wide p1, p0, Lcom/android/camera/ui/QuickZoomText;->mLastClickTime:J

    const/4 p1, 0x1

    .line 47
    iput-boolean p1, p0, Lcom/android/camera/ui/QuickZoomText;->firstDown:Z

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    .line 63
    invoke-direct {p0, p1, p2, p3}, Lcom/android/camera/ui/RotateTextView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const/4 p1, 0x0

    .line 45
    iput-boolean p1, p0, Lcom/android/camera/ui/QuickZoomText;->intercepted:Z

    const-wide/16 p1, 0x0

    .line 46
    iput-wide p1, p0, Lcom/android/camera/ui/QuickZoomText;->mLastClickTime:J

    const/4 p1, 0x1

    .line 47
    iput-boolean p1, p0, Lcom/android/camera/ui/QuickZoomText;->firstDown:Z

    return-void
.end method


# virtual methods
.method public initUI()V
    .locals 3

    .line 69
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/SettingsManager;->isSupportZoomModule()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    move v0, v1

    goto :goto_0

    :cond_0
    const/16 v0, 0x8

    :goto_0
    invoke-virtual {p0, v0}, Landroid/widget/TextView;->setVisibility(I)V

    const/16 v0, 0x11

    .line 70
    invoke-virtual {p0, v0}, Landroid/widget/TextView;->setGravity(I)V

    .line 72
    invoke-virtual {p0}, Landroid/widget/TextView;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v2, 0x7f0703ed

    invoke-virtual {v0, v2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v0

    int-to-float v0, v0

    const/4 v2, 0x1

    invoke-virtual {p0, v2, v0}, Landroid/widget/TextView;->setTextSize(IF)V

    const/4 v0, -0x1

    .line 75
    invoke-virtual {p0, v0}, Landroid/widget/TextView;->setTextColor(I)V

    const v0, 0x7f080086

    .line 76
    invoke-virtual {p0, v0}, Landroid/widget/TextView;->setBackgroundResource(I)V

    .line 78
    invoke-virtual {p0, p0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 79
    invoke-virtual {p0, p0}, Landroid/widget/TextView;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    .line 80
    invoke-virtual {p0, p0}, Landroid/widget/TextView;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 81
    invoke-virtual {p0, v1}, Landroid/widget/TextView;->setHapticFeedbackEnabled(Z)V

    return-void
.end method

.method protected onAttachedToWindow()V
    .locals 0

    .line 152
    invoke-super {p0}, Landroid/widget/TextView;->onAttachedToWindow()V

    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .locals 4

    .line 93
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iget-wide v2, p0, Lcom/android/camera/ui/QuickZoomText;->mLastClickTime:J

    sub-long/2addr v0, v2

    invoke-static {v0, v1}, Ljava/lang/Math;->abs(J)J

    move-result-wide v0

    const-wide/16 v2, 0x258

    cmp-long p1, v0, v2

    const/4 v0, 0x0

    if-gez p1, :cond_0

    .line 94
    iget-object p0, p0, Lcom/android/camera/ui/QuickZoomText;->context:Landroid/content/Context;

    check-cast p0, Lcom/android/camera/CameraActivity;

    iput-boolean v0, p0, Lcom/android/camera/CameraActivity;->mSwipIntercept:Z

    return-void

    .line 106
    :cond_0
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object p1

    const-string v1, "pref_camera2_moto_zoom_state_key"

    invoke-virtual {p1, v1}, Lcom/android/camera/SettingsManager;->getValue(Ljava/lang/String;)Ljava/lang/String;

    .line 107
    iget-object p1, p0, Lcom/android/camera/ui/QuickZoomText;->context:Landroid/content/Context;

    check-cast p1, Lcom/android/camera/CameraActivity;

    invoke-virtual {p1}, Lcom/android/camera/CameraActivity;->getCurrentModule()Lcom/android/camera/CaptureModule;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/camera/CaptureModule;->getZoomValue()F

    move-result p1

    const/high16 v1, 0x3f800000    # 1.0f

    cmpl-float p1, p1, v1

    if-nez p1, :cond_1

    .line 109
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object p1

    const-string v1, "pref_camera2_ruler_view_key"

    const-string v2, "on"

    invoke-virtual {p1, v1, v2}, Lcom/android/camera/SettingsManager;->setValue(Ljava/lang/String;Ljava/lang/String;)Z

    .line 110
    iget-object p1, p0, Lcom/android/camera/ui/QuickZoomText;->context:Landroid/content/Context;

    check-cast p1, Lcom/android/camera/CameraActivity;

    invoke-virtual {p1}, Lcom/android/camera/CameraActivity;->getMainHandler()Landroid/os/Handler;

    move-result-object p1

    const/16 v1, 0xcc

    const-wide/16 v2, 0x12c

    invoke-virtual {p1, v1, v2, v3}, Landroid/os/Handler;->sendEmptyMessageDelayed(IJ)Z

    goto :goto_0

    .line 112
    :cond_1
    iget-object p1, p0, Lcom/android/camera/ui/QuickZoomText;->context:Landroid/content/Context;

    check-cast p1, Lcom/android/camera/CameraActivity;

    invoke-virtual {p1}, Lcom/android/camera/CameraActivity;->getCurrentModule()Lcom/android/camera/CaptureModule;

    move-result-object p1

    invoke-virtual {p1, v1}, Lcom/android/camera/CaptureModule;->onZoomChanged(F)V

    .line 113
    iget-object p1, p0, Lcom/android/camera/ui/QuickZoomText;->context:Landroid/content/Context;

    check-cast p1, Lcom/android/camera/CameraActivity;

    invoke-virtual {p1}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object p1

    invoke-virtual {p1, v1}, Lcom/android/camera/CaptureUI;->resetZoomRender(F)V

    .line 115
    :goto_0
    iget-object p1, p0, Lcom/android/camera/ui/QuickZoomText;->context:Landroid/content/Context;

    check-cast p1, Lcom/android/camera/CameraActivity;

    invoke-virtual {p1}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/camera/CaptureUI;->setRulerValue()V

    .line 116
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    iput-wide v1, p0, Lcom/android/camera/ui/QuickZoomText;->mLastClickTime:J

    .line 117
    iget-object p0, p0, Lcom/android/camera/ui/QuickZoomText;->context:Landroid/content/Context;

    check-cast p0, Lcom/android/camera/CameraActivity;

    iput-boolean v0, p0, Lcom/android/camera/CameraActivity;->mSwipIntercept:Z

    return-void
.end method

.method protected onDetachedFromWindow()V
    .locals 1

    .line 158
    invoke-super {p0}, Landroid/widget/TextView;->onDetachedFromWindow()V

    .line 159
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/android/camera/SettingsManager;->unregisterListener(Lcom/android/camera/SettingsManager$Listener;)V

    return-void
.end method

.method public onLongClick(Landroid/view/View;)Z
    .locals 0

    .line 86
    invoke-virtual {p0}, Lcom/android/camera/ui/QuickZoomText;->setTouchControl()V

    const/4 p0, 0x1

    return p0
.end method

.method public onSettingsChanged(Ljava/lang/String;)V
    .locals 1

    const-string v0, "pref_camera2_quick_zoom_key"

    .line 165
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 166
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object p1

    invoke-virtual {p1, v0}, Lcom/android/camera/SettingsManager;->getValue(Ljava/lang/String;)Ljava/lang/String;

    .line 167
    invoke-virtual {p0}, Landroid/widget/TextView;->getContext()Landroid/content/Context;

    move-result-object p1

    check-cast p1, Lcom/android/camera/CameraActivity;

    new-instance v0, Lcom/android/camera/ui/QuickZoomText$1;

    invoke-direct {v0, p0}, Lcom/android/camera/ui/QuickZoomText$1;-><init>(Lcom/android/camera/ui/QuickZoomText;)V

    invoke-virtual {p1, v0}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    :cond_0
    return-void
.end method

.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 3

    .line 124
    iget-object p1, p0, Lcom/android/camera/ui/QuickZoomText;->context:Landroid/content/Context;

    check-cast p1, Lcom/android/camera/CameraActivity;

    invoke-virtual {p1}, Lcom/android/camera/CameraActivity;->isSwitchingMode()Z

    move-result p1

    const/4 v0, 0x1

    if-nez p1, :cond_5

    iget-object p1, p0, Lcom/android/camera/ui/QuickZoomText;->context:Landroid/content/Context;

    check-cast p1, Lcom/android/camera/CameraActivity;

    .line 125
    invoke-virtual {p1}, Lcom/android/camera/CameraActivity;->getCurrentModule()Lcom/android/camera/CaptureModule;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/camera/CaptureModule;->isTakingPicture()Z

    move-result p1

    if-eqz p1, :cond_0

    goto :goto_1

    .line 126
    :cond_0
    iget-object p1, p0, Lcom/android/camera/ui/QuickZoomText;->context:Landroid/content/Context;

    check-cast p1, Lcom/android/camera/CameraActivity;

    iput-boolean v0, p1, Lcom/android/camera/CameraActivity;->mSwipIntercept:Z

    .line 127
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getAction()I

    move-result p1

    const/4 v1, 0x0

    if-eqz p1, :cond_3

    if-eq p1, v0, :cond_2

    const/4 v2, 0x2

    if-eq p1, v2, :cond_1

    goto :goto_0

    .line 137
    :cond_1
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getHistorySize()I

    move-result p1

    .line 138
    iget-boolean v2, p0, Lcom/android/camera/ui/QuickZoomText;->firstDown:Z

    if-eqz v2, :cond_4

    if-lez p1, :cond_4

    .line 139
    invoke-virtual {p0}, Lcom/android/camera/ui/QuickZoomText;->setTouchControl()V

    .line 140
    iput-boolean v0, p0, Lcom/android/camera/ui/QuickZoomText;->intercepted:Z

    .line 141
    iput-boolean v1, p0, Lcom/android/camera/ui/QuickZoomText;->firstDown:Z

    goto :goto_0

    .line 130
    :cond_2
    iput-boolean v0, p0, Lcom/android/camera/ui/QuickZoomText;->firstDown:Z

    .line 131
    iget-object p1, p0, Lcom/android/camera/ui/QuickZoomText;->context:Landroid/content/Context;

    check-cast p1, Lcom/android/camera/CameraActivity;

    invoke-virtual {p1}, Lcom/android/camera/CameraActivity;->getMainHandler()Landroid/os/Handler;

    move-result-object p1

    const/16 v0, 0xcc

    const-wide/16 v1, 0x5dc

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/Handler;->sendEmptyMessageDelayed(IJ)Z

    goto :goto_0

    .line 134
    :cond_3
    iput-boolean v1, p0, Lcom/android/camera/ui/QuickZoomText;->intercepted:Z

    .line 145
    :cond_4
    :goto_0
    iget-object p1, p0, Lcom/android/camera/ui/QuickZoomText;->context:Landroid/content/Context;

    check-cast p1, Lcom/android/camera/CameraActivity;

    invoke-virtual {p1}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object p1

    iget-object p1, p1, Lcom/android/camera/CaptureUI;->mRulerView:Lcom/android/camera/ui/RulerView;

    invoke-virtual {p1, p2}, Lcom/android/camera/ui/RulerView;->onTouchEvent(Landroid/view/MotionEvent;)Z

    .line 146
    iget-boolean p0, p0, Lcom/android/camera/ui/QuickZoomText;->intercepted:Z

    return p0

    :cond_5
    :goto_1
    return v0
.end method

.method public setTouchControl()V
    .locals 3

    .line 176
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v0

    const-string v1, "pref_camera2_quick_zoom_key"

    const-string v2, "off"

    invoke-virtual {v0, v1, v2}, Lcom/android/camera/SettingsManager;->setValue(Ljava/lang/String;Ljava/lang/String;)Z

    .line 177
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v0

    const-string v1, "pref_camera2_ruler_view_key"

    const-string v2, "on"

    invoke-virtual {v0, v1, v2}, Lcom/android/camera/SettingsManager;->setValue(Ljava/lang/String;Ljava/lang/String;)Z

    .line 178
    iget-object p0, p0, Lcom/android/camera/ui/QuickZoomText;->context:Landroid/content/Context;

    check-cast p0, Lcom/android/camera/CameraActivity;

    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/camera/CaptureUI;->setRulerValue()V

    return-void
.end method
