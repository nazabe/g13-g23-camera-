.class public Lcom/android/camera/ui/TrackingFocusRenderer;
.super Lcom/android/camera/ui/OverlayRenderer;
.source "TrackingFocusRenderer.java"

# interfaces
.implements Lcom/android/camera/ui/FocusIndicator;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/camera/ui/TrackingFocusRenderer$FocusRequestThread;
    }
.end annotation


# static fields
.field private static final CIRCLE_THUMB_SIZE:I = 0x64

.field private static final DEBUG:Z = false

.field public static final STATUS_INIT:I = 0x0

.field public static final STATUS_INPUT:I = 0x1

.field public static final STATUS_TRACKED:I = 0x3

.field public static final STATUS_TRACKING:I = 0x2

.field private static final TAG:Ljava/lang/String; = "TrackingFocusRenderer"


# instance fields
.field private mActivity:Lcom/android/camera/CameraActivity;

.field private mFocusRequestThread:Lcom/android/camera/ui/TrackingFocusRenderer$FocusRequestThread;

.field private mInX:I

.field private mInY:I

.field private mIsFlipped:Z

.field private mLock:Ljava/lang/Object;

.field private mModule:Lcom/android/camera/CaptureModule;

.field private mRect:Landroid/graphics/Rect;

.field private mResult:Lcom/android/camera/imageprocessor/filter/TrackingFocusFrameListener$Result;

.field private mStatus:I

.field private mSurfaceDim:Landroid/graphics/Rect;

.field private mTargetPaint:Landroid/graphics/Paint;

.field private mUI:Lcom/android/camera/CaptureUI;


# direct methods
.method public constructor <init>(Lcom/android/camera/CameraActivity;Lcom/android/camera/CaptureModule;Lcom/android/camera/CaptureUI;)V
    .locals 1

    .line 103
    invoke-direct {p0}, Lcom/android/camera/ui/OverlayRenderer;-><init>()V

    const/4 v0, 0x0

    .line 45
    iput-object v0, p0, Lcom/android/camera/ui/TrackingFocusRenderer;->mFocusRequestThread:Lcom/android/camera/ui/TrackingFocusRenderer$FocusRequestThread;

    const/4 v0, -0x1

    .line 50
    iput v0, p0, Lcom/android/camera/ui/TrackingFocusRenderer;->mInX:I

    .line 51
    iput v0, p0, Lcom/android/camera/ui/TrackingFocusRenderer;->mInY:I

    .line 53
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/android/camera/ui/TrackingFocusRenderer;->mLock:Ljava/lang/Object;

    const/4 v0, 0x0

    .line 61
    iput v0, p0, Lcom/android/camera/ui/TrackingFocusRenderer;->mStatus:I

    .line 62
    iput-boolean v0, p0, Lcom/android/camera/ui/TrackingFocusRenderer;->mIsFlipped:Z

    .line 104
    iput-object p1, p0, Lcom/android/camera/ui/TrackingFocusRenderer;->mActivity:Lcom/android/camera/CameraActivity;

    .line 105
    iput-object p2, p0, Lcom/android/camera/ui/TrackingFocusRenderer;->mModule:Lcom/android/camera/CaptureModule;

    .line 106
    iput-object p3, p0, Lcom/android/camera/ui/TrackingFocusRenderer;->mUI:Lcom/android/camera/CaptureUI;

    .line 107
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1}, Landroid/graphics/Paint;-><init>()V

    iput-object p1, p0, Lcom/android/camera/ui/TrackingFocusRenderer;->mTargetPaint:Landroid/graphics/Paint;

    const/high16 p2, 0x40800000    # 4.0f

    .line 108
    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 109
    iget-object p0, p0, Lcom/android/camera/ui/TrackingFocusRenderer;->mTargetPaint:Landroid/graphics/Paint;

    sget-object p1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {p0, p1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    return-void
.end method

.method static synthetic access$100(Lcom/android/camera/ui/TrackingFocusRenderer;)Lcom/android/camera/CaptureModule;
    .locals 0

    .line 44
    iget-object p0, p0, Lcom/android/camera/ui/TrackingFocusRenderer;->mModule:Lcom/android/camera/CaptureModule;

    return-object p0
.end method

.method private printErrorLog(Ljava/lang/String;)V
    .locals 0

    .line 0
    return-void
.end method

.method private translateToSurface(Landroid/graphics/Rect;II)Landroid/graphics/Rect;
    .locals 5

    add-int/lit8 v0, p3, -0x1

    .line 175
    invoke-virtual {p1}, Landroid/graphics/Rect;->centerY()I

    move-result v1

    sub-int/2addr v0, v1

    .line 176
    invoke-virtual {p1}, Landroid/graphics/Rect;->centerX()I

    move-result v1

    .line 178
    iget-object v2, p0, Lcom/android/camera/ui/TrackingFocusRenderer;->mModule:Lcom/android/camera/CaptureModule;

    invoke-virtual {v2}, Lcom/android/camera/CaptureModule;->isBackCamera()Z

    move-result v2

    if-nez v2, :cond_1

    .line 179
    iget-boolean v2, p0, Lcom/android/camera/ui/TrackingFocusRenderer;->mIsFlipped:Z

    if-eqz v2, :cond_0

    add-int/lit8 v1, p2, -0x1

    .line 180
    invoke-virtual {p1}, Landroid/graphics/Rect;->centerX()I

    move-result v2

    goto :goto_0

    .line 182
    :cond_0
    invoke-virtual {p1}, Landroid/graphics/Rect;->centerY()I

    move-result v0

    goto :goto_1

    .line 185
    :cond_1
    iget-boolean v2, p0, Lcom/android/camera/ui/TrackingFocusRenderer;->mIsFlipped:Z

    if-eqz v2, :cond_2

    .line 186
    invoke-virtual {p1}, Landroid/graphics/Rect;->centerY()I

    move-result v0

    add-int/lit8 v1, p2, -0x1

    .line 187
    invoke-virtual {p1}, Landroid/graphics/Rect;->centerX()I

    move-result v2

    :goto_0
    sub-int/2addr v1, v2

    .line 191
    :cond_2
    :goto_1
    invoke-virtual {p1}, Landroid/graphics/Rect;->height()I

    move-result v2

    int-to-float v2, v2

    iget-object v3, p0, Lcom/android/camera/ui/TrackingFocusRenderer;->mSurfaceDim:Landroid/graphics/Rect;

    invoke-virtual {v3}, Landroid/graphics/Rect;->width()I

    move-result v3

    int-to-float v3, v3

    int-to-float p3, p3

    div-float/2addr v3, p3

    mul-float/2addr v2, v3

    float-to-int v2, v2

    .line 192
    invoke-virtual {p1}, Landroid/graphics/Rect;->width()I

    move-result p1

    int-to-float p1, p1

    iget-object v3, p0, Lcom/android/camera/ui/TrackingFocusRenderer;->mSurfaceDim:Landroid/graphics/Rect;

    invoke-virtual {v3}, Landroid/graphics/Rect;->height()I

    move-result v3

    int-to-float v3, v3

    int-to-float p2, p2

    div-float/2addr v3, p2

    mul-float/2addr p1, v3

    float-to-int p1, p1

    .line 193
    iget-object v3, p0, Lcom/android/camera/ui/TrackingFocusRenderer;->mSurfaceDim:Landroid/graphics/Rect;

    iget v4, v3, Landroid/graphics/Rect;->left:I

    int-to-float v0, v0

    invoke-virtual {v3}, Landroid/graphics/Rect;->width()I

    move-result v3

    int-to-float v3, v3

    div-float/2addr v3, p3

    mul-float/2addr v0, v3

    float-to-int p3, v0

    add-int/2addr v4, p3

    .line 194
    iget-object p0, p0, Lcom/android/camera/ui/TrackingFocusRenderer;->mSurfaceDim:Landroid/graphics/Rect;

    iget p3, p0, Landroid/graphics/Rect;->top:I

    int-to-float v0, v1

    invoke-virtual {p0}, Landroid/graphics/Rect;->height()I

    move-result p0

    int-to-float p0, p0

    div-float/2addr p0, p2

    mul-float/2addr v0, p0

    float-to-int p0, v0

    add-int/2addr p3, p0

    .line 195
    new-instance p0, Landroid/graphics/Rect;

    invoke-direct {p0}, Landroid/graphics/Rect;-><init>()V

    .line 196
    div-int/lit8 p2, v2, 0x2

    sub-int/2addr v4, p2

    iput v4, p0, Landroid/graphics/Rect;->left:I

    .line 197
    div-int/lit8 p2, p1, 0x2

    sub-int/2addr p3, p2

    iput p3, p0, Landroid/graphics/Rect;->top:I

    add-int/2addr v4, v2

    .line 198
    iput v4, p0, Landroid/graphics/Rect;->right:I

    add-int/2addr p3, p1

    .line 199
    iput p3, p0, Landroid/graphics/Rect;->bottom:I

    return-object p0
.end method


# virtual methods
.method public clear()V
    .locals 0

    .line 0
    return-void
.end method

.method public getInputCords(II)[I
    .locals 7

    .line 141
    iget-object v0, p0, Lcom/android/camera/ui/TrackingFocusRenderer;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 142
    :try_start_0
    iget v1, p0, Lcom/android/camera/ui/TrackingFocusRenderer;->mStatus:I

    const/4 v2, 0x1

    if-eq v1, v2, :cond_0

    .line 143
    monitor-exit v0

    const/4 p0, 0x0

    return-object p0

    :cond_0
    const/4 v1, 0x2

    .line 145
    iput v1, p0, Lcom/android/camera/ui/TrackingFocusRenderer;->mStatus:I

    .line 146
    iget-object v1, p0, Lcom/android/camera/ui/TrackingFocusRenderer;->mUI:Lcom/android/camera/CaptureUI;

    invoke-virtual {v1}, Lcom/android/camera/CaptureUI;->getDisplaySize()Landroid/graphics/Point;

    move-result-object v1

    iget v1, v1, Landroid/graphics/Point;->y:I

    sub-int/2addr v1, v2

    iget v3, p0, Lcom/android/camera/ui/TrackingFocusRenderer;->mInY:I

    sub-int/2addr v1, v3

    .line 147
    iget v3, p0, Lcom/android/camera/ui/TrackingFocusRenderer;->mInX:I

    .line 148
    iget-object v4, p0, Lcom/android/camera/ui/TrackingFocusRenderer;->mUI:Lcom/android/camera/CaptureUI;

    invoke-virtual {v4}, Lcom/android/camera/CaptureUI;->getDisplaySize()Landroid/graphics/Point;

    move-result-object v4

    iget v4, v4, Landroid/graphics/Point;->y:I

    iget-object v5, p0, Lcom/android/camera/ui/TrackingFocusRenderer;->mSurfaceDim:Landroid/graphics/Rect;

    iget v6, v5, Landroid/graphics/Rect;->bottom:I

    sub-int/2addr v4, v6

    sub-int/2addr v1, v4

    int-to-float v1, v1

    int-to-float v4, p1

    .line 149
    invoke-virtual {v5}, Landroid/graphics/Rect;->height()I

    move-result v5

    int-to-float v5, v5

    div-float/2addr v4, v5

    mul-float/2addr v1, v4

    float-to-int v1, v1

    .line 150
    iget-object v4, p0, Lcom/android/camera/ui/TrackingFocusRenderer;->mSurfaceDim:Landroid/graphics/Rect;

    iget v5, v4, Landroid/graphics/Rect;->left:I

    sub-int/2addr v3, v5

    int-to-float v3, v3

    int-to-float v5, p2

    invoke-virtual {v4}, Landroid/graphics/Rect;->width()I

    move-result v4

    int-to-float v4, v4

    div-float/2addr v5, v4

    mul-float/2addr v3, v5

    float-to-int v3, v3

    .line 153
    iget-object v4, p0, Lcom/android/camera/ui/TrackingFocusRenderer;->mModule:Lcom/android/camera/CaptureModule;

    invoke-virtual {v4}, Lcom/android/camera/CaptureModule;->isBackCamera()Z

    move-result v4

    if-eqz v4, :cond_1

    .line 154
    iget-boolean p0, p0, Lcom/android/camera/ui/TrackingFocusRenderer;->mIsFlipped:Z

    if-nez p0, :cond_3

    sub-int/2addr p1, v2

    sub-int v1, p1, v1

    goto :goto_0

    .line 159
    :cond_1
    iget-boolean p0, p0, Lcom/android/camera/ui/TrackingFocusRenderer;->mIsFlipped:Z

    if-nez p0, :cond_2

    sub-int/2addr p1, v2

    sub-int v1, p1, v1

    goto :goto_1

    :cond_2
    :goto_0
    sub-int/2addr p2, v2

    sub-int v3, p2, v3

    .line 166
    :cond_3
    :goto_1
    filled-new-array {v1, v3}, [I

    move-result-object p0

    monitor-exit v0

    return-object p0

    :catchall_0
    move-exception p0

    .line 167
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method

.method public handlesTouch()Z
    .locals 0

    .line 0
    const/4 p0, 0x1

    return p0
.end method

.method public onDraw(Landroid/graphics/Canvas;)V
    .locals 3

    .line 224
    iget v0, p0, Lcom/android/camera/ui/TrackingFocusRenderer;->mStatus:I

    const/4 v1, 0x3

    if-ne v0, v1, :cond_0

    .line 225
    iget-object v0, p0, Lcom/android/camera/ui/TrackingFocusRenderer;->mRect:Landroid/graphics/Rect;

    if-eqz v0, :cond_2

    .line 226
    iget-object v0, p0, Lcom/android/camera/ui/TrackingFocusRenderer;->mTargetPaint:Landroid/graphics/Paint;

    const v1, -0xff0100

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 227
    iget-object v0, p0, Lcom/android/camera/ui/TrackingFocusRenderer;->mRect:Landroid/graphics/Rect;

    iget-object p0, p0, Lcom/android/camera/ui/TrackingFocusRenderer;->mTargetPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, p0}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/Rect;Landroid/graphics/Paint;)V

    goto :goto_0

    :cond_0
    const/4 v1, 0x2

    const/high16 v2, -0x10000

    if-ne v0, v1, :cond_1

    .line 230
    iget-object v0, p0, Lcom/android/camera/ui/TrackingFocusRenderer;->mRect:Landroid/graphics/Rect;

    if-eqz v0, :cond_2

    .line 231
    iget-object v0, p0, Lcom/android/camera/ui/TrackingFocusRenderer;->mTargetPaint:Landroid/graphics/Paint;

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 232
    iget-object v0, p0, Lcom/android/camera/ui/TrackingFocusRenderer;->mRect:Landroid/graphics/Rect;

    iget-object p0, p0, Lcom/android/camera/ui/TrackingFocusRenderer;->mTargetPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, p0}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/Rect;Landroid/graphics/Paint;)V

    goto :goto_0

    :cond_1
    const/4 v1, 0x1

    if-ne v0, v1, :cond_2

    .line 235
    iget-object v0, p0, Lcom/android/camera/ui/TrackingFocusRenderer;->mTargetPaint:Landroid/graphics/Paint;

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 236
    iget v0, p0, Lcom/android/camera/ui/TrackingFocusRenderer;->mInX:I

    int-to-float v0, v0

    iget v1, p0, Lcom/android/camera/ui/TrackingFocusRenderer;->mInY:I

    int-to-float v1, v1

    const/high16 v2, 0x42c80000    # 100.0f

    iget-object p0, p0, Lcom/android/camera/ui/TrackingFocusRenderer;->mTargetPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1, v2, p0}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    :cond_2
    :goto_0
    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 4

    .line 119
    iget-object v0, p0, Lcom/android/camera/ui/TrackingFocusRenderer;->mSurfaceDim:Landroid/graphics/Rect;

    const/4 v1, 0x1

    if-nez v0, :cond_0

    return v1

    .line 122
    :cond_0
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    if-eq v0, v1, :cond_1

    goto :goto_0

    .line 126
    :cond_1
    iget-object v0, p0, Lcom/android/camera/ui/TrackingFocusRenderer;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 127
    :try_start_0
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v2

    float-to-int v2, v2

    iput v2, p0, Lcom/android/camera/ui/TrackingFocusRenderer;->mInX:I

    .line 128
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    float-to-int p1, p1

    iput p1, p0, Lcom/android/camera/ui/TrackingFocusRenderer;->mInY:I

    .line 129
    iget-object v2, p0, Lcom/android/camera/ui/TrackingFocusRenderer;->mSurfaceDim:Landroid/graphics/Rect;

    iget v3, p0, Lcom/android/camera/ui/TrackingFocusRenderer;->mInX:I

    invoke-virtual {v2, v3, p1}, Landroid/graphics/Rect;->contains(II)Z

    move-result p1

    if-nez p1, :cond_2

    .line 130
    monitor-exit v0

    goto :goto_0

    .line 132
    :cond_2
    iput v1, p0, Lcom/android/camera/ui/TrackingFocusRenderer;->mStatus:I

    .line 133
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 134
    invoke-virtual {p0}, Lcom/android/camera/ui/OverlayRenderer;->update()V

    :goto_0
    return v1

    :catchall_0
    move-exception p0

    .line 133
    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0
.end method

.method public putRegisteredCords(Lcom/android/camera/imageprocessor/filter/TrackingFocusFrameListener$Result;II)V
    .locals 2

    .line 204
    iget-object v0, p0, Lcom/android/camera/ui/TrackingFocusRenderer;->mLock:Ljava/lang/Object;

    monitor-enter v0

    if-eqz p1, :cond_1

    .line 205
    :try_start_0
    iget-object v1, p1, Lcom/android/camera/imageprocessor/filter/TrackingFocusFrameListener$Result;->pos:Landroid/graphics/Rect;

    if-eqz v1, :cond_1

    .line 206
    invoke-virtual {v1}, Landroid/graphics/Rect;->width()I

    move-result v1

    if-nez v1, :cond_0

    iget-object v1, p1, Lcom/android/camera/imageprocessor/filter/TrackingFocusFrameListener$Result;->pos:Landroid/graphics/Rect;

    invoke-virtual {v1}, Landroid/graphics/Rect;->height()I

    move-result v1

    if-eqz v1, :cond_1

    .line 207
    :cond_0
    iget-object v1, p1, Lcom/android/camera/imageprocessor/filter/TrackingFocusFrameListener$Result;->pos:Landroid/graphics/Rect;

    invoke-direct {p0, v1, p2, p3}, Lcom/android/camera/ui/TrackingFocusRenderer;->translateToSurface(Landroid/graphics/Rect;II)Landroid/graphics/Rect;

    move-result-object p2

    iput-object p2, p1, Lcom/android/camera/imageprocessor/filter/TrackingFocusFrameListener$Result;->pos:Landroid/graphics/Rect;

    .line 208
    iput-object p1, p0, Lcom/android/camera/ui/TrackingFocusRenderer;->mResult:Lcom/android/camera/imageprocessor/filter/TrackingFocusFrameListener$Result;

    const/4 p1, 0x3

    .line 209
    iput p1, p0, Lcom/android/camera/ui/TrackingFocusRenderer;->mStatus:I

    goto :goto_0

    :cond_1
    const/4 p1, 0x2

    .line 211
    iput p1, p0, Lcom/android/camera/ui/TrackingFocusRenderer;->mStatus:I

    .line 213
    :goto_0
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 214
    iget-object p1, p0, Lcom/android/camera/ui/TrackingFocusRenderer;->mActivity:Lcom/android/camera/CameraActivity;

    new-instance p2, Lcom/android/camera/ui/TrackingFocusRenderer$1;

    invoke-direct {p2, p0}, Lcom/android/camera/ui/TrackingFocusRenderer$1;-><init>(Lcom/android/camera/ui/TrackingFocusRenderer;)V

    invoke-virtual {p1, p2}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void

    :catchall_0
    move-exception p0

    .line 213
    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0
.end method

.method public setSurfaceDim(IIII)V
    .locals 1

    .line 100
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0, p1, p2, p3, p4}, Landroid/graphics/Rect;-><init>(IIII)V

    iput-object v0, p0, Lcom/android/camera/ui/TrackingFocusRenderer;->mSurfaceDim:Landroid/graphics/Rect;

    return-void
.end method

.method public setVisible(Z)V
    .locals 3

    .line 75
    invoke-super {p0, p1}, Lcom/android/camera/ui/OverlayRenderer;->setVisible(Z)V

    .line 76
    iget-object v0, p0, Lcom/android/camera/ui/TrackingFocusRenderer;->mModule:Lcom/android/camera/CaptureModule;

    invoke-virtual {v0}, Lcom/android/camera/CaptureModule;->getMainCameraCharacteristics()Landroid/hardware/camera2/CameraCharacteristics;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/android/camera/ui/TrackingFocusRenderer;->mModule:Lcom/android/camera/CaptureModule;

    .line 77
    invoke-virtual {v0}, Lcom/android/camera/CaptureModule;->getMainCameraCharacteristics()Landroid/hardware/camera2/CameraCharacteristics;

    move-result-object v0

    sget-object v2, Landroid/hardware/camera2/CameraCharacteristics;->SENSOR_ORIENTATION:Landroid/hardware/camera2/CameraCharacteristics$Key;

    invoke-virtual {v0, v2}, Landroid/hardware/camera2/CameraCharacteristics;->get(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    const/16 v2, 0x10e

    if-ne v0, v2, :cond_0

    const/4 v0, 0x1

    .line 78
    iput-boolean v0, p0, Lcom/android/camera/ui/TrackingFocusRenderer;->mIsFlipped:Z

    goto :goto_0

    .line 80
    :cond_0
    iput-boolean v1, p0, Lcom/android/camera/ui/TrackingFocusRenderer;->mIsFlipped:Z

    :goto_0
    const/4 v0, 0x0

    if-nez p1, :cond_1

    .line 84
    iget-object p1, p0, Lcom/android/camera/ui/TrackingFocusRenderer;->mLock:Ljava/lang/Object;

    monitor-enter p1

    .line 85
    :try_start_0
    iput v1, p0, Lcom/android/camera/ui/TrackingFocusRenderer;->mStatus:I

    .line 86
    iput v1, p0, Lcom/android/camera/ui/TrackingFocusRenderer;->mInX:I

    .line 87
    iput v1, p0, Lcom/android/camera/ui/TrackingFocusRenderer;->mInY:I

    .line 88
    monitor-exit p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 89
    iget-object p1, p0, Lcom/android/camera/ui/TrackingFocusRenderer;->mFocusRequestThread:Lcom/android/camera/ui/TrackingFocusRenderer$FocusRequestThread;

    if-eqz p1, :cond_2

    .line 90
    invoke-virtual {p1}, Lcom/android/camera/ui/TrackingFocusRenderer$FocusRequestThread;->kill()V

    .line 91
    iput-object v0, p0, Lcom/android/camera/ui/TrackingFocusRenderer;->mFocusRequestThread:Lcom/android/camera/ui/TrackingFocusRenderer$FocusRequestThread;

    goto :goto_1

    :catchall_0
    move-exception p0

    .line 88
    :try_start_1
    monitor-exit p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0

    .line 94
    :cond_1
    new-instance p1, Lcom/android/camera/ui/TrackingFocusRenderer$FocusRequestThread;

    invoke-direct {p1, p0, v0}, Lcom/android/camera/ui/TrackingFocusRenderer$FocusRequestThread;-><init>(Lcom/android/camera/ui/TrackingFocusRenderer;Lcom/android/camera/ui/TrackingFocusRenderer$1;)V

    iput-object p1, p0, Lcom/android/camera/ui/TrackingFocusRenderer;->mFocusRequestThread:Lcom/android/camera/ui/TrackingFocusRenderer$FocusRequestThread;

    .line 95
    invoke-virtual {p1}, Ljava/lang/Thread;->start()V

    :cond_2
    :goto_1
    return-void
.end method

.method public showFail(Z)V
    .locals 0

    .line 0
    return-void
.end method

.method public showStart()V
    .locals 0

    .line 0
    return-void
.end method

.method public showSuccess(Z)V
    .locals 0

    .line 0
    return-void
.end method
