.class public Lcom/android/camera/ui/FaceView;
.super Landroid/view/View;
.source "FaceView.java"

# interfaces
.implements Lcom/android/camera/ui/FocusIndicator;
.implements Lcom/android/camera/ui/Rotatable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/camera/ui/FaceView$MainHandler;,
        Lcom/android/camera/ui/FaceView$OnFaceDetectedListener;,
        Lcom/android/camera/ui/FaceView$SmileShotListener;,
        Lcom/android/camera/ui/FaceView$OnFaceDetectionListener;
    }
.end annotation


# static fields
.field private static final MSG_SWITCH_FACES:I = 0x1

.field private static final SWITCH_DELAY:I = 0x46

.field private static final TAG:Ljava/lang/String; = "CAM_FaceView"

.field public static mFaceDetectionListener:Lcom/android/camera/ui/FaceView$OnFaceDetectionListener;

.field public static mFaceListener:Lcom/android/camera/ui/FaceView$OnFaceDetectedListener;


# instance fields
.field private final LOGV:Z

.field private final blink_threshold:I

.field private final gaze_degree:I

.field private m:I

.field private mAgePaint:Landroid/graphics/Paint;

.field private mAgeRecognitionText:Ljava/lang/String;

.field private volatile mBlocked:Z

.field private mCameraBound:Landroid/graphics/Rect;

.field private mColor:I

.field private mContext:Landroid/content/Context;

.field private mCurrentHeight:F

.field private mCurrentLeft:F

.field private mCurrentTop:F

.field private mCurrentWidth:F

.field private mDisplayOrientation:I

.field private mDrawFaceCount:I

.field private mEnbaleSmile:Z

.field private mFaces:[Landroid/hardware/camera2/params/Face;

.field private final mFailColor:I

.field private final mFocusedColor:I

.field private final mFocusingColor:I

.field private mHandler:Landroid/os/Handler;

.field private mListener:Lcom/android/camera/ui/FaceView$SmileShotListener;

.field private mMarginBottom:I

.field private mMatrix:Landroid/graphics/Matrix;

.field private mMirror:Z

.field private mOrientation:I

.field private mPaint:Landroid/graphics/Paint;

.field private mPause:Z

.field private mPendingFaces:[Landroid/hardware/camera2/params/Face;

.field private mRadius:I

.field private mRatio:I

.field private mRect:Landroid/graphics/RectF;

.field private mRectF:Landroid/graphics/RectF;

.field private mStateSwitchPending:Z

.field private mUncroppedHeight:I

.field private mUncroppedWidth:I

.field private mZoom:F

.field private final smile_threashold_no_smile:I

.field private final smile_threashold_small_smile:I


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 4

    .line 119
    invoke-direct {p0, p1, p2}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/4 p2, 0x0

    .line 49
    iput-boolean p2, p0, Lcom/android/camera/ui/FaceView;->LOGV:Z

    .line 58
    new-instance v0, Landroid/graphics/Matrix;

    invoke-direct {v0}, Landroid/graphics/Matrix;-><init>()V

    iput-object v0, p0, Lcom/android/camera/ui/FaceView;->mMatrix:Landroid/graphics/Matrix;

    .line 59
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lcom/android/camera/ui/FaceView;->mRect:Landroid/graphics/RectF;

    const/high16 v0, 0x3f800000    # 1.0f

    .line 61
    iput v0, p0, Lcom/android/camera/ui/FaceView;->mZoom:F

    .line 82
    iput p2, p0, Lcom/android/camera/ui/FaceView;->mDrawFaceCount:I

    .line 83
    iput p2, p0, Lcom/android/camera/ui/FaceView;->m:I

    .line 84
    iput p2, p0, Lcom/android/camera/ui/FaceView;->mRadius:I

    const/16 v0, 0x1e

    .line 87
    iput v0, p0, Lcom/android/camera/ui/FaceView;->smile_threashold_no_smile:I

    const/16 v0, 0x3c

    .line 88
    iput v0, p0, Lcom/android/camera/ui/FaceView;->smile_threashold_small_smile:I

    .line 89
    iput v0, p0, Lcom/android/camera/ui/FaceView;->blink_threshold:I

    const/16 v0, 0xf

    .line 90
    iput v0, p0, Lcom/android/camera/ui/FaceView;->gaze_degree:I

    .line 94
    iput-boolean p2, p0, Lcom/android/camera/ui/FaceView;->mStateSwitchPending:Z

    const/4 p2, 0x1

    .line 96
    iput-boolean p2, p0, Lcom/android/camera/ui/FaceView;->mEnbaleSmile:Z

    const/4 v0, 0x0

    .line 97
    iput-object v0, p0, Lcom/android/camera/ui/FaceView;->mAgeRecognitionText:Ljava/lang/String;

    .line 116
    new-instance v0, Lcom/android/camera/ui/FaceView$MainHandler;

    invoke-direct {v0, p0}, Lcom/android/camera/ui/FaceView$MainHandler;-><init>(Lcom/android/camera/ui/FaceView;)V

    iput-object v0, p0, Lcom/android/camera/ui/FaceView;->mHandler:Landroid/os/Handler;

    .line 120
    iput-object p1, p0, Lcom/android/camera/ui/FaceView;->mContext:Landroid/content/Context;

    .line 121
    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f060091

    .line 122
    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getColor(I)I

    move-result v1

    iput v1, p0, Lcom/android/camera/ui/FaceView;->mFocusingColor:I

    const v2, 0x7f060093

    .line 123
    invoke-virtual {v0, v2}, Landroid/content/res/Resources;->getColor(I)I

    move-result v2

    iput v2, p0, Lcom/android/camera/ui/FaceView;->mFocusedColor:I

    const v3, 0x7f060090

    .line 124
    invoke-virtual {v0, v3}, Landroid/content/res/Resources;->getColor(I)I

    move-result v3

    iput v3, p0, Lcom/android/camera/ui/FaceView;->mFailColor:I

    .line 125
    iput v1, p0, Lcom/android/camera/ui/FaceView;->mColor:I

    .line 126
    new-instance v1, Landroid/graphics/Paint;

    invoke-direct {v1}, Landroid/graphics/Paint;-><init>()V

    iput-object v1, p0, Lcom/android/camera/ui/FaceView;->mPaint:Landroid/graphics/Paint;

    .line 127
    invoke-virtual {v1, p2}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 128
    iget-object v1, p0, Lcom/android/camera/ui/FaceView;->mPaint:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 129
    iget-object v1, p0, Lcom/android/camera/ui/FaceView;->mPaint:Landroid/graphics/Paint;

    const v3, 0x7f070152

    invoke-virtual {v0, v3}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v3

    invoke-virtual {v1, v3}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 130
    iget-object v1, p0, Lcom/android/camera/ui/FaceView;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {v1, p2}, Landroid/graphics/Paint;->setDither(Z)V

    .line 131
    iget-object v1, p0, Lcom/android/camera/ui/FaceView;->mPaint:Landroid/graphics/Paint;

    const/4 v3, -0x1

    invoke-virtual {v1, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 132
    iget-object v1, p0, Lcom/android/camera/ui/FaceView;->mPaint:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {v1, v3}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 134
    new-instance v1, Landroid/graphics/Paint;

    invoke-direct {v1}, Landroid/graphics/Paint;-><init>()V

    iput-object v1, p0, Lcom/android/camera/ui/FaceView;->mAgePaint:Landroid/graphics/Paint;

    .line 135
    invoke-virtual {v1, p2}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 136
    iget-object p2, p0, Lcom/android/camera/ui/FaceView;->mAgePaint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {p2, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 137
    iget-object p2, p0, Lcom/android/camera/ui/FaceView;->mAgePaint:Landroid/graphics/Paint;

    invoke-virtual {p2, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 138
    iget-object p2, p0, Lcom/android/camera/ui/FaceView;->mAgePaint:Landroid/graphics/Paint;

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const v1, 0x7f07005c

    invoke-virtual {p1, v1}, Landroid/content/res/Resources;->getDimension(I)F

    move-result p1

    invoke-virtual {p2, p1}, Landroid/graphics/Paint;->setTextSize(F)V

    const p1, 0x7f070151

    .line 140
    invoke-virtual {v0, p1}, Landroid/content/res/Resources;->getDimension(I)F

    move-result p1

    float-to-int p1, p1

    iput p1, p0, Lcom/android/camera/ui/FaceView;->mRadius:I

    return-void
.end method

.method static synthetic access$002(Lcom/android/camera/ui/FaceView;Z)Z
    .locals 0

    .line 46
    iput-boolean p1, p0, Lcom/android/camera/ui/FaceView;->mStateSwitchPending:Z

    return p1
.end method

.method static synthetic access$102(Lcom/android/camera/ui/FaceView;[Landroid/hardware/camera2/params/Face;)[Landroid/hardware/camera2/params/Face;
    .locals 0

    .line 46
    iput-object p1, p0, Lcom/android/camera/ui/FaceView;->mFaces:[Landroid/hardware/camera2/params/Face;

    return-object p1
.end method

.method static synthetic access$200(Lcom/android/camera/ui/FaceView;)[Landroid/hardware/camera2/params/Face;
    .locals 0

    .line 46
    iget-object p0, p0, Lcom/android/camera/ui/FaceView;->mPendingFaces:[Landroid/hardware/camera2/params/Face;

    return-object p0
.end method

.method public static prepareMatrix(Landroid/graphics/Matrix;ZIII)V
    .locals 1

    const/high16 v0, 0x3f800000    # 1.0f

    if-eqz p1, :cond_0

    const/high16 p1, -0x40800000    # -1.0f

    goto :goto_0

    :cond_0
    move p1, v0

    .line 434
    :goto_0
    invoke-virtual {p0, p1, v0}, Landroid/graphics/Matrix;->setScale(FF)V

    int-to-float p1, p2

    .line 435
    invoke-virtual {p0, p1}, Landroid/graphics/Matrix;->postRotate(F)Z

    int-to-float p1, p3

    const/high16 p2, 0x44fa0000    # 2000.0f

    div-float p3, p1, p2

    int-to-float p4, p4

    div-float p2, p4, p2

    .line 436
    invoke-virtual {p0, p3, p2}, Landroid/graphics/Matrix;->postScale(FF)Z

    const/high16 p2, 0x40000000    # 2.0f

    div-float/2addr p1, p2

    div-float/2addr p4, p2

    .line 437
    invoke-virtual {p0, p1, p4}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    return-void
.end method


# virtual methods
.method public clear()V
    .locals 1

    .line 232
    iget v0, p0, Lcom/android/camera/ui/FaceView;->mFocusingColor:I

    iput v0, p0, Lcom/android/camera/ui/FaceView;->mColor:I

    const/4 v0, 0x0

    .line 233
    iput-object v0, p0, Lcom/android/camera/ui/FaceView;->mFaces:[Landroid/hardware/camera2/params/Face;

    .line 234
    invoke-virtual {p0}, Landroid/view/View;->postInvalidate()V

    return-void
.end method

.method public faceExists()Z
    .locals 0

    .line 200
    iget-object p0, p0, Lcom/android/camera/ui/FaceView;->mFaces:[Landroid/hardware/camera2/params/Face;

    if-eqz p0, :cond_0

    array-length p0, p0

    if-lez p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public faceForConvertCoordinate(Landroid/graphics/Rect;Landroid/graphics/Rect;)Landroid/graphics/Rect;
    .locals 5

    .line 404
    new-instance v0, Landroid/graphics/Rect;

    iget v1, p0, Lcom/android/camera/ui/FaceView;->mUncroppedHeight:I

    iget p0, p0, Lcom/android/camera/ui/FaceView;->mUncroppedWidth:I

    const/4 v2, 0x0

    invoke-direct {v0, v2, v2, v1, p0}, Landroid/graphics/Rect;-><init>(IIII)V

    if-eqz p1, :cond_1

    .line 408
    invoke-virtual {p1}, Landroid/graphics/Rect;->width()I

    move-result p0

    .line 409
    invoke-virtual {p1}, Landroid/graphics/Rect;->height()I

    move-result v1

    .line 410
    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {v0}, Landroid/graphics/Rect;->height()I

    move-result v0

    int-to-float v0, v0

    div-float/2addr v2, v0

    int-to-float v0, p0

    int-to-float v3, v1

    div-float v4, v0, v3

    cmpl-float v4, v2, v4

    if-lez v4, :cond_0

    div-float/2addr v0, v2

    float-to-int v1, v0

    goto :goto_0

    :cond_0
    mul-float/2addr v3, v2

    float-to-int p0, v3

    .line 417
    :goto_0
    invoke-virtual {p1}, Landroid/graphics/Rect;->width()I

    move-result v0

    sub-int v0, p0, v0

    invoke-static {v0}, Ljava/lang/Math;->abs(I)I

    move-result v0

    .line 418
    invoke-virtual {p1}, Landroid/graphics/Rect;->height()I

    move-result v2

    sub-int v2, v1, v2

    invoke-static {v2}, Ljava/lang/Math;->abs(I)I

    move-result v2

    .line 419
    new-instance v3, Landroid/graphics/RectF;

    invoke-direct {v3, p2}, Landroid/graphics/RectF;-><init>(Landroid/graphics/Rect;)V

    .line 420
    new-instance p2, Landroid/graphics/Matrix;

    invoke-direct {p2}, Landroid/graphics/Matrix;-><init>()V

    .line 421
    iget v4, p1, Landroid/graphics/Rect;->left:I

    neg-int v4, v4

    div-int/lit8 v0, v0, 0x2

    sub-int/2addr v4, v0

    int-to-float v0, v4

    iget p1, p1, Landroid/graphics/Rect;->top:I

    neg-int p1, p1

    div-int/lit8 v2, v2, 0x2

    sub-int/2addr p1, v2

    int-to-float p1, p1

    invoke-virtual {p2, v0, p1}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    neg-int p1, p0

    .line 422
    div-int/lit8 p1, p1, 0x2

    int-to-float p1, p1

    neg-int v0, v1

    div-int/lit8 v0, v0, 0x2

    int-to-float v0, v0

    invoke-virtual {p2, p1, v0}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    int-to-float p0, p0

    const/high16 p1, 0x44fa0000    # 2000.0f

    div-float p0, p1, p0

    int-to-float v0, v1

    div-float/2addr p1, v0

    .line 423
    invoke-virtual {p2, p0, p1}, Landroid/graphics/Matrix;->postScale(FF)Z

    .line 424
    invoke-virtual {p2, v3}, Landroid/graphics/Matrix;->mapRect(Landroid/graphics/RectF;)Z

    .line 425
    iget p0, v3, Landroid/graphics/RectF;->left:F

    float-to-int p0, p0

    .line 426
    iget p1, v3, Landroid/graphics/RectF;->top:F

    float-to-int p1, p1

    .line 427
    iget p2, v3, Landroid/graphics/RectF;->right:F

    float-to-int p2, p2

    .line 428
    iget v0, v3, Landroid/graphics/RectF;->bottom:F

    float-to-int v0, v0

    .line 429
    new-instance v1, Landroid/graphics/Rect;

    invoke-direct {v1, p0, p1, p2, v0}, Landroid/graphics/Rect;-><init>(IIII)V

    return-object v1

    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method public isPause()Z
    .locals 0

    .line 246
    iget-boolean p0, p0, Lcom/android/camera/ui/FaceView;->mPause:Z

    return p0
.end method

.method public moreFacesExist()Z
    .locals 1

    .line 204
    iget-object p0, p0, Lcom/android/camera/ui/FaceView;->mFaces:[Landroid/hardware/camera2/params/Face;

    if-eqz p0, :cond_0

    array-length p0, p0

    const/4 v0, 0x1

    if-le p0, v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 38

    move-object/from16 v0, p0

    .line 264
    iget-object v1, v0, Lcom/android/camera/ui/FaceView;->mCameraBound:Landroid/graphics/Rect;

    if-eqz v1, :cond_15

    iget-object v1, v0, Lcom/android/camera/ui/FaceView;->mContext:Landroid/content/Context;

    check-cast v1, Lcom/android/camera/CameraActivity;

    invoke-virtual {v1}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/camera/CaptureUI;->isFocusBoxVisible()Z

    move-result v1

    if-nez v1, :cond_15

    iget-object v1, v0, Lcom/android/camera/ui/FaceView;->mContext:Landroid/content/Context;

    check-cast v1, Lcom/android/camera/CameraActivity;

    invoke-virtual {v1}, Lcom/android/camera/CameraActivity;->getAnimationManager()Lcom/android/camera/AnimationManager;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/camera/AnimationManager;->isPreviewBlurShown()Z

    move-result v1

    if-eqz v1, :cond_0

    goto/16 :goto_b

    .line 265
    :cond_0
    iget-object v1, v0, Lcom/android/camera/ui/FaceView;->mContext:Landroid/content/Context;

    check-cast v1, Lcom/android/camera/CameraActivity;

    invoke-virtual {v1}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxy()Lcom/android/camera/IModuleProxy;

    move-result-object v1

    invoke-interface {v1}, Lcom/android/camera/IModuleProxy;->getCameraID()I

    .line 266
    iget-boolean v1, v0, Lcom/android/camera/ui/FaceView;->mBlocked:Z

    const/4 v2, 0x0

    if-nez v1, :cond_12

    iget-object v1, v0, Lcom/android/camera/ui/FaceView;->mFaces:[Landroid/hardware/camera2/params/Face;

    if-eqz v1, :cond_12

    array-length v1, v1

    if-lez v1, :cond_12

    .line 267
    iget v1, v0, Lcom/android/camera/ui/FaceView;->mUncroppedWidth:I

    .line 268
    iget v3, v0, Lcom/android/camera/ui/FaceView;->mUncroppedHeight:I

    if-le v3, v1, :cond_1

    .line 269
    iget v4, v0, Lcom/android/camera/ui/FaceView;->mDisplayOrientation:I

    if-eqz v4, :cond_2

    const/16 v5, 0xb4

    if-eq v4, v5, :cond_2

    :cond_1
    if-le v1, v3, :cond_3

    iget v4, v0, Lcom/android/camera/ui/FaceView;->mDisplayOrientation:I

    const/16 v5, 0x5a

    if-eq v4, v5, :cond_2

    const/16 v5, 0x10e

    if-ne v4, v5, :cond_3

    :cond_2
    move/from16 v37, v3

    move v3, v1

    move/from16 v1, v37

    .line 275
    :cond_3
    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getHeight()I

    move-result v4

    iget v5, v0, Lcom/android/camera/ui/FaceView;->mUncroppedHeight:I

    sub-int/2addr v4, v5

    iget v5, v0, Lcom/android/camera/ui/FaceView;->mMarginBottom:I

    sub-int/2addr v4, v5

    .line 276
    new-instance v5, Landroid/graphics/Matrix;

    invoke-direct {v5}, Landroid/graphics/Matrix;-><init>()V

    .line 277
    iget-boolean v6, v0, Lcom/android/camera/ui/FaceView;->mMirror:Z

    iget v7, v0, Lcom/android/camera/ui/FaceView;->mDisplayOrientation:I

    invoke-static {v5, v6, v7, v1, v3}, Lcom/android/camera/ui/FaceView;->prepareMatrix(Landroid/graphics/Matrix;ZIII)V

    .line 278
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->save()I

    .line 279
    iget-object v1, v0, Lcom/android/camera/ui/FaceView;->mMatrix:Landroid/graphics/Matrix;

    iget v3, v0, Lcom/android/camera/ui/FaceView;->mOrientation:I

    int-to-float v3, v3

    invoke-virtual {v1, v3}, Landroid/graphics/Matrix;->postRotate(F)Z

    move v1, v2

    .line 281
    :goto_0
    iget-object v3, v0, Lcom/android/camera/ui/FaceView;->mFaces:[Landroid/hardware/camera2/params/Face;

    array-length v6, v3

    if-ge v1, v6, :cond_11

    .line 283
    aget-object v3, v3, v1

    invoke-virtual {v3}, Landroid/hardware/camera2/params/Face;->getScore()I

    move-result v3

    int-to-double v8, v3

    const-wide/high16 v10, 0x3fe0000000000000L    # 0.5

    cmpg-double v3, v8, v10

    if-gez v3, :cond_4

    move-object/from16 v9, p1

    move-object/from16 v29, v5

    goto/16 :goto_9

    .line 284
    :cond_4
    iget-object v3, v0, Lcom/android/camera/ui/FaceView;->mFaces:[Landroid/hardware/camera2/params/Face;

    aget-object v3, v3, v1

    invoke-virtual {v3}, Landroid/hardware/camera2/params/Face;->getBounds()Landroid/graphics/Rect;

    move-result-object v3

    .line 285
    iget-object v6, v0, Lcom/android/camera/ui/FaceView;->mCameraBound:Landroid/graphics/Rect;

    invoke-virtual {v0, v6, v3}, Lcom/android/camera/ui/FaceView;->faceForConvertCoordinate(Landroid/graphics/Rect;Landroid/graphics/Rect;)Landroid/graphics/Rect;

    move-result-object v3

    .line 286
    new-instance v6, Landroid/graphics/RectF;

    invoke-direct {v6, v3}, Landroid/graphics/RectF;-><init>(Landroid/graphics/Rect;)V

    .line 287
    invoke-virtual {v5, v6}, Landroid/graphics/Matrix;->mapRect(Landroid/graphics/RectF;)Z

    .line 289
    iget-object v3, v0, Lcom/android/camera/ui/FaceView;->mPaint:Landroid/graphics/Paint;

    const/4 v8, -0x1

    invoke-virtual {v3, v8}, Landroid/graphics/Paint;->setColor(I)V

    .line 290
    iget v3, v6, Landroid/graphics/RectF;->left:F

    iput v3, v0, Lcom/android/camera/ui/FaceView;->mCurrentLeft:F

    .line 291
    iget v3, v6, Landroid/graphics/RectF;->top:F

    int-to-float v8, v4

    add-float/2addr v3, v8

    iput v3, v0, Lcom/android/camera/ui/FaceView;->mCurrentTop:F

    .line 292
    invoke-virtual {v6}, Landroid/graphics/RectF;->width()F

    move-result v3

    iput v3, v0, Lcom/android/camera/ui/FaceView;->mCurrentWidth:F

    .line 293
    invoke-virtual {v6}, Landroid/graphics/RectF;->height()F

    move-result v3

    iput v3, v0, Lcom/android/camera/ui/FaceView;->mCurrentHeight:F

    .line 295
    iget v6, v0, Lcom/android/camera/ui/FaceView;->mCurrentLeft:F

    .line 296
    iget v14, v0, Lcom/android/camera/ui/FaceView;->mCurrentTop:F

    .line 297
    iget v8, v0, Lcom/android/camera/ui/FaceView;->mCurrentWidth:F

    add-float v15, v6, v8

    add-float v13, v14, v3

    const/high16 v9, 0x40a00000    # 5.0f

    div-float v12, v8, v9

    div-float/2addr v3, v9

    .line 301
    iget v8, v0, Lcom/android/camera/ui/FaceView;->mDrawFaceCount:I

    const/16 v9, 0x80

    if-ge v8, v9, :cond_8

    mul-int/lit8 v8, v8, 0x2

    rsub-int v8, v8, 0xff

    if-ltz v8, :cond_5

    .line 304
    iget-object v9, v0, Lcom/android/camera/ui/FaceView;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {v9, v8}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 305
    iget-object v9, v0, Lcom/android/camera/ui/FaceView;->mAgePaint:Landroid/graphics/Paint;

    invoke-virtual {v9, v8}, Landroid/graphics/Paint;->setAlpha(I)V

    goto :goto_1

    .line 307
    :cond_5
    iget-object v8, v0, Lcom/android/camera/ui/FaceView;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {v8, v2}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 308
    iget-object v8, v0, Lcom/android/camera/ui/FaceView;->mAgePaint:Landroid/graphics/Paint;

    invoke-virtual {v8, v2}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 310
    :goto_1
    iget v8, v0, Lcom/android/camera/ui/FaceView;->mRadius:I

    mul-int/lit8 v9, v8, 0x2

    int-to-float v9, v9

    cmpg-float v9, v12, v9

    if-gez v9, :cond_6

    .line 311
    div-int/lit8 v8, v8, 0x2

    :cond_6
    move v11, v8

    int-to-float v10, v11

    add-float v8, v6, v10

    const/high16 v22, 0x40400000    # 3.0f

    add-float v21, v8, v22

    add-float v23, v6, v12

    .line 312
    iget-object v9, v0, Lcom/android/camera/ui/FaceView;->mPaint:Landroid/graphics/Paint;

    move-object/from16 v8, p1

    move-object/from16 v16, v9

    move/from16 v9, v21

    move/from16 v24, v10

    move v10, v14

    move/from16 v17, v11

    move/from16 v11, v23

    move v2, v12

    move v12, v14

    move/from16 v25, v13

    move-object/from16 v13, v16

    invoke-virtual/range {v8 .. v13}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    add-float v10, v14, v24

    add-float v18, v10, v22

    add-float v19, v14, v3

    .line 313
    iget-object v13, v0, Lcom/android/camera/ui/FaceView;->mPaint:Landroid/graphics/Paint;

    move v9, v6

    move/from16 v10, v18

    move v11, v6

    move/from16 v12, v19

    invoke-virtual/range {v8 .. v13}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 314
    new-instance v8, Landroid/graphics/RectF;

    mul-int/lit8 v11, v17, 0x2

    int-to-float v13, v11

    add-float v12, v6, v13

    add-float v11, v14, v13

    invoke-direct {v8, v6, v14, v12, v11}, Landroid/graphics/RectF;-><init>(FFFF)V

    iput-object v8, v0, Lcom/android/camera/ui/FaceView;->mRectF:Landroid/graphics/RectF;

    const/high16 v28, -0x3d4c0000    # -90.0f

    const/high16 v29, -0x3d4c0000    # -90.0f

    const/16 v30, 0x0

    .line 315
    iget-object v9, v0, Lcom/android/camera/ui/FaceView;->mPaint:Landroid/graphics/Paint;

    move-object/from16 v26, p1

    move-object/from16 v27, v8

    move-object/from16 v31, v9

    invoke-virtual/range {v26 .. v31}, Landroid/graphics/Canvas;->drawArc(Landroid/graphics/RectF;FFZLandroid/graphics/Paint;)V

    sub-float v8, v15, v24

    sub-float v26, v8, v22

    sub-float v27, v15, v2

    .line 316
    iget-object v10, v0, Lcom/android/camera/ui/FaceView;->mPaint:Landroid/graphics/Paint;

    move-object/from16 v8, p1

    move/from16 v9, v26

    move-object/from16 v16, v10

    move v10, v14

    move v7, v11

    move/from16 v11, v27

    move-object/from16 v29, v5

    move v5, v12

    move v12, v14

    move/from16 v30, v13

    move-object/from16 v13, v16

    invoke-virtual/range {v8 .. v13}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 317
    iget-object v8, v0, Lcom/android/camera/ui/FaceView;->mPaint:Landroid/graphics/Paint;

    move v13, v15

    move-object/from16 v15, p1

    move/from16 v16, v13

    move/from16 v17, v18

    move/from16 v18, v13

    move-object/from16 v20, v8

    invoke-virtual/range {v15 .. v20}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 318
    new-instance v8, Landroid/graphics/RectF;

    sub-float v15, v13, v30

    invoke-direct {v8, v15, v14, v13, v7}, Landroid/graphics/RectF;-><init>(FFFF)V

    iput-object v8, v0, Lcom/android/camera/ui/FaceView;->mRectF:Landroid/graphics/RectF;

    const/16 v33, 0x0

    const/high16 v34, -0x3d4c0000    # -90.0f

    const/16 v35, 0x0

    .line 319
    iget-object v7, v0, Lcom/android/camera/ui/FaceView;->mPaint:Landroid/graphics/Paint;

    move-object/from16 v31, p1

    move-object/from16 v32, v8

    move-object/from16 v36, v7

    invoke-virtual/range {v31 .. v36}, Landroid/graphics/Canvas;->drawArc(Landroid/graphics/RectF;FFZLandroid/graphics/Paint;)V

    .line 320
    iget-object v7, v0, Lcom/android/camera/ui/FaceView;->mPaint:Landroid/graphics/Paint;

    move-object/from16 v16, p1

    move/from16 v17, v21

    move/from16 v18, v25

    move/from16 v19, v23

    move/from16 v20, v25

    move-object/from16 v21, v7

    invoke-virtual/range {v16 .. v21}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    move/from16 v7, v25

    sub-float v8, v7, v24

    sub-float v22, v8, v22

    sub-float v3, v7, v3

    .line 321
    iget-object v12, v0, Lcom/android/camera/ui/FaceView;->mPaint:Landroid/graphics/Paint;

    move-object/from16 v8, p1

    move v9, v6

    move/from16 v10, v22

    move v11, v6

    move-object/from16 v16, v12

    move v12, v3

    move/from16 v23, v13

    move-object/from16 v13, v16

    invoke-virtual/range {v8 .. v13}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 322
    new-instance v8, Landroid/graphics/RectF;

    sub-float v13, v7, v30

    invoke-direct {v8, v6, v13, v5, v7}, Landroid/graphics/RectF;-><init>(FFFF)V

    iput-object v8, v0, Lcom/android/camera/ui/FaceView;->mRectF:Landroid/graphics/RectF;

    const/high16 v33, 0x42b40000    # 90.0f

    const/high16 v34, 0x42b40000    # 90.0f

    .line 323
    iget-object v5, v0, Lcom/android/camera/ui/FaceView;->mPaint:Landroid/graphics/Paint;

    move-object/from16 v32, v8

    move-object/from16 v36, v5

    invoke-virtual/range {v31 .. v36}, Landroid/graphics/Canvas;->drawArc(Landroid/graphics/RectF;FFZLandroid/graphics/Paint;)V

    .line 324
    iget-object v5, v0, Lcom/android/camera/ui/FaceView;->mPaint:Landroid/graphics/Paint;

    move-object/from16 v16, p1

    move/from16 v17, v26

    move/from16 v18, v7

    move/from16 v19, v27

    move/from16 v20, v7

    move-object/from16 v21, v5

    invoke-virtual/range {v16 .. v21}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 325
    iget-object v5, v0, Lcom/android/camera/ui/FaceView;->mPaint:Landroid/graphics/Paint;

    move v8, v15

    move-object/from16 v15, p1

    move/from16 v16, v23

    move/from16 v17, v22

    move/from16 v18, v23

    move/from16 v19, v3

    move-object/from16 v20, v5

    invoke-virtual/range {v15 .. v20}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 326
    new-instance v3, Landroid/graphics/RectF;

    move/from16 v5, v23

    invoke-direct {v3, v8, v13, v5, v7}, Landroid/graphics/RectF;-><init>(FFFF)V

    iput-object v3, v0, Lcom/android/camera/ui/FaceView;->mRectF:Landroid/graphics/RectF;

    const/16 v17, 0x0

    const/high16 v18, 0x42b40000    # 90.0f

    const/16 v19, 0x0

    .line 327
    iget-object v8, v0, Lcom/android/camera/ui/FaceView;->mPaint:Landroid/graphics/Paint;

    move-object/from16 v16, v3

    move-object/from16 v20, v8

    invoke-virtual/range {v15 .. v20}, Landroid/graphics/Canvas;->drawArc(Landroid/graphics/RectF;FFZLandroid/graphics/Paint;)V

    .line 328
    iget-object v3, v0, Lcom/android/camera/ui/FaceView;->mFaces:[Landroid/hardware/camera2/params/Face;

    array-length v3, v3

    const/4 v8, 0x1

    if-ne v3, v8, :cond_7

    .line 329
    iget-object v3, v0, Lcom/android/camera/ui/FaceView;->mAgeRecognitionText:Ljava/lang/String;

    if-eqz v3, :cond_7

    float-to-double v8, v2

    const-wide/high16 v10, 0x4004000000000000L    # 2.5

    div-double/2addr v8, v10

    .line 331
    iget-object v3, v0, Lcom/android/camera/ui/FaceView;->mAgePaint:Landroid/graphics/Paint;

    double-to-float v8, v8

    invoke-virtual {v3, v8}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 332
    iget-object v3, v0, Lcom/android/camera/ui/FaceView;->mAgeRecognitionText:Ljava/lang/String;

    const/high16 v8, 0x40800000    # 4.0f

    div-float v12, v2, v8

    add-float/2addr v12, v6

    const/high16 v8, 0x40000000    # 2.0f

    div-float/2addr v2, v8

    add-float/2addr v2, v14

    iget-object v8, v0, Lcom/android/camera/ui/FaceView;->mAgePaint:Landroid/graphics/Paint;

    move-object/from16 v9, p1

    invoke-virtual {v9, v3, v12, v2, v8}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    goto :goto_2

    :cond_7
    move-object/from16 v9, p1

    goto :goto_2

    :cond_8
    move-object/from16 v9, p1

    move-object/from16 v29, v5

    move v7, v13

    move v5, v15

    .line 337
    :goto_2
    iget-boolean v2, v0, Lcom/android/camera/ui/FaceView;->mEnbaleSmile:Z

    if-eqz v2, :cond_f

    iget-object v2, v0, Lcom/android/camera/ui/FaceView;->mFaces:[Landroid/hardware/camera2/params/Face;

    aget-object v2, v2, v1

    invoke-static {v2}, Lorg/codeaurora/snapcam/wrapper/ExtendedFaceWrapper;->isExtendedFaceInstance(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_f

    .line 342
    iget-object v2, v0, Lcom/android/camera/ui/FaceView;->mFaces:[Landroid/hardware/camera2/params/Face;

    aget-object v2, v2, v1

    invoke-static {v2}, Lorg/codeaurora/snapcam/wrapper/ExtendedFaceWrapper;->getLeftEyeBlinkDegree(Landroid/hardware/camera2/params/Face;)I

    move-result v2

    const/16 v3, 0x3c

    if-le v2, v3, :cond_9

    iget-object v2, v0, Lcom/android/camera/ui/FaceView;->mFaces:[Landroid/hardware/camera2/params/Face;

    aget-object v2, v2, v1

    invoke-static {v2}, Lorg/codeaurora/snapcam/wrapper/ExtendedFaceWrapper;->getRightEyeBlinkDegree(Landroid/hardware/camera2/params/Face;)I

    move-result v2

    if-le v2, v3, :cond_9

    const/4 v8, 0x0

    goto :goto_3

    :cond_9
    const/4 v8, 0x1

    .line 345
    :goto_3
    iget-object v2, v0, Lcom/android/camera/ui/FaceView;->mFaces:[Landroid/hardware/camera2/params/Face;

    aget-object v2, v2, v1

    invoke-static {v2}, Lorg/codeaurora/snapcam/wrapper/ExtendedFaceWrapper;->getSmileDegree(Landroid/hardware/camera2/params/Face;)I

    move-result v2

    if-ge v2, v3, :cond_a

    const/4 v2, 0x0

    goto :goto_4

    :cond_a
    const/4 v2, 0x1

    .line 348
    :goto_4
    iget-object v3, v0, Lcom/android/camera/ui/FaceView;->mFaces:[Landroid/hardware/camera2/params/Face;

    aget-object v3, v3, v1

    invoke-static {v3}, Lorg/codeaurora/snapcam/wrapper/ExtendedFaceWrapper;->getLeftRightGazeDegree(Landroid/hardware/camera2/params/Face;)I

    move-result v3

    neg-int v3, v3

    int-to-double v10, v3

    .line 349
    iget-object v3, v0, Lcom/android/camera/ui/FaceView;->mFaces:[Landroid/hardware/camera2/params/Face;

    aget-object v3, v3, v1

    invoke-static {v3}, Lorg/codeaurora/snapcam/wrapper/ExtendedFaceWrapper;->getTopBottomGazeDegree(Landroid/hardware/camera2/params/Face;)I

    move-result v3

    neg-int v3, v3

    int-to-double v12, v3

    const-wide/high16 v15, -0x3fd2000000000000L    # -15.0

    cmpg-double v3, v10, v15

    const-wide/high16 v17, 0x402e000000000000L    # 15.0

    if-ltz v3, :cond_c

    cmpl-double v3, v10, v17

    if-lez v3, :cond_b

    goto :goto_5

    :cond_b
    const/4 v3, 0x1

    goto :goto_6

    :cond_c
    :goto_5
    const/4 v3, 0x0

    :goto_6
    cmpg-double v10, v12, v15

    if-ltz v10, :cond_e

    cmpl-double v10, v12, v17

    if-lez v10, :cond_d

    goto :goto_7

    :cond_d
    const/4 v10, 0x1

    goto :goto_8

    :cond_e
    :goto_7
    const/4 v10, 0x0

    .line 356
    :goto_8
    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "blinkFlag="

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v8}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    const-string v12, "CAM_FaceView"

    invoke-static {v12, v11}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 357
    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, "smileFlag="

    invoke-virtual {v11, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-static {v12, v11}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 358
    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, "horizontalGazeAngleFlag="

    invoke-virtual {v11, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-static {v12, v11}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 359
    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, "verticalGazeAngleFlag="

    invoke-virtual {v11, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v10}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-static {v12, v11}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    if-eqz v2, :cond_f

    if-eqz v8, :cond_f

    if-eqz v3, :cond_f

    if-eqz v10, :cond_f

    .line 361
    iget-object v2, v0, Lcom/android/camera/ui/FaceView;->mListener:Lcom/android/camera/ui/FaceView$SmileShotListener;

    invoke-interface {v2}, Lcom/android/camera/ui/FaceView$SmileShotListener;->onSmileDetect()V

    .line 365
    :cond_f
    new-instance v2, Landroid/graphics/Rect;

    float-to-int v3, v6

    float-to-int v6, v14

    sub-int/2addr v6, v4

    float-to-int v5, v5

    float-to-int v7, v7

    sub-int/2addr v7, v4

    invoke-direct {v2, v3, v6, v5, v7}, Landroid/graphics/Rect;-><init>(IIII)V

    .line 366
    sget-object v3, Lcom/android/camera/ui/FaceView;->mFaceDetectionListener:Lcom/android/camera/ui/FaceView$OnFaceDetectionListener;

    if-eqz v3, :cond_10

    .line 367
    invoke-interface {v3, v2}, Lcom/android/camera/ui/FaceView$OnFaceDetectionListener;->onFaceDetected(Landroid/graphics/Rect;)V

    :cond_10
    :goto_9
    add-int/lit8 v1, v1, 0x1

    move-object/from16 v5, v29

    const/4 v2, 0x0

    goto/16 :goto_0

    :cond_11
    move-object/from16 v9, p1

    .line 371
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->restore()V

    .line 372
    iget v1, v0, Lcom/android/camera/ui/FaceView;->mDrawFaceCount:I

    const/4 v2, 0x1

    add-int/2addr v1, v2

    iput v1, v0, Lcom/android/camera/ui/FaceView;->mDrawFaceCount:I

    goto :goto_a

    :cond_12
    move-object/from16 v9, p1

    .line 373
    iget-object v1, v0, Lcom/android/camera/ui/FaceView;->mFaces:[Landroid/hardware/camera2/params/Face;

    if-eqz v1, :cond_13

    array-length v2, v1

    if-nez v2, :cond_13

    const/4 v2, 0x0

    .line 374
    iput v2, v0, Lcom/android/camera/ui/FaceView;->mDrawFaceCount:I

    .line 375
    iput v2, v0, Lcom/android/camera/ui/FaceView;->m:I

    goto :goto_a

    :cond_13
    const/4 v2, 0x0

    if-nez v1, :cond_14

    .line 377
    iput v2, v0, Lcom/android/camera/ui/FaceView;->mDrawFaceCount:I

    .line 378
    iput v2, v0, Lcom/android/camera/ui/FaceView;->m:I

    goto :goto_a

    :cond_14
    const/4 v1, 0x0

    .line 380
    iput-object v1, v0, Lcom/android/camera/ui/FaceView;->mFaces:[Landroid/hardware/camera2/params/Face;

    .line 382
    :goto_a
    invoke-super/range {p0 .. p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    :cond_15
    :goto_b
    return-void
.end method

.method public onSurfaceTextureSizeChanged(IIII)V
    .locals 0

    .line 144
    iput p1, p0, Lcom/android/camera/ui/FaceView;->mUncroppedWidth:I

    .line 145
    iput p2, p0, Lcom/android/camera/ui/FaceView;->mUncroppedHeight:I

    .line 146
    iput p3, p0, Lcom/android/camera/ui/FaceView;->mRatio:I

    .line 147
    iput p4, p0, Lcom/android/camera/ui/FaceView;->mMarginBottom:I

    return-void
.end method

.method public pause()V
    .locals 1

    const/4 v0, 0x1

    .line 238
    iput-boolean v0, p0, Lcom/android/camera/ui/FaceView;->mPause:Z

    return-void
.end method

.method public resume()V
    .locals 1

    const/4 v0, 0x0

    .line 242
    iput-boolean v0, p0, Lcom/android/camera/ui/FaceView;->mPause:Z

    return-void
.end method

.method public setAgeRecognitionText(Ljava/lang/String;)V
    .locals 0

    .line 398
    iput-object p1, p0, Lcom/android/camera/ui/FaceView;->mAgeRecognitionText:Ljava/lang/String;

    return-void
.end method

.method public setBlockDraw(Z)V
    .locals 0

    .line 250
    iput-boolean p1, p0, Lcom/android/camera/ui/FaceView;->mBlocked:Z

    return-void
.end method

.method public setCameraBound(Landroid/graphics/Rect;)V
    .locals 0

    .line 176
    iput-object p1, p0, Lcom/android/camera/ui/FaceView;->mCameraBound:Landroid/graphics/Rect;

    return-void
.end method

.method public setDisplayOrientation(I)V
    .locals 0

    .line 184
    iput p1, p0, Lcom/android/camera/ui/FaceView;->mDisplayOrientation:I

    return-void
.end method

.method public setFaceDetectionListener(Lcom/android/camera/ui/FaceView$OnFaceDetectionListener;)V
    .locals 0

    .line 447
    sput-object p1, Lcom/android/camera/ui/FaceView;->mFaceDetectionListener:Lcom/android/camera/ui/FaceView$OnFaceDetectionListener;

    return-void
.end method

.method public setFaces([Landroid/hardware/camera2/params/Face;)V
    .locals 4

    .line 152
    iget-boolean v0, p0, Lcom/android/camera/ui/FaceView;->mPause:Z

    if-eqz v0, :cond_0

    return-void

    .line 153
    :cond_0
    sget-object v0, Lcom/android/camera/ui/FaceView;->mFaceListener:Lcom/android/camera/ui/FaceView$OnFaceDetectedListener;

    if-eqz v0, :cond_1

    array-length v1, p1

    if-lez v1, :cond_1

    .line 154
    invoke-interface {v0}, Lcom/android/camera/ui/FaceView$OnFaceDetectedListener;->onFaceDetected()V

    .line 156
    :cond_1
    iget-object v0, p0, Lcom/android/camera/ui/FaceView;->mFaces:[Landroid/hardware/camera2/params/Face;

    const/4 v1, 0x1

    if-eqz v0, :cond_5

    .line 157
    array-length v2, p1

    if-lez v2, :cond_2

    array-length v2, v0

    if-eqz v2, :cond_3

    :cond_2
    array-length v2, p1

    if-nez v2, :cond_5

    array-length v0, v0

    if-lez v0, :cond_5

    .line 159
    :cond_3
    iput-object p1, p0, Lcom/android/camera/ui/FaceView;->mPendingFaces:[Landroid/hardware/camera2/params/Face;

    .line 160
    iget-boolean p1, p0, Lcom/android/camera/ui/FaceView;->mStateSwitchPending:Z

    if-nez p1, :cond_4

    .line 161
    iput-boolean v1, p0, Lcom/android/camera/ui/FaceView;->mStateSwitchPending:Z

    .line 162
    iget-object p0, p0, Lcom/android/camera/ui/FaceView;->mHandler:Landroid/os/Handler;

    const-wide/16 v2, 0x46

    invoke-virtual {p0, v1, v2, v3}, Landroid/os/Handler;->sendEmptyMessageDelayed(IJ)Z

    :cond_4
    return-void

    .line 167
    :cond_5
    iget-boolean v0, p0, Lcom/android/camera/ui/FaceView;->mStateSwitchPending:Z

    if-eqz v0, :cond_6

    const/4 v0, 0x0

    .line 168
    iput-boolean v0, p0, Lcom/android/camera/ui/FaceView;->mStateSwitchPending:Z

    .line 169
    iget-object v0, p0, Lcom/android/camera/ui/FaceView;->mHandler:Landroid/os/Handler;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeMessages(I)V

    .line 171
    :cond_6
    iput-object p1, p0, Lcom/android/camera/ui/FaceView;->mFaces:[Landroid/hardware/camera2/params/Face;

    .line 172
    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    return-void
.end method

.method public setMirror(Z)V
    .locals 0

    .line 195
    iput-boolean p1, p0, Lcom/android/camera/ui/FaceView;->mMirror:Z

    return-void
.end method

.method public setOnFaceDetectedListener(Lcom/android/camera/ui/FaceView$OnFaceDetectedListener;)V
    .locals 0

    .line 258
    sput-object p1, Lcom/android/camera/ui/FaceView;->mFaceListener:Lcom/android/camera/ui/FaceView$OnFaceDetectedListener;

    return-void
.end method

.method public setOrientation(IZ)V
    .locals 0

    .line 190
    iput p1, p0, Lcom/android/camera/ui/FaceView;->mOrientation:I

    .line 191
    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    return-void
.end method

.method public setSmileEnable(Z)V
    .locals 0

    .line 394
    iput-boolean p1, p0, Lcom/android/camera/ui/FaceView;->mEnbaleSmile:Z

    return-void
.end method

.method public setSmileShotListener(Lcom/android/camera/ui/FaceView$SmileShotListener;)V
    .locals 0

    .line 390
    iput-object p1, p0, Lcom/android/camera/ui/FaceView;->mListener:Lcom/android/camera/ui/FaceView$SmileShotListener;

    return-void
.end method

.method public setZoom(F)V
    .locals 0

    .line 180
    iput p1, p0, Lcom/android/camera/ui/FaceView;->mZoom:F

    return-void
.end method

.method public showFail(Z)V
    .locals 0

    .line 224
    iget p1, p0, Lcom/android/camera/ui/FaceView;->mFailColor:I

    iput p1, p0, Lcom/android/camera/ui/FaceView;->mColor:I

    .line 225
    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    return-void
.end method

.method public showStart()V
    .locals 1

    .line 210
    iget v0, p0, Lcom/android/camera/ui/FaceView;->mFocusingColor:I

    iput v0, p0, Lcom/android/camera/ui/FaceView;->mColor:I

    .line 211
    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    return-void
.end method

.method public showSuccess(Z)V
    .locals 0

    .line 217
    iget p1, p0, Lcom/android/camera/ui/FaceView;->mFocusedColor:I

    iput p1, p0, Lcom/android/camera/ui/FaceView;->mColor:I

    .line 218
    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    return-void
.end method
