.class public Lcom/android/camera/ui/SpecialCameraPopup;
.super Lcom/android/camera/ui/RotateImageView;
.source "SpecialCameraPopup.java"

# interfaces
.implements Landroid/view/View$OnClickListener;
.implements Landroid/view/View$OnTouchListener;
.implements Lcom/android/camera/SettingsManager$Listener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/camera/ui/SpecialCameraPopup$ModuleInfo;,
        Lcom/android/camera/ui/SpecialCameraPopup$SpecialCameraPopupListener;
    }
.end annotation


# static fields
.field public static final ALL_MODULE_INFO:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/Integer;",
            "Lcom/android/camera/ui/SpecialCameraPopup$ModuleInfo;",
            ">;"
        }
    .end annotation
.end field

.field private static final CLEAR_INK_PANEL:I = 0x1

.field private static final DETAIL_IDS:[I

.field private static final DRAW_IDS:[I

.field private static final DRAW_IDS_ON:[I

.field public static final MODE_NUM:I

.field private static final SWITCHER_POPUP_ANIM_DURATION:I = 0xc8

.field private static final TAG:Ljava/lang/String; = "CAM_SpecialCamera"


# instance fields
.field private DETAIL_TEXT:[Ljava/lang/String;

.field private DETAIL_TITLE:[Ljava/lang/String;

.field private Information_content:Landroid/widget/LinearLayout;

.field private MODE_DRAW_TEXT:[Ljava/lang/String;

.field private final MODE_ITEM_IDS:[Landroid/widget/ImageView;

.field private final MODE_ITEM_TEXT_IDS:[Landroid/widget/TextView;

.field private final MODULE_IMAGEVIEW_SET:[Landroid/widget/ImageView;

.field private allModuleList:[I

.field private content:Landroid/widget/GridLayout;

.field private inPopupAnimation:Z

.field private mCameraId:I

.field private mCameraTabEditView:Lcom/android/camera/ui/tabedit/CameraTabEditView;

.field private mCloseView:Landroid/widget/ImageView;

.field private mContent:Landroid/view/View;

.field private mContext:Landroid/content/Context;

.field private mCurrentDisplayOrientation:I

.field private mCurrentModuleId:I

.field private mFirstList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private mHideAnimationListener:Landroid/animation/Animator$AnimatorListener;

.field private mIndicator:Landroid/graphics/drawable/Drawable;

.field private mInformationTitle:Landroid/widget/TextView;

.field private mItemSize:I

.field private mListener:Lcom/android/camera/ui/SpecialCameraPopup$SpecialCameraPopupListener;

.field private mModeInformation:Landroid/widget/ImageView;

.field private mModeInformationScroll:Landroidx/core/widget/NestedScrollView;

.field private mModetabScroll:Landroidx/core/widget/NestedScrollView;

.field private mNeedsAnimationSetup:Z

.field private mParent:Landroid/view/ViewGroup;

.field private mPopup:Landroid/view/View;

.field private mScrollinformationLayout:Landroid/widget/LinearLayout;

.field private mSettingsContainer:Landroid/widget/FrameLayout;

.field private mShowAnimationListener:Landroid/animation/Animator$AnimatorListener;

.field public mShowingModeInformation:Z

.field private mShowingPopup:Z

.field public mShowingTabEdit:Z

.field private mSpecialModeTitle:Landroid/widget/TextView;

.field private mTabEdit:Landroid/widget/ImageView;

.field private mTabEditCancel:Landroid/widget/TextView;

.field private mTabEditLayout:Landroid/widget/LinearLayout;

.field private mTabEditOk:Landroid/widget/TextView;

.field private mTabEditTip:Landroid/widget/TextView;

.field private mTabEditTitle:Landroid/widget/TextView;

.field private mTranslationX:F

.field private mTranslationY:F

.field private mVideoSpecialMode:Z

.field private marginLeft:I

.field private moreLines:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private rowNum:I

.field private specialLines:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private special_top:Landroid/widget/RelativeLayout;

.field private special_top_blocker:Landroid/widget/LinearLayout;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 148
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcom/android/camera/ui/SpecialCameraPopup;->ALL_MODULE_INFO:Ljava/util/HashMap;

    const/16 v0, 0xb

    new-array v1, v0, [I

    .line 367
    fill-array-data v1, :array_0

    sput-object v1, Lcom/android/camera/ui/SpecialCameraPopup;->DRAW_IDS:[I

    new-array v2, v0, [I

    .line 381
    fill-array-data v2, :array_1

    sput-object v2, Lcom/android/camera/ui/SpecialCameraPopup;->DRAW_IDS_ON:[I

    new-array v0, v0, [I

    .line 409
    fill-array-data v0, :array_2

    sput-object v0, Lcom/android/camera/ui/SpecialCameraPopup;->DETAIL_IDS:[I

    .line 448
    array-length v0, v1

    sput v0, Lcom/android/camera/ui/SpecialCameraPopup;->MODE_NUM:I

    .line 519
    invoke-static {}, Lcom/android/camera/ui/SpecialCameraPopup;->initModuleInfos()V

    return-void

    nop

    :array_0
    .array-data 4
        0x7f0802e2
        0x7f0802e2
        0x7f0802e9
        0x7f0802e2
        0x7f0802d1
        0x7f0802e2
        0x7f0802f6
        0x7f0802bd
        0x7f0802e2
        0x7f0802e2
        0x7f0802e2
    .end array-data

    :array_1
    .array-data 4
        0x7f0802e3
        0x7f0802e3
        0x7f0802eb
        0x7f0802e3
        0x7f0802d3
        0x7f0802e3
        0x7f0802f8
        0x7f0802bf
        0x7f0802e3
        0x7f0802e3
        0x7f0802e3
    .end array-data

    :array_2
    .array-data 4
        0x7f080476
        0x7f080476
        0x7f080495
        0x7f080476
        0x7f08048a
        0x7f080476
        0x7f080499
        0x7f080480
        0x7f080476
        0x7f080476
        0x7f080476
    .end array-data
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 30

    move-object/from16 v0, p0

    .line 510
    invoke-direct/range {p0 .. p1}, Lcom/android/camera/ui/RotateImageView;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x0

    .line 83
    iput-boolean v1, v0, Lcom/android/camera/ui/SpecialCameraPopup;->mVideoSpecialMode:Z

    const/16 v2, 0x33

    new-array v2, v2, [Lcom/android/camera/ui/RotateImageView;

    .line 351
    iput-object v2, v0, Lcom/android/camera/ui/SpecialCameraPopup;->MODULE_IMAGEVIEW_SET:[Landroid/widget/ImageView;

    const/16 v2, 0xb

    new-array v3, v2, [I

    .line 353
    fill-array-data v3, :array_0

    iput-object v3, v0, Lcom/android/camera/ui/SpecialCameraPopup;->allModuleList:[I

    .line 396
    invoke-virtual/range {p0 .. p0}, Landroid/widget/ImageView;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    const v4, 0x7f12025f

    invoke-virtual {v3, v4}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v5

    .line 397
    invoke-virtual/range {p0 .. p0}, Landroid/widget/ImageView;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3, v4}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v6

    .line 398
    invoke-virtual/range {p0 .. p0}, Landroid/widget/ImageView;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    const v15, 0x7f1208f4

    invoke-virtual {v3, v15}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v7

    .line 399
    invoke-virtual/range {p0 .. p0}, Landroid/widget/ImageView;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3, v4}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v8

    .line 400
    invoke-virtual/range {p0 .. p0}, Landroid/widget/ImageView;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    const v14, 0x7f1208ee

    invoke-virtual {v3, v14}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v9

    .line 401
    invoke-virtual/range {p0 .. p0}, Landroid/widget/ImageView;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3, v4}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v10

    .line 402
    invoke-virtual/range {p0 .. p0}, Landroid/widget/ImageView;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    const v13, 0x7f120264

    invoke-virtual {v3, v13}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v11

    .line 403
    invoke-virtual/range {p0 .. p0}, Landroid/widget/ImageView;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    const v12, 0x7f120263

    invoke-virtual {v3, v12}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v3

    .line 404
    invoke-virtual/range {p0 .. p0}, Landroid/widget/ImageView;->getResources()Landroid/content/res/Resources;

    move-result-object v12

    invoke-virtual {v12, v4}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v16

    .line 405
    invoke-virtual/range {p0 .. p0}, Landroid/widget/ImageView;->getResources()Landroid/content/res/Resources;

    move-result-object v12

    invoke-virtual {v12, v4}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v17

    .line 406
    invoke-virtual/range {p0 .. p0}, Landroid/widget/ImageView;->getResources()Landroid/content/res/Resources;

    move-result-object v12

    invoke-virtual {v12, v4}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v18

    const v1, 0x7f120263

    move-object v12, v3

    move v3, v13

    move-object/from16 v13, v16

    move v2, v14

    move-object/from16 v14, v17

    move v1, v15

    move-object/from16 v15, v18

    filled-new-array/range {v5 .. v15}, [Ljava/lang/String;

    move-result-object v5

    iput-object v5, v0, Lcom/android/camera/ui/SpecialCameraPopup;->MODE_DRAW_TEXT:[Ljava/lang/String;

    .line 423
    invoke-virtual/range {p0 .. p0}, Landroid/widget/ImageView;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    invoke-virtual {v5, v4}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v19

    .line 424
    invoke-virtual/range {p0 .. p0}, Landroid/widget/ImageView;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    invoke-virtual {v5, v4}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v20

    .line 425
    invoke-virtual/range {p0 .. p0}, Landroid/widget/ImageView;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    invoke-virtual {v5, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v21

    .line 426
    invoke-virtual/range {p0 .. p0}, Landroid/widget/ImageView;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1, v4}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v22

    .line 427
    invoke-virtual/range {p0 .. p0}, Landroid/widget/ImageView;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v23

    .line 428
    invoke-virtual/range {p0 .. p0}, Landroid/widget/ImageView;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1, v4}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v24

    .line 429
    invoke-virtual/range {p0 .. p0}, Landroid/widget/ImageView;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1, v3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v25

    .line 430
    invoke-virtual/range {p0 .. p0}, Landroid/widget/ImageView;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f120263

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v26

    .line 431
    invoke-virtual/range {p0 .. p0}, Landroid/widget/ImageView;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1, v4}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v27

    .line 432
    invoke-virtual/range {p0 .. p0}, Landroid/widget/ImageView;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f1208f7

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v28

    .line 433
    invoke-virtual/range {p0 .. p0}, Landroid/widget/ImageView;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v29

    filled-new-array/range {v19 .. v29}, [Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/android/camera/ui/SpecialCameraPopup;->DETAIL_TITLE:[Ljava/lang/String;

    const/16 v1, 0xb

    new-array v1, v1, [Ljava/lang/String;

    .line 436
    invoke-virtual/range {p0 .. p0}, Landroid/widget/ImageView;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f120067

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    const/4 v4, 0x0

    aput-object v2, v1, v4

    .line 437
    invoke-virtual/range {p0 .. p0}, Landroid/widget/ImageView;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    const/4 v4, 0x1

    aput-object v2, v1, v4

    .line 438
    invoke-virtual/range {p0 .. p0}, Landroid/widget/ImageView;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-static {}, Lcom/android/camera/util/CameraUtil;->isMediaTekPlatform()Z

    move-result v4

    if-eqz v4, :cond_0

    const v4, 0x7f120902

    goto :goto_0

    :cond_0
    const v4, 0x7f120901

    :goto_0
    invoke-virtual {v2, v4}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    const/4 v4, 0x2

    aput-object v2, v1, v4

    .line 439
    invoke-virtual/range {p0 .. p0}, Landroid/widget/ImageView;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    const/4 v4, 0x3

    aput-object v2, v1, v4

    .line 440
    invoke-virtual/range {p0 .. p0}, Landroid/widget/ImageView;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v5, 0x7f1202b6

    invoke-virtual {v2, v5}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    const/4 v5, 0x4

    aput-object v2, v1, v5

    .line 441
    invoke-virtual/range {p0 .. p0}, Landroid/widget/ImageView;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v5, 0x7f1209a1

    invoke-virtual {v2, v5}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    const/4 v5, 0x5

    aput-object v2, v1, v5

    .line 442
    invoke-virtual/range {p0 .. p0}, Landroid/widget/ImageView;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v5, 0x7f120946

    invoke-virtual {v2, v5}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    const/4 v5, 0x6

    aput-object v2, v1, v5

    .line 443
    invoke-virtual/range {p0 .. p0}, Landroid/widget/ImageView;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v5, 0x7f1201f0

    invoke-virtual {v2, v5}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    const/4 v5, 0x7

    aput-object v2, v1, v5

    .line 444
    invoke-virtual/range {p0 .. p0}, Landroid/widget/ImageView;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    const/16 v3, 0x8

    aput-object v2, v1, v3

    .line 445
    invoke-virtual/range {p0 .. p0}, Landroid/widget/ImageView;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f120977

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    const/16 v5, 0x9

    aput-object v2, v1, v5

    .line 446
    invoke-virtual/range {p0 .. p0}, Landroid/widget/ImageView;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    const/16 v3, 0xa

    aput-object v2, v1, v3

    iput-object v1, v0, Lcom/android/camera/ui/SpecialCameraPopup;->DETAIL_TEXT:[Ljava/lang/String;

    .line 449
    sget v1, Lcom/android/camera/ui/SpecialCameraPopup;->MODE_NUM:I

    new-array v2, v1, [Lcom/android/camera/ui/RotateImageView;

    iput-object v2, v0, Lcom/android/camera/ui/SpecialCameraPopup;->MODE_ITEM_IDS:[Landroid/widget/ImageView;

    .line 450
    new-array v1, v1, [Landroid/widget/TextView;

    iput-object v1, v0, Lcom/android/camera/ui/SpecialCameraPopup;->MODE_ITEM_TEXT_IDS:[Landroid/widget/TextView;

    const/4 v1, 0x0

    .line 473
    iput v1, v0, Lcom/android/camera/ui/SpecialCameraPopup;->mTranslationX:F

    .line 474
    iput v1, v0, Lcom/android/camera/ui/SpecialCameraPopup;->mTranslationY:F

    const/4 v1, 0x0

    .line 480
    iput v1, v0, Lcom/android/camera/ui/SpecialCameraPopup;->mCameraId:I

    .line 481
    iput v1, v0, Lcom/android/camera/ui/SpecialCameraPopup;->mCurrentDisplayOrientation:I

    .line 482
    iput v1, v0, Lcom/android/camera/ui/SpecialCameraPopup;->marginLeft:I

    .line 492
    iput-boolean v1, v0, Lcom/android/camera/ui/SpecialCameraPopup;->mShowingModeInformation:Z

    .line 493
    iput-boolean v1, v0, Lcom/android/camera/ui/SpecialCameraPopup;->mShowingTabEdit:Z

    .line 494
    iput v4, v0, Lcom/android/camera/ui/SpecialCameraPopup;->rowNum:I

    .line 504
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, v0, Lcom/android/camera/ui/SpecialCameraPopup;->mFirstList:Ljava/util/List;

    .line 505
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, v0, Lcom/android/camera/ui/SpecialCameraPopup;->moreLines:Ljava/util/List;

    .line 506
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, v0, Lcom/android/camera/ui/SpecialCameraPopup;->specialLines:Ljava/util/List;

    .line 511
    invoke-virtual/range {p0 .. p1}, Lcom/android/camera/ui/SpecialCameraPopup;->init(Landroid/content/Context;)V

    return-void

    nop

    :array_0
    .array-data 4
        0x0
        0x2
        0x8
        0x9
        0xb
        0x1e
        0x1f
        0x20
        0x32
        0x14
        0x26
    .end array-data
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 30

    move-object/from16 v0, p0

    .line 515
    invoke-direct/range {p0 .. p2}, Lcom/android/camera/ui/RotateImageView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/4 v1, 0x0

    .line 83
    iput-boolean v1, v0, Lcom/android/camera/ui/SpecialCameraPopup;->mVideoSpecialMode:Z

    const/16 v2, 0x33

    new-array v2, v2, [Lcom/android/camera/ui/RotateImageView;

    .line 351
    iput-object v2, v0, Lcom/android/camera/ui/SpecialCameraPopup;->MODULE_IMAGEVIEW_SET:[Landroid/widget/ImageView;

    const/16 v2, 0xb

    new-array v3, v2, [I

    .line 353
    fill-array-data v3, :array_0

    iput-object v3, v0, Lcom/android/camera/ui/SpecialCameraPopup;->allModuleList:[I

    .line 396
    invoke-virtual/range {p0 .. p0}, Landroid/widget/ImageView;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    const v4, 0x7f12025f

    invoke-virtual {v3, v4}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v5

    .line 397
    invoke-virtual/range {p0 .. p0}, Landroid/widget/ImageView;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3, v4}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v6

    .line 398
    invoke-virtual/range {p0 .. p0}, Landroid/widget/ImageView;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    const v15, 0x7f1208f4

    invoke-virtual {v3, v15}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v7

    .line 399
    invoke-virtual/range {p0 .. p0}, Landroid/widget/ImageView;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3, v4}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v8

    .line 400
    invoke-virtual/range {p0 .. p0}, Landroid/widget/ImageView;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    const v14, 0x7f1208ee

    invoke-virtual {v3, v14}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v9

    .line 401
    invoke-virtual/range {p0 .. p0}, Landroid/widget/ImageView;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3, v4}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v10

    .line 402
    invoke-virtual/range {p0 .. p0}, Landroid/widget/ImageView;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    const v13, 0x7f120264

    invoke-virtual {v3, v13}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v11

    .line 403
    invoke-virtual/range {p0 .. p0}, Landroid/widget/ImageView;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    const v12, 0x7f120263

    invoke-virtual {v3, v12}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v3

    .line 404
    invoke-virtual/range {p0 .. p0}, Landroid/widget/ImageView;->getResources()Landroid/content/res/Resources;

    move-result-object v12

    invoke-virtual {v12, v4}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v16

    .line 405
    invoke-virtual/range {p0 .. p0}, Landroid/widget/ImageView;->getResources()Landroid/content/res/Resources;

    move-result-object v12

    invoke-virtual {v12, v4}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v17

    .line 406
    invoke-virtual/range {p0 .. p0}, Landroid/widget/ImageView;->getResources()Landroid/content/res/Resources;

    move-result-object v12

    invoke-virtual {v12, v4}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v18

    const v1, 0x7f120263

    move-object v12, v3

    move v3, v13

    move-object/from16 v13, v16

    move v2, v14

    move-object/from16 v14, v17

    move v1, v15

    move-object/from16 v15, v18

    filled-new-array/range {v5 .. v15}, [Ljava/lang/String;

    move-result-object v5

    iput-object v5, v0, Lcom/android/camera/ui/SpecialCameraPopup;->MODE_DRAW_TEXT:[Ljava/lang/String;

    .line 423
    invoke-virtual/range {p0 .. p0}, Landroid/widget/ImageView;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    invoke-virtual {v5, v4}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v19

    .line 424
    invoke-virtual/range {p0 .. p0}, Landroid/widget/ImageView;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    invoke-virtual {v5, v4}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v20

    .line 425
    invoke-virtual/range {p0 .. p0}, Landroid/widget/ImageView;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    invoke-virtual {v5, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v21

    .line 426
    invoke-virtual/range {p0 .. p0}, Landroid/widget/ImageView;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1, v4}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v22

    .line 427
    invoke-virtual/range {p0 .. p0}, Landroid/widget/ImageView;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v23

    .line 428
    invoke-virtual/range {p0 .. p0}, Landroid/widget/ImageView;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1, v4}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v24

    .line 429
    invoke-virtual/range {p0 .. p0}, Landroid/widget/ImageView;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1, v3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v25

    .line 430
    invoke-virtual/range {p0 .. p0}, Landroid/widget/ImageView;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f120263

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v26

    .line 431
    invoke-virtual/range {p0 .. p0}, Landroid/widget/ImageView;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1, v4}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v27

    .line 432
    invoke-virtual/range {p0 .. p0}, Landroid/widget/ImageView;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f1208f7

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v28

    .line 433
    invoke-virtual/range {p0 .. p0}, Landroid/widget/ImageView;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v29

    filled-new-array/range {v19 .. v29}, [Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/android/camera/ui/SpecialCameraPopup;->DETAIL_TITLE:[Ljava/lang/String;

    const/16 v1, 0xb

    new-array v1, v1, [Ljava/lang/String;

    .line 436
    invoke-virtual/range {p0 .. p0}, Landroid/widget/ImageView;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f120067

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    const/4 v4, 0x0

    aput-object v2, v1, v4

    .line 437
    invoke-virtual/range {p0 .. p0}, Landroid/widget/ImageView;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    const/4 v4, 0x1

    aput-object v2, v1, v4

    .line 438
    invoke-virtual/range {p0 .. p0}, Landroid/widget/ImageView;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-static {}, Lcom/android/camera/util/CameraUtil;->isMediaTekPlatform()Z

    move-result v4

    if-eqz v4, :cond_0

    const v4, 0x7f120902

    goto :goto_0

    :cond_0
    const v4, 0x7f120901

    :goto_0
    invoke-virtual {v2, v4}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    const/4 v4, 0x2

    aput-object v2, v1, v4

    .line 439
    invoke-virtual/range {p0 .. p0}, Landroid/widget/ImageView;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    const/4 v4, 0x3

    aput-object v2, v1, v4

    .line 440
    invoke-virtual/range {p0 .. p0}, Landroid/widget/ImageView;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v5, 0x7f1202b6

    invoke-virtual {v2, v5}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    const/4 v5, 0x4

    aput-object v2, v1, v5

    .line 441
    invoke-virtual/range {p0 .. p0}, Landroid/widget/ImageView;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v5, 0x7f1209a1

    invoke-virtual {v2, v5}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    const/4 v5, 0x5

    aput-object v2, v1, v5

    .line 442
    invoke-virtual/range {p0 .. p0}, Landroid/widget/ImageView;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v5, 0x7f120946

    invoke-virtual {v2, v5}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    const/4 v5, 0x6

    aput-object v2, v1, v5

    .line 443
    invoke-virtual/range {p0 .. p0}, Landroid/widget/ImageView;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v5, 0x7f1201f0

    invoke-virtual {v2, v5}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    const/4 v5, 0x7

    aput-object v2, v1, v5

    .line 444
    invoke-virtual/range {p0 .. p0}, Landroid/widget/ImageView;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    const/16 v3, 0x8

    aput-object v2, v1, v3

    .line 445
    invoke-virtual/range {p0 .. p0}, Landroid/widget/ImageView;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f120977

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    const/16 v5, 0x9

    aput-object v2, v1, v5

    .line 446
    invoke-virtual/range {p0 .. p0}, Landroid/widget/ImageView;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    const/16 v3, 0xa

    aput-object v2, v1, v3

    iput-object v1, v0, Lcom/android/camera/ui/SpecialCameraPopup;->DETAIL_TEXT:[Ljava/lang/String;

    .line 449
    sget v1, Lcom/android/camera/ui/SpecialCameraPopup;->MODE_NUM:I

    new-array v2, v1, [Lcom/android/camera/ui/RotateImageView;

    iput-object v2, v0, Lcom/android/camera/ui/SpecialCameraPopup;->MODE_ITEM_IDS:[Landroid/widget/ImageView;

    .line 450
    new-array v1, v1, [Landroid/widget/TextView;

    iput-object v1, v0, Lcom/android/camera/ui/SpecialCameraPopup;->MODE_ITEM_TEXT_IDS:[Landroid/widget/TextView;

    const/4 v1, 0x0

    .line 473
    iput v1, v0, Lcom/android/camera/ui/SpecialCameraPopup;->mTranslationX:F

    .line 474
    iput v1, v0, Lcom/android/camera/ui/SpecialCameraPopup;->mTranslationY:F

    const/4 v1, 0x0

    .line 480
    iput v1, v0, Lcom/android/camera/ui/SpecialCameraPopup;->mCameraId:I

    .line 481
    iput v1, v0, Lcom/android/camera/ui/SpecialCameraPopup;->mCurrentDisplayOrientation:I

    .line 482
    iput v1, v0, Lcom/android/camera/ui/SpecialCameraPopup;->marginLeft:I

    .line 492
    iput-boolean v1, v0, Lcom/android/camera/ui/SpecialCameraPopup;->mShowingModeInformation:Z

    .line 493
    iput-boolean v1, v0, Lcom/android/camera/ui/SpecialCameraPopup;->mShowingTabEdit:Z

    .line 494
    iput v4, v0, Lcom/android/camera/ui/SpecialCameraPopup;->rowNum:I

    .line 504
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, v0, Lcom/android/camera/ui/SpecialCameraPopup;->mFirstList:Ljava/util/List;

    .line 505
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, v0, Lcom/android/camera/ui/SpecialCameraPopup;->moreLines:Ljava/util/List;

    .line 506
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, v0, Lcom/android/camera/ui/SpecialCameraPopup;->specialLines:Ljava/util/List;

    .line 516
    invoke-virtual/range {p0 .. p1}, Lcom/android/camera/ui/SpecialCameraPopup;->init(Landroid/content/Context;)V

    return-void

    nop

    :array_0
    .array-data 4
        0x0
        0x2
        0x8
        0x9
        0xb
        0x1e
        0x1f
        0x20
        0x32
        0x14
        0x26
    .end array-data
.end method

.method static synthetic access$000(Lcom/android/camera/ui/SpecialCameraPopup;)Landroid/content/Context;
    .locals 0

    .line 78
    iget-object p0, p0, Lcom/android/camera/ui/SpecialCameraPopup;->mContext:Landroid/content/Context;

    return-object p0
.end method

.method static synthetic access$100(Lcom/android/camera/ui/SpecialCameraPopup;)Lcom/android/camera/ui/tabedit/CameraTabEditView;
    .locals 0

    .line 78
    iget-object p0, p0, Lcom/android/camera/ui/SpecialCameraPopup;->mCameraTabEditView:Lcom/android/camera/ui/tabedit/CameraTabEditView;

    return-object p0
.end method

.method static synthetic access$200(Lcom/android/camera/ui/SpecialCameraPopup;)I
    .locals 0

    .line 78
    iget p0, p0, Lcom/android/camera/ui/SpecialCameraPopup;->mCurrentModuleId:I

    return p0
.end method

.method static synthetic access$300(Lcom/android/camera/ui/SpecialCameraPopup;)V
    .locals 0

    .line 78
    invoke-direct {p0}, Lcom/android/camera/ui/SpecialCameraPopup;->hidePopup()V

    return-void
.end method

.method static synthetic access$400(Lcom/android/camera/ui/SpecialCameraPopup;)Landroid/view/View;
    .locals 0

    .line 78
    iget-object p0, p0, Lcom/android/camera/ui/SpecialCameraPopup;->mPopup:Landroid/view/View;

    return-object p0
.end method

.method static synthetic access$402(Lcom/android/camera/ui/SpecialCameraPopup;Landroid/view/View;)Landroid/view/View;
    .locals 0

    .line 78
    iput-object p1, p0, Lcom/android/camera/ui/SpecialCameraPopup;->mPopup:Landroid/view/View;

    return-object p1
.end method

.method static synthetic access$500(Lcom/android/camera/ui/SpecialCameraPopup;)Landroid/view/ViewGroup;
    .locals 0

    .line 78
    iget-object p0, p0, Lcom/android/camera/ui/SpecialCameraPopup;->mParent:Landroid/view/ViewGroup;

    return-object p0
.end method

.method static synthetic access$602(Lcom/android/camera/ui/SpecialCameraPopup;Z)Z
    .locals 0

    .line 78
    iput-boolean p1, p0, Lcom/android/camera/ui/SpecialCameraPopup;->inPopupAnimation:Z

    return p1
.end method

.method private animateHidePopup()Z
    .locals 4

    .line 1142
    iget-object v0, p0, Lcom/android/camera/ui/SpecialCameraPopup;->mHideAnimationListener:Landroid/animation/Animator$AnimatorListener;

    if-nez v0, :cond_0

    .line 1143
    new-instance v0, Lcom/android/camera/ui/SpecialCameraPopup$9;

    invoke-direct {v0, p0}, Lcom/android/camera/ui/SpecialCameraPopup$9;-><init>(Lcom/android/camera/ui/SpecialCameraPopup;)V

    iput-object v0, p0, Lcom/android/camera/ui/SpecialCameraPopup;->mHideAnimationListener:Landroid/animation/Animator$AnimatorListener;

    .line 1155
    :cond_0
    iget-object v0, p0, Lcom/android/camera/ui/SpecialCameraPopup;->mPopup:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const/4 v1, 0x0

    .line 1156
    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const v1, 0x3e99999a    # 0.3f

    .line 1157
    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->scaleX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->scaleY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    iget v1, p0, Lcom/android/camera/ui/SpecialCameraPopup;->mTranslationX:F

    .line 1158
    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->translationX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    iget v1, p0, Lcom/android/camera/ui/SpecialCameraPopup;->mTranslationY:F

    .line 1159
    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->translationY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const-wide/16 v1, 0xc8

    .line 1160
    invoke-virtual {v0, v1, v2}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    iget-object v3, p0, Lcom/android/camera/ui/SpecialCameraPopup;->mHideAnimationListener:Landroid/animation/Animator$AnimatorListener;

    .line 1161
    invoke-virtual {v0, v3}, Landroid/view/ViewPropertyAnimator;->setListener(Landroid/animation/Animator$AnimatorListener;)Landroid/view/ViewPropertyAnimator;

    .line 1162
    invoke-virtual {p0}, Landroid/widget/ImageView;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    const/high16 v0, 0x3f800000    # 1.0f

    invoke-virtual {p0, v0}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    invoke-virtual {p0, v1, v2}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    const/4 v0, 0x0

    .line 1163
    invoke-virtual {p0, v0}, Landroid/view/ViewPropertyAnimator;->setListener(Landroid/animation/Animator$AnimatorListener;)Landroid/view/ViewPropertyAnimator;

    const/4 p0, 0x1

    return p0
.end method

.method private animateShowPopup()Z
    .locals 5

    .line 1168
    iget-boolean v0, p0, Lcom/android/camera/ui/SpecialCameraPopup;->mNeedsAnimationSetup:Z

    if-eqz v0, :cond_0

    .line 1169
    invoke-direct {p0}, Lcom/android/camera/ui/SpecialCameraPopup;->popupAnimationSetup()V

    .line 1171
    :cond_0
    iget-object v0, p0, Lcom/android/camera/ui/SpecialCameraPopup;->mShowAnimationListener:Landroid/animation/Animator$AnimatorListener;

    if-nez v0, :cond_1

    .line 1172
    new-instance v0, Lcom/android/camera/ui/SpecialCameraPopup$10;

    invoke-direct {v0, p0}, Lcom/android/camera/ui/SpecialCameraPopup$10;-><init>(Lcom/android/camera/ui/SpecialCameraPopup;)V

    iput-object v0, p0, Lcom/android/camera/ui/SpecialCameraPopup;->mShowAnimationListener:Landroid/animation/Animator$AnimatorListener;

    .line 1182
    :cond_1
    iget-object v0, p0, Lcom/android/camera/ui/SpecialCameraPopup;->mPopup:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const/high16 v1, 0x3f800000    # 1.0f

    .line 1183
    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 1184
    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->scaleX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->scaleY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const/4 v2, 0x0

    .line 1185
    invoke-virtual {v0, v2}, Landroid/view/ViewPropertyAnimator;->translationX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 1186
    invoke-virtual {v0, v2}, Landroid/view/ViewPropertyAnimator;->translationY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const-wide/16 v2, 0xc8

    .line 1187
    invoke-virtual {v0, v2, v3}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const/4 v4, 0x0

    .line 1188
    invoke-virtual {v0, v4}, Landroid/view/ViewPropertyAnimator;->setListener(Landroid/animation/Animator$AnimatorListener;)Landroid/view/ViewPropertyAnimator;

    .line 1189
    invoke-virtual {p0}, Landroid/widget/ImageView;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0, v2, v3}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    iget-object p0, p0, Lcom/android/camera/ui/SpecialCameraPopup;->mShowAnimationListener:Landroid/animation/Animator$AnimatorListener;

    .line 1190
    invoke-virtual {v0, p0}, Landroid/view/ViewPropertyAnimator;->setListener(Landroid/animation/Animator$AnimatorListener;)Landroid/view/ViewPropertyAnimator;

    const/4 p0, 0x1

    return p0
.end method

.method private hidePopup()V
    .locals 4

    .line 915
    iget-object v0, p0, Lcom/android/camera/ui/SpecialCameraPopup;->mParent:Landroid/view/ViewGroup;

    if-eqz v0, :cond_0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    :cond_0
    const/4 v0, 0x0

    .line 916
    iput-boolean v0, p0, Lcom/android/camera/ui/SpecialCameraPopup;->mShowingPopup:Z

    const/16 v1, 0x8

    .line 917
    invoke-virtual {p0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    const/4 v1, 0x1

    .line 918
    invoke-virtual {p0, v1}, Landroid/widget/ImageView;->setClickable(Z)V

    .line 919
    iget-object v2, p0, Lcom/android/camera/ui/SpecialCameraPopup;->mContext:Landroid/content/Context;

    check-cast v2, Lcom/android/camera/CameraActivity;

    invoke-virtual {v2}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object v2

    invoke-virtual {v2, v1}, Lcom/android/camera/CaptureUI;->enableGestures(Z)V

    .line 920
    invoke-virtual {p0}, Landroid/widget/ImageView;->getContext()Landroid/content/Context;

    move-result-object v2

    check-cast v2, Lcom/android/camera/CameraActivity;

    invoke-virtual {v2}, Lcom/android/camera/CameraActivity;->getSettingLayoutContainer()Landroid/widget/FrameLayout;

    move-result-object v2

    iput-object v2, p0, Lcom/android/camera/ui/SpecialCameraPopup;->mSettingsContainer:Landroid/widget/FrameLayout;

    move v2, v0

    .line 921
    :goto_0
    iget-object v3, p0, Lcom/android/camera/ui/SpecialCameraPopup;->mSettingsContainer:Landroid/widget/FrameLayout;

    invoke-virtual {v3}, Landroid/widget/FrameLayout;->getChildCount()I

    move-result v3

    if-ge v2, v3, :cond_2

    .line 922
    iget-object v3, p0, Lcom/android/camera/ui/SpecialCameraPopup;->mSettingsContainer:Landroid/widget/FrameLayout;

    invoke-virtual {v3, v2}, Landroid/widget/FrameLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    instance-of v3, v3, Lcom/android/camera/ui/RotateImageView;

    if-eqz v3, :cond_1

    .line 923
    iget-object v3, p0, Lcom/android/camera/ui/SpecialCameraPopup;->mSettingsContainer:Landroid/widget/FrameLayout;

    invoke-virtual {v3, v2}, Landroid/widget/FrameLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    invoke-virtual {v3, v0}, Landroid/view/View;->setVisibility(I)V

    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 926
    :cond_2
    iget-object v2, p0, Lcom/android/camera/ui/SpecialCameraPopup;->mContext:Landroid/content/Context;

    check-cast v2, Lcom/android/camera/CameraActivity;

    invoke-virtual {v2}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result v2

    const/16 v3, 0x1e

    if-ge v2, v3, :cond_3

    iget-object v2, p0, Lcom/android/camera/ui/SpecialCameraPopup;->mContext:Landroid/content/Context;

    check-cast v2, Lcom/android/camera/CameraActivity;

    invoke-virtual {v2}, Lcom/android/camera/CameraActivity;->getCameraUI()Lcom/android/camera/CameraUI;

    move-result-object v2

    invoke-virtual {v2, v1}, Lcom/android/camera/CameraUI;->setPreLineVisible(Z)V

    .line 927
    :cond_3
    iget-object v2, p0, Lcom/android/camera/ui/SpecialCameraPopup;->mContext:Landroid/content/Context;

    check-cast v2, Lcom/android/camera/CameraActivity;

    invoke-virtual {v2}, Lcom/android/camera/CameraActivity;->getPrivateLayoutContainer()Landroid/widget/FrameLayout;

    move-result-object v2

    invoke-virtual {v2, v0}, Landroid/widget/FrameLayout;->setVisibility(I)V

    .line 928
    iget-object v2, p0, Lcom/android/camera/ui/SpecialCameraPopup;->mContext:Landroid/content/Context;

    check-cast v2, Lcom/android/camera/CameraActivity;

    invoke-virtual {v2}, Lcom/android/camera/CameraActivity;->getSettingLayoutContainer()Landroid/widget/FrameLayout;

    move-result-object v2

    invoke-virtual {v2, v0}, Landroid/widget/FrameLayout;->setVisibility(I)V

    .line 929
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/SettingsManager;->isSupportZoomViewModule()Z

    move-result v0

    if-eqz v0, :cond_4

    .line 930
    iget-object v0, p0, Lcom/android/camera/ui/SpecialCameraPopup;->mContext:Landroid/content/Context;

    check-cast v0, Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object v0

    invoke-virtual {v0, v1}, Lcom/android/camera/CaptureUI;->setZoomLayoutVisibility(Z)V

    .line 932
    :cond_4
    iget-object v0, p0, Lcom/android/camera/ui/SpecialCameraPopup;->mPopup:Landroid/view/View;

    if-eqz v0, :cond_5

    invoke-direct {p0}, Lcom/android/camera/ui/SpecialCameraPopup;->animateHidePopup()Z

    move-result v0

    if-nez v0, :cond_5

    .line 933
    iget-object p0, p0, Lcom/android/camera/ui/SpecialCameraPopup;->mPopup:Landroid/view/View;

    const/4 v0, 0x4

    invoke-virtual {p0, v0}, Landroid/view/View;->setVisibility(I)V

    :cond_5
    return-void
.end method

.method private initModeInformation()V
    .locals 8

    .line 1212
    iget-object v0, p0, Lcom/android/camera/ui/SpecialCameraPopup;->mContext:Landroid/content/Context;

    check-cast v0, Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->isSecureCamera()Z

    const-string v0, "com.hmct.semantic.analysis"

    const-string v1, "com.hmct.semantic.analysis.crop.CropImageActivity"

    .line 1213
    invoke-static {v0, v1}, Lcom/android/camera/SettingsManager;->isApkExit(Ljava/lang/String;Ljava/lang/String;)Z

    const/4 v0, 0x0

    move v1, v0

    :goto_0
    const/16 v2, 0x33

    if-ge v1, v2, :cond_a

    .line 1215
    sget-object v2, Lcom/android/camera/ui/SpecialCameraPopup;->ALL_MODULE_INFO:Ljava/util/HashMap;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/camera/ui/SpecialCameraPopup$ModuleInfo;

    .line 1216
    invoke-static {v2}, Ljava/util/Objects;->isNull(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    goto/16 :goto_1

    .line 1219
    :cond_0
    invoke-virtual {v2}, Lcom/android/camera/ui/SpecialCameraPopup$ModuleInfo;->getModuleId()I

    move-result v3

    const/16 v4, 0x20

    if-ne v3, v4, :cond_1

    .line 1226
    iget-object v4, p0, Lcom/android/camera/ui/SpecialCameraPopup;->mContext:Landroid/content/Context;

    check-cast v4, Lcom/android/camera/CameraActivity;

    .line 1227
    invoke-virtual {v4}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    const v5, 0x7f050081

    invoke-virtual {v4, v5}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v4

    if-nez v4, :cond_1

    goto/16 :goto_1

    :cond_1
    const/16 v4, 0x26

    const v5, 0x7f050070

    if-ne v3, v4, :cond_2

    .line 1231
    iget-object v4, p0, Lcom/android/camera/ui/SpecialCameraPopup;->mContext:Landroid/content/Context;

    check-cast v4, Lcom/android/camera/CameraActivity;

    .line 1232
    invoke-virtual {v4}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    invoke-virtual {v4, v5}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v4

    if-nez v4, :cond_2

    goto/16 :goto_1

    :cond_2
    const/16 v4, 0x25

    if-ne v3, v4, :cond_3

    .line 1235
    iget-object v4, p0, Lcom/android/camera/ui/SpecialCameraPopup;->mContext:Landroid/content/Context;

    .line 1236
    invoke-virtual {v4}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    const v6, 0x7f050018

    invoke-virtual {v4, v6}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v4

    if-nez v4, :cond_3

    goto/16 :goto_1

    :cond_3
    const/16 v4, 0x9

    if-ne v3, v4, :cond_4

    goto/16 :goto_1

    :cond_4
    const/4 v4, 0x2

    if-ne v3, v4, :cond_5

    .line 1245
    invoke-static {}, Lcom/android/camera/util/CameraUtil;->isOverseaProduct()Z

    move-result v4

    if-nez v4, :cond_5

    goto/16 :goto_1

    :cond_5
    const/16 v4, 0x8

    if-ne v3, v4, :cond_6

    .line 1249
    iget-object v4, p0, Lcom/android/camera/ui/SpecialCameraPopup;->mContext:Landroid/content/Context;

    .line 1250
    invoke-virtual {v4}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    const v6, 0x7f05004f

    invoke-virtual {v4, v6}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v4

    if-nez v4, :cond_6

    goto/16 :goto_1

    :cond_6
    const/16 v4, 0x14

    if-ne v3, v4, :cond_7

    .line 1253
    iget-object v4, p0, Lcom/android/camera/ui/SpecialCameraPopup;->mContext:Landroid/content/Context;

    check-cast v4, Lcom/android/camera/CameraActivity;

    .line 1254
    invoke-virtual {v4}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    invoke-virtual {v4, v5}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v4

    if-eqz v4, :cond_9

    iget v4, p0, Lcom/android/camera/ui/SpecialCameraPopup;->mCameraId:I

    const/4 v5, 0x1

    if-ne v4, v5, :cond_7

    goto :goto_1

    :cond_7
    const/16 v4, 0x13

    if-ne v3, v4, :cond_8

    .line 1257
    iget-object v3, p0, Lcom/android/camera/ui/SpecialCameraPopup;->mContext:Landroid/content/Context;

    .line 1258
    invoke-virtual {v3}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    const v4, 0x7f050017

    invoke-virtual {v3, v4}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v3

    if-nez v3, :cond_8

    goto :goto_1

    .line 1274
    :cond_8
    invoke-virtual {p0}, Landroid/widget/ImageView;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-static {v3}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v3

    const v4, 0x7f0c008c

    const/4 v5, 0x0

    invoke-virtual {v3, v4, v5}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v3

    .line 1275
    invoke-virtual {p0}, Landroid/widget/ImageView;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-virtual {v4}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    invoke-virtual {v4}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v4

    iget v4, v4, Landroid/content/res/Configuration;->fontScale:F

    const v4, 0x7f09017d

    .line 1282
    invoke-virtual {v3, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/ImageView;

    const v5, 0x7f090378

    .line 1283
    invoke-virtual {v3, v5}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v5

    check-cast v5, Landroid/widget/TextView;

    const v6, 0x7f090176

    .line 1284
    invoke-virtual {v3, v6}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v6

    check-cast v6, Landroid/widget/TextView;

    .line 1285
    invoke-virtual {v2}, Lcom/android/camera/ui/SpecialCameraPopup$ModuleInfo;->getModuleDetailsTitleStrId()I

    move-result v7

    invoke-virtual {v5, v7}, Landroid/widget/TextView;->setText(I)V

    .line 1286
    invoke-virtual {v2}, Lcom/android/camera/ui/SpecialCameraPopup$ModuleInfo;->getModuleDetailsMsgStrId()I

    move-result v5

    invoke-virtual {v6, v5}, Landroid/widget/TextView;->setText(I)V

    .line 1288
    invoke-virtual {v2}, Lcom/android/camera/ui/SpecialCameraPopup$ModuleInfo;->getModuleDetailsIconId()I

    move-result v2

    invoke-virtual {v4, v2}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 1289
    iget-object v2, p0, Lcom/android/camera/ui/SpecialCameraPopup;->Information_content:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    :cond_9
    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto/16 :goto_0

    .line 1292
    :cond_a
    iget-object v1, p0, Lcom/android/camera/ui/SpecialCameraPopup;->mContext:Landroid/content/Context;

    invoke-static {v1}, Lcom/android/camera/util/CameraUtil;->isHideNavigationBar(Landroid/content/Context;)Z

    move-result v1

    if-nez v1, :cond_b

    .line 1293
    iget-object v0, p0, Lcom/android/camera/ui/SpecialCameraPopup;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "dimen"

    const-string v2, "android"

    const-string v3, "navigation_bar_height"

    invoke-virtual {v0, v3, v1, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    .line 1294
    iget-object v1, p0, Lcom/android/camera/ui/SpecialCameraPopup;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v0

    .line 1296
    :cond_b
    iget-object v1, p0, Lcom/android/camera/ui/SpecialCameraPopup;->mModeInformationScroll:Landroidx/core/widget/NestedScrollView;

    invoke-virtual {v1}, Landroid/widget/FrameLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    check-cast v1, Landroid/widget/LinearLayout$LayoutParams;

    .line 1297
    iput v0, v1, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 1298
    iget-object p0, p0, Lcom/android/camera/ui/SpecialCameraPopup;->mModeInformationScroll:Landroidx/core/widget/NestedScrollView;

    invoke-virtual {p0, v1}, Landroid/widget/FrameLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method private static initModuleInfos()V
    .locals 12

    .line 161
    sget-object v0, Lcom/android/camera/ui/SpecialCameraPopup;->ALL_MODULE_INFO:Ljava/util/HashMap;

    const/4 v1, 0x2

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    new-instance v10, Lcom/android/camera/ui/SpecialCameraPopup$ModuleInfo;

    const/4 v3, 0x2

    const v4, 0x7f12012e

    const v5, 0x7f0802b6

    const v6, 0x7f0802b6

    const v7, 0x7f08047d

    const v8, 0x7f12012e

    const v9, 0x7f12012f

    move-object v2, v10

    invoke-direct/range {v2 .. v9}, Lcom/android/camera/ui/SpecialCameraPopup$ModuleInfo;-><init>(IIIIIII)V

    invoke-virtual {v0, v1, v10}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/16 v1, 0x8

    .line 171
    invoke-static {v1}, Lcom/android/camera/ModuleProxyFactory;->isSupportModuleProxy(I)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 172
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    new-instance v10, Lcom/android/camera/ui/SpecialCameraPopup$ModuleInfo;

    const/16 v3, 0x8

    const v4, 0x7f1208f4

    const v5, 0x7f0802e9

    const v6, 0x7f0802e9

    const v7, 0x7f080495

    const v8, 0x7f1208f4

    .line 180
    invoke-static {}, Lcom/android/camera/util/CameraUtil;->isMediaTekPlatform()Z

    move-result v2

    if-eqz v2, :cond_0

    const v2, 0x7f120902

    goto :goto_0

    :cond_0
    const v2, 0x7f120901

    :goto_0
    move v9, v2

    move-object v2, v10

    invoke-direct/range {v2 .. v9}, Lcom/android/camera/ui/SpecialCameraPopup$ModuleInfo;-><init>(IIIIIII)V

    .line 172
    invoke-virtual {v0, v1, v10}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_1
    const/16 v1, 0x9

    .line 183
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    new-instance v10, Lcom/android/camera/ui/SpecialCameraPopup$ModuleInfo;

    const/16 v3, 0x9

    const v4, 0x7f12025f

    const v5, 0x7f0802e2

    const v6, 0x7f0802e2

    const v7, 0x7f080476

    const v8, 0x7f12025f

    const v9, 0x7f120067

    move-object v2, v10

    invoke-direct/range {v2 .. v9}, Lcom/android/camera/ui/SpecialCameraPopup$ModuleInfo;-><init>(IIIIIII)V

    invoke-virtual {v0, v1, v10}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/16 v1, 0xb

    .line 193
    invoke-static {v1}, Lcom/android/camera/ModuleProxyFactory;->isSupportModuleProxy(I)Z

    move-result v2

    if-eqz v2, :cond_2

    .line 194
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    new-instance v10, Lcom/android/camera/ui/SpecialCameraPopup$ModuleInfo;

    const/16 v3, 0xb

    const v4, 0x7f1208ee

    const v5, 0x7f0802d1

    const v6, 0x7f0802d1

    const v7, 0x7f08048a

    const v8, 0x7f1208ee

    const v9, 0x7f1202b6

    move-object v2, v10

    invoke-direct/range {v2 .. v9}, Lcom/android/camera/ui/SpecialCameraPopup$ModuleInfo;-><init>(IIIIIII)V

    invoke-virtual {v0, v1, v10}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_2
    const/16 v1, 0x1f

    .line 215
    invoke-static {v1}, Lcom/android/camera/ModuleProxyFactory;->isSupportModuleProxy(I)Z

    move-result v2

    if-eqz v2, :cond_3

    .line 216
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    new-instance v10, Lcom/android/camera/ui/SpecialCameraPopup$ModuleInfo;

    const/16 v3, 0x1f

    const v4, 0x7f120264

    const v5, 0x7f0802f6

    const v6, 0x7f0802f6

    const v7, 0x7f080499

    const v8, 0x7f120264

    const v9, 0x7f120946

    move-object v2, v10

    invoke-direct/range {v2 .. v9}, Lcom/android/camera/ui/SpecialCameraPopup$ModuleInfo;-><init>(IIIIIII)V

    invoke-virtual {v0, v1, v10}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_3
    const/16 v1, 0x20

    .line 227
    invoke-static {v1}, Lcom/android/camera/ModuleProxyFactory;->isSupportModuleProxy(I)Z

    move-result v2

    if-eqz v2, :cond_4

    .line 228
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    new-instance v10, Lcom/android/camera/ui/SpecialCameraPopup$ModuleInfo;

    const/16 v3, 0x20

    const v4, 0x7f120263

    const v5, 0x7f0802bd

    const v6, 0x7f0802bd

    const v7, 0x7f080480

    const v8, 0x7f120263

    const v9, 0x7f1201f0

    move-object v2, v10

    invoke-direct/range {v2 .. v9}, Lcom/android/camera/ui/SpecialCameraPopup$ModuleInfo;-><init>(IIIIIII)V

    invoke-virtual {v0, v1, v10}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_4
    const/16 v1, 0x32

    .line 239
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    new-instance v10, Lcom/android/camera/ui/SpecialCameraPopup$ModuleInfo;

    const/16 v3, 0x32

    const v4, 0x7f1202da

    const v5, 0x7f0802d7

    const v6, 0x7f0802d7

    const v7, 0x7f0802d7

    const v8, 0x7f1202da

    const v9, 0x7f1202dc

    move-object v2, v10

    invoke-direct/range {v2 .. v9}, Lcom/android/camera/ui/SpecialCameraPopup$ModuleInfo;-><init>(IIIIIII)V

    invoke-virtual {v0, v1, v10}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/16 v1, 0x14

    .line 248
    invoke-static {v1}, Lcom/android/camera/ModuleProxyFactory;->isSupportModuleProxy(I)Z

    move-result v2

    if-eqz v2, :cond_5

    .line 249
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    new-instance v10, Lcom/android/camera/ui/SpecialCameraPopup$ModuleInfo;

    const/16 v3, 0x14

    const v4, 0x7f1208f7

    const v5, 0x7f0802a3

    const v6, 0x7f0802a3

    const v7, 0x7f080475

    const v8, 0x7f1208f7

    const v9, 0x7f120977

    move-object v2, v10

    invoke-direct/range {v2 .. v9}, Lcom/android/camera/ui/SpecialCameraPopup$ModuleInfo;-><init>(IIIIIII)V

    invoke-virtual {v0, v1, v10}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_5
    const/16 v1, 0x26

    .line 260
    invoke-static {v1}, Lcom/android/camera/ModuleProxyFactory;->isSupportModuleProxy(I)Z

    move-result v2

    if-eqz v2, :cond_6

    .line 261
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    new-instance v10, Lcom/android/camera/ui/SpecialCameraPopup$ModuleInfo;

    const/16 v3, 0x26

    const v4, 0x7f1208f7

    const v5, 0x7f0802a3

    const v6, 0x7f0802a3

    const v7, 0x7f080475

    const v8, 0x7f1208f7

    const v9, 0x7f120977

    move-object v2, v10

    invoke-direct/range {v2 .. v9}, Lcom/android/camera/ui/SpecialCameraPopup$ModuleInfo;-><init>(IIIIIII)V

    invoke-virtual {v0, v1, v10}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_6
    const/16 v1, 0x13

    .line 272
    invoke-static {v1}, Lcom/android/camera/ModuleProxyFactory;->isSupportModuleProxy(I)Z

    move-result v2

    if-eqz v2, :cond_7

    .line 273
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    new-instance v10, Lcom/android/camera/ui/SpecialCameraPopup$ModuleInfo;

    const/16 v3, 0x13

    const v4, 0x7f1208e9

    const v5, 0x7f0802c9

    const v6, 0x7f0802c9

    const v7, 0x7f080487

    const v8, 0x7f1208e9

    const v9, 0x7f12021e

    move-object v2, v10

    invoke-direct/range {v2 .. v9}, Lcom/android/camera/ui/SpecialCameraPopup$ModuleInfo;-><init>(IIIIIII)V

    invoke-virtual {v0, v1, v10}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_7
    const/16 v1, 0x25

    .line 284
    invoke-static {v1}, Lcom/android/camera/ModuleProxyFactory;->isSupportModuleProxy(I)Z

    move-result v2

    if-eqz v2, :cond_8

    .line 285
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    new-instance v10, Lcom/android/camera/ui/SpecialCameraPopup$ModuleInfo;

    const/16 v3, 0x25

    const v4, 0x7f1208ea

    const v5, 0x7f0802cd

    const v6, 0x7f0802cd

    const v7, 0x7f080488

    const v8, 0x7f1208ea

    const v9, 0x7f12021f

    move-object v2, v10

    invoke-direct/range {v2 .. v9}, Lcom/android/camera/ui/SpecialCameraPopup$ModuleInfo;-><init>(IIIIIII)V

    invoke-virtual {v0, v1, v10}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_8
    const/16 v1, 0xe

    .line 297
    invoke-static {v1}, Lcom/android/camera/ModuleProxyFactory;->isSupportModuleProxy(I)Z

    move-result v2

    if-eqz v2, :cond_9

    .line 298
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    new-instance v10, Lcom/android/camera/ui/SpecialCameraPopup$ModuleInfo;

    const/16 v3, 0xe

    const v4, 0x7f1208e2

    const v5, 0x7f0802b8

    const v6, 0x7f0802b8

    const v7, 0x7f08047e

    const v8, 0x7f1208e2

    const v9, 0x7f1200b6

    move-object v2, v10

    invoke-direct/range {v2 .. v9}, Lcom/android/camera/ui/SpecialCameraPopup$ModuleInfo;-><init>(IIIIIII)V

    invoke-virtual {v0, v1, v10}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_9
    const/16 v1, 0xc

    .line 309
    invoke-static {v1}, Lcom/android/camera/ModuleProxyFactory;->isSupportModuleProxy(I)Z

    move-result v2

    const-string v3, "Identification"

    if-eqz v2, :cond_a

    const-string v2, "isSupportModuleProxy"

    .line 310
    invoke-static {v3, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 311
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    new-instance v2, Lcom/android/camera/ui/SpecialCameraPopup$ModuleInfo;

    const/16 v5, 0xc

    const v6, 0x7f1200c4

    const v7, 0x7f0802a9

    const v8, 0x7f0802a9

    const v9, 0x7f0802a9

    const v10, 0x7f1200c4

    const v11, 0x7f1200c6

    move-object v4, v2

    invoke-direct/range {v4 .. v11}, Lcom/android/camera/ui/SpecialCameraPopup$ModuleInfo;-><init>(IIIIIII)V

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_a
    const/16 v1, 0x15

    .line 322
    invoke-static {v1}, Lcom/android/camera/ModuleProxyFactory;->isSupportModuleProxy(I)Z

    move-result v2

    if-eqz v2, :cond_b

    const-string v2, "isSupportModuleProxy: MODULE_PROXY_PHOTO_DUALVIEW_CAPTURE"

    .line 323
    invoke-static {v3, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 324
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    new-instance v2, Lcom/android/camera/ui/SpecialCameraPopup$ModuleInfo;

    const/16 v5, 0x15

    const v6, 0x7f1208dd

    const v7, 0x7f0802af

    const v8, 0x7f0802af

    const v9, 0x7f0802af

    const v10, 0x7f1208dd

    const v11, 0x7f120186

    move-object v4, v2

    invoke-direct/range {v4 .. v11}, Lcom/android/camera/ui/SpecialCameraPopup$ModuleInfo;-><init>(IIIIIII)V

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_b
    const/16 v1, 0x23

    .line 334
    invoke-static {v1}, Lcom/android/camera/ModuleProxyFactory;->isSupportModuleProxy(I)Z

    move-result v2

    if-eqz v2, :cond_c

    const-string v2, "isSupportModuleProxy: MODULE_PROXY_VIDEO_DUAL"

    .line 335
    invoke-static {v3, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 336
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    new-instance v10, Lcom/android/camera/ui/SpecialCameraPopup$ModuleInfo;

    const/16 v3, 0x23

    const v4, 0x7f1208dd

    const v5, 0x7f0802b0

    const v6, 0x7f0802b0

    const v7, 0x7f0802b0

    const v8, 0x7f1208dd

    const v9, 0x7f120186

    move-object v2, v10

    invoke-direct/range {v2 .. v9}, Lcom/android/camera/ui/SpecialCameraPopup$ModuleInfo;-><init>(IIIIIII)V

    invoke-virtual {v0, v1, v10}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_c
    return-void
.end method

.method private initPopup()V
    .locals 5

    const-string v0, "CAM_SpecialCamera"

    const-string v1, "initPopup"

    .line 640
    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 641
    invoke-virtual {p0}, Landroid/widget/ImageView;->getContext()Landroid/content/Context;

    move-result-object v0

    check-cast v0, Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getRootView()Landroid/widget/FrameLayout;

    move-result-object v0

    const v1, 0x7f090321

    .line 642
    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    const/4 v2, 0x1

    if-nez v0, :cond_0

    .line 644
    invoke-virtual {p0}, Landroid/widget/ImageView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    .line 645
    invoke-virtual {p0}, Landroid/widget/ImageView;->getContext()Landroid/content/Context;

    move-result-object v3

    check-cast v3, Lcom/android/camera/CameraActivity;

    invoke-virtual {v3}, Lcom/android/camera/CameraActivity;->getRootView()Landroid/widget/FrameLayout;

    move-result-object v3

    const v4, 0x7f0c00e5

    .line 644
    invoke-virtual {v0, v4, v3, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    iput-object v0, p0, Lcom/android/camera/ui/SpecialCameraPopup;->mParent:Landroid/view/ViewGroup;

    .line 646
    :cond_0
    iget-object v0, p0, Lcom/android/camera/ui/SpecialCameraPopup;->mParent:Landroid/view/ViewGroup;

    const v3, 0x7f090326

    invoke-virtual {v0, v3}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/android/camera/ui/SpecialCameraPopup;->mCloseView:Landroid/widget/ImageView;

    .line 647
    iget-object v0, p0, Lcom/android/camera/ui/SpecialCameraPopup;->mParent:Landroid/view/ViewGroup;

    const v3, 0x7f090328

    invoke-virtual {v0, v3}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/android/camera/ui/SpecialCameraPopup;->mSpecialModeTitle:Landroid/widget/TextView;

    .line 648
    iget-object v0, p0, Lcom/android/camera/ui/SpecialCameraPopup;->mParent:Landroid/view/ViewGroup;

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    .line 649
    iget-object v1, p0, Lcom/android/camera/ui/SpecialCameraPopup;->mParent:Landroid/view/ViewGroup;

    const v3, 0x7f090327

    invoke-virtual {v1, v3}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ImageView;

    iput-object v1, p0, Lcom/android/camera/ui/SpecialCameraPopup;->mModeInformation:Landroid/widget/ImageView;

    .line 650
    iget-object v1, p0, Lcom/android/camera/ui/SpecialCameraPopup;->mParent:Landroid/view/ViewGroup;

    const v3, 0x7f09031e

    invoke-virtual {v1, v3}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/GridLayout;

    iput-object v1, p0, Lcom/android/camera/ui/SpecialCameraPopup;->content:Landroid/widget/GridLayout;

    .line 651
    iget-object v1, p0, Lcom/android/camera/ui/SpecialCameraPopup;->mParent:Landroid/view/ViewGroup;

    const v3, 0x7f090324

    invoke-virtual {v1, v3}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/RelativeLayout;

    iput-object v1, p0, Lcom/android/camera/ui/SpecialCameraPopup;->special_top:Landroid/widget/RelativeLayout;

    .line 652
    iget-object v1, p0, Lcom/android/camera/ui/SpecialCameraPopup;->mParent:Landroid/view/ViewGroup;

    const v3, 0x7f090325

    invoke-virtual {v1, v3}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/LinearLayout;

    iput-object v1, p0, Lcom/android/camera/ui/SpecialCameraPopup;->special_top_blocker:Landroid/widget/LinearLayout;

    .line 653
    iget-object v1, p0, Lcom/android/camera/ui/SpecialCameraPopup;->mParent:Landroid/view/ViewGroup;

    const v3, 0x7f0902dc

    invoke-virtual {v1, v3}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroidx/core/widget/NestedScrollView;

    iput-object v1, p0, Lcom/android/camera/ui/SpecialCameraPopup;->mModeInformationScroll:Landroidx/core/widget/NestedScrollView;

    .line 654
    iget-object v1, p0, Lcom/android/camera/ui/SpecialCameraPopup;->mParent:Landroid/view/ViewGroup;

    const v3, 0x7f09034b

    invoke-virtual {v1, v3}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroidx/core/widget/NestedScrollView;

    iput-object v1, p0, Lcom/android/camera/ui/SpecialCameraPopup;->mModetabScroll:Landroidx/core/widget/NestedScrollView;

    .line 655
    iget-object v1, p0, Lcom/android/camera/ui/SpecialCameraPopup;->mParent:Landroid/view/ViewGroup;

    const v3, 0x7f090192

    invoke-virtual {v1, v3}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/LinearLayout;

    iput-object v1, p0, Lcom/android/camera/ui/SpecialCameraPopup;->Information_content:Landroid/widget/LinearLayout;

    .line 656
    iget-object v1, p0, Lcom/android/camera/ui/SpecialCameraPopup;->mParent:Landroid/view/ViewGroup;

    const v3, 0x7f090193

    invoke-virtual {v1, v3}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, p0, Lcom/android/camera/ui/SpecialCameraPopup;->mInformationTitle:Landroid/widget/TextView;

    .line 658
    iget-object v1, p0, Lcom/android/camera/ui/SpecialCameraPopup;->mParent:Landroid/view/ViewGroup;

    const v3, 0x7f090004

    invoke-virtual {v1, v3}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lcom/android/camera/ui/tabedit/CameraTabEditView;

    iput-object v1, p0, Lcom/android/camera/ui/SpecialCameraPopup;->mCameraTabEditView:Lcom/android/camera/ui/tabedit/CameraTabEditView;

    .line 659
    iget-object v1, p0, Lcom/android/camera/ui/SpecialCameraPopup;->mParent:Landroid/view/ViewGroup;

    const v3, 0x7f09034a

    invoke-virtual {v1, v3}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/LinearLayout;

    iput-object v1, p0, Lcom/android/camera/ui/SpecialCameraPopup;->mTabEditLayout:Landroid/widget/LinearLayout;

    .line 660
    iget-object v1, p0, Lcom/android/camera/ui/SpecialCameraPopup;->mParent:Landroid/view/ViewGroup;

    const v3, 0x7f0902dd

    invoke-virtual {v1, v3}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/LinearLayout;

    iput-object v1, p0, Lcom/android/camera/ui/SpecialCameraPopup;->mScrollinformationLayout:Landroid/widget/LinearLayout;

    .line 661
    iget-object v1, p0, Lcom/android/camera/ui/SpecialCameraPopup;->mParent:Landroid/view/ViewGroup;

    const v3, 0x7f09009f

    invoke-virtual {v1, v3}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, p0, Lcom/android/camera/ui/SpecialCameraPopup;->mTabEditCancel:Landroid/widget/TextView;

    .line 662
    iget-object v1, p0, Lcom/android/camera/ui/SpecialCameraPopup;->mParent:Landroid/view/ViewGroup;

    const v3, 0x7f0900a0

    invoke-virtual {v1, v3}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, p0, Lcom/android/camera/ui/SpecialCameraPopup;->mTabEditOk:Landroid/widget/TextView;

    .line 663
    iget-object v1, p0, Lcom/android/camera/ui/SpecialCameraPopup;->mParent:Landroid/view/ViewGroup;

    const v3, 0x7f0900a2

    invoke-virtual {v1, v3}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, p0, Lcom/android/camera/ui/SpecialCameraPopup;->mTabEditTitle:Landroid/widget/TextView;

    .line 664
    iget-object v1, p0, Lcom/android/camera/ui/SpecialCameraPopup;->mParent:Landroid/view/ViewGroup;

    const v3, 0x7f0900a1

    invoke-virtual {v1, v3}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, p0, Lcom/android/camera/ui/SpecialCameraPopup;->mTabEditTip:Landroid/widget/TextView;

    .line 665
    iget-object v1, p0, Lcom/android/camera/ui/SpecialCameraPopup;->mParent:Landroid/view/ViewGroup;

    const v3, 0x7f090348

    invoke-virtual {v1, v3}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ImageView;

    iput-object v1, p0, Lcom/android/camera/ui/SpecialCameraPopup;->mTabEdit:Landroid/widget/ImageView;

    .line 666
    iget-object v1, p0, Lcom/android/camera/ui/SpecialCameraPopup;->mContext:Landroid/content/Context;

    check-cast v1, Lcom/android/camera/CameraActivity;

    invoke-virtual {v1}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxy()Lcom/android/camera/IModuleProxy;

    move-result-object v1

    invoke-interface {v1}, Lcom/android/camera/IModuleProxy;->getCameraID()I

    move-result v1

    iput v1, p0, Lcom/android/camera/ui/SpecialCameraPopup;->mCameraId:I

    .line 667
    iget-object v1, p0, Lcom/android/camera/ui/SpecialCameraPopup;->mContext:Landroid/content/Context;

    check-cast v1, Lcom/android/camera/CameraActivity;

    invoke-virtual {v1}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result v1

    iput v1, p0, Lcom/android/camera/ui/SpecialCameraPopup;->mCurrentModuleId:I

    .line 669
    iget-object v1, p0, Lcom/android/camera/ui/SpecialCameraPopup;->mContext:Landroid/content/Context;

    check-cast v1, Lcom/android/camera/CameraActivity;

    invoke-virtual {v1}, Lcom/android/camera/CameraActivity;->isSecureCamera()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 670
    iget-object v1, p0, Lcom/android/camera/ui/SpecialCameraPopup;->mTabEdit:Landroid/widget/ImageView;

    const/16 v3, 0x8

    invoke-virtual {v1, v3}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 672
    :cond_1
    iget-object v1, p0, Lcom/android/camera/ui/SpecialCameraPopup;->mTabEdit:Landroid/widget/ImageView;

    new-instance v3, Lcom/android/camera/ui/SpecialCameraPopup$1;

    invoke-direct {v3, p0}, Lcom/android/camera/ui/SpecialCameraPopup$1;-><init>(Lcom/android/camera/ui/SpecialCameraPopup;)V

    invoke-virtual {v1, v3}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 680
    iget-object v1, p0, Lcom/android/camera/ui/SpecialCameraPopup;->mTabEditCancel:Landroid/widget/TextView;

    new-instance v3, Lcom/android/camera/ui/SpecialCameraPopup$2;

    invoke-direct {v3, p0}, Lcom/android/camera/ui/SpecialCameraPopup$2;-><init>(Lcom/android/camera/ui/SpecialCameraPopup;)V

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 689
    iget-object v1, p0, Lcom/android/camera/ui/SpecialCameraPopup;->mTabEditOk:Landroid/widget/TextView;

    new-instance v3, Lcom/android/camera/ui/SpecialCameraPopup$3;

    invoke-direct {v3, p0}, Lcom/android/camera/ui/SpecialCameraPopup$3;-><init>(Lcom/android/camera/ui/SpecialCameraPopup;)V

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 703
    iget-object v1, p0, Lcom/android/camera/ui/SpecialCameraPopup;->mModeInformation:Landroid/widget/ImageView;

    new-instance v3, Lcom/android/camera/ui/SpecialCameraPopup$4;

    invoke-direct {v3, p0}, Lcom/android/camera/ui/SpecialCameraPopup$4;-><init>(Lcom/android/camera/ui/SpecialCameraPopup;)V

    invoke-virtual {v1, v3}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 709
    iget-object v1, p0, Lcom/android/camera/ui/SpecialCameraPopup;->mCloseView:Landroid/widget/ImageView;

    new-instance v3, Lcom/android/camera/ui/SpecialCameraPopup$5;

    invoke-direct {v3, p0}, Lcom/android/camera/ui/SpecialCameraPopup$5;-><init>(Lcom/android/camera/ui/SpecialCameraPopup;)V

    invoke-virtual {v1, v3}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 720
    iput-object v0, p0, Lcom/android/camera/ui/SpecialCameraPopup;->mPopup:Landroid/view/View;

    .line 721
    iget-object v1, p0, Lcom/android/camera/ui/SpecialCameraPopup;->content:Landroid/widget/GridLayout;

    iput-object v1, p0, Lcom/android/camera/ui/SpecialCameraPopup;->mContent:Landroid/view/View;

    const/4 v1, 0x4

    .line 722
    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 723
    iput-boolean v2, p0, Lcom/android/camera/ui/SpecialCameraPopup;->mNeedsAnimationSetup:Z

    .line 724
    invoke-virtual {p0}, Lcom/android/camera/ui/SpecialCameraPopup;->addModeIcon()V

    return-void
.end method

.method private layoutPopup()V
    .locals 10

    .line 1088
    invoke-virtual {p0}, Landroid/widget/ImageView;->getContext()Landroid/content/Context;

    move-result-object v0

    check-cast v0, Landroid/app/Activity;

    invoke-static {v0}, Lcom/android/camera/util/CameraUtil;->getDisplayRotation(Landroid/app/Activity;)I

    move-result v0

    .line 1089
    invoke-virtual {p0}, Landroid/widget/ImageView;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f070460

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v1

    .line 1090
    invoke-virtual {p0}, Landroid/widget/ImageView;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f07045c

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v2

    .line 1091
    invoke-virtual {p0}, Landroid/widget/ImageView;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    const v4, 0x7f07018e

    invoke-virtual {v3, v4}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    .line 1092
    invoke-virtual {p0}, Landroid/widget/ImageView;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v3

    .line 1093
    iget v4, v3, Landroid/util/DisplayMetrics;->widthPixels:I

    .line 1094
    iget v3, v3, Landroid/util/DisplayMetrics;->heightPixels:I

    .line 1095
    iget-object v5, p0, Lcom/android/camera/ui/SpecialCameraPopup;->mContent:Landroid/view/View;

    invoke-virtual {v5}, Landroid/view/View;->getMeasuredWidth()I

    move-result v5

    .line 1096
    iget-object v6, p0, Lcom/android/camera/ui/SpecialCameraPopup;->mContent:Landroid/view/View;

    invoke-virtual {v6}, Landroid/view/View;->getMeasuredHeight()I

    move-result v6

    .line 1097
    iget v7, p0, Lcom/android/camera/ui/SpecialCameraPopup;->mCurrentDisplayOrientation:I

    const/16 v8, 0x5a

    if-ne v7, v8, :cond_0

    sub-int v7, v4, v5

    .line 1098
    div-int/lit8 v7, v7, 0x19

    mul-int/lit8 v7, v7, 0xa

    iput v7, p0, Lcom/android/camera/ui/SpecialCameraPopup;->marginLeft:I

    goto :goto_0

    :cond_0
    const/16 v9, 0x10e

    if-ne v7, v9, :cond_1

    sub-int v7, v4, v5

    .line 1100
    div-int/lit8 v7, v7, 0x3

    iput v7, p0, Lcom/android/camera/ui/SpecialCameraPopup;->marginLeft:I

    goto :goto_0

    .line 1102
    :cond_1
    invoke-virtual {p0}, Landroid/widget/ImageView;->getContext()Landroid/content/Context;

    move-result-object v7

    invoke-virtual {v7}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v7

    const v9, 0x7f07045a

    invoke-virtual {v7, v9}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v7

    iput v7, p0, Lcom/android/camera/ui/SpecialCameraPopup;->marginLeft:I

    .line 1104
    :goto_0
    invoke-virtual {p0}, Landroid/widget/ImageView;->getContext()Landroid/content/Context;

    move-result-object v7

    invoke-virtual {v7}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v7

    const v9, 0x7f07045b

    invoke-virtual {v7, v9}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    if-nez v0, :cond_2

    .line 1106
    iget-object v0, p0, Lcom/android/camera/ui/SpecialCameraPopup;->mContent:Landroid/view/View;

    const/16 v1, 0xa0

    const/16 v2, 0x1e

    sub-int/2addr v4, v2

    invoke-virtual {v0, v2, v1, v4, v3}, Landroid/view/View;->layout(IIII)V

    .line 1107
    div-int/lit8 v5, v5, 0x3

    int-to-float v0, v5

    iput v0, p0, Lcom/android/camera/ui/SpecialCameraPopup;->mTranslationX:F

    neg-int v0, v6

    .line 1108
    div-int/lit8 v0, v0, 0x2

    int-to-float v0, v0

    iput v0, p0, Lcom/android/camera/ui/SpecialCameraPopup;->mTranslationY:F

    goto :goto_1

    :cond_2
    if-ne v0, v8, :cond_3

    .line 1110
    div-int/lit8 v0, v5, 0x3

    int-to-float v0, v0

    iput v0, p0, Lcom/android/camera/ui/SpecialCameraPopup;->mTranslationX:F

    neg-int v0, v6

    .line 1111
    div-int/lit8 v0, v0, 0x3

    int-to-float v0, v0

    iput v0, p0, Lcom/android/camera/ui/SpecialCameraPopup;->mTranslationY:F

    .line 1112
    iget-object v0, p0, Lcom/android/camera/ui/SpecialCameraPopup;->mContent:Landroid/view/View;

    invoke-virtual {p0}, Landroid/widget/ImageView;->getRight()I

    move-result v1

    invoke-virtual {p0}, Landroid/widget/ImageView;->getTop()I

    move-result v2

    invoke-virtual {p0}, Landroid/widget/ImageView;->getRight()I

    move-result v3

    add-int/2addr v3, v5

    invoke-virtual {p0}, Landroid/widget/ImageView;->getTop()I

    move-result p0

    add-int/2addr p0, v6

    invoke-virtual {v0, v1, v2, v3, p0}, Landroid/view/View;->layout(IIII)V

    goto :goto_1

    :cond_3
    const/16 v7, 0xb4

    if-ne v0, v7, :cond_4

    neg-int v0, v5

    .line 1114
    div-int/lit8 v0, v0, 0x3

    int-to-float v0, v0

    iput v0, p0, Lcom/android/camera/ui/SpecialCameraPopup;->mTranslationX:F

    neg-int v0, v6

    .line 1115
    div-int/lit8 v0, v0, 0x3

    int-to-float v0, v0

    iput v0, p0, Lcom/android/camera/ui/SpecialCameraPopup;->mTranslationY:F

    .line 1116
    iget-object p0, p0, Lcom/android/camera/ui/SpecialCameraPopup;->mContent:Landroid/view/View;

    const/4 v0, 0x0

    add-int/2addr v6, v2

    invoke-virtual {p0, v0, v2, v4, v6}, Landroid/view/View;->layout(IIII)V

    goto :goto_1

    :cond_4
    neg-int v0, v5

    .line 1118
    div-int/lit8 v0, v0, 0x3

    int-to-float v0, v0

    iput v0, p0, Lcom/android/camera/ui/SpecialCameraPopup;->mTranslationX:F

    .line 1119
    invoke-virtual {p0}, Landroid/widget/ImageView;->getHeight()I

    move-result v0

    sub-int/2addr v6, v0

    int-to-float v0, v6

    iput v0, p0, Lcom/android/camera/ui/SpecialCameraPopup;->mTranslationY:F

    .line 1120
    iget-object p0, p0, Lcom/android/camera/ui/SpecialCameraPopup;->mContent:Landroid/view/View;

    neg-int v0, v1

    add-int/2addr v5, v2

    invoke-virtual {p0, v2, v0, v5, v3}, Landroid/view/View;->layout(IIII)V

    :goto_1
    return-void
.end method

.method private popupAnimationSetup()V
    .locals 2

    .line 1133
    invoke-direct {p0}, Lcom/android/camera/ui/SpecialCameraPopup;->layoutPopup()V

    .line 1134
    iget-object v0, p0, Lcom/android/camera/ui/SpecialCameraPopup;->mPopup:Landroid/view/View;

    const v1, 0x3e99999a    # 0.3f

    invoke-virtual {v0, v1}, Landroid/view/View;->setScaleX(F)V

    .line 1135
    iget-object v0, p0, Lcom/android/camera/ui/SpecialCameraPopup;->mPopup:Landroid/view/View;

    invoke-virtual {v0, v1}, Landroid/view/View;->setScaleY(F)V

    .line 1136
    iget-object v0, p0, Lcom/android/camera/ui/SpecialCameraPopup;->mPopup:Landroid/view/View;

    iget v1, p0, Lcom/android/camera/ui/SpecialCameraPopup;->mTranslationX:F

    invoke-virtual {v0, v1}, Landroid/view/View;->setTranslationX(F)V

    .line 1137
    iget-object v0, p0, Lcom/android/camera/ui/SpecialCameraPopup;->mPopup:Landroid/view/View;

    iget v1, p0, Lcom/android/camera/ui/SpecialCameraPopup;->mTranslationY:F

    invoke-virtual {v0, v1}, Landroid/view/View;->setTranslationY(F)V

    const/4 v0, 0x0

    .line 1138
    iput-boolean v0, p0, Lcom/android/camera/ui/SpecialCameraPopup;->mNeedsAnimationSetup:Z

    return-void
.end method

.method private rotateIcons(Landroid/view/ViewGroup;)V
    .locals 5

    if-nez p1, :cond_0

    return-void

    .line 1200
    :cond_0
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    if-ge v2, v0, :cond_3

    .line 1202
    invoke-virtual {p1, v2}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    .line 1203
    instance-of v4, v3, Lcom/android/camera/ui/Rotatable;

    if-eqz v4, :cond_1

    .line 1204
    check-cast v3, Lcom/android/camera/ui/Rotatable;

    iget-object v4, p0, Lcom/android/camera/ui/SpecialCameraPopup;->mContext:Landroid/content/Context;

    check-cast v4, Lcom/android/camera/CameraActivity;

    iget v4, v4, Lcom/android/camera/CameraActivity;->mLastRawOrientation:I

    invoke-interface {v3, v4, v1}, Lcom/android/camera/ui/Rotatable;->setOrientation(IZ)V

    goto :goto_1

    .line 1205
    :cond_1
    instance-of v4, v3, Landroid/view/ViewGroup;

    if-eqz v4, :cond_2

    .line 1206
    check-cast v3, Landroid/view/ViewGroup;

    invoke-direct {p0, v3}, Lcom/android/camera/ui/SpecialCameraPopup;->rotateIcons(Landroid/view/ViewGroup;)V

    :cond_2
    :goto_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_3
    return-void
.end method

.method private showSwitcher()V
    .locals 4

    const/4 v0, 0x1

    .line 967
    iput-boolean v0, p0, Lcom/android/camera/ui/SpecialCameraPopup;->mShowingPopup:Z

    .line 968
    iput-boolean v0, p0, Lcom/android/camera/ui/SpecialCameraPopup;->inPopupAnimation:Z

    const/4 v0, 0x0

    .line 969
    invoke-virtual {p0, v0}, Landroid/widget/ImageView;->setClickable(Z)V

    .line 970
    iget-object v1, p0, Lcom/android/camera/ui/SpecialCameraPopup;->mPopup:Landroid/view/View;

    if-nez v1, :cond_0

    .line 972
    invoke-direct {p0}, Lcom/android/camera/ui/SpecialCameraPopup;->initPopup()V

    .line 975
    :cond_0
    invoke-direct {p0}, Lcom/android/camera/ui/SpecialCameraPopup;->layoutPopup()V

    .line 976
    iget-object v1, p0, Lcom/android/camera/ui/SpecialCameraPopup;->mPopup:Landroid/view/View;

    invoke-virtual {v1, v0}, Landroid/view/View;->setVisibility(I)V

    .line 977
    iget-object v1, p0, Lcom/android/camera/ui/SpecialCameraPopup;->mCloseView:Landroid/widget/ImageView;

    const/16 v2, 0x8

    invoke-virtual {v1, v2}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 978
    iget-object v1, p0, Lcom/android/camera/ui/SpecialCameraPopup;->mContext:Landroid/content/Context;

    check-cast v1, Lcom/android/camera/CameraActivity;

    invoke-virtual {v1}, Lcom/android/camera/CameraActivity;->getPrivateLayoutContainer()Landroid/widget/FrameLayout;

    move-result-object v1

    const/4 v3, 0x4

    invoke-virtual {v1, v3}, Landroid/widget/FrameLayout;->setVisibility(I)V

    .line 979
    iget-object v1, p0, Lcom/android/camera/ui/SpecialCameraPopup;->mContext:Landroid/content/Context;

    check-cast v1, Lcom/android/camera/CameraActivity;

    invoke-virtual {v1}, Lcom/android/camera/CameraActivity;->getCameraUI()Lcom/android/camera/CameraUI;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/android/camera/CameraUI;->setPreLineVisible(Z)V

    .line 980
    iget-object v1, p0, Lcom/android/camera/ui/SpecialCameraPopup;->mContext:Landroid/content/Context;

    check-cast v1, Lcom/android/camera/CameraActivity;

    invoke-virtual {v1}, Lcom/android/camera/CameraActivity;->getSettingLayoutContainer()Landroid/widget/FrameLayout;

    move-result-object v1

    invoke-virtual {v1, v2}, Landroid/widget/FrameLayout;->setVisibility(I)V

    .line 981
    iget-object v1, p0, Lcom/android/camera/ui/SpecialCameraPopup;->mContext:Landroid/content/Context;

    check-cast v1, Lcom/android/camera/CameraActivity;

    invoke-virtual {v1}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/android/camera/CaptureUI;->setFocusExpoViewVisible(Z)V

    .line 982
    iget-object v1, p0, Lcom/android/camera/ui/SpecialCameraPopup;->mContext:Landroid/content/Context;

    check-cast v1, Lcom/android/camera/CameraActivity;

    invoke-virtual {v1}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object v1

    iget-object v1, v1, Lcom/android/camera/CaptureUI;->mPieRenderer:Lcom/android/camera/ui/PieRenderer;

    invoke-virtual {v1, v0}, Lcom/android/camera/ui/OverlayRenderer;->setVisible(Z)V

    .line 983
    iget-object v1, p0, Lcom/android/camera/ui/SpecialCameraPopup;->mContext:Landroid/content/Context;

    check-cast v1, Lcom/android/camera/CameraActivity;

    invoke-virtual {v1}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/android/camera/CaptureUI;->enableGestures(Z)V

    .line 984
    iget-object v1, p0, Lcom/android/camera/ui/SpecialCameraPopup;->mContext:Landroid/content/Context;

    check-cast v1, Lcom/android/camera/CameraActivity;

    invoke-virtual {v1}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/android/camera/CaptureUI;->setZoomLayoutVisibility(Z)V

    .line 985
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v0

    const-string v1, "pref_camera2_quick_zoom_key"

    const-string v2, "off"

    invoke-virtual {v0, v1, v2}, Lcom/android/camera/SettingsManager;->setValue(Ljava/lang/String;Ljava/lang/String;)Z

    .line 986
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v0

    const-string v1, "pref_camera2_ruler_view_key"

    invoke-virtual {v0, v1, v2}, Lcom/android/camera/SettingsManager;->setValue(Ljava/lang/String;Ljava/lang/String;)Z

    .line 987
    invoke-direct {p0}, Lcom/android/camera/ui/SpecialCameraPopup;->animateShowPopup()Z

    .line 992
    iget-object v0, p0, Lcom/android/camera/ui/SpecialCameraPopup;->mParent:Landroid/view/ViewGroup;

    invoke-virtual {v0, p0}, Landroid/view/ViewGroup;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 993
    iget-object v0, p0, Lcom/android/camera/ui/SpecialCameraPopup;->mListener:Lcom/android/camera/ui/SpecialCameraPopup$SpecialCameraPopupListener;

    if-eqz v0, :cond_1

    .line 994
    iget-boolean p0, p0, Lcom/android/camera/ui/SpecialCameraPopup;->mShowingPopup:Z

    invoke-interface {v0, p0}, Lcom/android/camera/ui/SpecialCameraPopup$SpecialCameraPopupListener;->onshowSwitcher(Z)V

    :cond_1
    return-void
.end method


# virtual methods
.method public addModeIcon()V
    .locals 15

    const-string v0, "CAM_SpecialCamera"

    const-string v1, "addModeIcon"

    .line 728
    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 729
    iget-object v0, p0, Lcom/android/camera/ui/SpecialCameraPopup;->mContext:Landroid/content/Context;

    check-cast v0, Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->isSecureCamera()Z

    const-string v0, "com.hmct.semantic.analysis"

    const-string v1, "com.hmct.semantic.analysis.crop.CropImageActivity"

    .line 730
    invoke-static {v0, v1}, Lcom/android/camera/SettingsManager;->isApkExit(Ljava/lang/String;Ljava/lang/String;)Z

    .line 731
    iget-object v0, p0, Lcom/android/camera/ui/SpecialCameraPopup;->moreLines:Ljava/util/List;

    if-eqz v0, :cond_0

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 732
    :cond_0
    iget-object v0, p0, Lcom/android/camera/ui/SpecialCameraPopup;->mContext:Landroid/content/Context;

    check-cast v0, Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getAnimationManager()Lcom/android/camera/AnimationManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/AnimationManager;->getMoreLines()Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/android/camera/ui/SpecialCameraPopup;->moreLines:Ljava/util/List;

    .line 733
    iget-object v0, p0, Lcom/android/camera/ui/SpecialCameraPopup;->content:Landroid/widget/GridLayout;

    invoke-virtual {v0}, Landroid/widget/GridLayout;->removeAllViews()V

    const/4 v0, 0x0

    move v1, v0

    .line 734
    :goto_0
    iget-object v2, p0, Lcom/android/camera/ui/SpecialCameraPopup;->moreLines:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_f

    move v2, v0

    :goto_1
    const/16 v3, 0x33

    if-ge v2, v3, :cond_e

    .line 736
    sget-object v3, Lcom/android/camera/ui/SpecialCameraPopup;->ALL_MODULE_INFO:Ljava/util/HashMap;

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/camera/ui/SpecialCameraPopup$ModuleInfo;

    .line 737
    invoke-static {v3}, Ljava/util/Objects;->isNull(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1

    goto/16 :goto_2

    .line 740
    :cond_1
    invoke-virtual {p0}, Landroid/widget/ImageView;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-static {v4}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v4

    const v5, 0x7f0c00e4

    const/4 v6, 0x0

    invoke-virtual {v4, v5, v6}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v4

    const v5, 0x7f09031f

    .line 741
    invoke-virtual {v4, v5}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v5

    check-cast v5, Lcom/android/camera/ui/RotateImageView;

    const v6, 0x7f09031d

    .line 742
    invoke-virtual {v4, v6}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v6

    check-cast v6, Landroid/widget/FrameLayout;

    const v7, 0x7f090322

    .line 743
    invoke-virtual {v4, v7}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v7

    check-cast v7, Lcom/android/camera/ui/RotateImageView;

    .line 744
    invoke-virtual {v3}, Lcom/android/camera/ui/SpecialCameraPopup$ModuleInfo;->getModuleUncheckedIconId()I

    move-result v8

    invoke-virtual {v5, v8}, Landroidx/appcompat/widget/AppCompatImageView;->setImageResource(I)V

    if-eqz v7, :cond_2

    .line 746
    new-instance v8, Lcom/android/camera/drawable/HmctTextDrawable;

    iget-object v9, p0, Lcom/android/camera/ui/SpecialCameraPopup;->mContext:Landroid/content/Context;

    invoke-virtual {v9}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v10

    iget-object v9, p0, Lcom/android/camera/ui/SpecialCameraPopup;->mContext:Landroid/content/Context;

    .line 747
    invoke-virtual {v3}, Lcom/android/camera/ui/SpecialCameraPopup$ModuleInfo;->getModuleNameStrId()I

    move-result v11

    invoke-virtual {v9, v11}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v11

    iget-object v9, p0, Lcom/android/camera/ui/SpecialCameraPopup;->mContext:Landroid/content/Context;

    .line 748
    invoke-virtual {v9}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v9

    const v12, 0x7f0602f7

    invoke-virtual {v9, v12}, Landroid/content/res/Resources;->getColor(I)I

    move-result v12

    iget-object v9, p0, Lcom/android/camera/ui/SpecialCameraPopup;->mContext:Landroid/content/Context;

    .line 749
    invoke-virtual {v9}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v9

    const v13, 0x7f0602e6

    invoke-virtual {v9, v13}, Landroid/content/res/Resources;->getColor(I)I

    move-result v13

    iget-object v14, p0, Lcom/android/camera/ui/SpecialCameraPopup;->mContext:Landroid/content/Context;

    move-object v9, v8

    invoke-direct/range {v9 .. v14}, Lcom/android/camera/drawable/HmctTextDrawable;-><init>(Landroid/content/res/Resources;Ljava/lang/CharSequence;IILandroid/content/Context;)V

    .line 746
    invoke-virtual {v7, v8}, Landroidx/appcompat/widget/AppCompatImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 751
    :cond_2
    invoke-virtual {v3}, Lcom/android/camera/ui/SpecialCameraPopup$ModuleInfo;->getModuleId()I

    move-result v8

    .line 752
    iget-object v9, p0, Lcom/android/camera/ui/SpecialCameraPopup;->MODULE_IMAGEVIEW_SET:[Landroid/widget/ImageView;

    aput-object v5, v9, v2

    .line 753
    new-instance v9, Lcom/android/camera/ui/SpecialCameraPopup$6;

    invoke-direct {v9, p0, v8}, Lcom/android/camera/ui/SpecialCameraPopup$6;-><init>(Lcom/android/camera/ui/SpecialCameraPopup;I)V

    invoke-virtual {v5, v9}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 774
    new-instance v9, Lcom/android/camera/ui/SpecialCameraPopup$7;

    invoke-direct {v9, p0, v5, v7}, Lcom/android/camera/ui/SpecialCameraPopup$7;-><init>(Lcom/android/camera/ui/SpecialCameraPopup;Lcom/android/camera/ui/RotateImageView;Lcom/android/camera/ui/RotateImageView;)V

    invoke-virtual {v5, v9}, Landroid/widget/ImageView;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 807
    new-instance v9, Lcom/android/camera/ui/SpecialCameraPopup$8;

    invoke-direct {v9, p0, v5, v7, v6}, Lcom/android/camera/ui/SpecialCameraPopup$8;-><init>(Lcom/android/camera/ui/SpecialCameraPopup;Lcom/android/camera/ui/RotateImageView;Lcom/android/camera/ui/RotateImageView;Landroid/widget/FrameLayout;)V

    invoke-virtual {v6, v9}, Landroid/widget/FrameLayout;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 840
    iget v5, p0, Lcom/android/camera/ui/SpecialCameraPopup;->mCurrentModuleId:I

    if-ne v2, v5, :cond_3

    iget-object v5, p0, Lcom/android/camera/ui/SpecialCameraPopup;->MODULE_IMAGEVIEW_SET:[Landroid/widget/ImageView;

    aget-object v5, v5, v2

    if-eqz v5, :cond_3

    .line 841
    invoke-virtual {v3}, Lcom/android/camera/ui/SpecialCameraPopup$ModuleInfo;->getModuleCheckedIconId()I

    move-result v3

    invoke-virtual {v5, v3}, Landroid/widget/ImageView;->setImageResource(I)V

    :cond_3
    const/16 v3, 0x20

    if-ne v8, v3, :cond_4

    .line 849
    iget-object v3, p0, Lcom/android/camera/ui/SpecialCameraPopup;->mContext:Landroid/content/Context;

    check-cast v3, Lcom/android/camera/CameraActivity;

    .line 850
    invoke-virtual {v3}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    const v5, 0x7f050081

    invoke-virtual {v3, v5}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v3

    if-nez v3, :cond_4

    goto/16 :goto_2

    :cond_4
    const/16 v3, 0x26

    if-ne v8, v3, :cond_5

    .line 854
    iget-object v3, p0, Lcom/android/camera/ui/SpecialCameraPopup;->mContext:Landroid/content/Context;

    check-cast v3, Lcom/android/camera/CameraActivity;

    .line 855
    invoke-virtual {v3}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    const v5, 0x7f050070

    invoke-virtual {v3, v5}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v3

    if-nez v3, :cond_5

    goto/16 :goto_2

    :cond_5
    const/16 v3, 0x25

    if-ne v8, v3, :cond_6

    .line 858
    iget-object v3, p0, Lcom/android/camera/ui/SpecialCameraPopup;->mContext:Landroid/content/Context;

    .line 859
    invoke-virtual {v3}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    const v5, 0x7f050018

    invoke-virtual {v3, v5}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v3

    if-nez v3, :cond_6

    goto/16 :goto_2

    :cond_6
    const/4 v3, 0x2

    if-ne v8, v3, :cond_7

    .line 865
    invoke-static {}, Lcom/android/camera/util/CameraUtil;->isOverseaProduct()Z

    move-result v3

    if-nez v3, :cond_7

    goto :goto_2

    :cond_7
    const/16 v3, 0x8

    if-ne v8, v3, :cond_8

    .line 868
    iget-object v3, p0, Lcom/android/camera/ui/SpecialCameraPopup;->mContext:Landroid/content/Context;

    .line 869
    invoke-virtual {v3}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    const v5, 0x7f05004f

    invoke-virtual {v3, v5}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v3

    if-nez v3, :cond_8

    goto :goto_2

    :cond_8
    const/16 v3, 0x14

    if-ne v8, v3, :cond_9

    .line 872
    iget-object v3, p0, Lcom/android/camera/ui/SpecialCameraPopup;->mContext:Landroid/content/Context;

    check-cast v3, Lcom/android/camera/CameraActivity;

    .line 873
    invoke-virtual {v3}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    const v5, 0x7f05006f

    invoke-virtual {v3, v5}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v3

    if-eqz v3, :cond_d

    iget v3, p0, Lcom/android/camera/ui/SpecialCameraPopup;->mCameraId:I

    const/4 v5, 0x1

    if-ne v3, v5, :cond_9

    goto :goto_2

    :cond_9
    const/16 v3, 0x13

    if-ne v8, v3, :cond_a

    .line 876
    iget-object v3, p0, Lcom/android/camera/ui/SpecialCameraPopup;->mContext:Landroid/content/Context;

    .line 877
    invoke-virtual {v3}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    const v5, 0x7f050017

    invoke-virtual {v3, v5}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v3

    if-nez v3, :cond_a

    goto :goto_2

    .line 893
    :cond_a
    iget-object v3, p0, Lcom/android/camera/ui/SpecialCameraPopup;->moreLines:Ljava/util/List;

    invoke-interface {v3, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    if-eq v3, v8, :cond_b

    goto :goto_2

    .line 894
    :cond_b
    iget-object v3, p0, Lcom/android/camera/ui/SpecialCameraPopup;->moreLines:Ljava/util/List;

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {v3, v5}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_c

    goto :goto_2

    .line 895
    :cond_c
    iget-object v3, p0, Lcom/android/camera/ui/SpecialCameraPopup;->content:Landroid/widget/GridLayout;

    iget v5, p0, Lcom/android/camera/ui/SpecialCameraPopup;->mItemSize:I

    invoke-virtual {v3, v4, v5, v5}, Landroid/widget/GridLayout;->addView(Landroid/view/View;II)V

    :cond_d
    :goto_2
    add-int/lit8 v2, v2, 0x1

    goto/16 :goto_1

    .line 897
    :cond_e
    iget-object v2, p0, Lcom/android/camera/ui/SpecialCameraPopup;->mPopup:Landroid/view/View;

    iget-object v3, p0, Lcom/android/camera/ui/SpecialCameraPopup;->mParent:Landroid/view/ViewGroup;

    invoke-virtual {v3}, Landroid/view/ViewGroup;->getWidth()I

    move-result v3

    const/high16 v4, -0x80000000

    invoke-static {v3, v4}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v3

    iget-object v5, p0, Lcom/android/camera/ui/SpecialCameraPopup;->mParent:Landroid/view/ViewGroup;

    .line 898
    invoke-virtual {v5}, Landroid/view/ViewGroup;->getHeight()I

    move-result v5

    invoke-static {v5, v4}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v4

    .line 897
    invoke-virtual {v2, v3, v4}, Landroid/view/View;->measure(II)V

    .line 899
    iget-object v2, p0, Lcom/android/camera/ui/SpecialCameraPopup;->mParent:Landroid/view/ViewGroup;

    invoke-direct {p0, v2}, Lcom/android/camera/ui/SpecialCameraPopup;->rotateIcons(Landroid/view/ViewGroup;)V

    add-int/lit8 v1, v1, 0x1

    goto/16 :goto_0

    :cond_f
    return-void
.end method

.method public closeAllPopup()V
    .locals 4

    .line 1050
    invoke-virtual {p0}, Lcom/android/camera/ui/SpecialCameraPopup;->showsPopup()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 1051
    iget-boolean v0, p0, Lcom/android/camera/ui/SpecialCameraPopup;->mShowingModeInformation:Z

    if-eqz v0, :cond_0

    .line 1052
    invoke-virtual {p0}, Lcom/android/camera/ui/SpecialCameraPopup;->hideInformationList()V

    .line 1054
    :cond_0
    invoke-direct {p0}, Lcom/android/camera/ui/SpecialCameraPopup;->hidePopup()V

    .line 1055
    iget-object v0, p0, Lcom/android/camera/ui/SpecialCameraPopup;->mContext:Landroid/content/Context;

    check-cast v0, Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/android/camera/CaptureUI;->hideBottomWholeUI(Z)V

    .line 1056
    iget-object v0, p0, Lcom/android/camera/ui/SpecialCameraPopup;->mContext:Landroid/content/Context;

    check-cast v0, Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCameraUI()Lcom/android/camera/CameraUI;

    move-result-object v0

    const/4 v2, 0x1

    invoke-virtual {v0, v2}, Lcom/android/camera/CameraUI;->setTopBarVisible(Z)V

    .line 1058
    iget-object v0, p0, Lcom/android/camera/ui/SpecialCameraPopup;->mContext:Landroid/content/Context;

    check-cast v0, Lcom/android/camera/CameraActivity;

    invoke-virtual {v0, v2}, Lcom/android/camera/CameraActivity;->enableSwipe(Z)V

    .line 1059
    iget-object v0, p0, Lcom/android/camera/ui/SpecialCameraPopup;->mContext:Landroid/content/Context;

    check-cast v0, Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result v0

    const/16 v3, 0x20

    if-eq v3, v0, :cond_1

    .line 1060
    iget-object v0, p0, Lcom/android/camera/ui/SpecialCameraPopup;->mContext:Landroid/content/Context;

    check-cast v0, Lcom/android/camera/CameraActivity;

    invoke-virtual {v0, v2}, Lcom/android/camera/CameraActivity;->enableCameraSwitch(Z)V

    goto :goto_0

    .line 1062
    :cond_1
    iget-object v0, p0, Lcom/android/camera/ui/SpecialCameraPopup;->mContext:Landroid/content/Context;

    check-cast v0, Lcom/android/camera/CameraActivity;

    invoke-virtual {v0, v1}, Lcom/android/camera/CameraActivity;->setSwitcherImageVisible(Z)V

    .line 1064
    :goto_0
    iget-object v0, p0, Lcom/android/camera/ui/SpecialCameraPopup;->mContext:Landroid/content/Context;

    check-cast v0, Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object v0

    iget-object v0, v0, Lcom/android/camera/CaptureUI;->mPieRenderer:Lcom/android/camera/ui/PieRenderer;

    invoke-virtual {v0, v2}, Lcom/android/camera/ui/OverlayRenderer;->setVisible(Z)V

    .line 1065
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/SettingsManager;->isSupportZoom()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-virtual {p0}, Landroid/widget/ImageView;->getContext()Landroid/content/Context;

    move-result-object p0

    check-cast p0, Lcom/android/camera/CameraActivity;

    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/camera/CaptureUI;->isCountingDown()Z

    move-result p0

    if-nez p0, :cond_2

    .line 1067
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object p0

    const-string v0, "pref_camera2_quick_zoom_key"

    const-string v1, "on"

    invoke-virtual {p0, v0, v1}, Lcom/android/camera/SettingsManager;->setValue(Ljava/lang/String;Ljava/lang/String;)Z

    :cond_2
    return-void
.end method

.method public closePopup()V
    .locals 4

    .line 1028
    invoke-virtual {p0}, Lcom/android/camera/ui/SpecialCameraPopup;->showsPopup()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 1029
    iget-boolean v0, p0, Lcom/android/camera/ui/SpecialCameraPopup;->mShowingModeInformation:Z

    if-eqz v0, :cond_0

    .line 1030
    invoke-virtual {p0}, Lcom/android/camera/ui/SpecialCameraPopup;->hideInformationList()V

    goto :goto_1

    .line 1032
    :cond_0
    invoke-direct {p0}, Lcom/android/camera/ui/SpecialCameraPopup;->hidePopup()V

    .line 1033
    iget-object v0, p0, Lcom/android/camera/ui/SpecialCameraPopup;->mContext:Landroid/content/Context;

    check-cast v0, Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/android/camera/CaptureUI;->hideBottomWholeUI(Z)V

    .line 1034
    iget-object v0, p0, Lcom/android/camera/ui/SpecialCameraPopup;->mContext:Landroid/content/Context;

    check-cast v0, Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCameraUI()Lcom/android/camera/CameraUI;

    move-result-object v0

    const/4 v2, 0x1

    invoke-virtual {v0, v2}, Lcom/android/camera/CameraUI;->setTopBarVisible(Z)V

    .line 1036
    iget-object v0, p0, Lcom/android/camera/ui/SpecialCameraPopup;->mContext:Landroid/content/Context;

    check-cast v0, Lcom/android/camera/CameraActivity;

    invoke-virtual {v0, v2}, Lcom/android/camera/CameraActivity;->enableSwipe(Z)V

    .line 1037
    iget-object v0, p0, Lcom/android/camera/ui/SpecialCameraPopup;->mContext:Landroid/content/Context;

    check-cast v0, Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result v0

    const/16 v3, 0x20

    if-eq v3, v0, :cond_1

    .line 1038
    iget-object p0, p0, Lcom/android/camera/ui/SpecialCameraPopup;->mContext:Landroid/content/Context;

    check-cast p0, Lcom/android/camera/CameraActivity;

    invoke-virtual {p0, v2}, Lcom/android/camera/CameraActivity;->enableCameraSwitch(Z)V

    goto :goto_0

    .line 1040
    :cond_1
    iget-object p0, p0, Lcom/android/camera/ui/SpecialCameraPopup;->mContext:Landroid/content/Context;

    check-cast p0, Lcom/android/camera/CameraActivity;

    invoke-virtual {p0, v1}, Lcom/android/camera/CameraActivity;->setSwitcherImageVisible(Z)V

    .line 1043
    :goto_0
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/camera/SettingsManager;->isSupportZoom()Z

    move-result p0

    if-eqz p0, :cond_2

    .line 1044
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object p0

    const-string v0, "pref_camera2_quick_zoom_key"

    const-string v1, "on"

    invoke-virtual {p0, v0, v1}, Lcom/android/camera/SettingsManager;->setValue(Ljava/lang/String;Ljava/lang/String;)Z

    :cond_2
    :goto_1
    return-void
.end method

.method public getCameraTabEditView()Lcom/android/camera/ui/tabedit/CameraTabEditView;
    .locals 0

    .line 951
    iget-object p0, p0, Lcom/android/camera/ui/SpecialCameraPopup;->mCameraTabEditView:Lcom/android/camera/ui/tabedit/CameraTabEditView;

    return-object p0
.end method

.method public hideInformationList()V
    .locals 3

    const/4 v0, 0x0

    .line 1344
    iput-boolean v0, p0, Lcom/android/camera/ui/SpecialCameraPopup;->mShowingModeInformation:Z

    .line 1346
    iget-object v1, p0, Lcom/android/camera/ui/SpecialCameraPopup;->mInformationTitle:Landroid/widget/TextView;

    const/16 v2, 0x8

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 1347
    iget-object v1, p0, Lcom/android/camera/ui/SpecialCameraPopup;->mModeInformationScroll:Landroidx/core/widget/NestedScrollView;

    invoke-virtual {v1, v2}, Landroid/widget/FrameLayout;->setVisibility(I)V

    .line 1348
    iget-object v1, p0, Lcom/android/camera/ui/SpecialCameraPopup;->Information_content:Landroid/widget/LinearLayout;

    if-eqz v1, :cond_0

    .line 1349
    invoke-virtual {v1}, Landroid/view/ViewGroup;->removeAllViews()V

    .line 1351
    :cond_0
    iget-object v1, p0, Lcom/android/camera/ui/SpecialCameraPopup;->content:Landroid/widget/GridLayout;

    invoke-virtual {v1, v0}, Landroid/widget/GridLayout;->setVisibility(I)V

    .line 1352
    iget-object v1, p0, Lcom/android/camera/ui/SpecialCameraPopup;->mModeInformation:Landroid/widget/ImageView;

    invoke-virtual {v1, v2}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 1355
    iget-object v1, p0, Lcom/android/camera/ui/SpecialCameraPopup;->mContext:Landroid/content/Context;

    check-cast v1, Lcom/android/camera/CameraActivity;

    invoke-virtual {v1}, Lcom/android/camera/CameraActivity;->isSecureCamera()Z

    move-result v1

    if-nez v1, :cond_1

    .line 1356
    iget-object v1, p0, Lcom/android/camera/ui/SpecialCameraPopup;->mTabEdit:Landroid/widget/ImageView;

    invoke-virtual {v1, v2}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 1358
    :cond_1
    iget-object v1, p0, Lcom/android/camera/ui/SpecialCameraPopup;->mCloseView:Landroid/widget/ImageView;

    invoke-virtual {v1, v2}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 1359
    iget-object v1, p0, Lcom/android/camera/ui/SpecialCameraPopup;->special_top:Landroid/widget/RelativeLayout;

    invoke-virtual {v1, v0}, Landroid/widget/RelativeLayout;->setBackgroundColor(I)V

    .line 1360
    iget-object v1, p0, Lcom/android/camera/ui/SpecialCameraPopup;->special_top_blocker:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 1361
    iget-object v0, p0, Lcom/android/camera/ui/SpecialCameraPopup;->mScrollinformationLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 1362
    iget-object p0, p0, Lcom/android/camera/ui/SpecialCameraPopup;->mContext:Landroid/content/Context;

    check-cast p0, Lcom/android/camera/CameraActivity;

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/android/camera/CameraActivity;->setModeSwipeNavVisible(Z)V

    return-void
.end method

.method public hidePopupNew()V
    .locals 3

    .line 938
    iget-object v0, p0, Lcom/android/camera/ui/SpecialCameraPopup;->mContext:Landroid/content/Context;

    check-cast v0, Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/android/camera/CaptureUI;->enableGestures(Z)V

    .line 940
    iget-object v0, p0, Lcom/android/camera/ui/SpecialCameraPopup;->mContext:Landroid/content/Context;

    check-cast v0, Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result v0

    const/16 v2, 0x1e

    if-ge v0, v2, :cond_0

    .line 941
    iget-object v0, p0, Lcom/android/camera/ui/SpecialCameraPopup;->mContext:Landroid/content/Context;

    check-cast v0, Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCameraUI()Lcom/android/camera/CameraUI;

    move-result-object v0

    invoke-virtual {v0, v1}, Lcom/android/camera/CameraUI;->setPreLineVisible(Z)V

    .line 943
    :cond_0
    iget-object v0, p0, Lcom/android/camera/ui/SpecialCameraPopup;->mContext:Landroid/content/Context;

    check-cast v0, Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getPrivateLayoutContainer()Landroid/widget/FrameLayout;

    move-result-object v0

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Landroid/widget/FrameLayout;->setVisibility(I)V

    .line 945
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/SettingsManager;->isSupportZoomViewModule()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 946
    iget-object p0, p0, Lcom/android/camera/ui/SpecialCameraPopup;->mContext:Landroid/content/Context;

    check-cast p0, Lcom/android/camera/CameraActivity;

    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object p0

    invoke-virtual {p0, v1}, Lcom/android/camera/CaptureUI;->setZoomLayoutVisibility(Z)V

    :cond_1
    return-void
.end method

.method public hideTabEdit()V
    .locals 3

    const/4 v0, 0x0

    .line 1314
    iput-boolean v0, p0, Lcom/android/camera/ui/SpecialCameraPopup;->mShowingTabEdit:Z

    .line 1315
    iget-object v1, p0, Lcom/android/camera/ui/SpecialCameraPopup;->mCameraTabEditView:Lcom/android/camera/ui/tabedit/CameraTabEditView;

    invoke-virtual {v1, v0}, Lcom/android/camera/ui/tabedit/CameraTabEditView;->setCanEdit(Z)V

    .line 1316
    iget-object v1, p0, Lcom/android/camera/ui/SpecialCameraPopup;->mTabEditLayout:Landroid/widget/LinearLayout;

    const/16 v2, 0x8

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 1317
    iget-object v1, p0, Lcom/android/camera/ui/SpecialCameraPopup;->mCameraTabEditView:Lcom/android/camera/ui/tabedit/CameraTabEditView;

    invoke-virtual {v1, v2}, Landroid/view/View;->setVisibility(I)V

    .line 1318
    iget-object v1, p0, Lcom/android/camera/ui/SpecialCameraPopup;->mTabEditCancel:Landroid/widget/TextView;

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 1319
    iget-object v1, p0, Lcom/android/camera/ui/SpecialCameraPopup;->mTabEditOk:Landroid/widget/TextView;

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 1320
    iget-object v1, p0, Lcom/android/camera/ui/SpecialCameraPopup;->mTabEditTip:Landroid/widget/TextView;

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 1321
    iget-object v1, p0, Lcom/android/camera/ui/SpecialCameraPopup;->mTabEditTitle:Landroid/widget/TextView;

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 1322
    iget-object v1, p0, Lcom/android/camera/ui/SpecialCameraPopup;->mPopup:Landroid/view/View;

    if-eqz v1, :cond_0

    invoke-virtual {v1, v0}, Landroid/view/View;->setVisibility(I)V

    .line 1323
    :cond_0
    iget-object p0, p0, Lcom/android/camera/ui/SpecialCameraPopup;->mContext:Landroid/content/Context;

    check-cast p0, Lcom/android/camera/CameraActivity;

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/android/camera/CameraActivity;->setModeSwipeNavVisible(Z)V

    return-void
.end method

.method public init(Landroid/content/Context;)V
    .locals 2

    .line 524
    move-object v0, p1

    check-cast v0, Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getScreenWidth()I

    move-result v0

    iget v1, p0, Lcom/android/camera/ui/SpecialCameraPopup;->rowNum:I

    div-int/2addr v0, v1

    iput v0, p0, Lcom/android/camera/ui/SpecialCameraPopup;->mItemSize:I

    .line 527
    invoke-virtual {p0, p0}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 528
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f0803dd

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    iput-object v0, p0, Lcom/android/camera/ui/SpecialCameraPopup;->mIndicator:Landroid/graphics/drawable/Drawable;

    .line 529
    iput-object p1, p0, Lcom/android/camera/ui/SpecialCameraPopup;->mContext:Landroid/content/Context;

    .line 530
    sget p1, Lcom/android/camera/CaptureUI;->mDrawableBtnModeSpecialCamera:I

    invoke-virtual {p0, p1}, Landroidx/appcompat/widget/AppCompatImageView;->setImageResource(I)V

    .line 531
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object p1

    invoke-virtual {p1, p0}, Lcom/android/camera/SettingsManager;->registerListener(Lcom/android/camera/SettingsManager$Listener;)V

    return-void
.end method

.method public isInsidePopup(Landroid/view/MotionEvent;)Z
    .locals 0

    .line 908
    invoke-virtual {p0}, Lcom/android/camera/ui/SpecialCameraPopup;->showsPopup()Z

    move-result p0

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    const/4 p0, 0x1

    return p0
.end method

.method public onCameraSelected(I)V
    .locals 2

    .line 604
    iget-boolean v0, p0, Lcom/android/camera/ui/SpecialCameraPopup;->mShowingPopup:Z

    if-eqz v0, :cond_0

    .line 605
    invoke-direct {p0}, Lcom/android/camera/ui/SpecialCameraPopup;->hidePopup()V

    .line 608
    :cond_0
    iget v0, p0, Lcom/android/camera/ui/SpecialCameraPopup;->mCurrentModuleId:I

    if-eq p1, v0, :cond_1

    iget-object v0, p0, Lcom/android/camera/ui/SpecialCameraPopup;->mListener:Lcom/android/camera/ui/SpecialCameraPopup$SpecialCameraPopupListener;

    if-eqz v0, :cond_1

    const-string v0, "CameraModeSwitch"

    const/4 v1, 0x0

    .line 609
    invoke-static {v0, v1, v1}, Lcom/android/camera/util/UsageStatistics;->onEvent(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "MenuTap"

    .line 610
    invoke-static {v0}, Lcom/android/camera/util/UsageStatistics;->setPendingTransitionCause(Ljava/lang/String;)V

    .line 612
    invoke-virtual {p0, p1}, Lcom/android/camera/ui/SpecialCameraPopup;->setCurrentModuleChecked(I)V

    .line 613
    iget-object p0, p0, Lcom/android/camera/ui/SpecialCameraPopup;->mListener:Lcom/android/camera/ui/SpecialCameraPopup$SpecialCameraPopupListener;

    invoke-interface {p0, p1}, Lcom/android/camera/ui/SpecialCameraPopup$SpecialCameraPopupListener;->onSpecialCameraSelected(I)V

    :cond_1
    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 557
    iget-object p1, p0, Lcom/android/camera/ui/SpecialCameraPopup;->mContext:Landroid/content/Context;

    check-cast p1, Lcom/android/camera/CameraActivity;

    invoke-virtual {p1}, Lcom/android/camera/CameraActivity;->getCurrentModule()Lcom/android/camera/CaptureModule;

    move-result-object p1

    iget-boolean p1, p1, Lcom/android/camera/CaptureModule;->mTakingPicture:Z

    if-eqz p1, :cond_0

    return-void

    .line 558
    :cond_0
    iget-boolean p1, p0, Lcom/android/camera/ui/SpecialCameraPopup;->mShowingPopup:Z

    if-eqz p1, :cond_1

    .line 559
    invoke-direct {p0}, Lcom/android/camera/ui/SpecialCameraPopup;->hidePopup()V

    goto :goto_1

    .line 563
    :cond_1
    iget-object p1, p0, Lcom/android/camera/ui/SpecialCameraPopup;->mContext:Landroid/content/Context;

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const v0, 0x7f050074

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result p1

    const/4 v0, 0x1

    if-eqz p1, :cond_2

    .line 564
    iput-boolean v0, p0, Lcom/android/camera/ui/SpecialCameraPopup;->mShowingPopup:Z

    .line 565
    iget-object p1, p0, Lcom/android/camera/ui/SpecialCameraPopup;->mListener:Lcom/android/camera/ui/SpecialCameraPopup$SpecialCameraPopupListener;

    if-eqz p1, :cond_2

    invoke-interface {p1}, Lcom/android/camera/ui/SpecialCameraPopup$SpecialCameraPopupListener;->closeUvFilterAdapterSpec()V

    .line 567
    :cond_2
    iget-object p1, p0, Lcom/android/camera/ui/SpecialCameraPopup;->mContext:Landroid/content/Context;

    check-cast p1, Lcom/android/camera/CameraActivity;

    invoke-virtual {p1}, Lcom/android/camera/CameraActivity;->closeSettingPopupList()Z

    .line 568
    iget-object p1, p0, Lcom/android/camera/ui/SpecialCameraPopup;->mContext:Landroid/content/Context;

    check-cast p1, Lcom/android/camera/CameraActivity;

    invoke-virtual {p1}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object p1

    invoke-virtual {p1, v0}, Lcom/android/camera/CaptureUI;->hideBottomWholeUI(Z)V

    .line 569
    iget-object p1, p0, Lcom/android/camera/ui/SpecialCameraPopup;->mContext:Landroid/content/Context;

    check-cast p1, Lcom/android/camera/CameraActivity;

    invoke-virtual {p1}, Lcom/android/camera/CameraActivity;->getCameraUI()Lcom/android/camera/CameraUI;

    move-result-object p1

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Lcom/android/camera/CameraUI;->setTopBarVisible(Z)V

    .line 570
    iget-object p1, p0, Lcom/android/camera/ui/SpecialCameraPopup;->mContext:Landroid/content/Context;

    check-cast p1, Lcom/android/camera/CameraActivity;

    invoke-virtual {p1, v0}, Lcom/android/camera/CameraActivity;->enableSwipe(Z)V

    .line 571
    iget-object p1, p0, Lcom/android/camera/ui/SpecialCameraPopup;->mContext:Landroid/content/Context;

    check-cast p1, Lcom/android/camera/CameraActivity;

    invoke-virtual {p1, v0}, Lcom/android/camera/CameraActivity;->enableCameraSwitch(Z)V

    .line 572
    invoke-virtual {p0}, Landroid/widget/ImageView;->getContext()Landroid/content/Context;

    move-result-object p1

    check-cast p1, Lcom/android/camera/CameraActivity;

    invoke-virtual {p1}, Lcom/android/camera/CameraActivity;->getSettingLayoutContainer()Landroid/widget/FrameLayout;

    move-result-object p1

    iput-object p1, p0, Lcom/android/camera/ui/SpecialCameraPopup;->mSettingsContainer:Landroid/widget/FrameLayout;

    .line 573
    :goto_0
    iget-object p1, p0, Lcom/android/camera/ui/SpecialCameraPopup;->mSettingsContainer:Landroid/widget/FrameLayout;

    invoke-virtual {p1}, Landroid/widget/FrameLayout;->getChildCount()I

    move-result p1

    if-ge v0, p1, :cond_4

    .line 574
    iget-object p1, p0, Lcom/android/camera/ui/SpecialCameraPopup;->mSettingsContainer:Landroid/widget/FrameLayout;

    invoke-virtual {p1, v0}, Landroid/widget/FrameLayout;->getChildAt(I)Landroid/view/View;

    move-result-object p1

    instance-of p1, p1, Lcom/android/camera/ui/RotateImageView;

    if-eqz p1, :cond_3

    .line 575
    iget-object p1, p0, Lcom/android/camera/ui/SpecialCameraPopup;->mSettingsContainer:Landroid/widget/FrameLayout;

    invoke-virtual {p1, v0}, Landroid/widget/FrameLayout;->getChildAt(I)Landroid/view/View;

    move-result-object p1

    const/16 v1, 0x8

    invoke-virtual {p1, v1}, Landroid/view/View;->setVisibility(I)V

    :cond_3
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 578
    :cond_4
    invoke-direct {p0}, Lcom/android/camera/ui/SpecialCameraPopup;->showSwitcher()V

    :goto_1
    return-void
.end method

.method public onConfigurationChanged(Landroid/content/res/Configuration;)V
    .locals 1

    .line 956
    invoke-virtual {p0}, Lcom/android/camera/ui/SpecialCameraPopup;->showsPopup()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 957
    iget-object p1, p0, Lcom/android/camera/ui/SpecialCameraPopup;->mParent:Landroid/view/ViewGroup;

    iget-object v0, p0, Lcom/android/camera/ui/SpecialCameraPopup;->mPopup:Landroid/view/View;

    invoke-virtual {p1, v0}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    const/4 p1, 0x0

    .line 958
    iput-object p1, p0, Lcom/android/camera/ui/SpecialCameraPopup;->mPopup:Landroid/view/View;

    .line 960
    invoke-direct {p0}, Lcom/android/camera/ui/SpecialCameraPopup;->initPopup()V

    .line 962
    iget-object p0, p0, Lcom/android/camera/ui/SpecialCameraPopup;->mPopup:Landroid/view/View;

    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Landroid/view/View;->setVisibility(I)V

    :cond_0
    return-void
.end method

.method protected onDetachedFromWindow()V
    .locals 4

    .line 624
    invoke-super {p0}, Landroid/widget/ImageView;->onDetachedFromWindow()V

    .line 625
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/android/camera/SettingsManager;->unregisterListener(Lcom/android/camera/SettingsManager$Listener;)V

    .line 626
    iget-object v0, p0, Lcom/android/camera/ui/SpecialCameraPopup;->mContext:Landroid/content/Context;

    check-cast v0, Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result v0

    const/16 v1, 0x1e

    const/4 v2, 0x1

    if-ge v0, v1, :cond_0

    .line 627
    invoke-virtual {p0}, Landroid/widget/ImageView;->getContext()Landroid/content/Context;

    move-result-object v0

    check-cast v0, Lcom/android/camera/CameraActivity;

    iget-boolean v0, v0, Lcom/android/camera/CameraActivity;->mSwitchingMode:Z

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/android/camera/ui/SpecialCameraPopup;->mContext:Landroid/content/Context;

    check-cast v0, Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCameraUI()Lcom/android/camera/CameraUI;

    move-result-object v0

    invoke-virtual {v0, v2}, Lcom/android/camera/CameraUI;->setPreLineVisible(Z)V

    .line 628
    :cond_0
    iget-object v0, p0, Lcom/android/camera/ui/SpecialCameraPopup;->mContext:Landroid/content/Context;

    check-cast v0, Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getSettingLayoutContainer()Landroid/widget/FrameLayout;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setVisibility(I)V

    .line 629
    invoke-virtual {p0}, Landroid/widget/ImageView;->getContext()Landroid/content/Context;

    move-result-object v0

    check-cast v0, Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getPrivateLayoutContainer()Landroid/widget/FrameLayout;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setVisibility(I)V

    .line 630
    iget-object v0, p0, Lcom/android/camera/ui/SpecialCameraPopup;->mContext:Landroid/content/Context;

    check-cast v0, Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object v0

    iget-object v0, v0, Lcom/android/camera/CaptureUI;->mPieRenderer:Lcom/android/camera/ui/PieRenderer;

    invoke-virtual {v0, v2}, Lcom/android/camera/ui/OverlayRenderer;->setVisible(Z)V

    .line 631
    iget-object v0, p0, Lcom/android/camera/ui/SpecialCameraPopup;->mParent:Landroid/view/ViewGroup;

    if-eqz v0, :cond_1

    const/4 v3, 0x0

    .line 632
    invoke-virtual {v0, v3}, Landroid/view/ViewGroup;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 633
    iget-object v0, p0, Lcom/android/camera/ui/SpecialCameraPopup;->mPopup:Landroid/view/View;

    if-eqz v0, :cond_1

    iget-object v3, p0, Lcom/android/camera/ui/SpecialCameraPopup;->mParent:Landroid/view/ViewGroup;

    invoke-virtual {v3, v0}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    .line 635
    :cond_1
    iget-object v0, p0, Lcom/android/camera/ui/SpecialCameraPopup;->mContext:Landroid/content/Context;

    check-cast v0, Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object v0

    invoke-virtual {v0, v1}, Lcom/android/camera/CaptureUI;->hideBottomWholeUI(Z)V

    .line 636
    iget-object p0, p0, Lcom/android/camera/ui/SpecialCameraPopup;->mContext:Landroid/content/Context;

    check-cast p0, Lcom/android/camera/CameraActivity;

    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getCameraUI()Lcom/android/camera/CameraUI;

    move-result-object p0

    invoke-virtual {p0, v2}, Lcom/android/camera/CameraUI;->setTopBarVisible(Z)V

    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 0

    .line 619
    invoke-super {p0, p1}, Lcom/android/camera/ui/RotateImageView;->onDraw(Landroid/graphics/Canvas;)V

    return-void
.end method

.method public onLayout(ZIIII)V
    .locals 0

    .line 1126
    invoke-super/range {p0 .. p5}, Landroid/widget/ImageView;->onLayout(ZIIII)V

    .line 1127
    iget-object p1, p0, Lcom/android/camera/ui/SpecialCameraPopup;->mContent:Landroid/view/View;

    if-eqz p1, :cond_0

    .line 1128
    invoke-direct {p0}, Lcom/android/camera/ui/SpecialCameraPopup;->layoutPopup()V

    :cond_0
    return-void
.end method

.method public onSettingsChanged(Ljava/lang/String;)V
    .locals 0

    .line 0
    return-void
.end method

.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 0

    .line 1014
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getAction()I

    const/4 p0, 0x1

    return p0
.end method

.method public setCurrentModuleChecked(I)V
    .locals 4

    .line 535
    iget v0, p0, Lcom/android/camera/ui/SpecialCameraPopup;->mCurrentModuleId:I

    .line 536
    iput p1, p0, Lcom/android/camera/ui/SpecialCameraPopup;->mCurrentModuleId:I

    .line 537
    iget-object v1, p0, Lcom/android/camera/ui/SpecialCameraPopup;->MODULE_IMAGEVIEW_SET:[Landroid/widget/ImageView;

    aget-object v1, v1, p1

    if-eqz v1, :cond_0

    .line 538
    sget-object v1, Lcom/android/camera/ui/SpecialCameraPopup;->ALL_MODULE_INFO:Ljava/util/HashMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/camera/ui/SpecialCameraPopup$ModuleInfo;

    .line 539
    invoke-static {v2}, Ljava/util/Objects;->nonNull(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 540
    iget-object v2, p0, Lcom/android/camera/ui/SpecialCameraPopup;->MODULE_IMAGEVIEW_SET:[Landroid/widget/ImageView;

    iget v3, p0, Lcom/android/camera/ui/SpecialCameraPopup;->mCurrentModuleId:I

    aget-object v2, v2, v3

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/android/camera/ui/SpecialCameraPopup$ModuleInfo;

    invoke-virtual {p1}, Lcom/android/camera/ui/SpecialCameraPopup$ModuleInfo;->getModuleCheckedIconId()I

    move-result p1

    invoke-virtual {v2, p1}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 543
    :cond_0
    iget-object p1, p0, Lcom/android/camera/ui/SpecialCameraPopup;->MODULE_IMAGEVIEW_SET:[Landroid/widget/ImageView;

    aget-object p1, p1, v0

    if-eqz p1, :cond_1

    .line 544
    sget-object p1, Lcom/android/camera/ui/SpecialCameraPopup;->ALL_MODULE_INFO:Ljava/util/HashMap;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/camera/ui/SpecialCameraPopup$ModuleInfo;

    .line 545
    invoke-static {v1}, Ljava/util/Objects;->nonNull(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 546
    iget-object p0, p0, Lcom/android/camera/ui/SpecialCameraPopup;->MODULE_IMAGEVIEW_SET:[Landroid/widget/ImageView;

    aget-object p0, p0, v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/android/camera/ui/SpecialCameraPopup$ModuleInfo;

    invoke-virtual {p1}, Lcom/android/camera/ui/SpecialCameraPopup$ModuleInfo;->getModuleUncheckedIconId()I

    move-result p1

    invoke-virtual {p0, p1}, Landroid/widget/ImageView;->setImageResource(I)V

    :cond_1
    return-void
.end method

.method public setOrientation(IZ)V
    .locals 3

    .line 1074
    invoke-super {p0, p1, p2}, Lcom/android/camera/ui/RotateImageView;->setOrientation(IZ)V

    .line 1075
    iput p1, p0, Lcom/android/camera/ui/SpecialCameraPopup;->mCurrentDisplayOrientation:I

    .line 1076
    iget-object p0, p0, Lcom/android/camera/ui/SpecialCameraPopup;->mContent:Landroid/view/View;

    check-cast p0, Landroid/view/ViewGroup;

    if-nez p0, :cond_0

    return-void

    :cond_0
    const/4 p2, 0x0

    .line 1078
    :goto_0
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    if-ge p2, v0, :cond_1

    .line 1079
    invoke-virtual {p0, p2}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    const v1, 0x7f09031f

    .line 1080
    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lcom/android/camera/ui/RotateImageView;

    const/4 v2, 0x1

    .line 1081
    invoke-virtual {v1, p1, v2}, Lcom/android/camera/ui/RotateImageView;->setOrientation(IZ)V

    const v1, 0x7f090322

    .line 1082
    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/android/camera/ui/RotateImageView;

    .line 1083
    invoke-virtual {v0, p1, v2}, Lcom/android/camera/ui/RotateImageView;->setOrientation(IZ)V

    add-int/lit8 p2, p2, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method public setSpecialCameraListener(Lcom/android/camera/ui/SpecialCameraPopup$SpecialCameraPopupListener;)V
    .locals 0

    .line 552
    iput-object p1, p0, Lcom/android/camera/ui/SpecialCameraPopup;->mListener:Lcom/android/camera/ui/SpecialCameraPopup$SpecialCameraPopupListener;

    return-void
.end method

.method public setVidePopUp(Z)V
    .locals 0

    .line 1195
    iput-boolean p1, p0, Lcom/android/camera/ui/SpecialCameraPopup;->mVideoSpecialMode:Z

    return-void
.end method

.method public showInformationList()V
    .locals 3

    const/4 v0, 0x1

    .line 1327
    iput-boolean v0, p0, Lcom/android/camera/ui/SpecialCameraPopup;->mShowingModeInformation:Z

    .line 1329
    invoke-direct {p0}, Lcom/android/camera/ui/SpecialCameraPopup;->initModeInformation()V

    .line 1330
    iget-object v0, p0, Lcom/android/camera/ui/SpecialCameraPopup;->mInformationTitle:Landroid/widget/TextView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 1331
    iget-object v0, p0, Lcom/android/camera/ui/SpecialCameraPopup;->mModeInformationScroll:Landroidx/core/widget/NestedScrollView;

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setVisibility(I)V

    .line 1332
    iget-object v0, p0, Lcom/android/camera/ui/SpecialCameraPopup;->content:Landroid/widget/GridLayout;

    const/16 v2, 0x8

    invoke-virtual {v0, v2}, Landroid/widget/GridLayout;->setVisibility(I)V

    .line 1333
    iget-object v0, p0, Lcom/android/camera/ui/SpecialCameraPopup;->mModeInformation:Landroid/widget/ImageView;

    invoke-virtual {v0, v2}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 1334
    iget-object v0, p0, Lcom/android/camera/ui/SpecialCameraPopup;->mSpecialModeTitle:Landroid/widget/TextView;

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 1335
    iget-object v0, p0, Lcom/android/camera/ui/SpecialCameraPopup;->mTabEdit:Landroid/widget/ImageView;

    invoke-virtual {v0, v2}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 1336
    iget-object v0, p0, Lcom/android/camera/ui/SpecialCameraPopup;->mCloseView:Landroid/widget/ImageView;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 1337
    iget-object v0, p0, Lcom/android/camera/ui/SpecialCameraPopup;->special_top:Landroid/widget/RelativeLayout;

    const/high16 v2, -0x1000000

    invoke-virtual {v0, v2}, Landroid/widget/RelativeLayout;->setBackgroundColor(I)V

    .line 1338
    iget-object v0, p0, Lcom/android/camera/ui/SpecialCameraPopup;->special_top_blocker:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 1339
    iget-object v0, p0, Lcom/android/camera/ui/SpecialCameraPopup;->mScrollinformationLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 1340
    iget-object p0, p0, Lcom/android/camera/ui/SpecialCameraPopup;->mContext:Landroid/content/Context;

    check-cast p0, Lcom/android/camera/CameraActivity;

    invoke-virtual {p0, v1}, Lcom/android/camera/CameraActivity;->setModeSwipeNavVisible(Z)V

    return-void
.end method

.method public showModuleIndex()V
    .locals 3

    const-string v0, "CAM_SpecialCamera"

    const-string v1, "showModuleIndex"

    .line 583
    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 584
    iget-object v0, p0, Lcom/android/camera/ui/SpecialCameraPopup;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f050074

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    .line 585
    iput-boolean v1, p0, Lcom/android/camera/ui/SpecialCameraPopup;->mShowingPopup:Z

    .line 586
    iget-object v0, p0, Lcom/android/camera/ui/SpecialCameraPopup;->mListener:Lcom/android/camera/ui/SpecialCameraPopup$SpecialCameraPopupListener;

    if-eqz v0, :cond_0

    invoke-interface {v0}, Lcom/android/camera/ui/SpecialCameraPopup$SpecialCameraPopupListener;->closeUvFilterAdapterSpec()V

    .line 588
    :cond_0
    iget-object v0, p0, Lcom/android/camera/ui/SpecialCameraPopup;->mContext:Landroid/content/Context;

    check-cast v0, Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->closeSettingPopupList()Z

    .line 589
    iget-object v0, p0, Lcom/android/camera/ui/SpecialCameraPopup;->mContext:Landroid/content/Context;

    check-cast v0, Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object v0

    invoke-virtual {v0, v1}, Lcom/android/camera/CaptureUI;->hideBottomWholeUI(Z)V

    .line 590
    iget-object v0, p0, Lcom/android/camera/ui/SpecialCameraPopup;->mContext:Landroid/content/Context;

    check-cast v0, Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCameraUI()Lcom/android/camera/CameraUI;

    move-result-object v0

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Lcom/android/camera/CameraUI;->setTopBarVisible(Z)V

    .line 591
    iget-object v0, p0, Lcom/android/camera/ui/SpecialCameraPopup;->mContext:Landroid/content/Context;

    check-cast v0, Lcom/android/camera/CameraActivity;

    invoke-virtual {v0, v2}, Lcom/android/camera/CameraActivity;->enableSwipe(Z)V

    .line 592
    iget-object v0, p0, Lcom/android/camera/ui/SpecialCameraPopup;->mContext:Landroid/content/Context;

    check-cast v0, Lcom/android/camera/CameraActivity;

    invoke-virtual {v0, v2}, Lcom/android/camera/CameraActivity;->enableCameraSwitch(Z)V

    .line 593
    iget-object v0, p0, Lcom/android/camera/ui/SpecialCameraPopup;->mContext:Landroid/content/Context;

    check-cast v0, Lcom/android/camera/CameraActivity;

    invoke-virtual {v0, v1}, Lcom/android/camera/CameraActivity;->setModeSwipeNavVisible(Z)V

    .line 594
    invoke-virtual {p0}, Landroid/widget/ImageView;->getContext()Landroid/content/Context;

    move-result-object v0

    check-cast v0, Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getSettingLayoutContainer()Landroid/widget/FrameLayout;

    move-result-object v0

    iput-object v0, p0, Lcom/android/camera/ui/SpecialCameraPopup;->mSettingsContainer:Landroid/widget/FrameLayout;

    .line 595
    :goto_0
    iget-object v0, p0, Lcom/android/camera/ui/SpecialCameraPopup;->mSettingsContainer:Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getChildCount()I

    move-result v0

    if-ge v2, v0, :cond_2

    .line 596
    iget-object v0, p0, Lcom/android/camera/ui/SpecialCameraPopup;->mSettingsContainer:Landroid/widget/FrameLayout;

    invoke-virtual {v0, v2}, Landroid/widget/FrameLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    instance-of v0, v0, Lcom/android/camera/ui/RotateImageView;

    if-eqz v0, :cond_1

    .line 597
    iget-object v0, p0, Lcom/android/camera/ui/SpecialCameraPopup;->mSettingsContainer:Landroid/widget/FrameLayout;

    invoke-virtual {v0, v2}, Landroid/widget/FrameLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 600
    :cond_2
    invoke-direct {p0}, Lcom/android/camera/ui/SpecialCameraPopup;->showSwitcher()V

    return-void
.end method

.method public showSwitcherNew()V
    .locals 3

    .line 999
    iget-object v0, p0, Lcom/android/camera/ui/SpecialCameraPopup;->mContext:Landroid/content/Context;

    check-cast v0, Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getPrivateLayoutContainer()Landroid/widget/FrameLayout;

    move-result-object v0

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setVisibility(I)V

    .line 1000
    iget-object v0, p0, Lcom/android/camera/ui/SpecialCameraPopup;->mContext:Landroid/content/Context;

    check-cast v0, Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCameraUI()Lcom/android/camera/CameraUI;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/android/camera/CameraUI;->setPreLineVisible(Z)V

    .line 1001
    iget-object v0, p0, Lcom/android/camera/ui/SpecialCameraPopup;->mContext:Landroid/content/Context;

    check-cast v0, Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getSettingLayoutContainer()Landroid/widget/FrameLayout;

    move-result-object v0

    const/16 v2, 0x8

    invoke-virtual {v0, v2}, Landroid/widget/FrameLayout;->setVisibility(I)V

    .line 1002
    iget-object v0, p0, Lcom/android/camera/ui/SpecialCameraPopup;->mContext:Landroid/content/Context;

    check-cast v0, Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object v0

    invoke-virtual {v0, v1}, Lcom/android/camera/CaptureUI;->setFocusExpoViewVisible(Z)V

    .line 1003
    iget-object v0, p0, Lcom/android/camera/ui/SpecialCameraPopup;->mContext:Landroid/content/Context;

    check-cast v0, Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object v0

    iget-object v0, v0, Lcom/android/camera/CaptureUI;->mPieRenderer:Lcom/android/camera/ui/PieRenderer;

    invoke-virtual {v0, v1}, Lcom/android/camera/ui/OverlayRenderer;->setVisible(Z)V

    .line 1004
    iget-object v0, p0, Lcom/android/camera/ui/SpecialCameraPopup;->mContext:Landroid/content/Context;

    check-cast v0, Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object v0

    invoke-virtual {v0, v1}, Lcom/android/camera/CaptureUI;->enableGestures(Z)V

    .line 1005
    iget-object v0, p0, Lcom/android/camera/ui/SpecialCameraPopup;->mContext:Landroid/content/Context;

    check-cast v0, Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object v0

    invoke-virtual {v0, v1}, Lcom/android/camera/CaptureUI;->setZoomLayoutVisibility(Z)V

    .line 1006
    iget-object p0, p0, Lcom/android/camera/ui/SpecialCameraPopup;->mContext:Landroid/content/Context;

    check-cast p0, Lcom/android/camera/CameraActivity;

    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getCameraUI()Lcom/android/camera/CameraUI;

    move-result-object p0

    invoke-virtual {p0, v1}, Lcom/android/camera/CameraUI;->setLevelerViewVisible(Z)V

    .line 1007
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object p0

    const-string v0, "pref_camera2_quick_zoom_key"

    const-string v1, "off"

    invoke-virtual {p0, v0, v1}, Lcom/android/camera/SettingsManager;->setValue(Ljava/lang/String;Ljava/lang/String;)Z

    .line 1008
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object p0

    const-string v0, "pref_camera2_ruler_view_key"

    invoke-virtual {p0, v0, v1}, Lcom/android/camera/SettingsManager;->setValue(Ljava/lang/String;Ljava/lang/String;)Z

    return-void
.end method

.method public showTabEdit()V
    .locals 3

    const/4 v0, 0x1

    .line 1302
    iput-boolean v0, p0, Lcom/android/camera/ui/SpecialCameraPopup;->mShowingTabEdit:Z

    .line 1303
    iget-object v1, p0, Lcom/android/camera/ui/SpecialCameraPopup;->mCameraTabEditView:Lcom/android/camera/ui/tabedit/CameraTabEditView;

    invoke-virtual {v1, v0}, Lcom/android/camera/ui/tabedit/CameraTabEditView;->setCanEdit(Z)V

    .line 1304
    iget-object v0, p0, Lcom/android/camera/ui/SpecialCameraPopup;->mTabEditLayout:Landroid/widget/LinearLayout;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 1305
    iget-object v0, p0, Lcom/android/camera/ui/SpecialCameraPopup;->mCameraTabEditView:Lcom/android/camera/ui/tabedit/CameraTabEditView;

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 1306
    iget-object v0, p0, Lcom/android/camera/ui/SpecialCameraPopup;->mTabEditCancel:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 1307
    iget-object v0, p0, Lcom/android/camera/ui/SpecialCameraPopup;->mTabEditOk:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 1308
    iget-object v0, p0, Lcom/android/camera/ui/SpecialCameraPopup;->mTabEditTip:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 1309
    iget-object v0, p0, Lcom/android/camera/ui/SpecialCameraPopup;->mTabEditTitle:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 1310
    iget-object v0, p0, Lcom/android/camera/ui/SpecialCameraPopup;->mPopup:Landroid/view/View;

    const/16 v2, 0x8

    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    .line 1311
    iget-object p0, p0, Lcom/android/camera/ui/SpecialCameraPopup;->mContext:Landroid/content/Context;

    check-cast p0, Lcom/android/camera/CameraActivity;

    invoke-virtual {p0, v1}, Lcom/android/camera/CameraActivity;->setModeSwipeNavVisible(Z)V

    return-void
.end method

.method public showsPopup()Z
    .locals 0

    .line 904
    iget-boolean p0, p0, Lcom/android/camera/ui/SpecialCameraPopup;->mShowingPopup:Z

    return p0
.end method
