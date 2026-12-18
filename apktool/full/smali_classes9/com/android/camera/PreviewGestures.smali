.class public Lcom/android/camera/PreviewGestures;
.super Ljava/lang/Object;
.source "PreviewGestures.java"

# interfaces
.implements Landroid/view/ScaleGestureDetector$OnScaleGestureListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/camera/PreviewGestures$SingleTapListener;
    }
.end annotation


# static fields
.field public static final DIR_DOWN:I = 0x1

.field public static final DIR_LEFT:I = 0x2

.field public static final DIR_RIGHT:I = 0x3

.field public static final DIR_UP:I = 0x0

.field private static final MODE_NONE:I = 0x0

.field private static final MODE_ZOOM:I = 0x2

.field private static final TAG:Ljava/lang/String; = "CAM_gestures"


# instance fields
.field private isTouchToFocusView:Z

.field private keepUntilNextDown:Z

.field private mActivity:Lcom/android/camera/CameraActivity;

.field private mCaptureUI:Lcom/android/camera/CaptureUI;

.field private mCurrent:Landroid/view/MotionEvent;

.field private mCurrentLocX:I

.field private mCurrentLocY:I

.field private mDown:Landroid/view/MotionEvent;

.field private mDownLocX:I

.field private mDownLocY:I

.field private mDragCount:I

.field private mEnabled:Z

.field private mGestureDetector:Landroid/view/GestureDetector;

.field private mGestureListener:Landroid/view/GestureDetector$SimpleOnGestureListener;

.field private mMode:I

.field private mMoveCount:I

.field private mOldMotionScrollTime:J

.field private mOverlay:Lcom/android/camera/ui/RenderOverlay;

.field private mPie:Lcom/android/camera/ui/PieRenderer;

.field private mScale:Landroid/view/ScaleGestureDetector;

.field private mTapListener:Lcom/android/camera/PreviewGestures$SingleTapListener;

.field private mTrackingFocus:Lcom/android/camera/ui/TrackingFocusRenderer;

.field private mViewLongPressCount:I

.field private mZoom:Lcom/android/camera/ui/ZoomRenderer;

.field private mZoomEnabled:Z

.field private mZoomOnly:Z

.field private setToFalse:Z

.field private waitUntilNextDown:Z


# direct methods
.method public constructor <init>(Lcom/android/camera/CameraActivity;Lcom/android/camera/PreviewGestures$SingleTapListener;Lcom/android/camera/ui/ZoomRenderer;Lcom/android/camera/ui/PieRenderer;Lcom/android/camera/ui/TrackingFocusRenderer;)V
    .locals 3

    .line 192
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 64
    iput-boolean v0, p0, Lcom/android/camera/PreviewGestures;->isTouchToFocusView:Z

    .line 67
    iput v0, p0, Lcom/android/camera/PreviewGestures;->mMoveCount:I

    .line 68
    iput v0, p0, Lcom/android/camera/PreviewGestures;->mDragCount:I

    .line 69
    iput v0, p0, Lcom/android/camera/PreviewGestures;->mViewLongPressCount:I

    const-wide/16 v1, 0x0

    .line 80
    iput-wide v1, p0, Lcom/android/camera/PreviewGestures;->mOldMotionScrollTime:J

    .line 83
    new-instance v1, Lcom/android/camera/PreviewGestures$1;

    invoke-direct {v1, p0}, Lcom/android/camera/PreviewGestures$1;-><init>(Lcom/android/camera/PreviewGestures;)V

    iput-object v1, p0, Lcom/android/camera/PreviewGestures;->mGestureListener:Landroid/view/GestureDetector$SimpleOnGestureListener;

    .line 193
    iput-object p2, p0, Lcom/android/camera/PreviewGestures;->mTapListener:Lcom/android/camera/PreviewGestures$SingleTapListener;

    .line 194
    iput-object p4, p0, Lcom/android/camera/PreviewGestures;->mPie:Lcom/android/camera/ui/PieRenderer;

    .line 195
    iput-object p5, p0, Lcom/android/camera/PreviewGestures;->mTrackingFocus:Lcom/android/camera/ui/TrackingFocusRenderer;

    .line 196
    iput-object p3, p0, Lcom/android/camera/PreviewGestures;->mZoom:Lcom/android/camera/ui/ZoomRenderer;

    .line 197
    iput v0, p0, Lcom/android/camera/PreviewGestures;->mMode:I

    .line 198
    new-instance p2, Lcom/android/camera/PreviewGestures$2;

    invoke-direct {p2, p0, p1}, Lcom/android/camera/PreviewGestures$2;-><init>(Lcom/android/camera/PreviewGestures;Lcom/android/camera/CameraActivity;)V

    invoke-virtual {p1, p2}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    const/4 p2, 0x1

    .line 204
    iput-boolean p2, p0, Lcom/android/camera/PreviewGestures;->mEnabled:Z

    .line 205
    iput-object p1, p0, Lcom/android/camera/PreviewGestures;->mActivity:Lcom/android/camera/CameraActivity;

    return-void
.end method

.method static synthetic access$000(Lcom/android/camera/PreviewGestures;)Lcom/android/camera/CameraActivity;
    .locals 0

    .line 40
    iget-object p0, p0, Lcom/android/camera/PreviewGestures;->mActivity:Lcom/android/camera/CameraActivity;

    return-object p0
.end method

.method static synthetic access$100(Lcom/android/camera/PreviewGestures;)Lcom/android/camera/PreviewGestures$SingleTapListener;
    .locals 0

    .line 40
    iget-object p0, p0, Lcom/android/camera/PreviewGestures;->mTapListener:Lcom/android/camera/PreviewGestures$SingleTapListener;

    return-object p0
.end method

.method static synthetic access$1000(Lcom/android/camera/PreviewGestures;)Landroid/view/GestureDetector$SimpleOnGestureListener;
    .locals 0

    .line 40
    iget-object p0, p0, Lcom/android/camera/PreviewGestures;->mGestureListener:Landroid/view/GestureDetector$SimpleOnGestureListener;

    return-object p0
.end method

.method static synthetic access$200(Lcom/android/camera/PreviewGestures;)Lcom/android/camera/CaptureUI;
    .locals 0

    .line 40
    iget-object p0, p0, Lcom/android/camera/PreviewGestures;->mCaptureUI:Lcom/android/camera/CaptureUI;

    return-object p0
.end method

.method static synthetic access$300(Lcom/android/camera/PreviewGestures;)J
    .locals 2

    .line 40
    iget-wide v0, p0, Lcom/android/camera/PreviewGestures;->mOldMotionScrollTime:J

    return-wide v0
.end method

.method static synthetic access$302(Lcom/android/camera/PreviewGestures;J)J
    .locals 0

    .line 40
    iput-wide p1, p0, Lcom/android/camera/PreviewGestures;->mOldMotionScrollTime:J

    return-wide p1
.end method

.method static synthetic access$400(Lcom/android/camera/PreviewGestures;)Z
    .locals 0

    .line 40
    iget-boolean p0, p0, Lcom/android/camera/PreviewGestures;->mZoomOnly:Z

    return p0
.end method

.method static synthetic access$500(Lcom/android/camera/PreviewGestures;)I
    .locals 0

    .line 40
    iget p0, p0, Lcom/android/camera/PreviewGestures;->mMode:I

    return p0
.end method

.method static synthetic access$600(Lcom/android/camera/PreviewGestures;)Z
    .locals 0

    .line 40
    iget-boolean p0, p0, Lcom/android/camera/PreviewGestures;->keepUntilNextDown:Z

    return p0
.end method

.method static synthetic access$602(Lcom/android/camera/PreviewGestures;Z)Z
    .locals 0

    .line 40
    iput-boolean p1, p0, Lcom/android/camera/PreviewGestures;->keepUntilNextDown:Z

    return p1
.end method

.method static synthetic access$702(Lcom/android/camera/PreviewGestures;Z)Z
    .locals 0

    .line 40
    iput-boolean p1, p0, Lcom/android/camera/PreviewGestures;->waitUntilNextDown:Z

    return p1
.end method

.method static synthetic access$802(Lcom/android/camera/PreviewGestures;Landroid/view/ScaleGestureDetector;)Landroid/view/ScaleGestureDetector;
    .locals 0

    .line 40
    iput-object p1, p0, Lcom/android/camera/PreviewGestures;->mScale:Landroid/view/ScaleGestureDetector;

    return-object p1
.end method

.method static synthetic access$902(Lcom/android/camera/PreviewGestures;Landroid/view/GestureDetector;)Landroid/view/GestureDetector;
    .locals 0

    .line 40
    iput-object p1, p0, Lcom/android/camera/PreviewGestures;->mGestureDetector:Landroid/view/GestureDetector;

    return-object p1
.end method

.method private makeCancelEvent(Landroid/view/MotionEvent;)Landroid/view/MotionEvent;
    .locals 0

    .line 349
    invoke-static {p1}, Landroid/view/MotionEvent;->obtain(Landroid/view/MotionEvent;)Landroid/view/MotionEvent;

    move-result-object p0

    const/4 p1, 0x3

    .line 350
    invoke-virtual {p0, p1}, Landroid/view/MotionEvent;->setAction(I)V

    return-object p0
.end method

.method private openPie()V
    .locals 2

    .line 355
    iget-object v0, p0, Lcom/android/camera/PreviewGestures;->mGestureDetector:Landroid/view/GestureDetector;

    iget-object v1, p0, Lcom/android/camera/PreviewGestures;->mDown:Landroid/view/MotionEvent;

    invoke-direct {p0, v1}, Lcom/android/camera/PreviewGestures;->makeCancelEvent(Landroid/view/MotionEvent;)Landroid/view/MotionEvent;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/view/GestureDetector;->onTouchEvent(Landroid/view/MotionEvent;)Z

    .line 356
    iget-object v0, p0, Lcom/android/camera/PreviewGestures;->mScale:Landroid/view/ScaleGestureDetector;

    iget-object v1, p0, Lcom/android/camera/PreviewGestures;->mDown:Landroid/view/MotionEvent;

    invoke-direct {p0, v1}, Lcom/android/camera/PreviewGestures;->makeCancelEvent(Landroid/view/MotionEvent;)Landroid/view/MotionEvent;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/view/ScaleGestureDetector;->onTouchEvent(Landroid/view/MotionEvent;)Z

    .line 357
    iget-object v0, p0, Lcom/android/camera/PreviewGestures;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result v0

    const/16 v1, 0x15

    if-ne v0, v1, :cond_0

    iget-object v0, p0, Lcom/android/camera/PreviewGestures;->mActivity:Lcom/android/camera/CameraActivity;

    .line 358
    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result v0

    const/16 v1, 0x23

    if-eq v0, v1, :cond_0

    iget-object v0, p0, Lcom/android/camera/PreviewGestures;->mActivity:Lcom/android/camera/CameraActivity;

    .line 359
    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result v0

    const/16 v1, 0xe

    if-eq v0, v1, :cond_0

    iget-object v0, p0, Lcom/android/camera/PreviewGestures;->mActivity:Lcom/android/camera/CameraActivity;

    .line 360
    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCameraUI()Lcom/android/camera/CameraUI;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/CameraUI;->isControlPanelShow()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 361
    :cond_0
    iget-object v0, p0, Lcom/android/camera/PreviewGestures;->mOverlay:Lcom/android/camera/ui/RenderOverlay;

    iget-object v1, p0, Lcom/android/camera/PreviewGestures;->mDown:Landroid/view/MotionEvent;

    iget-object p0, p0, Lcom/android/camera/PreviewGestures;->mPie:Lcom/android/camera/ui/PieRenderer;

    invoke-virtual {v0, v1, p0}, Lcom/android/camera/ui/RenderOverlay;->directDispatchTouch(Landroid/view/MotionEvent;Lcom/android/camera/ui/RenderOverlay$Renderer;)Z

    :cond_1
    return-void
.end method

.method private sendToPie(Landroid/view/MotionEvent;)Z
    .locals 2

    .line 365
    iget-object v0, p0, Lcom/android/camera/PreviewGestures;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result v0

    const/16 v1, 0x15

    if-ne v0, v1, :cond_1

    iget-object v0, p0, Lcom/android/camera/PreviewGestures;->mActivity:Lcom/android/camera/CameraActivity;

    .line 366
    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result v0

    const/16 v1, 0x23

    if-eq v0, v1, :cond_1

    iget-object v0, p0, Lcom/android/camera/PreviewGestures;->mActivity:Lcom/android/camera/CameraActivity;

    .line 367
    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result v0

    const/16 v1, 0xe

    if-eq v0, v1, :cond_1

    iget-object v0, p0, Lcom/android/camera/PreviewGestures;->mActivity:Lcom/android/camera/CameraActivity;

    .line 368
    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCameraUI()Lcom/android/camera/CameraUI;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/CameraUI;->isControlPanelShow()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 370
    :cond_0
    iget-object v0, p0, Lcom/android/camera/PreviewGestures;->mOverlay:Lcom/android/camera/ui/RenderOverlay;

    iget-object p0, p0, Lcom/android/camera/PreviewGestures;->mPie:Lcom/android/camera/ui/PieRenderer;

    invoke-virtual {v0, p1, p0}, Lcom/android/camera/ui/RenderOverlay;->directDispatchTouch(Landroid/view/MotionEvent;Lcom/android/camera/ui/RenderOverlay$Renderer;)Z

    move-result p0

    return p0

    :cond_1
    :goto_0
    const/4 p0, 0x0

    return p0
.end method

.method private sendToTrackingFocus(Landroid/view/MotionEvent;)Z
    .locals 2

    .line 375
    iget-object v0, p0, Lcom/android/camera/PreviewGestures;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result v0

    const/16 v1, 0x15

    if-ne v0, v1, :cond_1

    iget-object v0, p0, Lcom/android/camera/PreviewGestures;->mActivity:Lcom/android/camera/CameraActivity;

    .line 376
    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result v0

    const/16 v1, 0x23

    if-eq v0, v1, :cond_1

    iget-object v0, p0, Lcom/android/camera/PreviewGestures;->mActivity:Lcom/android/camera/CameraActivity;

    .line 377
    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result v0

    const/16 v1, 0xe

    if-eq v0, v1, :cond_1

    iget-object v0, p0, Lcom/android/camera/PreviewGestures;->mActivity:Lcom/android/camera/CameraActivity;

    .line 378
    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCameraUI()Lcom/android/camera/CameraUI;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/CameraUI;->isControlPanelShow()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 381
    :cond_0
    iget-object v0, p0, Lcom/android/camera/PreviewGestures;->mOverlay:Lcom/android/camera/ui/RenderOverlay;

    iget-object p0, p0, Lcom/android/camera/PreviewGestures;->mTrackingFocus:Lcom/android/camera/ui/TrackingFocusRenderer;

    invoke-virtual {v0, p1, p0}, Lcom/android/camera/ui/RenderOverlay;->directDispatchTouch(Landroid/view/MotionEvent;Lcom/android/camera/ui/RenderOverlay$Renderer;)Z

    move-result p0

    return p0

    :cond_1
    :goto_0
    const/4 p0, 0x0

    return p0
.end method


# virtual methods
.method public dispatchTouch(Landroid/view/MotionEvent;)Z
    .locals 6

    .line 241
    iget-object v0, p0, Lcom/android/camera/PreviewGestures;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result v0

    const/16 v1, 0x15

    const/4 v2, 0x0

    if-eq v0, v1, :cond_e

    iget-object v0, p0, Lcom/android/camera/PreviewGestures;->mActivity:Lcom/android/camera/CameraActivity;

    .line 242
    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result v0

    const/16 v1, 0x23

    if-eq v0, v1, :cond_e

    iget-object v0, p0, Lcom/android/camera/PreviewGestures;->mActivity:Lcom/android/camera/CameraActivity;

    .line 243
    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCameraUI()Lcom/android/camera/CameraUI;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/CameraUI;->isControlPanelShow()Z

    move-result v0

    if-eqz v0, :cond_0

    goto/16 :goto_3

    .line 247
    :cond_0
    iget-boolean v0, p0, Lcom/android/camera/PreviewGestures;->setToFalse:Z

    if-eqz v0, :cond_1

    .line 248
    iput-boolean v2, p0, Lcom/android/camera/PreviewGestures;->waitUntilNextDown:Z

    .line 249
    iput-boolean v2, p0, Lcom/android/camera/PreviewGestures;->keepUntilNextDown:Z

    .line 250
    iput-boolean v2, p0, Lcom/android/camera/PreviewGestures;->setToFalse:Z

    .line 252
    :cond_1
    iget-boolean v0, p0, Lcom/android/camera/PreviewGestures;->waitUntilNextDown:Z

    const/4 v1, 0x3

    const/4 v3, 0x1

    if-eqz v0, :cond_3

    .line 253
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    if-eq v3, v0, :cond_2

    .line 254
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result p1

    if-eq v1, p1, :cond_2

    return v3

    .line 257
    :cond_2
    iput-boolean v3, p0, Lcom/android/camera/PreviewGestures;->setToFalse:Z

    return v3

    .line 261
    :cond_3
    iget-boolean v0, p0, Lcom/android/camera/PreviewGestures;->keepUntilNextDown:Z

    if-eqz v0, :cond_5

    .line 262
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    if-eq v3, v0, :cond_4

    .line 263
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    if-ne v1, v0, :cond_5

    .line 264
    :cond_4
    iput-boolean v3, p0, Lcom/android/camera/PreviewGestures;->setToFalse:Z

    return v3

    .line 268
    :cond_5
    iget-boolean v0, p0, Lcom/android/camera/PreviewGestures;->mEnabled:Z

    if-nez v0, :cond_6

    return v2

    .line 271
    :cond_6
    iput-object p1, p0, Lcom/android/camera/PreviewGestures;->mCurrent:Landroid/view/MotionEvent;

    .line 272
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    float-to-int v0, v0

    iput v0, p0, Lcom/android/camera/PreviewGestures;->mCurrentLocX:I

    .line 273
    iget-object v0, p0, Lcom/android/camera/PreviewGestures;->mCurrent:Landroid/view/MotionEvent;

    invoke-virtual {v0}, Landroid/view/MotionEvent;->getY()F

    move-result v0

    float-to-int v0, v0

    iput v0, p0, Lcom/android/camera/PreviewGestures;->mCurrentLocY:I

    .line 275
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    const/4 v1, 0x5

    const/4 v4, 0x2

    if-nez v0, :cond_8

    .line 276
    iput v2, p0, Lcom/android/camera/PreviewGestures;->mMode:I

    .line 277
    invoke-static {p1}, Landroid/view/MotionEvent;->obtain(Landroid/view/MotionEvent;)Landroid/view/MotionEvent;

    move-result-object v0

    iput-object v0, p0, Lcom/android/camera/PreviewGestures;->mDown:Landroid/view/MotionEvent;

    .line 278
    invoke-virtual {v0}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    float-to-int v0, v0

    iput v0, p0, Lcom/android/camera/PreviewGestures;->mDownLocX:I

    .line 279
    iget-object v0, p0, Lcom/android/camera/PreviewGestures;->mDown:Landroid/view/MotionEvent;

    invoke-virtual {v0}, Landroid/view/MotionEvent;->getY()F

    move-result v0

    float-to-int v0, v0

    iput v0, p0, Lcom/android/camera/PreviewGestures;->mDownLocY:I

    .line 280
    iget-object v0, p0, Lcom/android/camera/PreviewGestures;->mCaptureUI:Lcom/android/camera/CaptureUI;

    if-eqz v0, :cond_7

    iget-object v5, p0, Lcom/android/camera/PreviewGestures;->mDown:Landroid/view/MotionEvent;

    invoke-virtual {v0, v5}, Lcom/android/camera/CaptureUI;->isKeepStillInFocusRegion(Landroid/view/MotionEvent;)Z

    move-result v0

    if-eqz v0, :cond_7

    .line 281
    iput-boolean v3, p0, Lcom/android/camera/PreviewGestures;->isTouchToFocusView:Z

    goto :goto_0

    .line 283
    :cond_7
    iput-boolean v2, p0, Lcom/android/camera/PreviewGestures;->isTouchToFocusView:Z

    goto :goto_0

    .line 285
    :cond_8
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    if-ne v1, v0, :cond_9

    .line 286
    iput v4, p0, Lcom/android/camera/PreviewGestures;->mMode:I

    .line 289
    :cond_9
    :goto_0
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    if-ne v4, v0, :cond_a

    goto :goto_1

    .line 306
    :cond_a
    iput v2, p0, Lcom/android/camera/PreviewGestures;->mMoveCount:I

    .line 307
    iput v2, p0, Lcom/android/camera/PreviewGestures;->mDragCount:I

    .line 308
    iput v2, p0, Lcom/android/camera/PreviewGestures;->mViewLongPressCount:I

    .line 311
    :goto_1
    iget-object v0, p0, Lcom/android/camera/PreviewGestures;->mTrackingFocus:Lcom/android/camera/ui/TrackingFocusRenderer;

    if-eqz v0, :cond_b

    invoke-virtual {v0}, Lcom/android/camera/ui/OverlayRenderer;->isVisible()Z

    move-result v0

    if-eqz v0, :cond_b

    .line 312
    invoke-direct {p0, p1}, Lcom/android/camera/PreviewGestures;->sendToTrackingFocus(Landroid/view/MotionEvent;)Z

    move-result p0

    return p0

    .line 317
    :cond_b
    iget-object v0, p0, Lcom/android/camera/PreviewGestures;->mGestureDetector:Landroid/view/GestureDetector;

    invoke-virtual {v0, p1}, Landroid/view/GestureDetector;->onTouchEvent(Landroid/view/MotionEvent;)Z

    .line 321
    iget-object v0, p0, Lcom/android/camera/PreviewGestures;->mZoom:Lcom/android/camera/ui/ZoomRenderer;

    if-eqz v0, :cond_d

    .line 323
    :try_start_0
    iget-object v0, p0, Lcom/android/camera/PreviewGestures;->mScale:Landroid/view/ScaleGestureDetector;

    invoke-virtual {v0, p1}, Landroid/view/ScaleGestureDetector;->onTouchEvent(Landroid/view/MotionEvent;)Z

    .line 324
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    if-ne v1, v0, :cond_c

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getPointerCount()I

    move-result v0

    if-ge v0, v4, :cond_c

    .line 325
    iput v4, p0, Lcom/android/camera/PreviewGestures;->mMode:I

    .line 326
    iget-boolean p1, p0, Lcom/android/camera/PreviewGestures;->mZoomEnabled:Z

    if-eqz p1, :cond_d

    .line 328
    iget-object p1, p0, Lcom/android/camera/PreviewGestures;->mZoom:Lcom/android/camera/ui/ZoomRenderer;

    iget-object p0, p0, Lcom/android/camera/PreviewGestures;->mScale:Landroid/view/ScaleGestureDetector;

    invoke-virtual {p1, p0}, Lcom/android/camera/ui/ZoomRenderer;->onScaleBegin(Landroid/view/ScaleGestureDetector;)Z

    goto :goto_2

    .line 330
    :cond_c
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result p1

    const/4 v0, 0x6

    if-ne v0, p1, :cond_d

    .line 331
    iget-object p1, p0, Lcom/android/camera/PreviewGestures;->mZoom:Lcom/android/camera/ui/ZoomRenderer;

    iget-object p0, p0, Lcom/android/camera/PreviewGestures;->mScale:Landroid/view/ScaleGestureDetector;

    invoke-virtual {p1, p0}, Lcom/android/camera/ui/ZoomRenderer;->onScaleEnd(Landroid/view/ScaleGestureDetector;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_d
    :goto_2
    return v3

    :cond_e
    :goto_3
    return v2
.end method

.method public isEnabled()Z
    .locals 2

    .line 226
    iget-object v0, p0, Lcom/android/camera/PreviewGestures;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result v0

    const/16 v1, 0x15

    if-eq v0, v1, :cond_1

    iget-object v0, p0, Lcom/android/camera/PreviewGestures;->mActivity:Lcom/android/camera/CameraActivity;

    .line 227
    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result v0

    const/16 v1, 0x23

    if-eq v0, v1, :cond_1

    iget-object v0, p0, Lcom/android/camera/PreviewGestures;->mActivity:Lcom/android/camera/CameraActivity;

    .line 228
    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCameraUI()Lcom/android/camera/CameraUI;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/CameraUI;->isControlPanelShow()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 232
    :cond_0
    iget-boolean p0, p0, Lcom/android/camera/PreviewGestures;->mEnabled:Z

    return p0

    :cond_1
    :goto_0
    const/4 p0, 0x0

    return p0
.end method

.method public onScale(Landroid/view/ScaleGestureDetector;)Z
    .locals 0

    .line 387
    iget-object p0, p0, Lcom/android/camera/PreviewGestures;->mZoom:Lcom/android/camera/ui/ZoomRenderer;

    invoke-virtual {p0, p1}, Lcom/android/camera/ui/ZoomRenderer;->onScale(Landroid/view/ScaleGestureDetector;)Z

    move-result p0

    return p0
.end method

.method public onScaleBegin(Landroid/view/ScaleGestureDetector;)Z
    .locals 2

    const/4 v0, 0x2

    .line 392
    iput v0, p0, Lcom/android/camera/PreviewGestures;->mMode:I

    .line 393
    iget-object v0, p0, Lcom/android/camera/PreviewGestures;->mGestureDetector:Landroid/view/GestureDetector;

    iget-object v1, p0, Lcom/android/camera/PreviewGestures;->mCurrent:Landroid/view/MotionEvent;

    invoke-direct {p0, v1}, Lcom/android/camera/PreviewGestures;->makeCancelEvent(Landroid/view/MotionEvent;)Landroid/view/MotionEvent;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/view/GestureDetector;->onTouchEvent(Landroid/view/MotionEvent;)Z

    .line 394
    iget-boolean v0, p0, Lcom/android/camera/PreviewGestures;->mZoomEnabled:Z

    if-nez v0, :cond_0

    const/4 p0, 0x0

    return p0

    .line 395
    :cond_0
    iget-object p0, p0, Lcom/android/camera/PreviewGestures;->mZoom:Lcom/android/camera/ui/ZoomRenderer;

    invoke-virtual {p0, p1}, Lcom/android/camera/ui/ZoomRenderer;->onScaleBegin(Landroid/view/ScaleGestureDetector;)Z

    move-result p0

    return p0
.end method

.method public onScaleEnd(Landroid/view/ScaleGestureDetector;)V
    .locals 1

    .line 400
    iget-object v0, p0, Lcom/android/camera/PreviewGestures;->mZoom:Lcom/android/camera/ui/ZoomRenderer;

    invoke-virtual {v0, p1}, Lcom/android/camera/ui/ZoomRenderer;->onScaleEnd(Landroid/view/ScaleGestureDetector;)V

    .line 401
    iget-object p0, p0, Lcom/android/camera/PreviewGestures;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/camera/CaptureUI;->unlockAFAE()V

    return-void
.end method

.method public setCaptureUI(Lcom/android/camera/CaptureUI;)V
    .locals 0

    .line 236
    iput-object p1, p0, Lcom/android/camera/PreviewGestures;->mCaptureUI:Lcom/android/camera/CaptureUI;

    return-void
.end method

.method public setEnabled(Z)V
    .locals 0

    .line 213
    iput-boolean p1, p0, Lcom/android/camera/PreviewGestures;->mEnabled:Z

    return-void
.end method

.method public setRenderOverlay(Lcom/android/camera/ui/RenderOverlay;)V
    .locals 0

    .line 209
    iput-object p1, p0, Lcom/android/camera/PreviewGestures;->mOverlay:Lcom/android/camera/ui/RenderOverlay;

    return-void
.end method

.method public setWaitUntilNextDown(Z)V
    .locals 0

    .line 345
    iput-boolean p1, p0, Lcom/android/camera/PreviewGestures;->waitUntilNextDown:Z

    return-void
.end method

.method public setZoomEnabled(Z)V
    .locals 0

    .line 217
    iput-boolean p1, p0, Lcom/android/camera/PreviewGestures;->mZoomEnabled:Z

    return-void
.end method

.method public setZoomOnly(Z)V
    .locals 0

    .line 221
    iput-boolean p1, p0, Lcom/android/camera/PreviewGestures;->mZoomOnly:Z

    return-void
.end method

.method public waitUntilNextDown()Z
    .locals 0

    .line 341
    iget-boolean p0, p0, Lcom/android/camera/PreviewGestures;->waitUntilNextDown:Z

    return p0
.end method
