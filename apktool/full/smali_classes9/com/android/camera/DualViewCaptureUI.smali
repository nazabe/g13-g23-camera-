.class public Lcom/android/camera/DualViewCaptureUI;
.super Ljava/lang/Object;
.source "DualViewCaptureUI.java"

# interfaces
.implements Landroid/view/ScaleGestureDetector$OnScaleGestureListener;


# static fields
.field private static final TAG:Ljava/lang/String; = "MOTOCAM_DualViewCaptureUI"


# instance fields
.field private closeModule:Landroid/widget/TextView;

.field private firstLines:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private mActivity:Lcom/android/camera/CameraActivity;

.field protected mCameraId:I

.field private mContext:Landroid/content/Context;

.field mDualViewBottomLayout:Landroid/widget/LinearLayout;

.field mDualViewCameraSwapButton:Landroid/widget/ImageButton;

.field mDualViewLayoutSwapButton:Landroid/widget/ImageButton;

.field private mDualViewModuleProxy:Lcom/android/camera/DualViewCaptureModuleProxy;

.field mDualViewPreviewSwapButton:Landroid/widget/ImageButton;

.field mDualViewPreviewSwapLayout:Landroid/widget/LinearLayout;

.field private mGestureDetector:Landroid/view/GestureDetector;

.field private mGestureListener:Landroid/view/GestureDetector$SimpleOnGestureListener;

.field private mGestures:Lcom/android/camera/PreviewGestures;

.field mInflator:Landroid/view/LayoutInflater;

.field private mParent:Landroid/widget/FrameLayout;

.field mRootView:Landroid/widget/FrameLayout;

.field private mScale:Landroid/view/ScaleGestureDetector;

.field private mSmallViewCurrentBottom:F

.field private mSmallViewCurrentLeft:F

.field private mSmallViewCurrentRight:F

.field private mSmallViewCurrentTop:F

.field private mSmallViewMaxBottom:F

.field private mSmallViewMaxRight:F

.field private mSmallViewMinLeft:F

.field private mSmallViewMinTop:F

.field private mSmallViewTouchDownBottom:F

.field private mSmallViewTouchDownLeft:F

.field private mSmallViewTouchDownRight:F

.field private mSmallViewTouchDownTop:F

.field private mTextureViewStartX:F

.field private mTextureViewStartY:F

.field private mTextureViewTouchListener:Landroid/view/View$OnTouchListener;

.field private mTouchDownTime:J

.field private mTouchTextureViewX:F

.field private mTouchTextureViewY:F

.field private mTouchUpTime:J

.field private touchCurrentX:F

.field private touchCurrentY:F

.field private touchEventBeginX:F

.field private touchEventBeginY:F

.field private waitUntilNextDown:Z


# direct methods
.method public static synthetic $r8$lambda$AP_CNLGLqkGpZfi56OyB7iGfc0U(Lcom/android/camera/DualViewCaptureUI;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Lcom/android/camera/DualViewCaptureUI;->lambda$initPrivateUI$0()V

    return-void
.end method

.method public constructor <init>(Lcom/android/camera/CameraActivity;Lcom/android/camera/DualViewCaptureModuleProxy;)V
    .locals 2

    .line 117
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 73
    iput v0, p0, Lcom/android/camera/DualViewCaptureUI;->mCameraId:I

    const/4 v0, 0x0

    .line 75
    iput-object v0, p0, Lcom/android/camera/DualViewCaptureUI;->mRootView:Landroid/widget/FrameLayout;

    .line 79
    iput-object v0, p0, Lcom/android/camera/DualViewCaptureUI;->mDualViewLayoutSwapButton:Landroid/widget/ImageButton;

    .line 80
    iput-object v0, p0, Lcom/android/camera/DualViewCaptureUI;->mDualViewCameraSwapButton:Landroid/widget/ImageButton;

    .line 82
    iput-object v0, p0, Lcom/android/camera/DualViewCaptureUI;->mInflator:Landroid/view/LayoutInflater;

    .line 83
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/android/camera/DualViewCaptureUI;->firstLines:Ljava/util/List;

    const/4 v0, 0x0

    .line 86
    iput v0, p0, Lcom/android/camera/DualViewCaptureUI;->mTextureViewStartX:F

    .line 87
    iput v0, p0, Lcom/android/camera/DualViewCaptureUI;->mTextureViewStartY:F

    .line 88
    sget v1, Lcom/android/camera/DualViewCaptureSettings;->SMALL_VIEW_START_LEFT:I

    int-to-float v1, v1

    iput v1, p0, Lcom/android/camera/DualViewCaptureUI;->mSmallViewCurrentLeft:F

    .line 89
    sget v1, Lcom/android/camera/DualViewCaptureSettings;->SMALL_VIEW_START_RIGHT:I

    int-to-float v1, v1

    iput v1, p0, Lcom/android/camera/DualViewCaptureUI;->mSmallViewCurrentRight:F

    .line 90
    sget v1, Lcom/android/camera/DualViewCaptureSettings;->SMALL_VIEW_START_TOP:I

    int-to-float v1, v1

    iput v1, p0, Lcom/android/camera/DualViewCaptureUI;->mSmallViewCurrentTop:F

    .line 91
    sget v1, Lcom/android/camera/DualViewCaptureSettings;->SMALL_VIEW_START_BOTTOM:I

    int-to-float v1, v1

    iput v1, p0, Lcom/android/camera/DualViewCaptureUI;->mSmallViewCurrentBottom:F

    .line 92
    sget v1, Lcom/android/camera/DualViewCaptureSettings;->SMALL_VIEW_START_LEFT:I

    int-to-float v1, v1

    iput v1, p0, Lcom/android/camera/DualViewCaptureUI;->mSmallViewTouchDownLeft:F

    .line 93
    sget v1, Lcom/android/camera/DualViewCaptureSettings;->SMALL_VIEW_START_RIGHT:I

    int-to-float v1, v1

    iput v1, p0, Lcom/android/camera/DualViewCaptureUI;->mSmallViewTouchDownRight:F

    .line 94
    sget v1, Lcom/android/camera/DualViewCaptureSettings;->SMALL_VIEW_START_TOP:I

    int-to-float v1, v1

    iput v1, p0, Lcom/android/camera/DualViewCaptureUI;->mSmallViewTouchDownTop:F

    .line 95
    sget v1, Lcom/android/camera/DualViewCaptureSettings;->SMALL_VIEW_START_BOTTOM:I

    int-to-float v1, v1

    iput v1, p0, Lcom/android/camera/DualViewCaptureUI;->mSmallViewTouchDownBottom:F

    .line 96
    sget v1, Lcom/android/camera/DualViewCaptureSettings;->SMALL_VIEW_MARGIN_Left:I

    int-to-float v1, v1

    iput v1, p0, Lcom/android/camera/DualViewCaptureUI;->mSmallViewMinLeft:F

    .line 97
    sget v1, Lcom/android/camera/DualViewCaptureSettings;->SMALL_VIEW_MARGIN_TOP:I

    int-to-float v1, v1

    iput v1, p0, Lcom/android/camera/DualViewCaptureUI;->mSmallViewMinTop:F

    .line 98
    sget v1, Lcom/android/camera/DualViewCaptureSettings;->SMALL_VIEW_MARGIN_RIGHT:I

    rsub-int v1, v1, 0x2d0

    int-to-float v1, v1

    iput v1, p0, Lcom/android/camera/DualViewCaptureUI;->mSmallViewMaxRight:F

    .line 99
    sget v1, Lcom/android/camera/DualViewCaptureSettings;->SMALL_VIEW_MARGIN_BOTTOM:I

    rsub-int v1, v1, 0x500

    int-to-float v1, v1

    iput v1, p0, Lcom/android/camera/DualViewCaptureUI;->mSmallViewMaxBottom:F

    .line 100
    iput v0, p0, Lcom/android/camera/DualViewCaptureUI;->mTouchTextureViewX:F

    .line 101
    iput v0, p0, Lcom/android/camera/DualViewCaptureUI;->mTouchTextureViewY:F

    .line 102
    iput v0, p0, Lcom/android/camera/DualViewCaptureUI;->touchEventBeginX:F

    .line 103
    iput v0, p0, Lcom/android/camera/DualViewCaptureUI;->touchEventBeginY:F

    .line 104
    iput v0, p0, Lcom/android/camera/DualViewCaptureUI;->touchCurrentX:F

    .line 105
    iput v0, p0, Lcom/android/camera/DualViewCaptureUI;->touchCurrentY:F

    const-wide/16 v0, 0x0

    .line 107
    iput-wide v0, p0, Lcom/android/camera/DualViewCaptureUI;->mTouchDownTime:J

    .line 108
    iput-wide v0, p0, Lcom/android/camera/DualViewCaptureUI;->mTouchUpTime:J

    .line 419
    new-instance v0, Lcom/android/camera/DualViewCaptureUI$6;

    invoke-direct {v0, p0}, Lcom/android/camera/DualViewCaptureUI$6;-><init>(Lcom/android/camera/DualViewCaptureUI;)V

    iput-object v0, p0, Lcom/android/camera/DualViewCaptureUI;->mTextureViewTouchListener:Landroid/view/View$OnTouchListener;

    .line 498
    new-instance v0, Lcom/android/camera/DualViewCaptureUI$7;

    invoke-direct {v0, p0}, Lcom/android/camera/DualViewCaptureUI$7;-><init>(Lcom/android/camera/DualViewCaptureUI;)V

    iput-object v0, p0, Lcom/android/camera/DualViewCaptureUI;->mGestureListener:Landroid/view/GestureDetector$SimpleOnGestureListener;

    .line 118
    iput-object p1, p0, Lcom/android/camera/DualViewCaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    .line 119
    iput-object p1, p0, Lcom/android/camera/DualViewCaptureUI;->mContext:Landroid/content/Context;

    .line 120
    iput-object p2, p0, Lcom/android/camera/DualViewCaptureUI;->mDualViewModuleProxy:Lcom/android/camera/DualViewCaptureModuleProxy;

    .line 121
    new-instance p2, Landroid/view/ScaleGestureDetector;

    invoke-direct {p2, p1, p0}, Landroid/view/ScaleGestureDetector;-><init>(Landroid/content/Context;Landroid/view/ScaleGestureDetector$OnScaleGestureListener;)V

    iput-object p2, p0, Lcom/android/camera/DualViewCaptureUI;->mScale:Landroid/view/ScaleGestureDetector;

    .line 122
    new-instance p1, Landroid/view/GestureDetector;

    iget-object p2, p0, Lcom/android/camera/DualViewCaptureUI;->mGestureListener:Landroid/view/GestureDetector$SimpleOnGestureListener;

    invoke-direct {p1, p2}, Landroid/view/GestureDetector;-><init>(Landroid/view/GestureDetector$OnGestureListener;)V

    iput-object p1, p0, Lcom/android/camera/DualViewCaptureUI;->mGestureDetector:Landroid/view/GestureDetector;

    return-void
.end method

.method static synthetic access$000(Lcom/android/camera/DualViewCaptureUI;)Lcom/android/camera/CameraActivity;
    .locals 0

    .line 67
    iget-object p0, p0, Lcom/android/camera/DualViewCaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    return-object p0
.end method

.method static synthetic access$100(Lcom/android/camera/DualViewCaptureUI;)Lcom/android/camera/DualViewCaptureModuleProxy;
    .locals 0

    .line 67
    iget-object p0, p0, Lcom/android/camera/DualViewCaptureUI;->mDualViewModuleProxy:Lcom/android/camera/DualViewCaptureModuleProxy;

    return-object p0
.end method

.method static synthetic access$1000(Lcom/android/camera/DualViewCaptureUI;)F
    .locals 0

    .line 67
    iget p0, p0, Lcom/android/camera/DualViewCaptureUI;->mTouchTextureViewX:F

    return p0
.end method

.method static synthetic access$1002(Lcom/android/camera/DualViewCaptureUI;F)F
    .locals 0

    .line 67
    iput p1, p0, Lcom/android/camera/DualViewCaptureUI;->mTouchTextureViewX:F

    return p1
.end method

.method static synthetic access$1100(Lcom/android/camera/DualViewCaptureUI;)F
    .locals 0

    .line 67
    iget p0, p0, Lcom/android/camera/DualViewCaptureUI;->mTouchTextureViewY:F

    return p0
.end method

.method static synthetic access$1102(Lcom/android/camera/DualViewCaptureUI;F)F
    .locals 0

    .line 67
    iput p1, p0, Lcom/android/camera/DualViewCaptureUI;->mTouchTextureViewY:F

    return p1
.end method

.method static synthetic access$1200(Lcom/android/camera/DualViewCaptureUI;)Landroid/view/ScaleGestureDetector;
    .locals 0

    .line 67
    iget-object p0, p0, Lcom/android/camera/DualViewCaptureUI;->mScale:Landroid/view/ScaleGestureDetector;

    return-object p0
.end method

.method static synthetic access$1300(Lcom/android/camera/DualViewCaptureUI;)Landroid/view/GestureDetector;
    .locals 0

    .line 67
    iget-object p0, p0, Lcom/android/camera/DualViewCaptureUI;->mGestureDetector:Landroid/view/GestureDetector;

    return-object p0
.end method

.method static synthetic access$1400(Lcom/android/camera/DualViewCaptureUI;)J
    .locals 2

    .line 67
    iget-wide v0, p0, Lcom/android/camera/DualViewCaptureUI;->mTouchDownTime:J

    return-wide v0
.end method

.method static synthetic access$1402(Lcom/android/camera/DualViewCaptureUI;J)J
    .locals 0

    .line 67
    iput-wide p1, p0, Lcom/android/camera/DualViewCaptureUI;->mTouchDownTime:J

    return-wide p1
.end method

.method static synthetic access$1500(Lcom/android/camera/DualViewCaptureUI;)F
    .locals 0

    .line 67
    iget p0, p0, Lcom/android/camera/DualViewCaptureUI;->touchEventBeginX:F

    return p0
.end method

.method static synthetic access$1502(Lcom/android/camera/DualViewCaptureUI;F)F
    .locals 0

    .line 67
    iput p1, p0, Lcom/android/camera/DualViewCaptureUI;->touchEventBeginX:F

    return p1
.end method

.method static synthetic access$1600(Lcom/android/camera/DualViewCaptureUI;)F
    .locals 0

    .line 67
    iget p0, p0, Lcom/android/camera/DualViewCaptureUI;->touchEventBeginY:F

    return p0
.end method

.method static synthetic access$1602(Lcom/android/camera/DualViewCaptureUI;F)F
    .locals 0

    .line 67
    iput p1, p0, Lcom/android/camera/DualViewCaptureUI;->touchEventBeginY:F

    return p1
.end method

.method static synthetic access$1702(Lcom/android/camera/DualViewCaptureUI;F)F
    .locals 0

    .line 67
    iput p1, p0, Lcom/android/camera/DualViewCaptureUI;->mSmallViewTouchDownLeft:F

    return p1
.end method

.method static synthetic access$1802(Lcom/android/camera/DualViewCaptureUI;F)F
    .locals 0

    .line 67
    iput p1, p0, Lcom/android/camera/DualViewCaptureUI;->mSmallViewTouchDownTop:F

    return p1
.end method

.method static synthetic access$1902(Lcom/android/camera/DualViewCaptureUI;F)F
    .locals 0

    .line 67
    iput p1, p0, Lcom/android/camera/DualViewCaptureUI;->mSmallViewTouchDownRight:F

    return p1
.end method

.method static synthetic access$200(Lcom/android/camera/DualViewCaptureUI;FFFF)V
    .locals 0

    .line 67
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/android/camera/DualViewCaptureUI;->setDualViewPreviewSwapLayoutPosition(FFFF)V

    return-void
.end method

.method static synthetic access$2002(Lcom/android/camera/DualViewCaptureUI;F)F
    .locals 0

    .line 67
    iput p1, p0, Lcom/android/camera/DualViewCaptureUI;->mSmallViewTouchDownBottom:F

    return p1
.end method

.method static synthetic access$2100(Lcom/android/camera/DualViewCaptureUI;)J
    .locals 2

    .line 67
    iget-wide v0, p0, Lcom/android/camera/DualViewCaptureUI;->mTouchUpTime:J

    return-wide v0
.end method

.method static synthetic access$2102(Lcom/android/camera/DualViewCaptureUI;J)J
    .locals 0

    .line 67
    iput-wide p1, p0, Lcom/android/camera/DualViewCaptureUI;->mTouchUpTime:J

    return-wide p1
.end method

.method static synthetic access$2200(Lcom/android/camera/DualViewCaptureUI;)Z
    .locals 0

    .line 67
    iget-boolean p0, p0, Lcom/android/camera/DualViewCaptureUI;->waitUntilNextDown:Z

    return p0
.end method

.method static synthetic access$2202(Lcom/android/camera/DualViewCaptureUI;Z)Z
    .locals 0

    .line 67
    iput-boolean p1, p0, Lcom/android/camera/DualViewCaptureUI;->waitUntilNextDown:Z

    return p1
.end method

.method static synthetic access$300(Lcom/android/camera/DualViewCaptureUI;)F
    .locals 0

    .line 67
    iget p0, p0, Lcom/android/camera/DualViewCaptureUI;->mSmallViewCurrentLeft:F

    return p0
.end method

.method static synthetic access$400(Lcom/android/camera/DualViewCaptureUI;)F
    .locals 0

    .line 67
    iget p0, p0, Lcom/android/camera/DualViewCaptureUI;->mSmallViewCurrentTop:F

    return p0
.end method

.method static synthetic access$500(Lcom/android/camera/DualViewCaptureUI;)F
    .locals 0

    .line 67
    iget p0, p0, Lcom/android/camera/DualViewCaptureUI;->mSmallViewCurrentRight:F

    return p0
.end method

.method static synthetic access$600(Lcom/android/camera/DualViewCaptureUI;)F
    .locals 0

    .line 67
    iget p0, p0, Lcom/android/camera/DualViewCaptureUI;->mSmallViewCurrentBottom:F

    return p0
.end method

.method static synthetic access$700(Lcom/android/camera/DualViewCaptureUI;)Landroid/widget/FrameLayout;
    .locals 0

    .line 67
    iget-object p0, p0, Lcom/android/camera/DualViewCaptureUI;->mParent:Landroid/widget/FrameLayout;

    return-object p0
.end method

.method static synthetic access$800(Lcom/android/camera/DualViewCaptureUI;)F
    .locals 0

    .line 67
    iget p0, p0, Lcom/android/camera/DualViewCaptureUI;->touchCurrentX:F

    return p0
.end method

.method static synthetic access$802(Lcom/android/camera/DualViewCaptureUI;F)F
    .locals 0

    .line 67
    iput p1, p0, Lcom/android/camera/DualViewCaptureUI;->touchCurrentX:F

    return p1
.end method

.method static synthetic access$900(Lcom/android/camera/DualViewCaptureUI;)F
    .locals 0

    .line 67
    iget p0, p0, Lcom/android/camera/DualViewCaptureUI;->touchCurrentY:F

    return p0
.end method

.method static synthetic access$902(Lcom/android/camera/DualViewCaptureUI;F)F
    .locals 0

    .line 67
    iput p1, p0, Lcom/android/camera/DualViewCaptureUI;->touchCurrentY:F

    return p1
.end method

.method private initCloseModuleButton()V
    .locals 4

    .line 389
    iget-object v0, p0, Lcom/android/camera/DualViewCaptureUI;->mInflator:Landroid/view/LayoutInflater;

    iget-object v1, p0, Lcom/android/camera/DualViewCaptureUI;->mParent:Landroid/widget/FrameLayout;

    const/4 v2, 0x1

    const v3, 0x7f0c0054

    invoke-virtual {v0, v3, v1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    .line 391
    iget-object v0, p0, Lcom/android/camera/DualViewCaptureUI;->mParent:Landroid/widget/FrameLayout;

    const v1, 0x7f0900c0

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/android/camera/DualViewCaptureUI;->closeModule:Landroid/widget/TextView;

    .line 392
    iget-object v1, p0, Lcom/android/camera/DualViewCaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    const v2, 0x7f1208de

    invoke-virtual {v1, v2}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 393
    iget-object v0, p0, Lcom/android/camera/DualViewCaptureUI;->closeModule:Landroid/widget/TextView;

    new-instance v1, Lcom/android/camera/DualViewCaptureUI$4;

    invoke-direct {v1, p0}, Lcom/android/camera/DualViewCaptureUI$4;-><init>(Lcom/android/camera/DualViewCaptureUI;)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method private initDualViewBottomControlButtonUI(Landroid/widget/ImageButton;Landroid/widget/ImageButton;)V
    .locals 2

    .line 355
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v0

    const-string v1, "pref_camera2_dualview_layoutswap_key"

    invoke-virtual {v0, v1}, Lcom/android/camera/SettingsManager;->getValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_1

    const-string v1, "PIP"

    .line 356
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 359
    :cond_0
    iget-object v0, p0, Lcom/android/camera/DualViewCaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f0800f8

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/ImageButton;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    goto :goto_1

    .line 357
    :cond_1
    :goto_0
    iget-object v0, p0, Lcom/android/camera/DualViewCaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f0800f7

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/ImageButton;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    :goto_1
    if-eqz p2, :cond_4

    .line 363
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object p1

    const-string v0, "pref_camera2_dualview_cameraswap_key"

    invoke-virtual {p1, v0}, Lcom/android/camera/SettingsManager;->getValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_3

    const-string v0, "front"

    .line 364
    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2

    goto :goto_2

    .line 367
    :cond_2
    iget-object p0, p0, Lcom/android/camera/DualViewCaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {p0}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    const p1, 0x7f0800fa

    invoke-virtual {p0, p1}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object p0

    invoke-virtual {p2, p0}, Landroid/widget/ImageButton;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    goto :goto_3

    .line 365
    :cond_3
    :goto_2
    iget-object p0, p0, Lcom/android/camera/DualViewCaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {p0}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    const p1, 0x7f0800f9

    invoke-virtual {p0, p1}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object p0

    invoke-virtual {p2, p0}, Landroid/widget/ImageButton;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    :cond_4
    :goto_3
    return-void
.end method

.method private synthetic lambda$initPrivateUI$0()V
    .locals 4

    .line 226
    sget v0, Lcom/android/camera/DualViewCaptureSettings;->SMALL_VIEW_START_LEFT:I

    int-to-float v0, v0

    sget v1, Lcom/android/camera/DualViewCaptureSettings;->SMALL_VIEW_START_TOP:I

    int-to-float v1, v1

    sget v2, Lcom/android/camera/DualViewCaptureSettings;->SMALL_VIEW_START_RIGHT:I

    int-to-float v2, v2

    sget v3, Lcom/android/camera/DualViewCaptureSettings;->SMALL_VIEW_START_BOTTOM:I

    int-to-float v3, v3

    invoke-direct {p0, v0, v1, v2, v3}, Lcom/android/camera/DualViewCaptureUI;->setDualViewPreviewSwapLayoutPosition(FFFF)V

    return-void
.end method

.method private setDualViewPreviewSwapLayoutPosition(FFFF)V
    .locals 9

    .line 579
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "[DualView] setDualViewPreviewSwapLayoutPosition left = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v1, " top = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v1, " right = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v1, " bottom = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p4}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "MOTOCAM_DualViewCaptureUI"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 580
    iget-object v0, p0, Lcom/android/camera/DualViewCaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v2, 0x7f070130

    invoke-virtual {v0, v2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v0

    div-int/lit8 v0, v0, 0x2

    .line 581
    iget-object v2, p0, Lcom/android/camera/DualViewCaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v2}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f07049f

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    .line 582
    iget-object v2, p0, Lcom/android/camera/DualViewCaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v2}, Lcom/android/camera/CameraActivity;->getCurrentModule()Lcom/android/camera/CaptureModule;

    move-result-object v2

    invoke-virtual {v2}, Lcom/android/camera/CaptureModule;->getCaptureUI()Lcom/android/camera/CaptureUI;

    move-result-object v2

    const v3, 0x3fe38e39

    invoke-virtual {v2, v3}, Lcom/android/camera/CaptureUI;->getTopBarMargin(F)I

    move-result v2

    .line 583
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "[DualView] topMargin = "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 586
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v1

    const-string v3, "pref_camera2_dualview_layoutswap_key"

    invoke-virtual {v1, v3}, Lcom/android/camera/SettingsManager;->getValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_1

    const-string v3, "PIP"

    .line 587
    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    :cond_0
    rsub-int p1, v0, 0x26c

    int-to-float p1, p1

    add-int/lit16 v2, v2, 0x280

    sub-int/2addr v2, v0

    int-to-float p2, v2

    .line 619
    iget-object p3, p0, Lcom/android/camera/DualViewCaptureUI;->mDualViewPreviewSwapLayout:Landroid/widget/LinearLayout;

    invoke-virtual {p3, p1}, Landroid/widget/LinearLayout;->setX(F)V

    .line 620
    iget-object p1, p0, Lcom/android/camera/DualViewCaptureUI;->mDualViewPreviewSwapLayout:Landroid/widget/LinearLayout;

    invoke-virtual {p1, p2}, Landroid/widget/LinearLayout;->setY(F)V

    .line 621
    iget-object p0, p0, Lcom/android/camera/DualViewCaptureUI;->mDualViewPreviewSwapButton:Landroid/widget/ImageButton;

    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Landroid/widget/ImageButton;->setRotation(F)V

    goto/16 :goto_1

    .line 589
    :cond_1
    :goto_0
    sget v1, Lcom/android/camera/DualViewCaptureSettings;->SMALL_VIEW_WIDTH:I

    div-int/lit8 v1, v1, 0x2

    int-to-float v1, v1

    add-float/2addr v1, p1

    .line 590
    sget v3, Lcom/android/camera/DualViewCaptureSettings;->SMALL_VIEW_HEIGHT:I

    div-int/lit8 v3, v3, 0x2

    int-to-float v3, v3

    add-float/2addr v3, p2

    const/high16 v4, 0x43b40000    # 360.0f

    cmpg-float v5, v1, v4

    const/high16 v6, -0x3dcc0000    # -45.0f

    const/high16 v7, 0x44200000    # 640.0f

    if-gtz v5, :cond_2

    cmpg-float v8, v3, v7

    if-gtz v8, :cond_2

    int-to-float p1, v0

    sub-float/2addr p3, p1

    int-to-float p2, v2

    add-float/2addr p2, p4

    sub-float/2addr p2, p1

    .line 594
    iget-object p1, p0, Lcom/android/camera/DualViewCaptureUI;->mDualViewPreviewSwapLayout:Landroid/widget/LinearLayout;

    invoke-virtual {p1, p3}, Landroid/widget/LinearLayout;->setX(F)V

    .line 595
    iget-object p1, p0, Lcom/android/camera/DualViewCaptureUI;->mDualViewPreviewSwapLayout:Landroid/widget/LinearLayout;

    invoke-virtual {p1, p2}, Landroid/widget/LinearLayout;->setY(F)V

    .line 596
    iget-object p0, p0, Lcom/android/camera/DualViewCaptureUI;->mDualViewPreviewSwapButton:Landroid/widget/ImageButton;

    invoke-virtual {p0, v6}, Landroid/widget/ImageButton;->setRotation(F)V

    goto :goto_1

    :cond_2
    cmpl-float v1, v1, v4

    const/high16 v4, 0x42340000    # 45.0f

    if-ltz v1, :cond_3

    cmpg-float v8, v3, v7

    if-gtz v8, :cond_3

    int-to-float p2, v0

    sub-float/2addr p1, p2

    int-to-float p3, v2

    add-float/2addr p3, p4

    sub-float/2addr p3, p2

    .line 600
    iget-object p2, p0, Lcom/android/camera/DualViewCaptureUI;->mDualViewPreviewSwapLayout:Landroid/widget/LinearLayout;

    invoke-virtual {p2, p1}, Landroid/widget/LinearLayout;->setX(F)V

    .line 601
    iget-object p1, p0, Lcom/android/camera/DualViewCaptureUI;->mDualViewPreviewSwapLayout:Landroid/widget/LinearLayout;

    invoke-virtual {p1, p3}, Landroid/widget/LinearLayout;->setY(F)V

    .line 602
    iget-object p0, p0, Lcom/android/camera/DualViewCaptureUI;->mDualViewPreviewSwapButton:Landroid/widget/ImageButton;

    invoke-virtual {p0, v4}, Landroid/widget/ImageButton;->setRotation(F)V

    goto :goto_1

    :cond_3
    if-gtz v5, :cond_4

    cmpl-float p4, v3, v7

    if-ltz p4, :cond_4

    int-to-float p1, v0

    sub-float/2addr p3, p1

    int-to-float p4, v2

    add-float/2addr p4, p2

    sub-float/2addr p4, p1

    .line 606
    iget-object p1, p0, Lcom/android/camera/DualViewCaptureUI;->mDualViewPreviewSwapLayout:Landroid/widget/LinearLayout;

    invoke-virtual {p1, p3}, Landroid/widget/LinearLayout;->setX(F)V

    .line 607
    iget-object p1, p0, Lcom/android/camera/DualViewCaptureUI;->mDualViewPreviewSwapLayout:Landroid/widget/LinearLayout;

    invoke-virtual {p1, p4}, Landroid/widget/LinearLayout;->setY(F)V

    .line 608
    iget-object p0, p0, Lcom/android/camera/DualViewCaptureUI;->mDualViewPreviewSwapButton:Landroid/widget/ImageButton;

    invoke-virtual {p0, v4}, Landroid/widget/ImageButton;->setRotation(F)V

    goto :goto_1

    :cond_4
    if-ltz v1, :cond_5

    cmpl-float p3, v3, v7

    if-ltz p3, :cond_5

    int-to-float p3, v0

    sub-float/2addr p1, p3

    int-to-float p4, v2

    add-float/2addr p4, p2

    sub-float/2addr p4, p3

    .line 612
    iget-object p2, p0, Lcom/android/camera/DualViewCaptureUI;->mDualViewPreviewSwapLayout:Landroid/widget/LinearLayout;

    invoke-virtual {p2, p1}, Landroid/widget/LinearLayout;->setX(F)V

    .line 613
    iget-object p1, p0, Lcom/android/camera/DualViewCaptureUI;->mDualViewPreviewSwapLayout:Landroid/widget/LinearLayout;

    invoke-virtual {p1, p4}, Landroid/widget/LinearLayout;->setY(F)V

    .line 614
    iget-object p0, p0, Lcom/android/camera/DualViewCaptureUI;->mDualViewPreviewSwapButton:Landroid/widget/ImageButton;

    invoke-virtual {p0, v6}, Landroid/widget/ImageButton;->setRotation(F)V

    :cond_5
    :goto_1
    return-void
.end method


# virtual methods
.method public calculateMoveX(FF)F
    .locals 2

    sub-float/2addr p2, p1

    const/4 p1, 0x0

    cmpl-float v0, p2, p1

    if-eqz v0, :cond_1

    .line 633
    iget v0, p0, Lcom/android/camera/DualViewCaptureUI;->mSmallViewTouchDownLeft:F

    add-float/2addr v0, p2

    .line 634
    iget v1, p0, Lcom/android/camera/DualViewCaptureUI;->mSmallViewTouchDownRight:F

    add-float/2addr v1, p2

    .line 635
    iget p2, p0, Lcom/android/camera/DualViewCaptureUI;->mSmallViewMinLeft:F

    cmpg-float p2, v0, p2

    if-ltz p2, :cond_1

    iget p2, p0, Lcom/android/camera/DualViewCaptureUI;->mSmallViewMaxRight:F

    cmpl-float p2, v1, p2

    if-lez p2, :cond_0

    goto :goto_0

    .line 638
    :cond_0
    iput v0, p0, Lcom/android/camera/DualViewCaptureUI;->mSmallViewCurrentLeft:F

    .line 639
    iput v1, p0, Lcom/android/camera/DualViewCaptureUI;->mSmallViewCurrentRight:F

    nop

    :cond_1
    :goto_0
    return p1
.end method

.method public calculateMoveY(FF)F
    .locals 2

    sub-float/2addr p2, p1

    const/4 p1, 0x0

    cmpl-float v0, p2, p1

    if-eqz v0, :cond_1

    .line 652
    iget v0, p0, Lcom/android/camera/DualViewCaptureUI;->mSmallViewTouchDownTop:F

    add-float/2addr v0, p2

    .line 653
    iget v1, p0, Lcom/android/camera/DualViewCaptureUI;->mSmallViewTouchDownBottom:F

    add-float/2addr v1, p2

    .line 654
    iget p2, p0, Lcom/android/camera/DualViewCaptureUI;->mSmallViewMinTop:F

    cmpg-float p2, v0, p2

    if-ltz p2, :cond_1

    iget p2, p0, Lcom/android/camera/DualViewCaptureUI;->mSmallViewMaxBottom:F

    cmpl-float p2, v1, p2

    if-lez p2, :cond_0

    goto :goto_0

    .line 657
    :cond_0
    iput v0, p0, Lcom/android/camera/DualViewCaptureUI;->mSmallViewCurrentTop:F

    .line 658
    iput v1, p0, Lcom/android/camera/DualViewCaptureUI;->mSmallViewCurrentBottom:F

    nop

    :cond_1
    :goto_0
    return p1
.end method

.method public convertToTextureViewX(F)F
    .locals 0

    .line 667
    iget p0, p0, Lcom/android/camera/DualViewCaptureUI;->mTextureViewStartX:F

    sub-float/2addr p1, p0

    return p1
.end method

.method public convertToTextureViewY(F)F
    .locals 2

    .line 671
    iget-object v0, p0, Lcom/android/camera/DualViewCaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCurrentModule()Lcom/android/camera/CaptureModule;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/CaptureModule;->getCaptureUI()Lcom/android/camera/CaptureUI;

    move-result-object v0

    const v1, 0x3fe38e39

    invoke-virtual {v0, v1}, Lcom/android/camera/CaptureUI;->getTopBarMargin(F)I

    move-result v0

    int-to-float v0, v0

    iput v0, p0, Lcom/android/camera/DualViewCaptureUI;->mTextureViewStartY:F

    sub-float/2addr p1, v0

    return p1
.end method

.method public getCameraID()I
    .locals 2

    .line 165
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v0

    const-string v1, "pref_camera2_id_key"

    invoke-virtual {v0, v1}, Lcom/android/camera/SettingsManager;->getValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/android/camera/DualViewCaptureUI;->mCameraId:I

    return v0
.end method

.method public getDualViewPreviewSwapButton()Landroid/widget/ImageButton;
    .locals 0

    .line 175
    iget-object p0, p0, Lcom/android/camera/DualViewCaptureUI;->mDualViewPreviewSwapButton:Landroid/widget/ImageButton;

    return-object p0
.end method

.method public init()V
    .locals 2

    const-string v0, "MOTOCAM_DualViewCaptureUI"

    const-string v1, "[DualView] init"

    .line 130
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 131
    invoke-virtual {p0}, Lcom/android/camera/DualViewCaptureUI;->initPrivateUI()V

    return-void
.end method

.method public initNewUI()V
    .locals 3

    .line 380
    iget-object v0, p0, Lcom/android/camera/DualViewCaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getAnimationManager()Lcom/android/camera/AnimationManager;

    move-result-object v0

    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {v0, v1}, Lcom/android/camera/AnimationManager;->setSmallTabMode(Ljava/lang/Boolean;)V

    .line 381
    iget-object v0, p0, Lcom/android/camera/DualViewCaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getAnimationManager()Lcom/android/camera/AnimationManager;

    move-result-object v0

    const/16 v1, 0x15

    invoke-virtual {v0, v1}, Lcom/android/camera/AnimationManager;->setSmallTabModeId(I)V

    .line 382
    iget-object v0, p0, Lcom/android/camera/DualViewCaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getAnimationManager()Lcom/android/camera/AnimationManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/AnimationManager;->reCreateModeTab()V

    .line 383
    iget-object v0, p0, Lcom/android/camera/DualViewCaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getAnimationManager()Lcom/android/camera/AnimationManager;

    move-result-object v0

    sget-object v2, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-virtual {v0, v2}, Lcom/android/camera/AnimationManager;->setFirstLocated(Ljava/lang/Boolean;)V

    .line 384
    iget-object v0, p0, Lcom/android/camera/DualViewCaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getAnimationManager()Lcom/android/camera/AnimationManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/AnimationManager;->onLayout()V

    .line 385
    iget-object p0, p0, Lcom/android/camera/DualViewCaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getAnimationManager()Lcom/android/camera/AnimationManager;

    move-result-object p0

    invoke-virtual {p0, v1}, Lcom/android/camera/AnimationManager;->moveToPositon(I)V

    return-void
.end method

.method protected initPrivateUI()V
    .locals 6

    const-string v0, "MOTOCAM_DualViewCaptureUI"

    const-string v1, "[DualView] initPrivateUI"

    .line 179
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 180
    iget-object v0, p0, Lcom/android/camera/DualViewCaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/CaptureUI;->getGesture()Lcom/android/camera/PreviewGestures;

    move-result-object v0

    iput-object v0, p0, Lcom/android/camera/DualViewCaptureUI;->mGestures:Lcom/android/camera/PreviewGestures;

    .line 181
    iget-object v0, p0, Lcom/android/camera/DualViewCaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getPrivateLayoutContainer()Landroid/widget/FrameLayout;

    move-result-object v0

    iput-object v0, p0, Lcom/android/camera/DualViewCaptureUI;->mParent:Landroid/widget/FrameLayout;

    .line 182
    iget-object v0, p0, Lcom/android/camera/DualViewCaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    const-string v1, "layout_inflater"

    .line 183
    invoke-virtual {v0, v1}, Landroid/app/Activity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/LayoutInflater;

    iput-object v0, p0, Lcom/android/camera/DualViewCaptureUI;->mInflator:Landroid/view/LayoutInflater;

    .line 185
    iget-object v0, p0, Lcom/android/camera/DualViewCaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/CaptureUI;->initQucikZoomPosition()V

    .line 186
    iget-object v0, p0, Lcom/android/camera/DualViewCaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/CaptureUI;->initRulerViewPosition()V

    .line 187
    iget-object v0, p0, Lcom/android/camera/DualViewCaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/CaptureUI;->initRulerBackgroundPosition()V

    .line 188
    iget-object v0, p0, Lcom/android/camera/DualViewCaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/android/camera/CaptureUI;->setQuickZoomTextVisibility(Z)V

    .line 189
    iget-object v0, p0, Lcom/android/camera/DualViewCaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object v0

    invoke-virtual {v0, v1}, Lcom/android/camera/CaptureUI;->setZoomLayoutVisibility(Z)V

    .line 190
    iget-object v0, p0, Lcom/android/camera/DualViewCaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object v0

    const/4 v2, 0x1

    invoke-virtual {v0, v2}, Lcom/android/camera/CaptureUI;->setShutterButtonVisible(Z)V

    .line 191
    iget-object v0, p0, Lcom/android/camera/DualViewCaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/CaptureUI;->getShutterBt()Lcom/android/camera/ShutterButton;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 192
    iget-object v0, p0, Lcom/android/camera/DualViewCaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/CaptureUI;->getShutterBt()Lcom/android/camera/ShutterButton;

    move-result-object v0

    const v3, 0x7f0800a1

    invoke-virtual {v0, v3}, Landroidx/appcompat/widget/AppCompatImageView;->setImageResource(I)V

    .line 196
    :cond_0
    iget-object v0, p0, Lcom/android/camera/DualViewCaptureUI;->firstLines:Ljava/util/List;

    if-eqz v0, :cond_1

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 197
    :cond_1
    iget-object v0, p0, Lcom/android/camera/DualViewCaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getAnimationManager()Lcom/android/camera/AnimationManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/AnimationManager;->getFirstLines()Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/android/camera/DualViewCaptureUI;->firstLines:Ljava/util/List;

    const/16 v3, 0x15

    .line 198
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v0, v3}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 199
    iget-object v0, p0, Lcom/android/camera/DualViewCaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0, v2}, Lcom/android/camera/CameraActivity;->setModeSwipeNavVisible(Z)V

    goto :goto_0

    .line 201
    :cond_2
    iget-object v0, p0, Lcom/android/camera/DualViewCaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getAnimationManager()Lcom/android/camera/AnimationManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/AnimationManager;->getFirstLocated()Ljava/lang/Boolean;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_3

    .line 202
    invoke-virtual {p0}, Lcom/android/camera/DualViewCaptureUI;->initNewUI()V

    goto :goto_0

    .line 204
    :cond_3
    new-instance v0, Landroid/os/Handler;

    invoke-direct {v0}, Landroid/os/Handler;-><init>()V

    new-instance v3, Lcom/android/camera/DualViewCaptureUI$1;

    invoke-direct {v3, p0}, Lcom/android/camera/DualViewCaptureUI$1;-><init>(Lcom/android/camera/DualViewCaptureUI;)V

    const-wide/16 v4, 0x5dc

    invoke-virtual {v0, v3, v4, v5}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 213
    :goto_0
    iget-object v0, p0, Lcom/android/camera/DualViewCaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCurrentModule()Lcom/android/camera/CaptureModule;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/CaptureModule;->getCaptureUI()Lcom/android/camera/CaptureUI;

    move-result-object v0

    invoke-virtual {v0, v1}, Lcom/android/camera/CaptureUI;->setSwitcherImageVisible(Z)V

    .line 215
    iget-object v0, p0, Lcom/android/camera/DualViewCaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCurrentModule()Lcom/android/camera/CaptureModule;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/CaptureModule;->getCaptureUI()Lcom/android/camera/CaptureUI;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/CaptureUI;->getTextureView()Lcom/android/camera/ui/RoundTextureView;

    move-result-object v0

    iget-object v3, p0, Lcom/android/camera/DualViewCaptureUI;->mTextureViewTouchListener:Landroid/view/View$OnTouchListener;

    invoke-virtual {v0, v3}, Landroid/view/TextureView;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 217
    iget-object v0, p0, Lcom/android/camera/DualViewCaptureUI;->mInflator:Landroid/view/LayoutInflater;

    const v3, 0x7f0c0053

    iget-object v4, p0, Lcom/android/camera/DualViewCaptureUI;->mParent:Landroid/widget/FrameLayout;

    invoke-virtual {v0, v3, v4, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    .line 218
    iget-object v0, p0, Lcom/android/camera/DualViewCaptureUI;->mParent:Landroid/widget/FrameLayout;

    const v3, 0x7f09011b

    invoke-virtual {v0, v3}, Landroid/widget/FrameLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lcom/android/camera/DualViewCaptureUI;->mDualViewPreviewSwapLayout:Landroid/widget/LinearLayout;

    .line 219
    iget-object v0, p0, Lcom/android/camera/DualViewCaptureUI;->mParent:Landroid/widget/FrameLayout;

    const v3, 0x7f09011c

    invoke-virtual {v0, v3}, Landroid/widget/FrameLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageButton;

    iput-object v0, p0, Lcom/android/camera/DualViewCaptureUI;->mDualViewPreviewSwapButton:Landroid/widget/ImageButton;

    .line 220
    iget-object v0, p0, Lcom/android/camera/DualViewCaptureUI;->mDualViewPreviewSwapLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 221
    iget-object v0, p0, Lcom/android/camera/DualViewCaptureUI;->mDualViewPreviewSwapButton:Landroid/widget/ImageButton;

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Landroid/widget/ImageButton;->setVisibility(I)V

    .line 222
    iget-object v0, p0, Lcom/android/camera/DualViewCaptureUI;->mDualViewPreviewSwapLayout:Landroid/widget/LinearLayout;

    const/high16 v1, 0x44200000    # 640.0f

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setX(F)V

    .line 223
    iget-object v0, p0, Lcom/android/camera/DualViewCaptureUI;->mDualViewPreviewSwapLayout:Landroid/widget/LinearLayout;

    const/high16 v1, 0x43fa0000    # 500.0f

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setY(F)V

    .line 225
    invoke-static {}, Lcom/android/camera/util/CameraUtil;->isRtl()Z

    move-result v0

    if-eqz v0, :cond_4

    .line 226
    iget-object v0, p0, Lcom/android/camera/DualViewCaptureUI;->mDualViewPreviewSwapLayout:Landroid/widget/LinearLayout;

    new-instance v1, Lcom/android/camera/DualViewCaptureUI$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Lcom/android/camera/DualViewCaptureUI$$ExternalSyntheticLambda0;-><init>(Lcom/android/camera/DualViewCaptureUI;)V

    const-wide/16 v3, 0x3e8

    invoke-virtual {v0, v1, v3, v4}, Landroid/widget/LinearLayout;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_1

    .line 231
    :cond_4
    sget v0, Lcom/android/camera/DualViewCaptureSettings;->SMALL_VIEW_START_LEFT:I

    int-to-float v0, v0

    sget v1, Lcom/android/camera/DualViewCaptureSettings;->SMALL_VIEW_START_TOP:I

    int-to-float v1, v1

    sget v3, Lcom/android/camera/DualViewCaptureSettings;->SMALL_VIEW_START_RIGHT:I

    int-to-float v3, v3

    sget v4, Lcom/android/camera/DualViewCaptureSettings;->SMALL_VIEW_START_BOTTOM:I

    int-to-float v4, v4

    invoke-direct {p0, v0, v1, v3, v4}, Lcom/android/camera/DualViewCaptureUI;->setDualViewPreviewSwapLayoutPosition(FFFF)V

    .line 237
    :goto_1
    iget-object v0, p0, Lcom/android/camera/DualViewCaptureUI;->mDualViewPreviewSwapButton:Landroid/widget/ImageButton;

    new-instance v1, Lcom/android/camera/DualViewCaptureUI$2;

    invoke-direct {v1, p0}, Lcom/android/camera/DualViewCaptureUI$2;-><init>(Lcom/android/camera/DualViewCaptureUI;)V

    invoke-virtual {v0, v1}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 272
    iget-object v0, p0, Lcom/android/camera/DualViewCaptureUI;->mInflator:Landroid/view/LayoutInflater;

    const v1, 0x7f0c002c

    iget-object v3, p0, Lcom/android/camera/DualViewCaptureUI;->mParent:Landroid/widget/FrameLayout;

    invoke-virtual {v0, v1, v3, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    .line 273
    iget-object v0, p0, Lcom/android/camera/DualViewCaptureUI;->mParent:Landroid/widget/FrameLayout;

    const v1, 0x7f090119

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lcom/android/camera/DualViewCaptureUI;->mDualViewBottomLayout:Landroid/widget/LinearLayout;

    .line 275
    invoke-static {}, Lcom/android/camera/util/CameraUtil;->isRtl()Z

    move-result v1

    if-eqz v1, :cond_5

    const/high16 v1, -0x3c390000    # -398.0f

    goto :goto_2

    :cond_5
    const/high16 v1, 0x41900000    # 18.0f

    :goto_2
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setX(F)V

    .line 277
    iget-object v0, p0, Lcom/android/camera/DualViewCaptureUI;->mDualViewBottomLayout:Landroid/widget/LinearLayout;

    const v1, 0x44a72000    # 1337.0f

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setY(F)V

    .line 278
    iget-object v0, p0, Lcom/android/camera/DualViewCaptureUI;->mParent:Landroid/widget/FrameLayout;

    const v1, 0x7f0900a9

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageButton;

    iput-object v0, p0, Lcom/android/camera/DualViewCaptureUI;->mDualViewLayoutSwapButton:Landroid/widget/ImageButton;

    .line 279
    new-instance v1, Lcom/android/camera/DualViewCaptureUI$3;

    invoke-direct {v1, p0}, Lcom/android/camera/DualViewCaptureUI$3;-><init>(Lcom/android/camera/DualViewCaptureUI;)V

    invoke-virtual {v0, v1}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method public isTouchingSmallView(FF)Z
    .locals 2

    .line 677
    iget v0, p0, Lcom/android/camera/DualViewCaptureUI;->mSmallViewCurrentLeft:F

    cmpg-float v0, p1, v0

    const/4 v1, 0x0

    if-gez v0, :cond_0

    return v1

    .line 679
    :cond_0
    iget v0, p0, Lcom/android/camera/DualViewCaptureUI;->mSmallViewCurrentRight:F

    cmpl-float p1, p1, v0

    if-lez p1, :cond_1

    return v1

    .line 681
    :cond_1
    iget p1, p0, Lcom/android/camera/DualViewCaptureUI;->mSmallViewCurrentTop:F

    cmpg-float p1, p2, p1

    if-gez p1, :cond_2

    return v1

    .line 683
    :cond_2
    iget p0, p0, Lcom/android/camera/DualViewCaptureUI;->mSmallViewCurrentBottom:F

    cmpl-float p0, p2, p0

    if-lez p0, :cond_3

    return v1

    :cond_3
    const/4 p0, 0x1

    return p0
.end method

.method public onPause()V
    .locals 0

    .line 0
    return-void
.end method

.method public onResume()V
    .locals 0

    .line 0
    return-void
.end method

.method public onScale(Landroid/view/ScaleGestureDetector;)Z
    .locals 0

    .line 484
    iget-object p0, p0, Lcom/android/camera/DualViewCaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getCurrentModule()Lcom/android/camera/CaptureModule;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/camera/CaptureModule;->getCaptureUI()Lcom/android/camera/CaptureUI;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/camera/CaptureUI;->getZoomRender()Lcom/android/camera/ui/ZoomRenderer;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/android/camera/ui/ZoomRenderer;->onScale(Landroid/view/ScaleGestureDetector;)Z

    move-result p0

    return p0
.end method

.method public onScaleBegin(Landroid/view/ScaleGestureDetector;)Z
    .locals 0

    .line 489
    iget-object p0, p0, Lcom/android/camera/DualViewCaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getCurrentModule()Lcom/android/camera/CaptureModule;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/camera/CaptureModule;->getCaptureUI()Lcom/android/camera/CaptureUI;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/camera/CaptureUI;->getZoomRender()Lcom/android/camera/ui/ZoomRenderer;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/android/camera/ui/ZoomRenderer;->onScaleBegin(Landroid/view/ScaleGestureDetector;)Z

    move-result p0

    return p0
.end method

.method public onScaleEnd(Landroid/view/ScaleGestureDetector;)V
    .locals 1

    .line 494
    iget-object v0, p0, Lcom/android/camera/DualViewCaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCurrentModule()Lcom/android/camera/CaptureModule;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/CaptureModule;->getCaptureUI()Lcom/android/camera/CaptureUI;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/CaptureUI;->getZoomRender()Lcom/android/camera/ui/ZoomRenderer;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/android/camera/ui/ZoomRenderer;->onScaleEnd(Landroid/view/ScaleGestureDetector;)V

    .line 495
    iget-object p0, p0, Lcom/android/camera/DualViewCaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/camera/CaptureUI;->unlockAFAE()V

    return-void
.end method

.method protected removePrivateUI()V
    .locals 2

    const-string v0, "MOTOCAM_DualViewCaptureUI"

    const-string v1, "[DualView] removePrivateUI "

    .line 404
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 405
    iget-object v0, p0, Lcom/android/camera/DualViewCaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    new-instance v1, Lcom/android/camera/DualViewCaptureUI$5;

    invoke-direct {v1, p0}, Lcom/android/camera/DualViewCaptureUI$5;-><init>(Lcom/android/camera/DualViewCaptureUI;)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public setDualViewPreviewSwapButtonVisibility(Z)V
    .locals 0

    .line 170
    iget-object p0, p0, Lcom/android/camera/DualViewCaptureUI;->mDualViewPreviewSwapButton:Landroid/widget/ImageButton;

    if-eqz p0, :cond_1

    if-eqz p1, :cond_0

    const/4 p1, 0x0

    goto :goto_0

    :cond_0
    const/16 p1, 0x8

    .line 171
    :goto_0
    invoke-virtual {p0, p1}, Landroid/widget/ImageButton;->setVisibility(I)V

    :cond_1
    return-void
.end method

.method public setDualViewPreviewSwapVisible(Z)V
    .locals 0

    .line 373
    iget-object p0, p0, Lcom/android/camera/DualViewCaptureUI;->mDualViewPreviewSwapLayout:Landroid/widget/LinearLayout;

    if-eqz p0, :cond_1

    if-eqz p1, :cond_0

    const/4 p1, 0x0

    goto :goto_0

    :cond_0
    const/16 p1, 0x8

    .line 374
    :goto_0
    invoke-virtual {p0, p1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    :cond_1
    return-void
.end method

.method public unInit()V
    .locals 2

    const-string v0, "MOTOCAM_DualViewCaptureUI"

    const-string v1, "[DualView] unInit"

    .line 140
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 141
    iget-object v0, p0, Lcom/android/camera/DualViewCaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCurrentModule()Lcom/android/camera/CaptureModule;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/CaptureModule;->getCaptureUI()Lcom/android/camera/CaptureUI;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/CaptureUI;->getTextureView()Lcom/android/camera/ui/RoundTextureView;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 142
    iget-object v0, p0, Lcom/android/camera/DualViewCaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCurrentModule()Lcom/android/camera/CaptureModule;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/CaptureModule;->getCaptureUI()Lcom/android/camera/CaptureUI;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/CaptureUI;->getTextureView()Lcom/android/camera/ui/RoundTextureView;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/TextureView;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 145
    :cond_0
    invoke-virtual {p0}, Lcom/android/camera/DualViewCaptureUI;->removePrivateUI()V

    return-void
.end method
