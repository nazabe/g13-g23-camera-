.class public Lcom/android/camera/CameraUI;
.super Ljava/lang/Object;
.source "CameraUI.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "CAM_CameraUI"


# instance fields
.field private mActivity:Lcom/android/camera/CameraActivity;

.field private mControlPanel:Lcom/android/camera/ui/ControlPanel;

.field private mFlashIconX:F

.field private mHdrIconX:F

.field private mLevelerView:Lcom/android/camera/ui/LevelerView;

.field private mMenuStart:F

.field private mMenuTopMargin:I

.field private mOffset:I

.field private mPreLineView:Lcom/android/camera/ui/PreviewLineView;

.field private mRLT:F

.field private mRealScreenPoint:Landroid/graphics/Point;

.field private mScreenHeight:F

.field private mScreenWidth:F

.field private mTopBar:Landroid/widget/FrameLayout;

.field private mTopMenuWidthUsed:F


# direct methods
.method public constructor <init>(Lcom/android/camera/CameraActivity;)V
    .locals 2

    .line 64
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 48
    iput v0, p0, Lcom/android/camera/CameraUI;->mScreenWidth:F

    .line 49
    iput v0, p0, Lcom/android/camera/CameraUI;->mScreenHeight:F

    .line 50
    new-instance v1, Landroid/graphics/Point;

    invoke-direct {v1}, Landroid/graphics/Point;-><init>()V

    iput-object v1, p0, Lcom/android/camera/CameraUI;->mRealScreenPoint:Landroid/graphics/Point;

    .line 51
    iput v0, p0, Lcom/android/camera/CameraUI;->mMenuStart:F

    .line 52
    iput v0, p0, Lcom/android/camera/CameraUI;->mTopMenuWidthUsed:F

    .line 56
    iput v0, p0, Lcom/android/camera/CameraUI;->mHdrIconX:F

    .line 57
    iput v0, p0, Lcom/android/camera/CameraUI;->mFlashIconX:F

    const/4 v0, 0x0

    .line 58
    iput v0, p0, Lcom/android/camera/CameraUI;->mMenuTopMargin:I

    .line 59
    iput v0, p0, Lcom/android/camera/CameraUI;->mOffset:I

    .line 65
    iput-object p1, p0, Lcom/android/camera/CameraUI;->mActivity:Lcom/android/camera/CameraActivity;

    .line 66
    invoke-virtual {p1}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const v1, 0x7f0704a6

    invoke-virtual {p1, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p1

    iput p1, p0, Lcom/android/camera/CameraUI;->mMenuTopMargin:I

    .line 67
    iget-object p1, p0, Lcom/android/camera/CameraUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {p1}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const v1, 0x7f07018e

    invoke-virtual {p1, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p1

    iput p1, p0, Lcom/android/camera/CameraUI;->mOffset:I

    .line 68
    iget-object p1, p0, Lcom/android/camera/CameraUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {p1}, Lcom/android/camera/CameraActivity;->getRootView()Landroid/widget/FrameLayout;

    move-result-object p1

    const v1, 0x7f0900a3

    invoke-virtual {p1, v1}, Landroid/widget/FrameLayout;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/FrameLayout;

    iput-object p1, p0, Lcom/android/camera/CameraUI;->mTopBar:Landroid/widget/FrameLayout;

    .line 69
    invoke-virtual {p1, v0}, Landroid/widget/FrameLayout;->setVisibility(I)V

    .line 70
    iget-object p1, p0, Lcom/android/camera/CameraUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {p1}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const v0, 0x7f12095b

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result p1

    iput p1, p0, Lcom/android/camera/CameraUI;->mRLT:F

    .line 71
    iget-object p1, p0, Lcom/android/camera/CameraUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {p1}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const v0, 0x7f0704a2

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p1

    int-to-float p1, p1

    iput p1, p0, Lcom/android/camera/CameraUI;->mMenuStart:F

    .line 72
    new-instance p1, Landroid/util/DisplayMetrics;

    invoke-direct {p1}, Landroid/util/DisplayMetrics;-><init>()V

    .line 73
    iget-object v0, p0, Lcom/android/camera/CameraUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Landroid/app/Activity;->getWindowManager()Landroid/view/WindowManager;

    move-result-object v0

    invoke-interface {v0}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/view/Display;->getMetrics(Landroid/util/DisplayMetrics;)V

    .line 74
    iget v0, p1, Landroid/util/DisplayMetrics;->widthPixels:I

    int-to-float v0, v0

    iput v0, p0, Lcom/android/camera/CameraUI;->mScreenWidth:F

    .line 75
    iget p1, p1, Landroid/util/DisplayMetrics;->heightPixels:I

    int-to-float p1, p1

    iput p1, p0, Lcom/android/camera/CameraUI;->mScreenHeight:F

    .line 76
    iget-object p1, p0, Lcom/android/camera/CameraUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {p1}, Landroid/app/Activity;->getWindowManager()Landroid/view/WindowManager;

    move-result-object p1

    invoke-interface {p1}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object p1

    iget-object v0, p0, Lcom/android/camera/CameraUI;->mRealScreenPoint:Landroid/graphics/Point;

    invoke-virtual {p1, v0}, Landroid/view/Display;->getRealSize(Landroid/graphics/Point;)V

    .line 77
    iget p1, p0, Lcom/android/camera/CameraUI;->mScreenWidth:F

    iget v0, p0, Lcom/android/camera/CameraUI;->mMenuStart:F

    const/high16 v1, 0x40000000    # 2.0f

    mul-float/2addr v0, v1

    sub-float/2addr p1, v0

    iget-object v0, p0, Lcom/android/camera/CameraUI;->mActivity:Lcom/android/camera/CameraActivity;

    .line 78
    invoke-virtual {v0}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f070091

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v0

    int-to-float v0, v0

    sub-float/2addr p1, v0

    iput p1, p0, Lcom/android/camera/CameraUI;->mTopMenuWidthUsed:F

    return-void
.end method

.method static synthetic access$000(Lcom/android/camera/CameraUI;)Landroid/widget/FrameLayout;
    .locals 0

    .line 44
    iget-object p0, p0, Lcom/android/camera/CameraUI;->mTopBar:Landroid/widget/FrameLayout;

    return-object p0
.end method

.method static synthetic access$100(Lcom/android/camera/CameraUI;)Lcom/android/camera/CameraActivity;
    .locals 0

    .line 44
    iget-object p0, p0, Lcom/android/camera/CameraUI;->mActivity:Lcom/android/camera/CameraActivity;

    return-object p0
.end method

.method static synthetic access$200(Lcom/android/camera/CameraUI;)F
    .locals 0

    .line 44
    iget p0, p0, Lcom/android/camera/CameraUI;->mTopMenuWidthUsed:F

    return p0
.end method

.method static synthetic access$300(Lcom/android/camera/CameraUI;)F
    .locals 0

    .line 44
    iget p0, p0, Lcom/android/camera/CameraUI;->mRLT:F

    return p0
.end method

.method static synthetic access$400(Lcom/android/camera/CameraUI;)F
    .locals 0

    .line 44
    iget p0, p0, Lcom/android/camera/CameraUI;->mMenuStart:F

    return p0
.end method

.method static synthetic access$502(Lcom/android/camera/CameraUI;F)F
    .locals 0

    .line 44
    iput p1, p0, Lcom/android/camera/CameraUI;->mFlashIconX:F

    return p1
.end method

.method static synthetic access$602(Lcom/android/camera/CameraUI;F)F
    .locals 0

    .line 44
    iput p1, p0, Lcom/android/camera/CameraUI;->mHdrIconX:F

    return p1
.end method

.method static synthetic access$700(Lcom/android/camera/CameraUI;)Lcom/android/camera/ui/PreviewLineView;
    .locals 0

    .line 44
    iget-object p0, p0, Lcom/android/camera/CameraUI;->mPreLineView:Lcom/android/camera/ui/PreviewLineView;

    return-object p0
.end method

.method static synthetic access$702(Lcom/android/camera/CameraUI;Lcom/android/camera/ui/PreviewLineView;)Lcom/android/camera/ui/PreviewLineView;
    .locals 0

    .line 44
    iput-object p1, p0, Lcom/android/camera/CameraUI;->mPreLineView:Lcom/android/camera/ui/PreviewLineView;

    return-object p1
.end method

.method static synthetic access$800(Lcom/android/camera/CameraUI;)Lcom/android/camera/ui/ControlPanel;
    .locals 0

    .line 44
    iget-object p0, p0, Lcom/android/camera/CameraUI;->mControlPanel:Lcom/android/camera/ui/ControlPanel;

    return-object p0
.end method

.method static synthetic access$802(Lcom/android/camera/CameraUI;Lcom/android/camera/ui/ControlPanel;)Lcom/android/camera/ui/ControlPanel;
    .locals 0

    .line 44
    iput-object p1, p0, Lcom/android/camera/CameraUI;->mControlPanel:Lcom/android/camera/ui/ControlPanel;

    return-object p1
.end method


# virtual methods
.method public clearTopBarContainer()V
    .locals 2

    .line 171
    iget-object v0, p0, Lcom/android/camera/CameraUI;->mTopBar:Landroid/widget/FrameLayout;

    if-eqz v0, :cond_0

    .line 172
    iget-object v0, p0, Lcom/android/camera/CameraUI;->mActivity:Lcom/android/camera/CameraActivity;

    new-instance v1, Lcom/android/camera/CameraUI$3;

    invoke-direct {v1, p0}, Lcom/android/camera/CameraUI$3;-><init>(Lcom/android/camera/CameraUI;)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    :cond_0
    return-void
.end method

.method public clearTopIconForFlash()V
    .locals 5

    .line 223
    iget-object v0, p0, Lcom/android/camera/CameraUI;->mTopBar:Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getChildCount()I

    move-result v0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_1

    .line 225
    iget-object v2, p0, Lcom/android/camera/CameraUI;->mTopBar:Landroid/widget/FrameLayout;

    invoke-virtual {v2, v1}, Landroid/widget/FrameLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    .line 226
    instance-of v3, v2, Lcom/android/camera/ui/FlashSwitcher;

    if-nez v3, :cond_0

    .line 227
    iget-object v3, p0, Lcom/android/camera/CameraUI;->mActivity:Lcom/android/camera/CameraActivity;

    new-instance v4, Lcom/android/camera/CameraUI$7;

    invoke-direct {v4, p0, v2}, Lcom/android/camera/CameraUI$7;-><init>(Lcom/android/camera/CameraUI;Landroid/view/View;)V

    invoke-virtual {v3, v4}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method public clearTopIconForHDR()V
    .locals 5

    .line 208
    iget-object v0, p0, Lcom/android/camera/CameraUI;->mTopBar:Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getChildCount()I

    move-result v0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_1

    .line 210
    iget-object v2, p0, Lcom/android/camera/CameraUI;->mTopBar:Landroid/widget/FrameLayout;

    invoke-virtual {v2, v1}, Landroid/widget/FrameLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    .line 211
    instance-of v3, v2, Lcom/android/camera/ui/HDRSwitcher;

    if-nez v3, :cond_0

    .line 212
    iget-object v3, p0, Lcom/android/camera/CameraUI;->mActivity:Lcom/android/camera/CameraActivity;

    new-instance v4, Lcom/android/camera/CameraUI$6;

    invoke-direct {v4, p0, v2}, Lcom/android/camera/CameraUI$6;-><init>(Lcom/android/camera/CameraUI;Landroid/view/View;)V

    invoke-virtual {v3, v4}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method public createPreviewLine(ILjava/lang/String;FF)V
    .locals 8

    .line 511
    iget-object v0, p0, Lcom/android/camera/CameraUI;->mActivity:Lcom/android/camera/CameraActivity;

    new-instance v7, Lcom/android/camera/CameraUI$16;

    move-object v1, v7

    move-object v2, p0

    move-object v3, p2

    move v4, p3

    move v5, p4

    move v6, p1

    invoke-direct/range {v1 .. v6}, Lcom/android/camera/CameraUI$16;-><init>(Lcom/android/camera/CameraUI;Ljava/lang/String;FFI)V

    invoke-virtual {v0, v7}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public fitTopBarMenu(Landroid/view/View;F)V
    .locals 2

    .line 90
    iget-object v0, p0, Lcom/android/camera/CameraUI;->mTopBar:Landroid/widget/FrameLayout;

    if-eqz v0, :cond_0

    .line 91
    iget-object v0, p0, Lcom/android/camera/CameraUI;->mActivity:Lcom/android/camera/CameraActivity;

    new-instance v1, Lcom/android/camera/CameraUI$1;

    invoke-direct {v1, p0, p1, p2}, Lcom/android/camera/CameraUI$1;-><init>(Lcom/android/camera/CameraUI;Landroid/view/View;F)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 110
    :cond_0
    instance-of p2, p1, Lcom/android/camera/ui/Rotatable;

    if-eqz p2, :cond_2

    .line 111
    iget-object p2, p0, Lcom/android/camera/CameraUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {p2}, Lcom/android/camera/CameraActivity;->isCaptureIntent()Z

    move-result p2

    if-eqz p2, :cond_1

    iget-object p2, p0, Lcom/android/camera/CameraUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-static {p2}, Lcom/android/camera/util/CameraUtil;->isCameraInFloatWindow(Landroid/content/Context;)Z

    move-result p2

    if-eqz p2, :cond_1

    return-void

    .line 112
    :cond_1
    check-cast p1, Lcom/android/camera/ui/Rotatable;

    iget-object p0, p0, Lcom/android/camera/CameraUI;->mActivity:Lcom/android/camera/CameraActivity;

    iget p0, p0, Lcom/android/camera/CameraActivity;->mLastRawOrientation:I

    const/4 p2, 0x0

    invoke-interface {p1, p0, p2}, Lcom/android/camera/ui/Rotatable;->setOrientation(IZ)V

    :cond_2
    return-void
.end method

.method public fitTopBarMenu(Ljava/util/List;)V
    .locals 16
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/view/View;",
            ">;)V"
        }
    .end annotation

    move-object/from16 v6, p0

    move-object/from16 v7, p1

    const/4 v0, 0x0

    const/4 v9, 0x0

    .line 117
    :goto_0
    invoke-interface/range {p1 .. p1}, Ljava/util/List;->size()I

    move-result v1

    const/4 v10, 0x1

    if-ge v0, v1, :cond_1

    .line 118
    invoke-interface {v7, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/View;

    .line 119
    instance-of v1, v1, Lcom/android/camera/ui/SpecialCameraPopup;

    if-eqz v1, :cond_0

    move v9, v10

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 123
    :cond_1
    iget-object v0, v6, Lcom/android/camera/CameraUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCurrentModule()Lcom/android/camera/CaptureModule;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/CaptureModule;->isShowModeVisible()Z

    move-result v11

    if-nez v11, :cond_3

    if-nez v9, :cond_2

    goto :goto_1

    .line 128
    :cond_2
    invoke-interface/range {p1 .. p1}, Ljava/util/List;->size()I

    move-result v0

    sub-int/2addr v0, v10

    goto :goto_2

    .line 126
    :cond_3
    :goto_1
    invoke-interface/range {p1 .. p1}, Ljava/util/List;->size()I

    move-result v0

    :goto_2
    move v12, v0

    const/4 v0, 0x0

    const/4 v13, 0x0

    .line 131
    :goto_3
    invoke-interface/range {p1 .. p1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v13, v1, :cond_7

    .line 132
    invoke-interface {v7, v13}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    move-object v14, v1

    check-cast v14, Landroid/view/View;

    .line 133
    instance-of v1, v14, Lcom/android/camera/ui/SpecialCameraPopup;

    if-eqz v1, :cond_4

    if-nez v11, :cond_4

    if-eqz v9, :cond_4

    const/4 v0, -0x1

    :cond_4
    move v15, v0

    add-int v0, v13, v15

    int-to-float v0, v0

    add-int/lit8 v1, v12, -0x1

    int-to-float v1, v1

    div-float v4, v0, v1

    .line 138
    iget v0, v6, Lcom/android/camera/CameraUI;->mTopMenuWidthUsed:F

    mul-float/2addr v0, v4

    iget v1, v6, Lcom/android/camera/CameraUI;->mRLT:F

    mul-float/2addr v0, v1

    iget v2, v6, Lcom/android/camera/CameraUI;->mMenuStart:F

    mul-float/2addr v2, v1

    add-float v3, v0, v2

    .line 140
    iget-object v5, v6, Lcom/android/camera/CameraUI;->mActivity:Lcom/android/camera/CameraActivity;

    new-instance v2, Lcom/android/camera/CameraUI$2;

    move-object v0, v2

    move-object/from16 v1, p0

    move-object v10, v2

    move-object v2, v14

    move-object v8, v5

    move v5, v11

    invoke-direct/range {v0 .. v5}, Lcom/android/camera/CameraUI$2;-><init>(Lcom/android/camera/CameraUI;Landroid/view/View;FFZ)V

    invoke-virtual {v8, v10}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 160
    instance-of v0, v14, Lcom/android/camera/ui/Rotatable;

    if-eqz v0, :cond_6

    .line 161
    iget-object v0, v6, Lcom/android/camera/CameraUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->isCaptureIntent()Z

    move-result v0

    if-eqz v0, :cond_5

    iget-object v0, v6, Lcom/android/camera/CameraUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-static {v0}, Lcom/android/camera/util/CameraUtil;->isCameraInFloatWindow(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_5

    return-void

    .line 162
    :cond_5
    check-cast v14, Lcom/android/camera/ui/Rotatable;

    iget-object v0, v6, Lcom/android/camera/CameraUI;->mActivity:Lcom/android/camera/CameraActivity;

    iget v0, v0, Lcom/android/camera/CameraActivity;->mLastRawOrientation:I

    const/4 v1, 0x0

    invoke-interface {v14, v0, v1}, Lcom/android/camera/ui/Rotatable;->setOrientation(IZ)V

    goto :goto_4

    :cond_6
    const/4 v1, 0x0

    :goto_4
    add-int/lit8 v13, v13, 0x1

    move v0, v15

    const/4 v10, 0x1

    goto :goto_3

    :cond_7
    return-void
.end method

.method public getControlPanelBottom()I
    .locals 0

    .line 622
    iget-object p0, p0, Lcom/android/camera/CameraUI;->mControlPanel:Lcom/android/camera/ui/ControlPanel;

    if-eqz p0, :cond_0

    .line 623
    invoke-virtual {p0}, Lcom/android/camera/ui/ControlPanel;->getCurrentBottom()I

    move-result p0

    return p0

    :cond_0
    const/4 p0, -0x1

    return p0
.end method

.method public getControlPanelLeft()I
    .locals 0

    .line 601
    iget-object p0, p0, Lcom/android/camera/CameraUI;->mControlPanel:Lcom/android/camera/ui/ControlPanel;

    if-eqz p0, :cond_0

    .line 602
    invoke-virtual {p0}, Lcom/android/camera/ui/ControlPanel;->getCurrentLeft()I

    move-result p0

    return p0

    :cond_0
    const/4 p0, -0x1

    return p0
.end method

.method public getControlPanelRight()I
    .locals 0

    .line 608
    iget-object p0, p0, Lcom/android/camera/CameraUI;->mControlPanel:Lcom/android/camera/ui/ControlPanel;

    if-eqz p0, :cond_0

    .line 609
    invoke-virtual {p0}, Lcom/android/camera/ui/ControlPanel;->getCurrentRight()I

    move-result p0

    return p0

    :cond_0
    const/4 p0, -0x1

    return p0
.end method

.method public getControlPanelTop()I
    .locals 0

    .line 615
    iget-object p0, p0, Lcom/android/camera/CameraUI;->mControlPanel:Lcom/android/camera/ui/ControlPanel;

    if-eqz p0, :cond_0

    .line 616
    invoke-virtual {p0}, Lcom/android/camera/ui/ControlPanel;->getCurrentTop()I

    move-result p0

    return p0

    :cond_0
    const/4 p0, -0x1

    return p0
.end method

.method public getFlashIconX()F
    .locals 0

    .line 396
    iget p0, p0, Lcom/android/camera/CameraUI;->mFlashIconX:F

    return p0
.end method

.method public getFlashSwitcherView()Landroid/view/View;
    .locals 4

    .line 427
    iget-object v0, p0, Lcom/android/camera/CameraUI;->mTopBar:Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getChildCount()I

    move-result v0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_1

    .line 429
    iget-object v2, p0, Lcom/android/camera/CameraUI;->mTopBar:Landroid/widget/FrameLayout;

    invoke-virtual {v2, v1}, Landroid/widget/FrameLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    .line 430
    instance-of v3, v2, Lcom/android/camera/ui/FlashSwitcher;

    if-eqz v3, :cond_0

    return-object v2

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method public getHDRView()Landroid/view/View;
    .locals 4

    .line 416
    iget-object v0, p0, Lcom/android/camera/CameraUI;->mTopBar:Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getChildCount()I

    move-result v0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_1

    .line 418
    iget-object v2, p0, Lcom/android/camera/CameraUI;->mTopBar:Landroid/widget/FrameLayout;

    invoke-virtual {v2, v1}, Landroid/widget/FrameLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    .line 419
    instance-of v3, v2, Lcom/android/camera/ui/HDRSwitcher;

    if-eqz v3, :cond_0

    return-object v2

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method public getHdrIconX()F
    .locals 0

    .line 392
    iget p0, p0, Lcom/android/camera/CameraUI;->mHdrIconX:F

    return p0
.end method

.method public getRealScreenHeight()I
    .locals 0

    .line 412
    iget-object p0, p0, Lcom/android/camera/CameraUI;->mRealScreenPoint:Landroid/graphics/Point;

    iget p0, p0, Landroid/graphics/Point;->y:I

    return p0
.end method

.method public getRealScreenWidth()I
    .locals 0

    .line 408
    iget-object p0, p0, Lcom/android/camera/CameraUI;->mRealScreenPoint:Landroid/graphics/Point;

    iget p0, p0, Landroid/graphics/Point;->x:I

    return p0
.end method

.method public getScreenHeight()F
    .locals 0

    .line 404
    iget p0, p0, Lcom/android/camera/CameraUI;->mScreenHeight:F

    return p0
.end method

.method public getScreenWidth()F
    .locals 0

    .line 400
    iget p0, p0, Lcom/android/camera/CameraUI;->mScreenWidth:F

    return p0
.end method

.method public hideControlPanel()Z
    .locals 1

    .line 573
    iget-object v0, p0, Lcom/android/camera/CameraUI;->mControlPanel:Lcom/android/camera/ui/ControlPanel;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/android/camera/ui/ControlPanel;->isControlPanelShow()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 574
    iget-object p0, p0, Lcom/android/camera/CameraUI;->mControlPanel:Lcom/android/camera/ui/ControlPanel;

    invoke-virtual {p0}, Lcom/android/camera/ui/ControlPanel;->onSlideViewButtonClick()Z

    move-result p0

    xor-int/lit8 p0, p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public hideFlash()V
    .locals 7

    .line 312
    iget-object v0, p0, Lcom/android/camera/CameraUI;->mTopBar:Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getChildCount()I

    move-result v0

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    if-ge v1, v0, :cond_1

    .line 315
    iget-object v3, p0, Lcom/android/camera/CameraUI;->mTopBar:Landroid/widget/FrameLayout;

    invoke-virtual {v3, v1}, Landroid/widget/FrameLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    .line 316
    instance-of v4, v3, Lcom/android/camera/ui/FlashSwitcher;

    if-eqz v4, :cond_0

    .line 317
    iget-object v4, p0, Lcom/android/camera/CameraUI;->mActivity:Lcom/android/camera/CameraActivity;

    new-instance v5, Lcom/android/camera/CameraUI$10;

    invoke-direct {v5, p0, v3}, Lcom/android/camera/CameraUI$10;-><init>(Lcom/android/camera/CameraUI;Landroid/view/View;)V

    invoke-virtual {v4, v5}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    goto :goto_1

    :cond_0
    int-to-float v4, v2

    add-int/lit8 v5, v0, -0x2

    int-to-float v5, v5

    div-float/2addr v4, v5

    .line 325
    iget-object v5, p0, Lcom/android/camera/CameraUI;->mActivity:Lcom/android/camera/CameraActivity;

    new-instance v6, Lcom/android/camera/CameraUI$11;

    invoke-direct {v6, p0, v3, v4}, Lcom/android/camera/CameraUI$11;-><init>(Lcom/android/camera/CameraUI;Landroid/view/View;F)V

    invoke-virtual {v5, v6}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    add-int/lit8 v2, v2, 0x1

    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method public hideHDR()V
    .locals 7

    .line 182
    iget-object v0, p0, Lcom/android/camera/CameraUI;->mTopBar:Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getChildCount()I

    move-result v0

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    if-ge v1, v0, :cond_1

    .line 185
    iget-object v3, p0, Lcom/android/camera/CameraUI;->mTopBar:Landroid/widget/FrameLayout;

    invoke-virtual {v3, v1}, Landroid/widget/FrameLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    .line 186
    instance-of v4, v3, Lcom/android/camera/ui/HDRSwitcher;

    if-eqz v4, :cond_0

    .line 187
    iget-object v4, p0, Lcom/android/camera/CameraUI;->mActivity:Lcom/android/camera/CameraActivity;

    new-instance v5, Lcom/android/camera/CameraUI$4;

    invoke-direct {v5, p0, v3}, Lcom/android/camera/CameraUI$4;-><init>(Lcom/android/camera/CameraUI;Landroid/view/View;)V

    invoke-virtual {v4, v5}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    goto :goto_1

    :cond_0
    int-to-float v4, v2

    add-int/lit8 v5, v0, -0x2

    int-to-float v5, v5

    div-float/2addr v4, v5

    .line 195
    iget-object v5, p0, Lcom/android/camera/CameraUI;->mActivity:Lcom/android/camera/CameraActivity;

    new-instance v6, Lcom/android/camera/CameraUI$5;

    invoke-direct {v6, p0, v3, v4}, Lcom/android/camera/CameraUI$5;-><init>(Lcom/android/camera/CameraUI;Landroid/view/View;F)V

    invoke-virtual {v5, v6}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    add-int/lit8 v2, v2, 0x1

    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method public isControlPanelShow()Z
    .locals 0

    .line 580
    iget-object p0, p0, Lcom/android/camera/CameraUI;->mControlPanel:Lcom/android/camera/ui/ControlPanel;

    if-eqz p0, :cond_0

    .line 581
    invoke-virtual {p0}, Lcom/android/camera/ui/ControlPanel;->isControlPanelShow()Z

    move-result p0

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public isControlPanelShowInDelayedState()Z
    .locals 0

    .line 587
    iget-object p0, p0, Lcom/android/camera/CameraUI;->mControlPanel:Lcom/android/camera/ui/ControlPanel;

    if-eqz p0, :cond_0

    .line 588
    invoke-virtual {p0}, Lcom/android/camera/ui/ControlPanel;->isControlPanelShowInDelayedState()Z

    move-result p0

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public isTouchingCtrlPanelSetting(II)Z
    .locals 0

    .line 594
    iget-object p0, p0, Lcom/android/camera/CameraUI;->mControlPanel:Lcom/android/camera/ui/ControlPanel;

    if-eqz p0, :cond_0

    .line 595
    invoke-virtual {p0, p1, p2}, Lcom/android/camera/ui/ControlPanel;->isTouchingCtrlPanelSetting(II)Z

    move-result p0

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public onSlideViewButtonClick()V
    .locals 1

    .line 566
    iget-object v0, p0, Lcom/android/camera/CameraUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCurrentModule()Lcom/android/camera/CaptureModule;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/CaptureModule;->isTakingPicture()Z

    move-result v0

    if-nez v0, :cond_0

    .line 567
    invoke-virtual {p0}, Lcom/android/camera/CameraUI;->updateControlPanel()V

    .line 568
    iget-object p0, p0, Lcom/android/camera/CameraUI;->mControlPanel:Lcom/android/camera/ui/ControlPanel;

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Lcom/android/camera/ui/ControlPanel;->onSlideViewButtonClick()Z

    :cond_0
    return-void
.end method

.method public reStart()V
    .locals 2

    .line 543
    iget-object v0, p0, Lcom/android/camera/CameraUI;->mTopBar:Landroid/widget/FrameLayout;

    if-eqz v0, :cond_0

    iget-object v1, p0, Lcom/android/camera/CameraUI;->mActivity:Lcom/android/camera/CameraActivity;

    if-eqz v1, :cond_0

    .line 544
    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/widget/FrameLayout$LayoutParams;

    .line 545
    iget v1, p0, Lcom/android/camera/CameraUI;->mMenuTopMargin:I

    iput v1, v0, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    .line 546
    iget-object p0, p0, Lcom/android/camera/CameraUI;->mTopBar:Landroid/widget/FrameLayout;

    invoke-virtual {p0, v0}, Landroid/widget/FrameLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    :cond_0
    return-void
.end method

.method public setLevelerViewAngle(I)V
    .locals 2

    .line 506
    iget-object v0, p0, Lcom/android/camera/CameraUI;->mLevelerView:Lcom/android/camera/ui/LevelerView;

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/android/camera/CameraUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getRootView()Landroid/widget/FrameLayout;

    move-result-object v0

    const v1, 0x7f09029b

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/android/camera/ui/LevelerView;

    iput-object v0, p0, Lcom/android/camera/CameraUI;->mLevelerView:Lcom/android/camera/ui/LevelerView;

    .line 507
    :cond_0
    iget-object p0, p0, Lcom/android/camera/CameraUI;->mLevelerView:Lcom/android/camera/ui/LevelerView;

    if-eqz p0, :cond_1

    invoke-virtual {p0, p1}, Lcom/android/camera/ui/LevelerView;->setLineAngle(I)V

    :cond_1
    return-void
.end method

.method public setLevelerViewOrientation(I)V
    .locals 2

    .line 496
    iget-object v0, p0, Lcom/android/camera/CameraUI;->mLevelerView:Lcom/android/camera/ui/LevelerView;

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/android/camera/CameraUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getRootView()Landroid/widget/FrameLayout;

    move-result-object v0

    const v1, 0x7f09029b

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/android/camera/ui/LevelerView;

    iput-object v0, p0, Lcom/android/camera/CameraUI;->mLevelerView:Lcom/android/camera/ui/LevelerView;

    .line 497
    :cond_0
    iget-object p0, p0, Lcom/android/camera/CameraUI;->mLevelerView:Lcom/android/camera/ui/LevelerView;

    if-eqz p0, :cond_1

    invoke-virtual {p0, p1}, Lcom/android/camera/ui/LevelerView;->setOrientation(I)V

    :cond_1
    return-void
.end method

.method public setLevelerViewVisible(Z)V
    .locals 2

    .line 487
    iget-object v0, p0, Lcom/android/camera/CameraUI;->mLevelerView:Lcom/android/camera/ui/LevelerView;

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/android/camera/CameraUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getRootView()Landroid/widget/FrameLayout;

    move-result-object v0

    const v1, 0x7f09029b

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/android/camera/ui/LevelerView;

    iput-object v0, p0, Lcom/android/camera/CameraUI;->mLevelerView:Lcom/android/camera/ui/LevelerView;

    :cond_0
    if-eqz p1, :cond_1

    .line 489
    iget-object p0, p0, Lcom/android/camera/CameraUI;->mLevelerView:Lcom/android/camera/ui/LevelerView;

    if-eqz p0, :cond_2

    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Landroid/view/View;->setVisibility(I)V

    goto :goto_0

    .line 491
    :cond_1
    iget-object p0, p0, Lcom/android/camera/CameraUI;->mLevelerView:Lcom/android/camera/ui/LevelerView;

    if-eqz p0, :cond_2

    const/16 p1, 0x8

    invoke-virtual {p0, p1}, Landroid/view/View;->setVisibility(I)V

    :cond_2
    :goto_0
    return-void
.end method

.method public setPreLineVisible(Z)V
    .locals 2

    .line 530
    iget-object v0, p0, Lcom/android/camera/CameraUI;->mPreLineView:Lcom/android/camera/ui/PreviewLineView;

    if-nez v0, :cond_0

    return-void

    .line 531
    :cond_0
    iget-object v0, p0, Lcom/android/camera/CameraUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result v0

    const/16 v1, 0x22

    if-lt v0, v1, :cond_1

    return-void

    .line 534
    :cond_1
    iget-object p0, p0, Lcom/android/camera/CameraUI;->mPreLineView:Lcom/android/camera/ui/PreviewLineView;

    if-eqz p1, :cond_2

    const/4 p1, 0x0

    goto :goto_0

    :cond_2
    const/16 p1, 0x8

    :goto_0
    invoke-virtual {p0, p1}, Landroid/view/View;->setVisibility(I)V

    return-void
.end method

.method public setPreviewMargin(II)V
    .locals 2

    .line 537
    iget-object v0, p0, Lcom/android/camera/CameraUI;->mPreLineView:Lcom/android/camera/ui/PreviewLineView;

    if-eqz v0, :cond_0

    .line 538
    iget-object v1, p0, Lcom/android/camera/CameraUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v1}, Lcom/android/camera/CameraActivity;->getScreenWidth()I

    move-result v1

    iget-object p0, p0, Lcom/android/camera/CameraUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getScreenHeight()I

    move-result p0

    invoke-virtual {v0, p1, p2, v1, p0}, Lcom/android/camera/ui/PreviewLineView;->PreviewChanged(IIII)V

    :cond_0
    return-void
.end method

.method public setRegionOfPreview(II)V
    .locals 2

    .line 501
    iget-object v0, p0, Lcom/android/camera/CameraUI;->mLevelerView:Lcom/android/camera/ui/LevelerView;

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/android/camera/CameraUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getRootView()Landroid/widget/FrameLayout;

    move-result-object v0

    const v1, 0x7f09029b

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/android/camera/ui/LevelerView;

    iput-object v0, p0, Lcom/android/camera/CameraUI;->mLevelerView:Lcom/android/camera/ui/LevelerView;

    .line 502
    :cond_0
    iget-object p0, p0, Lcom/android/camera/CameraUI;->mLevelerView:Lcom/android/camera/ui/LevelerView;

    if-eqz p0, :cond_1

    invoke-virtual {p0, p1, p2}, Lcom/android/camera/ui/LevelerView;->setRegionOfPreview(II)V

    :cond_1
    return-void
.end method

.method public setTopBarEnableForVideo(Z)V
    .locals 5

    .line 452
    iget-object v0, p0, Lcom/android/camera/CameraUI;->mTopBar:Landroid/widget/FrameLayout;

    if-nez v0, :cond_0

    return-void

    .line 453
    :cond_0
    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getChildCount()I

    move-result v0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_3

    .line 455
    iget-object v2, p0, Lcom/android/camera/CameraUI;->mTopBar:Landroid/widget/FrameLayout;

    invoke-virtual {v2, v1}, Landroid/widget/FrameLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    .line 456
    instance-of v3, v2, Lcom/android/camera/ui/FlashSwitcher;

    if-eqz v3, :cond_1

    .line 457
    iget-object v2, p0, Lcom/android/camera/CameraUI;->mActivity:Lcom/android/camera/CameraActivity;

    new-instance v3, Lcom/android/camera/CameraUI$13;

    invoke-direct {v3, p0}, Lcom/android/camera/CameraUI$13;-><init>(Lcom/android/camera/CameraUI;)V

    invoke-virtual {v2, v3}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    goto :goto_1

    .line 463
    :cond_1
    instance-of v3, v2, Lcom/android/camera/ui/CameraSettingPopupList;

    if-eqz v3, :cond_2

    .line 464
    iget-object v3, p0, Lcom/android/camera/CameraUI;->mActivity:Lcom/android/camera/CameraActivity;

    new-instance v4, Lcom/android/camera/CameraUI$14;

    invoke-direct {v4, p0, v2, p1}, Lcom/android/camera/CameraUI$14;-><init>(Lcom/android/camera/CameraUI;Landroid/view/View;Z)V

    invoke-virtual {v3, v4}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    goto :goto_1

    .line 471
    :cond_2
    iget-object v3, p0, Lcom/android/camera/CameraUI;->mActivity:Lcom/android/camera/CameraActivity;

    new-instance v4, Lcom/android/camera/CameraUI$15;

    invoke-direct {v4, p0, v2, p1}, Lcom/android/camera/CameraUI$15;-><init>(Lcom/android/camera/CameraUI;Landroid/view/View;Z)V

    invoke-virtual {v3, v4}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_3
    return-void
.end method

.method public setTopBarVisible(Z)V
    .locals 2

    .line 438
    iget-object v0, p0, Lcom/android/camera/CameraUI;->mTopBar:Landroid/widget/FrameLayout;

    if-nez v0, :cond_0

    return-void

    .line 439
    :cond_0
    iget-object v0, p0, Lcom/android/camera/CameraUI;->mActivity:Lcom/android/camera/CameraActivity;

    new-instance v1, Lcom/android/camera/CameraUI$12;

    invoke-direct {v1, p0, p1}, Lcom/android/camera/CameraUI$12;-><init>(Lcom/android/camera/CameraUI;Z)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public showAllTopBarIcon()V
    .locals 9

    .line 238
    iget-object v0, p0, Lcom/android/camera/CameraUI;->mTopBar:Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getChildCount()I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-ne v2, v0, :cond_2

    .line 240
    iget-object v0, p0, Lcom/android/camera/CameraUI;->mTopBar:Landroid/widget/FrameLayout;

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    instance-of v0, v0, Lcom/android/camera/ui/FlashSwitcher;

    if-eqz v0, :cond_1

    .line 241
    invoke-static {}, Lcom/android/camera/util/CameraUtil;->isLanguageRtl()Z

    move-result v0

    if-nez v0, :cond_0

    .line 242
    iget-object v0, p0, Lcom/android/camera/CameraUI;->mTopBar:Landroid/widget/FrameLayout;

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    iget p0, p0, Lcom/android/camera/CameraUI;->mFlashIconX:F

    invoke-virtual {v0, p0}, Landroid/view/View;->setX(F)V

    goto :goto_0

    .line 244
    :cond_0
    iget-object v0, p0, Lcom/android/camera/CameraUI;->mTopBar:Landroid/widget/FrameLayout;

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    iget v1, p0, Lcom/android/camera/CameraUI;->mTopMenuWidthUsed:F

    iget v2, p0, Lcom/android/camera/CameraUI;->mRLT:F

    mul-float/2addr v1, v2

    iget p0, p0, Lcom/android/camera/CameraUI;->mMenuStart:F

    mul-float/2addr p0, v2

    add-float/2addr v1, p0

    neg-float p0, v1

    invoke-virtual {v0, p0}, Landroid/view/View;->setX(F)V

    goto :goto_0

    .line 247
    :cond_1
    iget-object v0, p0, Lcom/android/camera/CameraUI;->mTopBar:Landroid/widget/FrameLayout;

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    iget v1, p0, Lcom/android/camera/CameraUI;->mTopMenuWidthUsed:F

    iget v2, p0, Lcom/android/camera/CameraUI;->mRLT:F

    mul-float/2addr v1, v2

    iget p0, p0, Lcom/android/camera/CameraUI;->mMenuStart:F

    mul-float/2addr p0, v2

    add-float/2addr v1, p0

    invoke-virtual {v0, v1}, Landroid/view/View;->setX(F)V

    :goto_0
    return-void

    .line 252
    :cond_2
    iget-object v0, p0, Lcom/android/camera/CameraUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndexForQuick()I

    move-result v0

    const/16 v3, 0x1e

    if-lt v0, v3, :cond_3

    iget-object v0, p0, Lcom/android/camera/CameraUI;->mActivity:Lcom/android/camera/CameraActivity;

    .line 253
    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndexForQuick()I

    move-result v0

    const/16 v3, 0x32

    if-ge v0, v3, :cond_3

    move v0, v2

    goto :goto_1

    :cond_3
    move v0, v1

    :goto_1
    move v3, v1

    move v4, v3

    .line 254
    :goto_2
    iget-object v5, p0, Lcom/android/camera/CameraUI;->mTopBar:Landroid/widget/FrameLayout;

    invoke-virtual {v5}, Landroid/widget/FrameLayout;->getChildCount()I

    move-result v5

    if-ge v3, v5, :cond_9

    .line 255
    iget-object v5, p0, Lcom/android/camera/CameraUI;->mTopBar:Landroid/widget/FrameLayout;

    invoke-virtual {v5, v3}, Landroid/widget/FrameLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v5

    .line 256
    instance-of v6, v5, Lcom/android/camera/ui/SpecialCameraPopup;

    if-eqz v6, :cond_4

    move v4, v2

    goto :goto_3

    .line 258
    :cond_4
    instance-of v6, v5, Lcom/android/camera/ui/FlashSwitcher;

    if-eqz v6, :cond_5

    .line 259
    check-cast v5, Lcom/android/camera/ui/FlashSwitcher;

    .line 260
    iget-object v6, p0, Lcom/android/camera/CameraUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v5, v6, v0}, Lcom/android/camera/ui/FlashSwitcher;->updateWhenChangeCamera(Landroid/content/Context;Z)V

    goto :goto_3

    .line 261
    :cond_5
    instance-of v6, v5, Lcom/android/camera/ui/RatioSwitcher;

    if-eqz v6, :cond_6

    .line 262
    check-cast v5, Lcom/android/camera/ui/RatioSwitcher;

    .line 263
    iget-object v6, p0, Lcom/android/camera/CameraUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v5, v6, v0}, Lcom/android/camera/ui/RatioSwitcher;->updateWhenChangeCamera(Landroid/content/Context;Z)V

    goto :goto_3

    .line 264
    :cond_6
    instance-of v6, v5, Lcom/android/camera/ui/TimeSwitcher;

    if-eqz v6, :cond_7

    .line 265
    check-cast v5, Lcom/android/camera/ui/TimeSwitcher;

    .line 266
    iget-object v6, p0, Lcom/android/camera/CameraUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v5, v6}, Lcom/android/camera/ui/TimeSwitcher;->updateWhenChangeCamera(Landroid/content/Context;)V

    goto :goto_3

    .line 268
    :cond_7
    instance-of v6, v5, Lcom/android/camera/ui/HDRSwitcher;

    if-eqz v6, :cond_8

    .line 269
    check-cast v5, Lcom/android/camera/ui/HDRSwitcher;

    .line 270
    iget-object v6, p0, Lcom/android/camera/CameraUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v5, v6}, Lcom/android/camera/ui/HDRSwitcher;->updateWhenChangeCamera(Landroid/content/Context;)V

    :cond_8
    :goto_3
    add-int/lit8 v3, v3, 0x1

    goto :goto_2

    .line 274
    :cond_9
    iget-object v0, p0, Lcom/android/camera/CameraUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCurrentModule()Lcom/android/camera/CaptureModule;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/CaptureModule;->isShowModeVisible()Z

    move-result v0

    if-nez v0, :cond_b

    if-nez v4, :cond_a

    goto :goto_4

    .line 278
    :cond_a
    iget-object v3, p0, Lcom/android/camera/CameraUI;->mTopBar:Landroid/widget/FrameLayout;

    invoke-virtual {v3}, Landroid/widget/FrameLayout;->getChildCount()I

    move-result v3

    sub-int/2addr v3, v2

    goto :goto_5

    .line 276
    :cond_b
    :goto_4
    iget-object v2, p0, Lcom/android/camera/CameraUI;->mTopBar:Landroid/widget/FrameLayout;

    invoke-virtual {v2}, Landroid/widget/FrameLayout;->getChildCount()I

    move-result v3

    :goto_5
    move v2, v1

    .line 281
    :goto_6
    iget-object v5, p0, Lcom/android/camera/CameraUI;->mTopBar:Landroid/widget/FrameLayout;

    invoke-virtual {v5}, Landroid/widget/FrameLayout;->getChildCount()I

    move-result v5

    if-ge v1, v5, :cond_e

    .line 282
    iget-object v5, p0, Lcom/android/camera/CameraUI;->mTopBar:Landroid/widget/FrameLayout;

    invoke-virtual {v5, v1}, Landroid/widget/FrameLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v5

    .line 283
    instance-of v6, v5, Lcom/android/camera/ui/SpecialCameraPopup;

    if-eqz v6, :cond_c

    if-nez v0, :cond_c

    if-eqz v4, :cond_c

    const/4 v2, 0x4

    .line 285
    invoke-virtual {v5, v2}, Landroid/view/View;->setVisibility(I)V

    const/4 v2, -0x1

    goto :goto_7

    .line 289
    :cond_c
    invoke-static {}, Lcom/android/camera/util/CameraUtil;->isLanguageRtl()Z

    move-result v6

    if-nez v6, :cond_d

    add-int v6, v1, v2

    int-to-float v6, v6

    add-int/lit8 v7, v3, -0x1

    int-to-float v7, v7

    div-float/2addr v6, v7

    .line 291
    iget-object v7, p0, Lcom/android/camera/CameraUI;->mActivity:Lcom/android/camera/CameraActivity;

    new-instance v8, Lcom/android/camera/CameraUI$8;

    invoke-direct {v8, p0, v5, v6}, Lcom/android/camera/CameraUI$8;-><init>(Lcom/android/camera/CameraUI;Landroid/view/View;F)V

    invoke-virtual {v7, v8}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    goto :goto_7

    :cond_d
    add-int/lit8 v6, v3, -0x1

    add-int v7, v1, v2

    sub-int v7, v6, v7

    int-to-float v7, v7

    int-to-float v6, v6

    div-float/2addr v7, v6

    .line 300
    iget-object v6, p0, Lcom/android/camera/CameraUI;->mActivity:Lcom/android/camera/CameraActivity;

    new-instance v8, Lcom/android/camera/CameraUI$9;

    invoke-direct {v8, p0, v5, v7}, Lcom/android/camera/CameraUI$9;-><init>(Lcom/android/camera/CameraUI;Landroid/view/View;F)V

    invoke-virtual {v6, v8}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    :goto_7
    add-int/lit8 v1, v1, 0x1

    goto :goto_6

    :cond_e
    return-void
.end method

.method public updateControlPanel()V
    .locals 3

    .line 551
    iget-object v0, p0, Lcom/android/camera/CameraUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyForQuick()Lcom/android/camera/IModuleProxy;

    move-result-object v0

    invoke-interface {v0}, Lcom/android/camera/IModuleProxy;->getSlideBeans()Ljava/util/List;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    .line 553
    :cond_0
    iget-object v1, p0, Lcom/android/camera/CameraUI;->mActivity:Lcom/android/camera/CameraActivity;

    new-instance v2, Lcom/android/camera/CameraUI$17;

    invoke-direct {v2, p0, v0}, Lcom/android/camera/CameraUI$17;-><init>(Lcom/android/camera/CameraUI;Ljava/util/List;)V

    invoke-virtual {v1, v2}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method
