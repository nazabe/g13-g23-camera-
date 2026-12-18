.class public Lcom/android/camera/ui/RulerView;
.super Landroid/view/View;
.source "RulerView.java"

# interfaces
.implements Lcom/android/camera/SettingsManager$Listener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/camera/ui/RulerView$MainHandler;
    }
.end annotation


# static fields
.field private static final MSG_HIDE_SCALEVIEW:I = 0x0

.field private static final SCALEVIEW_VISIBLE_TIME:I = 0x5dc


# instance fields
.field public context:Landroid/content/Context;

.field private criticalValue:F

.field private criticalValue1:F

.field private criticalValue2:F

.field private lowbatteryPerValue:F

.field private lowbatteryPerValue1:F

.field private lowbatterycriticalValue:F

.field private mHandler:Landroid/os/Handler;

.field private mHeight:I

.field private mIsHighConfigDevice:Z

.field private mLastX:I

.field private mLineHeight:F

.field private mLinePaint:Landroid/graphics/Paint;

.field private mLineSpaceWidth:F

.field private mLineWidth:F

.field private mListener:Lcom/android/camera/ui/OnValueChangeListener;

.field private mMaxOffset:I

.field private mMaxValue:F

.field private mMinValue:F

.field private mMinVelocity:I

.field private mMove:I

.field private mNightPerValue:F

.field private mNightPerValue1:F

.field private mNightPerValue2:F

.field private mNightPerValue3:F

.field private mNightPerValue4:F

.field private mOffset:F

.field private mPerValue:F

.field private mPerValue1:F

.field private mPerValue2:F

.field private mPerValue3:F

.field private mPointPaint:Landroid/graphics/Paint;

.field private mPointerHeight:F

.field private mPointerPaint:Landroid/graphics/Paint;

.field private mPointerWidth:F

.field private mScroller:Landroid/widget/Scroller;

.field private mSelectorValue:F

.field private mTextPaint:Landroid/graphics/Paint;

.field private mTotalLine:I

.field private mVelocityTracker:Landroid/view/VelocityTracker;

.field private mWidth:I

.field private manulwidePerValue:F

.field private manulwidecriticalValue:F

.field private mslowPerValue:F

.field private mslowPerValue1:F

.field private mslowPerValue2:F

.field private mslowPerValue3:F

.field private nightcriticalValue:F

.field private nightcriticalValue1:F

.field private nightcriticalValue2:F

.field private nightcriticalValue3:F

.field private slowcriticalValue:F

.field private slowcriticalValue1:F

.field private slowcriticalValue2:F


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    const/4 v0, 0x0

    .line 99
    invoke-direct {p0, p1, v0}, Lcom/android/camera/ui/RulerView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 100
    iput-object p1, p0, Lcom/android/camera/ui/RulerView;->context:Landroid/content/Context;

    .line 101
    invoke-virtual {p0, p1}, Lcom/android/camera/ui/RulerView;->init(Landroid/content/Context;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    const/4 v0, 0x0

    .line 106
    invoke-direct {p0, p1, p2, v0}, Lcom/android/camera/ui/RulerView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 4

    .line 110
    invoke-direct {p0, p1, p2, p3}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const/high16 p1, 0x42480000    # 50.0f

    .line 43
    iput p1, p0, Lcom/android/camera/ui/RulerView;->mSelectorValue:F

    const/high16 p1, 0x42c80000    # 100.0f

    .line 44
    iput p1, p0, Lcom/android/camera/ui/RulerView;->mMaxValue:F

    const/4 p1, 0x0

    .line 45
    iput p1, p0, Lcom/android/camera/ui/RulerView;->mMinValue:F

    const p1, 0x3d4ccccd    # 0.05f

    .line 47
    iput p1, p0, Lcom/android/camera/ui/RulerView;->mPerValue:F

    const p2, 0x3e4ccccd    # 0.2f

    .line 48
    iput p2, p0, Lcom/android/camera/ui/RulerView;->mPerValue1:F

    const/high16 p3, 0x3f000000    # 0.5f

    .line 49
    iput p3, p0, Lcom/android/camera/ui/RulerView;->mPerValue2:F

    const/high16 v0, 0x3f800000    # 1.0f

    .line 50
    iput v0, p0, Lcom/android/camera/ui/RulerView;->mPerValue3:F

    .line 51
    iput v0, p0, Lcom/android/camera/ui/RulerView;->criticalValue:F

    const/high16 v0, 0x40000000    # 2.0f

    .line 52
    iput v0, p0, Lcom/android/camera/ui/RulerView;->criticalValue1:F

    const/high16 v0, 0x40a00000    # 5.0f

    .line 53
    iput v0, p0, Lcom/android/camera/ui/RulerView;->criticalValue2:F

    const v0, 0x3dcccccd    # 0.1f

    .line 56
    iput v0, p0, Lcom/android/camera/ui/RulerView;->mslowPerValue:F

    const v1, 0x3c23d70a    # 0.01f

    .line 57
    iput v1, p0, Lcom/android/camera/ui/RulerView;->mslowPerValue1:F

    const v2, 0x3ccccccd    # 0.025f

    .line 58
    iput v2, p0, Lcom/android/camera/ui/RulerView;->mslowPerValue2:F

    .line 59
    iput v0, p0, Lcom/android/camera/ui/RulerView;->mslowPerValue3:F

    const v2, 0x3f8ccccd    # 1.1f

    .line 60
    iput v2, p0, Lcom/android/camera/ui/RulerView;->slowcriticalValue:F

    const/high16 v3, 0x3fa00000    # 1.25f

    .line 61
    iput v3, p0, Lcom/android/camera/ui/RulerView;->slowcriticalValue1:F

    const v3, 0x3fe66666    # 1.8f

    .line 62
    iput v3, p0, Lcom/android/camera/ui/RulerView;->slowcriticalValue2:F

    .line 65
    iput v0, p0, Lcom/android/camera/ui/RulerView;->mNightPerValue:F

    .line 66
    iput p2, p0, Lcom/android/camera/ui/RulerView;->mNightPerValue1:F

    .line 67
    iput v0, p0, Lcom/android/camera/ui/RulerView;->mNightPerValue2:F

    .line 68
    iput p2, p0, Lcom/android/camera/ui/RulerView;->mNightPerValue3:F

    .line 69
    iput p3, p0, Lcom/android/camera/ui/RulerView;->mNightPerValue4:F

    .line 70
    iput v2, p0, Lcom/android/camera/ui/RulerView;->nightcriticalValue:F

    const p2, 0x40133333    # 2.3f

    .line 71
    iput p2, p0, Lcom/android/camera/ui/RulerView;->nightcriticalValue1:F

    const/high16 p2, 0x40800000    # 4.0f

    .line 72
    iput p2, p0, Lcom/android/camera/ui/RulerView;->nightcriticalValue2:F

    const/high16 p2, 0x40c00000    # 6.0f

    .line 73
    iput p2, p0, Lcom/android/camera/ui/RulerView;->nightcriticalValue3:F

    .line 76
    iput v0, p0, Lcom/android/camera/ui/RulerView;->lowbatteryPerValue:F

    .line 77
    iput p1, p0, Lcom/android/camera/ui/RulerView;->lowbatteryPerValue1:F

    const/high16 p1, 0x40400000    # 3.0f

    .line 78
    iput p1, p0, Lcom/android/camera/ui/RulerView;->lowbatterycriticalValue:F

    .line 81
    iput v1, p0, Lcom/android/camera/ui/RulerView;->manulwidePerValue:F

    const p1, 0x3f666666    # 0.9f

    .line 82
    iput p1, p0, Lcom/android/camera/ui/RulerView;->manulwidecriticalValue:F

    .line 132
    new-instance p1, Lcom/android/camera/ui/RulerView$MainHandler;

    invoke-direct {p1, p0}, Lcom/android/camera/ui/RulerView$MainHandler;-><init>(Lcom/android/camera/ui/RulerView;)V

    iput-object p1, p0, Lcom/android/camera/ui/RulerView;->mHandler:Landroid/os/Handler;

    return-void
.end method

.method private changeMoveAndValue()V
    .locals 6

    .line 665
    iget v0, p0, Lcom/android/camera/ui/RulerView;->mOffset:F

    iget v1, p0, Lcom/android/camera/ui/RulerView;->mMove:I

    int-to-float v1, v1

    sub-float/2addr v0, v1

    iput v0, p0, Lcom/android/camera/ui/RulerView;->mOffset:F

    .line 666
    iget v1, p0, Lcom/android/camera/ui/RulerView;->mMaxOffset:I

    int-to-float v2, v1

    cmpg-float v2, v0, v2

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-gtz v2, :cond_0

    int-to-float v0, v1

    .line 667
    iput v0, p0, Lcom/android/camera/ui/RulerView;->mOffset:F

    .line 668
    iput v4, p0, Lcom/android/camera/ui/RulerView;->mMove:I

    .line 669
    iget-object v0, p0, Lcom/android/camera/ui/RulerView;->mScroller:Landroid/widget/Scroller;

    invoke-virtual {v0, v3}, Landroid/widget/Scroller;->forceFinished(Z)V

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    cmpl-float v0, v0, v1

    if-ltz v0, :cond_1

    .line 671
    iput v1, p0, Lcom/android/camera/ui/RulerView;->mOffset:F

    .line 672
    iput v4, p0, Lcom/android/camera/ui/RulerView;->mMove:I

    .line 673
    iget-object v0, p0, Lcom/android/camera/ui/RulerView;->mScroller:Landroid/widget/Scroller;

    invoke-virtual {v0, v3}, Landroid/widget/Scroller;->forceFinished(Z)V

    .line 675
    :cond_1
    :goto_0
    iget v0, p0, Lcom/android/camera/ui/RulerView;->mMinValue:F

    iget v1, p0, Lcom/android/camera/ui/RulerView;->mOffset:F

    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v1

    iget v2, p0, Lcom/android/camera/ui/RulerView;->mLineSpaceWidth:F

    div-float/2addr v1, v2

    iget v2, p0, Lcom/android/camera/ui/RulerView;->mPerValue:F

    mul-float/2addr v1, v2

    add-float/2addr v0, v1

    iput v0, p0, Lcom/android/camera/ui/RulerView;->mSelectorValue:F

    .line 676
    iget v1, p0, Lcom/android/camera/ui/RulerView;->criticalValue:F

    cmpl-float v0, v0, v1

    if-lez v0, :cond_2

    .line 677
    iget v0, p0, Lcom/android/camera/ui/RulerView;->mOffset:F

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    iget v2, p0, Lcom/android/camera/ui/RulerView;->mLineSpaceWidth:F

    div-float/2addr v0, v2

    iget v2, p0, Lcom/android/camera/ui/RulerView;->criticalValue:F

    iget v3, p0, Lcom/android/camera/ui/RulerView;->mMinValue:F

    sub-float/2addr v2, v3

    iget v3, p0, Lcom/android/camera/ui/RulerView;->mPerValue:F

    div-float/2addr v2, v3

    sub-float/2addr v0, v2

    iget v2, p0, Lcom/android/camera/ui/RulerView;->mPerValue1:F

    mul-float/2addr v0, v2

    add-float/2addr v1, v0

    iput v1, p0, Lcom/android/camera/ui/RulerView;->mSelectorValue:F

    .line 680
    :cond_2
    iget v0, p0, Lcom/android/camera/ui/RulerView;->mSelectorValue:F

    iget v1, p0, Lcom/android/camera/ui/RulerView;->criticalValue1:F

    cmpl-float v0, v0, v1

    if-lez v0, :cond_3

    .line 681
    iget v0, p0, Lcom/android/camera/ui/RulerView;->mOffset:F

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    iget v2, p0, Lcom/android/camera/ui/RulerView;->mLineSpaceWidth:F

    div-float/2addr v0, v2

    iget v2, p0, Lcom/android/camera/ui/RulerView;->criticalValue:F

    iget v3, p0, Lcom/android/camera/ui/RulerView;->mMinValue:F

    sub-float v3, v2, v3

    iget v4, p0, Lcom/android/camera/ui/RulerView;->mPerValue:F

    div-float/2addr v3, v4

    sub-float/2addr v0, v3

    iget v3, p0, Lcom/android/camera/ui/RulerView;->criticalValue1:F

    sub-float/2addr v3, v2

    iget v2, p0, Lcom/android/camera/ui/RulerView;->mPerValue1:F

    div-float/2addr v3, v2

    sub-float/2addr v0, v3

    iget v2, p0, Lcom/android/camera/ui/RulerView;->mPerValue2:F

    mul-float/2addr v0, v2

    add-float/2addr v1, v0

    iput v1, p0, Lcom/android/camera/ui/RulerView;->mSelectorValue:F

    .line 685
    :cond_3
    iget v0, p0, Lcom/android/camera/ui/RulerView;->mSelectorValue:F

    iget v1, p0, Lcom/android/camera/ui/RulerView;->criticalValue2:F

    cmpl-float v0, v0, v1

    if-lez v0, :cond_4

    .line 686
    iget v0, p0, Lcom/android/camera/ui/RulerView;->mOffset:F

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    iget v2, p0, Lcom/android/camera/ui/RulerView;->mLineSpaceWidth:F

    div-float/2addr v0, v2

    iget v2, p0, Lcom/android/camera/ui/RulerView;->criticalValue:F

    iget v3, p0, Lcom/android/camera/ui/RulerView;->mMinValue:F

    sub-float v3, v2, v3

    iget v4, p0, Lcom/android/camera/ui/RulerView;->mPerValue:F

    div-float/2addr v3, v4

    sub-float/2addr v0, v3

    iget v3, p0, Lcom/android/camera/ui/RulerView;->criticalValue1:F

    sub-float v2, v3, v2

    iget v4, p0, Lcom/android/camera/ui/RulerView;->mPerValue1:F

    div-float/2addr v2, v4

    sub-float/2addr v0, v2

    iget v2, p0, Lcom/android/camera/ui/RulerView;->criticalValue2:F

    sub-float/2addr v2, v3

    iget v3, p0, Lcom/android/camera/ui/RulerView;->mPerValue2:F

    div-float/2addr v2, v3

    sub-float/2addr v0, v2

    iget v2, p0, Lcom/android/camera/ui/RulerView;->mPerValue3:F

    mul-float/2addr v0, v2

    add-float/2addr v1, v0

    iput v1, p0, Lcom/android/camera/ui/RulerView;->mSelectorValue:F

    .line 691
    :cond_4
    iget-object v0, p0, Lcom/android/camera/ui/RulerView;->context:Landroid/content/Context;

    check-cast v0, Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->isLowBatteryStatus()Z

    move-result v0

    if-eqz v0, :cond_5

    .line 692
    iget v0, p0, Lcom/android/camera/ui/RulerView;->mMinValue:F

    iget v1, p0, Lcom/android/camera/ui/RulerView;->mOffset:F

    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v1

    iget v2, p0, Lcom/android/camera/ui/RulerView;->mLineSpaceWidth:F

    div-float/2addr v1, v2

    iget v2, p0, Lcom/android/camera/ui/RulerView;->mPerValue:F

    mul-float/2addr v1, v2

    add-float/2addr v0, v1

    iput v0, p0, Lcom/android/camera/ui/RulerView;->mSelectorValue:F

    .line 693
    iget v1, p0, Lcom/android/camera/ui/RulerView;->criticalValue:F

    cmpl-float v0, v0, v1

    if-lez v0, :cond_5

    .line 694
    iget v0, p0, Lcom/android/camera/ui/RulerView;->mOffset:F

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    iget v2, p0, Lcom/android/camera/ui/RulerView;->mLineSpaceWidth:F

    div-float/2addr v0, v2

    iget v2, p0, Lcom/android/camera/ui/RulerView;->criticalValue:F

    iget v3, p0, Lcom/android/camera/ui/RulerView;->mMinValue:F

    sub-float/2addr v2, v3

    iget v3, p0, Lcom/android/camera/ui/RulerView;->mPerValue:F

    div-float/2addr v2, v3

    sub-float/2addr v0, v2

    iget v2, p0, Lcom/android/camera/ui/RulerView;->mPerValue1:F

    mul-float/2addr v0, v2

    add-float/2addr v1, v0

    iput v1, p0, Lcom/android/camera/ui/RulerView;->mSelectorValue:F

    .line 699
    :cond_5
    iget-object v0, p0, Lcom/android/camera/ui/RulerView;->context:Landroid/content/Context;

    check-cast v0, Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result v0

    const/16 v1, 0xb

    const/16 v2, 0x8

    if-eq v0, v1, :cond_7

    iget-object v0, p0, Lcom/android/camera/ui/RulerView;->context:Landroid/content/Context;

    check-cast v0, Lcom/android/camera/CameraActivity;

    .line 700
    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result v0

    const/16 v1, 0xe

    if-eq v0, v1, :cond_7

    iget-object v0, p0, Lcom/android/camera/ui/RulerView;->context:Landroid/content/Context;

    check-cast v0, Lcom/android/camera/CameraActivity;

    .line 701
    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result v0

    const/16 v1, 0x15

    if-eq v0, v1, :cond_7

    iget-object v0, p0, Lcom/android/camera/ui/RulerView;->context:Landroid/content/Context;

    check-cast v0, Lcom/android/camera/CameraActivity;

    .line 702
    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result v0

    const/16 v1, 0x23

    if-eq v0, v1, :cond_7

    iget-boolean v0, p0, Lcom/android/camera/ui/RulerView;->mIsHighConfigDevice:Z

    if-eqz v0, :cond_7

    iget-object v0, p0, Lcom/android/camera/ui/RulerView;->context:Landroid/content/Context;

    check-cast v0, Lcom/android/camera/CameraActivity;

    .line 704
    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCurrentModule()Lcom/android/camera/CaptureModule;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/CaptureModule;->isRecordingVideo()Z

    move-result v0

    if-eqz v0, :cond_6

    iget-object v0, p0, Lcom/android/camera/ui/RulerView;->context:Landroid/content/Context;

    check-cast v0, Lcom/android/camera/CameraActivity;

    .line 705
    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCurrentModule()Lcom/android/camera/CaptureModule;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/CaptureModule;->getCameraId()I

    move-result v0

    invoke-static {}, Lcom/android/camera/util/CameraUtil;->getMainCameraId()I

    move-result v1

    if-eq v0, v1, :cond_7

    :cond_6
    iget-object v0, p0, Lcom/android/camera/ui/RulerView;->context:Landroid/content/Context;

    check-cast v0, Lcom/android/camera/CameraActivity;

    .line 706
    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result v0

    if-ne v0, v2, :cond_c

    iget-object v0, p0, Lcom/android/camera/ui/RulerView;->context:Landroid/content/Context;

    check-cast v0, Lcom/android/camera/CameraActivity;

    .line 707
    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCurrentModule()Lcom/android/camera/CaptureModule;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/CaptureModule;->getCameraId()I

    move-result v0

    if-nez v0, :cond_c

    .line 709
    :cond_7
    iget v0, p0, Lcom/android/camera/ui/RulerView;->mMinValue:F

    iget v1, p0, Lcom/android/camera/ui/RulerView;->mOffset:F

    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v1

    iget v3, p0, Lcom/android/camera/ui/RulerView;->mLineSpaceWidth:F

    div-float/2addr v1, v3

    iget v3, p0, Lcom/android/camera/ui/RulerView;->mNightPerValue:F

    mul-float/2addr v1, v3

    add-float/2addr v0, v1

    iput v0, p0, Lcom/android/camera/ui/RulerView;->mSelectorValue:F

    .line 710
    iget v1, p0, Lcom/android/camera/ui/RulerView;->nightcriticalValue:F

    cmpl-float v0, v0, v1

    if-lez v0, :cond_8

    .line 711
    iget v0, p0, Lcom/android/camera/ui/RulerView;->mOffset:F

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    iget v3, p0, Lcom/android/camera/ui/RulerView;->mLineSpaceWidth:F

    div-float/2addr v0, v3

    iget v3, p0, Lcom/android/camera/ui/RulerView;->nightcriticalValue:F

    iget v4, p0, Lcom/android/camera/ui/RulerView;->mMinValue:F

    sub-float/2addr v3, v4

    iget v4, p0, Lcom/android/camera/ui/RulerView;->mNightPerValue:F

    div-float/2addr v3, v4

    sub-float/2addr v0, v3

    iget v3, p0, Lcom/android/camera/ui/RulerView;->mNightPerValue1:F

    mul-float/2addr v0, v3

    add-float/2addr v1, v0

    iput v1, p0, Lcom/android/camera/ui/RulerView;->mSelectorValue:F

    .line 714
    :cond_8
    iget v0, p0, Lcom/android/camera/ui/RulerView;->mSelectorValue:F

    iget v1, p0, Lcom/android/camera/ui/RulerView;->nightcriticalValue1:F

    cmpl-float v0, v0, v1

    if-lez v0, :cond_9

    .line 715
    iget v0, p0, Lcom/android/camera/ui/RulerView;->mOffset:F

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    iget v3, p0, Lcom/android/camera/ui/RulerView;->mLineSpaceWidth:F

    div-float/2addr v0, v3

    iget v3, p0, Lcom/android/camera/ui/RulerView;->nightcriticalValue:F

    iget v4, p0, Lcom/android/camera/ui/RulerView;->mMinValue:F

    sub-float v4, v3, v4

    iget v5, p0, Lcom/android/camera/ui/RulerView;->mNightPerValue:F

    div-float/2addr v4, v5

    sub-float/2addr v0, v4

    iget v4, p0, Lcom/android/camera/ui/RulerView;->nightcriticalValue1:F

    sub-float/2addr v4, v3

    iget v3, p0, Lcom/android/camera/ui/RulerView;->mNightPerValue1:F

    div-float/2addr v4, v3

    sub-float/2addr v0, v4

    iget v3, p0, Lcom/android/camera/ui/RulerView;->mNightPerValue2:F

    mul-float/2addr v0, v3

    add-float/2addr v1, v0

    iput v1, p0, Lcom/android/camera/ui/RulerView;->mSelectorValue:F

    .line 719
    :cond_9
    iget v0, p0, Lcom/android/camera/ui/RulerView;->mSelectorValue:F

    iget v1, p0, Lcom/android/camera/ui/RulerView;->nightcriticalValue2:F

    cmpl-float v0, v0, v1

    if-lez v0, :cond_a

    .line 720
    iget v0, p0, Lcom/android/camera/ui/RulerView;->mOffset:F

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    iget v3, p0, Lcom/android/camera/ui/RulerView;->mLineSpaceWidth:F

    div-float/2addr v0, v3

    iget v3, p0, Lcom/android/camera/ui/RulerView;->nightcriticalValue:F

    iget v4, p0, Lcom/android/camera/ui/RulerView;->mMinValue:F

    sub-float v4, v3, v4

    iget v5, p0, Lcom/android/camera/ui/RulerView;->mNightPerValue:F

    div-float/2addr v4, v5

    sub-float/2addr v0, v4

    iget v4, p0, Lcom/android/camera/ui/RulerView;->nightcriticalValue1:F

    sub-float v3, v4, v3

    iget v5, p0, Lcom/android/camera/ui/RulerView;->mNightPerValue1:F

    div-float/2addr v3, v5

    sub-float/2addr v0, v3

    iget v3, p0, Lcom/android/camera/ui/RulerView;->nightcriticalValue2:F

    sub-float/2addr v3, v4

    iget v4, p0, Lcom/android/camera/ui/RulerView;->mNightPerValue2:F

    div-float/2addr v3, v4

    sub-float/2addr v0, v3

    iget v3, p0, Lcom/android/camera/ui/RulerView;->mNightPerValue3:F

    mul-float/2addr v0, v3

    add-float/2addr v1, v0

    iput v1, p0, Lcom/android/camera/ui/RulerView;->mSelectorValue:F

    .line 725
    :cond_a
    iget v0, p0, Lcom/android/camera/ui/RulerView;->mSelectorValue:F

    iget v1, p0, Lcom/android/camera/ui/RulerView;->nightcriticalValue3:F

    cmpl-float v0, v0, v1

    if-lez v0, :cond_b

    .line 726
    iget v0, p0, Lcom/android/camera/ui/RulerView;->mOffset:F

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    iget v3, p0, Lcom/android/camera/ui/RulerView;->mLineSpaceWidth:F

    div-float/2addr v0, v3

    iget v3, p0, Lcom/android/camera/ui/RulerView;->nightcriticalValue:F

    iget v4, p0, Lcom/android/camera/ui/RulerView;->mMinValue:F

    sub-float v4, v3, v4

    iget v5, p0, Lcom/android/camera/ui/RulerView;->mNightPerValue:F

    div-float/2addr v4, v5

    sub-float/2addr v0, v4

    iget v4, p0, Lcom/android/camera/ui/RulerView;->nightcriticalValue1:F

    sub-float v3, v4, v3

    iget v5, p0, Lcom/android/camera/ui/RulerView;->mNightPerValue1:F

    div-float/2addr v3, v5

    sub-float/2addr v0, v3

    iget v3, p0, Lcom/android/camera/ui/RulerView;->nightcriticalValue2:F

    sub-float v4, v3, v4

    iget v5, p0, Lcom/android/camera/ui/RulerView;->mNightPerValue2:F

    div-float/2addr v4, v5

    sub-float/2addr v0, v4

    iget v4, p0, Lcom/android/camera/ui/RulerView;->nightcriticalValue3:F

    sub-float/2addr v4, v3

    iget v3, p0, Lcom/android/camera/ui/RulerView;->mNightPerValue3:F

    div-float/2addr v4, v3

    sub-float/2addr v0, v4

    iget v3, p0, Lcom/android/camera/ui/RulerView;->mNightPerValue4:F

    mul-float/2addr v0, v3

    add-float/2addr v1, v0

    iput v1, p0, Lcom/android/camera/ui/RulerView;->mSelectorValue:F

    .line 732
    :cond_b
    iget-object v0, p0, Lcom/android/camera/ui/RulerView;->context:Landroid/content/Context;

    check-cast v0, Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->isLowBatteryStatus()Z

    move-result v0

    if-eqz v0, :cond_c

    .line 733
    iget v0, p0, Lcom/android/camera/ui/RulerView;->mMinValue:F

    iget v1, p0, Lcom/android/camera/ui/RulerView;->mOffset:F

    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v1

    iget v3, p0, Lcom/android/camera/ui/RulerView;->mLineSpaceWidth:F

    div-float/2addr v1, v3

    iget v3, p0, Lcom/android/camera/ui/RulerView;->lowbatteryPerValue:F

    mul-float/2addr v1, v3

    add-float/2addr v0, v1

    iput v0, p0, Lcom/android/camera/ui/RulerView;->mSelectorValue:F

    .line 734
    iget v1, p0, Lcom/android/camera/ui/RulerView;->lowbatterycriticalValue:F

    cmpl-float v0, v0, v1

    if-lez v0, :cond_c

    .line 735
    iget v0, p0, Lcom/android/camera/ui/RulerView;->mOffset:F

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    iget v3, p0, Lcom/android/camera/ui/RulerView;->mLineSpaceWidth:F

    div-float/2addr v0, v3

    iget v3, p0, Lcom/android/camera/ui/RulerView;->lowbatterycriticalValue:F

    iget v4, p0, Lcom/android/camera/ui/RulerView;->mMinValue:F

    sub-float/2addr v3, v4

    iget v4, p0, Lcom/android/camera/ui/RulerView;->lowbatteryPerValue:F

    div-float/2addr v3, v4

    sub-float/2addr v0, v3

    iget v3, p0, Lcom/android/camera/ui/RulerView;->lowbatteryPerValue1:F

    mul-float/2addr v0, v3

    add-float/2addr v1, v0

    iput v1, p0, Lcom/android/camera/ui/RulerView;->mSelectorValue:F

    .line 740
    :cond_c
    iget-object v0, p0, Lcom/android/camera/ui/RulerView;->context:Landroid/content/Context;

    check-cast v0, Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result v0

    const/4 v1, 0x2

    if-ne v0, v2, :cond_d

    iget-object v0, p0, Lcom/android/camera/ui/RulerView;->context:Landroid/content/Context;

    check-cast v0, Lcom/android/camera/CameraActivity;

    .line 741
    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCurrentModule()Lcom/android/camera/CaptureModule;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/CaptureModule;->getCameraId()I

    move-result v0

    if-eq v0, v1, :cond_e

    :cond_d
    iget-object v0, p0, Lcom/android/camera/ui/RulerView;->context:Landroid/content/Context;

    check-cast v0, Lcom/android/camera/CameraActivity;

    .line 742
    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCurrentModule()Lcom/android/camera/CaptureModule;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/CaptureModule;->isRecordingVideo()Z

    move-result v0

    if-eqz v0, :cond_f

    iget-object v0, p0, Lcom/android/camera/ui/RulerView;->context:Landroid/content/Context;

    check-cast v0, Lcom/android/camera/CameraActivity;

    .line 743
    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCurrentModule()Lcom/android/camera/CaptureModule;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/CaptureModule;->getCameraId()I

    move-result v0

    if-ne v0, v1, :cond_f

    .line 744
    :cond_e
    iget v0, p0, Lcom/android/camera/ui/RulerView;->mMinValue:F

    iget v1, p0, Lcom/android/camera/ui/RulerView;->mOffset:F

    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v1

    iget v2, p0, Lcom/android/camera/ui/RulerView;->mLineSpaceWidth:F

    div-float/2addr v1, v2

    iget v2, p0, Lcom/android/camera/ui/RulerView;->manulwidePerValue:F

    mul-float/2addr v1, v2

    add-float/2addr v0, v1

    iput v0, p0, Lcom/android/camera/ui/RulerView;->mSelectorValue:F

    .line 746
    :cond_f
    iget-object v0, p0, Lcom/android/camera/ui/RulerView;->context:Landroid/content/Context;

    check-cast v0, Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result v0

    const/16 v1, 0x20

    if-ne v0, v1, :cond_12

    .line 747
    iget v0, p0, Lcom/android/camera/ui/RulerView;->mMinValue:F

    iget v1, p0, Lcom/android/camera/ui/RulerView;->mOffset:F

    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v1

    iget v2, p0, Lcom/android/camera/ui/RulerView;->mLineSpaceWidth:F

    div-float/2addr v1, v2

    iget v2, p0, Lcom/android/camera/ui/RulerView;->mslowPerValue:F

    mul-float/2addr v1, v2

    add-float/2addr v0, v1

    iput v0, p0, Lcom/android/camera/ui/RulerView;->mSelectorValue:F

    .line 748
    iget v1, p0, Lcom/android/camera/ui/RulerView;->slowcriticalValue:F

    cmpl-float v0, v0, v1

    if-lez v0, :cond_10

    .line 749
    iget v0, p0, Lcom/android/camera/ui/RulerView;->mOffset:F

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    iget v2, p0, Lcom/android/camera/ui/RulerView;->mLineSpaceWidth:F

    div-float/2addr v0, v2

    iget v2, p0, Lcom/android/camera/ui/RulerView;->slowcriticalValue:F

    iget v3, p0, Lcom/android/camera/ui/RulerView;->mMinValue:F

    sub-float/2addr v2, v3

    iget v3, p0, Lcom/android/camera/ui/RulerView;->mslowPerValue:F

    div-float/2addr v2, v3

    sub-float/2addr v0, v2

    iget v2, p0, Lcom/android/camera/ui/RulerView;->mslowPerValue1:F

    mul-float/2addr v0, v2

    add-float/2addr v1, v0

    iput v1, p0, Lcom/android/camera/ui/RulerView;->mSelectorValue:F

    .line 752
    :cond_10
    iget v0, p0, Lcom/android/camera/ui/RulerView;->mSelectorValue:F

    iget v1, p0, Lcom/android/camera/ui/RulerView;->slowcriticalValue1:F

    cmpl-float v0, v0, v1

    if-lez v0, :cond_11

    .line 753
    iget v0, p0, Lcom/android/camera/ui/RulerView;->mOffset:F

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    iget v2, p0, Lcom/android/camera/ui/RulerView;->mLineSpaceWidth:F

    div-float/2addr v0, v2

    iget v2, p0, Lcom/android/camera/ui/RulerView;->slowcriticalValue:F

    iget v3, p0, Lcom/android/camera/ui/RulerView;->mMinValue:F

    sub-float v3, v2, v3

    iget v4, p0, Lcom/android/camera/ui/RulerView;->mslowPerValue:F

    div-float/2addr v3, v4

    sub-float/2addr v0, v3

    iget v3, p0, Lcom/android/camera/ui/RulerView;->slowcriticalValue1:F

    sub-float/2addr v3, v2

    iget v2, p0, Lcom/android/camera/ui/RulerView;->mslowPerValue1:F

    div-float/2addr v3, v2

    sub-float/2addr v0, v3

    iget v2, p0, Lcom/android/camera/ui/RulerView;->mslowPerValue2:F

    mul-float/2addr v0, v2

    add-float/2addr v1, v0

    iput v1, p0, Lcom/android/camera/ui/RulerView;->mSelectorValue:F

    .line 757
    :cond_11
    iget v0, p0, Lcom/android/camera/ui/RulerView;->mSelectorValue:F

    iget v1, p0, Lcom/android/camera/ui/RulerView;->slowcriticalValue2:F

    cmpl-float v0, v0, v1

    if-lez v0, :cond_12

    .line 758
    iget v0, p0, Lcom/android/camera/ui/RulerView;->mOffset:F

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    iget v2, p0, Lcom/android/camera/ui/RulerView;->mLineSpaceWidth:F

    div-float/2addr v0, v2

    iget v2, p0, Lcom/android/camera/ui/RulerView;->slowcriticalValue:F

    iget v3, p0, Lcom/android/camera/ui/RulerView;->mMinValue:F

    sub-float v3, v2, v3

    iget v4, p0, Lcom/android/camera/ui/RulerView;->mslowPerValue:F

    div-float/2addr v3, v4

    sub-float/2addr v0, v3

    iget v3, p0, Lcom/android/camera/ui/RulerView;->slowcriticalValue1:F

    sub-float v2, v3, v2

    iget v4, p0, Lcom/android/camera/ui/RulerView;->mslowPerValue1:F

    div-float/2addr v2, v4

    sub-float/2addr v0, v2

    iget v2, p0, Lcom/android/camera/ui/RulerView;->slowcriticalValue2:F

    sub-float/2addr v2, v3

    iget v3, p0, Lcom/android/camera/ui/RulerView;->mslowPerValue2:F

    div-float/2addr v2, v3

    sub-float/2addr v0, v2

    iget v2, p0, Lcom/android/camera/ui/RulerView;->mslowPerValue3:F

    mul-float/2addr v0, v2

    add-float/2addr v1, v0

    iput v1, p0, Lcom/android/camera/ui/RulerView;->mSelectorValue:F

    .line 764
    :cond_12
    invoke-direct {p0}, Lcom/android/camera/ui/RulerView;->notifyValueChange()V

    .line 765
    invoke-virtual {p0}, Landroid/view/View;->postInvalidate()V

    return-void
.end method

.method private countMoveEnd()V
    .locals 14

    .line 504
    iget v0, p0, Lcom/android/camera/ui/RulerView;->mOffset:F

    iget v1, p0, Lcom/android/camera/ui/RulerView;->mMove:I

    int-to-float v1, v1

    sub-float/2addr v0, v1

    iput v0, p0, Lcom/android/camera/ui/RulerView;->mOffset:F

    .line 505
    iget v1, p0, Lcom/android/camera/ui/RulerView;->mMaxOffset:I

    int-to-float v2, v1

    cmpg-float v2, v0, v2

    if-gtz v2, :cond_0

    int-to-float v0, v1

    .line 506
    iput v0, p0, Lcom/android/camera/ui/RulerView;->mOffset:F

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    cmpl-float v0, v0, v1

    if-ltz v0, :cond_1

    .line 508
    iput v1, p0, Lcom/android/camera/ui/RulerView;->mOffset:F

    :cond_1
    :goto_0
    const/4 v0, 0x0

    .line 511
    iput v0, p0, Lcom/android/camera/ui/RulerView;->mLastX:I

    .line 512
    iput v0, p0, Lcom/android/camera/ui/RulerView;->mMove:I

    .line 514
    iget v0, p0, Lcom/android/camera/ui/RulerView;->mMinValue:F

    iget v1, p0, Lcom/android/camera/ui/RulerView;->mOffset:F

    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v1

    iget v2, p0, Lcom/android/camera/ui/RulerView;->mLineSpaceWidth:F

    div-float/2addr v1, v2

    iget v3, p0, Lcom/android/camera/ui/RulerView;->mPerValue:F

    mul-float/2addr v1, v3

    add-float/2addr v0, v1

    iput v0, p0, Lcom/android/camera/ui/RulerView;->mSelectorValue:F

    .line 515
    iget v1, p0, Lcom/android/camera/ui/RulerView;->mMinValue:F

    sub-float/2addr v1, v0

    div-float/2addr v1, v3

    mul-float/2addr v1, v2

    iput v1, p0, Lcom/android/camera/ui/RulerView;->mOffset:F

    .line 517
    iget v2, p0, Lcom/android/camera/ui/RulerView;->criticalValue:F

    cmpl-float v0, v0, v2

    if-lez v0, :cond_2

    .line 518
    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v0

    iget v1, p0, Lcom/android/camera/ui/RulerView;->mLineSpaceWidth:F

    div-float/2addr v0, v1

    iget v3, p0, Lcom/android/camera/ui/RulerView;->criticalValue:F

    iget v4, p0, Lcom/android/camera/ui/RulerView;->mMinValue:F

    sub-float v5, v3, v4

    iget v6, p0, Lcom/android/camera/ui/RulerView;->mPerValue:F

    div-float/2addr v5, v6

    sub-float/2addr v0, v5

    iget v5, p0, Lcom/android/camera/ui/RulerView;->mPerValue1:F

    mul-float/2addr v0, v5

    add-float/2addr v2, v0

    iput v2, p0, Lcom/android/camera/ui/RulerView;->mSelectorValue:F

    sub-float/2addr v4, v3

    div-float/2addr v4, v6

    mul-float/2addr v4, v1

    sub-float/2addr v3, v2

    div-float/2addr v3, v5

    mul-float/2addr v3, v1

    add-float/2addr v4, v3

    .line 520
    iput v4, p0, Lcom/android/camera/ui/RulerView;->mOffset:F

    .line 523
    :cond_2
    iget v0, p0, Lcom/android/camera/ui/RulerView;->mSelectorValue:F

    iget v1, p0, Lcom/android/camera/ui/RulerView;->criticalValue1:F

    cmpl-float v0, v0, v1

    if-lez v0, :cond_3

    .line 524
    iget v0, p0, Lcom/android/camera/ui/RulerView;->mOffset:F

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    iget v2, p0, Lcom/android/camera/ui/RulerView;->mLineSpaceWidth:F

    div-float/2addr v0, v2

    iget v3, p0, Lcom/android/camera/ui/RulerView;->criticalValue:F

    iget v4, p0, Lcom/android/camera/ui/RulerView;->mMinValue:F

    sub-float v5, v3, v4

    iget v6, p0, Lcom/android/camera/ui/RulerView;->mPerValue:F

    div-float/2addr v5, v6

    sub-float/2addr v0, v5

    iget v5, p0, Lcom/android/camera/ui/RulerView;->criticalValue1:F

    sub-float v7, v5, v3

    iget v8, p0, Lcom/android/camera/ui/RulerView;->mPerValue1:F

    div-float/2addr v7, v8

    sub-float/2addr v0, v7

    iget v7, p0, Lcom/android/camera/ui/RulerView;->mPerValue2:F

    mul-float/2addr v0, v7

    add-float/2addr v1, v0

    iput v1, p0, Lcom/android/camera/ui/RulerView;->mSelectorValue:F

    sub-float/2addr v4, v3

    div-float/2addr v4, v6

    mul-float/2addr v4, v2

    sub-float/2addr v3, v5

    div-float/2addr v3, v8

    mul-float/2addr v3, v2

    add-float/2addr v4, v3

    sub-float/2addr v5, v1

    div-float/2addr v5, v7

    mul-float/2addr v5, v2

    add-float/2addr v4, v5

    .line 528
    iput v4, p0, Lcom/android/camera/ui/RulerView;->mOffset:F

    .line 532
    :cond_3
    iget v0, p0, Lcom/android/camera/ui/RulerView;->mSelectorValue:F

    iget v1, p0, Lcom/android/camera/ui/RulerView;->criticalValue2:F

    cmpl-float v0, v0, v1

    if-lez v0, :cond_4

    .line 533
    iget v0, p0, Lcom/android/camera/ui/RulerView;->mOffset:F

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    iget v2, p0, Lcom/android/camera/ui/RulerView;->mLineSpaceWidth:F

    div-float/2addr v0, v2

    iget v3, p0, Lcom/android/camera/ui/RulerView;->criticalValue:F

    iget v4, p0, Lcom/android/camera/ui/RulerView;->mMinValue:F

    sub-float v5, v3, v4

    iget v6, p0, Lcom/android/camera/ui/RulerView;->mPerValue:F

    div-float/2addr v5, v6

    sub-float/2addr v0, v5

    iget v5, p0, Lcom/android/camera/ui/RulerView;->criticalValue1:F

    sub-float v7, v5, v3

    iget v8, p0, Lcom/android/camera/ui/RulerView;->mPerValue1:F

    div-float/2addr v7, v8

    sub-float/2addr v0, v7

    iget v7, p0, Lcom/android/camera/ui/RulerView;->criticalValue2:F

    sub-float v9, v7, v5

    iget v10, p0, Lcom/android/camera/ui/RulerView;->mPerValue2:F

    div-float/2addr v9, v10

    sub-float/2addr v0, v9

    iget v9, p0, Lcom/android/camera/ui/RulerView;->mPerValue3:F

    mul-float/2addr v0, v9

    add-float/2addr v1, v0

    iput v1, p0, Lcom/android/camera/ui/RulerView;->mSelectorValue:F

    sub-float/2addr v4, v3

    div-float/2addr v4, v6

    mul-float/2addr v4, v2

    sub-float/2addr v3, v5

    div-float/2addr v3, v8

    mul-float/2addr v3, v2

    add-float/2addr v4, v3

    sub-float/2addr v5, v7

    div-float/2addr v5, v10

    mul-float/2addr v5, v2

    add-float/2addr v4, v5

    sub-float/2addr v7, v1

    div-float/2addr v7, v9

    mul-float/2addr v7, v2

    add-float/2addr v4, v7

    .line 537
    iput v4, p0, Lcom/android/camera/ui/RulerView;->mOffset:F

    .line 542
    :cond_4
    iget-object v0, p0, Lcom/android/camera/ui/RulerView;->context:Landroid/content/Context;

    check-cast v0, Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->isLowBatteryStatus()Z

    move-result v0

    if-eqz v0, :cond_5

    .line 543
    iget v0, p0, Lcom/android/camera/ui/RulerView;->mMinValue:F

    iget v1, p0, Lcom/android/camera/ui/RulerView;->mOffset:F

    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v1

    iget v2, p0, Lcom/android/camera/ui/RulerView;->mLineSpaceWidth:F

    div-float/2addr v1, v2

    iget v3, p0, Lcom/android/camera/ui/RulerView;->mPerValue:F

    mul-float/2addr v1, v3

    add-float/2addr v0, v1

    iput v0, p0, Lcom/android/camera/ui/RulerView;->mSelectorValue:F

    .line 544
    iget v1, p0, Lcom/android/camera/ui/RulerView;->mMinValue:F

    sub-float/2addr v1, v0

    div-float/2addr v1, v3

    mul-float/2addr v1, v2

    iput v1, p0, Lcom/android/camera/ui/RulerView;->mOffset:F

    .line 546
    iget v2, p0, Lcom/android/camera/ui/RulerView;->criticalValue:F

    cmpl-float v0, v0, v2

    if-lez v0, :cond_5

    .line 547
    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v0

    iget v1, p0, Lcom/android/camera/ui/RulerView;->mLineSpaceWidth:F

    div-float/2addr v0, v1

    iget v3, p0, Lcom/android/camera/ui/RulerView;->criticalValue:F

    iget v4, p0, Lcom/android/camera/ui/RulerView;->mMinValue:F

    sub-float v5, v3, v4

    iget v6, p0, Lcom/android/camera/ui/RulerView;->mPerValue:F

    div-float/2addr v5, v6

    sub-float/2addr v0, v5

    iget v5, p0, Lcom/android/camera/ui/RulerView;->mPerValue1:F

    mul-float/2addr v0, v5

    add-float/2addr v2, v0

    iput v2, p0, Lcom/android/camera/ui/RulerView;->mSelectorValue:F

    sub-float/2addr v4, v3

    div-float/2addr v4, v6

    mul-float/2addr v4, v1

    sub-float/2addr v3, v2

    div-float/2addr v3, v5

    mul-float/2addr v3, v1

    add-float/2addr v4, v3

    .line 550
    iput v4, p0, Lcom/android/camera/ui/RulerView;->mOffset:F

    .line 555
    :cond_5
    iget-object v0, p0, Lcom/android/camera/ui/RulerView;->context:Landroid/content/Context;

    check-cast v0, Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result v0

    const/16 v1, 0xb

    const/16 v2, 0x8

    if-eq v0, v1, :cond_7

    iget-object v0, p0, Lcom/android/camera/ui/RulerView;->context:Landroid/content/Context;

    check-cast v0, Lcom/android/camera/CameraActivity;

    .line 556
    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result v0

    const/16 v1, 0xe

    if-eq v0, v1, :cond_7

    iget-object v0, p0, Lcom/android/camera/ui/RulerView;->context:Landroid/content/Context;

    check-cast v0, Lcom/android/camera/CameraActivity;

    .line 557
    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result v0

    const/16 v1, 0x15

    if-eq v0, v1, :cond_7

    iget-object v0, p0, Lcom/android/camera/ui/RulerView;->context:Landroid/content/Context;

    check-cast v0, Lcom/android/camera/CameraActivity;

    .line 558
    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result v0

    const/16 v1, 0x23

    if-eq v0, v1, :cond_7

    iget-boolean v0, p0, Lcom/android/camera/ui/RulerView;->mIsHighConfigDevice:Z

    if-eqz v0, :cond_7

    iget-object v0, p0, Lcom/android/camera/ui/RulerView;->context:Landroid/content/Context;

    check-cast v0, Lcom/android/camera/CameraActivity;

    .line 560
    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCurrentModule()Lcom/android/camera/CaptureModule;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/CaptureModule;->isRecordingVideo()Z

    move-result v0

    if-eqz v0, :cond_6

    iget-object v0, p0, Lcom/android/camera/ui/RulerView;->context:Landroid/content/Context;

    check-cast v0, Lcom/android/camera/CameraActivity;

    .line 561
    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCurrentModule()Lcom/android/camera/CaptureModule;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/CaptureModule;->getCameraId()I

    move-result v0

    if-eqz v0, :cond_7

    :cond_6
    iget-object v0, p0, Lcom/android/camera/ui/RulerView;->context:Landroid/content/Context;

    check-cast v0, Lcom/android/camera/CameraActivity;

    .line 562
    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result v0

    if-ne v0, v2, :cond_c

    iget-object v0, p0, Lcom/android/camera/ui/RulerView;->context:Landroid/content/Context;

    check-cast v0, Lcom/android/camera/CameraActivity;

    .line 563
    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCurrentModule()Lcom/android/camera/CaptureModule;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/CaptureModule;->getCameraId()I

    move-result v0

    if-nez v0, :cond_c

    .line 565
    :cond_7
    iget v0, p0, Lcom/android/camera/ui/RulerView;->mMinValue:F

    iget v1, p0, Lcom/android/camera/ui/RulerView;->mOffset:F

    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v1

    iget v3, p0, Lcom/android/camera/ui/RulerView;->mLineSpaceWidth:F

    div-float/2addr v1, v3

    iget v4, p0, Lcom/android/camera/ui/RulerView;->mNightPerValue:F

    mul-float/2addr v1, v4

    add-float/2addr v0, v1

    iput v0, p0, Lcom/android/camera/ui/RulerView;->mSelectorValue:F

    .line 566
    iget v1, p0, Lcom/android/camera/ui/RulerView;->mMinValue:F

    sub-float/2addr v1, v0

    div-float/2addr v1, v4

    mul-float/2addr v1, v3

    iput v1, p0, Lcom/android/camera/ui/RulerView;->mOffset:F

    .line 568
    iget v3, p0, Lcom/android/camera/ui/RulerView;->nightcriticalValue:F

    cmpl-float v0, v0, v3

    if-lez v0, :cond_8

    .line 569
    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v0

    iget v1, p0, Lcom/android/camera/ui/RulerView;->mLineSpaceWidth:F

    div-float/2addr v0, v1

    iget v4, p0, Lcom/android/camera/ui/RulerView;->nightcriticalValue:F

    iget v5, p0, Lcom/android/camera/ui/RulerView;->mMinValue:F

    sub-float v6, v4, v5

    iget v7, p0, Lcom/android/camera/ui/RulerView;->mNightPerValue:F

    div-float/2addr v6, v7

    sub-float/2addr v0, v6

    iget v6, p0, Lcom/android/camera/ui/RulerView;->mNightPerValue1:F

    mul-float/2addr v0, v6

    add-float/2addr v3, v0

    iput v3, p0, Lcom/android/camera/ui/RulerView;->mSelectorValue:F

    sub-float/2addr v5, v4

    div-float/2addr v5, v7

    mul-float/2addr v5, v1

    sub-float/2addr v4, v3

    div-float/2addr v4, v6

    mul-float/2addr v4, v1

    add-float/2addr v5, v4

    .line 572
    iput v5, p0, Lcom/android/camera/ui/RulerView;->mOffset:F

    .line 575
    :cond_8
    iget v0, p0, Lcom/android/camera/ui/RulerView;->mSelectorValue:F

    iget v1, p0, Lcom/android/camera/ui/RulerView;->nightcriticalValue1:F

    cmpl-float v0, v0, v1

    if-lez v0, :cond_9

    .line 576
    iget v0, p0, Lcom/android/camera/ui/RulerView;->mOffset:F

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    iget v3, p0, Lcom/android/camera/ui/RulerView;->mLineSpaceWidth:F

    div-float/2addr v0, v3

    iget v4, p0, Lcom/android/camera/ui/RulerView;->nightcriticalValue:F

    iget v5, p0, Lcom/android/camera/ui/RulerView;->mMinValue:F

    sub-float v6, v4, v5

    iget v7, p0, Lcom/android/camera/ui/RulerView;->mNightPerValue:F

    div-float/2addr v6, v7

    sub-float/2addr v0, v6

    iget v6, p0, Lcom/android/camera/ui/RulerView;->nightcriticalValue1:F

    sub-float v8, v6, v4

    iget v9, p0, Lcom/android/camera/ui/RulerView;->mNightPerValue1:F

    div-float/2addr v8, v9

    sub-float/2addr v0, v8

    iget v8, p0, Lcom/android/camera/ui/RulerView;->mNightPerValue2:F

    mul-float/2addr v0, v8

    add-float/2addr v1, v0

    iput v1, p0, Lcom/android/camera/ui/RulerView;->mSelectorValue:F

    sub-float/2addr v5, v4

    div-float/2addr v5, v7

    mul-float/2addr v5, v3

    sub-float/2addr v4, v6

    div-float/2addr v4, v9

    mul-float/2addr v4, v3

    add-float/2addr v5, v4

    sub-float/2addr v6, v1

    div-float/2addr v6, v8

    mul-float/2addr v6, v3

    add-float/2addr v5, v6

    .line 580
    iput v5, p0, Lcom/android/camera/ui/RulerView;->mOffset:F

    .line 584
    :cond_9
    iget v0, p0, Lcom/android/camera/ui/RulerView;->mSelectorValue:F

    iget v1, p0, Lcom/android/camera/ui/RulerView;->nightcriticalValue2:F

    cmpl-float v0, v0, v1

    if-lez v0, :cond_a

    .line 585
    iget v0, p0, Lcom/android/camera/ui/RulerView;->mOffset:F

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    iget v3, p0, Lcom/android/camera/ui/RulerView;->mLineSpaceWidth:F

    div-float/2addr v0, v3

    iget v4, p0, Lcom/android/camera/ui/RulerView;->nightcriticalValue:F

    iget v5, p0, Lcom/android/camera/ui/RulerView;->mMinValue:F

    sub-float v6, v4, v5

    iget v7, p0, Lcom/android/camera/ui/RulerView;->mNightPerValue:F

    div-float/2addr v6, v7

    sub-float/2addr v0, v6

    iget v6, p0, Lcom/android/camera/ui/RulerView;->nightcriticalValue1:F

    sub-float v8, v6, v4

    iget v9, p0, Lcom/android/camera/ui/RulerView;->mNightPerValue1:F

    div-float/2addr v8, v9

    sub-float/2addr v0, v8

    iget v8, p0, Lcom/android/camera/ui/RulerView;->nightcriticalValue2:F

    sub-float v10, v8, v6

    iget v11, p0, Lcom/android/camera/ui/RulerView;->mNightPerValue2:F

    div-float/2addr v10, v11

    sub-float/2addr v0, v10

    iget v10, p0, Lcom/android/camera/ui/RulerView;->mNightPerValue3:F

    mul-float/2addr v0, v10

    add-float/2addr v1, v0

    iput v1, p0, Lcom/android/camera/ui/RulerView;->mSelectorValue:F

    sub-float/2addr v5, v4

    div-float/2addr v5, v7

    mul-float/2addr v5, v3

    sub-float/2addr v4, v6

    div-float/2addr v4, v9

    mul-float/2addr v4, v3

    add-float/2addr v5, v4

    sub-float/2addr v6, v8

    div-float/2addr v6, v11

    mul-float/2addr v6, v3

    add-float/2addr v5, v6

    sub-float/2addr v8, v1

    div-float/2addr v8, v10

    mul-float/2addr v8, v3

    add-float/2addr v5, v8

    .line 590
    iput v5, p0, Lcom/android/camera/ui/RulerView;->mOffset:F

    .line 595
    :cond_a
    iget v0, p0, Lcom/android/camera/ui/RulerView;->mSelectorValue:F

    iget v1, p0, Lcom/android/camera/ui/RulerView;->nightcriticalValue3:F

    cmpl-float v0, v0, v1

    if-lez v0, :cond_b

    .line 596
    iget v0, p0, Lcom/android/camera/ui/RulerView;->mOffset:F

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    iget v3, p0, Lcom/android/camera/ui/RulerView;->mLineSpaceWidth:F

    div-float/2addr v0, v3

    iget v4, p0, Lcom/android/camera/ui/RulerView;->nightcriticalValue:F

    iget v5, p0, Lcom/android/camera/ui/RulerView;->mMinValue:F

    sub-float v6, v4, v5

    iget v7, p0, Lcom/android/camera/ui/RulerView;->mNightPerValue:F

    div-float/2addr v6, v7

    sub-float/2addr v0, v6

    iget v6, p0, Lcom/android/camera/ui/RulerView;->nightcriticalValue1:F

    sub-float v8, v6, v4

    iget v9, p0, Lcom/android/camera/ui/RulerView;->mNightPerValue1:F

    div-float/2addr v8, v9

    sub-float/2addr v0, v8

    iget v8, p0, Lcom/android/camera/ui/RulerView;->nightcriticalValue2:F

    sub-float v10, v8, v6

    iget v11, p0, Lcom/android/camera/ui/RulerView;->mNightPerValue2:F

    div-float/2addr v10, v11

    sub-float/2addr v0, v10

    iget v10, p0, Lcom/android/camera/ui/RulerView;->nightcriticalValue3:F

    sub-float v12, v10, v8

    iget v13, p0, Lcom/android/camera/ui/RulerView;->mNightPerValue3:F

    div-float/2addr v12, v13

    sub-float/2addr v0, v12

    iget v12, p0, Lcom/android/camera/ui/RulerView;->mNightPerValue4:F

    mul-float/2addr v0, v12

    add-float/2addr v1, v0

    iput v1, p0, Lcom/android/camera/ui/RulerView;->mSelectorValue:F

    sub-float/2addr v5, v4

    div-float/2addr v5, v7

    mul-float/2addr v5, v3

    sub-float/2addr v4, v6

    div-float/2addr v4, v9

    mul-float/2addr v4, v3

    add-float/2addr v5, v4

    sub-float/2addr v6, v8

    div-float/2addr v6, v11

    mul-float/2addr v6, v3

    add-float/2addr v5, v6

    sub-float/2addr v8, v10

    div-float/2addr v8, v13

    mul-float/2addr v8, v3

    add-float/2addr v5, v8

    sub-float/2addr v10, v1

    div-float/2addr v10, v12

    mul-float/2addr v10, v3

    add-float/2addr v5, v10

    .line 602
    iput v5, p0, Lcom/android/camera/ui/RulerView;->mOffset:F

    .line 608
    :cond_b
    iget-object v0, p0, Lcom/android/camera/ui/RulerView;->context:Landroid/content/Context;

    check-cast v0, Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->isLowBatteryStatus()Z

    move-result v0

    if-eqz v0, :cond_c

    .line 609
    iget v0, p0, Lcom/android/camera/ui/RulerView;->mMinValue:F

    iget v1, p0, Lcom/android/camera/ui/RulerView;->mOffset:F

    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v1

    iget v3, p0, Lcom/android/camera/ui/RulerView;->mLineSpaceWidth:F

    div-float/2addr v1, v3

    iget v4, p0, Lcom/android/camera/ui/RulerView;->lowbatteryPerValue:F

    mul-float/2addr v1, v4

    add-float/2addr v0, v1

    iput v0, p0, Lcom/android/camera/ui/RulerView;->mSelectorValue:F

    .line 610
    iget v1, p0, Lcom/android/camera/ui/RulerView;->mMinValue:F

    sub-float/2addr v1, v0

    div-float/2addr v1, v4

    mul-float/2addr v1, v3

    iput v1, p0, Lcom/android/camera/ui/RulerView;->mOffset:F

    .line 611
    iget v3, p0, Lcom/android/camera/ui/RulerView;->lowbatterycriticalValue:F

    cmpl-float v0, v0, v3

    if-lez v0, :cond_c

    .line 612
    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v0

    iget v1, p0, Lcom/android/camera/ui/RulerView;->mLineSpaceWidth:F

    div-float/2addr v0, v1

    iget v4, p0, Lcom/android/camera/ui/RulerView;->lowbatterycriticalValue:F

    iget v5, p0, Lcom/android/camera/ui/RulerView;->mMinValue:F

    sub-float v6, v4, v5

    iget v7, p0, Lcom/android/camera/ui/RulerView;->lowbatteryPerValue:F

    div-float/2addr v6, v7

    sub-float/2addr v0, v6

    iget v6, p0, Lcom/android/camera/ui/RulerView;->lowbatteryPerValue1:F

    mul-float/2addr v0, v6

    add-float/2addr v3, v0

    iput v3, p0, Lcom/android/camera/ui/RulerView;->mSelectorValue:F

    sub-float/2addr v5, v4

    div-float/2addr v5, v7

    mul-float/2addr v5, v1

    sub-float/2addr v4, v3

    div-float/2addr v4, v6

    mul-float/2addr v4, v1

    add-float/2addr v5, v4

    .line 614
    iput v5, p0, Lcom/android/camera/ui/RulerView;->mOffset:F

    .line 619
    :cond_c
    iget-object v0, p0, Lcom/android/camera/ui/RulerView;->context:Landroid/content/Context;

    check-cast v0, Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result v0

    const/4 v1, 0x2

    if-ne v0, v2, :cond_d

    iget-object v0, p0, Lcom/android/camera/ui/RulerView;->context:Landroid/content/Context;

    check-cast v0, Lcom/android/camera/CameraActivity;

    .line 620
    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCurrentModule()Lcom/android/camera/CaptureModule;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/CaptureModule;->getCameraId()I

    move-result v0

    if-eq v0, v1, :cond_e

    :cond_d
    iget-object v0, p0, Lcom/android/camera/ui/RulerView;->context:Landroid/content/Context;

    check-cast v0, Lcom/android/camera/CameraActivity;

    .line 621
    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCurrentModule()Lcom/android/camera/CaptureModule;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/CaptureModule;->isRecordingVideo()Z

    move-result v0

    if-eqz v0, :cond_f

    iget-object v0, p0, Lcom/android/camera/ui/RulerView;->context:Landroid/content/Context;

    check-cast v0, Lcom/android/camera/CameraActivity;

    .line 622
    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCurrentModule()Lcom/android/camera/CaptureModule;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/CaptureModule;->getCameraId()I

    move-result v0

    if-ne v0, v1, :cond_f

    .line 623
    :cond_e
    iget v0, p0, Lcom/android/camera/ui/RulerView;->mMinValue:F

    iget v1, p0, Lcom/android/camera/ui/RulerView;->mOffset:F

    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v1

    iget v2, p0, Lcom/android/camera/ui/RulerView;->mLineSpaceWidth:F

    div-float/2addr v1, v2

    iget v3, p0, Lcom/android/camera/ui/RulerView;->manulwidePerValue:F

    mul-float/2addr v1, v3

    add-float/2addr v0, v1

    iput v0, p0, Lcom/android/camera/ui/RulerView;->mSelectorValue:F

    .line 624
    iget v1, p0, Lcom/android/camera/ui/RulerView;->mMinValue:F

    sub-float/2addr v1, v0

    div-float/2addr v1, v3

    mul-float/2addr v1, v2

    iput v1, p0, Lcom/android/camera/ui/RulerView;->mOffset:F

    .line 626
    :cond_f
    iget-object v0, p0, Lcom/android/camera/ui/RulerView;->context:Landroid/content/Context;

    check-cast v0, Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result v0

    const/16 v1, 0x20

    if-ne v0, v1, :cond_12

    .line 627
    iget v0, p0, Lcom/android/camera/ui/RulerView;->mMinValue:F

    iget v1, p0, Lcom/android/camera/ui/RulerView;->mOffset:F

    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v1

    iget v2, p0, Lcom/android/camera/ui/RulerView;->mLineSpaceWidth:F

    div-float/2addr v1, v2

    iget v3, p0, Lcom/android/camera/ui/RulerView;->mslowPerValue:F

    mul-float/2addr v1, v3

    add-float/2addr v0, v1

    iput v0, p0, Lcom/android/camera/ui/RulerView;->mSelectorValue:F

    .line 628
    iget v1, p0, Lcom/android/camera/ui/RulerView;->mMinValue:F

    sub-float/2addr v1, v0

    div-float/2addr v1, v3

    mul-float/2addr v1, v2

    iput v1, p0, Lcom/android/camera/ui/RulerView;->mOffset:F

    .line 630
    iget v2, p0, Lcom/android/camera/ui/RulerView;->slowcriticalValue:F

    cmpl-float v0, v0, v2

    if-lez v0, :cond_10

    .line 631
    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v0

    iget v1, p0, Lcom/android/camera/ui/RulerView;->mLineSpaceWidth:F

    div-float/2addr v0, v1

    iget v3, p0, Lcom/android/camera/ui/RulerView;->slowcriticalValue:F

    iget v4, p0, Lcom/android/camera/ui/RulerView;->mMinValue:F

    sub-float v5, v3, v4

    iget v6, p0, Lcom/android/camera/ui/RulerView;->mslowPerValue:F

    div-float/2addr v5, v6

    sub-float/2addr v0, v5

    iget v5, p0, Lcom/android/camera/ui/RulerView;->mslowPerValue1:F

    mul-float/2addr v0, v5

    add-float/2addr v2, v0

    iput v2, p0, Lcom/android/camera/ui/RulerView;->mSelectorValue:F

    sub-float/2addr v4, v3

    div-float/2addr v4, v6

    mul-float/2addr v4, v1

    sub-float/2addr v3, v2

    div-float/2addr v3, v5

    mul-float/2addr v3, v1

    add-float/2addr v4, v3

    .line 634
    iput v4, p0, Lcom/android/camera/ui/RulerView;->mOffset:F

    .line 637
    :cond_10
    iget v0, p0, Lcom/android/camera/ui/RulerView;->mSelectorValue:F

    iget v1, p0, Lcom/android/camera/ui/RulerView;->slowcriticalValue1:F

    cmpl-float v0, v0, v1

    if-lez v0, :cond_11

    .line 638
    iget v0, p0, Lcom/android/camera/ui/RulerView;->mOffset:F

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    iget v2, p0, Lcom/android/camera/ui/RulerView;->mLineSpaceWidth:F

    div-float/2addr v0, v2

    iget v3, p0, Lcom/android/camera/ui/RulerView;->slowcriticalValue:F

    iget v4, p0, Lcom/android/camera/ui/RulerView;->mMinValue:F

    sub-float v5, v3, v4

    iget v6, p0, Lcom/android/camera/ui/RulerView;->mslowPerValue:F

    div-float/2addr v5, v6

    sub-float/2addr v0, v5

    iget v5, p0, Lcom/android/camera/ui/RulerView;->slowcriticalValue1:F

    sub-float v7, v5, v3

    iget v8, p0, Lcom/android/camera/ui/RulerView;->mslowPerValue1:F

    div-float/2addr v7, v8

    sub-float/2addr v0, v7

    iget v7, p0, Lcom/android/camera/ui/RulerView;->mslowPerValue2:F

    mul-float/2addr v0, v7

    add-float/2addr v1, v0

    iput v1, p0, Lcom/android/camera/ui/RulerView;->mSelectorValue:F

    sub-float/2addr v4, v3

    div-float/2addr v4, v6

    mul-float/2addr v4, v2

    sub-float/2addr v3, v5

    div-float/2addr v3, v8

    mul-float/2addr v3, v2

    add-float/2addr v4, v3

    sub-float/2addr v5, v1

    div-float/2addr v5, v7

    mul-float/2addr v5, v2

    add-float/2addr v4, v5

    .line 642
    iput v4, p0, Lcom/android/camera/ui/RulerView;->mOffset:F

    .line 646
    :cond_11
    iget v0, p0, Lcom/android/camera/ui/RulerView;->mSelectorValue:F

    iget v1, p0, Lcom/android/camera/ui/RulerView;->slowcriticalValue2:F

    cmpl-float v0, v0, v1

    if-lez v0, :cond_12

    .line 647
    iget v0, p0, Lcom/android/camera/ui/RulerView;->mOffset:F

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    iget v2, p0, Lcom/android/camera/ui/RulerView;->mLineSpaceWidth:F

    div-float/2addr v0, v2

    iget v3, p0, Lcom/android/camera/ui/RulerView;->slowcriticalValue:F

    iget v4, p0, Lcom/android/camera/ui/RulerView;->mMinValue:F

    sub-float v5, v3, v4

    iget v6, p0, Lcom/android/camera/ui/RulerView;->mslowPerValue:F

    div-float/2addr v5, v6

    sub-float/2addr v0, v5

    iget v5, p0, Lcom/android/camera/ui/RulerView;->slowcriticalValue1:F

    sub-float v7, v5, v3

    iget v8, p0, Lcom/android/camera/ui/RulerView;->mslowPerValue1:F

    div-float/2addr v7, v8

    sub-float/2addr v0, v7

    iget v7, p0, Lcom/android/camera/ui/RulerView;->slowcriticalValue2:F

    sub-float v9, v7, v5

    iget v10, p0, Lcom/android/camera/ui/RulerView;->mslowPerValue2:F

    div-float/2addr v9, v10

    sub-float/2addr v0, v9

    iget v9, p0, Lcom/android/camera/ui/RulerView;->mslowPerValue3:F

    mul-float/2addr v0, v9

    add-float/2addr v1, v0

    iput v1, p0, Lcom/android/camera/ui/RulerView;->mSelectorValue:F

    sub-float/2addr v4, v3

    div-float/2addr v4, v6

    mul-float/2addr v4, v2

    sub-float/2addr v3, v5

    div-float/2addr v3, v8

    mul-float/2addr v3, v2

    add-float/2addr v4, v3

    sub-float/2addr v5, v7

    div-float/2addr v5, v10

    mul-float/2addr v5, v2

    add-float/2addr v4, v5

    sub-float/2addr v7, v1

    div-float/2addr v7, v9

    mul-float/2addr v7, v2

    add-float/2addr v4, v7

    .line 652
    iput v4, p0, Lcom/android/camera/ui/RulerView;->mOffset:F

    .line 659
    :cond_12
    invoke-direct {p0}, Lcom/android/camera/ui/RulerView;->notifyValueChange()V

    .line 660
    invoke-virtual {p0}, Landroid/view/View;->postInvalidate()V

    return-void
.end method

.method private countVelocityTracker()V
    .locals 11

    .line 492
    iget-object v0, p0, Lcom/android/camera/ui/RulerView;->mVelocityTracker:Landroid/view/VelocityTracker;

    const/16 v1, 0x3e8

    invoke-virtual {v0, v1}, Landroid/view/VelocityTracker;->computeCurrentVelocity(I)V

    .line 493
    iget-object v0, p0, Lcom/android/camera/ui/RulerView;->mVelocityTracker:Landroid/view/VelocityTracker;

    invoke-virtual {v0}, Landroid/view/VelocityTracker;->getXVelocity()F

    move-result v0

    .line 494
    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v1

    iget v2, p0, Lcom/android/camera/ui/RulerView;->mMinVelocity:I

    int-to-float v2, v2

    cmpl-float v1, v1, v2

    if-lez v1, :cond_0

    .line 495
    iget-object v2, p0, Lcom/android/camera/ui/RulerView;->mScroller:Landroid/widget/Scroller;

    const/4 v3, 0x0

    const/4 v4, 0x0

    float-to-int v5, v0

    const/4 v6, 0x0

    const/high16 v7, -0x80000000

    const v8, 0x7fffffff

    const/4 v9, 0x0

    const/4 v10, 0x0

    invoke-virtual/range {v2 .. v10}, Landroid/widget/Scroller;->fling(IIIIIIII)V

    :cond_0
    return-void
.end method

.method private notifyValueChange()V
    .locals 1

    .line 769
    iget-object v0, p0, Lcom/android/camera/ui/RulerView;->mListener:Lcom/android/camera/ui/OnValueChangeListener;

    if-eqz v0, :cond_0

    .line 770
    iget p0, p0, Lcom/android/camera/ui/RulerView;->mSelectorValue:F

    invoke-interface {v0, p0}, Lcom/android/camera/ui/OnValueChangeListener;->onValueChange(F)V

    :cond_0
    return-void
.end method


# virtual methods
.method public changeOrientation()V
    .locals 0

    .line 838
    invoke-virtual {p0}, Landroid/view/View;->postInvalidate()V

    return-void
.end method

.method public computeScroll()V
    .locals 2

    .line 776
    invoke-super {p0}, Landroid/view/View;->computeScroll()V

    .line 777
    iget-object v0, p0, Lcom/android/camera/ui/RulerView;->mScroller:Landroid/widget/Scroller;

    invoke-virtual {v0}, Landroid/widget/Scroller;->computeScrollOffset()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 779
    iget-object v0, p0, Lcom/android/camera/ui/RulerView;->mScroller:Landroid/widget/Scroller;

    invoke-virtual {v0}, Landroid/widget/Scroller;->getCurrX()I

    move-result v0

    iget-object v1, p0, Lcom/android/camera/ui/RulerView;->mScroller:Landroid/widget/Scroller;

    invoke-virtual {v1}, Landroid/widget/Scroller;->getFinalX()I

    move-result v1

    if-ne v0, v1, :cond_0

    .line 780
    invoke-direct {p0}, Lcom/android/camera/ui/RulerView;->countMoveEnd()V

    goto :goto_0

    .line 782
    :cond_0
    iget-object v0, p0, Lcom/android/camera/ui/RulerView;->mScroller:Landroid/widget/Scroller;

    invoke-virtual {v0}, Landroid/widget/Scroller;->getCurrX()I

    move-result v0

    .line 783
    iget v1, p0, Lcom/android/camera/ui/RulerView;->mLastX:I

    sub-int/2addr v1, v0

    iput v1, p0, Lcom/android/camera/ui/RulerView;->mMove:I

    .line 784
    invoke-direct {p0}, Lcom/android/camera/ui/RulerView;->changeMoveAndValue()V

    .line 785
    iput v0, p0, Lcom/android/camera/ui/RulerView;->mLastX:I

    :cond_1
    :goto_0
    return-void
.end method

.method public getRulerTextValue(F)Ljava/lang/String;
    .locals 5

    const/high16 v0, 0x41200000    # 10.0f

    mul-float/2addr v0, p1

    .line 434
    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v1

    div-int/lit8 v1, v1, 0xa

    .line 435
    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    rem-int/lit8 v0, v0, 0xa

    const/high16 v2, 0x42c80000    # 100.0f

    mul-float/2addr p1, v2

    .line 436
    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    rem-int/lit8 p1, p1, 0x64

    const-string v2, "x"

    if-nez v0, :cond_0

    .line 439
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    goto :goto_0

    .line 440
    :cond_0
    iget-object v3, p0, Lcom/android/camera/ui/RulerView;->context:Landroid/content/Context;

    check-cast v3, Lcom/android/camera/CameraActivity;

    invoke-virtual {v3}, Lcom/android/camera/CameraActivity;->getCurrentModule()Lcom/android/camera/CaptureModule;

    move-result-object v3

    invoke-virtual {v3}, Lcom/android/camera/CaptureModule;->isRecordingVideo()Z

    move-result v3

    const-string v4, "."

    if-eqz v3, :cond_2

    iget-object p0, p0, Lcom/android/camera/ui/RulerView;->context:Landroid/content/Context;

    check-cast p0, Lcom/android/camera/CameraActivity;

    .line 441
    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getCurrentModule()Lcom/android/camera/CaptureModule;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/camera/CaptureModule;->getCameraId()I

    move-result p0

    invoke-static {}, Lcom/android/camera/util/CameraUtil;->getWideAngleCameraId()I

    move-result v3

    if-ne p0, v3, :cond_2

    .line 442
    div-int/lit8 p0, p1, 0xa

    .line 443
    rem-int/lit8 p1, p1, 0xa

    if-nez p1, :cond_1

    .line 445
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    goto :goto_0

    .line 447
    :cond_1
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, ""

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    goto :goto_0

    .line 450
    :cond_2
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    :goto_0
    return-object p0
.end method

.method protected init(Landroid/content/Context;)V
    .locals 6

    .line 135
    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f0701a1

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v0

    iput v0, p0, Lcom/android/camera/ui/RulerView;->mLineWidth:F

    .line 136
    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f0703d4

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v0

    iput v0, p0, Lcom/android/camera/ui/RulerView;->mPointerWidth:F

    .line 137
    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f07019f

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v0

    iput v0, p0, Lcom/android/camera/ui/RulerView;->mLineSpaceWidth:F

    .line 138
    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f07019e

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v0

    int-to-float v0, v0

    iput v0, p0, Lcom/android/camera/ui/RulerView;->mLineHeight:F

    .line 139
    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f0703d3

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v0

    int-to-float v0, v0

    iput v0, p0, Lcom/android/camera/ui/RulerView;->mPointerHeight:F

    .line 141
    new-instance v0, Landroid/widget/Scroller;

    invoke-direct {v0, p1}, Landroid/widget/Scroller;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/android/camera/ui/RulerView;->mScroller:Landroid/widget/Scroller;

    .line 142
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Landroid/view/ViewConfiguration;->get(Landroid/content/Context;)Landroid/view/ViewConfiguration;

    move-result-object v0

    .line 143
    invoke-virtual {v0}, Landroid/view/ViewConfiguration;->getScaledMinimumFlingVelocity()I

    move-result v0

    iput v0, p0, Lcom/android/camera/ui/RulerView;->mMinVelocity:I

    .line 144
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/android/camera/ui/RulerView;->mLinePaint:Landroid/graphics/Paint;

    .line 145
    iget v2, p0, Lcom/android/camera/ui/RulerView;->mLineWidth:F

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 147
    iget-object v0, p0, Lcom/android/camera/ui/RulerView;->mLinePaint:Landroid/graphics/Paint;

    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f060312

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getColor(I)I

    move-result v2

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 148
    iget-object v0, p0, Lcom/android/camera/ui/RulerView;->mLinePaint:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 150
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/android/camera/ui/RulerView;->mPointerPaint:Landroid/graphics/Paint;

    .line 151
    iget v2, p0, Lcom/android/camera/ui/RulerView;->mPointerWidth:F

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 152
    iget-object v0, p0, Lcom/android/camera/ui/RulerView;->mPointerPaint:Landroid/graphics/Paint;

    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v4, 0x7f060035

    invoke-virtual {v2, v4}, Landroid/content/res/Resources;->getColor(I)I

    move-result v2

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 153
    iget-object v0, p0, Lcom/android/camera/ui/RulerView;->mPointerPaint:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 155
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/android/camera/ui/RulerView;->mTextPaint:Landroid/graphics/Paint;

    .line 156
    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v5, 0x7f070407

    invoke-virtual {v2, v5}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 157
    invoke-virtual {p1}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object p1

    const-string v0, "fonts/shuzi.ttf"

    invoke-static {p1, v0}, Landroid/graphics/Typeface;->createFromAsset(Landroid/content/res/AssetManager;Ljava/lang/String;)Landroid/graphics/Typeface;

    move-result-object p1

    .line 158
    iget-object v0, p0, Lcom/android/camera/ui/RulerView;->mTextPaint:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 159
    iget-object p1, p0, Lcom/android/camera/ui/RulerView;->mTextPaint:Landroid/graphics/Paint;

    sget-object v0, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 160
    iget-object p1, p0, Lcom/android/camera/ui/RulerView;->mTextPaint:Landroid/graphics/Paint;

    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0, v4}, Landroid/content/res/Resources;->getColor(I)I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 162
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lcom/android/camera/ui/RulerView;->mPointPaint:Landroid/graphics/Paint;

    const/high16 v0, 0x40a00000    # 5.0f

    .line 163
    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 164
    iget-object p1, p0, Lcom/android/camera/ui/RulerView;->mPointPaint:Landroid/graphics/Paint;

    sget-object v0, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 165
    iget-object p1, p0, Lcom/android/camera/ui/RulerView;->mPointPaint:Landroid/graphics/Paint;

    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0, v3}, Landroid/content/res/Resources;->getColor(I)I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 166
    invoke-static {}, Lcom/android/camera/util/CameraUtil;->isHighConfigDevice()Z

    move-result p1

    iput-boolean p1, p0, Lcom/android/camera/ui/RulerView;->mIsHighConfigDevice:Z

    const/16 p1, 0x8

    .line 169
    invoke-virtual {p0, p1}, Landroid/view/View;->setVisibility(I)V

    return-void
.end method

.method protected onAttachedToWindow()V
    .locals 1

    .line 793
    invoke-super {p0}, Landroid/view/View;->onAttachedToWindow()V

    .line 794
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/android/camera/SettingsManager;->registerListener(Lcom/android/camera/SettingsManager$Listener;)V

    return-void
.end method

.method protected onDetachedFromWindow()V
    .locals 2

    .line 800
    invoke-super {p0}, Landroid/view/View;->onDetachedFromWindow()V

    .line 801
    iget-object v0, p0, Lcom/android/camera/ui/RulerView;->context:Landroid/content/Context;

    check-cast v0, Lcom/android/camera/CameraActivity;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/android/camera/CameraActivity;->enableCameraSwitch(Z)V

    .line 802
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/android/camera/SettingsManager;->unregisterListener(Lcom/android/camera/SettingsManager$Listener;)V

    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 13

    .line 356
    invoke-super {p0, p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    .line 359
    iget v1, p0, Lcom/android/camera/ui/RulerView;->mWidth:I

    const/4 v2, 0x2

    div-int/lit8 v7, v1, 0x2

    .line 361
    iget v1, p0, Lcom/android/camera/ui/RulerView;->mTotalLine:I

    mul-int/lit8 v1, v1, 0x4

    new-array v1, v1, [F

    const/4 v3, 0x0

    const/4 v4, 0x0

    move v8, v3

    .line 362
    :goto_0
    iget v5, p0, Lcom/android/camera/ui/RulerView;->mTotalLine:I

    const/16 v9, 0xa

    const/16 v10, 0x8

    if-ge v4, v5, :cond_8

    int-to-float v5, v7

    .line 363
    iget v6, p0, Lcom/android/camera/ui/RulerView;->mOffset:F

    add-float/2addr v5, v6

    int-to-float v6, v4

    iget v11, p0, Lcom/android/camera/ui/RulerView;->mLineSpaceWidth:F

    mul-float/2addr v6, v11

    add-float/2addr v5, v6

    cmpg-float v6, v5, v3

    if-ltz v6, :cond_7

    .line 365
    iget v6, p0, Lcom/android/camera/ui/RulerView;->mWidth:I

    int-to-float v6, v6

    cmpl-float v6, v5, v6

    if-lez v6, :cond_0

    goto/16 :goto_4

    .line 369
    :cond_0
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v6

    invoke-virtual {v6}, Lcom/android/camera/SettingsManager;->isSupportZoomViewModule()Z

    move-result v6

    if-eqz v6, :cond_4

    iget-boolean v6, p0, Lcom/android/camera/ui/RulerView;->mIsHighConfigDevice:Z

    if-eqz v6, :cond_4

    iget-object v6, p0, Lcom/android/camera/ui/RulerView;->context:Landroid/content/Context;

    check-cast v6, Lcom/android/camera/CameraActivity;

    .line 371
    invoke-virtual {v6}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result v6

    if-eq v6, v10, :cond_4

    iget-object v6, p0, Lcom/android/camera/ui/RulerView;->context:Landroid/content/Context;

    check-cast v6, Lcom/android/camera/CameraActivity;

    .line 372
    invoke-virtual {v6}, Lcom/android/camera/CameraActivity;->getCurrentModule()Lcom/android/camera/CaptureModule;

    move-result-object v6

    invoke-virtual {v6}, Lcom/android/camera/CaptureModule;->isRecordingVideo()Z

    move-result v6

    if-nez v6, :cond_4

    .line 373
    iget-object v6, p0, Lcom/android/camera/ui/RulerView;->context:Landroid/content/Context;

    check-cast v6, Lcom/android/camera/CameraActivity;

    invoke-virtual {v6}, Lcom/android/camera/CameraActivity;->getCurrentModule()Lcom/android/camera/CaptureModule;

    move-result-object v6

    invoke-virtual {v6}, Lcom/android/camera/CaptureModule;->getCameraId()I

    move-result v6

    if-nez v6, :cond_2

    if-ge v4, v9, :cond_1

    .line 375
    iget v6, p0, Lcom/android/camera/ui/RulerView;->mLineHeight:F

    goto :goto_2

    .line 377
    :cond_1
    iget v6, p0, Lcom/android/camera/ui/RulerView;->mLineHeight:F

    :goto_1
    add-float/2addr v6, v6

    :goto_2
    move v8, v6

    goto :goto_3

    .line 379
    :cond_2
    iget-object v6, p0, Lcom/android/camera/ui/RulerView;->context:Landroid/content/Context;

    check-cast v6, Lcom/android/camera/CameraActivity;

    invoke-virtual {v6}, Lcom/android/camera/CameraActivity;->getCurrentModule()Lcom/android/camera/CaptureModule;

    move-result-object v6

    invoke-virtual {v6}, Lcom/android/camera/CaptureModule;->getCameraId()I

    move-result v6

    if-ne v6, v2, :cond_5

    if-ge v4, v9, :cond_3

    .line 381
    iget v6, p0, Lcom/android/camera/ui/RulerView;->mLineHeight:F

    goto :goto_1

    .line 383
    :cond_3
    iget v6, p0, Lcom/android/camera/ui/RulerView;->mLineHeight:F

    goto :goto_2

    :cond_4
    const/high16 v6, 0x40000000    # 2.0f

    .line 387
    iget v8, p0, Lcom/android/camera/ui/RulerView;->mLineHeight:F

    mul-float/2addr v8, v6

    .line 393
    :cond_5
    :goto_3
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v6

    invoke-virtual {v6}, Lcom/android/camera/SettingsManager;->isSupportZoomViewModule()Z

    move-result v6

    if-eqz v6, :cond_6

    iget-boolean v6, p0, Lcom/android/camera/ui/RulerView;->mIsHighConfigDevice:Z

    if-eqz v6, :cond_6

    iget-object v6, p0, Lcom/android/camera/ui/RulerView;->context:Landroid/content/Context;

    check-cast v6, Lcom/android/camera/CameraActivity;

    .line 395
    invoke-virtual {v6}, Lcom/android/camera/CameraActivity;->getCurrentModule()Lcom/android/camera/CaptureModule;

    move-result-object v6

    invoke-virtual {v6}, Lcom/android/camera/CaptureModule;->isRecordingVideo()Z

    move-result v6

    if-nez v6, :cond_6

    iget-object v6, p0, Lcom/android/camera/ui/RulerView;->context:Landroid/content/Context;

    check-cast v6, Lcom/android/camera/CameraActivity;

    .line 396
    invoke-virtual {v6}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result v6

    if-eq v6, v10, :cond_6

    mul-int/lit8 v6, v4, 0x4

    .line 397
    aput v5, v1, v6

    add-int/lit8 v9, v6, 0x1

    .line 398
    iget v10, p0, Lcom/android/camera/ui/RulerView;->mHeight:I

    int-to-float v11, v10

    aput v11, v1, v9

    add-int/lit8 v9, v6, 0x2

    .line 399
    aput v5, v1, v9

    add-int/lit8 v6, v6, 0x3

    int-to-float v5, v10

    sub-float/2addr v5, v8

    .line 400
    aput v5, v1, v6

    goto :goto_4

    :cond_6
    mul-int/lit8 v6, v4, 0x4

    .line 403
    aput v5, v1, v6

    add-int/lit8 v9, v6, 0x1

    .line 404
    iget v10, p0, Lcom/android/camera/ui/RulerView;->mHeight:I

    div-int/lit8 v11, v10, 0x10

    add-int/2addr v11, v10

    int-to-float v11, v11

    aput v11, v1, v9

    add-int/lit8 v9, v6, 0x2

    .line 405
    aput v5, v1, v9

    add-int/lit8 v6, v6, 0x3

    int-to-float v5, v10

    sub-float/2addr v5, v8

    .line 406
    div-int/lit8 v10, v10, 0xe

    int-to-float v9, v10

    sub-float/2addr v5, v9

    aput v5, v1, v6

    :cond_7
    :goto_4
    add-int/lit8 v4, v4, 0x1

    goto/16 :goto_0

    .line 410
    :cond_8
    iget-object v3, p0, Lcom/android/camera/ui/RulerView;->mLinePaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, v3}, Landroid/graphics/Canvas;->drawLines([FLandroid/graphics/Paint;)V

    .line 412
    iget v1, p0, Lcom/android/camera/ui/RulerView;->mWidth:I

    div-int/lit8 v3, v1, 0x2

    int-to-float v3, v3

    iget v4, p0, Lcom/android/camera/ui/RulerView;->mHeight:I

    div-int/lit8 v5, v4, 0x6

    add-int/2addr v5, v4

    int-to-float v5, v5

    div-int/2addr v1, v2

    int-to-float v6, v1

    int-to-float v1, v4

    iget v2, p0, Lcom/android/camera/ui/RulerView;->mPointerHeight:F

    sub-float/2addr v1, v2

    div-int/lit8 v4, v4, 0x6

    int-to-float v2, v4

    sub-float v11, v1, v2

    iget-object v12, p0, Lcom/android/camera/ui/RulerView;->mPointerPaint:Landroid/graphics/Paint;

    move-object v1, p1

    move v2, v3

    move v3, v5

    move v4, v6

    move v5, v11

    move-object v6, v12

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 413
    iget-boolean v1, p0, Lcom/android/camera/ui/RulerView;->mIsHighConfigDevice:Z

    if-eqz v1, :cond_9

    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/camera/SettingsManager;->isSupportZoomViewModule()Z

    move-result v1

    if-eqz v1, :cond_a

    :cond_9
    iget-boolean v1, p0, Lcom/android/camera/ui/RulerView;->mIsHighConfigDevice:Z

    if-eqz v1, :cond_a

    iget-object v1, p0, Lcom/android/camera/ui/RulerView;->context:Landroid/content/Context;

    check-cast v1, Lcom/android/camera/CameraActivity;

    .line 415
    invoke-virtual {v1}, Lcom/android/camera/CameraActivity;->getCurrentModule()Lcom/android/camera/CaptureModule;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/camera/CaptureModule;->isRecordingVideo()Z

    move-result v1

    if-nez v1, :cond_a

    iget-object v1, p0, Lcom/android/camera/ui/RulerView;->context:Landroid/content/Context;

    check-cast v1, Lcom/android/camera/CameraActivity;

    .line 416
    invoke-virtual {v1}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result v1

    if-ne v1, v10, :cond_b

    :cond_a
    int-to-float v1, v7

    .line 417
    iget v2, p0, Lcom/android/camera/ui/RulerView;->mOffset:F

    add-float/2addr v1, v2

    .line 418
    iget v2, p0, Lcom/android/camera/ui/RulerView;->mHeight:I

    int-to-float v3, v2

    sub-float/2addr v3, v8

    div-int/lit8 v2, v2, 0x9

    int-to-float v2, v2

    sub-float/2addr v3, v2

    iget-object v2, p0, Lcom/android/camera/ui/RulerView;->mPointPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, v3, v2}, Landroid/graphics/Canvas;->drawPoint(FFLandroid/graphics/Paint;)V

    .line 421
    :cond_b
    iget v1, p0, Lcom/android/camera/ui/RulerView;->mSelectorValue:F

    invoke-virtual {p0, v1}, Lcom/android/camera/ui/RulerView;->getRulerTextValue(F)Ljava/lang/String;

    move-result-object v1

    .line 423
    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f070407

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v2

    .line 425
    iget-object v3, p0, Lcom/android/camera/ui/RulerView;->context:Landroid/content/Context;

    check-cast v3, Lcom/android/camera/CameraActivity;

    invoke-virtual {v3}, Lcom/android/camera/CameraActivity;->isCaptureIntent()Z

    move-result v3

    if-eqz v3, :cond_c

    iget-object v3, p0, Lcom/android/camera/ui/RulerView;->context:Landroid/content/Context;

    invoke-static {v3}, Lcom/android/camera/util/CameraUtil;->isCameraInFloatWindow(Landroid/content/Context;)Z

    move-result v3

    if-eqz v3, :cond_c

    .line 426
    iget-object v3, p0, Lcom/android/camera/ui/RulerView;->context:Landroid/content/Context;

    check-cast v3, Lcom/android/camera/CameraActivity;

    invoke-virtual {v3}, Lcom/android/camera/CameraActivity;->getOrientation()I

    move-result v3

    rsub-int v3, v3, 0x168

    add-int/lit8 v3, v3, -0x5a

    rem-int/lit16 v3, v3, 0x168

    int-to-float v3, v3

    int-to-float v4, v7

    div-int/lit8 v5, v2, 0x2

    add-int/lit8 v5, v5, 0x24

    int-to-float v5, v5

    invoke-virtual {p1, v3, v4, v5}, Landroid/graphics/Canvas;->rotate(FFF)V

    goto :goto_5

    .line 428
    :cond_c
    iget-object v3, p0, Lcom/android/camera/ui/RulerView;->context:Landroid/content/Context;

    check-cast v3, Lcom/android/camera/CameraActivity;

    invoke-virtual {v3}, Lcom/android/camera/CameraActivity;->getOrientation()I

    move-result v3

    rsub-int v3, v3, 0x168

    rem-int/lit16 v3, v3, 0x168

    int-to-float v3, v3

    int-to-float v4, v7

    div-int/lit8 v5, v2, 0x2

    add-int/lit8 v5, v5, 0x24

    int-to-float v5, v5

    invoke-virtual {p1, v3, v4, v5}, Landroid/graphics/Canvas;->rotate(FFF)V

    :goto_5
    int-to-float v3, v7

    sub-int/2addr v2, v9

    int-to-float v2, v2

    .line 430
    iget-object v0, p0, Lcom/android/camera/ui/RulerView;->mTextPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, v3, v2, v0}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    return-void
.end method

.method protected onMeasure(II)V
    .locals 3

    .line 334
    invoke-super {p0, p1, p2}, Landroid/view/View;->onMeasure(II)V

    .line 335
    invoke-virtual {p0, p1, p2}, Landroid/view/View;->setMeasuredDimension(II)V

    .line 336
    invoke-virtual {p0}, Landroid/view/View;->getMeasuredWidth()I

    move-result v0

    iput v0, p0, Lcom/android/camera/ui/RulerView;->mWidth:I

    .line 337
    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f070408

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v0

    iput v0, p0, Lcom/android/camera/ui/RulerView;->mHeight:I

    .line 339
    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getMode(I)I

    move-result v0

    .line 340
    invoke-static {p2}, Landroid/view/View$MeasureSpec;->getMode(I)I

    move-result v1

    .line 341
    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result p1

    .line 342
    invoke-static {p2}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result p2

    const/high16 v2, -0x80000000

    if-ne v0, v2, :cond_0

    if-ne v1, v2, :cond_0

    .line 346
    iget p1, p0, Lcom/android/camera/ui/RulerView;->mWidth:I

    iget p2, p0, Lcom/android/camera/ui/RulerView;->mHeight:I

    invoke-virtual {p0, p1, p2}, Landroid/view/View;->setMeasuredDimension(II)V

    goto :goto_0

    :cond_0
    if-ne v0, v2, :cond_1

    .line 348
    iget p1, p0, Lcom/android/camera/ui/RulerView;->mWidth:I

    invoke-virtual {p0, p1, p2}, Landroid/view/View;->setMeasuredDimension(II)V

    goto :goto_0

    :cond_1
    if-ne v1, v2, :cond_2

    .line 350
    iget p2, p0, Lcom/android/camera/ui/RulerView;->mHeight:I

    invoke-virtual {p0, p1, p2}, Landroid/view/View;->setMeasuredDimension(II)V

    :cond_2
    :goto_0
    return-void
.end method

.method public onSettingsChanged(Ljava/lang/String;)V
    .locals 6

    const-string v0, "pref_camera2_ruler_view_key"

    .line 808
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_5

    .line 809
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object p1

    invoke-virtual {p1, v0}, Lcom/android/camera/SettingsManager;->getValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string v0, "on"

    .line 810
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    move v1, v2

    goto :goto_0

    :cond_0
    const/16 v1, 0x8

    :goto_0
    invoke-virtual {p0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 811
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    const/16 v1, 0x23

    const/16 v3, 0x15

    const-string v4, "pref_camera2_quick_zoom_key"

    const/4 v5, 0x1

    if-eqz p1, :cond_3

    .line 813
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object p1

    const-string v0, "off"

    invoke-virtual {p1, v4, v0}, Lcom/android/camera/SettingsManager;->setValue(Ljava/lang/String;Ljava/lang/String;)Z

    .line 814
    iget-object p1, p0, Lcom/android/camera/ui/RulerView;->context:Landroid/content/Context;

    check-cast p1, Lcom/android/camera/CameraActivity;

    invoke-virtual {p1, v2}, Lcom/android/camera/CameraActivity;->enableCameraSwitch(Z)V

    .line 815
    iget-object p1, p0, Lcom/android/camera/ui/RulerView;->context:Landroid/content/Context;

    check-cast p1, Lcom/android/camera/CameraActivity;

    invoke-virtual {p1}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object p1

    invoke-virtual {p1, v2}, Lcom/android/camera/CaptureUI;->setZoomLayoutVisibility(Z)V

    .line 816
    iget-object p1, p0, Lcom/android/camera/ui/RulerView;->context:Landroid/content/Context;

    check-cast p1, Lcom/android/camera/CameraActivity;

    invoke-virtual {p1}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object p1

    invoke-virtual {p1, v2}, Lcom/android/camera/CaptureUI;->setQuickZoomTextVisibility(Z)V

    .line 817
    iget-object p1, p0, Lcom/android/camera/ui/RulerView;->context:Landroid/content/Context;

    check-cast p1, Lcom/android/camera/CameraActivity;

    invoke-virtual {p1}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result p1

    if-eq p1, v3, :cond_1

    iget-object p1, p0, Lcom/android/camera/ui/RulerView;->context:Landroid/content/Context;

    check-cast p1, Lcom/android/camera/CameraActivity;

    .line 818
    invoke-virtual {p1}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result p1

    if-ne p1, v1, :cond_2

    .line 819
    :cond_1
    iget-object p1, p0, Lcom/android/camera/ui/RulerView;->context:Landroid/content/Context;

    check-cast p1, Lcom/android/camera/CameraActivity;

    invoke-virtual {p1}, Lcom/android/camera/CameraActivity;->getCurrentModule()Lcom/android/camera/CaptureModule;

    move-result-object p1

    invoke-virtual {p1, v2}, Lcom/android/camera/CaptureModule;->setDualViewPreviewSwapButtonVisibility(Z)V

    .line 821
    :cond_2
    iget-object p0, p0, Lcom/android/camera/ui/RulerView;->context:Landroid/content/Context;

    check-cast p0, Lcom/android/camera/CameraActivity;

    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object p0

    invoke-virtual {p0, v5}, Lcom/android/camera/CaptureUI;->setRulerBackgroundVisible(Z)V

    goto :goto_1

    .line 823
    :cond_3
    iget-object p1, p0, Lcom/android/camera/ui/RulerView;->context:Landroid/content/Context;

    check-cast p1, Lcom/android/camera/CameraActivity;

    iput-boolean v2, p1, Lcom/android/camera/CameraActivity;->mSwipIntercept:Z

    .line 825
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object p1

    invoke-virtual {p1, v4, v0}, Lcom/android/camera/SettingsManager;->setValue(Ljava/lang/String;Ljava/lang/String;)Z

    .line 826
    iget-object p1, p0, Lcom/android/camera/ui/RulerView;->context:Landroid/content/Context;

    check-cast p1, Lcom/android/camera/CameraActivity;

    invoke-virtual {p1}, Lcom/android/camera/CameraActivity;->getMainHandler()Landroid/os/Handler;

    move-result-object p1

    const/16 v0, 0xcc

    invoke-virtual {p1, v0}, Landroid/os/Handler;->removeMessages(I)V

    .line 827
    iget-object p1, p0, Lcom/android/camera/ui/RulerView;->context:Landroid/content/Context;

    check-cast p1, Lcom/android/camera/CameraActivity;

    invoke-virtual {p1}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object p1

    invoke-virtual {p1, v2}, Lcom/android/camera/CaptureUI;->setRulerBackgroundVisible(Z)V

    .line 828
    iget-object p1, p0, Lcom/android/camera/ui/RulerView;->context:Landroid/content/Context;

    check-cast p1, Lcom/android/camera/CameraActivity;

    invoke-virtual {p1, v5}, Lcom/android/camera/CameraActivity;->enableCameraSwitch(Z)V

    .line 829
    iget-object p1, p0, Lcom/android/camera/ui/RulerView;->context:Landroid/content/Context;

    check-cast p1, Lcom/android/camera/CameraActivity;

    invoke-virtual {p1}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result p1

    if-eq p1, v3, :cond_4

    iget-object p1, p0, Lcom/android/camera/ui/RulerView;->context:Landroid/content/Context;

    check-cast p1, Lcom/android/camera/CameraActivity;

    .line 830
    invoke-virtual {p1}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result p1

    if-ne p1, v1, :cond_5

    .line 831
    :cond_4
    iget-object p0, p0, Lcom/android/camera/ui/RulerView;->context:Landroid/content/Context;

    check-cast p0, Lcom/android/camera/CameraActivity;

    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getCurrentModule()Lcom/android/camera/CaptureModule;

    move-result-object p0

    invoke-virtual {p0, v5}, Lcom/android/camera/CaptureModule;->setDualViewPreviewSwapButtonVisibility(Z)V

    :cond_5
    :goto_1
    return-void
.end method

.method protected onSizeChanged(IIII)V
    .locals 0

    .line 323
    invoke-super {p0, p1, p2, p3, p4}, Landroid/view/View;->onSizeChanged(IIII)V

    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 6

    .line 457
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    .line 458
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v1

    float-to-int v1, v1

    .line 460
    iget-object v2, p0, Lcom/android/camera/ui/RulerView;->mVelocityTracker:Landroid/view/VelocityTracker;

    if-nez v2, :cond_0

    .line 461
    invoke-static {}, Landroid/view/VelocityTracker;->obtain()Landroid/view/VelocityTracker;

    move-result-object v2

    iput-object v2, p0, Lcom/android/camera/ui/RulerView;->mVelocityTracker:Landroid/view/VelocityTracker;

    .line 463
    :cond_0
    iget-object v2, p0, Lcom/android/camera/ui/RulerView;->mVelocityTracker:Landroid/view/VelocityTracker;

    invoke-virtual {v2, p1}, Landroid/view/VelocityTracker;->addMovement(Landroid/view/MotionEvent;)V

    const/4 p1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_4

    const/16 v3, 0xcc

    if-eq v0, v2, :cond_3

    const/4 v4, 0x2

    if-eq v0, v4, :cond_2

    const/4 v3, 0x3

    if-eq v0, v3, :cond_1

    goto :goto_0

    .line 480
    :cond_1
    invoke-direct {p0}, Lcom/android/camera/ui/RulerView;->countMoveEnd()V

    .line 481
    invoke-direct {p0}, Lcom/android/camera/ui/RulerView;->countVelocityTracker()V

    return p1

    .line 472
    :cond_2
    iget p1, p0, Lcom/android/camera/ui/RulerView;->mLastX:I

    sub-int/2addr p1, v1

    iput p1, p0, Lcom/android/camera/ui/RulerView;->mMove:I

    .line 473
    invoke-direct {p0}, Lcom/android/camera/ui/RulerView;->changeMoveAndValue()V

    .line 474
    iget-object p1, p0, Lcom/android/camera/ui/RulerView;->context:Landroid/content/Context;

    check-cast p1, Lcom/android/camera/CameraActivity;

    invoke-virtual {p1}, Lcom/android/camera/CameraActivity;->getMainHandler()Landroid/os/Handler;

    move-result-object p1

    invoke-virtual {p1, v3}, Landroid/os/Handler;->removeMessages(I)V

    goto :goto_0

    .line 477
    :cond_3
    iget-object p1, p0, Lcom/android/camera/ui/RulerView;->context:Landroid/content/Context;

    check-cast p1, Lcom/android/camera/CameraActivity;

    invoke-virtual {p1}, Lcom/android/camera/CameraActivity;->getMainHandler()Landroid/os/Handler;

    move-result-object p1

    const-wide/16 v4, 0x5dc

    invoke-virtual {p1, v3, v4, v5}, Landroid/os/Handler;->sendEmptyMessageDelayed(IJ)Z

    goto :goto_0

    .line 467
    :cond_4
    iget-object v0, p0, Lcom/android/camera/ui/RulerView;->mScroller:Landroid/widget/Scroller;

    invoke-virtual {v0, v2}, Landroid/widget/Scroller;->forceFinished(Z)V

    .line 468
    iput v1, p0, Lcom/android/camera/ui/RulerView;->mLastX:I

    .line 469
    iput p1, p0, Lcom/android/camera/ui/RulerView;->mMove:I

    .line 487
    :goto_0
    iput v1, p0, Lcom/android/camera/ui/RulerView;->mLastX:I

    return v2
.end method

.method public setOnValueChangeListener(Lcom/android/camera/ui/OnValueChangeListener;)V
    .locals 0

    .line 318
    iput-object p1, p0, Lcom/android/camera/ui/RulerView;->mListener:Lcom/android/camera/ui/OnValueChangeListener;

    return-void
.end method

.method public setValue(FFF)V
    .locals 10

    .line 173
    iput p1, p0, Lcom/android/camera/ui/RulerView;->mSelectorValue:F

    .line 174
    iput p3, p0, Lcom/android/camera/ui/RulerView;->mMaxValue:F

    .line 175
    iput p2, p0, Lcom/android/camera/ui/RulerView;->mMinValue:F

    sub-float v0, p3, p2

    .line 176
    iget v1, p0, Lcom/android/camera/ui/RulerView;->mPerValue:F

    div-float/2addr v0, v1

    float-to-int v0, v0

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/android/camera/ui/RulerView;->mTotalLine:I

    sub-float v0, p2, p1

    div-float/2addr v0, v1

    .line 177
    iget v2, p0, Lcom/android/camera/ui/RulerView;->mLineSpaceWidth:F

    mul-float/2addr v0, v2

    iput v0, p0, Lcom/android/camera/ui/RulerView;->mOffset:F

    .line 178
    iget v0, p0, Lcom/android/camera/ui/RulerView;->criticalValue:F

    cmpl-float v3, p3, v0

    if-lez v3, :cond_0

    sub-float v3, v0, p2

    div-float/2addr v3, v1

    float-to-int v3, v3

    add-int/lit8 v3, v3, 0x1

    sub-float v4, p3, v0

    .line 179
    iget v5, p0, Lcom/android/camera/ui/RulerView;->mPerValue1:F

    div-float/2addr v4, v5

    float-to-int v4, v4

    add-int/2addr v3, v4

    iput v3, p0, Lcom/android/camera/ui/RulerView;->mTotalLine:I

    .line 182
    :cond_0
    iget v3, p0, Lcom/android/camera/ui/RulerView;->criticalValue1:F

    cmpl-float v4, p3, v3

    if-lez v4, :cond_1

    sub-float v4, v0, p2

    div-float/2addr v4, v1

    float-to-int v4, v4

    add-int/lit8 v4, v4, 0x1

    sub-float v5, v3, v0

    .line 183
    iget v6, p0, Lcom/android/camera/ui/RulerView;->mPerValue1:F

    div-float/2addr v5, v6

    float-to-int v5, v5

    add-int/2addr v4, v5

    sub-float v5, p3, v3

    iget v6, p0, Lcom/android/camera/ui/RulerView;->mPerValue2:F

    div-float/2addr v5, v6

    float-to-int v5, v5

    add-int/2addr v4, v5

    iput v4, p0, Lcom/android/camera/ui/RulerView;->mTotalLine:I

    .line 187
    :cond_1
    iget v4, p0, Lcom/android/camera/ui/RulerView;->criticalValue2:F

    cmpl-float v5, p3, v4

    if-lez v5, :cond_2

    sub-float v5, v0, p2

    div-float/2addr v5, v1

    float-to-int v5, v5

    add-int/lit8 v5, v5, 0x1

    sub-float v6, v3, v0

    .line 188
    iget v7, p0, Lcom/android/camera/ui/RulerView;->mPerValue1:F

    div-float/2addr v6, v7

    float-to-int v6, v6

    add-int/2addr v5, v6

    sub-float v6, v4, v3

    iget v7, p0, Lcom/android/camera/ui/RulerView;->mPerValue2:F

    div-float/2addr v6, v7

    float-to-int v6, v6

    add-int/2addr v5, v6

    sub-float v6, p3, v4

    iget v7, p0, Lcom/android/camera/ui/RulerView;->mPerValue3:F

    div-float/2addr v6, v7

    float-to-int v6, v6

    add-int/2addr v5, v6

    iput v5, p0, Lcom/android/camera/ui/RulerView;->mTotalLine:I

    :cond_2
    cmpl-float v5, p1, v0

    if-lez v5, :cond_3

    sub-float v5, p2, v0

    div-float/2addr v5, v1

    mul-float/2addr v5, v2

    sub-float v6, v0, p1

    .line 195
    iget v7, p0, Lcom/android/camera/ui/RulerView;->mPerValue1:F

    div-float/2addr v6, v7

    mul-float/2addr v6, v2

    add-float/2addr v5, v6

    iput v5, p0, Lcom/android/camera/ui/RulerView;->mOffset:F

    :cond_3
    cmpl-float v5, p1, v3

    if-lez v5, :cond_4

    sub-float v5, p2, v0

    div-float/2addr v5, v1

    mul-float/2addr v5, v2

    sub-float v6, v0, v3

    .line 199
    iget v7, p0, Lcom/android/camera/ui/RulerView;->mPerValue1:F

    div-float/2addr v6, v7

    mul-float/2addr v6, v2

    add-float/2addr v5, v6

    sub-float v6, v3, p1

    iget v7, p0, Lcom/android/camera/ui/RulerView;->mPerValue2:F

    div-float/2addr v6, v7

    mul-float/2addr v6, v2

    add-float/2addr v5, v6

    iput v5, p0, Lcom/android/camera/ui/RulerView;->mOffset:F

    :cond_4
    cmpl-float v5, p1, v4

    if-lez v5, :cond_5

    sub-float/2addr p2, v0

    div-float/2addr p2, v1

    mul-float/2addr p2, v2

    sub-float/2addr v0, v3

    .line 204
    iget v1, p0, Lcom/android/camera/ui/RulerView;->mPerValue1:F

    div-float/2addr v0, v1

    mul-float/2addr v0, v2

    add-float/2addr p2, v0

    sub-float/2addr v3, v4

    iget v0, p0, Lcom/android/camera/ui/RulerView;->mPerValue2:F

    div-float/2addr v3, v0

    mul-float/2addr v3, v2

    add-float/2addr p2, v3

    sub-float/2addr v4, p1

    iget p1, p0, Lcom/android/camera/ui/RulerView;->mPerValue3:F

    div-float/2addr v4, p1

    mul-float/2addr v4, v2

    add-float/2addr p2, v4

    iput p2, p0, Lcom/android/camera/ui/RulerView;->mOffset:F

    .line 209
    :cond_5
    iget-object p1, p0, Lcom/android/camera/ui/RulerView;->context:Landroid/content/Context;

    check-cast p1, Lcom/android/camera/CameraActivity;

    invoke-virtual {p1}, Lcom/android/camera/CameraActivity;->isLowBatteryStatus()Z

    move-result p1

    if-eqz p1, :cond_7

    .line 210
    iget p1, p0, Lcom/android/camera/ui/RulerView;->mMaxValue:F

    iget p2, p0, Lcom/android/camera/ui/RulerView;->mMinValue:F

    sub-float v0, p1, p2

    iget v1, p0, Lcom/android/camera/ui/RulerView;->mPerValue:F

    div-float/2addr v0, v1

    float-to-int v0, v0

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/android/camera/ui/RulerView;->mTotalLine:I

    .line 211
    iget v0, p0, Lcom/android/camera/ui/RulerView;->mSelectorValue:F

    sub-float v2, p2, v0

    div-float/2addr v2, v1

    iget v3, p0, Lcom/android/camera/ui/RulerView;->mLineSpaceWidth:F

    mul-float/2addr v2, v3

    iput v2, p0, Lcom/android/camera/ui/RulerView;->mOffset:F

    .line 212
    iget v2, p0, Lcom/android/camera/ui/RulerView;->criticalValue:F

    cmpl-float v4, p3, v2

    if-lez v4, :cond_6

    sub-float v4, v2, p2

    div-float/2addr v4, v1

    float-to-int v4, v4

    add-int/lit8 v4, v4, 0x1

    sub-float/2addr p1, v2

    .line 213
    iget v5, p0, Lcom/android/camera/ui/RulerView;->mPerValue1:F

    div-float/2addr p1, v5

    float-to-int p1, p1

    add-int/2addr v4, p1

    iput v4, p0, Lcom/android/camera/ui/RulerView;->mTotalLine:I

    :cond_6
    cmpl-float p1, v0, v2

    if-lez p1, :cond_7

    sub-float/2addr p2, v2

    div-float/2addr p2, v1

    mul-float/2addr p2, v3

    sub-float/2addr v2, v0

    .line 218
    iget p1, p0, Lcom/android/camera/ui/RulerView;->mPerValue1:F

    div-float/2addr v2, p1

    mul-float/2addr v2, v3

    add-float/2addr p2, v2

    iput p2, p0, Lcom/android/camera/ui/RulerView;->mOffset:F

    .line 223
    :cond_7
    iget-object p1, p0, Lcom/android/camera/ui/RulerView;->context:Landroid/content/Context;

    check-cast p1, Lcom/android/camera/CameraActivity;

    invoke-virtual {p1}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result p1

    const/16 p2, 0xb

    const/16 v0, 0x8

    if-eq p1, p2, :cond_9

    iget-object p1, p0, Lcom/android/camera/ui/RulerView;->context:Landroid/content/Context;

    check-cast p1, Lcom/android/camera/CameraActivity;

    .line 224
    invoke-virtual {p1}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result p1

    const/16 p2, 0xe

    if-eq p1, p2, :cond_9

    iget-object p1, p0, Lcom/android/camera/ui/RulerView;->context:Landroid/content/Context;

    check-cast p1, Lcom/android/camera/CameraActivity;

    .line 225
    invoke-virtual {p1}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result p1

    const/16 p2, 0x15

    if-eq p1, p2, :cond_9

    iget-object p1, p0, Lcom/android/camera/ui/RulerView;->context:Landroid/content/Context;

    check-cast p1, Lcom/android/camera/CameraActivity;

    .line 226
    invoke-virtual {p1}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result p1

    const/16 p2, 0x23

    if-eq p1, p2, :cond_9

    iget-boolean p1, p0, Lcom/android/camera/ui/RulerView;->mIsHighConfigDevice:Z

    if-eqz p1, :cond_9

    iget-object p1, p0, Lcom/android/camera/ui/RulerView;->context:Landroid/content/Context;

    check-cast p1, Lcom/android/camera/CameraActivity;

    .line 228
    invoke-virtual {p1}, Lcom/android/camera/CameraActivity;->getCurrentModule()Lcom/android/camera/CaptureModule;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/camera/CaptureModule;->isRecordingVideo()Z

    move-result p1

    if-eqz p1, :cond_8

    iget-object p1, p0, Lcom/android/camera/ui/RulerView;->context:Landroid/content/Context;

    check-cast p1, Lcom/android/camera/CameraActivity;

    .line 229
    invoke-virtual {p1}, Lcom/android/camera/CameraActivity;->getCurrentModule()Lcom/android/camera/CaptureModule;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/camera/CaptureModule;->getCameraId()I

    move-result p1

    if-eqz p1, :cond_9

    :cond_8
    iget-object p1, p0, Lcom/android/camera/ui/RulerView;->context:Landroid/content/Context;

    check-cast p1, Lcom/android/camera/CameraActivity;

    .line 230
    invoke-virtual {p1}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result p1

    if-ne p1, v0, :cond_10

    iget-object p1, p0, Lcom/android/camera/ui/RulerView;->context:Landroid/content/Context;

    check-cast p1, Lcom/android/camera/CameraActivity;

    .line 231
    invoke-virtual {p1}, Lcom/android/camera/CameraActivity;->getCurrentModule()Lcom/android/camera/CaptureModule;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/camera/CaptureModule;->getCameraId()I

    move-result p1

    if-nez p1, :cond_10

    .line 232
    :cond_9
    iget p1, p0, Lcom/android/camera/ui/RulerView;->mMaxValue:F

    iget p2, p0, Lcom/android/camera/ui/RulerView;->mMinValue:F

    sub-float v1, p1, p2

    iget v2, p0, Lcom/android/camera/ui/RulerView;->mNightPerValue:F

    div-float/2addr v1, v2

    float-to-int v1, v1

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Lcom/android/camera/ui/RulerView;->mTotalLine:I

    .line 233
    iget v1, p0, Lcom/android/camera/ui/RulerView;->mSelectorValue:F

    sub-float v3, p2, v1

    div-float/2addr v3, v2

    iget v4, p0, Lcom/android/camera/ui/RulerView;->mLineSpaceWidth:F

    mul-float/2addr v3, v4

    iput v3, p0, Lcom/android/camera/ui/RulerView;->mOffset:F

    .line 234
    iget v3, p0, Lcom/android/camera/ui/RulerView;->nightcriticalValue3:F

    cmpl-float v5, p3, v3

    if-lez v5, :cond_a

    .line 235
    iget v5, p0, Lcom/android/camera/ui/RulerView;->nightcriticalValue:F

    sub-float v6, v5, p2

    div-float/2addr v6, v2

    float-to-int v6, v6

    add-int/lit8 v6, v6, 0x1

    iget v7, p0, Lcom/android/camera/ui/RulerView;->nightcriticalValue1:F

    sub-float v5, v7, v5

    iget v8, p0, Lcom/android/camera/ui/RulerView;->mNightPerValue1:F

    div-float/2addr v5, v8

    float-to-int v5, v5

    add-int/2addr v6, v5

    add-int/lit8 v6, v6, 0x1

    iget v5, p0, Lcom/android/camera/ui/RulerView;->nightcriticalValue2:F

    sub-float v7, v5, v7

    iget v8, p0, Lcom/android/camera/ui/RulerView;->mNightPerValue2:F

    div-float/2addr v7, v8

    float-to-int v7, v7

    add-int/2addr v6, v7

    sub-float v5, v3, v5

    iget v7, p0, Lcom/android/camera/ui/RulerView;->mNightPerValue3:F

    div-float/2addr v5, v7

    float-to-int v5, v5

    add-int/2addr v6, v5

    sub-float/2addr p1, v3

    iget v5, p0, Lcom/android/camera/ui/RulerView;->mNightPerValue4:F

    div-float/2addr p1, v5

    float-to-int p1, p1

    add-int/2addr v6, p1

    iput v6, p0, Lcom/android/camera/ui/RulerView;->mTotalLine:I

    .line 243
    :cond_a
    iget p1, p0, Lcom/android/camera/ui/RulerView;->nightcriticalValue:F

    cmpl-float v5, v1, p1

    if-lez v5, :cond_b

    sub-float v5, p2, p1

    div-float/2addr v5, v2

    mul-float/2addr v5, v4

    sub-float v6, p1, v1

    .line 244
    iget v7, p0, Lcom/android/camera/ui/RulerView;->mNightPerValue1:F

    div-float/2addr v6, v7

    mul-float/2addr v6, v4

    add-float/2addr v5, v6

    iput v5, p0, Lcom/android/camera/ui/RulerView;->mOffset:F

    .line 247
    :cond_b
    iget v5, p0, Lcom/android/camera/ui/RulerView;->nightcriticalValue1:F

    cmpl-float v6, v1, v5

    if-lez v6, :cond_c

    sub-float v6, p2, p1

    div-float/2addr v6, v2

    mul-float/2addr v6, v4

    sub-float v7, p1, v5

    .line 248
    iget v8, p0, Lcom/android/camera/ui/RulerView;->mNightPerValue1:F

    div-float/2addr v7, v8

    mul-float/2addr v7, v4

    add-float/2addr v6, v7

    sub-float v7, v5, v1

    iget v8, p0, Lcom/android/camera/ui/RulerView;->mNightPerValue2:F

    div-float/2addr v7, v8

    mul-float/2addr v7, v4

    add-float/2addr v6, v7

    iput v6, p0, Lcom/android/camera/ui/RulerView;->mOffset:F

    .line 252
    :cond_c
    iget v6, p0, Lcom/android/camera/ui/RulerView;->nightcriticalValue2:F

    cmpl-float v7, v1, v6

    if-lez v7, :cond_d

    sub-float v7, p2, p1

    div-float/2addr v7, v2

    mul-float/2addr v7, v4

    sub-float v8, p1, v5

    .line 253
    iget v9, p0, Lcom/android/camera/ui/RulerView;->mNightPerValue1:F

    div-float/2addr v8, v9

    mul-float/2addr v8, v4

    add-float/2addr v7, v8

    sub-float v8, v5, v6

    iget v9, p0, Lcom/android/camera/ui/RulerView;->mNightPerValue2:F

    div-float/2addr v8, v9

    mul-float/2addr v8, v4

    add-float/2addr v7, v8

    sub-float v8, v6, v1

    iget v9, p0, Lcom/android/camera/ui/RulerView;->mNightPerValue3:F

    div-float/2addr v8, v9

    mul-float/2addr v8, v4

    add-float/2addr v7, v8

    iput v7, p0, Lcom/android/camera/ui/RulerView;->mOffset:F

    :cond_d
    cmpl-float v7, v1, v3

    if-lez v7, :cond_e

    sub-float/2addr p2, p1

    div-float/2addr p2, v2

    mul-float/2addr p2, v4

    sub-float/2addr p1, v5

    .line 259
    iget v2, p0, Lcom/android/camera/ui/RulerView;->mNightPerValue1:F

    div-float/2addr p1, v2

    mul-float/2addr p1, v4

    add-float/2addr p2, p1

    sub-float/2addr v5, v6

    iget p1, p0, Lcom/android/camera/ui/RulerView;->mNightPerValue2:F

    div-float/2addr v5, p1

    mul-float/2addr v5, v4

    add-float/2addr p2, v5

    sub-float/2addr v6, v3

    iget p1, p0, Lcom/android/camera/ui/RulerView;->mNightPerValue3:F

    div-float/2addr v6, p1

    mul-float/2addr v6, v4

    add-float/2addr p2, v6

    sub-float/2addr v3, v1

    iget p1, p0, Lcom/android/camera/ui/RulerView;->mNightPerValue4:F

    div-float/2addr v3, p1

    mul-float/2addr v3, v4

    add-float/2addr p2, v3

    iput p2, p0, Lcom/android/camera/ui/RulerView;->mOffset:F

    .line 265
    :cond_e
    iget-object p1, p0, Lcom/android/camera/ui/RulerView;->context:Landroid/content/Context;

    check-cast p1, Lcom/android/camera/CameraActivity;

    invoke-virtual {p1}, Lcom/android/camera/CameraActivity;->isLowBatteryStatus()Z

    move-result p1

    if-eqz p1, :cond_10

    .line 266
    iget p1, p0, Lcom/android/camera/ui/RulerView;->mMaxValue:F

    iget p2, p0, Lcom/android/camera/ui/RulerView;->mMinValue:F

    sub-float v1, p1, p2

    iget v2, p0, Lcom/android/camera/ui/RulerView;->lowbatteryPerValue:F

    div-float/2addr v1, v2

    float-to-int v1, v1

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Lcom/android/camera/ui/RulerView;->mTotalLine:I

    .line 267
    iget v1, p0, Lcom/android/camera/ui/RulerView;->mSelectorValue:F

    sub-float v3, p2, v1

    div-float/2addr v3, v2

    iget v4, p0, Lcom/android/camera/ui/RulerView;->mLineSpaceWidth:F

    mul-float/2addr v3, v4

    iput v3, p0, Lcom/android/camera/ui/RulerView;->mOffset:F

    .line 268
    iget v3, p0, Lcom/android/camera/ui/RulerView;->lowbatterycriticalValue:F

    cmpl-float v5, p3, v3

    if-lez v5, :cond_f

    sub-float v5, v3, p2

    div-float/2addr v5, v2

    float-to-int v5, v5

    add-int/lit8 v5, v5, 0x1

    sub-float/2addr p1, v3

    .line 269
    iget v6, p0, Lcom/android/camera/ui/RulerView;->lowbatteryPerValue1:F

    div-float/2addr p1, v6

    float-to-int p1, p1

    add-int/2addr v5, p1

    iput v5, p0, Lcom/android/camera/ui/RulerView;->mTotalLine:I

    :cond_f
    cmpl-float p1, v1, v3

    if-lez p1, :cond_10

    sub-float/2addr p2, v3

    div-float/2addr p2, v2

    mul-float/2addr p2, v4

    sub-float/2addr v3, v1

    .line 274
    iget p1, p0, Lcom/android/camera/ui/RulerView;->lowbatteryPerValue1:F

    div-float/2addr v3, p1

    mul-float/2addr v3, v4

    add-float/2addr p2, v3

    iput p2, p0, Lcom/android/camera/ui/RulerView;->mOffset:F

    .line 279
    :cond_10
    iget-object p1, p0, Lcom/android/camera/ui/RulerView;->context:Landroid/content/Context;

    check-cast p1, Lcom/android/camera/CameraActivity;

    invoke-virtual {p1}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result p1

    const/4 p2, 0x2

    if-ne p1, v0, :cond_11

    iget-object p1, p0, Lcom/android/camera/ui/RulerView;->context:Landroid/content/Context;

    check-cast p1, Lcom/android/camera/CameraActivity;

    .line 280
    invoke-virtual {p1}, Lcom/android/camera/CameraActivity;->getCurrentModule()Lcom/android/camera/CaptureModule;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/camera/CaptureModule;->getCameraId()I

    move-result p1

    if-eq p1, p2, :cond_12

    :cond_11
    iget-object p1, p0, Lcom/android/camera/ui/RulerView;->context:Landroid/content/Context;

    check-cast p1, Lcom/android/camera/CameraActivity;

    .line 281
    invoke-virtual {p1}, Lcom/android/camera/CameraActivity;->getCurrentModule()Lcom/android/camera/CaptureModule;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/camera/CaptureModule;->isRecordingVideo()Z

    move-result p1

    if-eqz p1, :cond_13

    iget-object p1, p0, Lcom/android/camera/ui/RulerView;->context:Landroid/content/Context;

    check-cast p1, Lcom/android/camera/CameraActivity;

    .line 282
    invoke-virtual {p1}, Lcom/android/camera/CameraActivity;->getCurrentModule()Lcom/android/camera/CaptureModule;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/camera/CaptureModule;->getCameraId()I

    move-result p1

    if-ne p1, p2, :cond_13

    .line 283
    :cond_12
    iget p1, p0, Lcom/android/camera/ui/RulerView;->mMaxValue:F

    iget p2, p0, Lcom/android/camera/ui/RulerView;->mMinValue:F

    sub-float/2addr p1, p2

    iget v0, p0, Lcom/android/camera/ui/RulerView;->manulwidePerValue:F

    div-float/2addr p1, v0

    float-to-int p1, p1

    add-int/lit8 p1, p1, 0x1

    iput p1, p0, Lcom/android/camera/ui/RulerView;->mTotalLine:I

    .line 284
    iget p1, p0, Lcom/android/camera/ui/RulerView;->mSelectorValue:F

    sub-float/2addr p2, p1

    div-float/2addr p2, v0

    iget p1, p0, Lcom/android/camera/ui/RulerView;->mLineSpaceWidth:F

    mul-float/2addr p2, p1

    iput p2, p0, Lcom/android/camera/ui/RulerView;->mOffset:F

    .line 286
    :cond_13
    iget-object p1, p0, Lcom/android/camera/ui/RulerView;->context:Landroid/content/Context;

    check-cast p1, Lcom/android/camera/CameraActivity;

    invoke-virtual {p1}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result p1

    const/16 p2, 0x20

    if-ne p1, p2, :cond_17

    .line 287
    iget p1, p0, Lcom/android/camera/ui/RulerView;->mMaxValue:F

    iget p2, p0, Lcom/android/camera/ui/RulerView;->mMinValue:F

    sub-float v0, p1, p2

    iget v1, p0, Lcom/android/camera/ui/RulerView;->mslowPerValue:F

    div-float/2addr v0, v1

    float-to-int v0, v0

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/android/camera/ui/RulerView;->mTotalLine:I

    .line 288
    iget v0, p0, Lcom/android/camera/ui/RulerView;->mSelectorValue:F

    sub-float v2, p2, v0

    div-float/2addr v2, v1

    iget v3, p0, Lcom/android/camera/ui/RulerView;->mLineSpaceWidth:F

    mul-float/2addr v2, v3

    iput v2, p0, Lcom/android/camera/ui/RulerView;->mOffset:F

    .line 289
    iget v2, p0, Lcom/android/camera/ui/RulerView;->slowcriticalValue2:F

    cmpl-float p3, p3, v2

    if-lez p3, :cond_14

    .line 290
    iget p3, p0, Lcom/android/camera/ui/RulerView;->slowcriticalValue:F

    sub-float v4, p3, p2

    div-float/2addr v4, v1

    float-to-int v4, v4

    add-int/lit8 v4, v4, 0x1

    iget v5, p0, Lcom/android/camera/ui/RulerView;->slowcriticalValue1:F

    sub-float p3, v5, p3

    iget v6, p0, Lcom/android/camera/ui/RulerView;->mslowPerValue1:F

    div-float/2addr p3, v6

    float-to-int p3, p3

    add-int/2addr v4, p3

    add-int/lit8 v4, v4, 0x1

    sub-float p3, v2, v5

    iget v5, p0, Lcom/android/camera/ui/RulerView;->mslowPerValue2:F

    div-float/2addr p3, v5

    float-to-int p3, p3

    add-int/2addr v4, p3

    add-int/lit8 v4, v4, 0x1

    sub-float/2addr p1, v2

    iget p3, p0, Lcom/android/camera/ui/RulerView;->mslowPerValue3:F

    div-float/2addr p1, p3

    float-to-int p1, p1

    add-int/2addr v4, p1

    iput v4, p0, Lcom/android/camera/ui/RulerView;->mTotalLine:I

    .line 296
    :cond_14
    iget p1, p0, Lcom/android/camera/ui/RulerView;->slowcriticalValue:F

    cmpl-float p3, v0, p1

    if-lez p3, :cond_15

    sub-float p3, p2, p1

    div-float/2addr p3, v1

    mul-float/2addr p3, v3

    sub-float v4, p1, v0

    .line 297
    iget v5, p0, Lcom/android/camera/ui/RulerView;->mslowPerValue1:F

    div-float/2addr v4, v5

    mul-float/2addr v4, v3

    add-float/2addr p3, v4

    iput p3, p0, Lcom/android/camera/ui/RulerView;->mOffset:F

    .line 300
    :cond_15
    iget p3, p0, Lcom/android/camera/ui/RulerView;->slowcriticalValue1:F

    cmpl-float v4, v0, p3

    if-lez v4, :cond_16

    sub-float v4, p2, p1

    div-float/2addr v4, v1

    mul-float/2addr v4, v3

    sub-float v5, p1, p3

    .line 301
    iget v6, p0, Lcom/android/camera/ui/RulerView;->mslowPerValue1:F

    div-float/2addr v5, v6

    mul-float/2addr v5, v3

    add-float/2addr v4, v5

    sub-float v5, p3, v0

    iget v6, p0, Lcom/android/camera/ui/RulerView;->mslowPerValue2:F

    div-float/2addr v5, v6

    mul-float/2addr v5, v3

    add-float/2addr v4, v5

    iput v4, p0, Lcom/android/camera/ui/RulerView;->mOffset:F

    :cond_16
    cmpl-float v4, v0, v2

    if-lez v4, :cond_17

    sub-float/2addr p2, p1

    div-float/2addr p2, v1

    mul-float/2addr p2, v3

    sub-float/2addr p1, p3

    .line 306
    iget v1, p0, Lcom/android/camera/ui/RulerView;->mslowPerValue1:F

    div-float/2addr p1, v1

    mul-float/2addr p1, v3

    add-float/2addr p2, p1

    sub-float/2addr p3, v2

    iget p1, p0, Lcom/android/camera/ui/RulerView;->mslowPerValue2:F

    div-float/2addr p3, p1

    mul-float/2addr p3, v3

    add-float/2addr p2, p3

    sub-float/2addr v2, v0

    iget p1, p0, Lcom/android/camera/ui/RulerView;->mslowPerValue3:F

    div-float/2addr v2, p1

    mul-float/2addr v2, v3

    add-float/2addr p2, v2

    iput p2, p0, Lcom/android/camera/ui/RulerView;->mOffset:F

    .line 313
    :cond_17
    iget p1, p0, Lcom/android/camera/ui/RulerView;->mTotalLine:I

    add-int/lit8 p1, p1, -0x1

    neg-int p1, p1

    int-to-float p1, p1

    iget p2, p0, Lcom/android/camera/ui/RulerView;->mLineSpaceWidth:F

    mul-float/2addr p1, p2

    float-to-int p1, p1

    iput p1, p0, Lcom/android/camera/ui/RulerView;->mMaxOffset:I

    .line 314
    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    return-void
.end method
