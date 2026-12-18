.class public Lcom/android/camera/ui/ZoomRenderer;
.super Lcom/android/camera/ui/OverlayRenderer;
.source "ZoomRenderer.java"

# interfaces
.implements Landroid/view/ScaleGestureDetector$OnScaleGestureListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/camera/ui/ZoomRenderer$OnZoomChangedListener;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "CAM_Zoom"


# instance fields
.field private mCamera2:Z

.field private mCenterX:I

.field private mCenterY:I

.field private mCircleSize:F

.field private mContext:Landroid/content/Context;

.field private mDetector:Landroid/view/ScaleGestureDetector;

.field private mInnerStroke:I

.field private mListener:Lcom/android/camera/ui/ZoomRenderer$OnZoomChangedListener;

.field private mMaxCircle:F

.field private mMaxZoom:I

.field private mMinCircle:F

.field private mMinZoom:I

.field private mOrientation:I

.field private mOuterStroke:I

.field private mPaint:Landroid/graphics/Paint;

.field private mTextBounds:Landroid/graphics/Rect;

.field private mTextPaint:Landroid/graphics/Paint;

.field private mZoomFraction:I

.field private mZoomMaxValue:F

.field private mZoomMinValue:F

.field private mZoomSig:I


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 3

    .line 69
    invoke-direct {p0}, Lcom/android/camera/ui/OverlayRenderer;-><init>()V

    const/4 v0, 0x0

    .line 57
    iput-boolean v0, p0, Lcom/android/camera/ui/ZoomRenderer;->mCamera2:Z

    .line 70
    iput-object p1, p0, Lcom/android/camera/ui/ZoomRenderer;->mContext:Landroid/content/Context;

    .line 71
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    .line 72
    new-instance v1, Landroid/graphics/Paint;

    invoke-direct {v1}, Landroid/graphics/Paint;-><init>()V

    iput-object v1, p0, Lcom/android/camera/ui/ZoomRenderer;->mPaint:Landroid/graphics/Paint;

    const/4 v2, 0x1

    .line 73
    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 74
    iget-object v1, p0, Lcom/android/camera/ui/ZoomRenderer;->mPaint:Landroid/graphics/Paint;

    const/4 v2, -0x1

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 75
    iget-object v1, p0, Lcom/android/camera/ui/ZoomRenderer;->mPaint:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 76
    new-instance v1, Landroid/graphics/Paint;

    iget-object v2, p0, Lcom/android/camera/ui/ZoomRenderer;->mPaint:Landroid/graphics/Paint;

    invoke-direct {v1, v2}, Landroid/graphics/Paint;-><init>(Landroid/graphics/Paint;)V

    iput-object v1, p0, Lcom/android/camera/ui/ZoomRenderer;->mTextPaint:Landroid/graphics/Paint;

    .line 77
    sget-object v2, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 78
    iget-object v1, p0, Lcom/android/camera/ui/ZoomRenderer;->mTextPaint:Landroid/graphics/Paint;

    const v2, 0x7f0704e1

    invoke-virtual {p1, v2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 79
    iget-object v1, p0, Lcom/android/camera/ui/ZoomRenderer;->mTextPaint:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 80
    iget-object v1, p0, Lcom/android/camera/ui/ZoomRenderer;->mTextPaint:Landroid/graphics/Paint;

    const/16 v2, 0xc0

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setAlpha(I)V

    const v1, 0x7f07016c

    .line 81
    invoke-virtual {p1, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v1

    iput v1, p0, Lcom/android/camera/ui/ZoomRenderer;->mInnerStroke:I

    const v1, 0x7f07016d

    .line 82
    invoke-virtual {p1, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v1

    iput v1, p0, Lcom/android/camera/ui/ZoomRenderer;->mOuterStroke:I

    .line 83
    iget-object v1, p0, Lcom/android/camera/ui/ZoomRenderer;->mContext:Landroid/content/Context;

    check-cast v1, Lcom/android/camera/CameraActivity;

    new-instance v2, Lcom/android/camera/ui/ZoomRenderer$1;

    invoke-direct {v2, p0}, Lcom/android/camera/ui/ZoomRenderer$1;-><init>(Lcom/android/camera/ui/ZoomRenderer;)V

    invoke-virtual {v1, v2}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    const v1, 0x7f0704e3

    .line 88
    invoke-virtual {p1, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p1

    int-to-float p1, p1

    iput p1, p0, Lcom/android/camera/ui/ZoomRenderer;->mMinCircle:F

    .line 89
    new-instance p1, Landroid/graphics/Rect;

    invoke-direct {p1}, Landroid/graphics/Rect;-><init>()V

    iput-object p1, p0, Lcom/android/camera/ui/ZoomRenderer;->mTextBounds:Landroid/graphics/Rect;

    .line 90
    invoke-virtual {p0, v0}, Lcom/android/camera/ui/OverlayRenderer;->setVisible(Z)V

    return-void
.end method

.method static synthetic access$002(Lcom/android/camera/ui/ZoomRenderer;Landroid/view/ScaleGestureDetector;)Landroid/view/ScaleGestureDetector;
    .locals 0

    .line 34
    iput-object p1, p0, Lcom/android/camera/ui/ZoomRenderer;->mDetector:Landroid/view/ScaleGestureDetector;

    return-object p1
.end method

.method static synthetic access$100(Lcom/android/camera/ui/ZoomRenderer;)Landroid/content/Context;
    .locals 0

    .line 34
    iget-object p0, p0, Lcom/android/camera/ui/ZoomRenderer;->mContext:Landroid/content/Context;

    return-object p0
.end method

.method public static getZoomMinValue(Landroid/content/Context;)F
    .locals 1

    .line 110
    check-cast p0, Lcom/android/camera/CameraActivity;

    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getCurrentModule()Lcom/android/camera/CaptureModule;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/camera/CaptureModule;->getCameraId()I

    move-result p0

    const/4 v0, 0x2

    if-ne p0, v0, :cond_0

    const/high16 p0, 0x3f000000    # 0.5f

    goto :goto_0

    :cond_0
    const/high16 p0, 0x3f800000    # 1.0f

    :goto_0
    return p0
.end method


# virtual methods
.method public getZoomMinValue()F
    .locals 0

    .line 105
    iget p0, p0, Lcom/android/camera/ui/ZoomRenderer;->mZoomMinValue:F

    return p0
.end method

.method public isScaling()Z
    .locals 0

    .line 154
    iget-object p0, p0, Lcom/android/camera/ui/ZoomRenderer;->mDetector:Landroid/view/ScaleGestureDetector;

    invoke-virtual {p0}, Landroid/view/ScaleGestureDetector;->isInProgress()Z

    move-result p0

    return p0
.end method

.method public layout(IIII)V
    .locals 0

    .line 146
    invoke-super {p0, p1, p2, p3, p4}, Lcom/android/camera/ui/OverlayRenderer;->layout(IIII)V

    sub-int/2addr p3, p1

    .line 147
    div-int/lit8 p3, p3, 0x2

    iput p3, p0, Lcom/android/camera/ui/ZoomRenderer;->mCenterX:I

    sub-int/2addr p4, p2

    .line 148
    div-int/lit8 p4, p4, 0x2

    iput p4, p0, Lcom/android/camera/ui/ZoomRenderer;->mCenterY:I

    .line 149
    invoke-virtual {p0}, Lcom/android/camera/ui/OverlayRenderer;->getWidth()I

    move-result p1

    invoke-virtual {p0}, Lcom/android/camera/ui/OverlayRenderer;->getHeight()I

    move-result p2

    invoke-static {p1, p2}, Ljava/lang/Math;->min(II)I

    move-result p1

    int-to-float p1, p1

    .line 150
    iget p2, p0, Lcom/android/camera/ui/ZoomRenderer;->mMinCircle:F

    sub-float/2addr p1, p2

    const/high16 p2, 0x40000000    # 2.0f

    div-float/2addr p1, p2

    iput p1, p0, Lcom/android/camera/ui/ZoomRenderer;->mMaxCircle:F

    return-void
.end method

.method public onDraw(Landroid/graphics/Canvas;)V
    .locals 0

    .line 0
    return-void
.end method

.method public onScale(Landroid/view/ScaleGestureDetector;)Z
    .locals 17

    move-object/from16 v0, p0

    .line 176
    iget-object v1, v0, Lcom/android/camera/ui/ZoomRenderer;->mContext:Landroid/content/Context;

    check-cast v1, Lcom/android/camera/CameraActivity;

    invoke-virtual {v1}, Lcom/android/camera/CameraActivity;->isSwitchingMode()Z

    move-result v1

    const/4 v2, 0x1

    if-eqz v1, :cond_0

    return v2

    .line 177
    :cond_0
    iget-object v1, v0, Lcom/android/camera/ui/ZoomRenderer;->mContext:Landroid/content/Context;

    check-cast v1, Lcom/android/camera/CameraActivity;

    invoke-virtual {v1}, Lcom/android/camera/CameraActivity;->getCurrentModule()Lcom/android/camera/CaptureModule;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/camera/CaptureModule;->getCameraId()I

    move-result v1

    const/4 v3, 0x3

    if-ne v1, v3, :cond_1

    return v2

    .line 178
    :cond_1
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v1

    const-string v3, "pref_camera2_moto_zoom_state_key"

    invoke-virtual {v1, v3}, Lcom/android/camera/SettingsManager;->getValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 179
    invoke-virtual/range {p1 .. p1}, Landroid/view/ScaleGestureDetector;->getScaleFactor()F

    move-result v3

    const/high16 v4, 0x42c80000    # 100.0f

    mul-float/2addr v3, v4

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    int-to-float v3, v3

    div-float/2addr v3, v4

    .line 180
    iget v4, v0, Lcom/android/camera/ui/ZoomRenderer;->mCircleSize:F

    mul-float/2addr v4, v3

    .line 181
    iget v5, v0, Lcom/android/camera/ui/ZoomRenderer;->mMinCircle:F

    invoke-static {v5, v4}, Ljava/lang/Math;->max(FF)F

    move-result v4

    .line 182
    iget v5, v0, Lcom/android/camera/ui/ZoomRenderer;->mMaxCircle:F

    invoke-static {v5, v4}, Ljava/lang/Math;->min(FF)F

    move-result v4

    .line 183
    invoke-static {}, Lcom/android/camera/util/CameraUtil;->isHighConfigDevice()Z

    move-result v5

    const-string v6, "zoom"

    if-eqz v5, :cond_2

    iget v5, v0, Lcom/android/camera/ui/ZoomRenderer;->mMinCircle:F

    cmpl-float v5, v4, v5

    if-nez v5, :cond_2

    .line 184
    invoke-virtual {v6, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_2

    const/high16 v4, 0x3f800000    # 1.0f

    .line 185
    invoke-virtual {v0, v4}, Lcom/android/camera/ui/ZoomRenderer;->setZoom(F)V

    .line 186
    iget v4, v0, Lcom/android/camera/ui/ZoomRenderer;->mCircleSize:F

    mul-float/2addr v4, v3

    .line 189
    :cond_2
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "hsh mCircleSize = "

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v5, v0, Lcom/android/camera/ui/ZoomRenderer;->mCircleSize:F

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v5, " circle = "

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v5, "CAM_Zoom"

    invoke-static {v5, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 190
    iget-object v3, v0, Lcom/android/camera/ui/ZoomRenderer;->mListener:Lcom/android/camera/ui/ZoomRenderer$OnZoomChangedListener;

    if-eqz v3, :cond_a

    iget v5, v0, Lcom/android/camera/ui/ZoomRenderer;->mCircleSize:F

    cmpl-float v5, v4, v5

    if-eqz v5, :cond_a

    .line 191
    iput v4, v0, Lcom/android/camera/ui/ZoomRenderer;->mCircleSize:F

    .line 192
    iget-boolean v5, v0, Lcom/android/camera/ui/ZoomRenderer;->mCamera2:Z

    if-eqz v5, :cond_8

    .line 193
    invoke-static {}, Lcom/android/camera/util/CameraUtil;->isHighConfigDevice()Z

    move-result v3

    const-string v4, "wide"

    if-eqz v3, :cond_3

    iget-object v3, v0, Lcom/android/camera/ui/ZoomRenderer;->mContext:Landroid/content/Context;

    check-cast v3, Lcom/android/camera/CameraActivity;

    .line 194
    invoke-virtual {v3}, Lcom/android/camera/CameraActivity;->getCurrentModule()Lcom/android/camera/CaptureModule;

    move-result-object v3

    invoke-virtual {v3}, Lcom/android/camera/CaptureModule;->isRecordingVideo()Z

    move-result v3

    if-eqz v3, :cond_3

    .line 195
    invoke-virtual {v4, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_3

    const v3, 0x3f666666    # 0.9f

    iput v3, v0, Lcom/android/camera/ui/ZoomRenderer;->mZoomMaxValue:F

    .line 196
    :cond_3
    iget v3, v0, Lcom/android/camera/ui/ZoomRenderer;->mZoomMinValue:F

    iget v5, v0, Lcom/android/camera/ui/ZoomRenderer;->mZoomMaxValue:F

    sub-float/2addr v5, v3

    iget v7, v0, Lcom/android/camera/ui/ZoomRenderer;->mCircleSize:F

    iget v8, v0, Lcom/android/camera/ui/ZoomRenderer;->mMinCircle:F

    sub-float/2addr v7, v8

    mul-float/2addr v5, v7

    iget v7, v0, Lcom/android/camera/ui/ZoomRenderer;->mMaxCircle:F

    sub-float/2addr v7, v8

    div-float/2addr v5, v7

    add-float/2addr v3, v5

    .line 199
    invoke-static {}, Lcom/android/camera/util/CameraUtil;->isHighConfigDevice()Z

    move-result v5

    const-wide/high16 v7, 0x3ff0000000000000L    # 1.0

    const-wide v9, 0x3feff7ced916872bL    # 0.999

    const-wide/16 v11, 0x0

    if-eqz v5, :cond_5

    if-eqz v1, :cond_5

    .line 201
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v5

    invoke-virtual {v5}, Lcom/android/camera/SettingsManager;->isSupportZoomViewModule()Z

    move-result v5

    if-eqz v5, :cond_5

    float-to-double v13, v3

    sub-double v15, v13, v9

    cmpl-double v5, v15, v11

    if-lez v5, :cond_4

    .line 202
    invoke-virtual {v6, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_4

    .line 203
    iget-object v5, v0, Lcom/android/camera/ui/ZoomRenderer;->mListener:Lcom/android/camera/ui/ZoomRenderer$OnZoomChangedListener;

    invoke-interface {v5, v3}, Lcom/android/camera/ui/ZoomRenderer$OnZoomChangedListener;->onZoomValueChanged(F)V

    goto :goto_0

    :cond_4
    sub-double/2addr v13, v7

    cmpg-double v5, v13, v11

    if-gtz v5, :cond_6

    .line 204
    invoke-virtual {v4, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_6

    .line 205
    iget-object v5, v0, Lcom/android/camera/ui/ZoomRenderer;->mListener:Lcom/android/camera/ui/ZoomRenderer$OnZoomChangedListener;

    invoke-interface {v5, v3}, Lcom/android/camera/ui/ZoomRenderer$OnZoomChangedListener;->onZoomValueChanged(F)V

    goto :goto_0

    .line 208
    :cond_5
    iget-object v5, v0, Lcom/android/camera/ui/ZoomRenderer;->mListener:Lcom/android/camera/ui/ZoomRenderer$OnZoomChangedListener;

    invoke-interface {v5, v3}, Lcom/android/camera/ui/ZoomRenderer$OnZoomChangedListener;->onZoomValueChanged(F)V

    .line 210
    :cond_6
    :goto_0
    invoke-static {}, Lcom/android/camera/util/CameraUtil;->isHighConfigDevice()Z

    move-result v5

    if-eqz v5, :cond_9

    if-eqz v1, :cond_9

    .line 212
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v5

    invoke-virtual {v5}, Lcom/android/camera/SettingsManager;->isSupportZoomViewModule()Z

    move-result v5

    if-eqz v5, :cond_9

    iget-object v5, v0, Lcom/android/camera/ui/ZoomRenderer;->mContext:Landroid/content/Context;

    check-cast v5, Lcom/android/camera/CameraActivity;

    .line 213
    invoke-virtual {v5}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result v5

    const/16 v13, 0x8

    if-eq v5, v13, :cond_9

    float-to-double v13, v3

    sub-double v9, v13, v9

    cmpl-double v3, v9, v11

    if-lez v3, :cond_7

    .line 214
    invoke-virtual {v6, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_7

    iget-object v3, v0, Lcom/android/camera/ui/ZoomRenderer;->mContext:Landroid/content/Context;

    check-cast v3, Lcom/android/camera/CameraActivity;

    .line 215
    invoke-virtual {v3}, Lcom/android/camera/CameraActivity;->getCurrentModule()Lcom/android/camera/CaptureModule;

    move-result-object v3

    invoke-virtual {v3}, Lcom/android/camera/CaptureModule;->isRecordingVideo()Z

    move-result v3

    if-nez v3, :cond_7

    .line 216
    iget-object v1, v0, Lcom/android/camera/ui/ZoomRenderer;->mContext:Landroid/content/Context;

    check-cast v1, Lcom/android/camera/CameraActivity;

    invoke-virtual {v1}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object v1

    invoke-virtual {v1, v6}, Lcom/android/camera/CaptureUI;->updateZoomState(Ljava/lang/String;)V

    goto :goto_1

    :cond_7
    sub-double/2addr v13, v7

    cmpg-double v3, v13, v11

    if-gtz v3, :cond_9

    .line 217
    invoke-virtual {v4, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_9

    iget-object v1, v0, Lcom/android/camera/ui/ZoomRenderer;->mContext:Landroid/content/Context;

    check-cast v1, Lcom/android/camera/CameraActivity;

    .line 218
    invoke-virtual {v1}, Lcom/android/camera/CameraActivity;->getCurrentModule()Lcom/android/camera/CaptureModule;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/camera/CaptureModule;->isRecordingVideo()Z

    move-result v1

    if-nez v1, :cond_9

    .line 219
    iget-object v1, v0, Lcom/android/camera/ui/ZoomRenderer;->mContext:Landroid/content/Context;

    check-cast v1, Lcom/android/camera/CameraActivity;

    invoke-virtual {v1}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object v1

    invoke-virtual {v1, v4}, Lcom/android/camera/CaptureUI;->updateZoomState(Ljava/lang/String;)V

    goto :goto_1

    .line 223
    :cond_8
    iget v1, v0, Lcom/android/camera/ui/ZoomRenderer;->mMinZoom:I

    iget v5, v0, Lcom/android/camera/ui/ZoomRenderer;->mMinCircle:F

    sub-float/2addr v4, v5

    iget v6, v0, Lcom/android/camera/ui/ZoomRenderer;->mMaxZoom:I

    sub-int/2addr v6, v1

    int-to-float v6, v6

    mul-float/2addr v4, v6

    iget v6, v0, Lcom/android/camera/ui/ZoomRenderer;->mMaxCircle:F

    sub-float/2addr v6, v5

    div-float/2addr v4, v6

    float-to-int v4, v4

    add-int/2addr v1, v4

    .line 225
    invoke-interface {v3, v1}, Lcom/android/camera/ui/ZoomRenderer$OnZoomChangedListener;->onZoomValueChanged(I)V

    .line 227
    :cond_9
    :goto_1
    invoke-virtual/range {p0 .. p0}, Lcom/android/camera/ui/OverlayRenderer;->update()V

    :cond_a
    return v2
.end method

.method public onScaleBegin(Landroid/view/ScaleGestureDetector;)Z
    .locals 1

    const/4 p1, 0x1

    .line 234
    invoke-virtual {p0, p1}, Lcom/android/camera/ui/OverlayRenderer;->setVisible(Z)V

    .line 235
    iget-object v0, p0, Lcom/android/camera/ui/ZoomRenderer;->mListener:Lcom/android/camera/ui/ZoomRenderer$OnZoomChangedListener;

    if-eqz v0, :cond_0

    .line 236
    invoke-interface {v0}, Lcom/android/camera/ui/ZoomRenderer$OnZoomChangedListener;->onZoomStart()V

    .line 238
    :cond_0
    invoke-virtual {p0}, Lcom/android/camera/ui/OverlayRenderer;->update()V

    return p1
.end method

.method public onScaleEnd(Landroid/view/ScaleGestureDetector;)V
    .locals 0

    const/4 p1, 0x0

    .line 244
    invoke-virtual {p0, p1}, Lcom/android/camera/ui/OverlayRenderer;->setVisible(Z)V

    .line 245
    iget-object p0, p0, Lcom/android/camera/ui/ZoomRenderer;->mListener:Lcom/android/camera/ui/ZoomRenderer$OnZoomChangedListener;

    if-eqz p0, :cond_0

    .line 246
    invoke-interface {p0}, Lcom/android/camera/ui/ZoomRenderer$OnZoomChangedListener;->onZoomEnd()V

    :cond_0
    return-void
.end method

.method public onScaleStepResize(Z)V
    .locals 5

    .line 257
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "hsh onScaleStepResize = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v2, " ((CameraActivity)mContext).getInAudioRecording() = "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/android/camera/ui/ZoomRenderer;->mContext:Landroid/content/Context;

    check-cast v2, Lcom/android/camera/CameraActivity;

    invoke-virtual {v2}, Lcom/android/camera/CameraActivity;->getInAudioRecording()Z

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v2, "CAM_Zoom"

    invoke-static {v2, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 258
    iget-object v0, p0, Lcom/android/camera/ui/ZoomRenderer;->mContext:Landroid/content/Context;

    check-cast v0, Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getInAudioRecording()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 263
    :cond_0
    iget v0, p0, Lcom/android/camera/ui/ZoomRenderer;->mMaxCircle:F

    iget v3, p0, Lcom/android/camera/ui/ZoomRenderer;->mMinCircle:F

    sub-float/2addr v0, v3

    const/high16 v4, 0x41200000    # 10.0f

    div-float/2addr v0, v4

    if-eqz p1, :cond_1

    .line 265
    iget p1, p0, Lcom/android/camera/ui/ZoomRenderer;->mCircleSize:F

    add-float/2addr p1, v0

    goto :goto_0

    .line 267
    :cond_1
    iget p1, p0, Lcom/android/camera/ui/ZoomRenderer;->mCircleSize:F

    sub-float/2addr p1, v0

    :goto_0
    float-to-int p1, p1

    int-to-float p1, p1

    .line 269
    invoke-static {v3, p1}, Ljava/lang/Math;->max(FF)F

    move-result p1

    .line 270
    iget v0, p0, Lcom/android/camera/ui/ZoomRenderer;->mMaxCircle:F

    invoke-static {v0, p1}, Ljava/lang/Math;->min(FF)F

    move-result p1

    .line 271
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/camera/ui/ZoomRenderer;->mListener:Lcom/android/camera/ui/ZoomRenderer$OnZoomChangedListener;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, " mCircleSize = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/camera/ui/ZoomRenderer;->mCircleSize:F

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v1, " circle = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 272
    iget-object v0, p0, Lcom/android/camera/ui/ZoomRenderer;->mListener:Lcom/android/camera/ui/ZoomRenderer$OnZoomChangedListener;

    if-eqz v0, :cond_3

    float-to-int p1, p1

    int-to-float p1, p1

    iget v1, p0, Lcom/android/camera/ui/ZoomRenderer;->mCircleSize:F

    cmpl-float v1, p1, v1

    if-eqz v1, :cond_3

    iget v1, p0, Lcom/android/camera/ui/ZoomRenderer;->mMaxCircle:F

    iget v2, p0, Lcom/android/camera/ui/ZoomRenderer;->mMinCircle:F

    sub-float v3, v1, v2

    const/4 v4, 0x0

    cmpl-float v3, v3, v4

    if-eqz v3, :cond_3

    .line 274
    iput p1, p0, Lcom/android/camera/ui/ZoomRenderer;->mCircleSize:F

    .line 275
    iget v3, p0, Lcom/android/camera/ui/ZoomRenderer;->mZoomMinValue:F

    iget v4, p0, Lcom/android/camera/ui/ZoomRenderer;->mZoomMaxValue:F

    sub-float/2addr v4, v3

    sub-float/2addr p1, v2

    mul-float/2addr v4, p1

    sub-float/2addr v1, v2

    div-float/2addr v4, v1

    add-float/2addr v3, v4

    if-eqz v0, :cond_2

    .line 278
    invoke-interface {v0}, Lcom/android/camera/ui/ZoomRenderer$OnZoomChangedListener;->onZoomStart()V

    .line 279
    iget-object p1, p0, Lcom/android/camera/ui/ZoomRenderer;->mListener:Lcom/android/camera/ui/ZoomRenderer$OnZoomChangedListener;

    invoke-interface {p1, v3}, Lcom/android/camera/ui/ZoomRenderer$OnZoomChangedListener;->onZoomValueChanged(F)V

    .line 280
    iget-object p1, p0, Lcom/android/camera/ui/ZoomRenderer;->mListener:Lcom/android/camera/ui/ZoomRenderer$OnZoomChangedListener;

    invoke-interface {p1}, Lcom/android/camera/ui/ZoomRenderer$OnZoomChangedListener;->onZoomEnd()V

    .line 282
    :cond_2
    invoke-virtual {p0}, Lcom/android/camera/ui/OverlayRenderer;->update()V

    :cond_3
    return-void
.end method

.method public setOnZoomChangeListener(Lcom/android/camera/ui/ZoomRenderer$OnZoomChangedListener;)V
    .locals 0

    .line 141
    iput-object p1, p0, Lcom/android/camera/ui/ZoomRenderer;->mListener:Lcom/android/camera/ui/ZoomRenderer$OnZoomChangedListener;

    return-void
.end method

.method public setOrientation(I)V
    .locals 2

    .line 251
    iput p1, p0, Lcom/android/camera/ui/ZoomRenderer;->mOrientation:I

    const/16 v0, 0x10e

    const/16 v1, 0x5a

    if-ne p1, v1, :cond_0

    .line 252
    iput v0, p0, Lcom/android/camera/ui/ZoomRenderer;->mOrientation:I

    goto :goto_0

    :cond_0
    if-ne p1, v0, :cond_1

    .line 253
    iput v1, p0, Lcom/android/camera/ui/ZoomRenderer;->mOrientation:I

    :cond_1
    :goto_0
    return-void
.end method

.method public setZoom(F)V
    .locals 3

    const/4 v0, 0x1

    .line 127
    iput-boolean v0, p0, Lcom/android/camera/ui/ZoomRenderer;->mCamera2:Z

    const/high16 v0, 0x41200000    # 10.0f

    mul-float/2addr v0, p1

    .line 128
    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v1

    div-int/lit8 v1, v1, 0xa

    iput v1, p0, Lcom/android/camera/ui/ZoomRenderer;->mZoomSig:I

    .line 129
    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    rem-int/lit8 v0, v0, 0xa

    iput v0, p0, Lcom/android/camera/ui/ZoomRenderer;->mZoomFraction:I

    .line 130
    iget v0, p0, Lcom/android/camera/ui/ZoomRenderer;->mMinCircle:F

    iget v1, p0, Lcom/android/camera/ui/ZoomRenderer;->mMaxCircle:F

    sub-float/2addr v1, v0

    iget v2, p0, Lcom/android/camera/ui/ZoomRenderer;->mZoomMinValue:F

    sub-float/2addr p1, v2

    mul-float/2addr v1, p1

    iget p1, p0, Lcom/android/camera/ui/ZoomRenderer;->mZoomMaxValue:F

    sub-float/2addr p1, v2

    div-float/2addr v1, p1

    add-float/2addr v0, v1

    float-to-int p1, v0

    int-to-float p1, p1

    iput p1, p0, Lcom/android/camera/ui/ZoomRenderer;->mCircleSize:F

    return-void
.end method

.method public setZoom(I)V
    .locals 3

    .line 123
    iget v0, p0, Lcom/android/camera/ui/ZoomRenderer;->mMinCircle:F

    int-to-float p1, p1

    iget v1, p0, Lcom/android/camera/ui/ZoomRenderer;->mMaxCircle:F

    sub-float/2addr v1, v0

    mul-float/2addr p1, v1

    iget v1, p0, Lcom/android/camera/ui/ZoomRenderer;->mMaxZoom:I

    iget v2, p0, Lcom/android/camera/ui/ZoomRenderer;->mMinZoom:I

    sub-int/2addr v1, v2

    int-to-float v1, v1

    div-float/2addr p1, v1

    add-float/2addr v0, p1

    iput v0, p0, Lcom/android/camera/ui/ZoomRenderer;->mCircleSize:F

    return-void
.end method

.method public setZoomMax(F)V
    .locals 1

    const/4 v0, 0x1

    .line 100
    iput-boolean v0, p0, Lcom/android/camera/ui/ZoomRenderer;->mCamera2:Z

    .line 101
    iput p1, p0, Lcom/android/camera/ui/ZoomRenderer;->mZoomMaxValue:F

    .line 102
    invoke-virtual {p0}, Lcom/android/camera/ui/ZoomRenderer;->setZoomMinValue()V

    return-void
.end method

.method public setZoomMax(I)V
    .locals 0

    .line 95
    iput p1, p0, Lcom/android/camera/ui/ZoomRenderer;->mMaxZoom:I

    const/4 p1, 0x0

    .line 96
    iput p1, p0, Lcom/android/camera/ui/ZoomRenderer;->mMinZoom:I

    return-void
.end method

.method public setZoomMinValue()V
    .locals 1

    .line 119
    iget-object v0, p0, Lcom/android/camera/ui/ZoomRenderer;->mContext:Landroid/content/Context;

    invoke-static {v0}, Lcom/android/camera/ui/ZoomRenderer;->getZoomMinValue(Landroid/content/Context;)F

    move-result v0

    iput v0, p0, Lcom/android/camera/ui/ZoomRenderer;->mZoomMinValue:F

    return-void
.end method

.method public setZoomValue(I)V
    .locals 1

    .line 135
    div-int/lit8 p1, p1, 0xa

    .line 136
    div-int/lit8 v0, p1, 0xa

    iput v0, p0, Lcom/android/camera/ui/ZoomRenderer;->mZoomSig:I

    .line 137
    rem-int/lit8 p1, p1, 0xa

    iput p1, p0, Lcom/android/camera/ui/ZoomRenderer;->mZoomFraction:I

    return-void
.end method
