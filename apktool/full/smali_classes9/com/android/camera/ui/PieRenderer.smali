.class public Lcom/android/camera/ui/PieRenderer;
.super Lcom/android/camera/ui/OverlayRenderer;
.source "PieRenderer.java"

# interfaces
.implements Lcom/android/camera/ui/FocusIndicator;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/camera/ui/PieRenderer$FucosExposureListener;,
        Lcom/android/camera/ui/PieRenderer$Disappear;,
        Lcom/android/camera/ui/PieRenderer$MainHandler;
    }
.end annotation


# static fields
.field private static final DISAPPEAR_TIMEOUT:I = 0xc8

.field private static final FPS:I = 0x1e

.field private static final MSG_CLOSE:I = 0x1

.field private static final MSG_CLOSE_DELAY:I = 0x3

.field private static final MSG_OPEN:I = 0x0

.field private static final MSG_OPENSUBMENU:I = 0x2

.field private static final PIE_CLOSE_DELAY:J = 0xbb8L

.field private static final SCALING_DOWN_TIME:I = 0x12c

.field private static final SCALING_UP_TIME:I = 0x258

.field private static final STATE_FINISHING:I = 0x2

.field private static final STATE_FOCUSING:I = 0x1

.field private static final STATE_IDLE:I = 0x0

.field private static final STATE_PIE:I = 0x8

.field private static final TAG:Ljava/lang/String; = "PieRenderer"


# instance fields
.field mActivity:Lcom/android/camera/CameraActivity;

.field private mAnimator:Landroid/animation/ValueAnimator;

.field private mBlockFocus:Z

.field private mCenterX:I

.field private mCenterY:I

.field private mDialAngle:I

.field private mDisappear:Ljava/lang/Runnable;

.field private mDisapperRunnable:Ljava/lang/Runnable;

.field private mDrawFocusCount:I

.field private mExposureListener:Lcom/android/camera/ui/PieRenderer$FucosExposureListener;

.field private mFailColor:I

.field private mFocusCancelled:Z

.field private mFocusDisappear:Z

.field private mFocusPaint:Landroid/graphics/Paint;

.field private mFocusX:I

.field private mFocusY:I

.field private mFocused:Z

.field private mHandler:Landroid/os/Handler;

.field private mInnerLineSize:I

.field private mIsFocusSuccess:Z

.field private mStartAnimationAngle:I

.field private volatile mState:I

.field private mSuccessColor:I


# direct methods
.method public constructor <init>(Lcom/android/camera/CameraActivity;)V
    .locals 2

    .line 127
    invoke-direct {p0}, Lcom/android/camera/ui/OverlayRenderer;-><init>()V

    const/4 v0, 0x0

    .line 85
    iput v0, p0, Lcom/android/camera/ui/PieRenderer;->mDrawFocusCount:I

    const/4 v1, 0x1

    .line 90
    iput-boolean v1, p0, Lcom/android/camera/ui/PieRenderer;->mIsFocusSuccess:Z

    .line 91
    iput-boolean v0, p0, Lcom/android/camera/ui/PieRenderer;->mFocusDisappear:Z

    .line 95
    new-instance v0, Lcom/android/camera/ui/PieRenderer$Disappear;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/android/camera/ui/PieRenderer$Disappear;-><init>(Lcom/android/camera/ui/PieRenderer;Lcom/android/camera/ui/PieRenderer$1;)V

    iput-object v0, p0, Lcom/android/camera/ui/PieRenderer;->mDisappear:Ljava/lang/Runnable;

    .line 124
    new-instance v0, Lcom/android/camera/ui/PieRenderer$MainHandler;

    invoke-direct {v0, p0}, Lcom/android/camera/ui/PieRenderer$MainHandler;-><init>(Lcom/android/camera/ui/PieRenderer;)V

    iput-object v0, p0, Lcom/android/camera/ui/PieRenderer;->mHandler:Landroid/os/Handler;

    .line 128
    invoke-direct {p0, p1}, Lcom/android/camera/ui/PieRenderer;->init(Landroid/content/Context;)V

    .line 129
    iput-object p1, p0, Lcom/android/camera/ui/PieRenderer;->mActivity:Lcom/android/camera/CameraActivity;

    return-void
.end method

.method static synthetic access$1002(Lcom/android/camera/ui/PieRenderer;I)I
    .locals 0

    .line 54
    iput p1, p0, Lcom/android/camera/ui/PieRenderer;->mFocusY:I

    return p1
.end method

.method static synthetic access$102(Lcom/android/camera/ui/PieRenderer;Z)Z
    .locals 0

    .line 54
    iput-boolean p1, p0, Lcom/android/camera/ui/PieRenderer;->mFocusDisappear:Z

    return p1
.end method

.method static synthetic access$1100(Lcom/android/camera/ui/PieRenderer;)I
    .locals 0

    .line 54
    iget p0, p0, Lcom/android/camera/ui/PieRenderer;->mCenterY:I

    return p0
.end method

.method static synthetic access$1200(Lcom/android/camera/ui/PieRenderer;)Lcom/android/camera/ui/PieRenderer$FucosExposureListener;
    .locals 0

    .line 54
    iget-object p0, p0, Lcom/android/camera/ui/PieRenderer;->mExposureListener:Lcom/android/camera/ui/PieRenderer$FucosExposureListener;

    return-object p0
.end method

.method static synthetic access$202(Lcom/android/camera/ui/PieRenderer;I)I
    .locals 0

    .line 54
    iput p1, p0, Lcom/android/camera/ui/PieRenderer;->mDrawFocusCount:I

    return p1
.end method

.method static synthetic access$302(Lcom/android/camera/ui/PieRenderer;Z)Z
    .locals 0

    .line 54
    iput-boolean p1, p0, Lcom/android/camera/ui/PieRenderer;->mIsFocusSuccess:Z

    return p1
.end method

.method static synthetic access$400(Lcom/android/camera/ui/PieRenderer;)Z
    .locals 0

    .line 54
    iget-boolean p0, p0, Lcom/android/camera/ui/PieRenderer;->mFocused:Z

    return p0
.end method

.method static synthetic access$402(Lcom/android/camera/ui/PieRenderer;Z)Z
    .locals 0

    .line 54
    iput-boolean p1, p0, Lcom/android/camera/ui/PieRenderer;->mFocused:Z

    return p1
.end method

.method static synthetic access$502(Lcom/android/camera/ui/PieRenderer;I)I
    .locals 0

    .line 54
    iput p1, p0, Lcom/android/camera/ui/PieRenderer;->mDialAngle:I

    return p1
.end method

.method static synthetic access$600(Lcom/android/camera/ui/PieRenderer;)Z
    .locals 0

    .line 54
    iget-boolean p0, p0, Lcom/android/camera/ui/PieRenderer;->mFocusCancelled:Z

    return p0
.end method

.method static synthetic access$700(Lcom/android/camera/ui/PieRenderer;)I
    .locals 0

    .line 54
    iget p0, p0, Lcom/android/camera/ui/PieRenderer;->mState:I

    return p0
.end method

.method static synthetic access$702(Lcom/android/camera/ui/PieRenderer;I)I
    .locals 0

    .line 54
    iput p1, p0, Lcom/android/camera/ui/PieRenderer;->mState:I

    return p1
.end method

.method static synthetic access$802(Lcom/android/camera/ui/PieRenderer;I)I
    .locals 0

    .line 54
    iput p1, p0, Lcom/android/camera/ui/PieRenderer;->mFocusX:I

    return p1
.end method

.method static synthetic access$900(Lcom/android/camera/ui/PieRenderer;)I
    .locals 0

    .line 54
    iget p0, p0, Lcom/android/camera/ui/PieRenderer;->mCenterX:I

    return p0
.end method

.method private cancelFocus()V
    .locals 2

    const/4 v0, 0x1

    .line 326
    iput-boolean v0, p0, Lcom/android/camera/ui/PieRenderer;->mFocusCancelled:Z

    .line 327
    iget-object v0, p0, Lcom/android/camera/ui/OverlayRenderer;->mOverlay:Lcom/android/camera/ui/RenderOverlay;

    iget-object v1, p0, Lcom/android/camera/ui/PieRenderer;->mDisappear:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 328
    iget-object v0, p0, Lcom/android/camera/ui/PieRenderer;->mAnimator:Landroid/animation/ValueAnimator;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->isStarted()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 329
    iget-object v0, p0, Lcom/android/camera/ui/PieRenderer;->mAnimator:Landroid/animation/ValueAnimator;

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->cancel()V

    :cond_0
    const/4 v0, 0x0

    .line 331
    iput-boolean v0, p0, Lcom/android/camera/ui/PieRenderer;->mFocusCancelled:Z

    .line 332
    iput-boolean v0, p0, Lcom/android/camera/ui/PieRenderer;->mFocused:Z

    .line 333
    iput v0, p0, Lcom/android/camera/ui/PieRenderer;->mState:I

    .line 334
    iget-object p0, p0, Lcom/android/camera/ui/PieRenderer;->mFocusPaint:Landroid/graphics/Paint;

    const/4 v0, -0x1

    invoke-virtual {p0, v0}, Landroid/graphics/Paint;->setColor(I)V

    return-void
.end method

.method private getRandomRange()I
    .locals 4

    const-wide/high16 v0, 0x405e000000000000L    # 120.0

    .line 296
    invoke-static {}, Ljava/lang/Math;->random()D

    move-result-wide v2

    mul-double/2addr v2, v0

    const-wide/high16 v0, -0x3fb2000000000000L    # -60.0

    add-double/2addr v2, v0

    double-to-int p0, v2

    return p0
.end method

.method private init(Landroid/content/Context;)V
    .locals 3

    const/4 v0, 0x0

    .line 133
    invoke-virtual {p0, v0}, Lcom/android/camera/ui/OverlayRenderer;->setVisible(Z)V

    .line 134
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    .line 135
    new-instance v1, Landroid/graphics/Paint;

    invoke-direct {v1}, Landroid/graphics/Paint;-><init>()V

    iput-object v1, p0, Lcom/android/camera/ui/PieRenderer;->mFocusPaint:Landroid/graphics/Paint;

    const/4 v2, 0x1

    .line 136
    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 137
    iget-object v1, p0, Lcom/android/camera/ui/PieRenderer;->mFocusPaint:Landroid/graphics/Paint;

    const/4 v2, -0x1

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 138
    iget-object v1, p0, Lcom/android/camera/ui/PieRenderer;->mFocusPaint:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    const-string v1, "#ffd100"

    .line 139
    invoke-static {v1}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v1

    iput v1, p0, Lcom/android/camera/ui/PieRenderer;->mSuccessColor:I

    const/high16 v1, -0x10000

    .line 140
    iput v1, p0, Lcom/android/camera/ui/PieRenderer;->mFailColor:I

    .line 141
    iput v0, p0, Lcom/android/camera/ui/PieRenderer;->mState:I

    .line 142
    iput-boolean v0, p0, Lcom/android/camera/ui/PieRenderer;->mBlockFocus:Z

    const v0, 0x7f07016a

    .line 143
    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p1

    iput p1, p0, Lcom/android/camera/ui/PieRenderer;->mInnerLineSize:I

    return-void
.end method

.method private startAnimation(JZF)V
    .locals 7

    .line 358
    iget v0, p0, Lcom/android/camera/ui/PieRenderer;->mDialAngle:I

    int-to-float v5, v0

    move-object v1, p0

    move-wide v2, p1

    move v4, p3

    move v6, p4

    invoke-direct/range {v1 .. v6}, Lcom/android/camera/ui/PieRenderer;->startAnimation(JZFF)V

    return-void
.end method

.method private startAnimation(JZFF)V
    .locals 3

    const/4 v0, 0x1

    .line 364
    invoke-virtual {p0, v0}, Lcom/android/camera/ui/OverlayRenderer;->setVisible(Z)V

    .line 365
    iget-object v1, p0, Lcom/android/camera/ui/PieRenderer;->mAnimator:Landroid/animation/ValueAnimator;

    if-eqz v1, :cond_0

    invoke-virtual {v1}, Landroid/animation/ValueAnimator;->cancel()V

    :cond_0
    const/4 v1, 0x2

    new-array v1, v1, [F

    const/4 v2, 0x0

    aput p4, v1, v2

    aput p5, v1, v0

    .line 367
    invoke-static {v1}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object p4

    iput-object p4, p0, Lcom/android/camera/ui/PieRenderer;->mAnimator:Landroid/animation/ValueAnimator;

    .line 368
    invoke-virtual {p4, p1, p2}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 369
    iget-object p1, p0, Lcom/android/camera/ui/PieRenderer;->mAnimator:Landroid/animation/ValueAnimator;

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 370
    iget-object p1, p0, Lcom/android/camera/ui/PieRenderer;->mAnimator:Landroid/animation/ValueAnimator;

    new-instance p2, Lcom/android/camera/ui/PieRenderer$1;

    invoke-direct {p2, p0}, Lcom/android/camera/ui/PieRenderer$1;-><init>(Lcom/android/camera/ui/PieRenderer;)V

    invoke-virtual {p1, p2}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 383
    iget-object p1, p0, Lcom/android/camera/ui/PieRenderer;->mAnimator:Landroid/animation/ValueAnimator;

    new-instance p2, Lcom/android/camera/ui/PieRenderer$2;

    invoke-direct {p2, p0, p3}, Lcom/android/camera/ui/PieRenderer$2;-><init>(Lcom/android/camera/ui/PieRenderer;Z)V

    invoke-virtual {p1, p2}, Landroid/animation/ValueAnimator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    .line 404
    iget-object p1, p0, Lcom/android/camera/ui/PieRenderer;->mAnimator:Landroid/animation/ValueAnimator;

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->start()V

    .line 405
    invoke-virtual {p0}, Lcom/android/camera/ui/OverlayRenderer;->update()V

    return-void
.end method


# virtual methods
.method public clear()V
    .locals 1

    const/4 v0, 0x0

    .line 349
    invoke-virtual {p0, v0}, Lcom/android/camera/ui/PieRenderer;->clear(Z)V

    return-void
.end method

.method public clear(Z)V
    .locals 2

    .line 338
    iget v0, p0, Lcom/android/camera/ui/PieRenderer;->mState:I

    const/16 v1, 0x8

    if-ne v0, v1, :cond_0

    return-void

    .line 340
    :cond_0
    invoke-direct {p0}, Lcom/android/camera/ui/PieRenderer;->cancelFocus()V

    .line 341
    iget-object v0, p0, Lcom/android/camera/ui/PieRenderer;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCurrentModule()Lcom/android/camera/CaptureModule;

    move-result-object v0

    const/4 v1, 0x0

    iput v1, v0, Lcom/android/camera/CaptureModule;->focusNum:I

    if-nez p1, :cond_1

    .line 343
    iget-object p1, p0, Lcom/android/camera/ui/OverlayRenderer;->mOverlay:Lcom/android/camera/ui/RenderOverlay;

    iget-object p0, p0, Lcom/android/camera/ui/PieRenderer;->mDisappear:Ljava/lang/Runnable;

    invoke-virtual {p1, p0}, Landroid/widget/FrameLayout;->post(Ljava/lang/Runnable;)Z

    :cond_1
    return-void
.end method

.method public drawFocus(Landroid/graphics/Canvas;)V
    .locals 0

    .line 0
    return-void
.end method

.method public getFocusX()I
    .locals 0

    .line 228
    iget p0, p0, Lcom/android/camera/ui/PieRenderer;->mFocusX:I

    return p0
.end method

.method public getFocusY()I
    .locals 0

    .line 232
    iget p0, p0, Lcom/android/camera/ui/PieRenderer;->mFocusY:I

    return p0
.end method

.method public getState()I
    .locals 0

    .line 224
    iget p0, p0, Lcom/android/camera/ui/PieRenderer;->mState:I

    return p0
.end method

.method public handlesTouch()Z
    .locals 0

    .line 0
    const/4 p0, 0x1

    return p0
.end method

.method public isOpen()Z
    .locals 0

    .line 0
    const/4 p0, 0x1

    return p0
.end method

.method public isVisible()Z
    .locals 0

    .line 254
    invoke-super {p0}, Lcom/android/camera/ui/OverlayRenderer;->isVisible()Z

    move-result p0

    return p0
.end method

.method public layout(IIII)V
    .locals 0

    .line 167
    invoke-super {p0, p1, p2, p3, p4}, Lcom/android/camera/ui/OverlayRenderer;->layout(IIII)V

    sub-int/2addr p3, p1

    .line 168
    div-int/lit8 p3, p3, 0x2

    iput p3, p0, Lcom/android/camera/ui/PieRenderer;->mCenterX:I

    sub-int/2addr p4, p2

    .line 169
    div-int/lit8 p4, p4, 0x2

    iput p4, p0, Lcom/android/camera/ui/PieRenderer;->mCenterY:I

    .line 170
    iget-object p1, p0, Lcom/android/camera/ui/PieRenderer;->mExposureListener:Lcom/android/camera/ui/PieRenderer$FucosExposureListener;

    if-eqz p1, :cond_0

    .line 171
    invoke-interface {p1}, Lcom/android/camera/ui/PieRenderer$FucosExposureListener;->onFoucsDisappear()V

    .line 173
    :cond_0
    iget p1, p0, Lcom/android/camera/ui/PieRenderer;->mCenterX:I

    iput p1, p0, Lcom/android/camera/ui/PieRenderer;->mFocusX:I

    .line 174
    iget p1, p0, Lcom/android/camera/ui/PieRenderer;->mCenterY:I

    iput p1, p0, Lcom/android/camera/ui/PieRenderer;->mFocusY:I

    return-void
.end method

.method public onDraw(Landroid/graphics/Canvas;)V
    .locals 2

    .line 192
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    move-result v0

    .line 193
    iget-boolean v1, p0, Lcom/android/camera/ui/PieRenderer;->mFocusDisappear:Z

    if-eqz v1, :cond_3

    .line 194
    iget p1, p0, Lcom/android/camera/ui/PieRenderer;->mDrawFocusCount:I

    const/16 v0, 0x80

    const/4 v1, 0x0

    if-ge p1, v0, :cond_2

    iget-boolean p1, p0, Lcom/android/camera/ui/PieRenderer;->mIsFocusSuccess:Z

    if-eqz p1, :cond_2

    .line 195
    iget-object p1, p0, Lcom/android/camera/ui/PieRenderer;->mFocusPaint:Landroid/graphics/Paint;

    iget v0, p0, Lcom/android/camera/ui/PieRenderer;->mSuccessColor:I

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 198
    iget p1, p0, Lcom/android/camera/ui/PieRenderer;->mDrawFocusCount:I

    rsub-int p1, p1, 0xff

    if-ltz p1, :cond_0

    .line 200
    iget-object v0, p0, Lcom/android/camera/ui/PieRenderer;->mFocusPaint:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setAlpha(I)V

    goto :goto_0

    .line 202
    :cond_0
    iget-object v0, p0, Lcom/android/camera/ui/PieRenderer;->mFocusPaint:Landroid/graphics/Paint;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 204
    :goto_0
    iget v0, p0, Lcom/android/camera/ui/PieRenderer;->mDrawFocusCount:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/android/camera/ui/PieRenderer;->mDrawFocusCount:I

    .line 205
    iget-object v0, p0, Lcom/android/camera/ui/PieRenderer;->mExposureListener:Lcom/android/camera/ui/PieRenderer$FucosExposureListener;

    if-eqz v0, :cond_1

    .line 206
    invoke-interface {v0, p1}, Lcom/android/camera/ui/PieRenderer$FucosExposureListener;->setFoucsDisappearAlpha(I)V

    .line 208
    :cond_1
    invoke-virtual {p0}, Lcom/android/camera/ui/OverlayRenderer;->update()V

    return-void

    .line 211
    :cond_2
    iput-boolean v1, p0, Lcom/android/camera/ui/PieRenderer;->mFocusDisappear:Z

    .line 212
    iput v1, p0, Lcom/android/camera/ui/PieRenderer;->mDrawFocusCount:I

    return-void

    .line 217
    :cond_3
    iget p0, p0, Lcom/android/camera/ui/PieRenderer;->mState:I

    const/4 v1, 0x2

    if-ne p0, v1, :cond_4

    .line 218
    invoke-virtual {p1, v0}, Landroid/graphics/Canvas;->restoreToCount(I)V

    :cond_4
    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 0

    .line 237
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    .line 238
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    .line 239
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    const/4 p0, 0x0

    return p0
.end method

.method public resetFocusDisappear()V
    .locals 4

    const/4 v0, 0x0

    .line 178
    iput-boolean v0, p0, Lcom/android/camera/ui/PieRenderer;->mFocusDisappear:Z

    .line 179
    iput v0, p0, Lcom/android/camera/ui/PieRenderer;->mDrawFocusCount:I

    const/4 v0, 0x2

    .line 180
    iput v0, p0, Lcom/android/camera/ui/PieRenderer;->mState:I

    .line 181
    invoke-virtual {p0}, Lcom/android/camera/ui/OverlayRenderer;->update()V

    .line 182
    iget-object v0, p0, Lcom/android/camera/ui/PieRenderer;->mExposureListener:Lcom/android/camera/ui/PieRenderer$FucosExposureListener;

    if-eqz v0, :cond_0

    const/16 v1, 0xff

    .line 183
    invoke-interface {v0, v1}, Lcom/android/camera/ui/PieRenderer$FucosExposureListener;->setFoucsDisappearAlpha(I)V

    .line 185
    :cond_0
    iget-object v0, p0, Lcom/android/camera/ui/OverlayRenderer;->mOverlay:Lcom/android/camera/ui/RenderOverlay;

    iget-object v1, p0, Lcom/android/camera/ui/PieRenderer;->mDisappear:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 186
    iget-object v0, p0, Lcom/android/camera/ui/PieRenderer;->mHandler:Landroid/os/Handler;

    const/4 v1, 0x3

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeMessages(I)V

    .line 187
    iget-object p0, p0, Lcom/android/camera/ui/PieRenderer;->mHandler:Landroid/os/Handler;

    const-wide/16 v2, 0xbb8

    invoke-virtual {p0, v1, v2, v3}, Landroid/os/Handler;->sendEmptyMessageDelayed(IJ)Z

    return-void
.end method

.method public setBlockFocus(Z)V
    .locals 0

    .line 264
    iput-boolean p1, p0, Lcom/android/camera/ui/PieRenderer;->mBlockFocus:Z

    if-eqz p1, :cond_0

    .line 266
    invoke-virtual {p0}, Lcom/android/camera/ui/PieRenderer;->clear()V

    :cond_0
    return-void
.end method

.method public setFocus(II)V
    .locals 2

    .line 271
    iget-object v0, p0, Lcom/android/camera/ui/OverlayRenderer;->mOverlay:Lcom/android/camera/ui/RenderOverlay;

    iget-object v1, p0, Lcom/android/camera/ui/PieRenderer;->mDisappear:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->removeCallbacks(Ljava/lang/Runnable;)Z

    const/4 v0, 0x0

    .line 272
    iput-boolean v0, p0, Lcom/android/camera/ui/PieRenderer;->mFocusDisappear:Z

    .line 273
    iget-object v0, p0, Lcom/android/camera/ui/PieRenderer;->mExposureListener:Lcom/android/camera/ui/PieRenderer$FucosExposureListener;

    if-eqz v0, :cond_0

    const/16 v1, 0xff

    invoke-interface {v0, v1}, Lcom/android/camera/ui/PieRenderer$FucosExposureListener;->setFoucsDisappearAlpha(I)V

    .line 274
    :cond_0
    iput p1, p0, Lcom/android/camera/ui/PieRenderer;->mFocusX:I

    .line 275
    iput p2, p0, Lcom/android/camera/ui/PieRenderer;->mFocusY:I

    return-void
.end method

.method public setFucosExposureListener(Lcom/android/camera/ui/PieRenderer$FucosExposureListener;)V
    .locals 0

    .line 148
    iput-object p1, p0, Lcom/android/camera/ui/PieRenderer;->mExposureListener:Lcom/android/camera/ui/PieRenderer$FucosExposureListener;

    return-void
.end method

.method public showFail(Z)V
    .locals 3

    .line 314
    iget v0, p0, Lcom/android/camera/ui/PieRenderer;->mState:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_1

    if-eqz p1, :cond_0

    .line 316
    iget-object v0, p0, Lcom/android/camera/ui/PieRenderer;->mHandler:Landroid/os/Handler;

    const/4 v1, 0x3

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeMessages(I)V

    .line 318
    :cond_0
    iget v0, p0, Lcom/android/camera/ui/PieRenderer;->mStartAnimationAngle:I

    int-to-float v0, v0

    const-wide/16 v1, 0x12c

    invoke-direct {p0, v1, v2, p1, v0}, Lcom/android/camera/ui/PieRenderer;->startAnimation(JZF)V

    const/4 p1, 0x2

    .line 320
    iput p1, p0, Lcom/android/camera/ui/PieRenderer;->mState:I

    const/4 p1, 0x0

    .line 321
    iput-boolean p1, p0, Lcom/android/camera/ui/PieRenderer;->mFocused:Z

    :cond_1
    return-void
.end method

.method public showInCenter()V
    .locals 2

    .line 152
    iget v0, p0, Lcom/android/camera/ui/PieRenderer;->mState:I

    const/16 v1, 0x8

    if-ne v0, v1, :cond_0

    invoke-virtual {p0}, Lcom/android/camera/ui/PieRenderer;->isVisible()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 155
    :cond_0
    iget v0, p0, Lcom/android/camera/ui/PieRenderer;->mState:I

    if-eqz v0, :cond_1

    .line 156
    invoke-direct {p0}, Lcom/android/camera/ui/PieRenderer;->cancelFocus()V

    :cond_1
    :goto_0
    return-void
.end method

.method public showStart()V
    .locals 9

    const/4 v0, 0x0

    .line 280
    iput-boolean v0, p0, Lcom/android/camera/ui/PieRenderer;->mFocusDisappear:Z

    .line 281
    iget v0, p0, Lcom/android/camera/ui/PieRenderer;->mState:I

    const/16 v1, 0x8

    if-ne v0, v1, :cond_0

    return-void

    .line 283
    :cond_0
    iget-object v0, p0, Lcom/android/camera/ui/PieRenderer;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCurrentModule()Lcom/android/camera/CaptureModule;

    move-result-object v0

    iget v1, v0, Lcom/android/camera/CaptureModule;->focusNum:I

    const/4 v2, 0x1

    add-int/2addr v1, v2

    iput v1, v0, Lcom/android/camera/CaptureModule;->focusNum:I

    .line 284
    invoke-direct {p0}, Lcom/android/camera/ui/PieRenderer;->cancelFocus()V

    const/16 v0, 0x43

    .line 285
    iput v0, p0, Lcom/android/camera/ui/PieRenderer;->mStartAnimationAngle:I

    .line 286
    invoke-direct {p0}, Lcom/android/camera/ui/PieRenderer;->getRandomRange()I

    move-result v0

    const-wide/16 v4, 0x258

    const/4 v6, 0x0

    .line 287
    iget v1, p0, Lcom/android/camera/ui/PieRenderer;->mStartAnimationAngle:I

    int-to-float v7, v1

    add-int/2addr v1, v0

    int-to-float v8, v1

    move-object v3, p0

    invoke-direct/range {v3 .. v8}, Lcom/android/camera/ui/PieRenderer;->startAnimation(JZFF)V

    .line 289
    iput v2, p0, Lcom/android/camera/ui/PieRenderer;->mState:I

    .line 291
    iget-object v0, p0, Lcom/android/camera/ui/PieRenderer;->mHandler:Landroid/os/Handler;

    const/4 v1, 0x3

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeMessages(I)V

    .line 292
    iget-object p0, p0, Lcom/android/camera/ui/PieRenderer;->mHandler:Landroid/os/Handler;

    const-wide/16 v2, 0xbb8

    invoke-virtual {p0, v1, v2, v3}, Landroid/os/Handler;->sendEmptyMessageDelayed(IJ)Z

    return-void
.end method

.method public showSuccess(Z)V
    .locals 4

    .line 301
    iget v0, p0, Lcom/android/camera/ui/PieRenderer;->mState:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_1

    if-eqz p1, :cond_0

    .line 303
    iget-object v0, p0, Lcom/android/camera/ui/PieRenderer;->mHandler:Landroid/os/Handler;

    const/4 v2, 0x3

    invoke-virtual {v0, v2}, Landroid/os/Handler;->removeMessages(I)V

    .line 305
    :cond_0
    iget v0, p0, Lcom/android/camera/ui/PieRenderer;->mStartAnimationAngle:I

    int-to-float v0, v0

    const-wide/16 v2, 0x12c

    invoke-direct {p0, v2, v3, p1, v0}, Lcom/android/camera/ui/PieRenderer;->startAnimation(JZF)V

    const/4 p1, 0x2

    .line 307
    iput p1, p0, Lcom/android/camera/ui/PieRenderer;->mState:I

    .line 308
    iput-boolean v1, p0, Lcom/android/camera/ui/PieRenderer;->mFocused:Z

    :cond_1
    return-void
.end method
