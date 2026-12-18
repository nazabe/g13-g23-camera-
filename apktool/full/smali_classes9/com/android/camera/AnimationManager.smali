.class public Lcom/android/camera/AnimationManager;
.super Ljava/lang/Object;
.source "AnimationManager.java"

# interfaces
.implements Lcom/android/camera/ui/ModeTabRecyclerView$OnSwitchModeListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/camera/AnimationManager$MyHandler;,
        Lcom/android/camera/AnimationManager$PreviewCoverViewOutlineProvider;,
        Lcom/android/camera/AnimationManager$SmoothScrollLayoutManager;,
        Lcom/android/camera/AnimationManager$SpacesItemDecoration;,
        Lcom/android/camera/AnimationManager$RecyclerviewAdapter;,
        Lcom/android/camera/AnimationManager$DisplayEndView;,
        Lcom/android/camera/AnimationManager$CompleteSwitchAnimationTask;,
        Lcom/android/camera/AnimationManager$DisplayNextView;
    }
.end annotation


# static fields
.field public static DCIM:Ljava/lang/String; = null

.field public static final FLASH_ALPHA_END:F = 0.0f

.field public static final FLASH_ALPHA_START:F = 0.8f

.field public static final FLASH_DURATION:I = 0xa

.field public static final HIDE_COVER_DELAY:I = 0x1770

.field private static final HIDE_PREVIEW_COVER:I = 0xcb

.field private static final HIDE_PREVIEW_COVER_NEW:I = 0x1

.field private static final HIDE_THUMBNAIL_PREVIEW_COVER:I = 0xcd

.field public static final HOLD_DURATION:I = 0x9c4

.field private static final MSG_DO_ONLAYOUT:I = 0x2

.field private static final RATIO_16_9:F = 1.7777778f

.field private static final RATIO_4_3:F = 1.3333334f

.field private static final RATIO_FULL:F = 2.2222223f

.field public static ROOT_DIR:Ljava/lang/String; = null

.field public static final SHRINK_DURATION:I = 0x190

.field public static final SLIDE_DURATION:I = 0x44c

.field private static final TAG:Ljava/lang/String; = "CAM_AnimationManager"

.field private static final THUMBNAIL_PREVIEW_COVER_SHOW_TIME:I = 0x1388

.field public static mScreenHeight:I

.field public static mScreenWidth:I

.field private static modeTab:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/Integer;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private ANIM_DURATION:I

.field private SWITCH_ANIM_DURATION:I

.field private adapter:Lcom/android/camera/AnimationManager$RecyclerviewAdapter;

.field private count:I

.field private firstLines:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private firstList:[I

.field private firstTabLines:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private isFirstOpenCamera:Z

.field private isSmallTabMode:Ljava/lang/Boolean;

.field private mAlpha:F

.field public mAspectRatio:F

.field private mBottomBlockerParams:Landroid/widget/FrameLayout$LayoutParams;

.field private mCameraActivity:Lcom/android/camera/CameraActivity;

.field private mCameraId:I

.field private mCameraRootFrame:Landroid/widget/FrameLayout;

.field private mCaptureAnimator:Landroid/animation/AnimatorSet;

.field private mCenterPoint:Landroid/graphics/Point;

.field private mChildTextView:Landroid/widget/TextView;

.field private mColorTextWhite:I

.field private mColorTextYellow:I

.field mCount:I

.field private mCurrentCenterIndex:I

.field private mCurrentTagId:I

.field private mFirstDraws:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/android/camera/ui/tabedit/CameraTabEditDraw;",
            ">;"
        }
    .end annotation
.end field

.field private mFirstLength:I

.field private mFirstList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/android/camera/ui/tabedit/CameraTabModeBean;",
            ">;"
        }
    .end annotation
.end field

.field public mFirstLocated:Z

.field private mFirstModeList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private mFlashAnim:Landroid/animation/ObjectAnimator;

.field private mFootItemsWidth:I

.field private mHandler:Lcom/android/camera/AnimationManager$MyHandler;

.field private mHeadItemsWidth:I

.field private mHideAnimationListener:Landroid/animation/Animator$AnimatorListener;

.field private mHideCoverInAnimListener:Z

.field private mIsShowFirstPreviewBlur:Z

.field public mLastBottomMargin:I

.field public mLastTextureViewHeight:I

.field public mLastTopMargin:I

.field private mModeIdList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private mModeNameList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private mModeTabItemWidth:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field public mModuleIndex:I

.field private mModuleSwitchAnimListener:Landroid/animation/Animator$AnimatorListener;

.field private mNavigationBlockerParams:Landroid/widget/FrameLayout$LayoutParams;

.field public mNextBottomMargin:I

.field public mNextNavigationMargin:I

.field public mNextTextureViewHeight:I

.field public mNextTopMargin:I

.field private mParams:Landroid/widget/FrameLayout$LayoutParams;

.field public mPivotValue:F

.field public mPreviewBackgroundThumbnail:Landroid/widget/ImageView;

.field public mPreviewBackgroundThumbnailParent:Landroid/widget/FrameLayout;

.field private mPreviewCover:Landroid/widget/ImageView;

.field private mPreviewCover2:Landroid/widget/ImageView;

.field private mPreviewCoverBlack:Landroid/widget/ImageView;

.field private mPreviewCoverBlurBitmap:Landroid/graphics/Bitmap;

.field public mPreviewCoverParent:Landroid/widget/FrameLayout;

.field public mPreviewCoverThumbnail:Landroid/widget/ImageView;

.field public mPreviewCoverThumbnailTips:Landroid/widget/TextView;

.field private mPreviewCoverViewOutlineProvider:Lcom/android/camera/AnimationManager$PreviewCoverViewOutlineProvider;

.field public mScaleValue:F

.field private mShowAnimationListener:Landroid/animation/Animator$AnimatorListener;

.field private mSmallTabModeId:I

.field private mStartingAnim:Z

.field private mTabContainer:Lcom/android/camera/ui/ModeTabRecyclerView;

.field private mTabTextViews:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/widget/TextView;",
            ">;"
        }
    .end annotation
.end field

.field public mTempLastHeight:I

.field private mTopBlockerParams:Landroid/widget/FrameLayout$LayoutParams;

.field private mode_strip:Landroid/widget/TextView;

.field private moreList:[I

.field private moreTabLines:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private switchCameraAnimStarted:Z

.field private tabModeListIds:[I

.field private tabModeListNames:[Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 161
    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->toString()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/android/camera/AnimationManager;->ROOT_DIR:Ljava/lang/String;

    .line 162
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v1, Lcom/android/camera/AnimationManager;->ROOT_DIR:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "/system/tmp"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/android/camera/AnimationManager;->DCIM:Ljava/lang/String;

    const/16 v0, 0x2d0

    .line 164
    sput v0, Lcom/android/camera/AnimationManager;->mScreenWidth:I

    const/16 v0, 0x5dc

    .line 165
    sput v0, Lcom/android/camera/AnimationManager;->mScreenHeight:I

    .line 1462
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcom/android/camera/AnimationManager;->modeTab:Ljava/util/HashMap;

    return-void
.end method

.method public constructor <init>(Lcom/android/camera/CameraActivity;)V
    .locals 3

    .line 213
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 122
    iput-boolean v0, p0, Lcom/android/camera/AnimationManager;->mFirstLocated:Z

    .line 124
    iput v0, p0, Lcom/android/camera/AnimationManager;->mCurrentTagId:I

    const/16 v1, 0xa

    new-array v2, v1, [I

    .line 125
    iput-object v2, p0, Lcom/android/camera/AnimationManager;->tabModeListIds:[I

    new-array v2, v1, [I

    .line 126
    iput-object v2, p0, Lcom/android/camera/AnimationManager;->firstList:[I

    new-array v2, v1, [I

    .line 127
    iput-object v2, p0, Lcom/android/camera/AnimationManager;->moreList:[I

    new-array v1, v1, [Ljava/lang/String;

    .line 129
    iput-object v1, p0, Lcom/android/camera/AnimationManager;->tabModeListNames:[Ljava/lang/String;

    .line 134
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lcom/android/camera/AnimationManager;->mTabTextViews:Ljava/util/List;

    .line 135
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lcom/android/camera/AnimationManager;->mModeNameList:Ljava/util/List;

    .line 136
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lcom/android/camera/AnimationManager;->mModeIdList:Ljava/util/List;

    .line 137
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lcom/android/camera/AnimationManager;->mFirstModeList:Ljava/util/List;

    .line 138
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lcom/android/camera/AnimationManager;->firstLines:Ljava/util/List;

    .line 139
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lcom/android/camera/AnimationManager;->firstTabLines:Ljava/util/List;

    .line 140
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lcom/android/camera/AnimationManager;->moreTabLines:Ljava/util/List;

    .line 141
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lcom/android/camera/AnimationManager;->mFirstList:Ljava/util/List;

    .line 142
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lcom/android/camera/AnimationManager;->mFirstDraws:Ljava/util/List;

    .line 143
    iput v0, p0, Lcom/android/camera/AnimationManager;->mCurrentCenterIndex:I

    .line 149
    iput v0, p0, Lcom/android/camera/AnimationManager;->mCameraId:I

    .line 158
    iput-boolean v0, p0, Lcom/android/camera/AnimationManager;->mIsShowFirstPreviewBlur:Z

    .line 160
    iput-boolean v0, p0, Lcom/android/camera/AnimationManager;->switchCameraAnimStarted:Z

    .line 167
    iput v0, p0, Lcom/android/camera/AnimationManager;->mLastTextureViewHeight:I

    .line 168
    iput v0, p0, Lcom/android/camera/AnimationManager;->mTempLastHeight:I

    .line 169
    iput v0, p0, Lcom/android/camera/AnimationManager;->mLastTopMargin:I

    .line 170
    iput v0, p0, Lcom/android/camera/AnimationManager;->mLastBottomMargin:I

    .line 172
    iput v0, p0, Lcom/android/camera/AnimationManager;->mNextTextureViewHeight:I

    .line 173
    iput v0, p0, Lcom/android/camera/AnimationManager;->mNextTopMargin:I

    .line 174
    iput v0, p0, Lcom/android/camera/AnimationManager;->mNextBottomMargin:I

    .line 175
    iput v0, p0, Lcom/android/camera/AnimationManager;->mNextNavigationMargin:I

    .line 177
    iput v0, p0, Lcom/android/camera/AnimationManager;->mModuleIndex:I

    const v1, 0x3faaaaab

    .line 178
    iput v1, p0, Lcom/android/camera/AnimationManager;->mAspectRatio:F

    const/4 v1, 0x0

    .line 179
    iput v1, p0, Lcom/android/camera/AnimationManager;->mScaleValue:F

    .line 180
    iput v1, p0, Lcom/android/camera/AnimationManager;->mPivotValue:F

    const/high16 v1, 0x3f800000    # 1.0f

    .line 181
    iput v1, p0, Lcom/android/camera/AnimationManager;->mAlpha:F

    const/16 v1, 0x17c

    .line 183
    iput v1, p0, Lcom/android/camera/AnimationManager;->ANIM_DURATION:I

    const/16 v1, 0xc8

    .line 185
    iput v1, p0, Lcom/android/camera/AnimationManager;->SWITCH_ANIM_DURATION:I

    .line 187
    iput v0, p0, Lcom/android/camera/AnimationManager;->count:I

    .line 188
    iput-boolean v0, p0, Lcom/android/camera/AnimationManager;->mStartingAnim:Z

    .line 189
    iput-boolean v0, p0, Lcom/android/camera/AnimationManager;->mHideCoverInAnimListener:Z

    .line 196
    iput v0, p0, Lcom/android/camera/AnimationManager;->mCount:I

    .line 206
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/android/camera/AnimationManager;->mModeTabItemWidth:Ljava/util/List;

    .line 209
    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    iput-object v0, p0, Lcom/android/camera/AnimationManager;->isSmallTabMode:Ljava/lang/Boolean;

    const/4 v0, 0x1

    .line 211
    iput-boolean v0, p0, Lcom/android/camera/AnimationManager;->isFirstOpenCamera:Z

    .line 214
    iput-object p1, p0, Lcom/android/camera/AnimationManager;->mCameraActivity:Lcom/android/camera/CameraActivity;

    .line 215
    new-instance p1, Lcom/android/camera/AnimationManager$MyHandler;

    invoke-direct {p1, p0}, Lcom/android/camera/AnimationManager$MyHandler;-><init>(Lcom/android/camera/AnimationManager;)V

    iput-object p1, p0, Lcom/android/camera/AnimationManager;->mHandler:Lcom/android/camera/AnimationManager$MyHandler;

    .line 216
    iget-object p1, p0, Lcom/android/camera/AnimationManager;->mCameraActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {p1}, Lcom/android/camera/CameraActivity;->getScreenHeight()I

    move-result p1

    sput p1, Lcom/android/camera/AnimationManager;->mScreenHeight:I

    .line 217
    iget-object p1, p0, Lcom/android/camera/AnimationManager;->mCameraActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {p1}, Lcom/android/camera/CameraActivity;->getScreenWidth()I

    move-result p1

    sput p1, Lcom/android/camera/AnimationManager;->mScreenWidth:I

    .line 218
    iget-object p1, p0, Lcom/android/camera/AnimationManager;->mCameraActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {p1}, Lcom/android/camera/CameraActivity;->getPreviewCoverParent()Landroid/widget/FrameLayout;

    move-result-object p1

    iput-object p1, p0, Lcom/android/camera/AnimationManager;->mPreviewCoverParent:Landroid/widget/FrameLayout;

    .line 219
    iget-object p1, p0, Lcom/android/camera/AnimationManager;->mCameraActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {p1}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const v0, 0x7f0602f7

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getColor(I)I

    move-result p1

    iput p1, p0, Lcom/android/camera/AnimationManager;->mColorTextWhite:I

    .line 221
    iget-object p1, p0, Lcom/android/camera/AnimationManager;->mCameraActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {p1}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const v0, 0x7f0602f3

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getColor(I)I

    move-result p1

    iput p1, p0, Lcom/android/camera/AnimationManager;->mColorTextYellow:I

    .line 222
    invoke-direct {p0}, Lcom/android/camera/AnimationManager;->initModuleSwitchAnimListener()V

    .line 223
    new-instance p1, Lcom/android/camera/AnimationManager$PreviewCoverViewOutlineProvider;

    const/high16 v0, 0x41c00000    # 24.0f

    invoke-direct {p1, p0, v0}, Lcom/android/camera/AnimationManager$PreviewCoverViewOutlineProvider;-><init>(Lcom/android/camera/AnimationManager;F)V

    iput-object p1, p0, Lcom/android/camera/AnimationManager;->mPreviewCoverViewOutlineProvider:Lcom/android/camera/AnimationManager$PreviewCoverViewOutlineProvider;

    return-void
.end method

.method static synthetic access$000(Lcom/android/camera/AnimationManager;)Z
    .locals 0

    .line 98
    iget-boolean p0, p0, Lcom/android/camera/AnimationManager;->mStartingAnim:Z

    return p0
.end method

.method static synthetic access$002(Lcom/android/camera/AnimationManager;Z)Z
    .locals 0

    .line 98
    iput-boolean p1, p0, Lcom/android/camera/AnimationManager;->mStartingAnim:Z

    return p1
.end method

.method static synthetic access$1000(Lcom/android/camera/AnimationManager;)I
    .locals 0

    .line 98
    iget p0, p0, Lcom/android/camera/AnimationManager;->SWITCH_ANIM_DURATION:I

    return p0
.end method

.method static synthetic access$102(Lcom/android/camera/AnimationManager;Z)Z
    .locals 0

    .line 98
    iput-boolean p1, p0, Lcom/android/camera/AnimationManager;->switchCameraAnimStarted:Z

    return p1
.end method

.method static synthetic access$1100(Lcom/android/camera/AnimationManager;)Lcom/android/camera/AnimationManager$MyHandler;
    .locals 0

    .line 98
    iget-object p0, p0, Lcom/android/camera/AnimationManager;->mHandler:Lcom/android/camera/AnimationManager$MyHandler;

    return-object p0
.end method

.method static synthetic access$1200(Lcom/android/camera/AnimationManager;)I
    .locals 0

    .line 98
    iget p0, p0, Lcom/android/camera/AnimationManager;->mCurrentTagId:I

    return p0
.end method

.method static synthetic access$1202(Lcom/android/camera/AnimationManager;I)I
    .locals 0

    .line 98
    iput p1, p0, Lcom/android/camera/AnimationManager;->mCurrentTagId:I

    return p1
.end method

.method static synthetic access$1300(Lcom/android/camera/AnimationManager;)Lcom/android/camera/ui/ModeTabRecyclerView;
    .locals 0

    .line 98
    iget-object p0, p0, Lcom/android/camera/AnimationManager;->mTabContainer:Lcom/android/camera/ui/ModeTabRecyclerView;

    return-object p0
.end method

.method static synthetic access$1400(Lcom/android/camera/AnimationManager;)Landroid/widget/TextView;
    .locals 0

    .line 98
    iget-object p0, p0, Lcom/android/camera/AnimationManager;->mChildTextView:Landroid/widget/TextView;

    return-object p0
.end method

.method static synthetic access$1402(Lcom/android/camera/AnimationManager;Landroid/widget/TextView;)Landroid/widget/TextView;
    .locals 0

    .line 98
    iput-object p1, p0, Lcom/android/camera/AnimationManager;->mChildTextView:Landroid/widget/TextView;

    return-object p1
.end method

.method static synthetic access$1500(Lcom/android/camera/AnimationManager;Landroid/view/View;)I
    .locals 0

    .line 98
    invoke-direct {p0, p1}, Lcom/android/camera/AnimationManager;->getScrollDistance(Landroid/view/View;)I

    move-result p0

    return p0
.end method

.method static synthetic access$1600(Lcom/android/camera/AnimationManager;)V
    .locals 0

    .line 98
    invoke-direct {p0}, Lcom/android/camera/AnimationManager;->startModeTextAnim()V

    return-void
.end method

.method static synthetic access$1700(Lcom/android/camera/AnimationManager;)Landroid/graphics/Point;
    .locals 0

    .line 98
    iget-object p0, p0, Lcom/android/camera/AnimationManager;->mCenterPoint:Landroid/graphics/Point;

    return-object p0
.end method

.method static synthetic access$1800(Lcom/android/camera/AnimationManager;)I
    .locals 0

    .line 98
    iget p0, p0, Lcom/android/camera/AnimationManager;->mColorTextWhite:I

    return p0
.end method

.method static synthetic access$1900(Lcom/android/camera/AnimationManager;)I
    .locals 0

    .line 98
    iget p0, p0, Lcom/android/camera/AnimationManager;->mColorTextYellow:I

    return p0
.end method

.method static synthetic access$200(Lcom/android/camera/AnimationManager;)Z
    .locals 0

    .line 98
    iget-boolean p0, p0, Lcom/android/camera/AnimationManager;->mHideCoverInAnimListener:Z

    return p0
.end method

.method static synthetic access$2000(Lcom/android/camera/AnimationManager;)I
    .locals 0

    .line 98
    iget p0, p0, Lcom/android/camera/AnimationManager;->mHeadItemsWidth:I

    return p0
.end method

.method static synthetic access$202(Lcom/android/camera/AnimationManager;Z)Z
    .locals 0

    .line 98
    iput-boolean p1, p0, Lcom/android/camera/AnimationManager;->mHideCoverInAnimListener:Z

    return p1
.end method

.method static synthetic access$2100(Lcom/android/camera/AnimationManager;)I
    .locals 0

    .line 98
    iget p0, p0, Lcom/android/camera/AnimationManager;->mFootItemsWidth:I

    return p0
.end method

.method static synthetic access$2200(Lcom/android/camera/AnimationManager;)I
    .locals 0

    .line 98
    iget p0, p0, Lcom/android/camera/AnimationManager;->mCurrentCenterIndex:I

    return p0
.end method

.method static synthetic access$2202(Lcom/android/camera/AnimationManager;I)I
    .locals 0

    .line 98
    iput p1, p0, Lcom/android/camera/AnimationManager;->mCurrentCenterIndex:I

    return p1
.end method

.method static synthetic access$2208(Lcom/android/camera/AnimationManager;)I
    .locals 2

    .line 98
    iget v0, p0, Lcom/android/camera/AnimationManager;->mCurrentCenterIndex:I

    add-int/lit8 v1, v0, 0x1

    iput v1, p0, Lcom/android/camera/AnimationManager;->mCurrentCenterIndex:I

    return v0
.end method

.method static synthetic access$2300(Lcom/android/camera/AnimationManager;)Ljava/util/List;
    .locals 0

    .line 98
    iget-object p0, p0, Lcom/android/camera/AnimationManager;->mTabTextViews:Ljava/util/List;

    return-object p0
.end method

.method static synthetic access$2500(Lcom/android/camera/AnimationManager;)Z
    .locals 0

    .line 98
    iget-boolean p0, p0, Lcom/android/camera/AnimationManager;->isFirstOpenCamera:Z

    return p0
.end method

.method static synthetic access$2600(Lcom/android/camera/AnimationManager;)Landroid/animation/AnimatorSet;
    .locals 0

    .line 98
    iget-object p0, p0, Lcom/android/camera/AnimationManager;->mCaptureAnimator:Landroid/animation/AnimatorSet;

    return-object p0
.end method

.method static synthetic access$2602(Lcom/android/camera/AnimationManager;Landroid/animation/AnimatorSet;)Landroid/animation/AnimatorSet;
    .locals 0

    .line 98
    iput-object p1, p0, Lcom/android/camera/AnimationManager;->mCaptureAnimator:Landroid/animation/AnimatorSet;

    return-object p1
.end method

.method static synthetic access$2700(Lcom/android/camera/AnimationManager;)Landroid/animation/ObjectAnimator;
    .locals 0

    .line 98
    iget-object p0, p0, Lcom/android/camera/AnimationManager;->mFlashAnim:Landroid/animation/ObjectAnimator;

    return-object p0
.end method

.method static synthetic access$2702(Lcom/android/camera/AnimationManager;Landroid/animation/ObjectAnimator;)Landroid/animation/ObjectAnimator;
    .locals 0

    .line 98
    iput-object p1, p0, Lcom/android/camera/AnimationManager;->mFlashAnim:Landroid/animation/ObjectAnimator;

    return-object p1
.end method

.method static synthetic access$300(Lcom/android/camera/AnimationManager;)Landroid/widget/ImageView;
    .locals 0

    .line 98
    iget-object p0, p0, Lcom/android/camera/AnimationManager;->mPreviewCover:Landroid/widget/ImageView;

    return-object p0
.end method

.method static synthetic access$400(Lcom/android/camera/AnimationManager;)Lcom/android/camera/CameraActivity;
    .locals 0

    .line 98
    iget-object p0, p0, Lcom/android/camera/AnimationManager;->mCameraActivity:Lcom/android/camera/CameraActivity;

    return-object p0
.end method

.method static synthetic access$500(Lcom/android/camera/AnimationManager;)I
    .locals 0

    .line 98
    iget p0, p0, Lcom/android/camera/AnimationManager;->mCameraId:I

    return p0
.end method

.method static synthetic access$502(Lcom/android/camera/AnimationManager;I)I
    .locals 0

    .line 98
    iput p1, p0, Lcom/android/camera/AnimationManager;->mCameraId:I

    return p1
.end method

.method static synthetic access$600(Lcom/android/camera/AnimationManager;)Landroid/widget/ImageView;
    .locals 0

    .line 98
    iget-object p0, p0, Lcom/android/camera/AnimationManager;->mPreviewCoverBlack:Landroid/widget/ImageView;

    return-object p0
.end method

.method static synthetic access$700(Lcom/android/camera/AnimationManager;)Landroid/widget/FrameLayout$LayoutParams;
    .locals 0

    .line 98
    iget-object p0, p0, Lcom/android/camera/AnimationManager;->mParams:Landroid/widget/FrameLayout$LayoutParams;

    return-object p0
.end method

.method static synthetic access$702(Lcom/android/camera/AnimationManager;Landroid/widget/FrameLayout$LayoutParams;)Landroid/widget/FrameLayout$LayoutParams;
    .locals 0

    .line 98
    iput-object p1, p0, Lcom/android/camera/AnimationManager;->mParams:Landroid/widget/FrameLayout$LayoutParams;

    return-object p1
.end method

.method static synthetic access$800(Lcom/android/camera/AnimationManager;)I
    .locals 0

    .line 98
    iget p0, p0, Lcom/android/camera/AnimationManager;->ANIM_DURATION:I

    return p0
.end method

.method static synthetic access$900(Lcom/android/camera/AnimationManager;)Landroid/animation/Animator$AnimatorListener;
    .locals 0

    .line 98
    iget-object p0, p0, Lcom/android/camera/AnimationManager;->mModuleSwitchAnimListener:Landroid/animation/Animator$AnimatorListener;

    return-object p0
.end method

.method private fillHeadFoot(Ljava/util/List;)V
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 1473
    iget-object v0, p0, Lcom/android/camera/AnimationManager;->mCameraActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f0702ab

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v0

    .line 1474
    iget-object v1, p0, Lcom/android/camera/AnimationManager;->mCameraActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v1}, Lcom/android/camera/CameraActivity;->isSimpleModeCamera()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 1475
    iget-object v0, p0, Lcom/android/camera/AnimationManager;->mCameraActivity:Lcom/android/camera/CameraActivity;

    const/high16 v1, 0x41800000    # 16.0f

    invoke-static {v0, v1}, Lcom/android/camera/util/CameraUtil;->sp2px(Landroid/content/Context;F)I

    move-result v0

    .line 1477
    :cond_0
    iget-object v1, p0, Lcom/android/camera/AnimationManager;->mCameraActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v1}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f0702b8

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v1

    .line 1478
    iget-object v2, p0, Lcom/android/camera/AnimationManager;->mCameraActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v2}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f0702ac

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v2

    mul-int/lit8 v1, v1, 0x2

    mul-int/lit8 v2, v2, 0x2

    add-int/2addr v1, v2

    .line 1480
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    .line 1481
    iget-object v3, p0, Lcom/android/camera/AnimationManager;->mModeNameList:Ljava/util/List;

    const/4 v4, 0x1

    invoke-interface {v3, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    int-to-float v0, v0

    invoke-static {v3, v0}, Lcom/android/camera/util/CameraUtil;->measureTextFormStr(Ljava/lang/String;F)I

    move-result v3

    add-int/2addr v3, v1

    .line 1482
    iget-object v5, p0, Lcom/android/camera/AnimationManager;->mModeNameList:Ljava/util/List;

    add-int/lit8 v6, p1, -0x2

    invoke-interface {v5, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    invoke-static {v5, v0}, Lcom/android/camera/util/CameraUtil;->measureTextFormStr(Ljava/lang/String;F)I

    move-result v5

    add-int/2addr v5, v1

    .line 1483
    iget-object v6, p0, Lcom/android/camera/AnimationManager;->mCameraActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v6}, Lcom/android/camera/CameraActivity;->getScreenWidth()I

    move-result v6

    .line 1484
    div-int/lit8 v6, v6, 0x2

    div-int/lit8 v3, v3, 0x2

    sub-int v3, v6, v3

    sub-int/2addr v3, v2

    iput v3, p0, Lcom/android/camera/AnimationManager;->mHeadItemsWidth:I

    .line 1485
    div-int/lit8 v5, v5, 0x2

    sub-int/2addr v6, v5

    sub-int/2addr v6, v2

    iput v6, p0, Lcom/android/camera/AnimationManager;->mFootItemsWidth:I

    .line 1487
    iget-object v3, p0, Lcom/android/camera/AnimationManager;->mModeTabItemWidth:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_1

    iget-object v3, p0, Lcom/android/camera/AnimationManager;->mModeTabItemWidth:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->clear()V

    .line 1488
    :cond_1
    iget-object v3, p0, Lcom/android/camera/AnimationManager;->mModeTabItemWidth:Ljava/util/List;

    iget v5, p0, Lcom/android/camera/AnimationManager;->mHeadItemsWidth:I

    add-int/2addr v5, v2

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {v3, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    move v3, v4

    :goto_0
    add-int/lit8 v5, p1, -0x1

    if-ge v3, v5, :cond_2

    .line 1490
    iget-object v5, p0, Lcom/android/camera/AnimationManager;->mModeNameList:Ljava/util/List;

    invoke-interface {v5, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    invoke-static {v5, v0}, Lcom/android/camera/util/CameraUtil;->measureTextFormStr(Ljava/lang/String;F)I

    move-result v5

    add-int/2addr v5, v1

    .line 1491
    iget-object v6, p0, Lcom/android/camera/AnimationManager;->mModeTabItemWidth:Ljava/util/List;

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {v6, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 1493
    :cond_2
    iget-object p1, p0, Lcom/android/camera/AnimationManager;->mModeTabItemWidth:Ljava/util/List;

    iget p0, p0, Lcom/android/camera/AnimationManager;->mFootItemsWidth:I

    add-int/2addr v2, p0

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-interface {p1, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method private static getFileName()Ljava/lang/String;
    .locals 3

    .line 1067
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v1, Lcom/android/camera/AnimationManager;->DCIM:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "/.files"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1068
    new-instance v1, Ljava/io/File;

    invoke-direct {v1, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 1069
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v2

    if-nez v2, :cond_0

    .line 1070
    invoke-virtual {v1}, Ljava/io/File;->mkdirs()Z

    move-result v1

    if-nez v1, :cond_0

    const-string v0, "CAM_AnimationManager"

    const-string v1, "Unable to create external files directory"

    .line 1071
    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v0, 0x0

    return-object v0

    .line 1075
    :cond_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "/photo.jpg"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private getScrollDistance(Landroid/view/View;)I
    .locals 4

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return v0

    :cond_0
    const/4 v1, 0x2

    new-array v2, v1, [I

    .line 2307
    invoke-virtual {p1, v2}, Landroid/view/View;->getLocationInWindow([I)V

    aget v0, v2, v0

    .line 2309
    new-instance v2, Landroid/util/DisplayMetrics;

    invoke-direct {v2}, Landroid/util/DisplayMetrics;-><init>()V

    .line 2310
    iget-object p0, p0, Lcom/android/camera/AnimationManager;->mCameraActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {p0}, Landroid/app/Activity;->getWindowManager()Landroid/view/WindowManager;

    move-result-object p0

    invoke-interface {p0}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object p0

    invoke-virtual {p0, v2}, Landroid/view/Display;->getMetrics(Landroid/util/DisplayMetrics;)V

    .line 2311
    iget p0, v2, Landroid/util/DisplayMetrics;->widthPixels:I

    .line 2312
    invoke-virtual {p1}, Landroid/view/View;->getMeasuredWidth()I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {p1}, Landroid/view/View;->getScaleX()F

    move-result v3

    mul-float/2addr v2, v3

    int-to-float v0, v0

    const/high16 v3, 0x40000000    # 2.0f

    div-float/2addr v2, v3

    add-float/2addr v0, v2

    .line 2313
    invoke-virtual {p1}, Landroid/view/View;->getTranslationX()F

    move-result p1

    sub-float/2addr v0, p1

    div-int/2addr p0, v1

    int-to-float p0, p0

    sub-float/2addr v0, p0

    const/4 p0, 0x0

    cmpl-float p0, v0, p0

    const-wide/high16 v1, 0x3fe0000000000000L    # 0.5

    if-ltz p0, :cond_1

    float-to-double p0, v0

    add-double/2addr p0, v1

    :goto_0
    double-to-int p0, p0

    return p0

    :cond_1
    float-to-double p0, v0

    sub-double/2addr p0, v1

    goto :goto_0
.end method

.method private initModuleSwitchAnimListener()V
    .locals 1

    .line 267
    new-instance v0, Lcom/android/camera/AnimationManager$1;

    invoke-direct {v0, p0}, Lcom/android/camera/AnimationManager$1;-><init>(Lcom/android/camera/AnimationManager;)V

    iput-object v0, p0, Lcom/android/camera/AnimationManager;->mModuleSwitchAnimListener:Landroid/animation/Animator$AnimatorListener;

    return-void
.end method

.method private isSupportedModule(I)Z
    .locals 7

    .line 1913
    invoke-static {p1}, Lcom/android/camera/ModuleProxyFactory;->isSupportModuleProxy(I)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 1915
    :cond_0
    iget-object v0, p0, Lcom/android/camera/AnimationManager;->mCameraActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->isSecretCamera()Z

    move-result v0

    const/16 v2, 0xb

    const/16 v3, 0x1e

    const/16 v4, 0xc

    const/4 v5, -0x1

    const/4 v6, 0x1

    if-eqz v0, :cond_3

    if-eqz p1, :cond_2

    if-eq p1, v4, :cond_2

    if-eq p1, v3, :cond_2

    if-eq p1, v2, :cond_2

    if-ne p1, v5, :cond_1

    goto :goto_0

    :cond_1
    return v1

    :cond_2
    :goto_0
    return v6

    .line 1926
    :cond_3
    iget-object v0, p0, Lcom/android/camera/AnimationManager;->mCameraActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->isSimpleModeCamera()Z

    move-result v0

    if-eqz v0, :cond_6

    if-eqz p1, :cond_5

    if-eq p1, v4, :cond_5

    if-eq p1, v3, :cond_5

    if-eq p1, v2, :cond_5

    if-ne p1, v5, :cond_4

    goto :goto_1

    :cond_4
    return v1

    :cond_5
    :goto_1
    return v6

    .line 1943
    :cond_6
    invoke-virtual {p0}, Lcom/android/camera/AnimationManager;->getSmallTabMode()Ljava/lang/Boolean;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_7

    .line 1944
    iget v0, p0, Lcom/android/camera/AnimationManager;->mSmallTabModeId:I

    invoke-static {v0}, Lcom/android/camera/ui/tabedit/ModeCreate;->getSmallTabModeList(I)Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/android/camera/AnimationManager;->firstLines:Ljava/util/List;

    goto :goto_2

    .line 1946
    :cond_7
    invoke-static {}, Lcom/android/camera/ui/tabedit/ModeCreate;->getCameraTabModeList()Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/android/camera/AnimationManager;->firstLines:Ljava/util/List;

    :goto_2
    const/16 v0, 0x33

    if-eq p1, v0, :cond_8

    if-eq p1, v5, :cond_8

    .line 1949
    iget-object p0, p0, Lcom/android/camera/AnimationManager;->firstLines:Ljava/util/List;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {p0, p1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_8

    return v1

    :cond_8
    return v6
.end method

.method private static recycleBmp(Landroid/graphics/Bitmap;)V
    .locals 1

    if-eqz p0, :cond_0

    .line 1060
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v0

    if-nez v0, :cond_0

    .line 1061
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->recycle()V

    :cond_0
    return-void
.end method

.method private startModeTextAnim()V
    .locals 0

    .line 0
    return-void
.end method


# virtual methods
.method public cancelAnimations()V
    .locals 1

    .line 2637
    iget-object v0, p0, Lcom/android/camera/AnimationManager;->mFlashAnim:Landroid/animation/ObjectAnimator;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/animation/ObjectAnimator;->isRunning()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 2638
    iget-object v0, p0, Lcom/android/camera/AnimationManager;->mFlashAnim:Landroid/animation/ObjectAnimator;

    invoke-virtual {v0}, Landroid/animation/ObjectAnimator;->cancel()V

    .line 2640
    :cond_0
    iget-object v0, p0, Lcom/android/camera/AnimationManager;->mCaptureAnimator:Landroid/animation/AnimatorSet;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Landroid/animation/AnimatorSet;->isStarted()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 2641
    iget-object p0, p0, Lcom/android/camera/AnimationManager;->mCaptureAnimator:Landroid/animation/AnimatorSet;

    invoke-virtual {p0}, Landroid/animation/AnimatorSet;->cancel()V

    :cond_1
    return-void
.end method

.method public changeToFrontMode()V
    .locals 6

    const-string v0, "changeToFrontMode"

    const-string v1, "CAM_AnimationManager"

    .line 2390
    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2391
    iget-object v0, p0, Lcom/android/camera/AnimationManager;->mCameraActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCurrentModule()Lcom/android/camera/CaptureModule;

    move-result-object v0

    iget-boolean v0, v0, Lcom/android/camera/CaptureModule;->mTakingPicture:Z

    if-eqz v0, :cond_0

    return-void

    .line 2392
    :cond_0
    iget-object v0, p0, Lcom/android/camera/AnimationManager;->mCameraActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result v0

    const/4 v2, 0x2

    if-ne v0, v2, :cond_1

    return-void

    .line 2395
    :cond_1
    iget-object v0, p0, Lcom/android/camera/AnimationManager;->mCameraActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->closeSettingPopupList()Z

    .line 2397
    iget-object v0, p0, Lcom/android/camera/AnimationManager;->mTabTextViews:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_3

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/widget/TextView;

    .line 2398
    invoke-virtual {v4}, Landroid/widget/TextView;->getTag()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Integer;

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    iget v5, p0, Lcom/android/camera/AnimationManager;->mCurrentTagId:I

    if-ne v4, v5, :cond_2

    goto :goto_1

    :cond_2
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 2401
    :cond_3
    :goto_1
    iput v3, p0, Lcom/android/camera/AnimationManager;->mCurrentCenterIndex:I

    .line 2402
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "changeToFrontMode currentCenterIndex = "

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v0, 0x1

    sub-int/2addr v3, v0

    if-lez v3, :cond_8

    .line 2404
    iget-object v1, p0, Lcom/android/camera/AnimationManager;->mTabTextViews:Ljava/util/List;

    invoke-interface {v1, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    invoke-virtual {v1}, Landroid/widget/TextView;->getTag()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    iput v1, p0, Lcom/android/camera/AnimationManager;->mCurrentTagId:I

    .line 2405
    iget-object v1, p0, Lcom/android/camera/AnimationManager;->mCameraActivity:Lcom/android/camera/CameraActivity;

    iput-boolean v0, v1, Lcom/android/camera/CameraActivity;->mSwitchingMode:Z

    .line 2406
    invoke-virtual {v1}, Lcom/android/camera/CameraActivity;->getCameraUI()Lcom/android/camera/CameraUI;

    move-result-object v1

    invoke-virtual {v1, v2}, Lcom/android/camera/CameraUI;->setPreLineVisible(Z)V

    .line 2409
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v1

    iget-object v3, p0, Lcom/android/camera/AnimationManager;->mCameraActivity:Lcom/android/camera/CameraActivity;

    .line 2410
    invoke-virtual {v3}, Lcom/android/camera/CameraActivity;->getCurrentModule()Lcom/android/camera/CaptureModule;

    move-result-object v3

    invoke-virtual {v3}, Lcom/android/camera/CaptureModule;->getCameraId()I

    move-result v3

    const-string v4, "pref_camera2_filter_mode_key"

    .line 2409
    invoke-virtual {v1, v4, v3}, Lcom/android/camera/SettingsManager;->getValue(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v1

    const/4 v3, -0x1

    if-eqz v1, :cond_4

    .line 2411
    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    goto :goto_2

    :cond_4
    move v1, v3

    .line 2412
    :goto_2
    invoke-virtual {p0}, Lcom/android/camera/AnimationManager;->getSmallTabMode()Ljava/lang/Boolean;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v5

    if-eqz v5, :cond_6

    .line 2413
    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-virtual {p0, v0}, Lcom/android/camera/AnimationManager;->setSmallTabMode(Ljava/lang/Boolean;)V

    .line 2414
    invoke-virtual {p0}, Lcom/android/camera/AnimationManager;->reCreateModeTab()V

    .line 2415
    invoke-virtual {p0, v0}, Lcom/android/camera/AnimationManager;->setFirstLocated(Ljava/lang/Boolean;)V

    .line 2416
    invoke-virtual {p0}, Lcom/android/camera/AnimationManager;->onLayout()V

    .line 2417
    iget v0, p0, Lcom/android/camera/AnimationManager;->mCurrentTagId:I

    const/16 v1, 0x33

    if-ne v0, v1, :cond_5

    .line 2418
    iget-object p0, p0, Lcom/android/camera/AnimationManager;->mCameraActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->showMoreTabDragView()V

    goto :goto_4

    .line 2420
    :cond_5
    invoke-virtual {p0, v0}, Lcom/android/camera/AnimationManager;->moveToPositon(I)V

    goto :goto_4

    :cond_6
    if-eq v1, v3, :cond_7

    .line 2423
    iget v1, p0, Lcom/android/camera/AnimationManager;->mCurrentTagId:I

    if-nez v1, :cond_7

    .line 2425
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v1

    iget-object v3, p0, Lcom/android/camera/AnimationManager;->mCameraActivity:Lcom/android/camera/CameraActivity;

    .line 2426
    invoke-virtual {v3}, Lcom/android/camera/CameraActivity;->getCurrentModule()Lcom/android/camera/CaptureModule;

    move-result-object v3

    invoke-virtual {v3}, Lcom/android/camera/CaptureModule;->getCameraId()I

    move-result v3

    const-string v5, "-1"

    .line 2425
    invoke-virtual {v1, v4, v5, v3}, Lcom/android/camera/SettingsManager;->setValue(Ljava/lang/String;Ljava/lang/String;I)Z

    .line 2427
    iget-object v1, p0, Lcom/android/camera/AnimationManager;->mCameraActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v1, v2}, Lcom/android/camera/CameraActivity;->onModuleSelected(I)V

    goto :goto_3

    .line 2429
    :cond_7
    iget-object v1, p0, Lcom/android/camera/AnimationManager;->mCameraActivity:Lcom/android/camera/CameraActivity;

    iget v3, p0, Lcom/android/camera/AnimationManager;->mCurrentTagId:I

    invoke-virtual {v1, v3}, Lcom/android/camera/CameraActivity;->onModuleSelected(I)V

    .line 2431
    :goto_3
    iget-object v1, p0, Lcom/android/camera/AnimationManager;->mTabContainer:Lcom/android/camera/ui/ModeTabRecyclerView;

    iget-object v3, p0, Lcom/android/camera/AnimationManager;->mTabTextViews:Ljava/util/List;

    iget v4, p0, Lcom/android/camera/AnimationManager;->mCurrentCenterIndex:I

    sub-int/2addr v4, v0

    invoke-interface {v3, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    invoke-direct {p0, v0}, Lcom/android/camera/AnimationManager;->getScrollDistance(Landroid/view/View;)I

    move-result v0

    invoke-virtual {v1, v0, v2}, Landroidx/recyclerview/widget/RecyclerView;->smoothScrollBy(II)V

    .line 2432
    invoke-direct {p0}, Lcom/android/camera/AnimationManager;->startModeTextAnim()V

    :cond_8
    :goto_4
    return-void
.end method

.method public changeToNextMode()V
    .locals 6

    const-string v0, "changeToNextMode"

    const-string v1, "CAM_AnimationManager"

    .line 2323
    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2324
    iget-object v0, p0, Lcom/android/camera/AnimationManager;->mCameraActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCurrentModule()Lcom/android/camera/CaptureModule;

    move-result-object v0

    iget-boolean v0, v0, Lcom/android/camera/CaptureModule;->mTakingPicture:Z

    if-eqz v0, :cond_0

    return-void

    .line 2325
    :cond_0
    iget-object v0, p0, Lcom/android/camera/AnimationManager;->mCameraActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result v0

    const/4 v2, 0x2

    if-ne v0, v2, :cond_1

    return-void

    .line 2328
    :cond_1
    iget-object v0, p0, Lcom/android/camera/AnimationManager;->mCameraActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->closeSettingPopupList()Z

    .line 2329
    iget-object v0, p0, Lcom/android/camera/AnimationManager;->mTabTextViews:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_3

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/widget/TextView;

    .line 2330
    invoke-virtual {v4}, Landroid/widget/TextView;->getTag()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Integer;

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    iget v5, p0, Lcom/android/camera/AnimationManager;->mCurrentTagId:I

    if-ne v4, v5, :cond_2

    goto :goto_1

    :cond_2
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 2333
    :cond_3
    :goto_1
    iput v3, p0, Lcom/android/camera/AnimationManager;->mCurrentCenterIndex:I

    .line 2334
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "changeToNextMode currentCenterIndex = "

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v0, 0x1

    add-int/2addr v3, v0

    .line 2335
    iget-object v1, p0, Lcom/android/camera/AnimationManager;->mTabTextViews:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    sub-int/2addr v1, v0

    if-ge v3, v1, :cond_7

    .line 2336
    iget-object v1, p0, Lcom/android/camera/AnimationManager;->mTabTextViews:Ljava/util/List;

    invoke-interface {v1, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    invoke-virtual {v1}, Landroid/widget/TextView;->getTag()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    iput v1, p0, Lcom/android/camera/AnimationManager;->mCurrentTagId:I

    .line 2337
    iget-object v1, p0, Lcom/android/camera/AnimationManager;->mCameraActivity:Lcom/android/camera/CameraActivity;

    iput-boolean v0, v1, Lcom/android/camera/CameraActivity;->mSwitchingMode:Z

    .line 2338
    invoke-virtual {v1}, Lcom/android/camera/CameraActivity;->getCameraUI()Lcom/android/camera/CameraUI;

    move-result-object v1

    invoke-virtual {v1, v2}, Lcom/android/camera/CameraUI;->setPreLineVisible(Z)V

    .line 2341
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v1

    iget-object v3, p0, Lcom/android/camera/AnimationManager;->mCameraActivity:Lcom/android/camera/CameraActivity;

    .line 2342
    invoke-virtual {v3}, Lcom/android/camera/CameraActivity;->getCurrentModule()Lcom/android/camera/CaptureModule;

    move-result-object v3

    invoke-virtual {v3}, Lcom/android/camera/CaptureModule;->getCameraId()I

    move-result v3

    const-string v4, "pref_camera2_filter_mode_key"

    .line 2341
    invoke-virtual {v1, v4, v3}, Lcom/android/camera/SettingsManager;->getValue(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v1

    const/4 v3, -0x1

    if-eqz v1, :cond_4

    .line 2343
    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    goto :goto_2

    :cond_4
    move v1, v3

    :goto_2
    if-eq v1, v3, :cond_5

    .line 2344
    iget v1, p0, Lcom/android/camera/AnimationManager;->mCurrentTagId:I

    if-nez v1, :cond_5

    .line 2346
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v1

    iget-object v3, p0, Lcom/android/camera/AnimationManager;->mCameraActivity:Lcom/android/camera/CameraActivity;

    .line 2347
    invoke-virtual {v3}, Lcom/android/camera/CameraActivity;->getCurrentModule()Lcom/android/camera/CaptureModule;

    move-result-object v3

    invoke-virtual {v3}, Lcom/android/camera/CaptureModule;->getCameraId()I

    move-result v3

    const-string v5, "-1"

    .line 2346
    invoke-virtual {v1, v4, v5, v3}, Lcom/android/camera/SettingsManager;->setValue(Ljava/lang/String;Ljava/lang/String;I)Z

    .line 2348
    iget-object v1, p0, Lcom/android/camera/AnimationManager;->mCameraActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v1, v2}, Lcom/android/camera/CameraActivity;->onModuleSelected(I)V

    goto :goto_3

    .line 2350
    :cond_5
    invoke-virtual {p0}, Lcom/android/camera/AnimationManager;->getSmallTabMode()Ljava/lang/Boolean;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    if-eqz v1, :cond_6

    iget v1, p0, Lcom/android/camera/AnimationManager;->mCurrentTagId:I

    const/16 v3, 0x33

    if-ne v1, v3, :cond_6

    .line 2351
    iget-object v1, p0, Lcom/android/camera/AnimationManager;->mCameraActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v1}, Lcom/android/camera/CameraActivity;->showMoreTabDragView()V

    .line 2352
    sget-object v1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-virtual {p0, v1}, Lcom/android/camera/AnimationManager;->setSmallTabMode(Ljava/lang/Boolean;)V

    .line 2353
    invoke-virtual {p0}, Lcom/android/camera/AnimationManager;->reCreateModeTab()V

    .line 2354
    invoke-virtual {p0, v1}, Lcom/android/camera/AnimationManager;->setFirstLocated(Ljava/lang/Boolean;)V

    .line 2355
    invoke-virtual {p0}, Lcom/android/camera/AnimationManager;->onLayout()V

    goto :goto_3

    .line 2357
    :cond_6
    iget-object v1, p0, Lcom/android/camera/AnimationManager;->mCameraActivity:Lcom/android/camera/CameraActivity;

    iget v3, p0, Lcom/android/camera/AnimationManager;->mCurrentTagId:I

    invoke-virtual {v1, v3}, Lcom/android/camera/CameraActivity;->onModuleSelected(I)V

    .line 2360
    :goto_3
    iget-object v1, p0, Lcom/android/camera/AnimationManager;->mTabContainer:Lcom/android/camera/ui/ModeTabRecyclerView;

    iget-object v3, p0, Lcom/android/camera/AnimationManager;->mTabTextViews:Ljava/util/List;

    iget v4, p0, Lcom/android/camera/AnimationManager;->mCurrentCenterIndex:I

    add-int/2addr v4, v0

    invoke-interface {v3, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    invoke-direct {p0, v0}, Lcom/android/camera/AnimationManager;->getScrollDistance(Landroid/view/View;)I

    move-result v0

    invoke-virtual {v1, v0, v2}, Landroidx/recyclerview/widget/RecyclerView;->smoothScrollBy(II)V

    .line 2361
    invoke-direct {p0}, Lcom/android/camera/AnimationManager;->startModeTextAnim()V

    :cond_7
    return-void
.end method

.method public checkModeTab(I)V
    .locals 3

    .line 2368
    iget-object v0, p0, Lcom/android/camera/AnimationManager;->mModeIdList:Ljava/util/List;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 2369
    :cond_0
    iget v0, p0, Lcom/android/camera/AnimationManager;->mCurrentTagId:I

    if-ne p1, v0, :cond_1

    return-void

    .line 2370
    :cond_1
    iput p1, p0, Lcom/android/camera/AnimationManager;->mCurrentTagId:I

    .line 2373
    iget-object p1, p0, Lcom/android/camera/AnimationManager;->mTabTextViews:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    const/4 v0, 0x0

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    .line 2374
    invoke-virtual {v1}, Landroid/widget/TextView;->getTag()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    iget v2, p0, Lcom/android/camera/AnimationManager;->mCurrentTagId:I

    if-ne v1, v2, :cond_2

    goto :goto_1

    :cond_2
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 2377
    :cond_3
    :goto_1
    iput v0, p0, Lcom/android/camera/AnimationManager;->mCurrentCenterIndex:I

    .line 2378
    iget-object p1, p0, Lcom/android/camera/AnimationManager;->mTabTextViews:Ljava/util/List;

    if-eqz p1, :cond_4

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    if-lez p1, :cond_4

    .line 2379
    iget-object p1, p0, Lcom/android/camera/AnimationManager;->mHandler:Lcom/android/camera/AnimationManager$MyHandler;

    new-instance v0, Lcom/android/camera/AnimationManager$15;

    invoke-direct {v0, p0}, Lcom/android/camera/AnimationManager$15;-><init>(Lcom/android/camera/AnimationManager;)V

    const-wide/16 v1, 0x0

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_4
    return-void
.end method

.method public containsModule(I)Z
    .locals 0

    .line 1957
    iget-object p0, p0, Lcom/android/camera/AnimationManager;->mModeIdList:Ljava/util/List;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {p0, p1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public createModeTab()V
    .locals 19

    move-object/from16 v0, p0

    const-string v1, "createModeTab"

    const-string v2, "CAM_AnimationManager"

    .line 1570
    invoke-static {v2, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const-string v1, "com.hmct.semantic.analysis"

    const-string v3, "com.hmct.semantic.analysis.crop.CropImageActivity"

    .line 1571
    invoke-static {v1, v3}, Lcom/android/camera/SettingsManager;->isApkExit(Ljava/lang/String;Ljava/lang/String;)Z

    .line 1572
    sget-object v1, Lcom/android/camera/AnimationManager;->modeTab:Ljava/util/HashMap;

    const/16 v3, 0x1e

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    iget-object v4, v0, Lcom/android/camera/AnimationManager;->mCameraActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v4}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    const v5, 0x7f1209a7

    invoke-virtual {v4, v5}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v3, v4}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1573
    sget-object v1, Lcom/android/camera/AnimationManager;->modeTab:Ljava/util/HashMap;

    const/16 v3, 0xc

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    iget-object v6, v0, Lcom/android/camera/AnimationManager;->mCameraActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v6}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v6

    const v7, 0x7f1200c4

    invoke-virtual {v6, v7}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v1, v4, v6}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1574
    sget-object v1, Lcom/android/camera/AnimationManager;->modeTab:Ljava/util/HashMap;

    const/4 v4, 0x0

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    iget-object v7, v0, Lcom/android/camera/AnimationManager;->mCameraActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v7}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v7

    const v8, 0x7f1202f8

    invoke-virtual {v7, v8}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v1, v6, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1575
    sget-object v1, Lcom/android/camera/AnimationManager;->modeTab:Ljava/util/HashMap;

    const/16 v6, 0x32

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    iget-object v9, v0, Lcom/android/camera/AnimationManager;->mCameraActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v9}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v9

    const v10, 0x7f1202da

    invoke-virtual {v9, v10}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v1, v7, v9}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1576
    sget-object v1, Lcom/android/camera/AnimationManager;->modeTab:Ljava/util/HashMap;

    const/16 v7, 0xb

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    iget-object v10, v0, Lcom/android/camera/AnimationManager;->mCameraActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v10}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v10

    const v11, 0x7f1208ee

    invoke-virtual {v10, v11}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v1, v9, v10}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1577
    sget-object v1, Lcom/android/camera/AnimationManager;->modeTab:Ljava/util/HashMap;

    const/16 v9, 0xe

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    iget-object v10, v0, Lcom/android/camera/AnimationManager;->mCameraActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v10}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v10

    const v11, 0x7f1208e2

    invoke-virtual {v10, v11}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v1, v9, v10}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1578
    sget-object v1, Lcom/android/camera/AnimationManager;->modeTab:Ljava/util/HashMap;

    const/16 v9, 0x8

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    iget-object v10, v0, Lcom/android/camera/AnimationManager;->mCameraActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v10}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v10

    const v11, 0x7f1208f4

    invoke-virtual {v10, v11}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v1, v9, v10}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1579
    sget-object v1, Lcom/android/camera/AnimationManager;->modeTab:Ljava/util/HashMap;

    const/4 v9, 0x2

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    iget-object v11, v0, Lcom/android/camera/AnimationManager;->mCameraActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v11}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v11

    const v12, 0x7f120486

    invoke-virtual {v11, v12}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v1, v10, v11}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1580
    sget-object v1, Lcom/android/camera/AnimationManager;->modeTab:Ljava/util/HashMap;

    const/16 v10, 0x20

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    iget-object v11, v0, Lcom/android/camera/AnimationManager;->mCameraActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v11}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v11

    const v12, 0x7f120263

    invoke-virtual {v11, v12}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v1, v10, v11}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1581
    sget-object v1, Lcom/android/camera/AnimationManager;->modeTab:Ljava/util/HashMap;

    const/16 v10, 0x1f

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    iget-object v11, v0, Lcom/android/camera/AnimationManager;->mCameraActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v11}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v11

    const v12, 0x7f120264

    invoke-virtual {v11, v12}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v1, v10, v11}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1582
    sget-object v1, Lcom/android/camera/AnimationManager;->modeTab:Ljava/util/HashMap;

    const/16 v10, 0x13

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    iget-object v11, v0, Lcom/android/camera/AnimationManager;->mCameraActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v11}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v11

    const v12, 0x7f1208e9

    invoke-virtual {v11, v12}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v1, v10, v11}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1583
    sget-object v1, Lcom/android/camera/AnimationManager;->modeTab:Ljava/util/HashMap;

    const/16 v10, 0x25

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    iget-object v11, v0, Lcom/android/camera/AnimationManager;->mCameraActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v11}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v11

    const v12, 0x7f1208ea

    invoke-virtual {v11, v12}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v1, v10, v11}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1584
    sget-object v1, Lcom/android/camera/AnimationManager;->modeTab:Ljava/util/HashMap;

    const/16 v10, 0x15

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    iget-object v11, v0, Lcom/android/camera/AnimationManager;->mCameraActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v11}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v11

    const v12, 0x7f1208dd

    invoke-virtual {v11, v12}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v1, v10, v11}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1585
    sget-object v1, Lcom/android/camera/AnimationManager;->modeTab:Ljava/util/HashMap;

    const/16 v10, 0x23

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    iget-object v11, v0, Lcom/android/camera/AnimationManager;->mCameraActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v11}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v11

    invoke-virtual {v11, v12}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v1, v10, v11}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1586
    sget-object v1, Lcom/android/camera/AnimationManager;->modeTab:Ljava/util/HashMap;

    const/16 v10, 0x33

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    iget-object v12, v0, Lcom/android/camera/AnimationManager;->mCameraActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v12}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v12

    const v13, 0x7f120268

    invoke-virtual {v12, v13}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v1, v11, v12}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1592
    invoke-virtual/range {p0 .. p0}, Lcom/android/camera/AnimationManager;->getFirstList()[I

    move-result-object v1

    .line 1593
    iget-object v11, v0, Lcom/android/camera/AnimationManager;->mCameraActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v11}, Lcom/android/camera/CameraActivity;->isSimpleModeCamera()Z

    move-result v11

    if-nez v11, :cond_0

    iget-object v11, v0, Lcom/android/camera/AnimationManager;->mCameraActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v11}, Lcom/android/camera/CameraActivity;->isSecretCamera()Z

    move-result v11

    if-eqz v11, :cond_1

    .line 1594
    :cond_0
    iget-object v1, v0, Lcom/android/camera/AnimationManager;->mCameraActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v1}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v11, 0x7f030002

    invoke-virtual {v1, v11}, Landroid/content/res/Resources;->getIntArray(I)[I

    move-result-object v1

    .line 1596
    :cond_1
    array-length v11, v1

    add-int/lit8 v11, v11, 0x3

    new-array v11, v11, [I

    iput-object v11, v0, Lcom/android/camera/AnimationManager;->tabModeListIds:[I

    .line 1597
    array-length v11, v1

    add-int/lit8 v11, v11, 0x3

    new-array v11, v11, [Ljava/lang/String;

    iput-object v11, v0, Lcom/android/camera/AnimationManager;->tabModeListNames:[Ljava/lang/String;

    .line 1598
    array-length v11, v1

    add-int/lit8 v11, v11, 0x3

    move v12, v4

    :goto_0
    const-string v14, "                                                    "

    const-string v15, "                                               "

    const/16 v16, -0x1

    if-ge v12, v11, :cond_5

    if-nez v12, :cond_2

    .line 1601
    iget-object v14, v0, Lcom/android/camera/AnimationManager;->tabModeListIds:[I

    aput v16, v14, v12

    .line 1602
    iget-object v14, v0, Lcom/android/camera/AnimationManager;->tabModeListNames:[Ljava/lang/String;

    aput-object v15, v14, v12

    goto :goto_1

    :cond_2
    add-int/lit8 v15, v11, -0x1

    if-ne v12, v15, :cond_3

    .line 1606
    iget-object v15, v0, Lcom/android/camera/AnimationManager;->tabModeListIds:[I

    aput v16, v15, v12

    .line 1607
    iget-object v15, v0, Lcom/android/camera/AnimationManager;->tabModeListNames:[Ljava/lang/String;

    aput-object v14, v15, v12

    goto :goto_1

    :cond_3
    add-int/lit8 v14, v11, -0x2

    if-ne v12, v14, :cond_4

    .line 1611
    iget-object v14, v0, Lcom/android/camera/AnimationManager;->tabModeListIds:[I

    aput v10, v14, v12

    .line 1612
    iget-object v14, v0, Lcom/android/camera/AnimationManager;->tabModeListNames:[Ljava/lang/String;

    iget-object v15, v0, Lcom/android/camera/AnimationManager;->mCameraActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v15}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v15

    invoke-virtual {v15, v13}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v15

    aput-object v15, v14, v12

    goto :goto_1

    .line 1615
    :cond_4
    iget-object v14, v0, Lcom/android/camera/AnimationManager;->tabModeListIds:[I

    add-int/lit8 v15, v12, -0x1

    aget v16, v1, v15

    aput v16, v14, v12

    .line 1616
    iget-object v14, v0, Lcom/android/camera/AnimationManager;->tabModeListNames:[Ljava/lang/String;

    sget-object v10, Lcom/android/camera/AnimationManager;->modeTab:Ljava/util/HashMap;

    aget v15, v1, v15

    invoke-static {v15}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v15

    invoke-virtual {v10, v15}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/String;

    aput-object v10, v14, v12

    :goto_1
    add-int/lit8 v12, v12, 0x1

    const/16 v10, 0x33

    goto :goto_0

    .line 1618
    :cond_5
    iget-object v10, v0, Lcom/android/camera/AnimationManager;->mCameraActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v10}, Lcom/android/camera/CameraActivity;->isCaptureIntent()Z

    move-result v10

    if-eqz v10, :cond_8

    .line 1619
    array-length v10, v1

    add-int/2addr v10, v9

    new-array v10, v10, [I

    iput-object v10, v0, Lcom/android/camera/AnimationManager;->tabModeListIds:[I

    .line 1620
    array-length v10, v1

    add-int/2addr v10, v9

    new-array v10, v10, [Ljava/lang/String;

    iput-object v10, v0, Lcom/android/camera/AnimationManager;->tabModeListNames:[Ljava/lang/String;

    .line 1621
    array-length v10, v1

    add-int/2addr v10, v9

    move v11, v4

    :goto_2
    if-ge v11, v10, :cond_8

    if-nez v11, :cond_6

    .line 1624
    iget-object v12, v0, Lcom/android/camera/AnimationManager;->tabModeListIds:[I

    aput v16, v12, v11

    .line 1625
    iget-object v12, v0, Lcom/android/camera/AnimationManager;->tabModeListNames:[Ljava/lang/String;

    aput-object v15, v12, v11

    goto :goto_3

    :cond_6
    add-int/lit8 v12, v10, -0x1

    if-ne v11, v12, :cond_7

    .line 1629
    iget-object v12, v0, Lcom/android/camera/AnimationManager;->tabModeListIds:[I

    aput v16, v12, v11

    .line 1630
    iget-object v12, v0, Lcom/android/camera/AnimationManager;->tabModeListNames:[Ljava/lang/String;

    aput-object v14, v12, v11

    goto :goto_3

    .line 1633
    :cond_7
    iget-object v12, v0, Lcom/android/camera/AnimationManager;->tabModeListIds:[I

    add-int/lit8 v17, v11, -0x1

    aget v18, v1, v17

    aput v18, v12, v11

    .line 1634
    iget-object v12, v0, Lcom/android/camera/AnimationManager;->tabModeListNames:[Ljava/lang/String;

    sget-object v13, Lcom/android/camera/AnimationManager;->modeTab:Ljava/util/HashMap;

    aget v17, v1, v17

    invoke-static/range {v17 .. v17}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v13, v5}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    aput-object v5, v12, v11

    :goto_3
    add-int/lit8 v11, v11, 0x1

    const v5, 0x7f1209a7

    const v13, 0x7f120268

    goto :goto_2

    .line 1637
    :cond_8
    iget-object v1, v0, Lcom/android/camera/AnimationManager;->mCameraActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v1}, Lcom/android/camera/CameraActivity;->getRootView()Landroid/widget/FrameLayout;

    move-result-object v1

    iput-object v1, v0, Lcom/android/camera/AnimationManager;->mCameraRootFrame:Landroid/widget/FrameLayout;

    const v5, 0x7f09009b

    .line 1638
    invoke-virtual {v1, v5}, Landroid/widget/FrameLayout;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lcom/android/camera/ui/ModeTabRecyclerView;

    iput-object v1, v0, Lcom/android/camera/AnimationManager;->mTabContainer:Lcom/android/camera/ui/ModeTabRecyclerView;

    .line 1640
    new-instance v1, Lcom/android/camera/AnimationManager$SmoothScrollLayoutManager;

    iget-object v5, v0, Lcom/android/camera/AnimationManager;->mCameraActivity:Lcom/android/camera/CameraActivity;

    invoke-direct {v1, v0, v5}, Lcom/android/camera/AnimationManager$SmoothScrollLayoutManager;-><init>(Lcom/android/camera/AnimationManager;Landroid/content/Context;)V

    .line 1641
    invoke-virtual {v1, v4}, Landroidx/recyclerview/widget/LinearLayoutManager;->setOrientation(I)V

    .line 1642
    iget-object v5, v0, Lcom/android/camera/AnimationManager;->mTabContainer:Lcom/android/camera/ui/ModeTabRecyclerView;

    invoke-virtual {v5, v1}, Landroidx/recyclerview/widget/RecyclerView;->setLayoutManager(Landroidx/recyclerview/widget/RecyclerView$LayoutManager;)V

    .line 1643
    iget-object v1, v0, Lcom/android/camera/AnimationManager;->mModeNameList:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->clear()V

    .line 1644
    iget-object v1, v0, Lcom/android/camera/AnimationManager;->mModeIdList:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->clear()V

    move v1, v4

    .line 1645
    :goto_4
    iget-object v5, v0, Lcom/android/camera/AnimationManager;->tabModeListIds:[I

    array-length v10, v5

    if-ge v1, v10, :cond_a

    .line 1647
    aget v5, v5, v1

    invoke-direct {v0, v5}, Lcom/android/camera/AnimationManager;->isSupportedModule(I)Z

    move-result v5

    if-eqz v5, :cond_9

    .line 1648
    iget-object v5, v0, Lcom/android/camera/AnimationManager;->mModeNameList:Ljava/util/List;

    iget-object v10, v0, Lcom/android/camera/AnimationManager;->tabModeListNames:[Ljava/lang/String;

    aget-object v10, v10, v1

    invoke-interface {v5, v10}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1649
    iget-object v5, v0, Lcom/android/camera/AnimationManager;->mModeIdList:Ljava/util/List;

    iget-object v10, v0, Lcom/android/camera/AnimationManager;->tabModeListIds:[I

    aget v10, v10, v1

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    invoke-interface {v5, v10}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1650
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "createModeTab add : "

    invoke-virtual {v5, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v10, v0, Lcom/android/camera/AnimationManager;->tabModeListNames:[Ljava/lang/String;

    aget-object v10, v10, v1

    invoke-virtual {v5, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v10, "-"

    invoke-virtual {v5, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v10, v0, Lcom/android/camera/AnimationManager;->tabModeListIds:[I

    aget v10, v10, v1

    invoke-virtual {v5, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v2, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_9
    add-int/lit8 v1, v1, 0x1

    goto :goto_4

    .line 1655
    :cond_a
    iget-object v1, v0, Lcom/android/camera/AnimationManager;->mModeNameList:Ljava/util/List;

    invoke-direct {v0, v1}, Lcom/android/camera/AnimationManager;->fillHeadFoot(Ljava/util/List;)V

    .line 1656
    iget v1, v0, Lcom/android/camera/AnimationManager;->mCurrentTagId:I

    if-eq v1, v3, :cond_b

    if-eq v1, v7, :cond_b

    if-ne v1, v6, :cond_c

    .line 1659
    :cond_b
    :goto_5
    iget-object v1, v0, Lcom/android/camera/AnimationManager;->mModeNameList:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v4, v1, :cond_c

    .line 1660
    new-instance v1, Landroid/widget/TextView;

    iget-object v2, v0, Lcom/android/camera/AnimationManager;->mCameraActivity:Lcom/android/camera/CameraActivity;

    invoke-direct {v1, v2}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1661
    iget-object v2, v0, Lcom/android/camera/AnimationManager;->mModeNameList:Ljava/util/List;

    invoke-interface {v2, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/CharSequence;

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1662
    iget-object v2, v0, Lcom/android/camera/AnimationManager;->mModeIdList:Ljava/util/List;

    invoke-interface {v2, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTag(Ljava/lang/Object;)V

    .line 1663
    iget-object v2, v0, Lcom/android/camera/AnimationManager;->mTabTextViews:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v4, v4, 0x1

    goto :goto_5

    .line 1666
    :cond_c
    iget-object v1, v0, Lcom/android/camera/AnimationManager;->mTabContainer:Lcom/android/camera/ui/ModeTabRecyclerView;

    invoke-virtual {v1, v0}, Lcom/android/camera/ui/ModeTabRecyclerView;->setOnSwitchModeListener(Lcom/android/camera/ui/ModeTabRecyclerView$OnSwitchModeListener;)V

    .line 1667
    iget-object v1, v0, Lcom/android/camera/AnimationManager;->mTabContainer:Lcom/android/camera/ui/ModeTabRecyclerView;

    new-instance v2, Lcom/android/camera/AnimationManager$14;

    invoke-direct {v2, v0}, Lcom/android/camera/AnimationManager$14;-><init>(Lcom/android/camera/AnimationManager;)V

    invoke-virtual {v1, v2}, Landroidx/recyclerview/widget/RecyclerView;->addOnScrollListener(Landroidx/recyclerview/widget/RecyclerView$OnScrollListener;)V

    .line 1720
    iget-object v1, v0, Lcom/android/camera/AnimationManager;->mCameraActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v1}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f0702ac

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v1

    .line 1721
    iget-object v2, v0, Lcom/android/camera/AnimationManager;->mCameraActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v2}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f0702ad

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v2

    .line 1722
    iget-object v3, v0, Lcom/android/camera/AnimationManager;->mTabContainer:Lcom/android/camera/ui/ModeTabRecyclerView;

    new-instance v4, Lcom/android/camera/AnimationManager$SpacesItemDecoration;

    invoke-direct {v4, v0, v1, v2}, Lcom/android/camera/AnimationManager$SpacesItemDecoration;-><init>(Lcom/android/camera/AnimationManager;II)V

    invoke-virtual {v3, v4}, Landroidx/recyclerview/widget/RecyclerView;->addItemDecoration(Landroidx/recyclerview/widget/RecyclerView$ItemDecoration;)V

    .line 1723
    new-instance v1, Landroid/graphics/Point;

    sget v3, Lcom/android/camera/AnimationManager;->mScreenWidth:I

    div-int/2addr v3, v9

    add-int/lit8 v2, v2, 0x1

    invoke-direct {v1, v3, v2}, Landroid/graphics/Point;-><init>(II)V

    iput-object v1, v0, Lcom/android/camera/AnimationManager;->mCenterPoint:Landroid/graphics/Point;

    .line 1724
    new-instance v1, Lcom/android/camera/AnimationManager$RecyclerviewAdapter;

    iget-object v2, v0, Lcom/android/camera/AnimationManager;->mCameraActivity:Lcom/android/camera/CameraActivity;

    iget-object v3, v0, Lcom/android/camera/AnimationManager;->mModeNameList:Ljava/util/List;

    iget-object v4, v0, Lcom/android/camera/AnimationManager;->mModeIdList:Ljava/util/List;

    invoke-direct {v1, v0, v2, v3, v4}, Lcom/android/camera/AnimationManager$RecyclerviewAdapter;-><init>(Lcom/android/camera/AnimationManager;Landroid/content/Context;Ljava/util/List;Ljava/util/List;)V

    iput-object v1, v0, Lcom/android/camera/AnimationManager;->adapter:Lcom/android/camera/AnimationManager$RecyclerviewAdapter;

    .line 1725
    iget-object v2, v0, Lcom/android/camera/AnimationManager;->mTabContainer:Lcom/android/camera/ui/ModeTabRecyclerView;

    invoke-virtual {v2, v1}, Landroidx/recyclerview/widget/RecyclerView;->setAdapter(Landroidx/recyclerview/widget/RecyclerView$Adapter;)V

    .line 1726
    new-instance v1, Lcom/android/camera/CustomItemTouchCallback;

    iget-object v2, v0, Lcom/android/camera/AnimationManager;->mCameraActivity:Lcom/android/camera/CameraActivity;

    iget-object v3, v0, Lcom/android/camera/AnimationManager;->adapter:Lcom/android/camera/AnimationManager$RecyclerviewAdapter;

    invoke-direct {v1, v2, v3}, Lcom/android/camera/CustomItemTouchCallback;-><init>(Landroid/content/Context;Lcom/android/camera/ItemTouchStatus;)V

    .line 1727
    new-instance v2, Landroidx/recyclerview/widget/ItemTouchHelper;

    invoke-direct {v2, v1}, Landroidx/recyclerview/widget/ItemTouchHelper;-><init>(Landroidx/recyclerview/widget/ItemTouchHelper$Callback;)V

    .line 1728
    iget-object v3, v0, Lcom/android/camera/AnimationManager;->mTabContainer:Lcom/android/camera/ui/ModeTabRecyclerView;

    invoke-virtual {v2, v3}, Landroidx/recyclerview/widget/ItemTouchHelper;->attachToRecyclerView(Landroidx/recyclerview/widget/RecyclerView;)V

    .line 1729
    iget-object v2, v0, Lcom/android/camera/AnimationManager;->mCameraActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v2}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2, v8}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    iget-object v3, v0, Lcom/android/camera/AnimationManager;->mCameraActivity:Lcom/android/camera/CameraActivity;

    .line 1730
    invoke-virtual {v3}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    const v4, 0x7f1209a7

    invoke-virtual {v3, v4}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v3

    iget-object v0, v0, Lcom/android/camera/AnimationManager;->mCameraActivity:Lcom/android/camera/CameraActivity;

    .line 1731
    invoke-virtual {v0}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v4, 0x7f120268

    invoke-virtual {v0, v4}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v0

    filled-new-array {v2, v3, v0}, [Ljava/lang/String;

    move-result-object v0

    .line 1729
    invoke-virtual {v1, v0}, Lcom/android/camera/CustomItemTouchCallback;->setFixedPosition([Ljava/lang/String;)V

    return-void
.end method

.method public getAnimationScaleValue()F
    .locals 1

    .line 1201
    iget v0, p0, Lcom/android/camera/AnimationManager;->mNextTextureViewHeight:I

    int-to-float v0, v0

    iget p0, p0, Lcom/android/camera/AnimationManager;->mLastTextureViewHeight:I

    int-to-float p0, p0

    div-float/2addr v0, p0

    return v0
.end method

.method public getBlurBitmap(Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;
    .locals 2

    const/4 v0, 0x6

    const/high16 v1, 0x41700000    # 15.0f

    .line 1079
    invoke-virtual {p0, p1, v0, v1}, Lcom/android/camera/AnimationManager;->getBlurBitmap(Landroid/graphics/Bitmap;IF)Landroid/graphics/Bitmap;

    move-result-object p0

    return-object p0
.end method

.method public getBlurBitmap(Landroid/graphics/Bitmap;IF)Landroid/graphics/Bitmap;
    .locals 2

    if-eqz p1, :cond_1

    .line 1086
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v0

    if-nez v0, :cond_1

    .line 1087
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "mBlur width = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "mBlur.getHeight() = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "CAM_AnimationManager"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1088
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    div-int/2addr v0, p2

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v1

    div-int/2addr v1, p2

    const/4 p2, 0x1

    invoke-static {p1, v0, v1, p2}, Landroid/graphics/Bitmap;->createScaledBitmap(Landroid/graphics/Bitmap;IIZ)Landroid/graphics/Bitmap;

    move-result-object p1

    .line 1089
    iget-object p0, p0, Lcom/android/camera/AnimationManager;->mCameraActivity:Lcom/android/camera/CameraActivity;

    invoke-static {p1, p0, p3}, Lcom/android/camera/util/CameraUtil;->blurBitmap(Landroid/graphics/Bitmap;Landroid/content/Context;F)Landroid/graphics/Bitmap;

    move-result-object p0

    const/4 p2, 0x0

    .line 1090
    invoke-static {p0, p2, p2}, Lcom/android/camera/util/CameraUtil;->rotateAndMirror(Landroid/graphics/Bitmap;IZ)Landroid/graphics/Bitmap;

    move-result-object p0

    if-eqz p1, :cond_0

    .line 1091
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result p2

    if-nez p2, :cond_0

    .line 1092
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->recycle()V

    :cond_0
    move-object p1, p0

    :cond_1
    return-object p1
.end method

.method public getBottomBlockerAlpha(F)F
    .locals 0

    .line 1231
    invoke-virtual {p0}, Lcom/android/camera/AnimationManager;->getStandardBottomMargin()I

    move-result p0

    int-to-float p0, p0

    cmpl-float p0, p1, p0

    if-ltz p0, :cond_0

    const/high16 p0, 0x3f800000    # 1.0f

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public getBottomScaleValue(FF)F
    .locals 1

    .line 1215
    invoke-virtual {p0}, Lcom/android/camera/AnimationManager;->getStandardBottomMargin()I

    move-result v0

    int-to-float v0, v0

    cmpg-float p1, p1, v0

    if-gez p1, :cond_0

    .line 1216
    invoke-virtual {p0}, Lcom/android/camera/AnimationManager;->getStandardBottomMargin()I

    .line 1217
    :cond_0
    invoke-virtual {p0}, Lcom/android/camera/AnimationManager;->getStandardBottomMargin()I

    move-result p1

    int-to-float p1, p1

    cmpg-float p1, p2, p1

    if-gtz p1, :cond_1

    .line 1218
    invoke-virtual {p0}, Lcom/android/camera/AnimationManager;->getStandardBottomMargin()I

    move-result p1

    int-to-float p2, p1

    .line 1219
    :cond_1
    invoke-virtual {p0}, Lcom/android/camera/AnimationManager;->getParamBottomMargin()I

    move-result p0

    int-to-float p0, p0

    div-float/2addr p2, p0

    return p2
.end method

.method public getCameraTabEditView()Lcom/android/camera/ui/tabedit/CameraTabEditView;
    .locals 0

    .line 1839
    iget-object p0, p0, Lcom/android/camera/AnimationManager;->mCameraActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/camera/CaptureUI;->getCameraTabEditView()Lcom/android/camera/ui/tabedit/CameraTabEditView;

    move-result-object p0

    return-object p0
.end method

.method public getFirstLines()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .line 1889
    iget-object v0, p0, Lcom/android/camera/AnimationManager;->firstTabLines:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 1890
    invoke-virtual {p0}, Lcom/android/camera/AnimationManager;->getSmallTabMode()Ljava/lang/Boolean;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_0

    iget v0, p0, Lcom/android/camera/AnimationManager;->mSmallTabModeId:I

    if-eqz v0, :cond_0

    .line 1891
    invoke-static {v0}, Lcom/android/camera/ui/tabedit/ModeCreate;->getSmallTabModeList(I)Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/android/camera/AnimationManager;->firstTabLines:Ljava/util/List;

    goto :goto_0

    .line 1894
    :cond_0
    invoke-static {}, Lcom/android/camera/ui/tabedit/ModeCreate;->getCameraTabModeList()Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/android/camera/AnimationManager;->firstTabLines:Ljava/util/List;

    .line 1897
    :goto_0
    iget-object p0, p0, Lcom/android/camera/AnimationManager;->firstTabLines:Ljava/util/List;

    return-object p0
.end method

.method public getFirstList()[I
    .locals 5

    .line 1854
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 1855
    invoke-virtual {p0}, Lcom/android/camera/AnimationManager;->getSmallTabMode()Ljava/lang/Boolean;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_0

    iget v0, p0, Lcom/android/camera/AnimationManager;->mSmallTabModeId:I

    if-eqz v0, :cond_0

    .line 1856
    invoke-static {v0}, Lcom/android/camera/ui/tabedit/ModeCreate;->getSmallTabModeList(I)Ljava/util/List;

    move-result-object v0

    goto :goto_0

    .line 1859
    :cond_0
    invoke-static {}, Lcom/android/camera/ui/tabedit/ModeCreate;->getCameraTabModeList()Ljava/util/List;

    move-result-object v0

    :goto_0
    const/4 v1, 0x0

    if-eqz v0, :cond_1

    .line 1861
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v2

    if-lez v2, :cond_1

    .line 1862
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v2

    new-array v2, v2, [I

    iput-object v2, p0, Lcom/android/camera/AnimationManager;->firstList:[I

    move v2, v1

    .line 1863
    :goto_1
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v3

    if-ge v2, v3, :cond_1

    .line 1864
    iget-object v3, p0, Lcom/android/camera/AnimationManager;->firstList:[I

    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Integer;

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    aput v4, v3, v2

    .line 1865
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "firstList ["

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, " = "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p0, Lcom/android/camera/AnimationManager;->firstList:[I

    aget v4, v4, v2

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v4, "CAM_AnimationManager"

    invoke-static {v4, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    .line 1869
    :cond_1
    iget-object v2, p0, Lcom/android/camera/AnimationManager;->mCameraActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v2}, Lcom/android/camera/CameraActivity;->isCaptureIntent()Z

    move-result v2

    if-eqz v2, :cond_2

    .line 1871
    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 1872
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1873
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v2

    new-array v2, v2, [I

    iput-object v2, p0, Lcom/android/camera/AnimationManager;->firstList:[I

    .line 1874
    :goto_2
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_2

    .line 1875
    iget-object v2, p0, Lcom/android/camera/AnimationManager;->firstList:[I

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    aput v3, v2, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    .line 1878
    :cond_2
    iget-object p0, p0, Lcom/android/camera/AnimationManager;->firstList:[I

    return-object p0
.end method

.method public getFirstLocated()Ljava/lang/Boolean;
    .locals 0

    .line 1393
    iget-boolean p0, p0, Lcom/android/camera/AnimationManager;->mFirstLocated:Z

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public getKemengSettingSt()Z
    .locals 2

    .line 1961
    iget-object p0, p0, Lcom/android/camera/AnimationManager;->mCameraActivity:Lcom/android/camera/CameraActivity;

    .line 1962
    invoke-static {p0}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v0, "kemeng_function_setting"

    const/4 v1, 0x1

    .line 1963
    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p0

    return p0
.end method

.method public getModuleTextureViewHeight(IIF)I
    .locals 1

    int-to-float v0, p2

    div-float/2addr v0, p3

    float-to-int v0, v0

    .line 1194
    invoke-static {p1, v0}, Ljava/lang/Math;->min(II)I

    int-to-float p1, p1

    mul-float/2addr p1, p3

    float-to-int p1, p1

    .line 1195
    invoke-static {p2, p1}, Ljava/lang/Math;->min(II)I

    move-result p1

    .line 1196
    iput p1, p0, Lcom/android/camera/AnimationManager;->mNextTextureViewHeight:I

    return p1
.end method

.method public getMoreLines()Ljava/util/List;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .line 1901
    invoke-virtual {p0}, Lcom/android/camera/AnimationManager;->getCameraTabEditView()Lcom/android/camera/ui/tabedit/CameraTabEditView;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/ui/tabedit/CameraTabEditView;->getModeActionMore()Lcom/android/camera/ui/tabedit/ModeAction;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 1902
    iget-object v0, p0, Lcom/android/camera/AnimationManager;->moreTabLines:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 1903
    invoke-virtual {p0}, Lcom/android/camera/AnimationManager;->getCameraTabEditView()Lcom/android/camera/ui/tabedit/CameraTabEditView;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/ui/tabedit/CameraTabEditView;->getModeActionMore()Lcom/android/camera/ui/tabedit/ModeAction;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/ui/tabedit/ModeAction;->getCurrentTabEditDraws()Ljava/util/List;

    move-result-object v0

    .line 1904
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/camera/ui/tabedit/CameraTabEditDraw;

    .line 1905
    invoke-virtual {v1}, Lcom/android/camera/ui/tabedit/CameraTabEditDraw;->getTabModeBean()Lcom/android/camera/ui/tabedit/CameraTabModeBean;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/camera/ui/tabedit/CameraTabModeBean;->getTabModeId()I

    move-result v1

    .line 1906
    iget-object v2, p0, Lcom/android/camera/AnimationManager;->moreTabLines:Ljava/util/List;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v2, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 1909
    :cond_0
    iget-object p0, p0, Lcom/android/camera/AnimationManager;->moreTabLines:Ljava/util/List;

    return-object p0
.end method

.method public getNavigationBlockerAlpha(F)F
    .locals 2

    const/4 v0, 0x0

    cmpl-float v1, p1, v0

    if-lez v1, :cond_0

    .line 1238
    invoke-virtual {p0}, Lcom/android/camera/AnimationManager;->getStandardBottomMargin()I

    move-result p0

    int-to-float p0, p0

    cmpg-float p0, p1, p0

    if-gez p0, :cond_0

    const/high16 p0, 0x3f800000    # 1.0f

    return p0

    :cond_0
    return v0
.end method

.method public getNextBottomMargin()I
    .locals 2

    .line 1249
    sget v0, Lcom/android/camera/AnimationManager;->mScreenHeight:I

    iget v1, p0, Lcom/android/camera/AnimationManager;->mNextTopMargin:I

    sub-int/2addr v0, v1

    iget v1, p0, Lcom/android/camera/AnimationManager;->mNextTextureViewHeight:I

    sub-int/2addr v0, v1

    iput v0, p0, Lcom/android/camera/AnimationManager;->mNextBottomMargin:I

    return v0
.end method

.method public getNextModulePreviewRatio(I)F
    .locals 8

    const v0, 0x400e38e4

    const v1, 0x7f120665

    const/16 v2, 0x8

    const v3, 0x3faaaaab

    const v4, 0x7f120663

    const v5, 0x3fe38e39

    if-eqz p1, :cond_9

    const/4 v6, 0x2

    if-eq p1, v6, :cond_9

    if-eq p1, v2, :cond_9

    const/16 v6, 0xb

    if-eq p1, v6, :cond_9

    const/16 v6, 0x13

    if-eq p1, v6, :cond_9

    const/16 v6, 0xc

    if-eq p1, v6, :cond_9

    const/16 v6, 0xe

    if-eq p1, v6, :cond_9

    const/16 v6, 0x9

    if-ne p1, v6, :cond_0

    goto/16 :goto_1

    :cond_0
    const/16 v2, 0x1e

    if-eq p1, v2, :cond_6

    const/16 v2, 0x1f

    if-eq p1, v2, :cond_6

    const/16 v2, 0x20

    if-eq p1, v2, :cond_6

    const/16 v2, 0x25

    if-ne p1, v2, :cond_1

    goto :goto_0

    :cond_1
    const/16 v0, 0x32

    if-ne p1, v0, :cond_2

    .line 1176
    iget-object p1, p0, Lcom/android/camera/AnimationManager;->mCameraActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {p1}, Lcom/android/camera/CameraActivity;->getCameraUI()Lcom/android/camera/CameraUI;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/camera/CameraUI;->getRealScreenHeight()I

    move-result p1

    int-to-float p1, p1

    iget-object v0, p0, Lcom/android/camera/AnimationManager;->mCameraActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCameraUI()Lcom/android/camera/CameraUI;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/CameraUI;->getRealScreenWidth()I

    move-result v0

    int-to-float v0, v0

    div-float/2addr p1, v0

    iput p1, p0, Lcom/android/camera/AnimationManager;->mAspectRatio:F

    goto/16 :goto_3

    :cond_2
    const/16 v0, 0x22

    if-ne p1, v0, :cond_3

    .line 1178
    iget-object p1, p0, Lcom/android/camera/AnimationManager;->mCameraActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {p1}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxy()Lcom/android/camera/IModuleProxy;

    move-result-object p1

    invoke-interface {p1}, Lcom/android/camera/IModuleProxy;->getPictureSize()Ljava/lang/String;

    move-result-object p1

    const/16 v0, 0x78

    .line 1179
    invoke-virtual {p1, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    const/4 v1, 0x0

    .line 1180
    invoke-virtual {p1, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    add-int/lit8 v0, v0, 0x1

    .line 1181
    invoke-virtual {p1, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1

    int-to-float v0, v1

    int-to-float p1, p1

    div-float/2addr v0, p1

    .line 1182
    iput v0, p0, Lcom/android/camera/AnimationManager;->mAspectRatio:F

    goto/16 :goto_3

    :cond_3
    const/16 v0, 0x15

    if-ne p1, v0, :cond_4

    .line 1184
    iput v5, p0, Lcom/android/camera/AnimationManager;->mAspectRatio:F

    goto/16 :goto_3

    :cond_4
    const/16 v0, 0x23

    if-ne p1, v0, :cond_5

    .line 1186
    iput v5, p0, Lcom/android/camera/AnimationManager;->mAspectRatio:F

    goto/16 :goto_3

    .line 1188
    :cond_5
    iput v3, p0, Lcom/android/camera/AnimationManager;->mAspectRatio:F

    goto/16 :goto_3

    .line 1155
    :cond_6
    :goto_0
    iget p1, p0, Lcom/android/camera/AnimationManager;->mCameraId:I

    .line 1165
    invoke-static {p1}, Lcom/android/camera/util/CameraUtil;->getRatioCameraId(I)I

    move-result p1

    .line 1166
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v2

    const-string v3, "pref_camera2_video_aspect_ratio_key"

    invoke-virtual {v2, v3, p1}, Lcom/android/camera/SettingsManager;->getValue(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_7

    .line 1168
    iget-object p1, p0, Lcom/android/camera/AnimationManager;->mCameraActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {p1}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1, v4}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p1

    .line 1170
    :cond_7
    iget-object v2, p0, Lcom/android/camera/AnimationManager;->mCameraActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v2}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2, v4}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_8

    .line 1171
    iput v5, p0, Lcom/android/camera/AnimationManager;->mAspectRatio:F

    goto/16 :goto_3

    .line 1172
    :cond_8
    iget-object v2, p0, Lcom/android/camera/AnimationManager;->mCameraActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v2}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_f

    .line 1173
    iput v0, p0, Lcom/android/camera/AnimationManager;->mAspectRatio:F

    goto/16 :goto_3

    .line 1113
    :cond_9
    :goto_1
    iget p1, p0, Lcom/android/camera/AnimationManager;->mCameraId:I

    .line 1114
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v6

    const-string v7, "pref_camera2_wide_angle_state_key"

    invoke-virtual {v6, v7}, Lcom/android/camera/SettingsManager;->getValue(Ljava/lang/String;)Ljava/lang/String;

    if-nez p1, :cond_a

    .line 1116
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    invoke-static {}, Lcom/android/camera/SettingsManager;->getDualZoomId()Ljava/lang/String;

    move-result-object v6

    if-eqz v6, :cond_a

    .line 1117
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    invoke-static {}, Lcom/android/camera/SettingsManager;->getDualZoomId()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    .line 1132
    :cond_a
    invoke-static {p1}, Lcom/android/camera/util/CameraUtil;->getRatioCameraId(I)I

    move-result p1

    .line 1133
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v6

    const-string v7, "pref_camera2_photo_aspect_ratio_key"

    invoke-virtual {v6, v7, p1}, Lcom/android/camera/SettingsManager;->getValue(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p1

    const v6, 0x7f120664

    if-nez p1, :cond_b

    .line 1135
    iget-object p1, p0, Lcom/android/camera/AnimationManager;->mCameraActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {p1}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1, v6}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p1

    .line 1137
    :cond_b
    iget-object v7, p0, Lcom/android/camera/AnimationManager;->mCameraActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v7}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v7

    invoke-virtual {v7, v6}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {p1, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_c

    .line 1138
    iput v3, p0, Lcom/android/camera/AnimationManager;->mAspectRatio:F

    goto :goto_2

    .line 1139
    :cond_c
    iget-object v6, p0, Lcom/android/camera/AnimationManager;->mCameraActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v6}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v6

    invoke-virtual {v6, v4}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_d

    .line 1140
    iput v5, p0, Lcom/android/camera/AnimationManager;->mAspectRatio:F

    goto :goto_2

    .line 1141
    :cond_d
    iget-object v4, p0, Lcom/android/camera/AnimationManager;->mCameraActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v4}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    invoke-virtual {v4, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_e

    .line 1142
    iput v0, p0, Lcom/android/camera/AnimationManager;->mAspectRatio:F

    .line 1144
    :cond_e
    :goto_2
    iget-object p1, p0, Lcom/android/camera/AnimationManager;->mCameraActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {p1}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result p1

    if-ne p1, v2, :cond_f

    iget-object p1, p0, Lcom/android/camera/AnimationManager;->mCameraActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {p1}, Lcom/android/camera/CameraActivity;->getCurrentModule()Lcom/android/camera/CaptureModule;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/camera/CaptureModule;->isRawCaptureOn()Z

    move-result p1

    if-eqz p1, :cond_f

    .line 1145
    iput v3, p0, Lcom/android/camera/AnimationManager;->mAspectRatio:F

    .line 1190
    :cond_f
    :goto_3
    iget p0, p0, Lcom/android/camera/AnimationManager;->mAspectRatio:F

    return p0
.end method

.method public getNextNavigationMargin()I
    .locals 4

    .line 1254
    sget v0, Lcom/android/camera/AnimationManager;->mScreenHeight:I

    invoke-virtual {p0}, Lcom/android/camera/AnimationManager;->getStandardTopMargin()I

    move-result v1

    sub-int/2addr v0, v1

    sget v1, Lcom/android/camera/AnimationManager;->mScreenWidth:I

    sget v2, Lcom/android/camera/AnimationManager;->mScreenHeight:I

    const v3, 0x3fe38e39

    invoke-virtual {p0, v1, v2, v3}, Lcom/android/camera/AnimationManager;->getModuleTextureViewHeight(IIF)I

    move-result v1

    sub-int/2addr v0, v1

    iput v0, p0, Lcom/android/camera/AnimationManager;->mNextNavigationMargin:I

    return v0
.end method

.method public getNextTopMargin(F)I
    .locals 0

    .line 1245
    iget-object p0, p0, Lcom/android/camera/AnimationManager;->mCameraActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {p0, p1}, Lcom/android/camera/CameraActivity;->getTopBarMargin(F)I

    move-result p0

    return p0
.end method

.method public getParamBottomMargin()I
    .locals 2

    .line 1268
    iget-object v0, p0, Lcom/android/camera/AnimationManager;->mBottomBlockerParams:Landroid/widget/FrameLayout$LayoutParams;

    if-eqz v0, :cond_0

    .line 1269
    iget p0, v0, Landroid/widget/FrameLayout$LayoutParams;->height:I

    return p0

    :cond_0
    const-string v0, "CAM_AnimationManager"

    const-string v1, "getParamBottomMargin() : mBottomBlockerParams = null"

    .line 1271
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1272
    iget v0, p0, Lcom/android/camera/AnimationManager;->mNextBottomMargin:I

    invoke-virtual {p0}, Lcom/android/camera/AnimationManager;->getStandardBottomMargin()I

    move-result v1

    if-ge v0, v1, :cond_1

    invoke-virtual {p0}, Lcom/android/camera/AnimationManager;->getStandardBottomMargin()I

    move-result p0

    goto :goto_0

    :cond_1
    iget p0, p0, Lcom/android/camera/AnimationManager;->mNextBottomMargin:I

    :goto_0
    return p0
.end method

.method public getParamTopMargin()I
    .locals 2

    .line 1259
    iget-object v0, p0, Lcom/android/camera/AnimationManager;->mTopBlockerParams:Landroid/widget/FrameLayout$LayoutParams;

    if-eqz v0, :cond_0

    .line 1260
    iget p0, v0, Landroid/widget/FrameLayout$LayoutParams;->height:I

    return p0

    :cond_0
    const-string v0, "CAM_AnimationManager"

    const-string v1, "getParamTopMargin() : mTopBlockerParams = null"

    .line 1262
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1263
    iget v0, p0, Lcom/android/camera/AnimationManager;->mNextTopMargin:I

    invoke-virtual {p0}, Lcom/android/camera/AnimationManager;->getStandardTopMargin()I

    move-result v1

    if-ge v0, v1, :cond_1

    invoke-virtual {p0}, Lcom/android/camera/AnimationManager;->getStandardTopMargin()I

    move-result p0

    goto :goto_0

    :cond_1
    iget p0, p0, Lcom/android/camera/AnimationManager;->mNextTopMargin:I

    :goto_0
    return p0
.end method

.method public getPivotYValue()F
    .locals 4

    .line 1289
    iget v0, p0, Lcom/android/camera/AnimationManager;->mNextTopMargin:I

    iget v1, p0, Lcom/android/camera/AnimationManager;->mLastTopMargin:I

    sub-int v2, v0, v1

    if-gez v2, :cond_0

    sub-int v2, v1, v0

    .line 1292
    :cond_0
    iget v0, p0, Lcom/android/camera/AnimationManager;->mNextBottomMargin:I

    iget v1, p0, Lcom/android/camera/AnimationManager;->mLastBottomMargin:I

    sub-int v3, v0, v1

    if-gez v3, :cond_1

    sub-int v3, v1, v0

    :cond_1
    add-int/2addr v3, v2

    if-eqz v3, :cond_2

    int-to-float v0, v2

    int-to-float v1, v3

    div-float/2addr v0, v1

    goto :goto_0

    :cond_2
    const/4 v0, 0x0

    .line 1298
    :goto_0
    iget p0, p0, Lcom/android/camera/AnimationManager;->mLastTextureViewHeight:I

    int-to-float p0, p0

    mul-float/2addr v0, p0

    return v0
.end method

.method public getPreviewCoverBlurBitmap()Landroid/graphics/Bitmap;
    .locals 0

    .line 474
    iget-object p0, p0, Lcom/android/camera/AnimationManager;->mPreviewCoverBlurBitmap:Landroid/graphics/Bitmap;

    return-object p0
.end method

.method public getPreviewCoverThumbnail()Landroid/widget/ImageView;
    .locals 0

    .line 1385
    iget-object p0, p0, Lcom/android/camera/AnimationManager;->mPreviewCoverThumbnail:Landroid/widget/ImageView;

    return-object p0
.end method

.method public getSmallTabMode()Ljava/lang/Boolean;
    .locals 0

    .line 231
    iget-object p0, p0, Lcom/android/camera/AnimationManager;->isSmallTabMode:Ljava/lang/Boolean;

    return-object p0
.end method

.method public getStandardBottomMargin()I
    .locals 4

    .line 1283
    sget v0, Lcom/android/camera/AnimationManager;->mScreenHeight:I

    invoke-virtual {p0}, Lcom/android/camera/AnimationManager;->getStandardTopMargin()I

    move-result v1

    sub-int/2addr v0, v1

    sget v1, Lcom/android/camera/AnimationManager;->mScreenWidth:I

    sget v2, Lcom/android/camera/AnimationManager;->mScreenHeight:I

    const v3, 0x3faaaaab

    invoke-virtual {p0, v1, v2, v3}, Lcom/android/camera/AnimationManager;->getModuleTextureViewHeight(IIF)I

    move-result p0

    sub-int/2addr v0, p0

    return v0
.end method

.method public getStandardTopMargin()I
    .locals 1

    const v0, 0x3faaaaab

    .line 1278
    iget-object p0, p0, Lcom/android/camera/AnimationManager;->mCameraActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {p0, v0}, Lcom/android/camera/CameraActivity;->getTopBarMargin(F)I

    move-result p0

    return p0
.end method

.method public getTopBlockerAlpha(F)F
    .locals 0

    .line 1224
    invoke-virtual {p0}, Lcom/android/camera/AnimationManager;->getStandardTopMargin()I

    move-result p0

    int-to-float p0, p0

    cmpl-float p0, p1, p0

    if-ltz p0, :cond_0

    const/high16 p0, 0x3f800000    # 1.0f

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public getTopScaleValue(FF)F
    .locals 1

    .line 1206
    invoke-virtual {p0}, Lcom/android/camera/AnimationManager;->getStandardTopMargin()I

    move-result v0

    int-to-float v0, v0

    cmpg-float p1, p1, v0

    if-gez p1, :cond_0

    .line 1207
    invoke-virtual {p0}, Lcom/android/camera/AnimationManager;->getStandardTopMargin()I

    .line 1208
    :cond_0
    invoke-virtual {p0}, Lcom/android/camera/AnimationManager;->getStandardTopMargin()I

    move-result p1

    int-to-float p1, p1

    cmpg-float p1, p2, p1

    if-gez p1, :cond_1

    .line 1209
    invoke-virtual {p0}, Lcom/android/camera/AnimationManager;->getStandardTopMargin()I

    move-result p1

    int-to-float p2, p1

    .line 1210
    :cond_1
    invoke-virtual {p0}, Lcom/android/camera/AnimationManager;->getParamTopMargin()I

    move-result p0

    int-to-float p0, p0

    div-float/2addr p2, p0

    return p2
.end method

.method public hidePreviewBlur()V
    .locals 3

    const-string v0, "hidePreviewBlur"

    const-string v1, "CAM_AnimationManager"

    .line 356
    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 357
    iget-object v0, p0, Lcom/android/camera/AnimationManager;->mCameraActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getStartSettingsActivityStatus()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 360
    :cond_0
    iget-object v0, p0, Lcom/android/camera/AnimationManager;->mHandler:Lcom/android/camera/AnimationManager$MyHandler;

    const/4 v2, 0x1

    invoke-virtual {v0, v2}, Landroid/os/Handler;->hasMessages(I)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 361
    iget-object v0, p0, Lcom/android/camera/AnimationManager;->mHandler:Lcom/android/camera/AnimationManager$MyHandler;

    invoke-virtual {v0, v2}, Landroid/os/Handler;->removeMessages(I)V

    .line 363
    :cond_1
    iget-object v0, p0, Lcom/android/camera/AnimationManager;->mCameraActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getMainHandler()Landroid/os/Handler;

    move-result-object v0

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/android/camera/AnimationManager;->mCameraActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getMainHandler()Landroid/os/Handler;

    move-result-object v0

    const/16 v2, 0xcb

    invoke-virtual {v0, v2}, Landroid/os/Handler;->hasMessages(I)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 364
    iget-object v0, p0, Lcom/android/camera/AnimationManager;->mCameraActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getMainHandler()Landroid/os/Handler;

    move-result-object v0

    invoke-virtual {v0, v2}, Landroid/os/Handler;->removeMessages(I)V

    .line 372
    :cond_2
    iget-object v0, p0, Lcom/android/camera/AnimationManager;->mPreviewCover:Landroid/widget/ImageView;

    if-eqz v0, :cond_4

    invoke-virtual {v0}, Landroid/widget/ImageView;->getVisibility()I

    move-result v0

    if-nez v0, :cond_4

    const-string v0, "hidePreviewBlur: setVisibility(GONE)"

    .line 373
    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 374
    iget-object v0, p0, Lcom/android/camera/AnimationManager;->mPreviewCover:Landroid/widget/ImageView;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 375
    iget-object v0, p0, Lcom/android/camera/AnimationManager;->mCameraActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->isCaptureIntent()Z

    move-result v0

    if-nez v0, :cond_3

    iget-boolean v0, p0, Lcom/android/camera/AnimationManager;->mIsShowFirstPreviewBlur:Z

    if-nez v0, :cond_3

    .line 376
    iget-object v0, p0, Lcom/android/camera/AnimationManager;->mCameraActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCurrentModule()Lcom/android/camera/CaptureModule;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/CaptureModule;->unlockFocus()V

    :cond_3
    const/4 v0, 0x0

    .line 378
    iput-boolean v0, p0, Lcom/android/camera/AnimationManager;->mIsShowFirstPreviewBlur:Z

    :cond_4
    return-void
.end method

.method public hidePreviewBlur(Landroid/widget/ImageView;)V
    .locals 1

    const-string p0, "CAM_AnimationManager"

    const-string v0, "hidePreviewBlur():"

    .line 348
    invoke-static {p0, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    if-eqz p1, :cond_0

    .line 350
    invoke-virtual {p1}, Landroid/widget/ImageView;->getVisibility()I

    move-result p0

    if-nez p0, :cond_0

    const/16 p0, 0x8

    .line 351
    invoke-virtual {p1, p0}, Landroid/widget/ImageView;->setVisibility(I)V

    :cond_0
    return-void
.end method

.method public hidePreviewBlurWidthAnim()V
    .locals 4

    const-string v0, "hidePreviewBlurWidthAnim"

    const-string v1, "CAM_AnimationManager"

    .line 383
    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 384
    iget-object v0, p0, Lcom/android/camera/AnimationManager;->mPreviewCover:Landroid/widget/ImageView;

    if-eqz v0, :cond_6

    invoke-virtual {v0}, Landroid/widget/ImageView;->getVisibility()I

    move-result v0

    if-nez v0, :cond_6

    .line 385
    iget-object v0, p0, Lcom/android/camera/AnimationManager;->mHandler:Lcom/android/camera/AnimationManager$MyHandler;

    const/16 v2, 0xcb

    invoke-virtual {v0, v2}, Landroid/os/Handler;->hasMessages(I)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 386
    iget-object v0, p0, Lcom/android/camera/AnimationManager;->mHandler:Lcom/android/camera/AnimationManager$MyHandler;

    invoke-virtual {v0, v2}, Landroid/os/Handler;->removeMessages(I)V

    .line 388
    :cond_0
    iget-object v0, p0, Lcom/android/camera/AnimationManager;->mCameraActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getMainHandler()Landroid/os/Handler;

    move-result-object v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/android/camera/AnimationManager;->mCameraActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getMainHandler()Landroid/os/Handler;

    move-result-object v0

    invoke-virtual {v0, v2}, Landroid/os/Handler;->hasMessages(I)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 389
    iget-object v0, p0, Lcom/android/camera/AnimationManager;->mCameraActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getMainHandler()Landroid/os/Handler;

    move-result-object v0

    invoke-virtual {v0, v2}, Landroid/os/Handler;->removeMessages(I)V

    .line 391
    :cond_1
    iget-object v0, p0, Lcom/android/camera/AnimationManager;->mCameraActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getModuleChangeCount()I

    move-result v0

    if-eqz v0, :cond_2

    .line 392
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "hidePreviewBlurWidthAnim - getModuleChangeCount() = "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lcom/android/camera/AnimationManager;->mCameraActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getModuleChangeCount()I

    move-result p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 394
    :cond_2
    iget-object v0, p0, Lcom/android/camera/AnimationManager;->mCameraActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->isSwitchingMode()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_3

    .line 395
    iget-object v0, p0, Lcom/android/camera/AnimationManager;->mCameraActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0, v1}, Lcom/android/camera/CameraActivity;->setSwitchingMode(Z)V

    .line 397
    :cond_3
    iget-object v0, p0, Lcom/android/camera/AnimationManager;->mCameraActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndexForQuick()I

    move-result v0

    const/16 v2, 0x15

    const/4 v3, 0x1

    if-eq v0, v2, :cond_4

    iget-object v0, p0, Lcom/android/camera/AnimationManager;->mCameraActivity:Lcom/android/camera/CameraActivity;

    .line 398
    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndexForQuick()I

    move-result v0

    const/16 v2, 0x23

    if-ne v0, v2, :cond_5

    .line 399
    :cond_4
    iget-object v0, p0, Lcom/android/camera/AnimationManager;->mCameraActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCurrentModule()Lcom/android/camera/CaptureModule;

    move-result-object v0

    invoke-virtual {v0, v3}, Lcom/android/camera/CaptureModule;->setDualViewPreviewSwapButtonVisibility(Z)V

    .line 401
    :cond_5
    iget-object v0, p0, Lcom/android/camera/AnimationManager;->mPreviewCover:Landroid/widget/ImageView;

    new-array v2, v3, [F

    const/4 v3, 0x0

    aput v3, v2, v1

    const-string v1, "alpha"

    invoke-static {v0, v1, v2}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v0

    const-wide/16 v1, 0x5

    .line 402
    invoke-virtual {v0, v1, v2}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    .line 403
    new-instance v1, Lcom/android/camera/AnimationManager$2;

    invoke-direct {v1, p0}, Lcom/android/camera/AnimationManager$2;-><init>(Lcom/android/camera/AnimationManager;)V

    invoke-virtual {v0, v1}, Landroid/animation/ObjectAnimator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    .line 450
    iget-object v1, p0, Lcom/android/camera/AnimationManager;->mCameraActivity:Lcom/android/camera/CameraActivity;

    new-instance v2, Lcom/android/camera/AnimationManager$3;

    invoke-direct {v2, p0, v0}, Lcom/android/camera/AnimationManager$3;-><init>(Lcom/android/camera/AnimationManager;Landroid/animation/ObjectAnimator;)V

    invoke-virtual {v1, v2}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    :cond_6
    return-void
.end method

.method public hideSettingPopupAnim(Lcom/android/camera/ui/ParallaxListView;Landroid/animation/Animator$AnimatorListener;)V
    .locals 2

    .line 2458
    iget-object v0, p0, Lcom/android/camera/AnimationManager;->mHandler:Lcom/android/camera/AnimationManager$MyHandler;

    new-instance v1, Lcom/android/camera/AnimationManager$17;

    invoke-direct {v1, p0, p1, p2}, Lcom/android/camera/AnimationManager$17;-><init>(Lcom/android/camera/AnimationManager;Lcom/android/camera/ui/ParallaxListView;Landroid/animation/Animator$AnimatorListener;)V

    const-wide/16 p0, 0x0

    invoke-virtual {v0, v1, p0, p1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method public hideThumbnailPreviewAnimation()V
    .locals 2

    const-string v0, "CAM_AnimationManager"

    const-string v1, "hideThumbnailPreviewAnimation"

    .line 1356
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1357
    iget-object v0, p0, Lcom/android/camera/AnimationManager;->mHandler:Lcom/android/camera/AnimationManager$MyHandler;

    const/16 v1, 0xcd

    invoke-virtual {v0, v1}, Landroid/os/Handler;->hasMessages(I)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1358
    iget-object v0, p0, Lcom/android/camera/AnimationManager;->mHandler:Lcom/android/camera/AnimationManager$MyHandler;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeMessages(I)V

    .line 1360
    :cond_0
    iget-object v0, p0, Lcom/android/camera/AnimationManager;->mCameraActivity:Lcom/android/camera/CameraActivity;

    new-instance v1, Lcom/android/camera/AnimationManager$13;

    invoke-direct {v1, p0}, Lcom/android/camera/AnimationManager$13;-><init>(Lcom/android/camera/AnimationManager;)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public initUI()V
    .locals 2

    .line 1497
    iget-object v0, p0, Lcom/android/camera/AnimationManager;->mCameraActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getRootView()Landroid/widget/FrameLayout;

    move-result-object v0

    const v1, 0x7f090299

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/android/camera/AnimationManager;->mPreviewCoverThumbnail:Landroid/widget/ImageView;

    .line 1498
    iget-object v0, p0, Lcom/android/camera/AnimationManager;->mCameraActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getRootView()Landroid/widget/FrameLayout;

    move-result-object v0

    const v1, 0x7f090293

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/FrameLayout;

    iput-object v0, p0, Lcom/android/camera/AnimationManager;->mPreviewBackgroundThumbnailParent:Landroid/widget/FrameLayout;

    .line 1499
    iget-object v0, p0, Lcom/android/camera/AnimationManager;->mCameraActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getRootView()Landroid/widget/FrameLayout;

    move-result-object v0

    const v1, 0x7f090294

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/android/camera/AnimationManager;->mPreviewBackgroundThumbnail:Landroid/widget/ImageView;

    .line 1500
    iget-object v0, p0, Lcom/android/camera/AnimationManager;->mCameraActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getRootView()Landroid/widget/FrameLayout;

    move-result-object v0

    const v1, 0x7f09029a

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/android/camera/AnimationManager;->mPreviewCoverThumbnailTips:Landroid/widget/TextView;

    return-void
.end method

.method public isModuleInModeTab(I)Z
    .locals 5

    .line 1452
    iget-object v0, p0, Lcom/android/camera/AnimationManager;->tabModeListIds:[I

    const/4 v1, 0x1

    if-nez v0, :cond_0

    return v1

    :cond_0
    const/4 v0, 0x0

    move v2, v0

    .line 1454
    :goto_0
    iget-object v3, p0, Lcom/android/camera/AnimationManager;->tabModeListIds:[I

    array-length v4, v3

    if-ge v2, v4, :cond_2

    .line 1455
    aget v3, v3, v2

    if-ne v3, p1, :cond_1

    return v1

    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_2
    return v0
.end method

.method public isPreviewBlurShown()Z
    .locals 0

    .line 467
    iget-object p0, p0, Lcom/android/camera/AnimationManager;->mPreviewCover:Landroid/widget/ImageView;

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Landroid/widget/ImageView;->getVisibility()I

    move-result p0

    if-nez p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public isThumbnailPreviewBlurShown()Z
    .locals 0

    .line 1378
    iget-object p0, p0, Lcom/android/camera/AnimationManager;->mPreviewCoverThumbnail:Landroid/widget/ImageView;

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Landroid/widget/ImageView;->getVisibility()I

    move-result p0

    if-nez p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public makeFrontSoftUI()V
    .locals 4

    .line 1810
    iget-object v0, p0, Lcom/android/camera/AnimationManager;->mCameraActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f06002c

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getColor(I)I

    move-result v0

    iput v0, p0, Lcom/android/camera/AnimationManager;->mColorTextWhite:I

    .line 1812
    iget-object v0, p0, Lcom/android/camera/AnimationManager;->mCameraActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f0602f3

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getColor(I)I

    move-result v0

    iput v0, p0, Lcom/android/camera/AnimationManager;->mColorTextYellow:I

    .line 1813
    iget-object v0, p0, Lcom/android/camera/AnimationManager;->mTabTextViews:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    .line 1814
    invoke-virtual {v1}, Landroid/widget/TextView;->getTag()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    iget v3, p0, Lcom/android/camera/AnimationManager;->mCurrentTagId:I

    if-ne v2, v3, :cond_0

    .line 1815
    iget v2, p0, Lcom/android/camera/AnimationManager;->mColorTextYellow:I

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    const v2, 0x7f080097

    .line 1816
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setBackgroundResource(I)V

    goto :goto_0

    .line 1818
    :cond_0
    iget v2, p0, Lcom/android/camera/AnimationManager;->mColorTextWhite:I

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    const/4 v2, 0x0

    .line 1819
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setBackgroundResource(I)V

    goto :goto_0

    :cond_1
    return-void
.end method

.method public makeFrontSoftUIBack()V
    .locals 4

    .line 1825
    iget-object v0, p0, Lcom/android/camera/AnimationManager;->mCameraActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f0602f7

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getColor(I)I

    move-result v0

    iput v0, p0, Lcom/android/camera/AnimationManager;->mColorTextWhite:I

    .line 1827
    iget-object v0, p0, Lcom/android/camera/AnimationManager;->mCameraActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f0602f3

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getColor(I)I

    move-result v0

    iput v0, p0, Lcom/android/camera/AnimationManager;->mColorTextYellow:I

    .line 1828
    iget-object v0, p0, Lcom/android/camera/AnimationManager;->mTabTextViews:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    .line 1829
    invoke-virtual {v1}, Landroid/widget/TextView;->getTag()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    iget v3, p0, Lcom/android/camera/AnimationManager;->mCurrentTagId:I

    if-ne v2, v3, :cond_0

    .line 1830
    iget v2, p0, Lcom/android/camera/AnimationManager;->mColorTextYellow:I

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    const v2, 0x7f080097

    .line 1831
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setBackgroundResource(I)V

    goto :goto_0

    .line 1833
    :cond_0
    iget v2, p0, Lcom/android/camera/AnimationManager;->mColorTextWhite:I

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    const/4 v2, 0x0

    .line 1834
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setBackgroundResource(I)V

    goto :goto_0

    :cond_1
    return-void
.end method

.method public moveToPositon(I)V
    .locals 7

    const-string v0, "moveToPositon"

    const-string v1, "CAM_AnimationManager"

    .line 1504
    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1505
    iget-object v0, p0, Lcom/android/camera/AnimationManager;->mTabTextViews:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 1506
    :cond_0
    iput p1, p0, Lcom/android/camera/AnimationManager;->mCurrentTagId:I

    .line 1510
    iget-object v0, p0, Lcom/android/camera/AnimationManager;->mTabTextViews:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/widget/TextView;

    .line 1511
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "tagId ="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Landroid/widget/TextView;->getTag()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/Integer;

    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    move-result v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, "mTabTextViews.size="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v6, p0, Lcom/android/camera/AnimationManager;->mTabTextViews:Ljava/util/List;

    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v1, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1512
    invoke-virtual {v4}, Landroid/widget/TextView;->getTag()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Integer;

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    iget v5, p0, Lcom/android/camera/AnimationManager;->mCurrentTagId:I

    if-ne v4, v5, :cond_1

    goto :goto_1

    :cond_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 1515
    :cond_2
    :goto_1
    iput v3, p0, Lcom/android/camera/AnimationManager;->mCurrentCenterIndex:I

    .line 1516
    iget-object v0, p0, Lcom/android/camera/AnimationManager;->mTabTextViews:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    const/4 v4, 0x5

    if-lt v3, v0, :cond_3

    .line 1517
    invoke-virtual {p0, p1, v4, v2}, Lcom/android/camera/AnimationManager;->moveToPositon(III)V

    return-void

    .line 1520
    :cond_3
    iget-object v0, p0, Lcom/android/camera/AnimationManager;->mTabTextViews:Ljava/util/List;

    iget v3, p0, Lcom/android/camera/AnimationManager;->mCurrentCenterIndex:I

    invoke-interface {v0, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    invoke-direct {p0, v0}, Lcom/android/camera/AnimationManager;->getScrollDistance(Landroid/view/View;)I

    move-result v0

    .line 1521
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "mCurrentCenterIndex ="

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v5, p0, Lcom/android/camera/AnimationManager;->mCurrentCenterIndex:I

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, ",deltaX="

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1522
    iget-object v1, p0, Lcom/android/camera/AnimationManager;->mTabContainer:Lcom/android/camera/ui/ModeTabRecyclerView;

    invoke-virtual {v1, v0, v2}, Landroidx/recyclerview/widget/RecyclerView;->scrollBy(II)V

    .line 1523
    iget-object v0, p0, Lcom/android/camera/AnimationManager;->mTabContainer:Lcom/android/camera/ui/ModeTabRecyclerView;

    iget-object v1, p0, Lcom/android/camera/AnimationManager;->mCenterPoint:Landroid/graphics/Point;

    iget v3, v1, Landroid/graphics/Point;->x:I

    int-to-float v3, v3

    iget v1, v1, Landroid/graphics/Point;->y:I

    int-to-float v1, v1

    invoke-virtual {v0, v3, v1}, Landroidx/recyclerview/widget/RecyclerView;->findChildViewUnder(FF)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    if-eqz v0, :cond_4

    .line 1525
    invoke-virtual {v0}, Landroid/widget/TextView;->getTag()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    iget v3, p0, Lcom/android/camera/AnimationManager;->mCurrentTagId:I

    if-ne v1, v3, :cond_4

    .line 1526
    iget-object p1, p0, Lcom/android/camera/AnimationManager;->mCameraActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Landroid/widget/TextView;->getTag()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-virtual {p1, v1}, Lcom/android/camera/CameraActivity;->onModuleSelected(I)V

    .line 1528
    iget p0, p0, Lcom/android/camera/AnimationManager;->mColorTextYellow:I

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setTextColor(I)V

    goto :goto_2

    .line 1530
    :cond_4
    invoke-virtual {p0, p1, v4, v2}, Lcom/android/camera/AnimationManager;->moveToPositon(III)V

    :goto_2
    return-void
.end method

.method public moveToPositon(III)V
    .locals 7

    .line 1535
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "moveToPositon,tryTimes="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ",currentTimes="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "CAM_AnimationManager"

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    if-le p3, p2, :cond_0

    return-void

    .line 1537
    :cond_0
    iget-object v0, p0, Lcom/android/camera/AnimationManager;->mTabTextViews:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-nez v0, :cond_1

    return-void

    .line 1538
    :cond_1
    iput p1, p0, Lcom/android/camera/AnimationManager;->mCurrentTagId:I

    .line 1541
    iget-object v0, p0, Lcom/android/camera/AnimationManager;->mTabTextViews:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_3

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/widget/TextView;

    .line 1542
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "tagId ="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Landroid/widget/TextView;->getTag()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/Integer;

    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    move-result v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, "mTabTextViews.size="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v6, p0, Lcom/android/camera/AnimationManager;->mTabTextViews:Ljava/util/List;

    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v1, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1543
    invoke-virtual {v4}, Landroid/widget/TextView;->getTag()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Integer;

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    iget v5, p0, Lcom/android/camera/AnimationManager;->mCurrentTagId:I

    if-ne v4, v5, :cond_2

    goto :goto_1

    :cond_2
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 1546
    :cond_3
    :goto_1
    iput v3, p0, Lcom/android/camera/AnimationManager;->mCurrentCenterIndex:I

    .line 1547
    iget-object v0, p0, Lcom/android/camera/AnimationManager;->mTabTextViews:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-lt v3, v0, :cond_4

    add-int/lit8 p3, p3, 0x1

    .line 1548
    invoke-virtual {p0, p1, p2, p3}, Lcom/android/camera/AnimationManager;->moveToPositon(III)V

    return-void

    .line 1551
    :cond_4
    iget-object v0, p0, Lcom/android/camera/AnimationManager;->mTabTextViews:Ljava/util/List;

    iget v3, p0, Lcom/android/camera/AnimationManager;->mCurrentCenterIndex:I

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v4

    if-lt v3, v4, :cond_5

    iget-object v3, p0, Lcom/android/camera/AnimationManager;->mTabTextViews:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    add-int/lit8 v3, v3, -0x1

    goto :goto_2

    :cond_5
    iget v3, p0, Lcom/android/camera/AnimationManager;->mCurrentCenterIndex:I

    :goto_2
    invoke-interface {v0, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    invoke-direct {p0, v0}, Lcom/android/camera/AnimationManager;->getScrollDistance(Landroid/view/View;)I

    move-result v0

    .line 1552
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "mCurrentCenterIndex ="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v4, p0, Lcom/android/camera/AnimationManager;->mCurrentCenterIndex:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, ",deltaX="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1553
    iget-object v1, p0, Lcom/android/camera/AnimationManager;->mTabContainer:Lcom/android/camera/ui/ModeTabRecyclerView;

    invoke-virtual {v1, v0, v2}, Landroidx/recyclerview/widget/RecyclerView;->scrollBy(II)V

    .line 1554
    iget-object v0, p0, Lcom/android/camera/AnimationManager;->mTabContainer:Lcom/android/camera/ui/ModeTabRecyclerView;

    iget-object v1, p0, Lcom/android/camera/AnimationManager;->mCenterPoint:Landroid/graphics/Point;

    iget v2, v1, Landroid/graphics/Point;->x:I

    int-to-float v2, v2

    iget v1, v1, Landroid/graphics/Point;->y:I

    int-to-float v1, v1

    invoke-virtual {v0, v2, v1}, Landroidx/recyclerview/widget/RecyclerView;->findChildViewUnder(FF)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    if-eqz v0, :cond_6

    .line 1556
    invoke-virtual {v0}, Landroid/widget/TextView;->getTag()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    iget v2, p0, Lcom/android/camera/AnimationManager;->mCurrentTagId:I

    if-ne v1, v2, :cond_6

    .line 1557
    iget-object p1, p0, Lcom/android/camera/AnimationManager;->mCameraActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Landroid/widget/TextView;->getTag()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/Integer;

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result p2

    invoke-virtual {p1, p2}, Lcom/android/camera/CameraActivity;->onModuleSelected(I)V

    .line 1559
    iget p0, p0, Lcom/android/camera/AnimationManager;->mColorTextYellow:I

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setTextColor(I)V

    goto :goto_3

    :cond_6
    add-int/lit8 p3, p3, 0x1

    .line 1561
    invoke-virtual {p0, p1, p2, p3}, Lcom/android/camera/AnimationManager;->moveToPositon(III)V

    :goto_3
    return-void
.end method

.method public onLayout()V
    .locals 7

    .line 1397
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "mFirstLocated = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/android/camera/AnimationManager;->mFirstLocated:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "CAM_AnimationManager"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1398
    iget-boolean v0, p0, Lcom/android/camera/AnimationManager;->mFirstLocated:Z

    if-eqz v0, :cond_0

    return-void

    .line 1399
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onLayout mCurrentTagId = "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/android/camera/AnimationManager;->mCurrentTagId:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1400
    invoke-virtual {p0}, Lcom/android/camera/AnimationManager;->getFirstLines()Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/android/camera/AnimationManager;->firstLines:Ljava/util/List;

    .line 1401
    iget v1, p0, Lcom/android/camera/AnimationManager;->mCurrentTagId:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_1

    .line 1402
    iput v1, p0, Lcom/android/camera/AnimationManager;->mCurrentTagId:I

    .line 1404
    :cond_1
    iget-object v0, p0, Lcom/android/camera/AnimationManager;->mTabTextViews:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-nez v0, :cond_2

    return-void

    .line 1407
    :cond_2
    iget-object v0, p0, Lcom/android/camera/AnimationManager;->mTabTextViews:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    move v2, v1

    move v3, v2

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_4

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/widget/TextView;

    .line 1408
    invoke-virtual {v4}, Landroid/widget/TextView;->getTag()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Integer;

    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v5

    iget v6, p0, Lcom/android/camera/AnimationManager;->mCurrentTagId:I

    if-ne v5, v6, :cond_3

    goto :goto_1

    .line 1412
    :cond_3
    iget-object v4, p0, Lcom/android/camera/AnimationManager;->mModeTabItemWidth:Ljava/util/List;

    invoke-interface {v4, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Integer;

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    add-int/2addr v2, v4

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_4
    const/4 v4, 0x0

    .line 1417
    :goto_1
    new-instance v0, Landroid/util/DisplayMetrics;

    invoke-direct {v0}, Landroid/util/DisplayMetrics;-><init>()V

    .line 1418
    iget-object v5, p0, Lcom/android/camera/AnimationManager;->mCameraActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v5}, Landroid/app/Activity;->getWindowManager()Landroid/view/WindowManager;

    move-result-object v5

    invoke-interface {v5}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v5

    invoke-virtual {v5, v0}, Landroid/view/Display;->getMetrics(Landroid/util/DisplayMetrics;)V

    .line 1419
    iget v0, v0, Landroid/util/DisplayMetrics;->widthPixels:I

    .line 1420
    div-int/lit8 v0, v0, 0x2

    iget-object v5, p0, Lcom/android/camera/AnimationManager;->mModeTabItemWidth:Ljava/util/List;

    invoke-interface {v5, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    div-int/lit8 v3, v3, 0x2

    sub-int/2addr v0, v3

    sub-int/2addr v2, v0

    .line 1422
    iget-object v0, p0, Lcom/android/camera/AnimationManager;->mTabContainer:Lcom/android/camera/ui/ModeTabRecyclerView;

    invoke-virtual {v0, v2, v1}, Landroidx/recyclerview/widget/RecyclerView;->scrollBy(II)V

    .line 1423
    iget-boolean v0, p0, Lcom/android/camera/AnimationManager;->isFirstOpenCamera:Z

    if-eqz v0, :cond_5

    .line 1424
    iget-object v0, p0, Lcom/android/camera/AnimationManager;->mTabTextViews:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_2
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_5

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    const/high16 v3, 0x3f800000    # 1.0f

    .line 1425
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setAlpha(F)V

    goto :goto_2

    .line 1428
    :cond_5
    iput-boolean v1, p0, Lcom/android/camera/AnimationManager;->isFirstOpenCamera:Z

    .line 1429
    iget-object v0, p0, Lcom/android/camera/AnimationManager;->mCameraActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->isShortCutVideoAction()Z

    move-result v0

    if-eqz v0, :cond_6

    .line 1430
    iget-object v0, p0, Lcom/android/camera/AnimationManager;->mCameraActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/android/camera/AnimationManager;->checkModeTab(I)V

    .line 1432
    :cond_6
    iget-object v0, p0, Lcom/android/camera/AnimationManager;->mTabContainer:Lcom/android/camera/ui/ModeTabRecyclerView;

    iget-object v2, p0, Lcom/android/camera/AnimationManager;->mCenterPoint:Landroid/graphics/Point;

    iget v3, v2, Landroid/graphics/Point;->x:I

    int-to-float v3, v3

    iget v2, v2, Landroid/graphics/Point;->y:I

    int-to-float v2, v2

    invoke-virtual {v0, v3, v2}, Landroidx/recyclerview/widget/RecyclerView;->findChildViewUnder(FF)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    if-eqz v0, :cond_7

    .line 1434
    invoke-virtual {v0}, Landroid/widget/TextView;->getTag()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    iget v3, p0, Lcom/android/camera/AnimationManager;->mCurrentTagId:I

    if-ne v2, v3, :cond_7

    move-object v4, v0

    :cond_7
    if-nez v4, :cond_8

    return-void

    .line 1440
    :cond_8
    iget-object v0, p0, Lcom/android/camera/AnimationManager;->mChildTextView:Landroid/widget/TextView;

    if-eqz v0, :cond_9

    .line 1441
    iget v2, p0, Lcom/android/camera/AnimationManager;->mColorTextWhite:I

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1442
    iget-object v0, p0, Lcom/android/camera/AnimationManager;->mChildTextView:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setBackgroundResource(I)V

    .line 1444
    :cond_9
    iput-object v4, p0, Lcom/android/camera/AnimationManager;->mChildTextView:Landroid/widget/TextView;

    .line 1445
    iget v0, p0, Lcom/android/camera/AnimationManager;->mColorTextYellow:I

    invoke-virtual {v4, v0}, Landroid/widget/TextView;->setTextColor(I)V

    const v0, 0x7f080097

    .line 1446
    invoke-virtual {v4, v0}, Landroid/widget/TextView;->setBackgroundResource(I)V

    const/4 v0, 0x1

    .line 1448
    iput-boolean v0, p0, Lcom/android/camera/AnimationManager;->mFirstLocated:Z

    return-void
.end method

.method public onSwitchingMode()Z
    .locals 2

    .line 1465
    iget-object v0, p0, Lcom/android/camera/AnimationManager;->mCameraActivity:Lcom/android/camera/CameraActivity;

    iget-boolean v1, v0, Lcom/android/camera/CameraActivity;->mSwitchingMode:Z

    if-nez v1, :cond_1

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCurrentModule()Lcom/android/camera/CaptureModule;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/CaptureModule;->isTakingPicture()Z

    move-result v0

    if-nez v0, :cond_1

    .line 1466
    invoke-virtual {p0}, Lcom/android/camera/AnimationManager;->isPreviewBlurShown()Z

    move-result p0

    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    return p0

    :cond_1
    :goto_0
    const/4 p0, 0x1

    return p0
.end method

.method public reCreateModeTab()V
    .locals 11

    const-string v0, "reCreateModeTab start"

    const-string v1, "CAM_AnimationManager"

    .line 1736
    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1737
    iget-object v0, p0, Lcom/android/camera/AnimationManager;->mModeNameList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 1738
    iget-object v0, p0, Lcom/android/camera/AnimationManager;->mModeIdList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 1739
    iget-object v0, p0, Lcom/android/camera/AnimationManager;->mTabTextViews:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    const-string v0, "com.hmct.semantic.analysis"

    const-string v2, "com.hmct.semantic.analysis.crop.CropImageActivity"

    .line 1740
    invoke-static {v0, v2}, Lcom/android/camera/SettingsManager;->isApkExit(Ljava/lang/String;Ljava/lang/String;)Z

    .line 1741
    invoke-virtual {p0}, Lcom/android/camera/AnimationManager;->getFirstList()[I

    move-result-object v0

    .line 1742
    iget-object v2, p0, Lcom/android/camera/AnimationManager;->mCameraActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v2}, Lcom/android/camera/CameraActivity;->isSimpleModeCamera()Z

    move-result v2

    if-nez v2, :cond_0

    iget-object v2, p0, Lcom/android/camera/AnimationManager;->mCameraActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v2}, Lcom/android/camera/CameraActivity;->isSecretCamera()Z

    move-result v2

    if-eqz v2, :cond_1

    .line 1743
    :cond_0
    iget-object v0, p0, Lcom/android/camera/AnimationManager;->mCameraActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v2, 0x7f030002

    invoke-virtual {v0, v2}, Landroid/content/res/Resources;->getIntArray(I)[I

    move-result-object v0

    .line 1745
    :cond_1
    array-length v2, v0

    add-int/lit8 v2, v2, 0x3

    new-array v2, v2, [I

    iput-object v2, p0, Lcom/android/camera/AnimationManager;->tabModeListIds:[I

    .line 1746
    array-length v2, v0

    add-int/lit8 v2, v2, 0x3

    new-array v2, v2, [Ljava/lang/String;

    iput-object v2, p0, Lcom/android/camera/AnimationManager;->tabModeListNames:[Ljava/lang/String;

    .line 1747
    array-length v2, v0

    add-int/lit8 v2, v2, 0x3

    const/4 v3, 0x0

    move v4, v3

    :goto_0
    const-string v5, "                                                    "

    const-string v6, "                                               "

    const/4 v7, -0x1

    if-ge v4, v2, :cond_5

    if-nez v4, :cond_2

    .line 1750
    iget-object v5, p0, Lcom/android/camera/AnimationManager;->tabModeListIds:[I

    aput v7, v5, v4

    .line 1751
    iget-object v5, p0, Lcom/android/camera/AnimationManager;->tabModeListNames:[Ljava/lang/String;

    aput-object v6, v5, v4

    goto :goto_1

    :cond_2
    add-int/lit8 v6, v2, -0x1

    if-ne v4, v6, :cond_3

    .line 1755
    iget-object v6, p0, Lcom/android/camera/AnimationManager;->tabModeListIds:[I

    aput v7, v6, v4

    .line 1756
    iget-object v6, p0, Lcom/android/camera/AnimationManager;->tabModeListNames:[Ljava/lang/String;

    aput-object v5, v6, v4

    goto :goto_1

    :cond_3
    add-int/lit8 v5, v2, -0x2

    if-ne v4, v5, :cond_4

    .line 1760
    iget-object v5, p0, Lcom/android/camera/AnimationManager;->tabModeListIds:[I

    const/16 v6, 0x33

    aput v6, v5, v4

    .line 1761
    iget-object v5, p0, Lcom/android/camera/AnimationManager;->tabModeListNames:[Ljava/lang/String;

    iget-object v6, p0, Lcom/android/camera/AnimationManager;->mCameraActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v6}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v6

    const v7, 0x7f120268

    invoke-virtual {v6, v7}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v6

    aput-object v6, v5, v4

    goto :goto_1

    .line 1764
    :cond_4
    iget-object v5, p0, Lcom/android/camera/AnimationManager;->tabModeListIds:[I

    add-int/lit8 v6, v4, -0x1

    aget v7, v0, v6

    aput v7, v5, v4

    .line 1765
    iget-object v5, p0, Lcom/android/camera/AnimationManager;->tabModeListNames:[Ljava/lang/String;

    sget-object v7, Lcom/android/camera/AnimationManager;->modeTab:Ljava/util/HashMap;

    aget v6, v0, v6

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual {v7, v6}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    aput-object v6, v5, v4

    :goto_1
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 1767
    :cond_5
    iget-object v2, p0, Lcom/android/camera/AnimationManager;->mCameraActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v2}, Lcom/android/camera/CameraActivity;->isCaptureIntent()Z

    move-result v2

    if-eqz v2, :cond_8

    .line 1768
    array-length v2, v0

    add-int/lit8 v2, v2, 0x2

    new-array v2, v2, [I

    iput-object v2, p0, Lcom/android/camera/AnimationManager;->tabModeListIds:[I

    .line 1769
    array-length v2, v0

    add-int/lit8 v2, v2, 0x2

    new-array v2, v2, [Ljava/lang/String;

    iput-object v2, p0, Lcom/android/camera/AnimationManager;->tabModeListNames:[Ljava/lang/String;

    .line 1770
    array-length v2, v0

    add-int/lit8 v2, v2, 0x2

    move v4, v3

    :goto_2
    if-ge v4, v2, :cond_8

    if-nez v4, :cond_6

    .line 1773
    iget-object v8, p0, Lcom/android/camera/AnimationManager;->tabModeListIds:[I

    aput v7, v8, v4

    .line 1774
    iget-object v8, p0, Lcom/android/camera/AnimationManager;->tabModeListNames:[Ljava/lang/String;

    aput-object v6, v8, v4

    goto :goto_3

    :cond_6
    add-int/lit8 v8, v2, -0x1

    if-ne v4, v8, :cond_7

    .line 1778
    iget-object v8, p0, Lcom/android/camera/AnimationManager;->tabModeListIds:[I

    aput v7, v8, v4

    .line 1779
    iget-object v8, p0, Lcom/android/camera/AnimationManager;->tabModeListNames:[Ljava/lang/String;

    aput-object v5, v8, v4

    goto :goto_3

    .line 1782
    :cond_7
    iget-object v8, p0, Lcom/android/camera/AnimationManager;->tabModeListIds:[I

    add-int/lit8 v9, v4, -0x1

    aget v10, v0, v9

    aput v10, v8, v4

    .line 1783
    iget-object v8, p0, Lcom/android/camera/AnimationManager;->tabModeListNames:[Ljava/lang/String;

    sget-object v10, Lcom/android/camera/AnimationManager;->modeTab:Ljava/util/HashMap;

    aget v9, v0, v9

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-virtual {v10, v9}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/String;

    aput-object v9, v8, v4

    :goto_3
    add-int/lit8 v4, v4, 0x1

    goto :goto_2

    :cond_8
    move v0, v3

    .line 1787
    :goto_4
    iget-object v2, p0, Lcom/android/camera/AnimationManager;->tabModeListIds:[I

    array-length v2, v2

    if-ge v0, v2, :cond_a

    .line 1788
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "id ="

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p0, Lcom/android/camera/AnimationManager;->tabModeListIds:[I

    aget v4, v4, v0

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, ",isSupport ="

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p0, Lcom/android/camera/AnimationManager;->tabModeListIds:[I

    aget v4, v4, v0

    invoke-direct {p0, v4}, Lcom/android/camera/AnimationManager;->isSupportedModule(I)Z

    move-result v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1789
    iget-object v2, p0, Lcom/android/camera/AnimationManager;->tabModeListIds:[I

    aget v2, v2, v0

    invoke-direct {p0, v2}, Lcom/android/camera/AnimationManager;->isSupportedModule(I)Z

    move-result v2

    if-eqz v2, :cond_9

    .line 1790
    iget-object v2, p0, Lcom/android/camera/AnimationManager;->mModeNameList:Ljava/util/List;

    iget-object v4, p0, Lcom/android/camera/AnimationManager;->tabModeListNames:[Ljava/lang/String;

    aget-object v4, v4, v0

    invoke-interface {v2, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1791
    iget-object v2, p0, Lcom/android/camera/AnimationManager;->mModeIdList:Ljava/util/List;

    iget-object v4, p0, Lcom/android/camera/AnimationManager;->tabModeListIds:[I

    aget v4, v4, v0

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v2, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1792
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "reCreateModeTab mModeNameList = "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p0, Lcom/android/camera/AnimationManager;->mModeNameList:Ljava/util/List;

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v4, " mModeIdList"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p0, Lcom/android/camera/AnimationManager;->mModeIdList:Ljava/util/List;

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_9
    add-int/lit8 v0, v0, 0x1

    goto :goto_4

    .line 1795
    :cond_a
    iget-object v0, p0, Lcom/android/camera/AnimationManager;->mModeNameList:Ljava/util/List;

    invoke-direct {p0, v0}, Lcom/android/camera/AnimationManager;->fillHeadFoot(Ljava/util/List;)V

    .line 1796
    iget-object v0, p0, Lcom/android/camera/AnimationManager;->mTabTextViews:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 1797
    :goto_5
    iget-object v0, p0, Lcom/android/camera/AnimationManager;->mModeNameList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-ge v3, v0, :cond_b

    .line 1798
    new-instance v0, Landroid/widget/TextView;

    iget-object v2, p0, Lcom/android/camera/AnimationManager;->mCameraActivity:Lcom/android/camera/CameraActivity;

    invoke-direct {v0, v2}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1799
    iget-object v2, p0, Lcom/android/camera/AnimationManager;->mModeNameList:Ljava/util/List;

    invoke-interface {v2, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/CharSequence;

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1800
    iget-object v2, p0, Lcom/android/camera/AnimationManager;->mModeIdList:Ljava/util/List;

    invoke-interface {v2, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setTag(Ljava/lang/Object;)V

    .line 1801
    iget-object v2, p0, Lcom/android/camera/AnimationManager;->mTabTextViews:Ljava/util/List;

    invoke-interface {v2, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v3, v3, 0x1

    goto :goto_5

    .line 1803
    :cond_b
    iget-object v0, p0, Lcom/android/camera/AnimationManager;->adapter:Lcom/android/camera/AnimationManager$RecyclerviewAdapter;

    iget-object v2, p0, Lcom/android/camera/AnimationManager;->mModeNameList:Ljava/util/List;

    invoke-virtual {v0, v2}, Lcom/android/camera/AnimationManager$RecyclerviewAdapter;->setNames(Ljava/util/List;)V

    .line 1804
    iget-object v0, p0, Lcom/android/camera/AnimationManager;->adapter:Lcom/android/camera/AnimationManager$RecyclerviewAdapter;

    iget-object v2, p0, Lcom/android/camera/AnimationManager;->mModeIdList:Ljava/util/List;

    invoke-virtual {v0, v2}, Lcom/android/camera/AnimationManager$RecyclerviewAdapter;->setIds(Ljava/util/List;)V

    .line 1805
    iget-object p0, p0, Lcom/android/camera/AnimationManager;->adapter:Lcom/android/camera/AnimationManager$RecyclerviewAdapter;

    invoke-virtual {p0}, Landroidx/recyclerview/widget/RecyclerView$Adapter;->notifyDataSetChanged()V

    const-string p0, "reCreateModeTab end"

    .line 1806
    invoke-static {v1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public reStart()V
    .locals 1

    .line 2725
    iget-object v0, p0, Lcom/android/camera/AnimationManager;->mCameraActivity:Lcom/android/camera/CameraActivity;

    if-eqz v0, :cond_0

    .line 2726
    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getScreenHeight()I

    move-result v0

    sput v0, Lcom/android/camera/AnimationManager;->mScreenHeight:I

    .line 2727
    iget-object p0, p0, Lcom/android/camera/AnimationManager;->mCameraActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getScreenWidth()I

    move-result p0

    sput p0, Lcom/android/camera/AnimationManager;->mScreenWidth:I

    :cond_0
    return-void
.end method

.method public readPreviewFile()Landroid/graphics/Bitmap;
    .locals 3

    .line 982
    invoke-static {}, Lcom/android/camera/AnimationManager;->getFileName()Ljava/lang/String;

    move-result-object p0

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return-object v0

    .line 986
    :cond_0
    new-instance v1, Ljava/io/File;

    invoke-direct {v1, p0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 987
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v1

    if-nez v1, :cond_1

    return-object v0

    .line 992
    :cond_1
    :try_start_0
    new-instance v1, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v1}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    const/4 v2, 0x0

    .line 993
    iput-boolean v2, v1, Landroid/graphics/BitmapFactory$Options;->inJustDecodeBounds:Z

    const/4 v2, 0x1

    .line 994
    iput v2, v1, Landroid/graphics/BitmapFactory$Options;->inSampleSize:I

    .line 995
    invoke-static {p0, v1}, Landroid/graphics/BitmapFactory;->decodeFile(Ljava/lang/String;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/OutOfMemoryError; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    const-string p0, "CAM_AnimationManager"

    const-string v1, "readPreviewFile OutOfMemoryError ..."

    .line 997
    invoke-static {p0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-object v0
.end method

.method public savePreviewFile(Landroid/graphics/Bitmap;)V
    .locals 4

    .line 1011
    invoke-static {}, Lcom/android/camera/Storage;->getAvailableSpace()J

    move-result-wide v0

    const-wide/16 v2, -0x2

    cmp-long v2, v0, v2

    if-eqz v2, :cond_4

    const-wide/16 v2, -0x1

    cmp-long v2, v0, v2

    if-eqz v2, :cond_4

    const-wide/16 v2, -0x3

    cmp-long v0, v0, v2

    if-nez v0, :cond_0

    goto :goto_1

    .line 1016
    :cond_0
    invoke-static {}, Lcom/android/camera/AnimationManager;->getFileName()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_1

    return-void

    .line 1020
    :cond_1
    invoke-virtual {p0, p1}, Lcom/android/camera/AnimationManager;->getBlurBitmap(Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;

    move-result-object p0

    if-nez p0, :cond_2

    return-void

    .line 1024
    :cond_2
    new-instance p1, Ljava/io/File;

    invoke-direct {p1, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 1026
    :try_start_0
    invoke-virtual {p1}, Ljava/io/File;->createNewFile()Z
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_3

    .line 1034
    :try_start_1
    new-instance v0, Ljava/io/FileOutputStream;

    invoke-direct {v0, p1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_1
    .catch Ljava/io/FileNotFoundException; {:try_start_1 .. :try_end_1} :catch_2

    .line 1041
    :try_start_2
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result p1

    if-nez p1, :cond_3

    .line 1042
    sget-object p1, Landroid/graphics/Bitmap$CompressFormat;->JPEG:Landroid/graphics/Bitmap$CompressFormat;

    const/16 v1, 0x5a

    invoke-virtual {p0, p1, v1, v0}, Landroid/graphics/Bitmap;->compress(Landroid/graphics/Bitmap$CompressFormat;ILjava/io/OutputStream;)Z
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1

    .line 1051
    :cond_3
    :try_start_3
    invoke-virtual {v0}, Ljava/io/FileOutputStream;->flush()V

    .line 1052
    invoke-virtual {v0}, Ljava/io/FileOutputStream;->close()V
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 1054
    invoke-virtual {p1}, Ljava/io/IOException;->printStackTrace()V

    .line 1056
    :goto_0
    invoke-static {p0}, Lcom/android/camera/AnimationManager;->recycleBmp(Landroid/graphics/Bitmap;)V

    return-void

    :catch_1
    const-string p1, "CAM_AnimationManager"

    const-string v0, "recycleBmp blurBitmap already Recycled"

    .line 1045
    invoke-static {p1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1047
    invoke-static {p0}, Lcom/android/camera/AnimationManager;->recycleBmp(Landroid/graphics/Bitmap;)V

    return-void

    :catch_2
    move-exception p1

    .line 1036
    invoke-virtual {p1}, Ljava/io/FileNotFoundException;->printStackTrace()V

    .line 1037
    invoke-static {p0}, Lcom/android/camera/AnimationManager;->recycleBmp(Landroid/graphics/Bitmap;)V

    return-void

    :catch_3
    move-exception p1

    .line 1028
    invoke-virtual {p1}, Ljava/io/IOException;->printStackTrace()V

    .line 1029
    invoke-static {p0}, Lcom/android/camera/AnimationManager;->recycleBmp(Landroid/graphics/Bitmap;)V

    :cond_4
    :goto_1
    return-void
.end method

.method public savePreviewFileRunnable(Landroid/graphics/Bitmap;)V
    .locals 1

    .line 1003
    new-instance v0, Lcom/android/camera/AnimationManager$11;

    invoke-direct {v0, p0, p1}, Lcom/android/camera/AnimationManager$11;-><init>(Lcom/android/camera/AnimationManager;Landroid/graphics/Bitmap;)V

    .line 1007
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method public setCurrentTagId(I)V
    .locals 0

    .line 1566
    iput p1, p0, Lcom/android/camera/AnimationManager;->mCurrentTagId:I

    return-void
.end method

.method public setFirstLocated(Ljava/lang/Boolean;)V
    .locals 0

    .line 1389
    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    iput-boolean p1, p0, Lcom/android/camera/AnimationManager;->mFirstLocated:Z

    return-void
.end method

.method public setSmallTabMode(Ljava/lang/Boolean;)V
    .locals 0

    .line 227
    iput-object p1, p0, Lcom/android/camera/AnimationManager;->isSmallTabMode:Ljava/lang/Boolean;

    return-void
.end method

.method public setSmallTabModeId(I)V
    .locals 0

    .line 235
    iput p1, p0, Lcom/android/camera/AnimationManager;->mSmallTabModeId:I

    return-void
.end method

.method public setViewsVisibilityWithAnim(Landroid/view/View;ZI)V
    .locals 2

    if-nez p2, :cond_0

    .line 2472
    invoke-virtual {p1}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p2

    const/4 v0, 0x0

    .line 2473
    invoke-virtual {p2, v0}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p2

    int-to-long v0, p3

    .line 2474
    invoke-virtual {p2, v0, v1}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p2

    new-instance p3, Landroid/view/animation/AccelerateInterpolator;

    invoke-direct {p3}, Landroid/view/animation/AccelerateInterpolator;-><init>()V

    .line 2475
    invoke-virtual {p2, p3}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object p2

    new-instance p3, Lcom/android/camera/AnimationManager$18;

    invoke-direct {p3, p0, p1}, Lcom/android/camera/AnimationManager$18;-><init>(Lcom/android/camera/AnimationManager;Landroid/view/View;)V

    .line 2476
    invoke-virtual {p2, p3}, Landroid/view/ViewPropertyAnimator;->setListener(Landroid/animation/Animator$AnimatorListener;)Landroid/view/ViewPropertyAnimator;

    goto :goto_0

    .line 2486
    :cond_0
    invoke-virtual {p1}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p2

    const/high16 v0, 0x3f800000    # 1.0f

    .line 2487
    invoke-virtual {p2, v0}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p2

    int-to-long v0, p3

    .line 2488
    invoke-virtual {p2, v0, v1}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p2

    new-instance p3, Landroid/view/animation/DecelerateInterpolator;

    invoke-direct {p3}, Landroid/view/animation/DecelerateInterpolator;-><init>()V

    .line 2489
    invoke-virtual {p2, p3}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object p2

    new-instance p3, Lcom/android/camera/AnimationManager$19;

    invoke-direct {p3, p0, p1}, Lcom/android/camera/AnimationManager$19;-><init>(Lcom/android/camera/AnimationManager;Landroid/view/View;)V

    .line 2490
    invoke-virtual {p2, p3}, Landroid/view/ViewPropertyAnimator;->setListener(Landroid/animation/Animator$AnimatorListener;)Landroid/view/ViewPropertyAnimator;

    :goto_0
    return-void
.end method

.method public showFirstPreviewAnimation(ILandroid/widget/ImageView;ILandroid/view/View;Landroid/view/View;Landroid/view/View;)V
    .locals 3

    const-string v0, "CAM_AnimationManager"

    const-string v1, "showFirstPreviewAnimation():"

    .line 287
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 288
    iget-object v0, p0, Lcom/android/camera/AnimationManager;->mPreviewCoverParent:Landroid/widget/FrameLayout;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setTranslationY(F)V

    .line 289
    invoke-virtual {p2}, Landroid/widget/ImageView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/widget/FrameLayout$LayoutParams;

    iput-object v0, p0, Lcom/android/camera/AnimationManager;->mParams:Landroid/widget/FrameLayout$LayoutParams;

    .line 290
    sget v2, Lcom/android/camera/AnimationManager;->mScreenHeight:I

    iput v2, v0, Landroid/widget/FrameLayout$LayoutParams;->height:I

    .line 291
    sget v2, Lcom/android/camera/AnimationManager;->mScreenWidth:I

    iput v2, v0, Landroid/widget/FrameLayout$LayoutParams;->width:I

    .line 292
    invoke-virtual {p2, v1}, Landroid/widget/ImageView;->setTranslationY(F)V

    .line 293
    iget-object v0, p0, Lcom/android/camera/AnimationManager;->mParams:Landroid/widget/FrameLayout$LayoutParams;

    invoke-virtual {p2, v0}, Landroid/widget/ImageView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    const/4 v0, 0x0

    .line 294
    invoke-virtual {p2, v0}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 296
    iput-object p2, p0, Lcom/android/camera/AnimationManager;->mPreviewCover:Landroid/widget/ImageView;

    const/4 p2, 0x1

    .line 297
    iput-boolean p2, p0, Lcom/android/camera/AnimationManager;->mIsShowFirstPreviewBlur:Z

    .line 298
    iput p3, p0, Lcom/android/camera/AnimationManager;->mCameraId:I

    .line 300
    invoke-virtual {p0, p1}, Lcom/android/camera/AnimationManager;->getNextModulePreviewRatio(I)F

    move-result p1

    iput p1, p0, Lcom/android/camera/AnimationManager;->mAspectRatio:F

    .line 301
    sget p2, Lcom/android/camera/AnimationManager;->mScreenWidth:I

    sget p3, Lcom/android/camera/AnimationManager;->mScreenHeight:I

    invoke-virtual {p0, p2, p3, p1}, Lcom/android/camera/AnimationManager;->getModuleTextureViewHeight(IIF)I

    move-result p1

    iput p1, p0, Lcom/android/camera/AnimationManager;->mNextTextureViewHeight:I

    .line 302
    iget p1, p0, Lcom/android/camera/AnimationManager;->mAspectRatio:F

    invoke-virtual {p0, p1}, Lcom/android/camera/AnimationManager;->getNextTopMargin(F)I

    move-result p1

    iput p1, p0, Lcom/android/camera/AnimationManager;->mNextTopMargin:I

    .line 303
    invoke-virtual {p0}, Lcom/android/camera/AnimationManager;->getNextBottomMargin()I

    move-result p1

    iput p1, p0, Lcom/android/camera/AnimationManager;->mNextBottomMargin:I

    .line 304
    invoke-virtual {p0}, Lcom/android/camera/AnimationManager;->getNextNavigationMargin()I

    move-result p1

    iput p1, p0, Lcom/android/camera/AnimationManager;->mNextNavigationMargin:I

    .line 306
    invoke-virtual {p4}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p1

    check-cast p1, Landroid/widget/FrameLayout$LayoutParams;

    iput-object p1, p0, Lcom/android/camera/AnimationManager;->mTopBlockerParams:Landroid/widget/FrameLayout$LayoutParams;

    .line 307
    iget p2, p0, Lcom/android/camera/AnimationManager;->mNextTopMargin:I

    iput p2, p1, Landroid/widget/FrameLayout$LayoutParams;->height:I

    .line 308
    invoke-virtual {p0}, Lcom/android/camera/AnimationManager;->getStandardTopMargin()I

    move-result p1

    if-ge p2, p1, :cond_0

    .line 309
    iget-object p1, p0, Lcom/android/camera/AnimationManager;->mTopBlockerParams:Landroid/widget/FrameLayout$LayoutParams;

    invoke-virtual {p0}, Lcom/android/camera/AnimationManager;->getStandardTopMargin()I

    move-result p2

    iput p2, p1, Landroid/widget/FrameLayout$LayoutParams;->height:I

    :cond_0
    const/high16 p1, 0x3f800000    # 1.0f

    .line 310
    invoke-virtual {p4, p1}, Landroid/view/View;->setScaleY(F)V

    .line 311
    iget-object p2, p0, Lcom/android/camera/AnimationManager;->mTopBlockerParams:Landroid/widget/FrameLayout$LayoutParams;

    invoke-virtual {p4, p2}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 312
    iget p2, p0, Lcom/android/camera/AnimationManager;->mNextTopMargin:I

    int-to-float p2, p2

    invoke-virtual {p0, p2}, Lcom/android/camera/AnimationManager;->getTopBlockerAlpha(F)F

    move-result p2

    invoke-virtual {p4, p2}, Landroid/view/View;->setAlpha(F)V

    .line 314
    invoke-virtual {p5}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p2

    check-cast p2, Landroid/widget/FrameLayout$LayoutParams;

    iput-object p2, p0, Lcom/android/camera/AnimationManager;->mBottomBlockerParams:Landroid/widget/FrameLayout$LayoutParams;

    .line 315
    iget p3, p0, Lcom/android/camera/AnimationManager;->mNextBottomMargin:I

    iput p3, p2, Landroid/widget/FrameLayout$LayoutParams;->height:I

    .line 316
    invoke-virtual {p0}, Lcom/android/camera/AnimationManager;->getStandardBottomMargin()I

    move-result p2

    if-ge p3, p2, :cond_1

    .line 317
    iget-object p2, p0, Lcom/android/camera/AnimationManager;->mBottomBlockerParams:Landroid/widget/FrameLayout$LayoutParams;

    invoke-virtual {p0}, Lcom/android/camera/AnimationManager;->getStandardBottomMargin()I

    move-result p3

    iput p3, p2, Landroid/widget/FrameLayout$LayoutParams;->height:I

    .line 318
    :cond_1
    invoke-virtual {p5, p1}, Landroid/view/View;->setScaleY(F)V

    .line 319
    iget-object p2, p0, Lcom/android/camera/AnimationManager;->mBottomBlockerParams:Landroid/widget/FrameLayout$LayoutParams;

    invoke-virtual {p5, p2}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 320
    iget p2, p0, Lcom/android/camera/AnimationManager;->mNextBottomMargin:I

    int-to-float p2, p2

    invoke-virtual {p0, p2}, Lcom/android/camera/AnimationManager;->getBottomBlockerAlpha(F)F

    move-result p2

    invoke-virtual {p5, p2}, Landroid/view/View;->setAlpha(F)V

    .line 322
    invoke-virtual {p6}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p2

    check-cast p2, Landroid/widget/FrameLayout$LayoutParams;

    iput-object p2, p0, Lcom/android/camera/AnimationManager;->mNavigationBlockerParams:Landroid/widget/FrameLayout$LayoutParams;

    .line 323
    iget p3, p0, Lcom/android/camera/AnimationManager;->mNextNavigationMargin:I

    iput p3, p2, Landroid/widget/FrameLayout$LayoutParams;->height:I

    .line 324
    invoke-virtual {p6, p1}, Landroid/view/View;->setScaleY(F)V

    .line 325
    iget-object p1, p0, Lcom/android/camera/AnimationManager;->mNavigationBlockerParams:Landroid/widget/FrameLayout$LayoutParams;

    invoke-virtual {p6, p1}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 326
    iget p1, p0, Lcom/android/camera/AnimationManager;->mNextBottomMargin:I

    int-to-float p1, p1

    invoke-virtual {p0, p1}, Lcom/android/camera/AnimationManager;->getNavigationBlockerAlpha(F)F

    move-result p1

    invoke-virtual {p6, p1}, Landroid/view/View;->setAlpha(F)V

    .line 328
    iget p1, p0, Lcom/android/camera/AnimationManager;->mNextTextureViewHeight:I

    iput p1, p0, Lcom/android/camera/AnimationManager;->mLastTextureViewHeight:I

    .line 329
    iget p1, p0, Lcom/android/camera/AnimationManager;->mNextTopMargin:I

    iput p1, p0, Lcom/android/camera/AnimationManager;->mLastTopMargin:I

    .line 330
    iget p1, p0, Lcom/android/camera/AnimationManager;->mNextBottomMargin:I

    iput p1, p0, Lcom/android/camera/AnimationManager;->mLastBottomMargin:I

    return-void
.end method

.method public showSettingPopupAnim(Lcom/android/camera/ui/ParallaxListView;Landroid/animation/Animator$AnimatorListener;)V
    .locals 2

    .line 2443
    iget-object v0, p0, Lcom/android/camera/AnimationManager;->mHandler:Lcom/android/camera/AnimationManager$MyHandler;

    new-instance v1, Lcom/android/camera/AnimationManager$16;

    invoke-direct {v1, p0, p1, p2}, Lcom/android/camera/AnimationManager$16;-><init>(Lcom/android/camera/AnimationManager;Lcom/android/camera/ui/ParallaxListView;Landroid/animation/Animator$AnimatorListener;)V

    const-wide/16 p0, 0x0

    invoke-virtual {v0, v1, p0, p1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method public startCameraSwitchAnimInFloatWindow(Landroid/widget/ImageView;Landroid/graphics/Bitmap;IIILandroid/graphics/Point;)V
    .locals 8

    const/4 v0, 0x1

    .line 838
    iput-boolean v0, p0, Lcom/android/camera/AnimationManager;->switchCameraAnimStarted:Z

    .line 840
    iput p3, p0, Lcom/android/camera/AnimationManager;->mCameraId:I

    .line 841
    invoke-virtual {p0, p2}, Lcom/android/camera/AnimationManager;->getBlurBitmap(Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;

    move-result-object v4

    .line 842
    iget-object p2, p0, Lcom/android/camera/AnimationManager;->mCameraActivity:Lcom/android/camera/CameraActivity;

    new-instance p3, Lcom/android/camera/AnimationManager$9;

    move-object v1, p3

    move-object v2, p0

    move-object v3, p1

    move-object v5, p6

    move v6, p4

    move v7, p5

    invoke-direct/range {v1 .. v7}, Lcom/android/camera/AnimationManager$9;-><init>(Lcom/android/camera/AnimationManager;Landroid/widget/ImageView;Landroid/graphics/Bitmap;Landroid/graphics/Point;II)V

    invoke-virtual {p2, p3}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public startCameraSwitchAnimation(ILandroid/widget/ImageView;Landroid/graphics/Bitmap;ILandroid/view/View;Landroid/view/View;Landroid/view/View;)V
    .locals 11

    move-object v1, p0

    move-object v3, p2

    .line 614
    iput-object v3, v1, Lcom/android/camera/AnimationManager;->mPreviewCover:Landroid/widget/ImageView;

    const/4 v0, 0x1

    .line 615
    iput-boolean v0, v1, Lcom/android/camera/AnimationManager;->mStartingAnim:Z

    .line 616
    iput-boolean v0, v1, Lcom/android/camera/AnimationManager;->switchCameraAnimStarted:Z

    .line 617
    iget-object v0, v1, Lcom/android/camera/AnimationManager;->mCameraActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getPreviewCoverBlack()Landroid/widget/ImageView;

    move-result-object v0

    iput-object v0, v1, Lcom/android/camera/AnimationManager;->mPreviewCoverBlack:Landroid/widget/ImageView;

    move-object v0, p3

    .line 618
    invoke-virtual {p0, p3}, Lcom/android/camera/AnimationManager;->getBlurBitmap(Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;

    move-result-object v4

    .line 619
    iget-object v9, v1, Lcom/android/camera/AnimationManager;->mCameraActivity:Lcom/android/camera/CameraActivity;

    new-instance v10, Lcom/android/camera/AnimationManager$6;

    move-object v0, v10

    move v2, p4

    move v5, p1

    move-object/from16 v6, p5

    move-object/from16 v7, p6

    move-object/from16 v8, p7

    invoke-direct/range {v0 .. v8}, Lcom/android/camera/AnimationManager$6;-><init>(Lcom/android/camera/AnimationManager;ILandroid/widget/ImageView;Landroid/graphics/Bitmap;ILandroid/view/View;Landroid/view/View;Landroid/view/View;)V

    invoke-virtual {v9, v10}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public startCameraSwitchAnimation2(ILandroid/widget/ImageView;Landroid/widget/ImageView;Landroid/graphics/Bitmap;I)V
    .locals 2

    .line 682
    iput-object p2, p0, Lcom/android/camera/AnimationManager;->mPreviewCover:Landroid/widget/ImageView;

    const/4 v0, 0x1

    .line 683
    iput-boolean v0, p0, Lcom/android/camera/AnimationManager;->mStartingAnim:Z

    .line 684
    iput-boolean v0, p0, Lcom/android/camera/AnimationManager;->switchCameraAnimStarted:Z

    .line 685
    iget-object v0, p0, Lcom/android/camera/AnimationManager;->mCameraActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getPreviewCoverBlack()Landroid/widget/ImageView;

    move-result-object v0

    iput-object v0, p0, Lcom/android/camera/AnimationManager;->mPreviewCoverBlack:Landroid/widget/ImageView;

    const/4 v1, 0x0

    .line 686
    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 687
    iput p5, p0, Lcom/android/camera/AnimationManager;->mCameraId:I

    .line 688
    invoke-virtual {p0, p4}, Lcom/android/camera/AnimationManager;->getBlurBitmap(Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;

    move-result-object p5

    .line 689
    invoke-virtual {p2, p5}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 690
    invoke-virtual {p3, p4}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 691
    invoke-virtual {p0, p1}, Lcom/android/camera/AnimationManager;->getNextModulePreviewRatio(I)F

    move-result p1

    iput p1, p0, Lcom/android/camera/AnimationManager;->mAspectRatio:F

    .line 692
    sget p4, Lcom/android/camera/AnimationManager;->mScreenWidth:I

    sget p5, Lcom/android/camera/AnimationManager;->mScreenHeight:I

    invoke-virtual {p0, p4, p5, p1}, Lcom/android/camera/AnimationManager;->getModuleTextureViewHeight(IIF)I

    move-result p1

    iput p1, p0, Lcom/android/camera/AnimationManager;->mNextTextureViewHeight:I

    .line 693
    iget p1, p0, Lcom/android/camera/AnimationManager;->mAspectRatio:F

    invoke-virtual {p0, p1}, Lcom/android/camera/AnimationManager;->getNextTopMargin(F)I

    move-result p1

    iput p1, p0, Lcom/android/camera/AnimationManager;->mNextTopMargin:I

    .line 694
    invoke-virtual {p0}, Lcom/android/camera/AnimationManager;->getNextBottomMargin()I

    move-result p1

    iput p1, p0, Lcom/android/camera/AnimationManager;->mNextBottomMargin:I

    .line 695
    invoke-virtual {p0}, Lcom/android/camera/AnimationManager;->getAnimationScaleValue()F

    move-result p1

    iput p1, p0, Lcom/android/camera/AnimationManager;->mScaleValue:F

    .line 696
    invoke-virtual {p0}, Lcom/android/camera/AnimationManager;->getPivotYValue()F

    move-result p1

    iput p1, p0, Lcom/android/camera/AnimationManager;->mPivotValue:F

    .line 697
    invoke-virtual {p2}, Landroid/widget/ImageView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p1

    check-cast p1, Landroid/widget/FrameLayout$LayoutParams;

    iput-object p1, p0, Lcom/android/camera/AnimationManager;->mParams:Landroid/widget/FrameLayout$LayoutParams;

    .line 698
    iget p4, p0, Lcom/android/camera/AnimationManager;->mLastTextureViewHeight:I

    iput p4, p1, Landroid/widget/FrameLayout$LayoutParams;->height:I

    .line 699
    sget p4, Lcom/android/camera/AnimationManager;->mScreenWidth:I

    iput p4, p1, Landroid/widget/FrameLayout$LayoutParams;->width:I

    const/high16 p1, 0x3f800000    # 1.0f

    .line 700
    invoke-virtual {p2, p1}, Landroid/widget/ImageView;->setScaleY(F)V

    .line 701
    iget-object p1, p0, Lcom/android/camera/AnimationManager;->mParams:Landroid/widget/FrameLayout$LayoutParams;

    invoke-virtual {p2, p1}, Landroid/widget/ImageView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 702
    invoke-virtual {p2, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 703
    iget-object p1, p0, Lcom/android/camera/AnimationManager;->mParams:Landroid/widget/FrameLayout$LayoutParams;

    invoke-virtual {p3, p1}, Landroid/widget/ImageView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 704
    invoke-virtual {p3, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 705
    iget-object p1, p0, Lcom/android/camera/AnimationManager;->mPreviewCoverParent:Landroid/widget/FrameLayout;

    iget p4, p0, Lcom/android/camera/AnimationManager;->mLastTopMargin:I

    int-to-float p4, p4

    invoke-virtual {p1, p4}, Landroid/widget/FrameLayout;->setTranslationY(F)V

    .line 706
    iget-object p1, p0, Lcom/android/camera/AnimationManager;->mCameraActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {p1}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    .line 707
    invoke-virtual {p1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p1

    .line 708
    iget p1, p1, Landroid/util/DisplayMetrics;->density:F

    const p4, 0x46abe000    # 22000.0f

    mul-float/2addr p4, p1

    const p5, 0x45dac000    # 7000.0f

    mul-float/2addr p1, p5

    .line 711
    invoke-virtual {p2, p4}, Landroid/widget/ImageView;->setCameraDistance(F)V

    .line 712
    invoke-virtual {p3, p1}, Landroid/widget/ImageView;->setCameraDistance(F)V

    .line 714
    iget p1, p0, Lcom/android/camera/AnimationManager;->mLastTextureViewHeight:I

    iput p1, p0, Lcom/android/camera/AnimationManager;->mTempLastHeight:I

    const/4 p1, 0x2

    new-array p1, p1, [F

    .line 715
    fill-array-data p1, :array_0

    invoke-static {p1}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object p1

    .line 716
    new-instance p4, Landroid/view/animation/AccelerateInterpolator;

    invoke-direct {p4}, Landroid/view/animation/AccelerateInterpolator;-><init>()V

    invoke-virtual {p1, p4}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    const-wide/16 p4, 0x168

    .line 717
    invoke-virtual {p1, p4, p5}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 718
    new-instance p4, Lcom/android/camera/AnimationManager$7;

    const/high16 p5, -0x3d4c0000    # -90.0f

    invoke-direct {p4, p0, p5, p3, p2}, Lcom/android/camera/AnimationManager$7;-><init>(Lcom/android/camera/AnimationManager;FLandroid/widget/ImageView;Landroid/widget/ImageView;)V

    invoke-virtual {p1, p4}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 735
    iget-object p2, p0, Lcom/android/camera/AnimationManager;->mModuleSwitchAnimListener:Landroid/animation/Animator$AnimatorListener;

    invoke-virtual {p1, p2}, Landroid/animation/ValueAnimator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    .line 736
    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->start()V

    .line 748
    iget p1, p0, Lcom/android/camera/AnimationManager;->mNextTextureViewHeight:I

    iput p1, p0, Lcom/android/camera/AnimationManager;->mLastTextureViewHeight:I

    .line 749
    iget p1, p0, Lcom/android/camera/AnimationManager;->mNextTopMargin:I

    iput p1, p0, Lcom/android/camera/AnimationManager;->mLastTopMargin:I

    .line 750
    iget p1, p0, Lcom/android/camera/AnimationManager;->mNextBottomMargin:I

    iput p1, p0, Lcom/android/camera/AnimationManager;->mLastBottomMargin:I

    return-void

    :array_0
    .array-data 4
        0x0
        -0x3d4c0000    # -90.0f
    .end array-data
.end method

.method public startCameraSwitchAnimation3(ILandroid/widget/ImageView;Landroid/graphics/Bitmap;ILandroid/view/View;Landroid/view/View;Landroid/view/View;)V
    .locals 11

    move-object v1, p0

    move-object v2, p2

    if-nez v2, :cond_0

    return-void

    .line 755
    :cond_0
    iput-object v2, v1, Lcom/android/camera/AnimationManager;->mPreviewCover:Landroid/widget/ImageView;

    const/4 v0, 0x1

    .line 756
    iput-boolean v0, v1, Lcom/android/camera/AnimationManager;->switchCameraAnimStarted:Z

    .line 757
    iput-boolean v0, v1, Lcom/android/camera/AnimationManager;->mStartingAnim:Z

    move v8, p4

    .line 758
    iput v8, v1, Lcom/android/camera/AnimationManager;->mCameraId:I

    move-object v0, p3

    .line 759
    invoke-virtual {p0, p3}, Lcom/android/camera/AnimationManager;->getBlurBitmap(Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;

    move-result-object v3

    .line 760
    iget-object v9, v1, Lcom/android/camera/AnimationManager;->mCameraActivity:Lcom/android/camera/CameraActivity;

    new-instance v10, Lcom/android/camera/AnimationManager$8;

    move-object v0, v10

    move-object v1, p0

    move-object v2, p2

    move v4, p1

    move-object/from16 v5, p5

    move-object/from16 v6, p6

    move-object/from16 v7, p7

    invoke-direct/range {v0 .. v8}, Lcom/android/camera/AnimationManager$8;-><init>(Lcom/android/camera/AnimationManager;Landroid/widget/ImageView;Landroid/graphics/Bitmap;ILandroid/view/View;Landroid/view/View;Landroid/view/View;I)V

    invoke-virtual {v9, v10}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public startCaptureAnimation(Landroid/view/View;)V
    .locals 17

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    .line 2508
    iget-object v2, v0, Lcom/android/camera/AnimationManager;->mCaptureAnimator:Landroid/animation/AnimatorSet;

    if-eqz v2, :cond_0

    invoke-virtual {v2}, Landroid/animation/AnimatorSet;->isStarted()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 2509
    iget-object v2, v0, Lcom/android/camera/AnimationManager;->mCaptureAnimator:Landroid/animation/AnimatorSet;

    invoke-virtual {v2}, Landroid/animation/AnimatorSet;->cancel()V

    .line 2511
    :cond_0
    invoke-virtual/range {p1 .. p1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v2

    check-cast v2, Landroid/view/View;

    .line 2512
    invoke-virtual {v2}, Landroid/view/View;->getWidth()I

    move-result v3

    invoke-virtual/range {p1 .. p1}, Landroid/view/View;->getLeft()I

    move-result v4

    sub-int/2addr v3, v4

    int-to-float v3, v3

    .line 2514
    invoke-virtual {v2}, Landroid/view/View;->getWidth()I

    move-result v4

    int-to-float v4, v4

    invoke-virtual/range {p1 .. p1}, Landroid/view/View;->getWidth()I

    move-result v5

    int-to-float v5, v5

    div-float/2addr v4, v5

    .line 2515
    invoke-virtual {v2}, Landroid/view/View;->getHeight()I

    move-result v5

    int-to-float v5, v5

    invoke-virtual/range {p1 .. p1}, Landroid/view/View;->getHeight()I

    move-result v6

    int-to-float v6, v6

    div-float/2addr v5, v6

    cmpl-float v6, v4, v5

    if-lez v6, :cond_1

    goto :goto_0

    :cond_1
    move v4, v5

    .line 2518
    :goto_0
    invoke-virtual/range {p1 .. p1}, Landroid/view/View;->getLeft()I

    move-result v5

    invoke-virtual/range {p1 .. p1}, Landroid/view/View;->getWidth()I

    move-result v6

    const/4 v7, 0x2

    div-int/2addr v6, v7

    add-int/2addr v5, v6

    .line 2519
    invoke-virtual/range {p1 .. p1}, Landroid/view/View;->getTop()I

    move-result v6

    invoke-virtual/range {p1 .. p1}, Landroid/view/View;->getHeight()I

    move-result v8

    div-int/2addr v8, v7

    add-int/2addr v6, v8

    new-array v8, v7, [F

    const/4 v9, 0x0

    const/4 v10, 0x0

    aput v10, v8, v9

    const/4 v11, 0x1

    aput v3, v8, v11

    const-string v3, "translationX"

    .line 2521
    invoke-static {v1, v3, v8}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v8

    const-wide/16 v12, 0x44c

    .line 2522
    invoke-virtual {v8, v12, v13}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    move-result-object v8

    const-wide/16 v12, 0xb54

    .line 2523
    invoke-virtual {v8, v12, v13}, Landroid/animation/ObjectAnimator;->setStartDelay(J)V

    new-array v12, v7, [F

    .line 2526
    invoke-virtual {v2}, Landroid/view/View;->getHeight()I

    move-result v13

    div-int/2addr v13, v7

    sub-int/2addr v13, v6

    int-to-float v6, v13

    aput v6, v12, v9

    aput v10, v12, v11

    const-string v6, "translationY"

    .line 2525
    invoke-static {v1, v6, v12}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v6

    const-wide/16 v12, 0x190

    .line 2527
    invoke-virtual {v6, v12, v13}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    move-result-object v6

    .line 2528
    new-instance v14, Lcom/android/camera/AnimationManager$20;

    invoke-direct {v14, v0, v1}, Lcom/android/camera/AnimationManager$20;-><init>(Lcom/android/camera/AnimationManager;Landroid/view/View;)V

    invoke-virtual {v6, v14}, Landroid/animation/ObjectAnimator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    .line 2550
    new-instance v14, Landroid/animation/AnimatorSet;

    invoke-direct {v14}, Landroid/animation/AnimatorSet;-><init>()V

    iput-object v14, v0, Lcom/android/camera/AnimationManager;->mCaptureAnimator:Landroid/animation/AnimatorSet;

    new-array v15, v7, [F

    aput v4, v15, v9

    const/high16 v16, 0x3f800000    # 1.0f

    aput v16, v15, v11

    const-string v10, "scaleX"

    .line 2552
    invoke-static {v1, v10, v15}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v10

    .line 2553
    invoke-virtual {v10, v12, v13}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    move-result-object v10

    new-array v15, v7, [F

    aput v4, v15, v9

    aput v16, v15, v11

    const-string v4, "scaleY"

    .line 2554
    invoke-static {v1, v4, v15}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v4

    .line 2555
    invoke-virtual {v4, v12, v13}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    move-result-object v4

    new-array v15, v7, [F

    .line 2557
    invoke-virtual {v2}, Landroid/view/View;->getWidth()I

    move-result v2

    div-int/2addr v2, v7

    sub-int/2addr v2, v5

    int-to-float v2, v2

    aput v2, v15, v9

    const/4 v2, 0x0

    aput v2, v15, v11

    .line 2556
    invoke-static {v1, v3, v15}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v2

    .line 2558
    invoke-virtual {v2, v12, v13}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    move-result-object v2

    filled-new-array {v10, v4, v2, v6, v8}, [Landroid/animation/Animator;

    move-result-object v2

    .line 2551
    invoke-virtual {v14, v2}, Landroid/animation/AnimatorSet;->playTogether([Landroid/animation/Animator;)V

    .line 2561
    iget-object v2, v0, Lcom/android/camera/AnimationManager;->mCaptureAnimator:Landroid/animation/AnimatorSet;

    new-instance v3, Lcom/android/camera/AnimationManager$21;

    invoke-direct {v3, v0, v1}, Lcom/android/camera/AnimationManager$21;-><init>(Lcom/android/camera/AnimationManager;Landroid/view/View;)V

    invoke-virtual {v2, v3}, Landroid/animation/AnimatorSet;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    .line 2589
    iget-object v0, v0, Lcom/android/camera/AnimationManager;->mCaptureAnimator:Landroid/animation/AnimatorSet;

    invoke-virtual {v0}, Landroid/animation/AnimatorSet;->start()V

    return-void
.end method

.method public startFlashAnimation(Landroid/view/View;)V
    .locals 3

    .line 2598
    iget-object v0, p0, Lcom/android/camera/AnimationManager;->mFlashAnim:Landroid/animation/ObjectAnimator;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/animation/ObjectAnimator;->isRunning()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 2599
    iget-object v0, p0, Lcom/android/camera/AnimationManager;->mFlashAnim:Landroid/animation/ObjectAnimator;

    invoke-virtual {v0}, Landroid/animation/ObjectAnimator;->cancel()V

    :cond_0
    const/4 v0, 0x2

    new-array v0, v0, [F

    .line 2602
    fill-array-data v0, :array_0

    const-string v1, "alpha"

    invoke-static {p1, v1, v0}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v0

    iput-object v0, p0, Lcom/android/camera/AnimationManager;->mFlashAnim:Landroid/animation/ObjectAnimator;

    const-wide/16 v1, 0xa

    .line 2604
    invoke-virtual {v0, v1, v2}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    .line 2605
    iget-object v0, p0, Lcom/android/camera/AnimationManager;->mFlashAnim:Landroid/animation/ObjectAnimator;

    new-instance v1, Lcom/android/camera/AnimationManager$22;

    invoke-direct {v1, p0, p1}, Lcom/android/camera/AnimationManager$22;-><init>(Lcom/android/camera/AnimationManager;Landroid/view/View;)V

    invoke-virtual {v0, v1}, Landroid/animation/ObjectAnimator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    .line 2629
    iget-object p0, p0, Lcom/android/camera/AnimationManager;->mFlashAnim:Landroid/animation/ObjectAnimator;

    invoke-virtual {p0}, Landroid/animation/ObjectAnimator;->start()V

    return-void

    :array_0
    .array-data 4
        0x3f4ccccd    # 0.8f
        0x0
    .end array-data
.end method

.method public startModuleSwitchAnimation(ILandroid/widget/ImageView;Landroid/graphics/Bitmap;)V
    .locals 2

    .line 481
    iget-boolean v0, p0, Lcom/android/camera/AnimationManager;->switchCameraAnimStarted:Z

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    return-void

    .line 483
    :cond_0
    iput-object p2, p0, Lcom/android/camera/AnimationManager;->mPreviewCover:Landroid/widget/ImageView;

    .line 484
    iput-boolean v1, p0, Lcom/android/camera/AnimationManager;->mStartingAnim:Z

    .line 485
    iget-object v0, p0, Lcom/android/camera/AnimationManager;->mCameraActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getPreviewCoverBlack()Landroid/widget/ImageView;

    move-result-object v0

    iput-object v0, p0, Lcom/android/camera/AnimationManager;->mPreviewCoverBlack:Landroid/widget/ImageView;

    .line 486
    invoke-virtual {p0, p3}, Lcom/android/camera/AnimationManager;->getBlurBitmap(Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;

    move-result-object p3

    .line 487
    iget-object v0, p0, Lcom/android/camera/AnimationManager;->mCameraActivity:Lcom/android/camera/CameraActivity;

    new-instance v1, Lcom/android/camera/AnimationManager$4;

    invoke-direct {v1, p0, p2, p3, p1}, Lcom/android/camera/AnimationManager$4;-><init>(Lcom/android/camera/AnimationManager;Landroid/widget/ImageView;Landroid/graphics/Bitmap;I)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public startModuleSwitchAnimation2(ILandroid/widget/ImageView;Landroid/graphics/Bitmap;Landroid/view/View;Landroid/view/View;Landroid/view/View;I)V
    .locals 11

    move-object v1, p0

    .line 529
    iget-boolean v0, v1, Lcom/android/camera/AnimationManager;->switchCameraAnimStarted:Z

    const/4 v2, 0x1

    if-ne v0, v2, :cond_0

    return-void

    :cond_0
    move/from16 v8, p7

    .line 531
    iput v8, v1, Lcom/android/camera/AnimationManager;->mCameraId:I

    move-object v3, p2

    .line 532
    iput-object v3, v1, Lcom/android/camera/AnimationManager;->mPreviewCover:Landroid/widget/ImageView;

    .line 533
    iput-boolean v2, v1, Lcom/android/camera/AnimationManager;->mStartingAnim:Z

    move-object v4, p3

    .line 535
    iput-object v4, v1, Lcom/android/camera/AnimationManager;->mPreviewCoverBlurBitmap:Landroid/graphics/Bitmap;

    .line 536
    iget-object v9, v1, Lcom/android/camera/AnimationManager;->mCameraActivity:Lcom/android/camera/CameraActivity;

    new-instance v10, Lcom/android/camera/AnimationManager$5;

    move-object v0, v10

    move-object v1, p0

    move-object v2, p2

    move-object v3, p3

    move v4, p1

    move-object v5, p4

    move-object/from16 v6, p5

    move-object/from16 v7, p6

    invoke-direct/range {v0 .. v8}, Lcom/android/camera/AnimationManager$5;-><init>(Lcom/android/camera/AnimationManager;Landroid/widget/ImageView;Landroid/graphics/Bitmap;ILandroid/view/View;Landroid/view/View;Landroid/view/View;I)V

    invoke-virtual {v9, v10}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public startPicsizeSwitchAnimation(Landroid/widget/ImageView;Landroid/graphics/Bitmap;I)V
    .locals 3

    .line 868
    iput-object p1, p0, Lcom/android/camera/AnimationManager;->mPreviewCover:Landroid/widget/ImageView;

    const/4 v0, 0x1

    .line 869
    iput-boolean v0, p0, Lcom/android/camera/AnimationManager;->mStartingAnim:Z

    .line 870
    iget-object v1, p0, Lcom/android/camera/AnimationManager;->mCameraActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v1}, Lcom/android/camera/CameraActivity;->getPreviewCoverBlack()Landroid/widget/ImageView;

    move-result-object v1

    iput-object v1, p0, Lcom/android/camera/AnimationManager;->mPreviewCoverBlack:Landroid/widget/ImageView;

    const/4 v2, 0x0

    .line 871
    invoke-virtual {v1, v2}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 872
    iput p3, p0, Lcom/android/camera/AnimationManager;->mCameraId:I

    .line 873
    invoke-virtual {p0, p2}, Lcom/android/camera/AnimationManager;->getBlurBitmap(Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;

    move-result-object p2

    .line 874
    invoke-virtual {p1, p2}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 875
    iget p2, p0, Lcom/android/camera/AnimationManager;->mCurrentTagId:I

    invoke-virtual {p0, p2}, Lcom/android/camera/AnimationManager;->getNextModulePreviewRatio(I)F

    move-result p2

    iput p2, p0, Lcom/android/camera/AnimationManager;->mAspectRatio:F

    .line 876
    sget p3, Lcom/android/camera/AnimationManager;->mScreenWidth:I

    sget v1, Lcom/android/camera/AnimationManager;->mScreenHeight:I

    invoke-virtual {p0, p3, v1, p2}, Lcom/android/camera/AnimationManager;->getModuleTextureViewHeight(IIF)I

    move-result p2

    iput p2, p0, Lcom/android/camera/AnimationManager;->mNextTextureViewHeight:I

    .line 877
    iget p2, p0, Lcom/android/camera/AnimationManager;->mAspectRatio:F

    invoke-virtual {p0, p2}, Lcom/android/camera/AnimationManager;->getNextTopMargin(F)I

    move-result p2

    iput p2, p0, Lcom/android/camera/AnimationManager;->mNextTopMargin:I

    .line 878
    invoke-virtual {p0}, Lcom/android/camera/AnimationManager;->getNextBottomMargin()I

    move-result p2

    iput p2, p0, Lcom/android/camera/AnimationManager;->mNextBottomMargin:I

    .line 879
    invoke-virtual {p0}, Lcom/android/camera/AnimationManager;->getAnimationScaleValue()F

    move-result p2

    iput p2, p0, Lcom/android/camera/AnimationManager;->mScaleValue:F

    .line 880
    invoke-virtual {p0}, Lcom/android/camera/AnimationManager;->getPivotYValue()F

    move-result p2

    .line 881
    iget-object p3, p0, Lcom/android/camera/AnimationManager;->mPreviewCoverParent:Landroid/widget/FrameLayout;

    const/4 v1, 0x0

    invoke-virtual {p3, v1}, Landroid/widget/FrameLayout;->setTranslationY(F)V

    .line 882
    invoke-virtual {p1}, Landroid/widget/ImageView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p3

    check-cast p3, Landroid/widget/FrameLayout$LayoutParams;

    iput-object p3, p0, Lcom/android/camera/AnimationManager;->mParams:Landroid/widget/FrameLayout$LayoutParams;

    .line 883
    iget v1, p0, Lcom/android/camera/AnimationManager;->mLastTextureViewHeight:I

    iput v1, p3, Landroid/widget/FrameLayout$LayoutParams;->height:I

    .line 884
    sget v1, Lcom/android/camera/AnimationManager;->mScreenWidth:I

    iput v1, p3, Landroid/widget/FrameLayout$LayoutParams;->width:I

    .line 885
    invoke-virtual {p1, p3}, Landroid/widget/ImageView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 886
    iget p3, p0, Lcom/android/camera/AnimationManager;->mLastTopMargin:I

    int-to-float p3, p3

    invoke-virtual {p1, p3}, Landroid/widget/ImageView;->setTranslationY(F)V

    .line 887
    invoke-virtual {p1, v2}, Landroid/widget/ImageView;->setVisibility(I)V

    const/4 p3, 0x2

    new-array p3, p3, [F

    const/high16 v1, 0x3f800000    # 1.0f

    aput v1, p3, v2

    .line 888
    iget v1, p0, Lcom/android/camera/AnimationManager;->mScaleValue:F

    aput v1, p3, v0

    const-string v0, "scaleY"

    invoke-static {p1, v0, p3}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object p3

    .line 889
    invoke-virtual {p1, p2}, Landroid/widget/ImageView;->setPivotY(F)V

    .line 890
    iget p1, p0, Lcom/android/camera/AnimationManager;->ANIM_DURATION:I

    int-to-long p1, p1

    invoke-virtual {p3, p1, p2}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    .line 891
    iget-object p1, p0, Lcom/android/camera/AnimationManager;->mModuleSwitchAnimListener:Landroid/animation/Animator$AnimatorListener;

    invoke-virtual {p3, p1}, Landroid/animation/ObjectAnimator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    .line 892
    invoke-virtual {p3}, Landroid/animation/ObjectAnimator;->start()V

    .line 904
    iget p1, p0, Lcom/android/camera/AnimationManager;->mNextTextureViewHeight:I

    iput p1, p0, Lcom/android/camera/AnimationManager;->mLastTextureViewHeight:I

    .line 905
    iget p1, p0, Lcom/android/camera/AnimationManager;->mNextTopMargin:I

    iput p1, p0, Lcom/android/camera/AnimationManager;->mLastTopMargin:I

    .line 906
    iget p1, p0, Lcom/android/camera/AnimationManager;->mNextBottomMargin:I

    iput p1, p0, Lcom/android/camera/AnimationManager;->mLastBottomMargin:I

    return-void
.end method

.method public startPicsizeSwitchAnimation2(Landroid/widget/ImageView;Landroid/graphics/Bitmap;ILandroid/view/View;Landroid/view/View;Landroid/view/View;)V
    .locals 10

    move-object v1, p0

    move-object v2, p1

    .line 910
    iput-object v2, v1, Lcom/android/camera/AnimationManager;->mPreviewCover:Landroid/widget/ImageView;

    const/4 v0, 0x1

    .line 911
    iput-boolean v0, v1, Lcom/android/camera/AnimationManager;->mStartingAnim:Z

    move v7, p3

    .line 912
    iput v7, v1, Lcom/android/camera/AnimationManager;->mCameraId:I

    .line 913
    iget-object v0, v1, Lcom/android/camera/AnimationManager;->mPreviewCoverParent:Landroid/widget/FrameLayout;

    const/4 v3, 0x0

    invoke-virtual {v0, v3}, Landroid/widget/FrameLayout;->setTranslationY(F)V

    move-object v0, p2

    .line 914
    invoke-virtual {p0, p2}, Lcom/android/camera/AnimationManager;->getBlurBitmap(Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;

    move-result-object v3

    .line 915
    iget-object v8, v1, Lcom/android/camera/AnimationManager;->mCameraActivity:Lcom/android/camera/CameraActivity;

    new-instance v9, Lcom/android/camera/AnimationManager$10;

    move-object v0, v9

    move-object v4, p4

    move-object v5, p5

    move-object/from16 v6, p6

    invoke-direct/range {v0 .. v7}, Lcom/android/camera/AnimationManager$10;-><init>(Lcom/android/camera/AnimationManager;Landroid/widget/ImageView;Landroid/graphics/Bitmap;Landroid/view/View;Landroid/view/View;Landroid/view/View;I)V

    invoke-virtual {v8, v9}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public startThumbnailPreviewAnimation()V
    .locals 3

    const-string v0, "CAM_AnimationManager"

    const-string v1, "showThumbnailPreviewAnimation()"

    .line 1302
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1303
    iget-object v0, p0, Lcom/android/camera/AnimationManager;->mCameraActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/CaptureUI;->getTextureViewContentForThumbnail()Landroid/graphics/Bitmap;

    move-result-object v0

    const/4 v1, 0x2

    const/high16 v2, 0x41000000    # 8.0f

    .line 1304
    invoke-virtual {p0, v0, v1, v2}, Lcom/android/camera/AnimationManager;->getBlurBitmap(Landroid/graphics/Bitmap;IF)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 1305
    iget-object v1, p0, Lcom/android/camera/AnimationManager;->mPreviewBackgroundThumbnail:Landroid/widget/ImageView;

    if-eqz v1, :cond_0

    .line 1306
    invoke-virtual {v1, v0}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 1308
    :cond_0
    iget-object v0, p0, Lcom/android/camera/AnimationManager;->mPreviewBackgroundThumbnailParent:Landroid/widget/FrameLayout;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setTranslationY(F)V

    .line 1309
    iget-object v0, p0, Lcom/android/camera/AnimationManager;->mPreviewBackgroundThumbnailParent:Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->bringToFront()V

    .line 1310
    iget-object v0, p0, Lcom/android/camera/AnimationManager;->mCameraActivity:Lcom/android/camera/CameraActivity;

    new-instance v1, Lcom/android/camera/AnimationManager$12;

    invoke-direct {v1, p0}, Lcom/android/camera/AnimationManager$12;-><init>(Lcom/android/camera/AnimationManager;)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method
