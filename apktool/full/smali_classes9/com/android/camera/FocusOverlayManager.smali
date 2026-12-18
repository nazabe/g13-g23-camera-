.class public Lcom/android/camera/FocusOverlayManager;
.super Ljava/lang/Object;
.source "FocusOverlayManager.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/camera/FocusOverlayManager$MainHandler;,
        Lcom/android/camera/FocusOverlayManager$Listener;,
        Lcom/android/camera/FocusOverlayManager$FocusUI;
    }
.end annotation


# static fields
.field private static final RESET_TOUCH_FOCUS:I = 0x0

.field private static final RESET_TOUCH_FOCUS_DELAY:I = 0xbb8

.field public static final STATE_FAIL:I = 0x4

.field public static final STATE_FOCUSING:I = 0x1

.field public static final STATE_FOCUSING_SNAP_ON_FINISH:I = 0x2

.field public static final STATE_IDLE:I = 0x0

.field public static final STATE_SUCCESS:I = 0x3

.field private static final TAG:Ljava/lang/String; = "CAM_FocusManager"


# instance fields
.field private mAeAwbLock:Z

.field private mDefaultFocusModes:[Ljava/lang/String;

.field private mDisplayOrientation:I

.field private mFocusArea:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field private mFocusAreaSupported:Z

.field private mFocusMode:Ljava/lang/String;

.field private mHandler:Landroid/os/Handler;

.field private mInitialized:Z

.field private mIsAFRunning:Z

.field mListener:Lcom/android/camera/FocusOverlayManager$Listener;

.field private mLockAeAwbNeeded:Z

.field private mMatrix:Landroid/graphics/Matrix;

.field private mMeteringArea:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field private mMeteringAreaSupported:Z

.field private mMirror:Z

.field private mOverrideFocusMode:Ljava/lang/String;

.field private mParameters:Landroid/hardware/Camera$Parameters;

.field private mPreferences:Lcom/android/camera/ComboPreferences;

.field private final mPreviewRect:Landroid/graphics/Rect;

.field private mPreviousMoving:Z

.field private mState:I

.field private mTouchAFRunning:Z

.field private mUI:Lcom/android/camera/FocusOverlayManager$FocusUI;

.field private mZslEnabled:Z


# direct methods
.method public constructor <init>(Lcom/android/camera/ComboPreferences;[Ljava/lang/String;Landroid/hardware/Camera$Parameters;Lcom/android/camera/FocusOverlayManager$Listener;ZLandroid/os/Looper;Lcom/android/camera/FocusOverlayManager$FocusUI;)V
    .locals 2

    .line 138
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 65
    iput v0, p0, Lcom/android/camera/FocusOverlayManager;->mState:I

    .line 92
    iput-boolean v0, p0, Lcom/android/camera/FocusOverlayManager;->mZslEnabled:Z

    .line 93
    iput-boolean v0, p0, Lcom/android/camera/FocusOverlayManager;->mTouchAFRunning:Z

    .line 94
    iput-boolean v0, p0, Lcom/android/camera/FocusOverlayManager;->mIsAFRunning:Z

    .line 97
    new-instance v1, Landroid/graphics/Rect;

    invoke-direct {v1, v0, v0, v0, v0}, Landroid/graphics/Rect;-><init>(IIII)V

    iput-object v1, p0, Lcom/android/camera/FocusOverlayManager;->mPreviewRect:Landroid/graphics/Rect;

    .line 139
    new-instance v0, Lcom/android/camera/FocusOverlayManager$MainHandler;

    invoke-direct {v0, p0, p6}, Lcom/android/camera/FocusOverlayManager$MainHandler;-><init>(Lcom/android/camera/FocusOverlayManager;Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/android/camera/FocusOverlayManager;->mHandler:Landroid/os/Handler;

    .line 140
    new-instance p6, Landroid/graphics/Matrix;

    invoke-direct {p6}, Landroid/graphics/Matrix;-><init>()V

    iput-object p6, p0, Lcom/android/camera/FocusOverlayManager;->mMatrix:Landroid/graphics/Matrix;

    .line 141
    iput-object p1, p0, Lcom/android/camera/FocusOverlayManager;->mPreferences:Lcom/android/camera/ComboPreferences;

    .line 142
    iput-object p2, p0, Lcom/android/camera/FocusOverlayManager;->mDefaultFocusModes:[Ljava/lang/String;

    .line 143
    invoke-virtual {p0, p3}, Lcom/android/camera/FocusOverlayManager;->setParameters(Landroid/hardware/Camera$Parameters;)V

    .line 144
    iput-object p4, p0, Lcom/android/camera/FocusOverlayManager;->mListener:Lcom/android/camera/FocusOverlayManager$Listener;

    .line 145
    invoke-virtual {p0, p5}, Lcom/android/camera/FocusOverlayManager;->setMirror(Z)V

    .line 146
    iput-object p7, p0, Lcom/android/camera/FocusOverlayManager;->mUI:Lcom/android/camera/FocusOverlayManager$FocusUI;

    return-void
.end method

.method private autoFocus()V
    .locals 2

    const-string v0, "CAM_FocusManager"

    const-string v1, "Start autofocus."

    .line 430
    invoke-static {v0, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 431
    iget-object v0, p0, Lcom/android/camera/FocusOverlayManager;->mListener:Lcom/android/camera/FocusOverlayManager$Listener;

    invoke-interface {v0}, Lcom/android/camera/FocusOverlayManager$Listener;->autoFocus()V

    const/4 v0, 0x1

    .line 432
    iput v0, p0, Lcom/android/camera/FocusOverlayManager;->mState:I

    .line 433
    invoke-virtual {p0}, Lcom/android/camera/FocusOverlayManager;->updateFocusUI()V

    .line 434
    iget-object p0, p0, Lcom/android/camera/FocusOverlayManager;->mHandler:Landroid/os/Handler;

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Landroid/os/Handler;->removeMessages(I)V

    return-void
.end method

.method private calculateTapArea(IIFLandroid/graphics/Rect;)V
    .locals 3

    .line 553
    invoke-direct {p0}, Lcom/android/camera/FocusOverlayManager;->getAreaSize()I

    move-result v0

    int-to-float v0, v0

    mul-float/2addr v0, p3

    float-to-int p3, v0

    .line 554
    div-int/lit8 v0, p3, 0x2

    sub-int/2addr p1, v0

    iget-object v1, p0, Lcom/android/camera/FocusOverlayManager;->mPreviewRect:Landroid/graphics/Rect;

    iget v2, v1, Landroid/graphics/Rect;->left:I

    iget v1, v1, Landroid/graphics/Rect;->right:I

    sub-int/2addr v1, p3

    invoke-static {p1, v2, v1}, Lcom/android/camera/util/CameraUtil;->clamp(III)I

    move-result p1

    sub-int/2addr p2, v0

    .line 556
    iget-object v0, p0, Lcom/android/camera/FocusOverlayManager;->mPreviewRect:Landroid/graphics/Rect;

    iget v1, v0, Landroid/graphics/Rect;->top:I

    iget v0, v0, Landroid/graphics/Rect;->bottom:I

    sub-int/2addr v0, p3

    invoke-static {p2, v1, v0}, Lcom/android/camera/util/CameraUtil;->clamp(III)I

    move-result p2

    .line 559
    new-instance v0, Landroid/graphics/RectF;

    int-to-float v1, p1

    int-to-float v2, p2

    add-int/2addr p1, p3

    int-to-float p1, p1

    add-int/2addr p2, p3

    int-to-float p2, p2

    invoke-direct {v0, v1, v2, p1, p2}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 560
    iget-object p0, p0, Lcom/android/camera/FocusOverlayManager;->mMatrix:Landroid/graphics/Matrix;

    invoke-virtual {p0, v0}, Landroid/graphics/Matrix;->mapRect(Landroid/graphics/RectF;)Z

    .line 561
    invoke-static {v0, p4}, Lcom/android/camera/util/CameraUtil;->rectFToRect(Landroid/graphics/RectF;Landroid/graphics/Rect;)V

    return-void
.end method

.method private capture()V
    .locals 1

    .line 452
    iget-object v0, p0, Lcom/android/camera/FocusOverlayManager;->mListener:Lcom/android/camera/FocusOverlayManager$Listener;

    invoke-interface {v0}, Lcom/android/camera/FocusOverlayManager$Listener;->capture()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    .line 453
    iput v0, p0, Lcom/android/camera/FocusOverlayManager;->mState:I

    .line 454
    iget-object p0, p0, Lcom/android/camera/FocusOverlayManager;->mHandler:Landroid/os/Handler;

    invoke-virtual {p0, v0}, Landroid/os/Handler;->removeMessages(I)V

    :cond_0
    return-void
.end method

.method private getAreaSize()I
    .locals 1

    .line 567
    iget-object v0, p0, Lcom/android/camera/FocusOverlayManager;->mPreviewRect:Landroid/graphics/Rect;

    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v0

    iget-object p0, p0, Lcom/android/camera/FocusOverlayManager;->mPreviewRect:Landroid/graphics/Rect;

    invoke-virtual {p0}, Landroid/graphics/Rect;->height()I

    move-result p0

    invoke-static {v0, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    div-int/lit8 p0, p0, 0x8

    return p0
.end method

.method private initializeFocusAreas(II)V
    .locals 4
    .annotation build Landroid/annotation/TargetApi;
        value = 0xe
    .end annotation

    .line 343
    iget-object v0, p0, Lcom/android/camera/FocusOverlayManager;->mFocusArea:Ljava/util/List;

    if-nez v0, :cond_0

    .line 344
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/android/camera/FocusOverlayManager;->mFocusArea:Ljava/util/List;

    .line 345
    new-instance v1, Landroid/hardware/Camera$Area;

    new-instance v2, Landroid/graphics/Rect;

    invoke-direct {v2}, Landroid/graphics/Rect;-><init>()V

    const/4 v3, 0x1

    invoke-direct {v1, v2, v3}, Landroid/hardware/Camera$Area;-><init>(Landroid/graphics/Rect;I)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 349
    :cond_0
    iget-object v0, p0, Lcom/android/camera/FocusOverlayManager;->mFocusArea:Ljava/util/List;

    const/4 v1, 0x0

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/hardware/Camera$Area;

    iget-object v0, v0, Landroid/hardware/Camera$Area;->rect:Landroid/graphics/Rect;

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-direct {p0, p1, p2, v1, v0}, Lcom/android/camera/FocusOverlayManager;->calculateTapArea(IIFLandroid/graphics/Rect;)V

    return-void
.end method

.method private initializeMeteringAreas(II)V
    .locals 4
    .annotation build Landroid/annotation/TargetApi;
        value = 0xe
    .end annotation

    .line 354
    iget-object v0, p0, Lcom/android/camera/FocusOverlayManager;->mMeteringArea:Ljava/util/List;

    if-nez v0, :cond_0

    .line 355
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/android/camera/FocusOverlayManager;->mMeteringArea:Ljava/util/List;

    .line 356
    new-instance v1, Landroid/hardware/Camera$Area;

    new-instance v2, Landroid/graphics/Rect;

    invoke-direct {v2}, Landroid/graphics/Rect;-><init>()V

    const/4 v3, 0x1

    invoke-direct {v1, v2, v3}, Landroid/hardware/Camera$Area;-><init>(Landroid/graphics/Rect;I)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 362
    :cond_0
    iget-object v0, p0, Lcom/android/camera/FocusOverlayManager;->mMeteringArea:Ljava/util/List;

    const/4 v1, 0x0

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/hardware/Camera$Area;

    iget-object v0, v0, Landroid/hardware/Camera$Area;->rect:Landroid/graphics/Rect;

    const/high16 v1, 0x3fc00000    # 1.5f

    invoke-direct {p0, p1, p2, v1, v0}, Lcom/android/camera/FocusOverlayManager;->calculateTapArea(IIFLandroid/graphics/Rect;)V

    return-void
.end method

.method private lockAeAwbIfNeeded()V
    .locals 1

    .line 209
    iget-boolean v0, p0, Lcom/android/camera/FocusOverlayManager;->mLockAeAwbNeeded:Z

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Lcom/android/camera/FocusOverlayManager;->mAeAwbLock:Z

    if-nez v0, :cond_0

    iget-boolean v0, p0, Lcom/android/camera/FocusOverlayManager;->mZslEnabled:Z

    if-nez v0, :cond_0

    const/4 v0, 0x1

    .line 210
    iput-boolean v0, p0, Lcom/android/camera/FocusOverlayManager;->mAeAwbLock:Z

    .line 211
    iget-object p0, p0, Lcom/android/camera/FocusOverlayManager;->mListener:Lcom/android/camera/FocusOverlayManager$Listener;

    invoke-interface {p0}, Lcom/android/camera/FocusOverlayManager$Listener;->setFocusParameters()V

    :cond_0
    return-void
.end method

.method private needAutoFocusCall()Z
    .locals 1

    .line 603
    invoke-virtual {p0}, Lcom/android/camera/FocusOverlayManager;->getFocusMode()Ljava/lang/String;

    move-result-object p0

    const-string v0, "infinity"

    .line 604
    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    const-string v0, "fixed"

    .line 605
    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    const-string v0, "edof"

    .line 606
    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private resetMeteringAreas()V
    .locals 1

    const/4 v0, 0x0

    .line 366
    iput-object v0, p0, Lcom/android/camera/FocusOverlayManager;->mMeteringArea:Ljava/util/List;

    return-void
.end method

.method private setMatrix()V
    .locals 4

    .line 197
    iget-object v0, p0, Lcom/android/camera/FocusOverlayManager;->mPreviewRect:Landroid/graphics/Rect;

    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/android/camera/FocusOverlayManager;->mPreviewRect:Landroid/graphics/Rect;

    invoke-virtual {v0}, Landroid/graphics/Rect;->height()I

    move-result v0

    if-eqz v0, :cond_0

    .line 198
    new-instance v0, Landroid/graphics/Matrix;

    invoke-direct {v0}, Landroid/graphics/Matrix;-><init>()V

    .line 199
    iget-boolean v1, p0, Lcom/android/camera/FocusOverlayManager;->mMirror:Z

    iget v2, p0, Lcom/android/camera/FocusOverlayManager;->mDisplayOrientation:I

    invoke-virtual {p0}, Lcom/android/camera/FocusOverlayManager;->getPreviewRect()Landroid/graphics/Rect;

    move-result-object v3

    invoke-static {v0, v1, v2, v3}, Lcom/android/camera/util/CameraUtil;->prepareMatrix(Landroid/graphics/Matrix;ZILandroid/graphics/Rect;)V

    .line 203
    iget-object v1, p0, Lcom/android/camera/FocusOverlayManager;->mMatrix:Landroid/graphics/Matrix;

    invoke-virtual {v0, v1}, Landroid/graphics/Matrix;->invert(Landroid/graphics/Matrix;)Z

    const/4 v0, 0x1

    .line 204
    iput-boolean v0, p0, Lcom/android/camera/FocusOverlayManager;->mInitialized:Z

    :cond_0
    return-void
.end method

.method private unlockAeAwbIfNeeded()V
    .locals 2

    .line 216
    iget-boolean v0, p0, Lcom/android/camera/FocusOverlayManager;->mLockAeAwbNeeded:Z

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Lcom/android/camera/FocusOverlayManager;->mAeAwbLock:Z

    if-eqz v0, :cond_0

    iget v0, p0, Lcom/android/camera/FocusOverlayManager;->mState:I

    const/4 v1, 0x2

    if-eq v0, v1, :cond_0

    const/4 v0, 0x0

    .line 217
    iput-boolean v0, p0, Lcom/android/camera/FocusOverlayManager;->mAeAwbLock:Z

    .line 218
    iget-object p0, p0, Lcom/android/camera/FocusOverlayManager;->mListener:Lcom/android/camera/FocusOverlayManager$Listener;

    invoke-interface {p0}, Lcom/android/camera/FocusOverlayManager$Listener;->setFocusParameters()V

    :cond_0
    return-void
.end method


# virtual methods
.method public cancelAutoFocus()V
    .locals 2

    const-string v0, "CAM_FocusManager"

    const-string v1, "Cancel autofocus."

    .line 438
    invoke-static {v0, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 443
    invoke-virtual {p0}, Lcom/android/camera/FocusOverlayManager;->resetTouchFocus()V

    .line 444
    iget-object v0, p0, Lcom/android/camera/FocusOverlayManager;->mListener:Lcom/android/camera/FocusOverlayManager$Listener;

    invoke-interface {v0}, Lcom/android/camera/FocusOverlayManager$Listener;->cancelAutoFocus()V

    .line 445
    iget-object v0, p0, Lcom/android/camera/FocusOverlayManager;->mUI:Lcom/android/camera/FocusOverlayManager$FocusUI;

    invoke-interface {v0}, Lcom/android/camera/FocusOverlayManager$FocusUI;->resumeFaceDetection()V

    const/4 v0, 0x0

    .line 446
    iput v0, p0, Lcom/android/camera/FocusOverlayManager;->mState:I

    .line 447
    invoke-virtual {p0}, Lcom/android/camera/FocusOverlayManager;->updateFocusUI()V

    .line 448
    iget-object p0, p0, Lcom/android/camera/FocusOverlayManager;->mHandler:Landroid/os/Handler;

    invoke-virtual {p0, v0}, Landroid/os/Handler;->removeMessages(I)V

    return-void
.end method

.method public doSnap()V
    .locals 2

    .line 254
    iget-boolean v0, p0, Lcom/android/camera/FocusOverlayManager;->mInitialized:Z

    if-nez v0, :cond_0

    return-void

    .line 259
    :cond_0
    invoke-direct {p0}, Lcom/android/camera/FocusOverlayManager;->needAutoFocusCall()Z

    move-result v0

    if-eqz v0, :cond_3

    iget v0, p0, Lcom/android/camera/FocusOverlayManager;->mState:I

    const/4 v1, 0x3

    if-eq v0, v1, :cond_3

    const/4 v1, 0x4

    if-ne v0, v1, :cond_1

    goto :goto_0

    :cond_1
    const/4 v1, 0x1

    if-ne v0, v1, :cond_2

    const/4 v0, 0x2

    .line 265
    iput v0, p0, Lcom/android/camera/FocusOverlayManager;->mState:I

    goto :goto_1

    :cond_2
    if-nez v0, :cond_4

    .line 271
    invoke-direct {p0}, Lcom/android/camera/FocusOverlayManager;->capture()V

    goto :goto_1

    .line 260
    :cond_3
    :goto_0
    invoke-direct {p0}, Lcom/android/camera/FocusOverlayManager;->capture()V

    :cond_4
    :goto_1
    return-void
.end method

.method public getAeAwbLock()Z
    .locals 0

    .line 599
    iget-boolean p0, p0, Lcom/android/camera/FocusOverlayManager;->mAeAwbLock:Z

    return p0
.end method

.method public getCurrentFocusState()I
    .locals 0

    .line 579
    iget p0, p0, Lcom/android/camera/FocusOverlayManager;->mState:I

    return p0
.end method

.method public getFocusAreas()Ljava/util/List;
    .locals 0

    .line 496
    iget-object p0, p0, Lcom/android/camera/FocusOverlayManager;->mFocusArea:Ljava/util/List;

    return-object p0
.end method

.method public getFocusMode()Ljava/lang/String;
    .locals 5

    .line 459
    iget-object v0, p0, Lcom/android/camera/FocusOverlayManager;->mOverrideFocusMode:Ljava/lang/String;

    if-eqz v0, :cond_0

    return-object v0

    .line 460
    :cond_0
    iget-object v0, p0, Lcom/android/camera/FocusOverlayManager;->mParameters:Landroid/hardware/Camera$Parameters;

    const-string v1, "auto"

    if-nez v0, :cond_1

    return-object v1

    .line 461
    :cond_1
    invoke-virtual {v0}, Landroid/hardware/Camera$Parameters;->getSupportedFocusModes()Ljava/util/List;

    move-result-object v0

    .line 463
    iget-boolean v2, p0, Lcom/android/camera/FocusOverlayManager;->mFocusAreaSupported:Z

    if-eqz v2, :cond_2

    iget-object v2, p0, Lcom/android/camera/FocusOverlayManager;->mFocusArea:Ljava/util/List;

    if-eqz v2, :cond_2

    .line 465
    iput-object v1, p0, Lcom/android/camera/FocusOverlayManager;->mFocusMode:Ljava/lang/String;

    goto :goto_1

    .line 468
    :cond_2
    iget-object v2, p0, Lcom/android/camera/FocusOverlayManager;->mPreferences:Lcom/android/camera/ComboPreferences;

    const-string v3, "pref_camera_focusmode_key"

    const/4 v4, 0x0

    invoke-virtual {v2, v3, v4}, Lcom/android/camera/ComboPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Lcom/android/camera/FocusOverlayManager;->mFocusMode:Ljava/lang/String;

    if-nez v2, :cond_4

    const/4 v2, 0x0

    .line 473
    :goto_0
    iget-object v3, p0, Lcom/android/camera/FocusOverlayManager;->mDefaultFocusModes:[Ljava/lang/String;

    array-length v4, v3

    if-ge v2, v4, :cond_4

    .line 474
    aget-object v3, v3, v2

    .line 475
    invoke-static {v3, v0}, Lcom/android/camera/util/CameraUtil;->isSupported(Ljava/lang/String;Ljava/util/List;)Z

    move-result v4

    if-eqz v4, :cond_3

    .line 476
    iput-object v3, p0, Lcom/android/camera/FocusOverlayManager;->mFocusMode:Ljava/lang/String;

    goto :goto_1

    :cond_3
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 482
    :cond_4
    :goto_1
    iget-object v2, p0, Lcom/android/camera/FocusOverlayManager;->mFocusMode:Ljava/lang/String;

    invoke-static {v2, v0}, Lcom/android/camera/util/CameraUtil;->isSupported(Ljava/lang/String;Ljava/util/List;)Z

    move-result v0

    if-nez v0, :cond_6

    .line 485
    iget-object v0, p0, Lcom/android/camera/FocusOverlayManager;->mParameters:Landroid/hardware/Camera$Parameters;

    .line 486
    invoke-virtual {v0}, Landroid/hardware/Camera$Parameters;->getSupportedFocusModes()Ljava/util/List;

    move-result-object v0

    .line 485
    invoke-static {v1, v0}, Lcom/android/camera/util/CameraUtil;->isSupported(Ljava/lang/String;Ljava/util/List;)Z

    move-result v0

    if-eqz v0, :cond_5

    .line 487
    iput-object v1, p0, Lcom/android/camera/FocusOverlayManager;->mFocusMode:Ljava/lang/String;

    goto :goto_2

    .line 489
    :cond_5
    iget-object v0, p0, Lcom/android/camera/FocusOverlayManager;->mParameters:Landroid/hardware/Camera$Parameters;

    invoke-virtual {v0}, Landroid/hardware/Camera$Parameters;->getFocusMode()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/android/camera/FocusOverlayManager;->mFocusMode:Ljava/lang/String;

    .line 492
    :cond_6
    :goto_2
    iget-object p0, p0, Lcom/android/camera/FocusOverlayManager;->mFocusMode:Ljava/lang/String;

    return-object p0
.end method

.method public getMeteringAreas()Ljava/util/List;
    .locals 0

    .line 500
    iget-object p0, p0, Lcom/android/camera/FocusOverlayManager;->mMeteringArea:Ljava/util/List;

    return-object p0
.end method

.method public getPreviewRect()Landroid/graphics/Rect;
    .locals 1

    .line 183
    new-instance v0, Landroid/graphics/Rect;

    iget-object p0, p0, Lcom/android/camera/FocusOverlayManager;->mPreviewRect:Landroid/graphics/Rect;

    invoke-direct {v0, p0}, Landroid/graphics/Rect;-><init>(Landroid/graphics/Rect;)V

    return-object v0
.end method

.method public isFocusCompleted()Z
    .locals 1

    .line 575
    iget p0, p0, Lcom/android/camera/FocusOverlayManager;->mState:I

    const/4 v0, 0x3

    if-eq p0, v0, :cond_1

    const/4 v0, 0x4

    if-ne p0, v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p0, 0x1

    :goto_1
    return p0
.end method

.method public isFocusingSnapOnFinish()Z
    .locals 1

    .line 583
    iget p0, p0, Lcom/android/camera/FocusOverlayManager;->mState:I

    const/4 v0, 0x2

    if-ne p0, v0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public isTouch()Z
    .locals 0

    .line 618
    iget-boolean p0, p0, Lcom/android/camera/FocusOverlayManager;->mTouchAFRunning:Z

    return p0
.end method

.method public isZslEnabled()Z
    .locals 0

    .line 614
    iget-boolean p0, p0, Lcom/android/camera/FocusOverlayManager;->mZslEnabled:Z

    return p0
.end method

.method public onAutoFocus(ZZ)V
    .locals 4

    .line 276
    iget v0, p0, Lcom/android/camera/FocusOverlayManager;->mState:I

    const/4 v1, 0x2

    const/4 v2, 0x3

    const/4 v3, 0x4

    if-ne v0, v1, :cond_1

    if-eqz p1, :cond_0

    .line 281
    iput v2, p0, Lcom/android/camera/FocusOverlayManager;->mState:I

    goto :goto_0

    .line 283
    :cond_0
    iput v3, p0, Lcom/android/camera/FocusOverlayManager;->mState:I

    .line 285
    :goto_0
    invoke-virtual {p0}, Lcom/android/camera/FocusOverlayManager;->updateFocusUI()V

    .line 286
    invoke-direct {p0}, Lcom/android/camera/FocusOverlayManager;->capture()V

    goto :goto_2

    :cond_1
    const/4 v1, 0x1

    if-ne v0, v1, :cond_4

    if-eqz p1, :cond_2

    .line 292
    iput v2, p0, Lcom/android/camera/FocusOverlayManager;->mState:I

    goto :goto_1

    .line 294
    :cond_2
    iput v3, p0, Lcom/android/camera/FocusOverlayManager;->mState:I

    .line 296
    :goto_1
    invoke-virtual {p0}, Lcom/android/camera/FocusOverlayManager;->updateFocusUI()V

    .line 299
    iget-object p1, p0, Lcom/android/camera/FocusOverlayManager;->mFocusArea:Ljava/util/List;

    if-eqz p1, :cond_3

    .line 300
    iget-object p1, p0, Lcom/android/camera/FocusOverlayManager;->mHandler:Landroid/os/Handler;

    const/4 v0, 0x0

    const-wide/16 v1, 0xbb8

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/Handler;->sendEmptyMessageDelayed(IJ)Z

    :cond_3
    if-eqz p2, :cond_4

    .line 304
    invoke-direct {p0}, Lcom/android/camera/FocusOverlayManager;->lockAeAwbIfNeeded()V

    :cond_4
    :goto_2
    return-void
.end method

.method public onAutoFocusMoving(Z)V
    .locals 3

    .line 313
    iget-boolean v0, p0, Lcom/android/camera/FocusOverlayManager;->mInitialized:Z

    if-nez v0, :cond_0

    return-void

    .line 317
    :cond_0
    iget-object v0, p0, Lcom/android/camera/FocusOverlayManager;->mUI:Lcom/android/camera/FocusOverlayManager$FocusUI;

    invoke-interface {v0}, Lcom/android/camera/FocusOverlayManager$FocusUI;->hasFaces()Z

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_2

    .line 318
    iget-object p1, p0, Lcom/android/camera/FocusOverlayManager;->mUI:Lcom/android/camera/FocusOverlayManager$FocusUI;

    invoke-interface {p1}, Lcom/android/camera/FocusOverlayManager$FocusUI;->clearFocus()V

    .line 319
    iget-boolean p1, p0, Lcom/android/camera/FocusOverlayManager;->mIsAFRunning:Z

    if-eqz p1, :cond_1

    .line 320
    iget-object p1, p0, Lcom/android/camera/FocusOverlayManager;->mUI:Lcom/android/camera/FocusOverlayManager$FocusUI;

    invoke-interface {p1, v2}, Lcom/android/camera/FocusOverlayManager$FocusUI;->onFocusSucceeded(Z)V

    .line 321
    iput-boolean v1, p0, Lcom/android/camera/FocusOverlayManager;->mIsAFRunning:Z

    :cond_1
    return-void

    .line 328
    :cond_2
    iget v0, p0, Lcom/android/camera/FocusOverlayManager;->mState:I

    if-eqz v0, :cond_3

    return-void

    :cond_3
    if-eqz p1, :cond_4

    .line 331
    iget-boolean v0, p0, Lcom/android/camera/FocusOverlayManager;->mPreviousMoving:Z

    if-nez v0, :cond_4

    .line 332
    iget-object v0, p0, Lcom/android/camera/FocusOverlayManager;->mUI:Lcom/android/camera/FocusOverlayManager$FocusUI;

    invoke-interface {v0}, Lcom/android/camera/FocusOverlayManager$FocusUI;->onFocusStarted()V

    .line 333
    iput-boolean v2, p0, Lcom/android/camera/FocusOverlayManager;->mIsAFRunning:Z

    goto :goto_0

    :cond_4
    if-nez p1, :cond_5

    .line 335
    iget-object v0, p0, Lcom/android/camera/FocusOverlayManager;->mUI:Lcom/android/camera/FocusOverlayManager$FocusUI;

    invoke-interface {v0, v2}, Lcom/android/camera/FocusOverlayManager$FocusUI;->onFocusSucceeded(Z)V

    .line 336
    iput-boolean v1, p0, Lcom/android/camera/FocusOverlayManager;->mIsAFRunning:Z

    .line 338
    :cond_5
    :goto_0
    iput-boolean p1, p0, Lcom/android/camera/FocusOverlayManager;->mPreviousMoving:Z

    return-void
.end method

.method public onCameraReleased()V
    .locals 1

    const/4 v0, 0x0

    .line 425
    iput-boolean v0, p0, Lcom/android/camera/FocusOverlayManager;->mTouchAFRunning:Z

    .line 426
    invoke-virtual {p0}, Lcom/android/camera/FocusOverlayManager;->onPreviewStopped()V

    return-void
.end method

.method public onPreviewStarted()V
    .locals 1

    const/4 v0, 0x0

    .line 414
    iput v0, p0, Lcom/android/camera/FocusOverlayManager;->mState:I

    return-void
.end method

.method public onPreviewStopped()V
    .locals 1

    const/4 v0, 0x0

    .line 419
    iput v0, p0, Lcom/android/camera/FocusOverlayManager;->mState:I

    .line 420
    invoke-virtual {p0}, Lcom/android/camera/FocusOverlayManager;->resetTouchFocus()V

    .line 421
    invoke-virtual {p0}, Lcom/android/camera/FocusOverlayManager;->updateFocusUI()V

    return-void
.end method

.method public onShutterDown()V
    .locals 2

    .line 223
    iget-boolean v0, p0, Lcom/android/camera/FocusOverlayManager;->mInitialized:Z

    if-nez v0, :cond_0

    return-void

    .line 226
    :cond_0
    invoke-direct {p0}, Lcom/android/camera/FocusOverlayManager;->needAutoFocusCall()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 228
    iget v0, p0, Lcom/android/camera/FocusOverlayManager;->mState:I

    const/4 v1, 0x3

    if-eq v0, v1, :cond_1

    const/4 v1, 0x4

    if-eq v0, v1, :cond_1

    .line 229
    invoke-direct {p0}, Lcom/android/camera/FocusOverlayManager;->autoFocus()V

    const/4 v0, 0x1

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    :goto_0
    if-nez v0, :cond_2

    .line 234
    invoke-direct {p0}, Lcom/android/camera/FocusOverlayManager;->lockAeAwbIfNeeded()V

    :cond_2
    return-void
.end method

.method public onShutterUp()V
    .locals 2

    .line 238
    iget-boolean v0, p0, Lcom/android/camera/FocusOverlayManager;->mInitialized:Z

    if-nez v0, :cond_0

    return-void

    .line 240
    :cond_0
    invoke-direct {p0}, Lcom/android/camera/FocusOverlayManager;->needAutoFocusCall()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 242
    iget v0, p0, Lcom/android/camera/FocusOverlayManager;->mState:I

    const/4 v1, 0x1

    if-eq v0, v1, :cond_1

    const/4 v1, 0x3

    if-eq v0, v1, :cond_1

    const/4 v1, 0x4

    if-ne v0, v1, :cond_2

    .line 244
    :cond_1
    invoke-virtual {p0}, Lcom/android/camera/FocusOverlayManager;->cancelAutoFocus()V

    .line 250
    :cond_2
    invoke-direct {p0}, Lcom/android/camera/FocusOverlayManager;->unlockAeAwbIfNeeded()V

    return-void
.end method

.method public onSingleTapUp(II)V
    .locals 3

    .line 370
    iget-boolean v0, p0, Lcom/android/camera/FocusOverlayManager;->mInitialized:Z

    if-eqz v0, :cond_8

    iget v0, p0, Lcom/android/camera/FocusOverlayManager;->mState:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_0

    goto/16 :goto_0

    .line 372
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ","

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "Camera"

    const-string v2, "TouchFocus"

    invoke-static {v1, v2, v0}, Lcom/android/camera/util/UsageStatistics;->onEvent(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 376
    iget v0, p0, Lcom/android/camera/FocusOverlayManager;->mState:I

    const/4 v1, 0x1

    if-eq v0, v1, :cond_1

    const/4 v2, 0x3

    if-eq v0, v2, :cond_1

    const/4 v2, 0x4

    if-ne v0, v2, :cond_2

    .line 378
    :cond_1
    invoke-virtual {p0}, Lcom/android/camera/FocusOverlayManager;->cancelAutoFocus()V

    .line 380
    :cond_2
    iget-object v0, p0, Lcom/android/camera/FocusOverlayManager;->mPreviewRect:Landroid/graphics/Rect;

    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v0

    if-eqz v0, :cond_8

    iget-object v0, p0, Lcom/android/camera/FocusOverlayManager;->mPreviewRect:Landroid/graphics/Rect;

    invoke-virtual {v0}, Landroid/graphics/Rect;->height()I

    move-result v0

    if-nez v0, :cond_3

    goto :goto_0

    .line 383
    :cond_3
    iget-boolean v0, p0, Lcom/android/camera/FocusOverlayManager;->mFocusAreaSupported:Z

    if-eqz v0, :cond_4

    .line 384
    invoke-direct {p0, p1, p2}, Lcom/android/camera/FocusOverlayManager;->initializeFocusAreas(II)V

    .line 387
    :cond_4
    iget-boolean v0, p0, Lcom/android/camera/FocusOverlayManager;->mMeteringAreaSupported:Z

    if-eqz v0, :cond_5

    .line 388
    invoke-direct {p0, p1, p2}, Lcom/android/camera/FocusOverlayManager;->initializeMeteringAreas(II)V

    .line 392
    :cond_5
    iget-object v0, p0, Lcom/android/camera/FocusOverlayManager;->mUI:Lcom/android/camera/FocusOverlayManager$FocusUI;

    invoke-interface {v0, p1, p2}, Lcom/android/camera/FocusOverlayManager$FocusUI;->setFocusPosition(II)V

    .line 394
    iget-boolean p1, p0, Lcom/android/camera/FocusOverlayManager;->mZslEnabled:Z

    if-eqz p1, :cond_6

    .line 395
    iput-boolean v1, p0, Lcom/android/camera/FocusOverlayManager;->mTouchAFRunning:Z

    .line 399
    :cond_6
    iget-object p1, p0, Lcom/android/camera/FocusOverlayManager;->mListener:Lcom/android/camera/FocusOverlayManager$Listener;

    invoke-interface {p1}, Lcom/android/camera/FocusOverlayManager$Listener;->stopFaceDetection()V

    .line 402
    iget-object p1, p0, Lcom/android/camera/FocusOverlayManager;->mListener:Lcom/android/camera/FocusOverlayManager$Listener;

    invoke-interface {p1}, Lcom/android/camera/FocusOverlayManager$Listener;->setFocusParameters()V

    .line 403
    iget-boolean p1, p0, Lcom/android/camera/FocusOverlayManager;->mFocusAreaSupported:Z

    if-eqz p1, :cond_7

    .line 404
    invoke-direct {p0}, Lcom/android/camera/FocusOverlayManager;->autoFocus()V

    goto :goto_0

    .line 406
    :cond_7
    invoke-virtual {p0}, Lcom/android/camera/FocusOverlayManager;->updateFocusUI()V

    .line 408
    iget-object p1, p0, Lcom/android/camera/FocusOverlayManager;->mHandler:Landroid/os/Handler;

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Landroid/os/Handler;->removeMessages(I)V

    .line 409
    iget-object p0, p0, Lcom/android/camera/FocusOverlayManager;->mHandler:Landroid/os/Handler;

    const-wide/16 v0, 0xbb8

    invoke-virtual {p0, p2, v0, v1}, Landroid/os/Handler;->sendEmptyMessageDelayed(IJ)Z

    :cond_8
    :goto_0
    return-void
.end method

.method public overrideFocusMode(Ljava/lang/String;)V
    .locals 0

    .line 591
    iput-object p1, p0, Lcom/android/camera/FocusOverlayManager;->mOverrideFocusMode:Ljava/lang/String;

    return-void
.end method

.method public removeMessages()V
    .locals 1

    .line 587
    iget-object p0, p0, Lcom/android/camera/FocusOverlayManager;->mHandler:Landroid/os/Handler;

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Landroid/os/Handler;->removeMessages(I)V

    return-void
.end method

.method public resetTouchFocus()V
    .locals 1

    .line 531
    iget-boolean v0, p0, Lcom/android/camera/FocusOverlayManager;->mInitialized:Z

    if-nez v0, :cond_0

    return-void

    .line 534
    :cond_0
    iget-object v0, p0, Lcom/android/camera/FocusOverlayManager;->mUI:Lcom/android/camera/FocusOverlayManager$FocusUI;

    if-eqz v0, :cond_1

    .line 535
    invoke-interface {v0}, Lcom/android/camera/FocusOverlayManager$FocusUI;->clearFocus()V

    :cond_1
    const/4 v0, 0x0

    .line 538
    iput-object v0, p0, Lcom/android/camera/FocusOverlayManager;->mFocusArea:Ljava/util/List;

    .line 540
    iput-object v0, p0, Lcom/android/camera/FocusOverlayManager;->mMeteringArea:Ljava/util/List;

    .line 543
    iget-boolean v0, p0, Lcom/android/camera/FocusOverlayManager;->mMeteringAreaSupported:Z

    if-eqz v0, :cond_2

    .line 544
    invoke-direct {p0}, Lcom/android/camera/FocusOverlayManager;->resetMeteringAreas()V

    .line 547
    :cond_2
    iget-boolean v0, p0, Lcom/android/camera/FocusOverlayManager;->mTouchAFRunning:Z

    if-eqz v0, :cond_3

    iget-boolean v0, p0, Lcom/android/camera/FocusOverlayManager;->mZslEnabled:Z

    if-eqz v0, :cond_3

    const/4 v0, 0x0

    .line 548
    iput-boolean v0, p0, Lcom/android/camera/FocusOverlayManager;->mTouchAFRunning:Z

    :cond_3
    return-void
.end method

.method public setAeAwbLock(Z)V
    .locals 0

    .line 595
    iput-boolean p1, p0, Lcom/android/camera/FocusOverlayManager;->mAeAwbLock:Z

    return-void
.end method

.method public setDisplayOrientation(I)V
    .locals 0

    .line 192
    iput p1, p0, Lcom/android/camera/FocusOverlayManager;->mDisplayOrientation:I

    .line 193
    invoke-direct {p0}, Lcom/android/camera/FocusOverlayManager;->setMatrix()V

    return-void
.end method

.method public setMirror(Z)V
    .locals 0

    .line 187
    iput-boolean p1, p0, Lcom/android/camera/FocusOverlayManager;->mMirror:Z

    .line 188
    invoke-direct {p0}, Lcom/android/camera/FocusOverlayManager;->setMatrix()V

    return-void
.end method

.method public setParameters(Landroid/hardware/Camera$Parameters;)V
    .locals 1

    if-nez p1, :cond_0

    return-void

    .line 159
    :cond_0
    iput-object p1, p0, Lcom/android/camera/FocusOverlayManager;->mParameters:Landroid/hardware/Camera$Parameters;

    .line 160
    invoke-static {p1}, Lcom/android/camera/util/CameraUtil;->isFocusAreaSupported(Landroid/hardware/Camera$Parameters;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/android/camera/FocusOverlayManager;->mFocusAreaSupported:Z

    .line 161
    invoke-static {p1}, Lcom/android/camera/util/CameraUtil;->isMeteringAreaSupported(Landroid/hardware/Camera$Parameters;)Z

    move-result p1

    iput-boolean p1, p0, Lcom/android/camera/FocusOverlayManager;->mMeteringAreaSupported:Z

    .line 162
    iget-object p1, p0, Lcom/android/camera/FocusOverlayManager;->mParameters:Landroid/hardware/Camera$Parameters;

    invoke-static {p1}, Lcom/android/camera/util/CameraUtil;->isAutoExposureLockSupported(Landroid/hardware/Camera$Parameters;)Z

    move-result p1

    if-nez p1, :cond_2

    iget-object p1, p0, Lcom/android/camera/FocusOverlayManager;->mParameters:Landroid/hardware/Camera$Parameters;

    .line 163
    invoke-static {p1}, Lcom/android/camera/util/CameraUtil;->isAutoWhiteBalanceLockSupported(Landroid/hardware/Camera$Parameters;)Z

    move-result p1

    if-eqz p1, :cond_1

    goto :goto_0

    :cond_1
    const/4 p1, 0x0

    goto :goto_1

    :cond_2
    :goto_0
    const/4 p1, 0x1

    :goto_1
    iput-boolean p1, p0, Lcom/android/camera/FocusOverlayManager;->mLockAeAwbNeeded:Z

    return-void
.end method

.method public setPhotoUI(Lcom/android/camera/FocusOverlayManager$FocusUI;)V
    .locals 0

    .line 150
    iput-object p1, p0, Lcom/android/camera/FocusOverlayManager;->mUI:Lcom/android/camera/FocusOverlayManager$FocusUI;

    return-void
.end method

.method public setPreviewRect(Landroid/graphics/Rect;)V
    .locals 1

    .line 174
    iget-object v0, p0, Lcom/android/camera/FocusOverlayManager;->mPreviewRect:Landroid/graphics/Rect;

    invoke-virtual {v0, p1}, Landroid/graphics/Rect;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 175
    iget-object v0, p0, Lcom/android/camera/FocusOverlayManager;->mPreviewRect:Landroid/graphics/Rect;

    invoke-virtual {v0, p1}, Landroid/graphics/Rect;->set(Landroid/graphics/Rect;)V

    .line 176
    invoke-direct {p0}, Lcom/android/camera/FocusOverlayManager;->setMatrix()V

    :cond_0
    return-void
.end method

.method public setPreviewSize(II)V
    .locals 2

    .line 167
    iget-object v0, p0, Lcom/android/camera/FocusOverlayManager;->mPreviewRect:Landroid/graphics/Rect;

    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v0

    if-ne v0, p1, :cond_0

    iget-object v0, p0, Lcom/android/camera/FocusOverlayManager;->mPreviewRect:Landroid/graphics/Rect;

    invoke-virtual {v0}, Landroid/graphics/Rect;->height()I

    move-result v0

    if-eq v0, p2, :cond_1

    .line 168
    :cond_0
    new-instance v0, Landroid/graphics/Rect;

    const/4 v1, 0x0

    invoke-direct {v0, v1, v1, p1, p2}, Landroid/graphics/Rect;-><init>(IIII)V

    invoke-virtual {p0, v0}, Lcom/android/camera/FocusOverlayManager;->setPreviewRect(Landroid/graphics/Rect;)V

    :cond_1
    return-void
.end method

.method public setZslEnable(Z)V
    .locals 0

    .line 610
    iput-boolean p1, p0, Lcom/android/camera/FocusOverlayManager;->mZslEnabled:Z

    return-void
.end method

.method public updateFocusUI()V
    .locals 3

    .line 504
    iget-boolean v0, p0, Lcom/android/camera/FocusOverlayManager;->mInitialized:Z

    if-nez v0, :cond_0

    return-void

    .line 507
    :cond_0
    iget v0, p0, Lcom/android/camera/FocusOverlayManager;->mState:I

    if-nez v0, :cond_2

    .line 508
    iget-object v0, p0, Lcom/android/camera/FocusOverlayManager;->mFocusArea:Ljava/util/List;

    if-nez v0, :cond_1

    .line 509
    iget-object p0, p0, Lcom/android/camera/FocusOverlayManager;->mUI:Lcom/android/camera/FocusOverlayManager$FocusUI;

    invoke-interface {p0}, Lcom/android/camera/FocusOverlayManager$FocusUI;->clearFocus()V

    goto :goto_1

    .line 514
    :cond_1
    iget-object p0, p0, Lcom/android/camera/FocusOverlayManager;->mUI:Lcom/android/camera/FocusOverlayManager$FocusUI;

    invoke-interface {p0}, Lcom/android/camera/FocusOverlayManager$FocusUI;->onFocusStarted()V

    goto :goto_1

    :cond_2
    const/4 v1, 0x1

    if-eq v0, v1, :cond_6

    const/4 v1, 0x2

    if-ne v0, v1, :cond_3

    goto :goto_0

    :cond_3
    const-string v0, "continuous-picture"

    .line 519
    iget-object v1, p0, Lcom/android/camera/FocusOverlayManager;->mFocusMode:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_4

    .line 521
    iget-object p0, p0, Lcom/android/camera/FocusOverlayManager;->mUI:Lcom/android/camera/FocusOverlayManager$FocusUI;

    invoke-interface {p0, v1}, Lcom/android/camera/FocusOverlayManager$FocusUI;->onFocusSucceeded(Z)V

    goto :goto_1

    .line 522
    :cond_4
    iget v0, p0, Lcom/android/camera/FocusOverlayManager;->mState:I

    const/4 v2, 0x3

    if-ne v0, v2, :cond_5

    .line 523
    iget-object p0, p0, Lcom/android/camera/FocusOverlayManager;->mUI:Lcom/android/camera/FocusOverlayManager$FocusUI;

    invoke-interface {p0, v1}, Lcom/android/camera/FocusOverlayManager$FocusUI;->onFocusSucceeded(Z)V

    goto :goto_1

    :cond_5
    const/4 v2, 0x4

    if-ne v0, v2, :cond_7

    .line 525
    iget-object p0, p0, Lcom/android/camera/FocusOverlayManager;->mUI:Lcom/android/camera/FocusOverlayManager$FocusUI;

    invoke-interface {p0, v1}, Lcom/android/camera/FocusOverlayManager$FocusUI;->onFocusFailed(Z)V

    goto :goto_1

    .line 517
    :cond_6
    :goto_0
    iget-object p0, p0, Lcom/android/camera/FocusOverlayManager;->mUI:Lcom/android/camera/FocusOverlayManager$FocusUI;

    invoke-interface {p0}, Lcom/android/camera/FocusOverlayManager$FocusUI;->onFocusStarted()V

    :cond_7
    :goto_1
    return-void
.end method
