.class public Lcom/android/camera/ui/FilmStripView;
.super Landroid/view/ViewGroup;
.source "FilmStripView.java"

# interfaces
.implements Lcom/android/camera/ui/FilmstripBottomControls$BottomControlsListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/camera/ui/FilmStripView$DataAdapter;,
        Lcom/android/camera/ui/FilmStripView$MyController;,
        Lcom/android/camera/ui/FilmStripView$ImageData;,
        Lcom/android/camera/ui/FilmStripView$ViewItem;,
        Lcom/android/camera/ui/FilmStripView$Listener;,
        Lcom/android/camera/ui/FilmStripView$MyGestureReceiver;,
        Lcom/android/camera/ui/FilmStripView$MyScroller;,
        Lcom/android/camera/ui/FilmStripView$Controller;
    }
.end annotation


# static fields
.field private static final BUFFER_SIZE:I = 0x5

.field private static final CAMERA_PREVIEW_SWIPE_THRESHOLD:I = 0x12c

.field private static final DECELERATION_FACTOR:I = 0x4

.field private static final FILM_STRIP_SCALE:F = 0.5f

.field private static final FLING_COASTING_DURATION_S:F = 0.05f

.field private static final FULL_SCREEN_SCALE:F = 1.0f

.field private static final GEOMETRY_ADJUST_TIME_MS:I = 0x190

.field private static final SNAP_IN_CENTER_TIME_MS:I = 0x258

.field private static final SWIPE_TIME_OUT:I = 0x1f4

.field private static final TAG:Ljava/lang/String; = "CAM_FilmStripView"

.field private static final TOLERANCE:F = 0.1f

.field private static final ZOOM_ANIMATION_DURATION_MS:I = 0xc8


# instance fields
.field private dataIdList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end field

.field private initialClampX:Z

.field private mActivity:Lcom/android/camera/CameraActivity;

.field private mAnimationManager:Lcom/android/camera/AnimationManager;

.field private mBottomControls:Lcom/android/camera/ui/FilmstripBottomControls;

.field private mCameraView:Landroid/view/View;

.field private mCanChangeModule:Z

.field private mCanSwitchCamera:Z

.field private mCenterX:I

.field private mCheckToIntercept:Z

.field private mController:Lcom/android/camera/ui/FilmStripView$MyController;

.field private mCountOfTwoPointer:I

.field private final mCurrentItem:I

.field private mDataAdapter:Lcom/android/camera/ui/FilmStripView$DataAdapter;

.field private mDataIdOnUserScrolling:I

.field private mDeltaX:I

.field private mDeltaY:I

.field private mDown:Landroid/view/MotionEvent;

.field private final mDrawArea:Landroid/graphics/Rect;

.field private mGestureRecognizer:Lcom/android/camera/ui/FilmStripGestureRecognizer;

.field private mHandler:Landroid/os/Handler;

.field private mIsLoaded:Z

.field private mIsSwipeLeft:Z

.field private mIsSwipeRight:Z

.field private mIsUserScrolling:Z

.field private mLastItemId:J

.field private mLastTotalNumber:I

.field private mListener:Lcom/android/camera/ui/FilmStripView$Listener;

.field private mOverScaleFactor:F

.field private mPanoramaViewHelper:Lcom/android/camera/util/PhotoSphereHelper$PanoramaViewHelper;

.field private mPreviewGestures:Lcom/android/camera/PreviewGestures;

.field private mRenderOverlay:Lcom/android/camera/ui/RenderOverlay;

.field private mReset:Z

.field private mScale:F

.field private mSendToMenu:Z

.field private mSendToPreviewMenu:Z

.field private mSlop:I

.field private mStartX:I

.field private mStartY:I

.field private mViewAnimInterpolator:Landroid/animation/TimeInterpolator;

.field private mViewGap:I

.field private mViewItem:[Lcom/android/camera/ui/FilmStripView$ViewItem;

.field private mViewItemUpdateListener:Landroid/animation/ValueAnimator$AnimatorUpdateListener;

.field private mXVel:I

.field private mYVel:I

.field private mZoomView:Lcom/android/camera/ui/ZoomView;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 3

    .line 701
    invoke-direct {p0, p1}, Landroid/view/ViewGroup;-><init>(Landroid/content/Context;)V

    .line 84
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    iput-object v0, p0, Lcom/android/camera/ui/FilmStripView;->mDrawArea:Landroid/graphics/Rect;

    const/4 v0, 0x2

    .line 86
    iput v0, p0, Lcom/android/camera/ui/FilmStripView;->mCurrentItem:I

    const/4 v0, -0x1

    .line 89
    iput v0, p0, Lcom/android/camera/ui/FilmStripView;->mCenterX:I

    const/4 v0, 0x5

    new-array v0, v0, [Lcom/android/camera/ui/FilmStripView$ViewItem;

    .line 90
    iput-object v0, p0, Lcom/android/camera/ui/FilmStripView;->mViewItem:[Lcom/android/camera/ui/FilmStripView$ViewItem;

    .line 91
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/android/camera/ui/FilmStripView;->dataIdList:Ljava/util/List;

    const/4 v0, 0x0

    .line 94
    iput-object v0, p0, Lcom/android/camera/ui/FilmStripView;->mZoomView:Lcom/android/camera/ui/ZoomView;

    const/4 v0, 0x1

    .line 97
    iput-boolean v0, p0, Lcom/android/camera/ui/FilmStripView;->mCheckToIntercept:Z

    const-wide/16 v1, -0x1

    .line 104
    iput-wide v1, p0, Lcom/android/camera/ui/FilmStripView;->mLastItemId:J

    const/high16 v1, 0x3f800000    # 1.0f

    .line 110
    iput v1, p0, Lcom/android/camera/ui/FilmStripView;->mOverScaleFactor:F

    const/4 v1, 0x0

    .line 112
    iput v1, p0, Lcom/android/camera/ui/FilmStripView;->mLastTotalNumber:I

    .line 118
    iput-boolean v1, p0, Lcom/android/camera/ui/FilmStripView;->mIsLoaded:Z

    .line 119
    iput-boolean v1, p0, Lcom/android/camera/ui/FilmStripView;->initialClampX:Z

    .line 121
    iput v1, p0, Lcom/android/camera/ui/FilmStripView;->mStartX:I

    .line 122
    iput v1, p0, Lcom/android/camera/ui/FilmStripView;->mStartY:I

    .line 123
    iput v1, p0, Lcom/android/camera/ui/FilmStripView;->mDeltaX:I

    .line 124
    iput v1, p0, Lcom/android/camera/ui/FilmStripView;->mDeltaY:I

    .line 125
    iput v1, p0, Lcom/android/camera/ui/FilmStripView;->mXVel:I

    .line 126
    iput v1, p0, Lcom/android/camera/ui/FilmStripView;->mYVel:I

    .line 128
    iput v1, p0, Lcom/android/camera/ui/FilmStripView;->mCountOfTwoPointer:I

    .line 129
    iput-boolean v1, p0, Lcom/android/camera/ui/FilmStripView;->mIsSwipeLeft:Z

    .line 130
    iput-boolean v1, p0, Lcom/android/camera/ui/FilmStripView;->mIsSwipeRight:Z

    .line 131
    iput-boolean v0, p0, Lcom/android/camera/ui/FilmStripView;->mCanChangeModule:Z

    .line 132
    iput-boolean v0, p0, Lcom/android/camera/ui/FilmStripView;->mCanSwitchCamera:Z

    .line 702
    check-cast p1, Lcom/android/camera/CameraActivity;

    invoke-direct {p0, p1}, Lcom/android/camera/ui/FilmStripView;->init(Lcom/android/camera/CameraActivity;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 2

    .line 707
    invoke-direct {p0, p1, p2}, Landroid/view/ViewGroup;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 84
    new-instance p2, Landroid/graphics/Rect;

    invoke-direct {p2}, Landroid/graphics/Rect;-><init>()V

    iput-object p2, p0, Lcom/android/camera/ui/FilmStripView;->mDrawArea:Landroid/graphics/Rect;

    const/4 p2, 0x2

    .line 86
    iput p2, p0, Lcom/android/camera/ui/FilmStripView;->mCurrentItem:I

    const/4 p2, -0x1

    .line 89
    iput p2, p0, Lcom/android/camera/ui/FilmStripView;->mCenterX:I

    const/4 p2, 0x5

    new-array p2, p2, [Lcom/android/camera/ui/FilmStripView$ViewItem;

    .line 90
    iput-object p2, p0, Lcom/android/camera/ui/FilmStripView;->mViewItem:[Lcom/android/camera/ui/FilmStripView$ViewItem;

    .line 91
    new-instance p2, Ljava/util/ArrayList;

    invoke-direct {p2}, Ljava/util/ArrayList;-><init>()V

    iput-object p2, p0, Lcom/android/camera/ui/FilmStripView;->dataIdList:Ljava/util/List;

    const/4 p2, 0x0

    .line 94
    iput-object p2, p0, Lcom/android/camera/ui/FilmStripView;->mZoomView:Lcom/android/camera/ui/ZoomView;

    const/4 p2, 0x1

    .line 97
    iput-boolean p2, p0, Lcom/android/camera/ui/FilmStripView;->mCheckToIntercept:Z

    const-wide/16 v0, -0x1

    .line 104
    iput-wide v0, p0, Lcom/android/camera/ui/FilmStripView;->mLastItemId:J

    const/high16 v0, 0x3f800000    # 1.0f

    .line 110
    iput v0, p0, Lcom/android/camera/ui/FilmStripView;->mOverScaleFactor:F

    const/4 v0, 0x0

    .line 112
    iput v0, p0, Lcom/android/camera/ui/FilmStripView;->mLastTotalNumber:I

    .line 118
    iput-boolean v0, p0, Lcom/android/camera/ui/FilmStripView;->mIsLoaded:Z

    .line 119
    iput-boolean v0, p0, Lcom/android/camera/ui/FilmStripView;->initialClampX:Z

    .line 121
    iput v0, p0, Lcom/android/camera/ui/FilmStripView;->mStartX:I

    .line 122
    iput v0, p0, Lcom/android/camera/ui/FilmStripView;->mStartY:I

    .line 123
    iput v0, p0, Lcom/android/camera/ui/FilmStripView;->mDeltaX:I

    .line 124
    iput v0, p0, Lcom/android/camera/ui/FilmStripView;->mDeltaY:I

    .line 125
    iput v0, p0, Lcom/android/camera/ui/FilmStripView;->mXVel:I

    .line 126
    iput v0, p0, Lcom/android/camera/ui/FilmStripView;->mYVel:I

    .line 128
    iput v0, p0, Lcom/android/camera/ui/FilmStripView;->mCountOfTwoPointer:I

    .line 129
    iput-boolean v0, p0, Lcom/android/camera/ui/FilmStripView;->mIsSwipeLeft:Z

    .line 130
    iput-boolean v0, p0, Lcom/android/camera/ui/FilmStripView;->mIsSwipeRight:Z

    .line 131
    iput-boolean p2, p0, Lcom/android/camera/ui/FilmStripView;->mCanChangeModule:Z

    .line 132
    iput-boolean p2, p0, Lcom/android/camera/ui/FilmStripView;->mCanSwitchCamera:Z

    .line 708
    check-cast p1, Lcom/android/camera/CameraActivity;

    invoke-direct {p0, p1}, Lcom/android/camera/ui/FilmStripView;->init(Lcom/android/camera/CameraActivity;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 2

    .line 713
    invoke-direct {p0, p1, p2, p3}, Landroid/view/ViewGroup;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 84
    new-instance p2, Landroid/graphics/Rect;

    invoke-direct {p2}, Landroid/graphics/Rect;-><init>()V

    iput-object p2, p0, Lcom/android/camera/ui/FilmStripView;->mDrawArea:Landroid/graphics/Rect;

    const/4 p2, 0x2

    .line 86
    iput p2, p0, Lcom/android/camera/ui/FilmStripView;->mCurrentItem:I

    const/4 p2, -0x1

    .line 89
    iput p2, p0, Lcom/android/camera/ui/FilmStripView;->mCenterX:I

    const/4 p2, 0x5

    new-array p2, p2, [Lcom/android/camera/ui/FilmStripView$ViewItem;

    .line 90
    iput-object p2, p0, Lcom/android/camera/ui/FilmStripView;->mViewItem:[Lcom/android/camera/ui/FilmStripView$ViewItem;

    .line 91
    new-instance p2, Ljava/util/ArrayList;

    invoke-direct {p2}, Ljava/util/ArrayList;-><init>()V

    iput-object p2, p0, Lcom/android/camera/ui/FilmStripView;->dataIdList:Ljava/util/List;

    const/4 p2, 0x0

    .line 94
    iput-object p2, p0, Lcom/android/camera/ui/FilmStripView;->mZoomView:Lcom/android/camera/ui/ZoomView;

    const/4 p2, 0x1

    .line 97
    iput-boolean p2, p0, Lcom/android/camera/ui/FilmStripView;->mCheckToIntercept:Z

    const-wide/16 v0, -0x1

    .line 104
    iput-wide v0, p0, Lcom/android/camera/ui/FilmStripView;->mLastItemId:J

    const/high16 p3, 0x3f800000    # 1.0f

    .line 110
    iput p3, p0, Lcom/android/camera/ui/FilmStripView;->mOverScaleFactor:F

    const/4 p3, 0x0

    .line 112
    iput p3, p0, Lcom/android/camera/ui/FilmStripView;->mLastTotalNumber:I

    .line 118
    iput-boolean p3, p0, Lcom/android/camera/ui/FilmStripView;->mIsLoaded:Z

    .line 119
    iput-boolean p3, p0, Lcom/android/camera/ui/FilmStripView;->initialClampX:Z

    .line 121
    iput p3, p0, Lcom/android/camera/ui/FilmStripView;->mStartX:I

    .line 122
    iput p3, p0, Lcom/android/camera/ui/FilmStripView;->mStartY:I

    .line 123
    iput p3, p0, Lcom/android/camera/ui/FilmStripView;->mDeltaX:I

    .line 124
    iput p3, p0, Lcom/android/camera/ui/FilmStripView;->mDeltaY:I

    .line 125
    iput p3, p0, Lcom/android/camera/ui/FilmStripView;->mXVel:I

    .line 126
    iput p3, p0, Lcom/android/camera/ui/FilmStripView;->mYVel:I

    .line 128
    iput p3, p0, Lcom/android/camera/ui/FilmStripView;->mCountOfTwoPointer:I

    .line 129
    iput-boolean p3, p0, Lcom/android/camera/ui/FilmStripView;->mIsSwipeLeft:Z

    .line 130
    iput-boolean p3, p0, Lcom/android/camera/ui/FilmStripView;->mIsSwipeRight:Z

    .line 131
    iput-boolean p2, p0, Lcom/android/camera/ui/FilmStripView;->mCanChangeModule:Z

    .line 132
    iput-boolean p2, p0, Lcom/android/camera/ui/FilmStripView;->mCanSwitchCamera:Z

    .line 714
    check-cast p1, Lcom/android/camera/CameraActivity;

    invoke-direct {p0, p1}, Lcom/android/camera/ui/FilmStripView;->init(Lcom/android/camera/CameraActivity;)V

    return-void
.end method

.method static synthetic access$100(Lcom/android/camera/ui/FilmStripView;)Lcom/android/camera/ui/FilmStripView$Listener;
    .locals 0

    .line 63
    iget-object p0, p0, Lcom/android/camera/ui/FilmStripView;->mListener:Lcom/android/camera/ui/FilmStripView$Listener;

    return-object p0
.end method

.method static synthetic access$1000(Lcom/android/camera/ui/FilmStripView;Lcom/android/camera/ui/FilmStripView$DataAdapter$UpdateReporter;)V
    .locals 0

    .line 63
    invoke-direct {p0, p1}, Lcom/android/camera/ui/FilmStripView;->update(Lcom/android/camera/ui/FilmStripView$DataAdapter$UpdateReporter;)V

    return-void
.end method

.method static synthetic access$1100(Lcom/android/camera/ui/FilmStripView;)[Lcom/android/camera/ui/FilmStripView$ViewItem;
    .locals 0

    .line 63
    iget-object p0, p0, Lcom/android/camera/ui/FilmStripView;->mViewItem:[Lcom/android/camera/ui/FilmStripView$ViewItem;

    return-object p0
.end method

.method static synthetic access$1200(Lcom/android/camera/ui/FilmStripView;Lcom/android/camera/ui/FilmStripView$ImageData;)V
    .locals 0

    .line 63
    invoke-direct {p0, p1}, Lcom/android/camera/ui/FilmStripView;->generateIdList(Lcom/android/camera/ui/FilmStripView$ImageData;)V

    return-void
.end method

.method static synthetic access$1300(Lcom/android/camera/ui/FilmStripView;ILcom/android/camera/ui/FilmStripView$ImageData;)V
    .locals 0

    .line 63
    invoke-direct {p0, p1, p2}, Lcom/android/camera/ui/FilmStripView;->animateItemRemoval(ILcom/android/camera/ui/FilmStripView$ImageData;)V

    return-void
.end method

.method static synthetic access$1500(Lcom/android/camera/ui/FilmStripView;)I
    .locals 0

    .line 63
    iget p0, p0, Lcom/android/camera/ui/FilmStripView;->mCenterX:I

    return p0
.end method

.method static synthetic access$1502(Lcom/android/camera/ui/FilmStripView;I)I
    .locals 0

    .line 63
    iput p1, p0, Lcom/android/camera/ui/FilmStripView;->mCenterX:I

    return p1
.end method

.method static synthetic access$1516(Lcom/android/camera/ui/FilmStripView;F)I
    .locals 1

    .line 63
    iget v0, p0, Lcom/android/camera/ui/FilmStripView;->mCenterX:I

    int-to-float v0, v0

    add-float/2addr v0, p1

    float-to-int p1, v0

    iput p1, p0, Lcom/android/camera/ui/FilmStripView;->mCenterX:I

    return p1
.end method

.method static synthetic access$1600(Lcom/android/camera/ui/FilmStripView;)Z
    .locals 0

    .line 63
    invoke-direct {p0}, Lcom/android/camera/ui/FilmStripView;->clampCenterX()Z

    move-result p0

    return p0
.end method

.method static synthetic access$1700(Lcom/android/camera/ui/FilmStripView;I)V
    .locals 0

    .line 63
    invoke-direct {p0, p1}, Lcom/android/camera/ui/FilmStripView;->checkCurrentDataCentered(I)V

    return-void
.end method

.method static synthetic access$1800(Lcom/android/camera/ui/FilmStripView;)Lcom/android/camera/ui/FilmStripView$MyController;
    .locals 0

    .line 63
    iget-object p0, p0, Lcom/android/camera/ui/FilmStripView;->mController:Lcom/android/camera/ui/FilmStripView$MyController;

    return-object p0
.end method

.method static synthetic access$2000(Lcom/android/camera/ui/FilmStripView;)V
    .locals 0

    .line 63
    invoke-direct {p0}, Lcom/android/camera/ui/FilmStripView;->snapInCenter()V

    return-void
.end method

.method static synthetic access$2100(Lcom/android/camera/ui/FilmStripView;)I
    .locals 0

    .line 63
    invoke-direct {p0}, Lcom/android/camera/ui/FilmStripView;->getCurrentViewType()I

    move-result p0

    return p0
.end method

.method static synthetic access$2200(Lcom/android/camera/ui/FilmStripView;)F
    .locals 0

    .line 63
    iget p0, p0, Lcom/android/camera/ui/FilmStripView;->mScale:F

    return p0
.end method

.method static synthetic access$2202(Lcom/android/camera/ui/FilmStripView;F)F
    .locals 0

    .line 63
    iput p1, p0, Lcom/android/camera/ui/FilmStripView;->mScale:F

    return p1
.end method

.method static synthetic access$2300(Lcom/android/camera/ui/FilmStripView;)I
    .locals 0

    .line 63
    iget p0, p0, Lcom/android/camera/ui/FilmStripView;->mViewGap:I

    return p0
.end method

.method static synthetic access$2400(Lcom/android/camera/ui/FilmStripView;)Lcom/android/camera/ui/FilmStripView$DataAdapter;
    .locals 0

    .line 63
    iget-object p0, p0, Lcom/android/camera/ui/FilmStripView;->mDataAdapter:Lcom/android/camera/ui/FilmStripView$DataAdapter;

    return-object p0
.end method

.method static synthetic access$2600(Lcom/android/camera/ui/FilmStripView;)Landroid/graphics/Rect;
    .locals 0

    .line 63
    iget-object p0, p0, Lcom/android/camera/ui/FilmStripView;->mDrawArea:Landroid/graphics/Rect;

    return-object p0
.end method

.method static synthetic access$2700(Lcom/android/camera/ui/FilmStripView;)Lcom/android/camera/ui/ZoomView;
    .locals 0

    .line 63
    iget-object p0, p0, Lcom/android/camera/ui/FilmStripView;->mZoomView:Lcom/android/camera/ui/ZoomView;

    return-object p0
.end method

.method static synthetic access$3200(Lcom/android/camera/ui/FilmStripView;)F
    .locals 0

    .line 63
    iget p0, p0, Lcom/android/camera/ui/FilmStripView;->mOverScaleFactor:F

    return p0
.end method

.method static synthetic access$3300(Lcom/android/camera/ui/FilmStripView;)V
    .locals 0

    .line 63
    invoke-direct {p0}, Lcom/android/camera/ui/FilmStripView;->resetZoomView()V

    return-void
.end method

.method static synthetic access$4002(Lcom/android/camera/ui/FilmStripView;Z)Z
    .locals 0

    .line 63
    iput-boolean p1, p0, Lcom/android/camera/ui/FilmStripView;->mCanChangeModule:Z

    return p1
.end method

.method static synthetic access$4102(Lcom/android/camera/ui/FilmStripView;Z)Z
    .locals 0

    .line 63
    iput-boolean p1, p0, Lcom/android/camera/ui/FilmStripView;->mCanSwitchCamera:Z

    return p1
.end method

.method static synthetic access$4200(Lcom/android/camera/ui/FilmStripView;)Z
    .locals 0

    .line 63
    iget-boolean p0, p0, Lcom/android/camera/ui/FilmStripView;->mIsUserScrolling:Z

    return p0
.end method

.method static synthetic access$4202(Lcom/android/camera/ui/FilmStripView;Z)Z
    .locals 0

    .line 63
    iput-boolean p1, p0, Lcom/android/camera/ui/FilmStripView;->mIsUserScrolling:Z

    return p1
.end method

.method static synthetic access$4300(Lcom/android/camera/ui/FilmStripView;II)V
    .locals 0

    .line 63
    invoke-direct {p0, p1, p2}, Lcom/android/camera/ui/FilmStripView;->demoteData(II)V

    return-void
.end method

.method static synthetic access$4400(Lcom/android/camera/ui/FilmStripView;II)V
    .locals 0

    .line 63
    invoke-direct {p0, p1, p2}, Lcom/android/camera/ui/FilmStripView;->promoteData(II)V

    return-void
.end method

.method static synthetic access$4500(Lcom/android/camera/ui/FilmStripView;)I
    .locals 0

    .line 63
    iget p0, p0, Lcom/android/camera/ui/FilmStripView;->mDataIdOnUserScrolling:I

    return p0
.end method

.method static synthetic access$4502(Lcom/android/camera/ui/FilmStripView;I)I
    .locals 0

    .line 63
    iput p1, p0, Lcom/android/camera/ui/FilmStripView;->mDataIdOnUserScrolling:I

    return p1
.end method

.method static synthetic access$4600(Lcom/android/camera/ui/FilmStripView;)Z
    .locals 0

    .line 63
    iget-boolean p0, p0, Lcom/android/camera/ui/FilmStripView;->mCheckToIntercept:Z

    return p0
.end method

.method static synthetic access$4700(Lcom/android/camera/ui/FilmStripView;FFFF)Z
    .locals 0

    .line 63
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/android/camera/ui/FilmStripView;->canSwitchCamera(FFFF)Z

    move-result p0

    return p0
.end method

.method static synthetic access$4800(Lcom/android/camera/ui/FilmStripView;)Landroid/os/Handler;
    .locals 0

    .line 63
    iget-object p0, p0, Lcom/android/camera/ui/FilmStripView;->mHandler:Landroid/os/Handler;

    return-object p0
.end method

.method static synthetic access$4900(Lcom/android/camera/ui/FilmStripView;)Lcom/android/camera/PreviewGestures;
    .locals 0

    .line 63
    iget-object p0, p0, Lcom/android/camera/ui/FilmStripView;->mPreviewGestures:Lcom/android/camera/PreviewGestures;

    return-object p0
.end method

.method static synthetic access$5000(Lcom/android/camera/ui/FilmStripView;)V
    .locals 0

    .line 63
    invoke-direct {p0}, Lcom/android/camera/ui/FilmStripView;->hideZoomView()V

    return-void
.end method

.method static synthetic access$600(Lcom/android/camera/ui/FilmStripView;Lcom/android/camera/ui/FilmStripView$ImageData;Landroid/view/View;)V
    .locals 0

    .line 63
    invoke-direct {p0, p1, p2}, Lcom/android/camera/ui/FilmStripView;->checkForRemoval(Lcom/android/camera/ui/FilmStripView$ImageData;Landroid/view/View;)V

    return-void
.end method

.method static synthetic access$700(Lcom/android/camera/ui/FilmStripView;)Lcom/android/camera/CameraActivity;
    .locals 0

    .line 63
    iget-object p0, p0, Lcom/android/camera/ui/FilmStripView;->mActivity:Lcom/android/camera/CameraActivity;

    return-object p0
.end method

.method static synthetic access$800(Lcom/android/camera/ui/FilmStripView;)Z
    .locals 0

    .line 63
    iget-boolean p0, p0, Lcom/android/camera/ui/FilmStripView;->mIsLoaded:Z

    return p0
.end method

.method static synthetic access$802(Lcom/android/camera/ui/FilmStripView;Z)Z
    .locals 0

    .line 63
    iput-boolean p1, p0, Lcom/android/camera/ui/FilmStripView;->mIsLoaded:Z

    return p1
.end method

.method static synthetic access$900(Lcom/android/camera/ui/FilmStripView;)V
    .locals 0

    .line 63
    invoke-direct {p0}, Lcom/android/camera/ui/FilmStripView;->reload()V

    return-void
.end method

.method private adjustChildZOrder()V
    .locals 2

    const/4 v0, 0x4

    :goto_0
    if-ltz v0, :cond_1

    .line 1079
    iget-object v1, p0, Lcom/android/camera/ui/FilmStripView;->mViewItem:[Lcom/android/camera/ui/FilmStripView$ViewItem;

    aget-object v1, v1, v0

    if-nez v1, :cond_0

    goto :goto_1

    .line 1081
    :cond_0
    invoke-virtual {v1}, Lcom/android/camera/ui/FilmStripView$ViewItem;->getView()Landroid/view/View;

    move-result-object v1

    invoke-virtual {p0, v1}, Landroid/view/ViewGroup;->bringChildToFront(Landroid/view/View;)V

    :goto_1
    add-int/lit8 v0, v0, -0x1

    goto :goto_0

    .line 1084
    :cond_1
    iget-object v0, p0, Lcom/android/camera/ui/FilmStripView;->mZoomView:Lcom/android/camera/ui/ZoomView;

    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->bringChildToFront(Landroid/view/View;)V

    return-void
.end method

.method private animateItemRemoval(ILcom/android/camera/ui/FilmStripView$ImageData;)V
    .locals 11

    .line 1546
    invoke-direct {p0, p1}, Lcom/android/camera/ui/FilmStripView;->findItemByDataID(I)I

    move-result v0

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    const/4 v3, 0x5

    const/4 v4, 0x1

    if-ge v2, v3, :cond_2

    .line 1550
    iget-object v3, p0, Lcom/android/camera/ui/FilmStripView;->mViewItem:[Lcom/android/camera/ui/FilmStripView$ViewItem;

    aget-object v3, v3, v2

    if-eqz v3, :cond_1

    invoke-virtual {v3}, Lcom/android/camera/ui/FilmStripView$ViewItem;->getId()I

    move-result v3

    if-gt v3, p1, :cond_0

    goto :goto_1

    .line 1553
    :cond_0
    iget-object v3, p0, Lcom/android/camera/ui/FilmStripView;->mViewItem:[Lcom/android/camera/ui/FilmStripView$ViewItem;

    aget-object v3, v3, v2

    invoke-virtual {v3}, Lcom/android/camera/ui/FilmStripView$ViewItem;->getId()I

    move-result v5

    sub-int/2addr v5, v4

    invoke-virtual {v3, v5}, Lcom/android/camera/ui/FilmStripView$ViewItem;->setId(I)V

    :cond_1
    :goto_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_2
    const/4 p1, -0x1

    if-ne v0, p1, :cond_3

    return-void

    .line 1559
    :cond_3
    iget-object p1, p0, Lcom/android/camera/ui/FilmStripView;->mViewItem:[Lcom/android/camera/ui/FilmStripView$ViewItem;

    aget-object p1, p1, v0

    invoke-virtual {p1}, Lcom/android/camera/ui/FilmStripView$ViewItem;->getView()Landroid/view/View;

    move-result-object p1

    .line 1560
    invoke-virtual {p1}, Landroid/view/View;->getMeasuredWidth()I

    move-result v2

    iget v5, p0, Lcom/android/camera/ui/FilmStripView;->mViewGap:I

    add-int/2addr v2, v5

    add-int/lit8 v5, v0, 0x1

    :goto_2
    if-ge v5, v3, :cond_5

    .line 1563
    iget-object v6, p0, Lcom/android/camera/ui/FilmStripView;->mViewItem:[Lcom/android/camera/ui/FilmStripView$ViewItem;

    aget-object v6, v6, v5

    if-eqz v6, :cond_4

    .line 1564
    invoke-virtual {v6}, Lcom/android/camera/ui/FilmStripView$ViewItem;->getLeftPosition()I

    move-result v7

    sub-int/2addr v7, v2

    invoke-virtual {v6, v7}, Lcom/android/camera/ui/FilmStripView$ViewItem;->setLeftPosition(I)V

    :cond_4
    add-int/lit8 v5, v5, 0x1

    goto :goto_2

    :cond_5
    const/4 v5, 0x3

    const/4 v6, 0x2

    if-lt v0, v6, :cond_6

    .line 1571
    iget-object v7, p0, Lcom/android/camera/ui/FilmStripView;->mViewItem:[Lcom/android/camera/ui/FilmStripView$ViewItem;

    aget-object v7, v7, v0

    .line 1572
    invoke-virtual {v7}, Lcom/android/camera/ui/FilmStripView$ViewItem;->getId()I

    move-result v7

    iget-object v8, p0, Lcom/android/camera/ui/FilmStripView;->mDataAdapter:Lcom/android/camera/ui/FilmStripView$DataAdapter;

    invoke-interface {v8}, Lcom/android/camera/ui/FilmStripView$DataAdapter;->getTotalNumber()I

    move-result v8

    if-lt v7, v8, :cond_7

    :cond_6
    iget-object v7, p0, Lcom/android/camera/ui/FilmStripView;->mDataAdapter:Lcom/android/camera/ui/FilmStripView$DataAdapter;

    .line 1573
    invoke-interface {v7}, Lcom/android/camera/ui/FilmStripView$DataAdapter;->getTotalNumber()I

    move-result v7

    if-ne v7, v6, :cond_e

    if-ne v0, v5, :cond_e

    :cond_7
    move v7, v0

    :goto_3
    const/4 v8, 0x4

    if-ge v7, v8, :cond_8

    .line 1578
    iget-object v8, p0, Lcom/android/camera/ui/FilmStripView;->mViewItem:[Lcom/android/camera/ui/FilmStripView$ViewItem;

    add-int/lit8 v9, v7, 0x1

    aget-object v10, v8, v9

    aput-object v10, v8, v7

    move v7, v9

    goto :goto_3

    .line 1584
    :cond_8
    iget-object v7, p0, Lcom/android/camera/ui/FilmStripView;->mViewItem:[Lcom/android/camera/ui/FilmStripView$ViewItem;

    aget-object v9, v7, v5

    if-eqz v9, :cond_9

    .line 1585
    invoke-virtual {v9}, Lcom/android/camera/ui/FilmStripView$ViewItem;->getId()I

    move-result v9

    add-int/2addr v9, v4

    invoke-direct {p0, v9}, Lcom/android/camera/ui/FilmStripView;->buildItemFromData(I)Lcom/android/camera/ui/FilmStripView$ViewItem;

    move-result-object v9

    aput-object v9, v7, v8

    .line 1589
    :cond_9
    invoke-virtual {p0}, Lcom/android/camera/ui/FilmStripView;->inFullScreen()Z

    move-result v7

    if-eqz v7, :cond_a

    .line 1590
    iget-object v7, p0, Lcom/android/camera/ui/FilmStripView;->mViewItem:[Lcom/android/camera/ui/FilmStripView$ViewItem;

    aget-object v7, v7, v6

    invoke-virtual {v7}, Lcom/android/camera/ui/FilmStripView$ViewItem;->getView()Landroid/view/View;

    move-result-object v7

    invoke-virtual {v7, v1}, Landroid/view/View;->setVisibility(I)V

    .line 1591
    iget-object v7, p0, Lcom/android/camera/ui/FilmStripView;->mViewItem:[Lcom/android/camera/ui/FilmStripView$ViewItem;

    aget-object v5, v7, v5

    if-eqz v5, :cond_a

    .line 1593
    invoke-virtual {v5}, Lcom/android/camera/ui/FilmStripView$ViewItem;->getView()Landroid/view/View;

    move-result-object v5

    invoke-virtual {v5, v8}, Landroid/view/View;->setVisibility(I)V

    :cond_a
    :goto_4
    if-ge v0, v3, :cond_c

    .line 1599
    iget-object v5, p0, Lcom/android/camera/ui/FilmStripView;->mViewItem:[Lcom/android/camera/ui/FilmStripView$ViewItem;

    aget-object v5, v5, v0

    if-eqz v5, :cond_b

    int-to-float v7, v2

    .line 1600
    iget v8, p0, Lcom/android/camera/ui/FilmStripView;->mScale:F

    invoke-virtual {v5, v7, v8}, Lcom/android/camera/ui/FilmStripView$ViewItem;->setTranslationX(FF)V

    :cond_b
    add-int/lit8 v0, v0, 0x1

    goto :goto_4

    .line 1606
    :cond_c
    iget-object v0, p0, Lcom/android/camera/ui/FilmStripView;->mViewItem:[Lcom/android/camera/ui/FilmStripView$ViewItem;

    aget-object v0, v0, v6

    .line 1607
    invoke-virtual {v0}, Lcom/android/camera/ui/FilmStripView$ViewItem;->getId()I

    move-result v2

    iget-object v5, p0, Lcom/android/camera/ui/FilmStripView;->mDataAdapter:Lcom/android/camera/ui/FilmStripView$DataAdapter;

    invoke-interface {v5}, Lcom/android/camera/ui/FilmStripView$DataAdapter;->getTotalNumber()I

    move-result v5

    sub-int/2addr v5, v4

    if-ne v2, v5, :cond_12

    iget v2, p0, Lcom/android/camera/ui/FilmStripView;->mCenterX:I

    .line 1608
    invoke-virtual {v0}, Lcom/android/camera/ui/FilmStripView$ViewItem;->getCenterX()I

    move-result v5

    if-le v2, v5, :cond_12

    .line 1609
    invoke-virtual {v0}, Lcom/android/camera/ui/FilmStripView$ViewItem;->getCenterX()I

    move-result v2

    iget v5, p0, Lcom/android/camera/ui/FilmStripView;->mCenterX:I

    sub-int/2addr v2, v5

    .line 1610
    invoke-virtual {v0}, Lcom/android/camera/ui/FilmStripView$ViewItem;->getCenterX()I

    move-result v0

    iput v0, p0, Lcom/android/camera/ui/FilmStripView;->mCenterX:I

    move v0, v1

    :goto_5
    if-ge v0, v3, :cond_12

    .line 1612
    iget-object v5, p0, Lcom/android/camera/ui/FilmStripView;->mViewItem:[Lcom/android/camera/ui/FilmStripView$ViewItem;

    aget-object v5, v5, v0

    if-eqz v5, :cond_d

    int-to-float v7, v2

    .line 1613
    iget v8, p0, Lcom/android/camera/ui/FilmStripView;->mScale:F

    invoke-virtual {v5, v7, v8}, Lcom/android/camera/ui/FilmStripView$ViewItem;->translateXBy(FF)V

    :cond_d
    add-int/lit8 v0, v0, 0x1

    goto :goto_5

    .line 1619
    :cond_e
    iget v5, p0, Lcom/android/camera/ui/FilmStripView;->mCenterX:I

    sub-int/2addr v5, v2

    iput v5, p0, Lcom/android/camera/ui/FilmStripView;->mCenterX:I

    move v5, v0

    :goto_6
    if-lez v5, :cond_f

    .line 1622
    iget-object v7, p0, Lcom/android/camera/ui/FilmStripView;->mViewItem:[Lcom/android/camera/ui/FilmStripView$ViewItem;

    add-int/lit8 v8, v5, -0x1

    aget-object v8, v7, v8

    aput-object v8, v7, v5

    add-int/lit8 v5, v5, -0x1

    goto :goto_6

    .line 1628
    :cond_f
    iget-object v5, p0, Lcom/android/camera/ui/FilmStripView;->mViewItem:[Lcom/android/camera/ui/FilmStripView$ViewItem;

    aget-object v7, v5, v4

    if-eqz v7, :cond_10

    .line 1629
    invoke-virtual {v7}, Lcom/android/camera/ui/FilmStripView$ViewItem;->getId()I

    move-result v7

    sub-int/2addr v7, v4

    invoke-direct {p0, v7}, Lcom/android/camera/ui/FilmStripView;->buildItemFromData(I)Lcom/android/camera/ui/FilmStripView$ViewItem;

    move-result-object v7

    aput-object v7, v5, v1

    :cond_10
    :goto_7
    if-ltz v0, :cond_12

    .line 1634
    iget-object v5, p0, Lcom/android/camera/ui/FilmStripView;->mViewItem:[Lcom/android/camera/ui/FilmStripView$ViewItem;

    aget-object v5, v5, v0

    if-eqz v5, :cond_11

    neg-int v7, v2

    int-to-float v7, v7

    .line 1635
    iget v8, p0, Lcom/android/camera/ui/FilmStripView;->mScale:F

    invoke-virtual {v5, v7, v8}, Lcom/android/camera/ui/FilmStripView$ViewItem;->setTranslationX(FF)V

    :cond_11
    add-int/lit8 v0, v0, -0x1

    goto :goto_7

    :cond_12
    :goto_8
    const/4 v0, 0x0

    if-ge v1, v3, :cond_14

    .line 1642
    iget-object v2, p0, Lcom/android/camera/ui/FilmStripView;->mViewItem:[Lcom/android/camera/ui/FilmStripView$ViewItem;

    aget-object v2, v2, v1

    if-eqz v2, :cond_13

    iget v5, p0, Lcom/android/camera/ui/FilmStripView;->mScale:F

    .line 1643
    invoke-virtual {v2, v5}, Lcom/android/camera/ui/FilmStripView$ViewItem;->getScaledTranslationX(F)F

    move-result v2

    cmpl-float v0, v2, v0

    if-eqz v0, :cond_13

    .line 1644
    iget-object v0, p0, Lcom/android/camera/ui/FilmStripView;->mViewItem:[Lcom/android/camera/ui/FilmStripView$ViewItem;

    aget-object v0, v0, v1

    invoke-direct {p0, v0}, Lcom/android/camera/ui/FilmStripView;->slideViewBack(Lcom/android/camera/ui/FilmStripView$ViewItem;)V

    :cond_13
    add-int/lit8 v1, v1, 0x1

    goto :goto_8

    .line 1648
    :cond_14
    iget-object v1, p0, Lcom/android/camera/ui/FilmStripView;->mViewItem:[Lcom/android/camera/ui/FilmStripView$ViewItem;

    aget-object v1, v1, v6

    if-eqz v1, :cond_15

    iget v2, p0, Lcom/android/camera/ui/FilmStripView;->mCenterX:I

    invoke-virtual {v1}, Lcom/android/camera/ui/FilmStripView$ViewItem;->getCenterX()I

    move-result v1

    if-ne v2, v1, :cond_15

    .line 1649
    invoke-direct {p0}, Lcom/android/camera/ui/FilmStripView;->getCurrentViewType()I

    move-result v1

    if-ne v1, v4, :cond_15

    .line 1651
    iget-object v1, p0, Lcom/android/camera/ui/FilmStripView;->mController:Lcom/android/camera/ui/FilmStripView$MyController;

    invoke-virtual {v1}, Lcom/android/camera/ui/FilmStripView$MyController;->goToFullScreen()V

    .line 1654
    :cond_15
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getHeight()I

    move-result v1

    div-int/lit8 v1, v1, 0x8

    .line 1655
    invoke-virtual {p1}, Landroid/view/View;->getTranslationY()F

    move-result v2

    cmpg-float v2, v2, v0

    if-gez v2, :cond_16

    neg-int v1, v1

    .line 1658
    :cond_16
    invoke-virtual {p1}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v2

    .line 1659
    invoke-virtual {v2, v0}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    int-to-float v1, v1

    .line 1660
    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->translationYBy(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    iget-object v1, p0, Lcom/android/camera/ui/FilmStripView;->mViewAnimInterpolator:Landroid/animation/TimeInterpolator;

    .line 1661
    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const-wide/16 v1, 0x190

    .line 1662
    invoke-virtual {v0, v1, v2}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    new-instance v1, Lcom/android/camera/ui/FilmStripView$3;

    invoke-direct {v1, p0, p2, p1}, Lcom/android/camera/ui/FilmStripView$3;-><init>(Lcom/android/camera/ui/FilmStripView;Lcom/android/camera/ui/FilmStripView$ImageData;Landroid/view/View;)V

    .line 1663
    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->setListener(Landroid/animation/Animator$AnimatorListener;)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    .line 1684
    invoke-virtual {p1}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 1685
    invoke-direct {p0}, Lcom/android/camera/ui/FilmStripView;->adjustChildZOrder()V

    .line 1686
    invoke-virtual {p0}, Landroid/view/ViewGroup;->invalidate()V

    return-void
.end method

.method private buildItemFromData(I)Lcom/android/camera/ui/FilmStripView$ViewItem;
    .locals 3

    .line 932
    iget-object v0, p0, Lcom/android/camera/ui/FilmStripView;->mDataAdapter:Lcom/android/camera/ui/FilmStripView$DataAdapter;

    invoke-interface {v0, p1}, Lcom/android/camera/ui/FilmStripView$DataAdapter;->getImageData(I)Lcom/android/camera/ui/FilmStripView$ImageData;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return-object v1

    .line 936
    :cond_0
    invoke-interface {v0}, Lcom/android/camera/ui/FilmStripView$ImageData;->prepare()V

    .line 937
    iget-object v0, p0, Lcom/android/camera/ui/FilmStripView;->mDataAdapter:Lcom/android/camera/ui/FilmStripView$DataAdapter;

    iget-object v2, p0, Lcom/android/camera/ui/FilmStripView;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-interface {v0, v2, p1}, Lcom/android/camera/ui/FilmStripView$DataAdapter;->getView(Landroid/app/Activity;I)Landroid/view/View;

    move-result-object v0

    if-nez v0, :cond_1

    return-object v1

    .line 941
    :cond_1
    new-instance v1, Lcom/android/camera/ui/FilmStripView$ViewItem;

    iget-object v2, p0, Lcom/android/camera/ui/FilmStripView;->mViewItemUpdateListener:Landroid/animation/ValueAnimator$AnimatorUpdateListener;

    invoke-direct {v1, p1, v0, v2}, Lcom/android/camera/ui/FilmStripView$ViewItem;-><init>(ILandroid/view/View;Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 942
    invoke-virtual {v1}, Lcom/android/camera/ui/FilmStripView$ViewItem;->getView()Landroid/view/View;

    move-result-object p1

    .line 943
    iget-object v0, p0, Lcom/android/camera/ui/FilmStripView;->mCameraView:Landroid/view/View;

    if-eq p1, v0, :cond_2

    invoke-direct {p0}, Lcom/android/camera/ui/FilmStripView;->isChildViewIsNull()Z

    move-result v0

    if-nez v0, :cond_2

    .line 944
    invoke-virtual {v1}, Lcom/android/camera/ui/FilmStripView$ViewItem;->getView()Landroid/view/View;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    goto :goto_0

    :cond_2
    const/4 p0, 0x0

    .line 946
    invoke-virtual {p1, p0}, Landroid/view/View;->setVisibility(I)V

    const/high16 p0, 0x3f800000    # 1.0f

    .line 947
    invoke-virtual {p1, p0}, Landroid/view/View;->setAlpha(F)V

    const/4 p0, 0x0

    .line 948
    invoke-virtual {p1, p0}, Landroid/view/View;->setTranslationX(F)V

    .line 949
    invoke-virtual {p1, p0}, Landroid/view/View;->setTranslationY(F)V

    :goto_0
    return-object v1
.end method

.method private calculateChildDimension(IIIII)[I
    .locals 4

    const/16 p0, 0x5a

    if-eq p3, p0, :cond_0

    const/16 p0, 0x10e

    if-ne p3, p0, :cond_1

    :cond_0
    move v3, p2

    move p2, p1

    move p1, v3

    :cond_1
    const/4 p0, -0x2

    if-eq p1, p0, :cond_2

    if-ne p2, p0, :cond_3

    :cond_2
    move p1, p4

    move p2, p5

    .line 825
    :cond_3
    filled-new-array {p4, p5}, [I

    move-result-object p0

    const/4 p3, 0x1

    .line 827
    aget p4, p0, p3

    mul-int p5, p1, p4

    const/4 v0, 0x0

    aget v1, p0, v0

    mul-int v2, v1, p2

    if-le p5, v2, :cond_4

    mul-int/2addr p2, v1

    .line 828
    div-int/2addr p2, p1

    aput p2, p0, p3

    goto :goto_0

    :cond_4
    mul-int/2addr p1, p4

    .line 830
    div-int/2addr p1, p2

    aput p1, p0, v0

    :goto_0
    return-object p0
.end method

.method private canSwitchCamera(FFFF)Z
    .locals 2

    .line 3170
    iget-object v0, p0, Lcom/android/camera/ui/FilmStripView;->mActivity:Lcom/android/camera/CameraActivity;

    const/high16 v1, 0x42ba0000    # 93.0f

    invoke-static {v0, v1}, Lcom/android/camera/util/CameraUtil;->dip2px(Landroid/content/Context;F)I

    move-result v0

    int-to-float v0, v0

    cmpl-float p1, p1, v0

    const/4 v0, 0x0

    if-gtz p1, :cond_1

    iget-object p1, p0, Lcom/android/camera/ui/FilmStripView;->mActivity:Lcom/android/camera/CameraActivity;

    const/high16 v1, 0x42c40000    # 98.0f

    invoke-static {p1, v1}, Lcom/android/camera/util/CameraUtil;->dip2px(Landroid/content/Context;F)I

    move-result p1

    int-to-float p1, p1

    cmpl-float p1, p2, p1

    if-gtz p1, :cond_1

    iget-object p1, p0, Lcom/android/camera/ui/FilmStripView;->mActivity:Lcom/android/camera/CameraActivity;

    const/high16 v1, 0x42480000    # 50.0f

    .line 3171
    invoke-static {p1, v1}, Lcom/android/camera/util/CameraUtil;->dip2px(Landroid/content/Context;F)I

    move-result p1

    int-to-float p1, p1

    cmpg-float p1, p2, p1

    if-ltz p1, :cond_1

    .line 3172
    invoke-static {p4}, Ljava/lang/Math;->abs(F)F

    move-result p1

    invoke-static {p3}, Ljava/lang/Math;->abs(F)F

    move-result p2

    cmpg-float p1, p1, p2

    if-ltz p1, :cond_1

    iget-object p1, p0, Lcom/android/camera/ui/FilmStripView;->mActivity:Lcom/android/camera/CameraActivity;

    const/high16 p2, 0x43340000    # 180.0f

    .line 3173
    invoke-static {p1, p2}, Lcom/android/camera/util/CameraUtil;->dip2px(Landroid/content/Context;F)I

    move-result p1

    neg-int p1, p1

    int-to-float p1, p1

    cmpg-float p1, p4, p1

    if-gez p1, :cond_0

    goto :goto_0

    .line 3175
    :cond_0
    iget-boolean p1, p0, Lcom/android/camera/ui/FilmStripView;->mCanSwitchCamera:Z

    if-eqz p1, :cond_1

    .line 3176
    iput-boolean v0, p0, Lcom/android/camera/ui/FilmStripView;->mCanSwitchCamera:Z

    const/4 p0, 0x1

    return p0

    :cond_1
    :goto_0
    return v0
.end method

.method private checkCurrentDataCentered(I)V
    .locals 1

    .line 1064
    iget-object v0, p0, Lcom/android/camera/ui/FilmStripView;->mListener:Lcom/android/camera/ui/FilmStripView$Listener;

    if-eqz v0, :cond_1

    .line 1065
    invoke-direct {p0, p1}, Lcom/android/camera/ui/FilmStripView;->isDataAtCenter(I)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1066
    iget-object p0, p0, Lcom/android/camera/ui/FilmStripView;->mListener:Lcom/android/camera/ui/FilmStripView$Listener;

    invoke-interface {p0, p1}, Lcom/android/camera/ui/FilmStripView$Listener;->onCurrentDataCentered(I)V

    goto :goto_0

    .line 1068
    :cond_0
    iget-object p0, p0, Lcom/android/camera/ui/FilmStripView;->mListener:Lcom/android/camera/ui/FilmStripView$Listener;

    invoke-interface {p0, p1}, Lcom/android/camera/ui/FilmStripView$Listener;->onCurrentDataOffCentered(I)V

    :cond_1
    :goto_0
    return-void
.end method

.method private checkForRemoval(Lcom/android/camera/ui/FilmStripView$ImageData;Landroid/view/View;)V
    .locals 2

    .line 1523
    invoke-interface {p1}, Lcom/android/camera/ui/FilmStripView$ImageData;->getViewType()I

    move-result v0

    const/4 v1, 0x1

    if-eq v0, v1, :cond_0

    .line 1524
    invoke-virtual {p0, p2}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    .line 1525
    invoke-interface {p1}, Lcom/android/camera/ui/FilmStripView$ImageData;->recycle()V

    goto :goto_0

    :cond_0
    const/4 p1, 0x4

    .line 1527
    invoke-virtual {p2, p1}, Landroid/view/View;->setVisibility(I)V

    .line 1528
    iget-object p1, p0, Lcom/android/camera/ui/FilmStripView;->mCameraView:Landroid/view/View;

    if-eqz p1, :cond_1

    if-eq p1, p2, :cond_1

    .line 1529
    invoke-virtual {p0, p1}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    .line 1531
    :cond_1
    iput-object p2, p0, Lcom/android/camera/ui/FilmStripView;->mCameraView:Landroid/view/View;

    :goto_0
    return-void
.end method

.method private clampCenterX()Z
    .locals 5

    .line 1030
    iget-object v0, p0, Lcom/android/camera/ui/FilmStripView;->mViewItem:[Lcom/android/camera/ui/FilmStripView$ViewItem;

    const/4 v1, 0x2

    aget-object v0, v0, v1

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 1036
    :cond_0
    invoke-virtual {v0}, Lcom/android/camera/ui/FilmStripView$ViewItem;->getId()I

    move-result v2

    const/4 v3, 0x1

    if-nez v2, :cond_2

    iget v2, p0, Lcom/android/camera/ui/FilmStripView;->mCenterX:I

    invoke-virtual {v0}, Lcom/android/camera/ui/FilmStripView$ViewItem;->getCenterX()I

    move-result v4

    if-lt v2, v4, :cond_1

    iget-boolean v2, p0, Lcom/android/camera/ui/FilmStripView;->initialClampX:Z

    if-eqz v2, :cond_2

    :cond_1
    iget v2, p0, Lcom/android/camera/ui/FilmStripView;->mDataIdOnUserScrolling:I

    if-gt v2, v3, :cond_2

    :goto_0
    move v1, v3

    goto :goto_1

    .line 1040
    :cond_2
    invoke-virtual {v0}, Lcom/android/camera/ui/FilmStripView$ViewItem;->getId()I

    move-result v2

    if-ne v2, v3, :cond_3

    iget v2, p0, Lcom/android/camera/ui/FilmStripView;->mCenterX:I

    invoke-virtual {v0}, Lcom/android/camera/ui/FilmStripView$ViewItem;->getCenterX()I

    move-result v4

    if-ge v2, v4, :cond_3

    iget v2, p0, Lcom/android/camera/ui/FilmStripView;->mDataIdOnUserScrolling:I

    if-le v2, v3, :cond_3

    iget-object v2, p0, Lcom/android/camera/ui/FilmStripView;->mController:Lcom/android/camera/ui/FilmStripView$MyController;

    .line 1041
    invoke-virtual {v2}, Lcom/android/camera/ui/FilmStripView$MyController;->isScrolling()Z

    move-result v2

    if-eqz v2, :cond_3

    goto :goto_0

    .line 1043
    :cond_3
    :goto_1
    invoke-virtual {v0}, Lcom/android/camera/ui/FilmStripView$ViewItem;->getId()I

    move-result v2

    iget-object v4, p0, Lcom/android/camera/ui/FilmStripView;->mDataAdapter:Lcom/android/camera/ui/FilmStripView$DataAdapter;

    invoke-interface {v4}, Lcom/android/camera/ui/FilmStripView$DataAdapter;->getTotalNumber()I

    move-result v4

    sub-int/2addr v4, v3

    if-ne v2, v4, :cond_4

    iget v2, p0, Lcom/android/camera/ui/FilmStripView;->mCenterX:I

    .line 1044
    invoke-virtual {v0}, Lcom/android/camera/ui/FilmStripView$ViewItem;->getCenterX()I

    move-result v4

    if-le v2, v4, :cond_4

    goto :goto_2

    :cond_4
    move v3, v1

    :goto_2
    if-eqz v3, :cond_5

    .line 1050
    invoke-virtual {v0}, Lcom/android/camera/ui/FilmStripView$ViewItem;->getCenterX()I

    move-result v0

    iput v0, p0, Lcom/android/camera/ui/FilmStripView;->mCenterX:I

    :cond_5
    return v3
.end method

.method private demoteData(II)V
    .locals 0

    .line 2176
    iget-object p0, p0, Lcom/android/camera/ui/FilmStripView;->mListener:Lcom/android/camera/ui/FilmStripView$Listener;

    if-eqz p0, :cond_0

    .line 2177
    invoke-interface {p0, p2}, Lcom/android/camera/ui/FilmStripView$Listener;->onDataDemoted(I)V

    :cond_0
    return-void
.end method

.method private fadeAndScaleRightViewItem(I)V
    .locals 5

    const/4 v0, 0x1

    const-string v1, "CAM_FilmStripView"

    if-lt p1, v0, :cond_5

    const/4 v0, 0x5

    if-le p1, v0, :cond_0

    goto :goto_1

    .line 1277
    :cond_0
    iget-object v0, p0, Lcom/android/camera/ui/FilmStripView;->mViewItem:[Lcom/android/camera/ui/FilmStripView$ViewItem;

    aget-object v2, v0, p1

    add-int/lit8 v3, p1, -0x1

    .line 1278
    aget-object v0, v0, v3

    if-eqz v2, :cond_4

    if-nez v0, :cond_1

    goto :goto_0

    .line 1285
    :cond_1
    invoke-virtual {v2}, Lcom/android/camera/ui/FilmStripView$ViewItem;->getView()Landroid/view/View;

    move-result-object v1

    const/4 v3, 0x3

    const/4 v4, 0x4

    if-le p1, v3, :cond_2

    .line 1288
    invoke-virtual {v1, v4}, Landroid/view/View;->setVisibility(I)V

    return-void

    .line 1291
    :cond_2
    invoke-virtual {v0}, Lcom/android/camera/ui/FilmStripView$ViewItem;->getCenterX()I

    move-result p1

    .line 1292
    iget v0, p0, Lcom/android/camera/ui/FilmStripView;->mCenterX:I

    if-gt v0, p1, :cond_3

    .line 1295
    invoke-virtual {v1, v4}, Landroid/view/View;->setVisibility(I)V

    return-void

    .line 1298
    :cond_3
    invoke-virtual {v2}, Lcom/android/camera/ui/FilmStripView$ViewItem;->getCenterX()I

    move-result v0

    .line 1299
    iget v3, p0, Lcom/android/camera/ui/FilmStripView;->mCenterX:I

    int-to-float v3, v3

    int-to-float v4, p1

    sub-float/2addr v3, v4

    sub-int p1, v0, p1

    int-to-float p1, p1

    div-float/2addr v3, p1

    .line 1301
    iget-object p0, p0, Lcom/android/camera/ui/FilmStripView;->mDrawArea:Landroid/graphics/Rect;

    const/high16 p1, 0x3f000000    # 0.5f

    mul-float v4, v3, p1

    add-float/2addr v4, p1

    invoke-virtual {v2, p0, v0, v4}, Lcom/android/camera/ui/FilmStripView$ViewItem;->layoutIn(Landroid/graphics/Rect;IF)V

    .line 1303
    invoke-virtual {v1, v3}, Landroid/view/View;->setAlpha(F)V

    const/4 p0, 0x0

    .line 1304
    invoke-virtual {v1, p0}, Landroid/view/View;->setTranslationX(F)V

    const/4 p0, 0x0

    .line 1305
    invoke-virtual {v1, p0}, Landroid/view/View;->setVisibility(I)V

    return-void

    .line 1280
    :cond_4
    :goto_0
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Invalid view item (curr or prev == null). curr = "

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_5
    :goto_1
    const-string p0, "currItem id out of bound."

    .line 1273
    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method private findItemByDataID(I)I
    .locals 2

    const/4 v0, 0x0

    :goto_0
    const/4 v1, 0x5

    if-ge v0, v1, :cond_1

    .line 1692
    iget-object v1, p0, Lcom/android/camera/ui/FilmStripView;->mViewItem:[Lcom/android/camera/ui/FilmStripView$ViewItem;

    aget-object v1, v1, v0

    if-eqz v1, :cond_0

    .line 1693
    invoke-virtual {v1}, Lcom/android/camera/ui/FilmStripView$ViewItem;->getId()I

    move-result v1

    if-ne v1, p1, :cond_0

    return v0

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    const/4 p0, -0x1

    return p0
.end method

.method private findTheNearestView(I)I
    .locals 6

    const/4 v0, 0x0

    :goto_0
    const/4 v1, -0x1

    const/4 v2, 0x5

    if-ge v0, v2, :cond_1

    .line 905
    iget-object v3, p0, Lcom/android/camera/ui/FilmStripView;->mViewItem:[Lcom/android/camera/ui/FilmStripView$ViewItem;

    aget-object v3, v3, v0

    if-eqz v3, :cond_0

    .line 906
    invoke-virtual {v3}, Lcom/android/camera/ui/FilmStripView$ViewItem;->getLeftPosition()I

    move-result v3

    if-ne v3, v1, :cond_1

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    if-ne v0, v2, :cond_2

    return v1

    .line 914
    :cond_2
    iget-object v3, p0, Lcom/android/camera/ui/FilmStripView;->mViewItem:[Lcom/android/camera/ui/FilmStripView$ViewItem;

    aget-object v3, v3, v0

    invoke-virtual {v3}, Lcom/android/camera/ui/FilmStripView$ViewItem;->getCenterX()I

    move-result v3

    sub-int v3, p1, v3

    invoke-static {v3}, Ljava/lang/Math;->abs(I)I

    move-result v3

    add-int/lit8 v4, v0, 0x1

    :goto_1
    if-ge v4, v2, :cond_5

    .line 916
    iget-object v5, p0, Lcom/android/camera/ui/FilmStripView;->mViewItem:[Lcom/android/camera/ui/FilmStripView$ViewItem;

    aget-object v5, v5, v4

    if-eqz v5, :cond_5

    .line 918
    invoke-virtual {v5}, Lcom/android/camera/ui/FilmStripView$ViewItem;->getLeftPosition()I

    move-result v5

    if-ne v5, v1, :cond_3

    goto :goto_2

    .line 921
    :cond_3
    iget-object v5, p0, Lcom/android/camera/ui/FilmStripView;->mViewItem:[Lcom/android/camera/ui/FilmStripView$ViewItem;

    aget-object v5, v5, v4

    invoke-virtual {v5}, Lcom/android/camera/ui/FilmStripView$ViewItem;->getCenterX()I

    move-result v5

    sub-int v5, p1, v5

    .line 922
    invoke-static {v5}, Ljava/lang/Math;->abs(I)I

    move-result v5

    if-ge v5, v3, :cond_4

    move v0, v4

    move v3, v5

    :cond_4
    :goto_2
    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    :cond_5
    return v0
.end method

.method private generateIdList(Lcom/android/camera/ui/FilmStripView$ImageData;)V
    .locals 2

    .line 1710
    invoke-interface {p1}, Lcom/android/camera/ui/FilmStripView$ImageData;->getContentUri()Landroid/net/Uri;

    move-result-object p1

    .line 1711
    invoke-static {p1}, Landroid/content/ContentUris;->parseId(Landroid/net/Uri;)J

    move-result-wide v0

    .line 1712
    iget-object p0, p0, Lcom/android/camera/ui/FilmStripView;->dataIdList:Ljava/util/List;

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    invoke-interface {p0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method private getCurrentViewType()I
    .locals 2

    .line 800
    iget-object v0, p0, Lcom/android/camera/ui/FilmStripView;->mViewItem:[Lcom/android/camera/ui/FilmStripView$ViewItem;

    const/4 v1, 0x2

    aget-object v0, v0, v1

    if-nez v0, :cond_0

    const/4 p0, 0x0

    return p0

    .line 804
    :cond_0
    iget-object p0, p0, Lcom/android/camera/ui/FilmStripView;->mDataAdapter:Lcom/android/camera/ui/FilmStripView$DataAdapter;

    invoke-virtual {v0}, Lcom/android/camera/ui/FilmStripView$ViewItem;->getId()I

    move-result v0

    invoke-interface {p0, v0}, Lcom/android/camera/ui/FilmStripView$DataAdapter;->getImageData(I)Lcom/android/camera/ui/FilmStripView$ImageData;

    move-result-object p0

    invoke-interface {p0}, Lcom/android/camera/ui/FilmStripView$ImageData;->getViewType()I

    move-result p0

    return p0
.end method

.method private hideZoomView()V
    .locals 1

    .line 1514
    iget-object v0, p0, Lcom/android/camera/ui/FilmStripView;->mController:Lcom/android/camera/ui/FilmStripView$MyController;

    invoke-virtual {v0}, Lcom/android/camera/ui/FilmStripView$MyController;->isZoomStarted()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1515
    iget-object v0, p0, Lcom/android/camera/ui/FilmStripView;->mController:Lcom/android/camera/ui/FilmStripView$MyController;

    invoke-static {v0}, Lcom/android/camera/ui/FilmStripView$MyController;->access$400(Lcom/android/camera/ui/FilmStripView$MyController;)V

    .line 1516
    iget-object p0, p0, Lcom/android/camera/ui/FilmStripView;->mZoomView:Lcom/android/camera/ui/ZoomView;

    const/16 v0, 0x8

    invoke-virtual {p0, v0}, Landroid/widget/ImageView;->setVisibility(I)V

    :cond_0
    return-void
.end method

.method private init(Lcom/android/camera/CameraActivity;)V
    .locals 4

    .line 718
    new-instance v0, Landroid/os/Handler;

    invoke-direct {v0}, Landroid/os/Handler;-><init>()V

    iput-object v0, p0, Lcom/android/camera/ui/FilmStripView;->mHandler:Landroid/os/Handler;

    const/4 v0, 0x0

    .line 719
    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->setWillNotDraw(Z)V

    .line 720
    iput-object p1, p0, Lcom/android/camera/ui/FilmStripView;->mActivity:Lcom/android/camera/CameraActivity;

    const/high16 v1, 0x3f800000    # 1.0f

    .line 721
    iput v1, p0, Lcom/android/camera/ui/FilmStripView;->mScale:F

    .line 722
    iput v0, p0, Lcom/android/camera/ui/FilmStripView;->mDataIdOnUserScrolling:I

    .line 723
    new-instance v0, Lcom/android/camera/ui/FilmStripView$MyController;

    invoke-direct {v0, p0, p1}, Lcom/android/camera/ui/FilmStripView$MyController;-><init>(Lcom/android/camera/ui/FilmStripView;Landroid/content/Context;)V

    iput-object v0, p0, Lcom/android/camera/ui/FilmStripView;->mController:Lcom/android/camera/ui/FilmStripView$MyController;

    .line 724
    new-instance v0, Landroid/view/animation/DecelerateInterpolator;

    invoke-direct {v0}, Landroid/view/animation/DecelerateInterpolator;-><init>()V

    iput-object v0, p0, Lcom/android/camera/ui/FilmStripView;->mViewAnimInterpolator:Landroid/animation/TimeInterpolator;

    .line 725
    new-instance v0, Lcom/android/camera/ui/ZoomView;

    invoke-direct {v0, p1}, Lcom/android/camera/ui/ZoomView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/android/camera/ui/FilmStripView;->mZoomView:Lcom/android/camera/ui/ZoomView;

    const/16 v2, 0x8

    .line 726
    invoke-virtual {v0, v2}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 727
    iget-object v0, p0, Lcom/android/camera/ui/FilmStripView;->mZoomView:Lcom/android/camera/ui/ZoomView;

    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 729
    new-instance v0, Lcom/android/camera/ui/FilmStripGestureRecognizer;

    new-instance v2, Lcom/android/camera/ui/FilmStripView$MyGestureReceiver;

    const/4 v3, 0x0

    invoke-direct {v2, p0, v3}, Lcom/android/camera/ui/FilmStripView$MyGestureReceiver;-><init>(Lcom/android/camera/ui/FilmStripView;Lcom/android/camera/ui/FilmStripView$1;)V

    invoke-direct {v0, p1, v2}, Lcom/android/camera/ui/FilmStripGestureRecognizer;-><init>(Landroid/content/Context;Lcom/android/camera/ui/FilmStripGestureRecognizer$Listener;)V

    iput-object v0, p0, Lcom/android/camera/ui/FilmStripView;->mGestureRecognizer:Lcom/android/camera/ui/FilmStripGestureRecognizer;

    .line 731
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const v0, 0x7f0703d1

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getDimension(I)F

    move-result p1

    float-to-int p1, p1

    iput p1, p0, Lcom/android/camera/ui/FilmStripView;->mSlop:I

    .line 732
    new-instance p1, Lcom/android/camera/ui/FilmStripView$1;

    invoke-direct {p1, p0}, Lcom/android/camera/ui/FilmStripView$1;-><init>(Lcom/android/camera/ui/FilmStripView;)V

    iput-object p1, p0, Lcom/android/camera/ui/FilmStripView;->mViewItemUpdateListener:Landroid/animation/ValueAnimator$AnimatorUpdateListener;

    .line 738
    new-instance p1, Landroid/util/DisplayMetrics;

    invoke-direct {p1}, Landroid/util/DisplayMetrics;-><init>()V

    .line 739
    iget-object v0, p0, Lcom/android/camera/ui/FilmStripView;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Landroid/app/Activity;->getWindowManager()Landroid/view/WindowManager;

    move-result-object v0

    invoke-interface {v0}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/view/Display;->getMetrics(Landroid/util/DisplayMetrics;)V

    .line 744
    iget p1, p1, Landroid/util/DisplayMetrics;->densityDpi:I

    int-to-float p1, p1

    const/high16 v0, 0x43200000    # 160.0f

    div-float/2addr p1, v0

    iput p1, p0, Lcom/android/camera/ui/FilmStripView;->mOverScaleFactor:F

    cmpg-float p1, p1, v1

    if-gez p1, :cond_0

    .line 746
    iput v1, p0, Lcom/android/camera/ui/FilmStripView;->mOverScaleFactor:F

    :cond_0
    return-void
.end method

.method private isChildViewIsNull()Z
    .locals 4

    .line 3219
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    const/4 v1, 0x1

    if-gez v0, :cond_0

    return v1

    :cond_0
    const/4 v0, 0x0

    move v2, v0

    .line 3222
    :goto_0
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v3

    if-ge v0, v3, :cond_2

    .line 3223
    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    if-nez v3, :cond_1

    move v2, v1

    :cond_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_2
    return v2
.end method

.method private isDataAtCenter(I)Z
    .locals 3

    .line 789
    iget-object v0, p0, Lcom/android/camera/ui/FilmStripView;->mViewItem:[Lcom/android/camera/ui/FilmStripView$ViewItem;

    const/4 v1, 0x2

    aget-object v0, v0, v1

    const/4 v2, 0x0

    if-nez v0, :cond_0

    return v2

    .line 792
    :cond_0
    invoke-virtual {v0}, Lcom/android/camera/ui/FilmStripView$ViewItem;->getId()I

    move-result v0

    if-ne v0, p1, :cond_1

    iget-object p1, p0, Lcom/android/camera/ui/FilmStripView;->mViewItem:[Lcom/android/camera/ui/FilmStripView$ViewItem;

    aget-object p1, p1, v1

    .line 793
    invoke-virtual {p1}, Lcom/android/camera/ui/FilmStripView$ViewItem;->getCenterX()I

    move-result p1

    iget p0, p0, Lcom/android/camera/ui/FilmStripView;->mCenterX:I

    if-ne p1, p0, :cond_1

    const/4 p0, 0x1

    return p0

    :cond_1
    return v2
.end method

.method private isLeftSwipe(III)Z
    .locals 0

    if-gez p2, :cond_0

    .line 1885
    invoke-static {p2}, Ljava/lang/Math;->abs(I)I

    move-result p0

    invoke-static {p3}, Ljava/lang/Math;->abs(I)I

    move-result p1

    mul-int/lit8 p1, p1, 0x4

    if-le p0, p1, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private isRightSwipe(III)Z
    .locals 0

    if-lez p2, :cond_0

    .line 1888
    invoke-static {p2}, Ljava/lang/Math;->abs(I)I

    move-result p0

    invoke-static {p3}, Ljava/lang/Math;->abs(I)I

    move-result p1

    mul-int/lit8 p1, p1, 0x4

    if-le p0, p1, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private layoutViewItems(Z)V
    .locals 13

    .line 1309
    iget-object v0, p0, Lcom/android/camera/ui/FilmStripView;->mViewItem:[Lcom/android/camera/ui/FilmStripView$ViewItem;

    const/4 v1, 0x2

    aget-object v0, v0, v1

    if-eqz v0, :cond_16

    iget-object v0, p0, Lcom/android/camera/ui/FilmStripView;->mDrawArea:Landroid/graphics/Rect;

    .line 1310
    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v0

    if-eqz v0, :cond_16

    iget-object v0, p0, Lcom/android/camera/ui/FilmStripView;->mDrawArea:Landroid/graphics/Rect;

    .line 1311
    invoke-virtual {v0}, Landroid/graphics/Rect;->height()I

    move-result v0

    if-nez v0, :cond_0

    goto/16 :goto_c

    :cond_0
    if-eqz p1, :cond_1

    .line 1318
    iget-object p1, p0, Lcom/android/camera/ui/FilmStripView;->mViewItem:[Lcom/android/camera/ui/FilmStripView$ViewItem;

    aget-object p1, p1, v1

    iget v0, p0, Lcom/android/camera/ui/FilmStripView;->mCenterX:I

    .line 1319
    invoke-virtual {p1}, Lcom/android/camera/ui/FilmStripView$ViewItem;->getView()Landroid/view/View;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/View;->getMeasuredWidth()I

    move-result v2

    div-int/2addr v2, v1

    sub-int/2addr v0, v2

    .line 1318
    invoke-virtual {p1, v0}, Lcom/android/camera/ui/FilmStripView$ViewItem;->setLeftPosition(I)V

    .line 1322
    :cond_1
    iget-object p1, p0, Lcom/android/camera/ui/FilmStripView;->mController:Lcom/android/camera/ui/FilmStripView$MyController;

    invoke-virtual {p1}, Lcom/android/camera/ui/FilmStripView$MyController;->isZoomStarted()Z

    move-result p1

    if-eqz p1, :cond_2

    return-void

    .line 1330
    :cond_2
    iget-object p1, p0, Lcom/android/camera/ui/FilmStripView;->mViewAnimInterpolator:Landroid/animation/TimeInterpolator;

    iget v0, p0, Lcom/android/camera/ui/FilmStripView;->mScale:F

    const/high16 v2, 0x3f000000    # 0.5f

    sub-float/2addr v0, v2

    div-float/2addr v0, v2

    invoke-interface {p1, v0}, Landroid/animation/TimeInterpolator;->getInterpolation(F)F

    move-result p1

    .line 1332
    iget-object v0, p0, Lcom/android/camera/ui/FilmStripView;->mDrawArea:Landroid/graphics/Rect;

    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v0

    iget v2, p0, Lcom/android/camera/ui/FilmStripView;->mViewGap:I

    add-int/2addr v0, v2

    const/4 v2, 0x1

    move v3, v2

    :goto_0
    if-ltz v3, :cond_4

    .line 1338
    iget-object v4, p0, Lcom/android/camera/ui/FilmStripView;->mViewItem:[Lcom/android/camera/ui/FilmStripView$ViewItem;

    aget-object v5, v4, v3

    if-nez v5, :cond_3

    goto :goto_1

    :cond_3
    add-int/lit8 v6, v3, 0x1

    .line 1344
    aget-object v4, v4, v6

    invoke-virtual {v4}, Lcom/android/camera/ui/FilmStripView$ViewItem;->getLeftPosition()I

    move-result v4

    .line 1345
    invoke-virtual {v5}, Lcom/android/camera/ui/FilmStripView$ViewItem;->getView()Landroid/view/View;

    move-result-object v6

    invoke-virtual {v6}, Landroid/view/View;->getMeasuredWidth()I

    move-result v6

    sub-int/2addr v4, v6

    iget v6, p0, Lcom/android/camera/ui/FilmStripView;->mViewGap:I

    sub-int/2addr v4, v6

    .line 1346
    invoke-virtual {v5, v4}, Lcom/android/camera/ui/FilmStripView$ViewItem;->setLeftPosition(I)V

    add-int/lit8 v3, v3, -0x1

    goto :goto_0

    :cond_4
    :goto_1
    const/4 v3, 0x3

    move v4, v3

    :goto_2
    const/4 v5, 0x5

    if-ge v4, v5, :cond_6

    .line 1350
    iget-object v6, p0, Lcom/android/camera/ui/FilmStripView;->mViewItem:[Lcom/android/camera/ui/FilmStripView$ViewItem;

    aget-object v7, v6, v4

    if-nez v7, :cond_5

    goto :goto_3

    :cond_5
    add-int/lit8 v5, v4, -0x1

    .line 1356
    aget-object v5, v6, v5

    .line 1358
    invoke-virtual {v5}, Lcom/android/camera/ui/FilmStripView$ViewItem;->getLeftPosition()I

    move-result v6

    invoke-virtual {v5}, Lcom/android/camera/ui/FilmStripView$ViewItem;->getView()Landroid/view/View;

    move-result-object v5

    invoke-virtual {v5}, Landroid/view/View;->getMeasuredWidth()I

    move-result v5

    add-int/2addr v6, v5

    iget v5, p0, Lcom/android/camera/ui/FilmStripView;->mViewGap:I

    add-int/2addr v6, v5

    .line 1360
    invoke-virtual {v7, v6}, Lcom/android/camera/ui/FilmStripView$ViewItem;->setLeftPosition(I)V

    add-int/lit8 v4, v4, 0x1

    goto :goto_2

    .line 1365
    :cond_6
    :goto_3
    iget-object v4, p0, Lcom/android/camera/ui/FilmStripView;->mViewItem:[Lcom/android/camera/ui/FilmStripView$ViewItem;

    aget-object v4, v4, v1

    .line 1366
    invoke-virtual {v4}, Lcom/android/camera/ui/FilmStripView$ViewItem;->getId()I

    move-result v4

    const/4 v6, 0x0

    if-ne v4, v2, :cond_7

    iget-object v4, p0, Lcom/android/camera/ui/FilmStripView;->mDataAdapter:Lcom/android/camera/ui/FilmStripView$DataAdapter;

    .line 1367
    invoke-interface {v4, v6}, Lcom/android/camera/ui/FilmStripView$DataAdapter;->getImageData(I)Lcom/android/camera/ui/FilmStripView$ImageData;

    move-result-object v4

    invoke-interface {v4}, Lcom/android/camera/ui/FilmStripView$ImageData;->getViewType()I

    move-result v4

    if-ne v4, v2, :cond_7

    move v4, v2

    goto :goto_4

    :cond_7
    move v4, v6

    :goto_4
    const/4 v7, 0x0

    const/high16 v8, 0x3f800000    # 1.0f

    if-eqz v4, :cond_8

    .line 1375
    iget-object v4, p0, Lcom/android/camera/ui/FilmStripView;->mViewItem:[Lcom/android/camera/ui/FilmStripView$ViewItem;

    aget-object v4, v4, v1

    .line 1376
    iget-object v9, p0, Lcom/android/camera/ui/FilmStripView;->mDrawArea:Landroid/graphics/Rect;

    iget v10, p0, Lcom/android/camera/ui/FilmStripView;->mCenterX:I

    iget v11, p0, Lcom/android/camera/ui/FilmStripView;->mScale:F

    invoke-virtual {v4, v9, v10, v11}, Lcom/android/camera/ui/FilmStripView$ViewItem;->layoutIn(Landroid/graphics/Rect;IF)V

    .line 1377
    iget v9, p0, Lcom/android/camera/ui/FilmStripView;->mScale:F

    invoke-virtual {v4, v7, v9}, Lcom/android/camera/ui/FilmStripView$ViewItem;->setTranslationX(FF)V

    .line 1378
    invoke-virtual {v4}, Lcom/android/camera/ui/FilmStripView$ViewItem;->getView()Landroid/view/View;

    move-result-object v4

    invoke-virtual {v4, v8}, Landroid/view/View;->setAlpha(F)V

    goto/16 :goto_5

    :cond_8
    cmpl-float v4, p1, v8

    if-nez v4, :cond_b

    .line 1380
    iget-object v4, p0, Lcom/android/camera/ui/FilmStripView;->mViewItem:[Lcom/android/camera/ui/FilmStripView$ViewItem;

    aget-object v4, v4, v1

    .line 1381
    invoke-virtual {v4}, Lcom/android/camera/ui/FilmStripView$ViewItem;->getCenterX()I

    move-result v9

    .line 1382
    iget v10, p0, Lcom/android/camera/ui/FilmStripView;->mCenterX:I

    if-ge v10, v9, :cond_9

    .line 1385
    invoke-direct {p0, v1}, Lcom/android/camera/ui/FilmStripView;->fadeAndScaleRightViewItem(I)V

    goto :goto_5

    :cond_9
    if-le v10, v9, :cond_a

    .line 1389
    invoke-direct {p0, v1, v0, p1}, Lcom/android/camera/ui/FilmStripView;->translateLeftViewItem(IIF)V

    goto :goto_5

    .line 1391
    :cond_a
    iget-object v9, p0, Lcom/android/camera/ui/FilmStripView;->mDrawArea:Landroid/graphics/Rect;

    iget v11, p0, Lcom/android/camera/ui/FilmStripView;->mScale:F

    invoke-virtual {v4, v9, v10, v11}, Lcom/android/camera/ui/FilmStripView$ViewItem;->layoutIn(Landroid/graphics/Rect;IF)V

    .line 1392
    iget v9, p0, Lcom/android/camera/ui/FilmStripView;->mScale:F

    invoke-virtual {v4, v7, v9}, Lcom/android/camera/ui/FilmStripView$ViewItem;->setTranslationX(FF)V

    .line 1393
    invoke-virtual {v4}, Lcom/android/camera/ui/FilmStripView$ViewItem;->getView()Landroid/view/View;

    move-result-object v4

    invoke-virtual {v4, v8}, Landroid/view/View;->setAlpha(F)V

    goto :goto_5

    .line 1396
    :cond_b
    iget-object v4, p0, Lcom/android/camera/ui/FilmStripView;->mViewItem:[Lcom/android/camera/ui/FilmStripView$ViewItem;

    aget-object v4, v4, v1

    .line 1399
    iget v9, p0, Lcom/android/camera/ui/FilmStripView;->mScale:F

    .line 1400
    invoke-virtual {v4, v9}, Lcom/android/camera/ui/FilmStripView$ViewItem;->getScaledTranslationX(F)F

    move-result v9

    mul-float/2addr v9, p1

    iget v10, p0, Lcom/android/camera/ui/FilmStripView;->mScale:F

    .line 1399
    invoke-virtual {v4, v9, v10}, Lcom/android/camera/ui/FilmStripView$ViewItem;->setTranslationX(FF)V

    .line 1402
    iget-object v9, p0, Lcom/android/camera/ui/FilmStripView;->mDrawArea:Landroid/graphics/Rect;

    iget v10, p0, Lcom/android/camera/ui/FilmStripView;->mCenterX:I

    iget v11, p0, Lcom/android/camera/ui/FilmStripView;->mScale:F

    invoke-virtual {v4, v9, v10, v11}, Lcom/android/camera/ui/FilmStripView$ViewItem;->layoutIn(Landroid/graphics/Rect;IF)V

    .line 1403
    iget-object v9, p0, Lcom/android/camera/ui/FilmStripView;->mViewItem:[Lcom/android/camera/ui/FilmStripView$ViewItem;

    aget-object v9, v9, v2

    if-nez v9, :cond_c

    .line 1404
    invoke-virtual {v4}, Lcom/android/camera/ui/FilmStripView$ViewItem;->getView()Landroid/view/View;

    move-result-object v4

    invoke-virtual {v4, v8}, Landroid/view/View;->setAlpha(F)V

    goto :goto_5

    .line 1406
    :cond_c
    invoke-virtual {v4}, Lcom/android/camera/ui/FilmStripView$ViewItem;->getCenterX()I

    move-result v9

    .line 1407
    iget-object v10, p0, Lcom/android/camera/ui/FilmStripView;->mViewItem:[Lcom/android/camera/ui/FilmStripView$ViewItem;

    aget-object v10, v10, v2

    invoke-virtual {v10}, Lcom/android/camera/ui/FilmStripView$ViewItem;->getCenterX()I

    move-result v10

    .line 1408
    iget v11, p0, Lcom/android/camera/ui/FilmStripView;->mCenterX:I

    int-to-float v11, v11

    int-to-float v12, v10

    sub-float/2addr v11, v12

    sub-int/2addr v9, v10

    int-to-float v9, v9

    div-float/2addr v11, v9

    .line 1410
    invoke-virtual {v4}, Lcom/android/camera/ui/FilmStripView$ViewItem;->getView()Landroid/view/View;

    move-result-object v4

    sub-float v9, v8, v11

    sub-float v10, v8, p1

    mul-float/2addr v9, v10

    add-float/2addr v9, v11

    invoke-virtual {v4, v9}, Landroid/view/View;->setAlpha(F)V

    :goto_5
    move v4, v2

    :goto_6
    if-ltz v4, :cond_e

    .line 1419
    iget-object v9, p0, Lcom/android/camera/ui/FilmStripView;->mViewItem:[Lcom/android/camera/ui/FilmStripView$ViewItem;

    aget-object v9, v9, v4

    if-nez v9, :cond_d

    goto :goto_7

    .line 1423
    :cond_d
    invoke-direct {p0, v4, v0, p1}, Lcom/android/camera/ui/FilmStripView;->translateLeftViewItem(IIF)V

    add-int/lit8 v4, v4, -0x1

    goto :goto_6

    :cond_e
    :goto_7
    move v0, v3

    :goto_8
    if-ge v0, v5, :cond_15

    .line 1428
    iget-object v4, p0, Lcom/android/camera/ui/FilmStripView;->mViewItem:[Lcom/android/camera/ui/FilmStripView$ViewItem;

    aget-object v4, v4, v0

    if-nez v4, :cond_f

    goto :goto_b

    .line 1433
    :cond_f
    iget-object v9, p0, Lcom/android/camera/ui/FilmStripView;->mDrawArea:Landroid/graphics/Rect;

    iget v10, p0, Lcom/android/camera/ui/FilmStripView;->mCenterX:I

    iget v11, p0, Lcom/android/camera/ui/FilmStripView;->mScale:F

    invoke-virtual {v4, v9, v10, v11}, Lcom/android/camera/ui/FilmStripView$ViewItem;->layoutIn(Landroid/graphics/Rect;IF)V

    .line 1434
    invoke-virtual {v4}, Lcom/android/camera/ui/FilmStripView$ViewItem;->getId()I

    move-result v9

    if-ne v9, v2, :cond_10

    invoke-direct {p0}, Lcom/android/camera/ui/FilmStripView;->getCurrentViewType()I

    move-result v9

    if-ne v9, v2, :cond_10

    .line 1436
    invoke-virtual {v4}, Lcom/android/camera/ui/FilmStripView$ViewItem;->getView()Landroid/view/View;

    move-result-object v4

    invoke-virtual {v4, v8}, Landroid/view/View;->setAlpha(F)V

    goto :goto_a

    .line 1440
    :cond_10
    invoke-virtual {v4}, Lcom/android/camera/ui/FilmStripView$ViewItem;->getView()Landroid/view/View;

    move-result-object v9

    cmpl-float v10, p1, v8

    if-nez v10, :cond_11

    .line 1443
    invoke-direct {p0, v0}, Lcom/android/camera/ui/FilmStripView;->fadeAndScaleRightViewItem(I)V

    goto :goto_a

    .line 1445
    :cond_11
    invoke-virtual {v9}, Landroid/view/View;->getVisibility()I

    move-result v10

    const/4 v11, 0x4

    if-ne v10, v11, :cond_12

    .line 1446
    invoke-virtual {v9, v6}, Landroid/view/View;->setVisibility(I)V

    :cond_12
    if-ne v0, v3, :cond_13

    sub-float v10, v8, p1

    .line 1449
    invoke-virtual {v9, v10}, Landroid/view/View;->setAlpha(F)V

    goto :goto_9

    :cond_13
    cmpl-float v10, p1, v7

    if-nez v10, :cond_14

    .line 1452
    invoke-virtual {v9, v8}, Landroid/view/View;->setAlpha(F)V

    goto :goto_9

    .line 1454
    :cond_14
    invoke-virtual {v9, v11}, Landroid/view/View;->setVisibility(I)V

    .line 1457
    :goto_9
    iget-object v9, p0, Lcom/android/camera/ui/FilmStripView;->mViewItem:[Lcom/android/camera/ui/FilmStripView$ViewItem;

    aget-object v9, v9, v1

    .line 1458
    invoke-virtual {v9}, Lcom/android/camera/ui/FilmStripView$ViewItem;->getLeftPosition()I

    move-result v9

    invoke-virtual {v4}, Lcom/android/camera/ui/FilmStripView$ViewItem;->getLeftPosition()I

    move-result v10

    sub-int/2addr v9, v10

    int-to-float v9, v9

    mul-float/2addr v9, p1

    iget v10, p0, Lcom/android/camera/ui/FilmStripView;->mScale:F

    .line 1457
    invoke-virtual {v4, v9, v10}, Lcom/android/camera/ui/FilmStripView$ViewItem;->setTranslationX(FF)V

    :goto_a
    add-int/lit8 v0, v0, 0x1

    goto :goto_8

    .line 1463
    :cond_15
    :goto_b
    invoke-direct {p0}, Lcom/android/camera/ui/FilmStripView;->stepIfNeeded()V

    .line 1464
    invoke-direct {p0, v6}, Lcom/android/camera/ui/FilmStripView;->updateBottomControls(Z)V

    .line 1465
    invoke-virtual {p0}, Lcom/android/camera/ui/FilmStripView;->getCurrentId()I

    move-result p1

    int-to-long v0, p1

    iput-wide v0, p0, Lcom/android/camera/ui/FilmStripView;->mLastItemId:J

    :cond_16
    :goto_c
    return-void
.end method

.method private measureViewItem(Lcom/android/camera/ui/FilmStripView$ViewItem;II)V
    .locals 6

    .line 837
    invoke-virtual {p1}, Lcom/android/camera/ui/FilmStripView$ViewItem;->getId()I

    move-result v0

    .line 838
    iget-object v1, p0, Lcom/android/camera/ui/FilmStripView;->mDataAdapter:Lcom/android/camera/ui/FilmStripView$DataAdapter;

    invoke-interface {v1, v0}, Lcom/android/camera/ui/FilmStripView$DataAdapter;->getImageData(I)Lcom/android/camera/ui/FilmStripView$ImageData;

    move-result-object v0

    if-nez v0, :cond_0

    const-string p0, "CAM_FilmStripView"

    const-string p1, "trying to measure a null item"

    .line 840
    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 844
    :cond_0
    invoke-interface {v0}, Lcom/android/camera/ui/FilmStripView$ImageData;->getWidth()I

    move-result v1

    invoke-interface {v0}, Lcom/android/camera/ui/FilmStripView$ImageData;->getHeight()I

    move-result v2

    .line 845
    invoke-interface {v0}, Lcom/android/camera/ui/FilmStripView$ImageData;->getOrientation()I

    move-result v3

    move-object v0, p0

    move v4, p2

    move v5, p3

    .line 844
    invoke-direct/range {v0 .. v5}, Lcom/android/camera/ui/FilmStripView;->calculateChildDimension(IIIII)[I

    move-result-object p0

    .line 849
    :try_start_0
    invoke-virtual {p1}, Lcom/android/camera/ui/FilmStripView$ViewItem;->getView()Landroid/view/View;

    move-result-object p1

    const/4 p2, 0x0

    aget p2, p0, p2

    const/high16 p3, 0x40000000    # 2.0f

    .line 850
    invoke-static {p2, p3}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result p2

    const/4 v0, 0x1

    aget p0, p0, v0

    .line 852
    invoke-static {p0, p3}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result p0

    .line 849
    invoke-virtual {p1, p2, p0}, Landroid/view/View;->measure(II)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    .line 855
    invoke-virtual {p0}, Ljava/lang/Exception;->printStackTrace()V

    :goto_0
    return-void
.end method

.method private promoteData(II)V
    .locals 0

    .line 2170
    iget-object p0, p0, Lcom/android/camera/ui/FilmStripView;->mListener:Lcom/android/camera/ui/FilmStripView$Listener;

    if-eqz p0, :cond_0

    .line 2171
    invoke-interface {p0, p2}, Lcom/android/camera/ui/FilmStripView$Listener;->onDataPromoted(I)V

    :cond_0
    return-void
.end method

.method private reload()V
    .locals 10

    .line 2096
    iget-object v0, p0, Lcom/android/camera/ui/FilmStripView;->mController:Lcom/android/camera/ui/FilmStripView$MyController;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/android/camera/ui/FilmStripView$MyController;->stopScrolling(Z)Z

    .line 2097
    iget-object v0, p0, Lcom/android/camera/ui/FilmStripView;->mController:Lcom/android/camera/ui/FilmStripView$MyController;

    invoke-static {v0}, Lcom/android/camera/ui/FilmStripView$MyController;->access$1400(Lcom/android/camera/ui/FilmStripView$MyController;)V

    const/4 v0, 0x0

    .line 2098
    iput v0, p0, Lcom/android/camera/ui/FilmStripView;->mDataIdOnUserScrolling:I

    .line 2104
    iget-object v2, p0, Lcom/android/camera/ui/FilmStripView;->mListener:Lcom/android/camera/ui/FilmStripView$Listener;

    const/4 v3, 0x2

    if-eqz v2, :cond_1

    iget-object v2, p0, Lcom/android/camera/ui/FilmStripView;->mViewItem:[Lcom/android/camera/ui/FilmStripView$ViewItem;

    aget-object v2, v2, v3

    if-eqz v2, :cond_1

    .line 2105
    invoke-virtual {v2}, Lcom/android/camera/ui/FilmStripView$ViewItem;->getId()I

    move-result v2

    if-nez v2, :cond_0

    move v2, v1

    goto :goto_0

    :cond_0
    move v2, v0

    :goto_0
    if-nez v2, :cond_2

    .line 2107
    iget-object v4, p0, Lcom/android/camera/ui/FilmStripView;->mListener:Lcom/android/camera/ui/FilmStripView$Listener;

    iget-object v5, p0, Lcom/android/camera/ui/FilmStripView;->mViewItem:[Lcom/android/camera/ui/FilmStripView$ViewItem;

    aget-object v5, v5, v3

    invoke-virtual {v5}, Lcom/android/camera/ui/FilmStripView$ViewItem;->getId()I

    move-result v5

    invoke-interface {v4, v5, v0}, Lcom/android/camera/ui/FilmStripView$Listener;->onDataFocusChanged(IZ)V

    goto :goto_1

    :cond_1
    move v2, v0

    .line 2112
    :cond_2
    :goto_1
    iget-object v4, p0, Lcom/android/camera/ui/FilmStripView;->mViewItem:[Lcom/android/camera/ui/FilmStripView$ViewItem;

    array-length v5, v4

    move v6, v0

    :goto_2
    if-ge v6, v5, :cond_5

    aget-object v7, v4, v6

    if-eqz v7, :cond_4

    .line 2114
    iget-object v8, p0, Lcom/android/camera/ui/FilmStripView;->mDataAdapter:Lcom/android/camera/ui/FilmStripView$DataAdapter;

    if-eqz v8, :cond_4

    .line 2116
    invoke-virtual {v7}, Lcom/android/camera/ui/FilmStripView$ViewItem;->getId()I

    move-result v9

    invoke-interface {v8, v9}, Lcom/android/camera/ui/FilmStripView$DataAdapter;->getImageData(I)Lcom/android/camera/ui/FilmStripView$ImageData;

    move-result-object v8

    if-eqz v8, :cond_4

    .line 2118
    invoke-interface {v8}, Lcom/android/camera/ui/FilmStripView$ImageData;->recycle()V

    .line 2119
    invoke-virtual {v7}, Lcom/android/camera/ui/FilmStripView$ViewItem;->getView()Landroid/view/View;

    move-result-object v7

    .line 2120
    invoke-interface {v8}, Lcom/android/camera/ui/FilmStripView$ImageData;->getViewType()I

    move-result v8

    if-eq v8, v1, :cond_3

    .line 2121
    invoke-virtual {p0, v7}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    goto :goto_3

    .line 2123
    :cond_3
    iput-object v7, p0, Lcom/android/camera/ui/FilmStripView;->mCameraView:Landroid/view/View;

    :cond_4
    :goto_3
    add-int/lit8 v6, v6, 0x1

    goto :goto_2

    .line 2130
    :cond_5
    iget-object v4, p0, Lcom/android/camera/ui/FilmStripView;->mViewItem:[Lcom/android/camera/ui/FilmStripView$ViewItem;

    const/4 v5, 0x0

    invoke-static {v4, v5}, Ljava/util/Arrays;->fill([Ljava/lang/Object;Ljava/lang/Object;)V

    .line 2132
    iget-object v4, p0, Lcom/android/camera/ui/FilmStripView;->mDataAdapter:Lcom/android/camera/ui/FilmStripView$DataAdapter;

    if-nez v4, :cond_6

    return-void

    .line 2136
    :cond_6
    invoke-interface {v4}, Lcom/android/camera/ui/FilmStripView$DataAdapter;->getTotalNumber()I

    move-result v4

    if-nez v4, :cond_7

    return-void

    .line 2141
    :cond_7
    iget-object v4, p0, Lcom/android/camera/ui/FilmStripView;->mViewItem:[Lcom/android/camera/ui/FilmStripView$ViewItem;

    invoke-direct {p0, v0}, Lcom/android/camera/ui/FilmStripView;->buildItemFromData(I)Lcom/android/camera/ui/FilmStripView$ViewItem;

    move-result-object v5

    aput-object v5, v4, v3

    .line 2142
    iget-object v4, p0, Lcom/android/camera/ui/FilmStripView;->mViewItem:[Lcom/android/camera/ui/FilmStripView$ViewItem;

    aget-object v4, v4, v3

    if-nez v4, :cond_8

    return-void

    .line 2145
    :cond_8
    invoke-virtual {v4, v0}, Lcom/android/camera/ui/FilmStripView$ViewItem;->setLeftPosition(I)V

    const/4 v0, 0x3

    :goto_4
    const/4 v4, 0x5

    if-ge v0, v4, :cond_a

    .line 2147
    iget-object v4, p0, Lcom/android/camera/ui/FilmStripView;->mViewItem:[Lcom/android/camera/ui/FilmStripView$ViewItem;

    add-int/lit8 v5, v0, -0x1

    aget-object v5, v4, v5

    invoke-virtual {v5}, Lcom/android/camera/ui/FilmStripView$ViewItem;->getId()I

    move-result v5

    add-int/2addr v5, v1

    invoke-direct {p0, v5}, Lcom/android/camera/ui/FilmStripView;->buildItemFromData(I)Lcom/android/camera/ui/FilmStripView$ViewItem;

    move-result-object v5

    aput-object v5, v4, v0

    .line 2148
    iget-object v4, p0, Lcom/android/camera/ui/FilmStripView;->mViewItem:[Lcom/android/camera/ui/FilmStripView$ViewItem;

    aget-object v4, v4, v0

    if-nez v4, :cond_9

    goto :goto_5

    :cond_9
    add-int/lit8 v0, v0, 0x1

    goto :goto_4

    :cond_a
    :goto_5
    const/4 v0, -0x1

    .line 2155
    iput v0, p0, Lcom/android/camera/ui/FilmStripView;->mCenterX:I

    const/high16 v0, 0x3f800000    # 1.0f

    .line 2156
    iput v0, p0, Lcom/android/camera/ui/FilmStripView;->mScale:F

    .line 2157
    iput-boolean v1, p0, Lcom/android/camera/ui/FilmStripView;->initialClampX:Z

    .line 2158
    invoke-direct {p0}, Lcom/android/camera/ui/FilmStripView;->adjustChildZOrder()V

    .line 2159
    invoke-virtual {p0}, Landroid/view/ViewGroup;->invalidate()V

    .line 2161
    iget-object v0, p0, Lcom/android/camera/ui/FilmStripView;->mListener:Lcom/android/camera/ui/FilmStripView$Listener;

    if-eqz v0, :cond_b

    .line 2162
    invoke-interface {v0}, Lcom/android/camera/ui/FilmStripView$Listener;->onReload()V

    if-nez v2, :cond_b

    .line 2164
    iget-object v0, p0, Lcom/android/camera/ui/FilmStripView;->mListener:Lcom/android/camera/ui/FilmStripView$Listener;

    iget-object p0, p0, Lcom/android/camera/ui/FilmStripView;->mViewItem:[Lcom/android/camera/ui/FilmStripView$ViewItem;

    aget-object p0, p0, v3

    invoke-virtual {p0}, Lcom/android/camera/ui/FilmStripView$ViewItem;->getId()I

    move-result p0

    invoke-interface {v0, p0, v1}, Lcom/android/camera/ui/FilmStripView$Listener;->onDataFocusChanged(IZ)V

    :cond_b
    return-void
.end method

.method private removeItem(I)V
    .locals 2

    .line 955
    iget-object v0, p0, Lcom/android/camera/ui/FilmStripView;->mViewItem:[Lcom/android/camera/ui/FilmStripView$ViewItem;

    array-length v1, v0

    if-ge p1, v1, :cond_2

    aget-object v0, v0, p1

    if-nez v0, :cond_0

    goto :goto_0

    .line 958
    :cond_0
    iget-object v1, p0, Lcom/android/camera/ui/FilmStripView;->mDataAdapter:Lcom/android/camera/ui/FilmStripView$DataAdapter;

    invoke-virtual {v0}, Lcom/android/camera/ui/FilmStripView$ViewItem;->getId()I

    move-result v0

    invoke-interface {v1, v0}, Lcom/android/camera/ui/FilmStripView$DataAdapter;->getImageData(I)Lcom/android/camera/ui/FilmStripView$ImageData;

    move-result-object v0

    if-nez v0, :cond_1

    const-string p0, "CAM_FilmStripView"

    const-string p1, "trying to remove a null item"

    .line 960
    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 963
    :cond_1
    iget-object v1, p0, Lcom/android/camera/ui/FilmStripView;->mViewItem:[Lcom/android/camera/ui/FilmStripView$ViewItem;

    aget-object v1, v1, p1

    invoke-virtual {v1}, Lcom/android/camera/ui/FilmStripView$ViewItem;->getView()Landroid/view/View;

    move-result-object v1

    invoke-direct {p0, v0, v1}, Lcom/android/camera/ui/FilmStripView;->checkForRemoval(Lcom/android/camera/ui/FilmStripView$ImageData;Landroid/view/View;)V

    .line 964
    iget-object p0, p0, Lcom/android/camera/ui/FilmStripView;->mViewItem:[Lcom/android/camera/ui/FilmStripView$ViewItem;

    const/4 v0, 0x0

    aput-object v0, p0, p1

    :cond_2
    :goto_0
    return-void
.end method

.method private resetZoomView()V
    .locals 2

    .line 1497
    iget-object v0, p0, Lcom/android/camera/ui/FilmStripView;->mController:Lcom/android/camera/ui/FilmStripView$MyController;

    invoke-virtual {v0}, Lcom/android/camera/ui/FilmStripView$MyController;->isZoomStarted()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 1500
    :cond_0
    iget-object v0, p0, Lcom/android/camera/ui/FilmStripView;->mViewItem:[Lcom/android/camera/ui/FilmStripView$ViewItem;

    const/4 v1, 0x2

    aget-object v0, v0, v1

    if-nez v0, :cond_1

    return-void

    :cond_1
    const/high16 v1, 0x3f800000    # 1.0f

    .line 1504
    iput v1, p0, Lcom/android/camera/ui/FilmStripView;->mScale:F

    .line 1505
    iget-object v1, p0, Lcom/android/camera/ui/FilmStripView;->mController:Lcom/android/camera/ui/FilmStripView$MyController;

    invoke-static {v1}, Lcom/android/camera/ui/FilmStripView$MyController;->access$200(Lcom/android/camera/ui/FilmStripView$MyController;)V

    .line 1506
    iget-object v1, p0, Lcom/android/camera/ui/FilmStripView;->mController:Lcom/android/camera/ui/FilmStripView$MyController;

    invoke-static {v1}, Lcom/android/camera/ui/FilmStripView$MyController;->access$300(Lcom/android/camera/ui/FilmStripView$MyController;)V

    .line 1507
    invoke-virtual {v0}, Lcom/android/camera/ui/FilmStripView$ViewItem;->resetTransform()V

    .line 1508
    iget-object v0, p0, Lcom/android/camera/ui/FilmStripView;->mController:Lcom/android/camera/ui/FilmStripView$MyController;

    invoke-static {v0}, Lcom/android/camera/ui/FilmStripView$MyController;->access$400(Lcom/android/camera/ui/FilmStripView$MyController;)V

    .line 1509
    iget-object v0, p0, Lcom/android/camera/ui/FilmStripView;->mZoomView:Lcom/android/camera/ui/ZoomView;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 1510
    iget-object p0, p0, Lcom/android/camera/ui/FilmStripView;->mController:Lcom/android/camera/ui/FilmStripView$MyController;

    const/4 v0, 0x1

    invoke-static {p0, v0}, Lcom/android/camera/ui/FilmStripView$MyController;->access$500(Lcom/android/camera/ui/FilmStripView$MyController;Z)V

    return-void
.end method

.method private slideViewBack(Lcom/android/camera/ui/FilmStripView$ViewItem;)V
    .locals 4

    .line 1536
    iget-object v0, p0, Lcom/android/camera/ui/FilmStripView;->mViewAnimInterpolator:Landroid/animation/TimeInterpolator;

    const/4 v1, 0x0

    const-wide/16 v2, 0x190

    invoke-virtual {p1, v1, v2, v3, v0}, Lcom/android/camera/ui/FilmStripView$ViewItem;->animateTranslationX(FJLandroid/animation/TimeInterpolator;)V

    .line 1538
    invoke-virtual {p1}, Lcom/android/camera/ui/FilmStripView$ViewItem;->getView()Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    const/high16 v0, 0x3f800000    # 1.0f

    .line 1539
    invoke-virtual {p1, v0}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    .line 1540
    invoke-virtual {p1, v2, v3}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    iget-object p0, p0, Lcom/android/camera/ui/FilmStripView;->mViewAnimInterpolator:Landroid/animation/TimeInterpolator;

    .line 1541
    invoke-virtual {p1, p0}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    .line 1542
    invoke-virtual {p0}, Landroid/view/ViewPropertyAnimator;->start()V

    return-void
.end method

.method private snapInCenter()V
    .locals 4

    .line 1202
    iget-object v0, p0, Lcom/android/camera/ui/FilmStripView;->mViewItem:[Lcom/android/camera/ui/FilmStripView$ViewItem;

    const/4 v1, 0x2

    aget-object v0, v0, v1

    .line 1203
    invoke-virtual {v0}, Lcom/android/camera/ui/FilmStripView$ViewItem;->getCenterX()I

    move-result v0

    .line 1204
    iget-object v1, p0, Lcom/android/camera/ui/FilmStripView;->mController:Lcom/android/camera/ui/FilmStripView$MyController;

    invoke-virtual {v1}, Lcom/android/camera/ui/FilmStripView$MyController;->isScrolling()Z

    move-result v1

    if-nez v1, :cond_1

    iget-boolean v1, p0, Lcom/android/camera/ui/FilmStripView;->mIsUserScrolling:Z

    if-nez v1, :cond_1

    iget v1, p0, Lcom/android/camera/ui/FilmStripView;->mCenterX:I

    if-ne v1, v0, :cond_0

    goto :goto_0

    :cond_0
    sub-int/2addr v1, v0

    .line 1210
    invoke-static {v1}, Ljava/lang/Math;->abs(I)I

    move-result v1

    int-to-float v1, v1

    const/high16 v2, 0x44160000    # 600.0f

    mul-float/2addr v1, v2

    iget-object v2, p0, Lcom/android/camera/ui/FilmStripView;->mDrawArea:Landroid/graphics/Rect;

    .line 1211
    invoke-virtual {v2}, Landroid/graphics/Rect;->width()I

    move-result v2

    int-to-float v2, v2

    div-float/2addr v1, v2

    float-to-int v1, v1

    .line 1212
    iget-object v2, p0, Lcom/android/camera/ui/FilmStripView;->mController:Lcom/android/camera/ui/FilmStripView$MyController;

    const/4 v3, 0x0

    invoke-virtual {v2, v0, v1, v3}, Lcom/android/camera/ui/FilmStripView$MyController;->scrollToPosition(IIZ)V

    .line 1214
    invoke-direct {p0}, Lcom/android/camera/ui/FilmStripView;->getCurrentViewType()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_1

    iget-object v0, p0, Lcom/android/camera/ui/FilmStripView;->mController:Lcom/android/camera/ui/FilmStripView$MyController;

    .line 1215
    invoke-virtual {v0}, Lcom/android/camera/ui/FilmStripView$MyController;->isScaling()Z

    move-result v0

    if-nez v0, :cond_1

    iget v0, p0, Lcom/android/camera/ui/FilmStripView;->mScale:F

    const/high16 v1, 0x3f800000    # 1.0f

    cmpl-float v0, v0, v1

    if-eqz v0, :cond_1

    .line 1218
    iget-object p0, p0, Lcom/android/camera/ui/FilmStripView;->mController:Lcom/android/camera/ui/FilmStripView$MyController;

    invoke-virtual {p0}, Lcom/android/camera/ui/FilmStripView$MyController;->goToFullScreen()V

    :cond_1
    :goto_0
    return-void
.end method

.method private stepIfNeeded()V
    .locals 8

    .line 972
    invoke-virtual {p0}, Lcom/android/camera/ui/FilmStripView;->inFilmStrip()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {p0}, Lcom/android/camera/ui/FilmStripView;->inFullScreen()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 977
    :cond_0
    iget v0, p0, Lcom/android/camera/ui/FilmStripView;->mCenterX:I

    invoke-direct {p0, v0}, Lcom/android/camera/ui/FilmStripView;->findTheNearestView(I)I

    move-result v0

    const/4 v1, -0x1

    if-eq v0, v1, :cond_c

    const/4 v2, 0x2

    if-ne v0, v2, :cond_1

    goto/16 :goto_7

    .line 984
    :cond_1
    iget-object v3, p0, Lcom/android/camera/ui/FilmStripView;->mListener:Lcom/android/camera/ui/FilmStripView$Listener;

    const/4 v4, 0x0

    if-eqz v3, :cond_2

    .line 985
    iget-object v5, p0, Lcom/android/camera/ui/FilmStripView;->mViewItem:[Lcom/android/camera/ui/FilmStripView$ViewItem;

    aget-object v5, v5, v2

    invoke-virtual {v5}, Lcom/android/camera/ui/FilmStripView$ViewItem;->getId()I

    move-result v5

    invoke-interface {v3, v5, v4}, Lcom/android/camera/ui/FilmStripView$Listener;->onDataFocusChanged(IZ)V

    :cond_2
    sub-int/2addr v0, v2

    const/4 v3, 0x0

    const/4 v5, 0x1

    if-lez v0, :cond_7

    move v1, v4

    :goto_0
    if-ge v1, v0, :cond_3

    .line 990
    invoke-direct {p0, v1}, Lcom/android/camera/ui/FilmStripView;->removeItem(I)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_3
    :goto_1
    add-int v1, v4, v0

    const/4 v6, 0x5

    if-ge v1, v6, :cond_4

    .line 993
    iget-object v6, p0, Lcom/android/camera/ui/FilmStripView;->mViewItem:[Lcom/android/camera/ui/FilmStripView$ViewItem;

    aget-object v1, v6, v1

    aput-object v1, v6, v4

    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    :cond_4
    rsub-int/lit8 v0, v0, 0x5

    :goto_2
    if-ge v0, v6, :cond_6

    .line 996
    iget-object v1, p0, Lcom/android/camera/ui/FilmStripView;->mViewItem:[Lcom/android/camera/ui/FilmStripView$ViewItem;

    aput-object v3, v1, v0

    add-int/lit8 v4, v0, -0x1

    .line 997
    aget-object v4, v1, v4

    if-eqz v4, :cond_5

    .line 998
    invoke-virtual {v4}, Lcom/android/camera/ui/FilmStripView$ViewItem;->getId()I

    move-result v4

    add-int/2addr v4, v5

    invoke-direct {p0, v4}, Lcom/android/camera/ui/FilmStripView;->buildItemFromData(I)Lcom/android/camera/ui/FilmStripView$ViewItem;

    move-result-object v4

    aput-object v4, v1, v0

    :cond_5
    add-int/lit8 v0, v0, 0x1

    goto :goto_2

    .line 1001
    :cond_6
    invoke-direct {p0}, Lcom/android/camera/ui/FilmStripView;->adjustChildZOrder()V

    goto :goto_6

    :cond_7
    const/4 v4, 0x4

    move v6, v4

    :goto_3
    add-int/lit8 v7, v0, 0x5

    if-lt v6, v7, :cond_8

    .line 1004
    invoke-direct {p0, v6}, Lcom/android/camera/ui/FilmStripView;->removeItem(I)V

    add-int/lit8 v6, v6, -0x1

    goto :goto_3

    :cond_8
    :goto_4
    add-int v6, v4, v0

    if-ltz v6, :cond_9

    .line 1007
    iget-object v7, p0, Lcom/android/camera/ui/FilmStripView;->mViewItem:[Lcom/android/camera/ui/FilmStripView$ViewItem;

    aget-object v6, v7, v6

    aput-object v6, v7, v4

    add-int/lit8 v4, v4, -0x1

    goto :goto_4

    :cond_9
    sub-int/2addr v1, v0

    :goto_5
    if-ltz v1, :cond_b

    .line 1010
    iget-object v0, p0, Lcom/android/camera/ui/FilmStripView;->mViewItem:[Lcom/android/camera/ui/FilmStripView$ViewItem;

    aput-object v3, v0, v1

    add-int/lit8 v4, v1, 0x1

    .line 1011
    aget-object v4, v0, v4

    if-eqz v4, :cond_a

    .line 1012
    invoke-virtual {v4}, Lcom/android/camera/ui/FilmStripView$ViewItem;->getId()I

    move-result v4

    sub-int/2addr v4, v5

    invoke-direct {p0, v4}, Lcom/android/camera/ui/FilmStripView;->buildItemFromData(I)Lcom/android/camera/ui/FilmStripView$ViewItem;

    move-result-object v4

    aput-object v4, v0, v1

    :cond_a
    add-int/lit8 v1, v1, -0x1

    goto :goto_5

    .line 1016
    :cond_b
    :goto_6
    invoke-virtual {p0}, Landroid/view/ViewGroup;->invalidate()V

    .line 1017
    iget-object v0, p0, Lcom/android/camera/ui/FilmStripView;->mListener:Lcom/android/camera/ui/FilmStripView$Listener;

    if-eqz v0, :cond_c

    .line 1018
    iget-object p0, p0, Lcom/android/camera/ui/FilmStripView;->mViewItem:[Lcom/android/camera/ui/FilmStripView$ViewItem;

    aget-object p0, p0, v2

    invoke-virtual {p0}, Lcom/android/camera/ui/FilmStripView$ViewItem;->getId()I

    move-result p0

    invoke-interface {v0, p0, v5}, Lcom/android/camera/ui/FilmStripView$Listener;->onDataFocusChanged(IZ)V

    :cond_c
    :goto_7
    return-void
.end method

.method private translateLeftViewItem(IIF)V
    .locals 4

    const-string v0, "CAM_FilmStripView"

    if-ltz p1, :cond_4

    const/4 v1, 0x4

    if-le p1, v1, :cond_0

    goto :goto_2

    .line 1241
    :cond_0
    iget-object v1, p0, Lcom/android/camera/ui/FilmStripView;->mViewItem:[Lcom/android/camera/ui/FilmStripView$ViewItem;

    aget-object v2, v1, p1

    add-int/lit8 v3, p1, 0x1

    .line 1242
    aget-object v1, v1, v3

    if-eqz v2, :cond_3

    if-nez v1, :cond_1

    goto :goto_1

    .line 1249
    :cond_1
    invoke-virtual {v2}, Lcom/android/camera/ui/FilmStripView$ViewItem;->getCenterX()I

    move-result p1

    .line 1250
    invoke-virtual {v1}, Lcom/android/camera/ui/FilmStripView$ViewItem;->getCenterX()I

    move-result v0

    sub-int p2, v0, p2

    sub-int/2addr p2, p1

    int-to-float p2, p2

    mul-float/2addr p2, p3

    float-to-int p2, p2

    .line 1254
    iget-object p3, p0, Lcom/android/camera/ui/FilmStripView;->mDrawArea:Landroid/graphics/Rect;

    iget v1, p0, Lcom/android/camera/ui/FilmStripView;->mCenterX:I

    iget v3, p0, Lcom/android/camera/ui/FilmStripView;->mScale:F

    invoke-virtual {v2, p3, v1, v3}, Lcom/android/camera/ui/FilmStripView$ViewItem;->layoutIn(Landroid/graphics/Rect;IF)V

    .line 1255
    invoke-virtual {v2}, Lcom/android/camera/ui/FilmStripView$ViewItem;->getView()Landroid/view/View;

    move-result-object p3

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-virtual {p3, v1}, Landroid/view/View;->setAlpha(F)V

    .line 1257
    invoke-virtual {p0}, Lcom/android/camera/ui/FilmStripView;->inFullScreen()Z

    move-result p3

    if-eqz p3, :cond_2

    .line 1258
    iget p3, p0, Lcom/android/camera/ui/FilmStripView;->mCenterX:I

    sub-int/2addr p3, p1

    mul-int/2addr p2, p3

    sub-int/2addr v0, p1

    div-int/2addr p2, v0

    int-to-float p1, p2

    iget p0, p0, Lcom/android/camera/ui/FilmStripView;->mScale:F

    invoke-virtual {v2, p1, p0}, Lcom/android/camera/ui/FilmStripView$ViewItem;->setTranslationX(FF)V

    goto :goto_0

    :cond_2
    int-to-float p1, p2

    .line 1261
    iget p0, p0, Lcom/android/camera/ui/FilmStripView;->mScale:F

    invoke-virtual {v2, p1, p0}, Lcom/android/camera/ui/FilmStripView$ViewItem;->setTranslationX(FF)V

    :goto_0
    return-void

    .line 1244
    :cond_3
    :goto_1
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "Invalid view item (curr or next == null). curr = "

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_4
    :goto_2
    const-string p0, "currItem id out of bound."

    .line 1237
    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method private update(Lcom/android/camera/ui/FilmStripView$DataAdapter$UpdateReporter;)V
    .locals 11

    .line 2025
    iget-object v0, p0, Lcom/android/camera/ui/FilmStripView;->mActivity:Lcom/android/camera/CameraActivity;

    iget-boolean v0, v0, Lcom/android/camera/CameraActivity;->mPaused:Z

    if-eqz v0, :cond_0

    return-void

    .line 2026
    :cond_0
    iget-object v0, p0, Lcom/android/camera/ui/FilmStripView;->mViewItem:[Lcom/android/camera/ui/FilmStripView$ViewItem;

    const/4 v1, 0x2

    aget-object v0, v0, v1

    if-nez v0, :cond_1

    .line 2027
    invoke-direct {p0}, Lcom/android/camera/ui/FilmStripView;->reload()V

    return-void

    .line 2033
    :cond_1
    invoke-virtual {v0}, Lcom/android/camera/ui/FilmStripView$ViewItem;->getId()I

    move-result v2

    .line 2034
    invoke-interface {p1, v2}, Lcom/android/camera/ui/FilmStripView$DataAdapter$UpdateReporter;->isDataRemoved(I)Z

    move-result v3

    if-nez v3, :cond_c

    iget-object v3, p0, Lcom/android/camera/ui/FilmStripView;->mDataAdapter:Lcom/android/camera/ui/FilmStripView$DataAdapter;

    invoke-interface {v3}, Lcom/android/camera/ui/FilmStripView$DataAdapter;->getTotalNumber()I

    move-result v3

    const/4 v4, 0x1

    if-ne v3, v4, :cond_2

    goto/16 :goto_4

    .line 2038
    :cond_2
    invoke-interface {p1, v2}, Lcom/android/camera/ui/FilmStripView$DataAdapter$UpdateReporter;->isDataUpdated(I)Z

    move-result v3

    if-eqz v3, :cond_3

    .line 2039
    invoke-direct {p0}, Lcom/android/camera/ui/FilmStripView;->resetZoomView()V

    .line 2040
    invoke-direct {p0, v1}, Lcom/android/camera/ui/FilmStripView;->updateViewItem(I)V

    .line 2041
    iget-object v3, p0, Lcom/android/camera/ui/FilmStripView;->mDataAdapter:Lcom/android/camera/ui/FilmStripView$DataAdapter;

    invoke-interface {v3, v2}, Lcom/android/camera/ui/FilmStripView$DataAdapter;->getImageData(I)Lcom/android/camera/ui/FilmStripView$ImageData;

    move-result-object v2

    .line 2042
    iget-boolean v3, p0, Lcom/android/camera/ui/FilmStripView;->mIsUserScrolling:Z

    if-nez v3, :cond_3

    iget-object v3, p0, Lcom/android/camera/ui/FilmStripView;->mController:Lcom/android/camera/ui/FilmStripView$MyController;

    invoke-virtual {v3}, Lcom/android/camera/ui/FilmStripView$MyController;->isScrolling()Z

    move-result v3

    if-nez v3, :cond_3

    .line 2046
    invoke-interface {v2}, Lcom/android/camera/ui/FilmStripView$ImageData;->getWidth()I

    move-result v6

    invoke-interface {v2}, Lcom/android/camera/ui/FilmStripView$ImageData;->getHeight()I

    move-result v7

    invoke-interface {v2}, Lcom/android/camera/ui/FilmStripView$ImageData;->getOrientation()I

    move-result v8

    .line 2047
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getMeasuredWidth()I

    move-result v9

    invoke-virtual {p0}, Landroid/view/ViewGroup;->getMeasuredHeight()I

    move-result v10

    move-object v5, p0

    .line 2045
    invoke-direct/range {v5 .. v10}, Lcom/android/camera/ui/FilmStripView;->calculateChildDimension(IIIII)[I

    move-result-object v2

    .line 2048
    invoke-virtual {v0}, Lcom/android/camera/ui/FilmStripView$ViewItem;->getLeftPosition()I

    move-result v0

    const/4 v3, 0x0

    aget v2, v2, v3

    div-int/2addr v2, v1

    add-int/2addr v0, v2

    iput v0, p0, Lcom/android/camera/ui/FilmStripView;->mCenterX:I

    :cond_3
    move v0, v4

    :goto_0
    if-ltz v0, :cond_7

    .line 2054
    iget-object v1, p0, Lcom/android/camera/ui/FilmStripView;->mViewItem:[Lcom/android/camera/ui/FilmStripView$ViewItem;

    aget-object v2, v1, v0

    if-eqz v2, :cond_5

    .line 2056
    invoke-virtual {v2}, Lcom/android/camera/ui/FilmStripView$ViewItem;->getId()I

    move-result v1

    .line 2057
    invoke-interface {p1, v1}, Lcom/android/camera/ui/FilmStripView$DataAdapter$UpdateReporter;->isDataRemoved(I)Z

    move-result v2

    if-nez v2, :cond_4

    invoke-interface {p1, v1}, Lcom/android/camera/ui/FilmStripView$DataAdapter$UpdateReporter;->isDataUpdated(I)Z

    move-result v1

    if-eqz v1, :cond_6

    .line 2058
    :cond_4
    invoke-direct {p0, v0}, Lcom/android/camera/ui/FilmStripView;->updateViewItem(I)V

    goto :goto_1

    :cond_5
    add-int/lit8 v2, v0, 0x1

    .line 2061
    aget-object v2, v1, v2

    if-eqz v2, :cond_6

    .line 2063
    invoke-virtual {v2}, Lcom/android/camera/ui/FilmStripView$ViewItem;->getId()I

    move-result v2

    sub-int/2addr v2, v4

    invoke-direct {p0, v2}, Lcom/android/camera/ui/FilmStripView;->buildItemFromData(I)Lcom/android/camera/ui/FilmStripView$ViewItem;

    move-result-object v2

    aput-object v2, v1, v0

    :cond_6
    :goto_1
    add-int/lit8 v0, v0, -0x1

    goto :goto_0

    :cond_7
    const/4 v0, 0x3

    :goto_2
    const/4 v1, 0x5

    if-ge v0, v1, :cond_b

    .line 2070
    iget-object v1, p0, Lcom/android/camera/ui/FilmStripView;->mViewItem:[Lcom/android/camera/ui/FilmStripView$ViewItem;

    aget-object v2, v1, v0

    if-eqz v2, :cond_9

    .line 2072
    invoke-virtual {v2}, Lcom/android/camera/ui/FilmStripView$ViewItem;->getId()I

    move-result v1

    .line 2073
    invoke-interface {p1, v1}, Lcom/android/camera/ui/FilmStripView$DataAdapter$UpdateReporter;->isDataRemoved(I)Z

    move-result v2

    if-nez v2, :cond_8

    invoke-interface {p1, v1}, Lcom/android/camera/ui/FilmStripView$DataAdapter$UpdateReporter;->isDataUpdated(I)Z

    move-result v1

    if-eqz v1, :cond_a

    .line 2074
    :cond_8
    invoke-direct {p0, v0}, Lcom/android/camera/ui/FilmStripView;->updateViewItem(I)V

    goto :goto_3

    :cond_9
    add-int/lit8 v2, v0, -0x1

    .line 2077
    aget-object v2, v1, v2

    if-eqz v2, :cond_a

    .line 2079
    invoke-virtual {v2}, Lcom/android/camera/ui/FilmStripView$ViewItem;->getId()I

    move-result v2

    add-int/2addr v2, v4

    invoke-direct {p0, v2}, Lcom/android/camera/ui/FilmStripView;->buildItemFromData(I)Lcom/android/camera/ui/FilmStripView$ViewItem;

    move-result-object v2

    aput-object v2, v1, v0

    :cond_a
    :goto_3
    add-int/lit8 v0, v0, 0x1

    goto :goto_2

    .line 2083
    :cond_b
    invoke-direct {p0}, Lcom/android/camera/ui/FilmStripView;->adjustChildZOrder()V

    .line 2085
    invoke-virtual {p0}, Landroid/view/ViewGroup;->requestLayout()V

    .line 2087
    invoke-direct {p0, v4}, Lcom/android/camera/ui/FilmStripView;->updateBottomControls(Z)V

    return-void

    .line 2035
    :cond_c
    :goto_4
    invoke-direct {p0}, Lcom/android/camera/ui/FilmStripView;->reload()V

    return-void
.end method

.method private updateBottomControls(Z)V
    .locals 6

    .line 1135
    iget-object v0, p0, Lcom/android/camera/ui/FilmStripView;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->isSecureCamera()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 1142
    :cond_0
    iget-object v0, p0, Lcom/android/camera/ui/FilmStripView;->mBottomControls:Lcom/android/camera/ui/FilmstripBottomControls;

    if-nez v0, :cond_2

    .line 1143
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    const v1, 0x7f090142

    .line 1144
    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/android/camera/ui/FilmstripBottomControls;

    iput-object v0, p0, Lcom/android/camera/ui/FilmStripView;->mBottomControls:Lcom/android/camera/ui/FilmstripBottomControls;

    if-eqz v0, :cond_1

    .line 1146
    iget-object v1, p0, Lcom/android/camera/ui/FilmStripView;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v1, v0}, Lcom/android/camera/CameraActivity;->setOnActionBarVisibilityListener(Lcom/android/camera/CameraActivity$OnActionBarVisibilityListener;)V

    .line 1147
    :cond_1
    iget-object v0, p0, Lcom/android/camera/ui/FilmStripView;->mBottomControls:Lcom/android/camera/ui/FilmstripBottomControls;

    if-eqz v0, :cond_2

    .line 1148
    invoke-virtual {v0, p0}, Lcom/android/camera/ui/FilmstripBottomControls;->setListener(Lcom/android/camera/ui/FilmstripBottomControls$BottomControlsListener;)V

    .line 1151
    :cond_2
    invoke-virtual {p0}, Lcom/android/camera/ui/FilmStripView;->getCurrentId()I

    move-result v0

    if-gez v0, :cond_3

    return-void

    .line 1160
    :cond_3
    iget-object v1, p0, Lcom/android/camera/ui/FilmStripView;->mDataAdapter:Lcom/android/camera/ui/FilmStripView$DataAdapter;

    invoke-interface {v1}, Lcom/android/camera/ui/FilmStripView$DataAdapter;->getTotalNumber()I

    move-result v1

    if-nez p1, :cond_4

    int-to-long v2, v0

    .line 1161
    iget-wide v4, p0, Lcom/android/camera/ui/FilmStripView;->mLastItemId:J

    cmp-long p1, v2, v4

    if-nez p1, :cond_4

    iget p1, p0, Lcom/android/camera/ui/FilmStripView;->mLastTotalNumber:I

    if-ne p1, v1, :cond_4

    return-void

    .line 1164
    :cond_4
    iput v1, p0, Lcom/android/camera/ui/FilmStripView;->mLastTotalNumber:I

    .line 1166
    iget-object p1, p0, Lcom/android/camera/ui/FilmStripView;->mDataAdapter:Lcom/android/camera/ui/FilmStripView$DataAdapter;

    invoke-interface {p1, v0}, Lcom/android/camera/ui/FilmStripView$DataAdapter;->getImageData(I)Lcom/android/camera/ui/FilmStripView$ImageData;

    move-result-object p1

    .line 1169
    iget-object v1, p0, Lcom/android/camera/ui/FilmStripView;->mBottomControls:Lcom/android/camera/ui/FilmstripBottomControls;

    if-eqz v1, :cond_5

    .line 1170
    invoke-interface {p1}, Lcom/android/camera/ui/FilmStripView$ImageData;->isPhoto()Z

    move-result v2

    invoke-virtual {v1, v2}, Lcom/android/camera/ui/FilmstripBottomControls;->setEditButtonVisibility(Z)V

    .line 1174
    :cond_5
    invoke-interface {p1}, Lcom/android/camera/ui/FilmStripView$ImageData;->getViewType()I

    move-result v1

    const/4 v2, 0x1

    if-ne v1, v2, :cond_6

    return-void

    .line 1181
    :cond_6
    iget-object v1, p0, Lcom/android/camera/ui/FilmStripView;->mActivity:Lcom/android/camera/CameraActivity;

    new-instance v2, Lcom/android/camera/ui/FilmStripView$2;

    invoke-direct {v2, p0, v0}, Lcom/android/camera/ui/FilmStripView$2;-><init>(Lcom/android/camera/ui/FilmStripView;I)V

    invoke-interface {p1, v1, v2}, Lcom/android/camera/ui/FilmStripView$ImageData;->isPhotoSphere(Landroid/content/Context;Lcom/android/camera/ui/FilmStripView$ImageData$PanoramaSupportCallback;)V

    return-void
.end method

.method private updateInsertion(I)V
    .locals 11

    .line 1721
    invoke-direct {p0, p1}, Lcom/android/camera/ui/FilmStripView;->findItemByDataID(I)I

    move-result v0

    const/4 v1, 0x4

    const/4 v2, 0x1

    const/4 v3, -0x1

    if-ne v0, v3, :cond_0

    .line 1725
    iget-object v4, p0, Lcom/android/camera/ui/FilmStripView;->mDataAdapter:Lcom/android/camera/ui/FilmStripView$DataAdapter;

    invoke-interface {v4}, Lcom/android/camera/ui/FilmStripView$DataAdapter;->getTotalNumber()I

    move-result v4

    sub-int/2addr v4, v2

    if-ne p1, v4, :cond_0

    add-int/lit8 v4, p1, -0x1

    .line 1726
    invoke-direct {p0, v4}, Lcom/android/camera/ui/FilmStripView;->findItemByDataID(I)I

    move-result v4

    if-ltz v4, :cond_0

    if-ge v4, v1, :cond_0

    add-int/lit8 v0, v4, 0x1

    :cond_0
    const/4 v4, 0x0

    move v5, v4

    :goto_0
    const/4 v6, 0x5

    if-ge v5, v6, :cond_3

    .line 1736
    iget-object v6, p0, Lcom/android/camera/ui/FilmStripView;->mViewItem:[Lcom/android/camera/ui/FilmStripView$ViewItem;

    aget-object v6, v6, v5

    if-eqz v6, :cond_2

    invoke-virtual {v6}, Lcom/android/camera/ui/FilmStripView$ViewItem;->getId()I

    move-result v6

    if-ge v6, p1, :cond_1

    goto :goto_1

    .line 1739
    :cond_1
    iget-object v6, p0, Lcom/android/camera/ui/FilmStripView;->mViewItem:[Lcom/android/camera/ui/FilmStripView$ViewItem;

    aget-object v6, v6, v5

    invoke-virtual {v6}, Lcom/android/camera/ui/FilmStripView$ViewItem;->getId()I

    move-result v7

    add-int/2addr v7, v2

    invoke-virtual {v6, v7}, Lcom/android/camera/ui/FilmStripView$ViewItem;->setId(I)V

    :cond_2
    :goto_1
    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    :cond_3
    if-ne v0, v3, :cond_4

    return-void

    .line 1745
    :cond_4
    iget-object v3, p0, Lcom/android/camera/ui/FilmStripView;->mDataAdapter:Lcom/android/camera/ui/FilmStripView$DataAdapter;

    invoke-interface {v3, p1}, Lcom/android/camera/ui/FilmStripView$DataAdapter;->getImageData(I)Lcom/android/camera/ui/FilmStripView$ImageData;

    move-result-object v3

    .line 1747
    invoke-interface {v3}, Lcom/android/camera/ui/FilmStripView$ImageData;->getWidth()I

    move-result v6

    invoke-interface {v3}, Lcom/android/camera/ui/FilmStripView$ImageData;->getHeight()I

    move-result v7

    invoke-interface {v3}, Lcom/android/camera/ui/FilmStripView$ImageData;->getOrientation()I

    move-result v8

    .line 1748
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getMeasuredWidth()I

    move-result v9

    invoke-virtual {p0}, Landroid/view/ViewGroup;->getMeasuredHeight()I

    move-result v10

    move-object v5, p0

    .line 1746
    invoke-direct/range {v5 .. v10}, Lcom/android/camera/ui/FilmStripView;->calculateChildDimension(IIIII)[I

    move-result-object v3

    .line 1749
    aget v3, v3, v4

    iget v5, p0, Lcom/android/camera/ui/FilmStripView;->mViewGap:I

    add-int/2addr v3, v5

    .line 1750
    invoke-direct {p0, p1}, Lcom/android/camera/ui/FilmStripView;->buildItemFromData(I)Lcom/android/camera/ui/FilmStripView$ViewItem;

    move-result-object p1

    const/4 v5, 0x2

    if-lt v0, v5, :cond_7

    if-ne v0, v5, :cond_5

    .line 1754
    iget-object v2, p0, Lcom/android/camera/ui/FilmStripView;->mViewItem:[Lcom/android/camera/ui/FilmStripView$ViewItem;

    aget-object v2, v2, v5

    invoke-virtual {v2}, Lcom/android/camera/ui/FilmStripView$ViewItem;->getLeftPosition()I

    move-result v2

    invoke-virtual {p1, v2}, Lcom/android/camera/ui/FilmStripView$ViewItem;->setLeftPosition(I)V

    .line 1757
    :cond_5
    invoke-direct {p0, v1}, Lcom/android/camera/ui/FilmStripView;->removeItem(I)V

    :goto_2
    if-le v1, v0, :cond_a

    .line 1759
    iget-object v2, p0, Lcom/android/camera/ui/FilmStripView;->mViewItem:[Lcom/android/camera/ui/FilmStripView$ViewItem;

    add-int/lit8 v4, v1, -0x1

    aget-object v4, v2, v4

    aput-object v4, v2, v1

    if-eqz v4, :cond_6

    neg-int v2, v3

    int-to-float v2, v2

    .line 1761
    iget v5, p0, Lcom/android/camera/ui/FilmStripView;->mScale:F

    invoke-virtual {v4, v2, v5}, Lcom/android/camera/ui/FilmStripView$ViewItem;->setTranslationX(FF)V

    .line 1762
    iget-object v2, p0, Lcom/android/camera/ui/FilmStripView;->mViewItem:[Lcom/android/camera/ui/FilmStripView$ViewItem;

    aget-object v2, v2, v1

    invoke-direct {p0, v2}, Lcom/android/camera/ui/FilmStripView;->slideViewBack(Lcom/android/camera/ui/FilmStripView$ViewItem;)V

    :cond_6
    add-int/lit8 v1, v1, -0x1

    goto :goto_2

    :cond_7
    add-int/lit8 v0, v0, -0x1

    if-gez v0, :cond_8

    return-void

    .line 1772
    :cond_8
    invoke-direct {p0, v4}, Lcom/android/camera/ui/FilmStripView;->removeItem(I)V

    :goto_3
    if-gt v2, v0, :cond_a

    .line 1774
    iget-object v1, p0, Lcom/android/camera/ui/FilmStripView;->mViewItem:[Lcom/android/camera/ui/FilmStripView$ViewItem;

    aget-object v1, v1, v2

    if-eqz v1, :cond_9

    int-to-float v4, v3

    .line 1775
    iget v5, p0, Lcom/android/camera/ui/FilmStripView;->mScale:F

    invoke-virtual {v1, v4, v5}, Lcom/android/camera/ui/FilmStripView$ViewItem;->setTranslationX(FF)V

    .line 1776
    iget-object v1, p0, Lcom/android/camera/ui/FilmStripView;->mViewItem:[Lcom/android/camera/ui/FilmStripView$ViewItem;

    aget-object v1, v1, v2

    invoke-direct {p0, v1}, Lcom/android/camera/ui/FilmStripView;->slideViewBack(Lcom/android/camera/ui/FilmStripView$ViewItem;)V

    .line 1777
    iget-object v1, p0, Lcom/android/camera/ui/FilmStripView;->mViewItem:[Lcom/android/camera/ui/FilmStripView$ViewItem;

    add-int/lit8 v4, v2, -0x1

    aget-object v5, v1, v2

    aput-object v5, v1, v4

    :cond_9
    add-int/lit8 v2, v2, 0x1

    goto :goto_3

    .line 1782
    :cond_a
    iget-object v1, p0, Lcom/android/camera/ui/FilmStripView;->mViewItem:[Lcom/android/camera/ui/FilmStripView$ViewItem;

    aput-object p1, v1, v0

    .line 1783
    invoke-virtual {p1}, Lcom/android/camera/ui/FilmStripView$ViewItem;->getView()Landroid/view/View;

    move-result-object p1

    const/4 v0, 0x0

    .line 1784
    invoke-virtual {p1, v0}, Landroid/view/View;->setAlpha(F)V

    .line 1785
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getHeight()I

    move-result v1

    div-int/lit8 v1, v1, 0x8

    int-to-float v1, v1

    invoke-virtual {p1, v1}, Landroid/view/View;->setTranslationY(F)V

    .line 1786
    invoke-virtual {p1}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    const/high16 v1, 0x3f800000    # 1.0f

    .line 1787
    invoke-virtual {p1, v1}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    .line 1788
    invoke-virtual {p1, v0}, Landroid/view/ViewPropertyAnimator;->translationY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    iget-object v0, p0, Lcom/android/camera/ui/FilmStripView;->mViewAnimInterpolator:Landroid/animation/TimeInterpolator;

    .line 1789
    invoke-virtual {p1, v0}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    const-wide/16 v0, 0x190

    .line 1790
    invoke-virtual {p1, v0, v1}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    .line 1791
    invoke-virtual {p1}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 1792
    invoke-direct {p0}, Lcom/android/camera/ui/FilmStripView;->adjustChildZOrder()V

    .line 1793
    invoke-virtual {p0}, Landroid/view/ViewGroup;->invalidate()V

    return-void
.end method

.method private updateViewItem(I)V
    .locals 4

    .line 1988
    iget-object v0, p0, Lcom/android/camera/ui/FilmStripView;->mViewItem:[Lcom/android/camera/ui/FilmStripView$ViewItem;

    aget-object v0, v0, p1

    const-string v1, "CAM_FilmStripView"

    if-nez v0, :cond_0

    const-string p0, "trying to update an null item"

    .line 1990
    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 1993
    :cond_0
    invoke-virtual {v0}, Lcom/android/camera/ui/FilmStripView$ViewItem;->getView()Landroid/view/View;

    move-result-object v2

    invoke-virtual {p0, v2}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    .line 1995
    iget-object v2, p0, Lcom/android/camera/ui/FilmStripView;->mDataAdapter:Lcom/android/camera/ui/FilmStripView$DataAdapter;

    invoke-virtual {v0}, Lcom/android/camera/ui/FilmStripView$ViewItem;->getId()I

    move-result v3

    invoke-interface {v2, v3}, Lcom/android/camera/ui/FilmStripView$DataAdapter;->getImageData(I)Lcom/android/camera/ui/FilmStripView$ImageData;

    move-result-object v2

    if-nez v2, :cond_1

    const-string p0, "trying recycle a null item"

    .line 1997
    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 2000
    :cond_1
    invoke-interface {v2}, Lcom/android/camera/ui/FilmStripView$ImageData;->recycle()V

    .line 2002
    invoke-virtual {v0}, Lcom/android/camera/ui/FilmStripView$ViewItem;->getId()I

    move-result v3

    invoke-direct {p0, v3}, Lcom/android/camera/ui/FilmStripView;->buildItemFromData(I)Lcom/android/camera/ui/FilmStripView$ViewItem;

    move-result-object v3

    if-nez v3, :cond_2

    const-string p1, "new item is null"

    .line 2004
    invoke-static {v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 2006
    invoke-interface {v2}, Lcom/android/camera/ui/FilmStripView$ImageData;->prepare()V

    .line 2007
    invoke-virtual {v0}, Lcom/android/camera/ui/FilmStripView$ViewItem;->getView()Landroid/view/View;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    return-void

    .line 2010
    :cond_2
    invoke-virtual {v3, v0}, Lcom/android/camera/ui/FilmStripView$ViewItem;->copyGeometry(Lcom/android/camera/ui/FilmStripView$ViewItem;)V

    .line 2011
    iget-object v0, p0, Lcom/android/camera/ui/FilmStripView;->mViewItem:[Lcom/android/camera/ui/FilmStripView$ViewItem;

    aput-object v3, v0, p1

    .line 2013
    invoke-direct {p0}, Lcom/android/camera/ui/FilmStripView;->clampCenterX()Z

    move-result p1

    .line 2014
    invoke-virtual {p0}, Lcom/android/camera/ui/FilmStripView;->getCurrentId()I

    move-result v0

    invoke-direct {p0, v0}, Lcom/android/camera/ui/FilmStripView;->checkCurrentDataCentered(I)V

    if-eqz p1, :cond_3

    .line 2016
    iget-object p1, p0, Lcom/android/camera/ui/FilmStripView;->mController:Lcom/android/camera/ui/FilmStripView$MyController;

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Lcom/android/camera/ui/FilmStripView$MyController;->stopScrolling(Z)Z

    .line 2018
    :cond_3
    invoke-direct {p0}, Lcom/android/camera/ui/FilmStripView;->adjustChildZOrder()V

    .line 2019
    invoke-virtual {p0}, Landroid/view/ViewGroup;->invalidate()V

    return-void
.end method


# virtual methods
.method public checkSendToModeView(Landroid/view/MotionEvent;)Z
    .locals 0

    .line 1965
    iget-boolean p1, p0, Lcom/android/camera/ui/FilmStripView;->mSendToPreviewMenu:Z

    if-nez p1, :cond_1

    iget-boolean p1, p0, Lcom/android/camera/ui/FilmStripView;->mSendToMenu:Z

    if-nez p1, :cond_1

    iget-object p0, p0, Lcom/android/camera/ui/FilmStripView;->mPreviewGestures:Lcom/android/camera/PreviewGestures;

    if-nez p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    return p0

    :cond_1
    :goto_0
    const/4 p0, 0x1

    return p0
.end method

.method public clearIdList()V
    .locals 1

    .line 1715
    iget-object v0, p0, Lcom/android/camera/ui/FilmStripView;->dataIdList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    .line 1716
    iget-object p0, p0, Lcom/android/camera/ui/FilmStripView;->dataIdList:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->clear()V

    :cond_0
    return-void
.end method

.method protected fitSystemWindows(Landroid/graphics/Rect;)Z
    .locals 0

    .line 893
    invoke-super {p0, p1}, Landroid/view/ViewGroup;->fitSystemWindows(Landroid/graphics/Rect;)Z

    const/4 p0, 0x0

    return p0
.end method

.method public getController()Lcom/android/camera/ui/FilmStripView$Controller;
    .locals 0

    .line 764
    iget-object p0, p0, Lcom/android/camera/ui/FilmStripView;->mController:Lcom/android/camera/ui/FilmStripView$MyController;

    return-object p0
.end method

.method public getCurrentId()I
    .locals 1

    .line 1121
    iget-object p0, p0, Lcom/android/camera/ui/FilmStripView;->mViewItem:[Lcom/android/camera/ui/FilmStripView$ViewItem;

    const/4 v0, 0x2

    aget-object p0, p0, v0

    if-nez p0, :cond_0

    const/4 p0, -0x1

    return p0

    .line 1125
    :cond_0
    invoke-virtual {p0}, Lcom/android/camera/ui/FilmStripView$ViewItem;->getId()I

    move-result p0

    return p0
.end method

.method public getDataIdList()[J
    .locals 4

    .line 1703
    iget-object v0, p0, Lcom/android/camera/ui/FilmStripView;->dataIdList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    new-array v0, v0, [J

    const/4 v1, 0x0

    .line 1704
    :goto_0
    iget-object v2, p0, Lcom/android/camera/ui/FilmStripView;->dataIdList:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_0

    .line 1705
    iget-object v2, p0, Lcom/android/camera/ui/FilmStripView;->dataIdList:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Long;

    invoke-virtual {v2}, Ljava/lang/Long;->longValue()J

    move-result-wide v2

    aput-wide v2, v0, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-object v0
.end method

.method public getDataIdList2()Ljava/util/List;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation

    .line 1700
    iget-object p0, p0, Lcom/android/camera/ui/FilmStripView;->dataIdList:Ljava/util/List;

    return-object p0
.end method

.method public inCameraFullscreen()Z
    .locals 2

    const/4 v0, 0x0

    .line 1880
    invoke-direct {p0, v0}, Lcom/android/camera/ui/FilmStripView;->isDataAtCenter(I)Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-virtual {p0}, Lcom/android/camera/ui/FilmStripView;->inFullScreen()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 1881
    invoke-direct {p0}, Lcom/android/camera/ui/FilmStripView;->getCurrentViewType()I

    move-result p0

    const/4 v1, 0x1

    if-ne p0, v1, :cond_0

    move v0, v1

    :cond_0
    return v0
.end method

.method public inFilmStrip()Z
    .locals 2

    .line 1868
    iget v0, p0, Lcom/android/camera/ui/FilmStripView;->mScale:F

    const/high16 v1, 0x3f000000    # 0.5f

    cmpl-float v0, v0, v1

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Lcom/android/camera/ui/FilmStripView;->isCameraPreview()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {p0}, Lcom/android/camera/ui/FilmStripView;->inFullScreen()Z

    move-result p0

    if-eqz p0, :cond_0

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

.method public inFullScreen()Z
    .locals 1

    .line 1872
    iget p0, p0, Lcom/android/camera/ui/FilmStripView;->mScale:F

    const/high16 v0, 0x3f800000    # 1.0f

    cmpl-float p0, p0, v0

    if-nez p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public isCameraPreview()Z
    .locals 1

    .line 1876
    invoke-direct {p0}, Lcom/android/camera/ui/FilmStripView;->getCurrentViewType()I

    move-result p0

    const/4 v0, 0x1

    if-ne p0, v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public onDraw(Landroid/graphics/Canvas;)V
    .locals 1

    const/4 v0, 0x0

    .line 1471
    invoke-direct {p0, v0}, Lcom/android/camera/ui/FilmStripView;->layoutViewItems(Z)V

    .line 1472
    invoke-super {p0, p1}, Landroid/view/ViewGroup;->onDraw(Landroid/graphics/Canvas;)V

    return-void
.end method

.method public onEdit()V
    .locals 2

    .line 1101
    iget-object v0, p0, Lcom/android/camera/ui/FilmStripView;->mDataAdapter:Lcom/android/camera/ui/FilmStripView$DataAdapter;

    invoke-virtual {p0}, Lcom/android/camera/ui/FilmStripView;->getCurrentId()I

    move-result v1

    invoke-interface {v0, v1}, Lcom/android/camera/ui/FilmStripView$DataAdapter;->getImageData(I)Lcom/android/camera/ui/FilmStripView$ImageData;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 1102
    instance-of v1, v0, Lcom/android/camera/data/LocalData;

    if-nez v1, :cond_0

    goto :goto_0

    .line 1105
    :cond_0
    iget-object p0, p0, Lcom/android/camera/ui/FilmStripView;->mActivity:Lcom/android/camera/CameraActivity;

    check-cast v0, Lcom/android/camera/data/LocalData;

    invoke-virtual {p0, v0}, Lcom/android/camera/CameraActivity;->launchEditor(Lcom/android/camera/data/LocalData;)V

    :cond_1
    :goto_0
    return-void
.end method

.method public onInterceptTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 6

    .line 1894
    iget-object v0, p0, Lcom/android/camera/ui/FilmStripView;->mActivity:Lcom/android/camera/CameraActivity;

    iget-boolean v1, v0, Lcom/android/camera/CameraActivity;->mSwipIntercept:Z

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    return v2

    .line 1896
    :cond_0
    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result v0

    const/16 v1, 0x15

    if-eq v0, v1, :cond_e

    iget-object v0, p0, Lcom/android/camera/ui/FilmStripView;->mActivity:Lcom/android/camera/CameraActivity;

    .line 1897
    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result v0

    const/16 v1, 0x23

    if-ne v0, v1, :cond_1

    goto/16 :goto_1

    .line 1900
    :cond_1
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    .line 1901
    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    .line 1902
    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    .line 1903
    invoke-virtual {p0}, Lcom/android/camera/ui/FilmStripView;->inFullScreen()Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_d

    iget-object v0, p0, Lcom/android/camera/ui/FilmStripView;->mController:Lcom/android/camera/ui/FilmStripView$MyController;

    invoke-virtual {v0}, Lcom/android/camera/ui/FilmStripView$MyController;->isScrolling()Z

    move-result v0

    if-eqz v0, :cond_2

    goto/16 :goto_0

    .line 1906
    :cond_2
    iput-boolean v2, p0, Lcom/android/camera/ui/FilmStripView;->initialClampX:Z

    .line 1907
    iget-object v0, p0, Lcom/android/camera/ui/FilmStripView;->mGestureRecognizer:Lcom/android/camera/ui/FilmStripGestureRecognizer;

    invoke-virtual {v0, p1}, Lcom/android/camera/ui/FilmStripGestureRecognizer;->onTouchEvent(Landroid/view/MotionEvent;)V

    .line 1908
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    const/4 v3, 0x2

    if-nez v0, :cond_8

    .line 1909
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawX()F

    move-result v0

    float-to-int v0, v0

    .line 1910
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawY()F

    move-result v4

    float-to-int v4, v4

    .line 1911
    iget-object v5, p0, Lcom/android/camera/ui/FilmStripView;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v5}, Lcom/android/camera/CameraActivity;->getCameraUI()Lcom/android/camera/CameraUI;

    move-result-object v5

    invoke-virtual {v5}, Lcom/android/camera/CameraUI;->isControlPanelShow()Z

    move-result v5

    if-eqz v5, :cond_6

    .line 1912
    iget-object v5, p0, Lcom/android/camera/ui/FilmStripView;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v5}, Lcom/android/camera/CameraActivity;->getCameraUI()Lcom/android/camera/CameraUI;

    move-result-object v5

    invoke-virtual {v5, v0, v4}, Lcom/android/camera/CameraUI;->isTouchingCtrlPanelSetting(II)Z

    move-result v5

    if-nez v5, :cond_5

    .line 1913
    iget-object p1, p0, Lcom/android/camera/ui/FilmStripView;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {p1}, Lcom/android/camera/CameraActivity;->getCameraUI()Lcom/android/camera/CameraUI;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/camera/CameraUI;->getControlPanelLeft()I

    move-result p1

    if-le v0, p1, :cond_3

    iget-object p1, p0, Lcom/android/camera/ui/FilmStripView;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {p1}, Lcom/android/camera/CameraActivity;->getCameraUI()Lcom/android/camera/CameraUI;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/camera/CameraUI;->getControlPanelRight()I

    move-result p1

    if-ge v0, p1, :cond_3

    iget-object p1, p0, Lcom/android/camera/ui/FilmStripView;->mActivity:Lcom/android/camera/CameraActivity;

    .line 1914
    invoke-virtual {p1}, Lcom/android/camera/CameraActivity;->getCameraUI()Lcom/android/camera/CameraUI;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/camera/CameraUI;->getControlPanelTop()I

    move-result p1

    if-le v4, p1, :cond_3

    iget-object p1, p0, Lcom/android/camera/ui/FilmStripView;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {p1}, Lcom/android/camera/CameraActivity;->getCameraUI()Lcom/android/camera/CameraUI;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/camera/CameraUI;->getControlPanelBottom()I

    move-result p1

    if-lt v4, p1, :cond_4

    .line 1915
    :cond_3
    iget-object p0, p0, Lcom/android/camera/ui/FilmStripView;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getCameraUI()Lcom/android/camera/CameraUI;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/camera/CameraUI;->hideControlPanel()Z

    :cond_4
    return v2

    :cond_5
    const-string v0, "CAM_FilmStripView"

    const-string v4, "touch ControlPanel settings, no need to hideControlPanel"

    .line 1919
    invoke-static {v0, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1922
    :cond_6
    iput v2, p0, Lcom/android/camera/ui/FilmStripView;->mCountOfTwoPointer:I

    .line 1923
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    float-to-int v0, v0

    iput v0, p0, Lcom/android/camera/ui/FilmStripView;->mStartX:I

    .line 1924
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v0

    float-to-int v0, v0

    iput v0, p0, Lcom/android/camera/ui/FilmStripView;->mStartY:I

    .line 1925
    iput-boolean v1, p0, Lcom/android/camera/ui/FilmStripView;->mCheckToIntercept:Z

    .line 1926
    invoke-static {p1}, Landroid/view/MotionEvent;->obtain(Landroid/view/MotionEvent;)Landroid/view/MotionEvent;

    move-result-object p1

    iput-object p1, p0, Lcom/android/camera/ui/FilmStripView;->mDown:Landroid/view/MotionEvent;

    .line 1927
    iget-object p1, p0, Lcom/android/camera/ui/FilmStripView;->mViewItem:[Lcom/android/camera/ui/FilmStripView$ViewItem;

    aget-object p1, p1, v3

    if-eqz p1, :cond_7

    .line 1929
    iget-object v0, p0, Lcom/android/camera/ui/FilmStripView;->mDataAdapter:Lcom/android/camera/ui/FilmStripView$DataAdapter;

    invoke-virtual {p1}, Lcom/android/camera/ui/FilmStripView$ViewItem;->getId()I

    move-result p1

    invoke-interface {v0, p1}, Lcom/android/camera/ui/FilmStripView$DataAdapter;->canSwipeInFullScreen(I)Z

    move-result p1

    if-nez p1, :cond_7

    .line 1930
    iput-boolean v2, p0, Lcom/android/camera/ui/FilmStripView;->mCheckToIntercept:Z

    :cond_7
    return v2

    .line 1933
    :cond_8
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    const/4 v1, 0x5

    if-ne v0, v1, :cond_9

    .line 1935
    iput-boolean v2, p0, Lcom/android/camera/ui/FilmStripView;->mCheckToIntercept:Z

    return v2

    .line 1938
    :cond_9
    iget-boolean v0, p0, Lcom/android/camera/ui/FilmStripView;->mCheckToIntercept:Z

    if-nez v0, :cond_a

    return v2

    .line 1941
    :cond_a
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getEventTime()J

    move-result-wide v0

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getDownTime()J

    move-result-wide v4

    sub-long/2addr v0, v4

    const-wide/16 v4, 0x1f4

    cmp-long v0, v0, v4

    if-lez v0, :cond_b

    return v2

    .line 1944
    :cond_b
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    iget-object v1, p0, Lcom/android/camera/ui/FilmStripView;->mDown:Landroid/view/MotionEvent;

    invoke-virtual {v1}, Landroid/view/MotionEvent;->getX()F

    move-result v1

    sub-float/2addr v0, v1

    float-to-int v0, v0

    .line 1945
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v1

    iget-object v4, p0, Lcom/android/camera/ui/FilmStripView;->mDown:Landroid/view/MotionEvent;

    invoke-virtual {v4}, Landroid/view/MotionEvent;->getY()F

    move-result v4

    sub-float/2addr v1, v4

    float-to-int v1, v1

    .line 1946
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result p1

    if-ne p1, v3, :cond_c

    iget p0, p0, Lcom/android/camera/ui/FilmStripView;->mSlop:I

    mul-int/lit8 p0, p0, -0x1

    if-ge v0, p0, :cond_c

    .line 1949
    invoke-static {v0}, Ljava/lang/Math;->abs(I)I

    invoke-static {v1}, Ljava/lang/Math;->abs(I)I

    :cond_c
    return v2

    :cond_d
    :goto_0
    return v1

    :cond_e
    :goto_1
    return v2
.end method

.method protected onLayout(ZIIII)V
    .locals 1

    .line 1477
    iget-object v0, p0, Lcom/android/camera/ui/FilmStripView;->mDrawArea:Landroid/graphics/Rect;

    iput p2, v0, Landroid/graphics/Rect;->left:I

    .line 1478
    iput p3, v0, Landroid/graphics/Rect;->top:I

    .line 1479
    iput p4, v0, Landroid/graphics/Rect;->right:I

    .line 1480
    iput p5, v0, Landroid/graphics/Rect;->bottom:I

    .line 1481
    iget-object v0, p0, Lcom/android/camera/ui/FilmStripView;->mZoomView:Lcom/android/camera/ui/ZoomView;

    invoke-virtual {v0, p2, p3, p4, p5}, Landroid/widget/ImageView;->layout(IIII)V

    .line 1484
    iget-object p2, p0, Lcom/android/camera/ui/FilmStripView;->mController:Lcom/android/camera/ui/FilmStripView$MyController;

    invoke-virtual {p2}, Lcom/android/camera/ui/FilmStripView$MyController;->isZoomStarted()Z

    move-result p2

    if-eqz p2, :cond_0

    if-eqz p1, :cond_1

    .line 1485
    :cond_0
    invoke-direct {p0}, Lcom/android/camera/ui/FilmStripView;->resetZoomView()V

    .line 1486
    invoke-direct {p0, p1}, Lcom/android/camera/ui/FilmStripView;->layoutViewItems(Z)V

    :cond_1
    return-void
.end method

.method protected onMeasure(II)V
    .locals 6

    .line 862
    invoke-super {p0, p1, p2}, Landroid/view/ViewGroup;->onMeasure(II)V

    .line 863
    invoke-virtual {p0, p1, p2}, Landroid/view/ViewGroup;->setMeasuredDimension(II)V

    .line 864
    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result v0

    .line 865
    invoke-static {p2}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result v1

    if-eqz v0, :cond_4

    if-nez v1, :cond_0

    goto :goto_1

    .line 871
    :cond_0
    iget-object v2, p0, Lcom/android/camera/ui/FilmStripView;->mDataAdapter:Lcom/android/camera/ui/FilmStripView$DataAdapter;

    if-eqz v2, :cond_1

    .line 872
    invoke-interface {v2, v0, v1}, Lcom/android/camera/ui/FilmStripView$DataAdapter;->suggestViewSizeBound(II)V

    .line 875
    :cond_1
    iget-object v2, p0, Lcom/android/camera/ui/FilmStripView;->mViewItem:[Lcom/android/camera/ui/FilmStripView$ViewItem;

    array-length v3, v2

    const/4 v4, 0x0

    :goto_0
    if-ge v4, v3, :cond_3

    aget-object v5, v2, v4

    if-eqz v5, :cond_2

    .line 877
    invoke-direct {p0, v5, v0, v1}, Lcom/android/camera/ui/FilmStripView;->measureViewItem(Lcom/android/camera/ui/FilmStripView$ViewItem;II)V

    :cond_2
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 880
    :cond_3
    invoke-direct {p0}, Lcom/android/camera/ui/FilmStripView;->clampCenterX()Z

    .line 882
    iget-object p0, p0, Lcom/android/camera/ui/FilmStripView;->mZoomView:Lcom/android/camera/ui/ZoomView;

    const/high16 v0, 0x40000000    # 2.0f

    .line 883
    invoke-static {p1, v0}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result p1

    .line 885
    invoke-static {p2, v0}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result p2

    .line 882
    invoke-virtual {p0, p1, p2}, Landroid/widget/ImageView;->measure(II)V

    :cond_4
    :goto_1
    return-void
.end method

.method public onTinyPlanet()V
    .locals 1

    .line 1110
    iget-object v0, p0, Lcom/android/camera/ui/FilmStripView;->mDataAdapter:Lcom/android/camera/ui/FilmStripView$DataAdapter;

    invoke-virtual {p0}, Lcom/android/camera/ui/FilmStripView;->getCurrentId()I

    move-result p0

    invoke-interface {v0, p0}, Lcom/android/camera/ui/FilmStripView$DataAdapter;->getImageData(I)Lcom/android/camera/ui/FilmStripView$ImageData;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 1111
    instance-of p0, p0, Lcom/android/camera/data/LocalData;

    :cond_0
    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 1

    .line 1959
    invoke-virtual {p0}, Lcom/android/camera/ui/FilmStripView;->isCameraPreview()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p0, 0x0

    return p0

    .line 1960
    :cond_0
    iget-object p0, p0, Lcom/android/camera/ui/FilmStripView;->mGestureRecognizer:Lcom/android/camera/ui/FilmStripGestureRecognizer;

    invoke-virtual {p0, p1}, Lcom/android/camera/ui/FilmStripGestureRecognizer;->onTouchEvent(Landroid/view/MotionEvent;)V

    const/4 p0, 0x1

    return p0
.end method

.method public onViewPhotoSphere()V
    .locals 2

    .line 1093
    iget-object v0, p0, Lcom/android/camera/ui/FilmStripView;->mViewItem:[Lcom/android/camera/ui/FilmStripView$ViewItem;

    const/4 v1, 0x2

    aget-object v0, v0, v1

    if-eqz v0, :cond_0

    .line 1095
    iget-object v1, p0, Lcom/android/camera/ui/FilmStripView;->mDataAdapter:Lcom/android/camera/ui/FilmStripView$DataAdapter;

    invoke-virtual {v0}, Lcom/android/camera/ui/FilmStripView$ViewItem;->getId()I

    move-result v0

    invoke-interface {v1, v0}, Lcom/android/camera/ui/FilmStripView$DataAdapter;->getImageData(I)Lcom/android/camera/ui/FilmStripView$ImageData;

    move-result-object v0

    iget-object p0, p0, Lcom/android/camera/ui/FilmStripView;->mPanoramaViewHelper:Lcom/android/camera/util/PhotoSphereHelper$PanoramaViewHelper;

    invoke-interface {v0, p0}, Lcom/android/camera/ui/FilmStripView$ImageData;->viewPhotoSphere(Lcom/android/camera/util/PhotoSphereHelper$PanoramaViewHelper;)V

    :cond_0
    return-void
.end method

.method public sendToModeView(Landroid/view/MotionEvent;)Z
    .locals 3

    .line 1971
    iget-object v0, p0, Lcom/android/camera/ui/FilmStripView;->mPreviewGestures:Lcom/android/camera/PreviewGestures;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 1974
    :cond_0
    iget-boolean v0, p0, Lcom/android/camera/ui/FilmStripView;->mReset:Z

    if-eqz v0, :cond_1

    .line 1975
    iput-boolean v1, p0, Lcom/android/camera/ui/FilmStripView;->mSendToPreviewMenu:Z

    .line 1976
    iput-boolean v1, p0, Lcom/android/camera/ui/FilmStripView;->mSendToMenu:Z

    .line 1977
    iput-boolean v1, p0, Lcom/android/camera/ui/FilmStripView;->mReset:Z

    .line 1979
    :cond_1
    iget-boolean v0, p0, Lcom/android/camera/ui/FilmStripView;->mSendToPreviewMenu:Z

    if-nez v0, :cond_2

    iget-boolean v0, p0, Lcom/android/camera/ui/FilmStripView;->mSendToMenu:Z

    if-eqz v0, :cond_4

    .line 1980
    :cond_2
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    const/4 v2, 0x1

    if-eq v2, v0, :cond_3

    const/4 v0, 0x3

    .line 1981
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result p1

    if-ne v0, p1, :cond_4

    .line 1982
    :cond_3
    iput-boolean v2, p0, Lcom/android/camera/ui/FilmStripView;->mReset:Z

    :cond_4
    return v1
.end method

.method public setDataAdapter(Lcom/android/camera/ui/FilmStripView$DataAdapter;)V
    .locals 2

    .line 1797
    iput-object p1, p0, Lcom/android/camera/ui/FilmStripView;->mDataAdapter:Lcom/android/camera/ui/FilmStripView$DataAdapter;

    .line 1798
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getMeasuredWidth()I

    move-result v0

    invoke-virtual {p0}, Landroid/view/ViewGroup;->getMeasuredHeight()I

    move-result v1

    invoke-interface {p1, v0, v1}, Lcom/android/camera/ui/FilmStripView$DataAdapter;->suggestViewSizeBound(II)V

    .line 1799
    iget-object p1, p0, Lcom/android/camera/ui/FilmStripView;->mDataAdapter:Lcom/android/camera/ui/FilmStripView$DataAdapter;

    new-instance v0, Lcom/android/camera/ui/FilmStripView$4;

    invoke-direct {v0, p0}, Lcom/android/camera/ui/FilmStripView$4;-><init>(Lcom/android/camera/ui/FilmStripView;)V

    invoke-interface {p1, v0}, Lcom/android/camera/ui/FilmStripView$DataAdapter;->setListener(Lcom/android/camera/ui/FilmStripView$DataAdapter$Listener;)V

    return-void
.end method

.method public setListener(Lcom/android/camera/ui/FilmStripView$Listener;)V
    .locals 0

    .line 768
    iput-object p1, p0, Lcom/android/camera/ui/FilmStripView;->mListener:Lcom/android/camera/ui/FilmStripView$Listener;

    return-void
.end method

.method public setPanoramaViewHelper(Lcom/android/camera/util/PhotoSphereHelper$PanoramaViewHelper;)V
    .locals 0

    .line 779
    iput-object p1, p0, Lcom/android/camera/ui/FilmStripView;->mPanoramaViewHelper:Lcom/android/camera/util/PhotoSphereHelper$PanoramaViewHelper;

    return-void
.end method

.method public setPreviewGestures(Lcom/android/camera/PreviewGestures;)V
    .locals 0

    .line 755
    iput-object p1, p0, Lcom/android/camera/ui/FilmStripView;->mPreviewGestures:Lcom/android/camera/PreviewGestures;

    return-void
.end method

.method public setRenderOverlay(Lcom/android/camera/ui/RenderOverlay;)V
    .locals 0

    .line 752
    iput-object p1, p0, Lcom/android/camera/ui/FilmStripView;->mRenderOverlay:Lcom/android/camera/ui/RenderOverlay;

    return-void
.end method

.method public setViewGap(I)V
    .locals 0

    .line 772
    iput p1, p0, Lcom/android/camera/ui/FilmStripView;->mViewGap:I

    return-void
.end method
