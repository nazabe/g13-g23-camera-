.class public Lcom/android/camera/FilterPhotoMeisheUI;
.super Ljava/lang/Object;
.source "FilterPhotoMeisheUI.java"

# interfaces
.implements Lcom/android/camera/SettingsManager$Listener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/camera/FilterPhotoMeisheUI$OnEffectItemSelectedListener;
    }
.end annotation


# static fields
.field private static final DEFAULT_FIRST_VALUE:I = 0x64

.field private static final DEFAULT_MAIN_INDEX:I = 0x3

.field private static final MSG_UPDATE_PREVIEW_BITMAP:I = 0xb

.field private static final TAG:Ljava/lang/String; = "CAM_FilterPhotoMeisheUI"

.field private static final UVCLOSEVALUE:I = 0x65


# instance fields
.field filterItemList:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/android/camera/ui/FilterSelectorItem;",
            ">;"
        }
    .end annotation
.end field

.field filterSelectorView:Lcom/android/camera/ui/FilterSelectorView;

.field private mActivity:Lcom/android/camera/CameraActivity;

.field private mBackView:Landroid/widget/ImageView;

.field mCameraId:I

.field private mCaptureLayout:Landroid/widget/RelativeLayout;

.field private mContenContainer:Landroid/widget/FrameLayout;

.field private mCurrentEffectuuid:Ljava/lang/String;

.field private mCurrentPosition:I

.field private mDebug:Z

.field mDisplayOrientation:I

.field mDisplayRotation:I

.field private mEffectSelectListener:Lcom/android/camera/FilterPhotoMeisheUI$OnEffectItemSelectedListener;

.field private mGLRenderer:Lcom/android/camera/meishecam/GLRenderer;

.field mGlSurfaceView:Landroid/opengl/GLSurfaceView;

.field private mHandler:Landroid/os/Handler;

.field mOrientation:I

.field private mPaused:Z

.field private mPreviewCover:Landroid/widget/ImageView;

.field mSensorOrientation:I

.field private mSurfaceMeisheTexture:Landroid/graphics/SurfaceTexture;

.field private mThumbNoEffectBitmap:Landroid/graphics/Bitmap;

.field private mTopOffset:I


# direct methods
.method public constructor <init>(Lcom/android/camera/CameraActivity;)V
    .locals 2

    .line 116
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 71
    iput-boolean v0, p0, Lcom/android/camera/FilterPhotoMeisheUI;->mDebug:Z

    .line 72
    iput-boolean v0, p0, Lcom/android/camera/FilterPhotoMeisheUI;->mPaused:Z

    .line 86
    iput v0, p0, Lcom/android/camera/FilterPhotoMeisheUI;->mTopOffset:I

    .line 95
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lcom/android/camera/FilterPhotoMeisheUI;->filterItemList:Ljava/util/ArrayList;

    .line 96
    iput v0, p0, Lcom/android/camera/FilterPhotoMeisheUI;->mOrientation:I

    .line 97
    iput v0, p0, Lcom/android/camera/FilterPhotoMeisheUI;->mSensorOrientation:I

    .line 98
    iput v0, p0, Lcom/android/camera/FilterPhotoMeisheUI;->mDisplayRotation:I

    .line 99
    iput v0, p0, Lcom/android/camera/FilterPhotoMeisheUI;->mDisplayOrientation:I

    .line 100
    iput v0, p0, Lcom/android/camera/FilterPhotoMeisheUI;->mCameraId:I

    .line 101
    iput v0, p0, Lcom/android/camera/FilterPhotoMeisheUI;->mCurrentPosition:I

    const-string v0, ""

    .line 102
    iput-object v0, p0, Lcom/android/camera/FilterPhotoMeisheUI;->mCurrentEffectuuid:Ljava/lang/String;

    const/4 v0, 0x0

    .line 103
    iput-object v0, p0, Lcom/android/camera/FilterPhotoMeisheUI;->mThumbNoEffectBitmap:Landroid/graphics/Bitmap;

    .line 104
    new-instance v0, Lcom/android/camera/FilterPhotoMeisheUI$1;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, p0, v1}, Lcom/android/camera/FilterPhotoMeisheUI$1;-><init>(Lcom/android/camera/FilterPhotoMeisheUI;Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/android/camera/FilterPhotoMeisheUI;->mHandler:Landroid/os/Handler;

    .line 117
    iput-object p1, p0, Lcom/android/camera/FilterPhotoMeisheUI;->mActivity:Lcom/android/camera/CameraActivity;

    return-void
.end method

.method static synthetic access$000(Lcom/android/camera/FilterPhotoMeisheUI;)Lcom/android/camera/CameraActivity;
    .locals 0

    .line 66
    iget-object p0, p0, Lcom/android/camera/FilterPhotoMeisheUI;->mActivity:Lcom/android/camera/CameraActivity;

    return-object p0
.end method

.method static synthetic access$100(Lcom/android/camera/FilterPhotoMeisheUI;)V
    .locals 0

    .line 66
    invoke-direct {p0}, Lcom/android/camera/FilterPhotoMeisheUI;->initDSP()V

    return-void
.end method

.method static synthetic access$200(Lcom/android/camera/FilterPhotoMeisheUI;)I
    .locals 0

    .line 66
    iget p0, p0, Lcom/android/camera/FilterPhotoMeisheUI;->mCurrentPosition:I

    return p0
.end method

.method static synthetic access$202(Lcom/android/camera/FilterPhotoMeisheUI;I)I
    .locals 0

    .line 66
    iput p1, p0, Lcom/android/camera/FilterPhotoMeisheUI;->mCurrentPosition:I

    return p1
.end method

.method static synthetic access$300(Lcom/android/camera/FilterPhotoMeisheUI;)Ljava/lang/String;
    .locals 0

    .line 66
    iget-object p0, p0, Lcom/android/camera/FilterPhotoMeisheUI;->mCurrentEffectuuid:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$302(Lcom/android/camera/FilterPhotoMeisheUI;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 66
    iput-object p1, p0, Lcom/android/camera/FilterPhotoMeisheUI;->mCurrentEffectuuid:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$400(Lcom/android/camera/FilterPhotoMeisheUI;)Lcom/android/camera/FilterPhotoMeisheUI$OnEffectItemSelectedListener;
    .locals 0

    .line 66
    iget-object p0, p0, Lcom/android/camera/FilterPhotoMeisheUI;->mEffectSelectListener:Lcom/android/camera/FilterPhotoMeisheUI$OnEffectItemSelectedListener;

    return-object p0
.end method

.method static synthetic access$500(Lcom/android/camera/FilterPhotoMeisheUI;)Lcom/android/camera/meishecam/GLRenderer;
    .locals 0

    .line 66
    iget-object p0, p0, Lcom/android/camera/FilterPhotoMeisheUI;->mGLRenderer:Lcom/android/camera/meishecam/GLRenderer;

    return-object p0
.end method

.method public static centerCrop(Landroid/graphics/Bitmap;II)Landroid/graphics/Bitmap;
    .locals 6

    .line 539
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    .line 540
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v1

    int-to-float v2, v0

    int-to-float v3, v1

    div-float v4, v2, v3

    int-to-float p1, p1

    int-to-float p2, p2

    div-float/2addr p1, p2

    cmpl-float p2, v4, p1

    if-nez p2, :cond_0

    return-object p0

    :cond_0
    const/4 v4, 0x0

    if-lez p2, :cond_1

    mul-float/2addr v3, p1

    float-to-int p1, v3

    sub-int/2addr v0, p1

    .line 550
    div-int/lit8 v0, v0, 0x2

    move v5, v0

    move v0, p1

    move p1, v4

    move v4, v5

    goto :goto_0

    :cond_1
    div-float/2addr v2, p1

    float-to-int p1, v2

    sub-int/2addr v1, p1

    .line 553
    div-int/lit8 v1, v1, 0x2

    move v5, v1

    move v1, p1

    move p1, v5

    .line 555
    :goto_0
    invoke-static {p0, v4, p1, v0, v1}, Landroid/graphics/Bitmap;->createBitmap(Landroid/graphics/Bitmap;IIII)Landroid/graphics/Bitmap;

    move-result-object p0

    return-object p0
.end method

.method public static centerCrop1To1(Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;
    .locals 4

    .line 560
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    .line 561
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v1

    int-to-float v2, v0

    int-to-float v3, v1

    div-float/2addr v2, v3

    const/high16 v3, 0x3f800000    # 1.0f

    cmpl-float v2, v2, v3

    if-lez v2, :cond_0

    mul-int/lit8 v0, v1, 0x1

    .line 565
    div-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    mul-int/lit8 v1, v0, 0x1

    .line 567
    div-int/lit8 v1, v1, 0x1

    .line 569
    :goto_0
    invoke-static {p0, v0, v1}, Lcom/android/camera/FilterPhotoMeisheUI;->centerCrop(Landroid/graphics/Bitmap;II)Landroid/graphics/Bitmap;

    move-result-object p0

    return-object p0
.end method

.method private hidePreviewCover()V
    .locals 2

    .line 395
    iget-object v0, p0, Lcom/android/camera/FilterPhotoMeisheUI;->mPreviewCover:Landroid/widget/ImageView;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/widget/ImageView;->getVisibility()I

    move-result v0

    const/16 v1, 0x8

    if-eq v0, v1, :cond_0

    .line 396
    iget-object v0, p0, Lcom/android/camera/FilterPhotoMeisheUI;->mPreviewCover:Landroid/widget/ImageView;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 397
    iget-object p0, p0, Lcom/android/camera/FilterPhotoMeisheUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getRootView()Landroid/widget/FrameLayout;

    move-result-object p0

    const v0, 0x7f090297

    invoke-virtual {p0, v0}, Landroid/widget/FrameLayout;->findViewById(I)Landroid/view/View;

    move-result-object p0

    check-cast p0, Landroid/widget/ImageView;

    invoke-virtual {p0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    :cond_0
    return-void
.end method

.method private initDSP()V
    .locals 6

    const-string v0, "[MEISHE_FILTER_PREVIEW]_initDSP()+"

    const-string v1, "CAM_FilterPhotoMeisheUI"

    .line 345
    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 346
    iget-object v0, p0, Lcom/android/camera/FilterPhotoMeisheUI;->mGLRenderer:Lcom/android/camera/meishecam/GLRenderer;

    invoke-virtual {v0}, Lcom/android/camera/meishecam/GLRenderer;->getGLSurfaceTexture()Landroid/graphics/SurfaceTexture;

    move-result-object v0

    iput-object v0, p0, Lcom/android/camera/FilterPhotoMeisheUI;->mSurfaceMeisheTexture:Landroid/graphics/SurfaceTexture;

    .line 347
    iget-object v0, p0, Lcom/android/camera/FilterPhotoMeisheUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxy()Lcom/android/camera/IModuleProxy;

    move-result-object v0

    invoke-interface {v0}, Lcom/android/camera/IModuleProxy;->getPreviewSize()Ljava/lang/String;

    move-result-object v0

    const/16 v2, 0x78

    .line 348
    invoke-virtual {v0, v2}, Ljava/lang/String;->indexOf(I)I

    move-result v2

    const/4 v3, 0x0

    .line 349
    invoke-virtual {v0, v3, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    add-int/lit8 v2, v2, 0x1

    .line 350
    invoke-virtual {v0, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    .line 351
    iget-object v2, p0, Lcom/android/camera/FilterPhotoMeisheUI;->mGLRenderer:Lcom/android/camera/meishecam/GLRenderer;

    invoke-static {v3}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v4

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v5

    invoke-virtual {v2, v4, v5}, Lcom/android/camera/meishecam/GLRenderer;->setTexSize(II)V

    .line 353
    iget-object v2, p0, Lcom/android/camera/FilterPhotoMeisheUI;->mSurfaceMeisheTexture:Landroid/graphics/SurfaceTexture;

    if-eqz v2, :cond_0

    .line 354
    invoke-static {v3}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v3

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {v2, v3, v0}, Landroid/graphics/SurfaceTexture;->setDefaultBufferSize(II)V

    .line 355
    iget-object v0, p0, Lcom/android/camera/FilterPhotoMeisheUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCurrentModule()Lcom/android/camera/CaptureModule;

    move-result-object v0

    iget-object v2, p0, Lcom/android/camera/FilterPhotoMeisheUI;->mSurfaceMeisheTexture:Landroid/graphics/SurfaceTexture;

    invoke-virtual {v0, v2}, Lcom/android/camera/CaptureModule;->setGLPreviewSurfaceTexture(Landroid/graphics/SurfaceTexture;)V

    const-string v0, "[MEISHE_FILTER_PREVIEW]_setGLPreviewSurfaceTexture+"

    .line 356
    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    :cond_0
    const-string v0, "[MEISHE_FILTER_PREVIEW]_mSurfaceMeisheTexture is null!"

    .line 358
    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 360
    :goto_0
    iget-object v0, p0, Lcom/android/camera/FilterPhotoMeisheUI;->mActivity:Lcom/android/camera/CameraActivity;

    new-instance v1, Lcom/android/camera/FilterPhotoMeisheUI$9;

    invoke-direct {v1, p0}, Lcom/android/camera/FilterPhotoMeisheUI$9;-><init>(Lcom/android/camera/FilterPhotoMeisheUI;)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method private initItemList()V
    .locals 4

    .line 435
    iget-object v0, p0, Lcom/android/camera/FilterPhotoMeisheUI;->filterItemList:Ljava/util/ArrayList;

    new-instance v1, Lcom/android/camera/ui/FilterSelectorItem;

    iget-object v2, p0, Lcom/android/camera/FilterPhotoMeisheUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v2}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f120240

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    const-string v3, ""

    invoke-direct {v1, v2, v3}, Lcom/android/camera/ui/FilterSelectorItem;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 436
    iget-object v0, p0, Lcom/android/camera/FilterPhotoMeisheUI;->filterItemList:Ljava/util/ArrayList;

    new-instance v1, Lcom/android/camera/ui/FilterSelectorItem;

    iget-object v2, p0, Lcom/android/camera/FilterPhotoMeisheUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v2}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f120241

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    const-string v3, "44A4EF26-ADEF-44EB-ACCC-98615F0D2677"

    invoke-direct {v1, v2, v3}, Lcom/android/camera/ui/FilterSelectorItem;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 437
    iget-object v0, p0, Lcom/android/camera/FilterPhotoMeisheUI;->filterItemList:Ljava/util/ArrayList;

    new-instance v1, Lcom/android/camera/ui/FilterSelectorItem;

    iget-object v2, p0, Lcom/android/camera/FilterPhotoMeisheUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v2}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f120247

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    const-string v3, "6E3A0E72-7490-4320-9291-E785EEFBF4F9"

    invoke-direct {v1, v2, v3}, Lcom/android/camera/ui/FilterSelectorItem;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 438
    iget-object v0, p0, Lcom/android/camera/FilterPhotoMeisheUI;->filterItemList:Ljava/util/ArrayList;

    new-instance v1, Lcom/android/camera/ui/FilterSelectorItem;

    iget-object v2, p0, Lcom/android/camera/FilterPhotoMeisheUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v2}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f120248

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    const-string v3, "D4C889D0-423A-4A3D-A141-7BA74063AE35"

    invoke-direct {v1, v2, v3}, Lcom/android/camera/ui/FilterSelectorItem;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 439
    iget-object v0, p0, Lcom/android/camera/FilterPhotoMeisheUI;->filterItemList:Ljava/util/ArrayList;

    new-instance v1, Lcom/android/camera/ui/FilterSelectorItem;

    iget-object v2, p0, Lcom/android/camera/FilterPhotoMeisheUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v2}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f120249

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    const-string v3, "530A825F-0E62-4459-9767-6B41BB97FE52"

    invoke-direct {v1, v2, v3}, Lcom/android/camera/ui/FilterSelectorItem;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 440
    iget-object v0, p0, Lcom/android/camera/FilterPhotoMeisheUI;->filterItemList:Ljava/util/ArrayList;

    new-instance v1, Lcom/android/camera/ui/FilterSelectorItem;

    iget-object v2, p0, Lcom/android/camera/FilterPhotoMeisheUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v2}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f12024a

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    const-string v3, "3BE59E47-B0C3-43B2-B101-A3337EBABCFD"

    invoke-direct {v1, v2, v3}, Lcom/android/camera/ui/FilterSelectorItem;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 441
    iget-object v0, p0, Lcom/android/camera/FilterPhotoMeisheUI;->filterItemList:Ljava/util/ArrayList;

    new-instance v1, Lcom/android/camera/ui/FilterSelectorItem;

    iget-object v2, p0, Lcom/android/camera/FilterPhotoMeisheUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v2}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f12024b

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    const-string v3, "6B51AA79-1F7A-4F03-A731-2652CEBECDDA"

    invoke-direct {v1, v2, v3}, Lcom/android/camera/ui/FilterSelectorItem;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 443
    iget-object v0, p0, Lcom/android/camera/FilterPhotoMeisheUI;->filterItemList:Ljava/util/ArrayList;

    new-instance v1, Lcom/android/camera/ui/FilterSelectorItem;

    iget-object v2, p0, Lcom/android/camera/FilterPhotoMeisheUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v2}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f12024c

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    const-string v3, "3A0DB289-238C-4FE4-8FD4-90B6ACFFBCCD"

    invoke-direct {v1, v2, v3}, Lcom/android/camera/ui/FilterSelectorItem;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 444
    iget-object v0, p0, Lcom/android/camera/FilterPhotoMeisheUI;->filterItemList:Ljava/util/ArrayList;

    new-instance v1, Lcom/android/camera/ui/FilterSelectorItem;

    iget-object v2, p0, Lcom/android/camera/FilterPhotoMeisheUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v2}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f12024d

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    const-string v3, "B57FBDFD-9DC7-45D8-864A-31B8C350031F"

    invoke-direct {v1, v2, v3}, Lcom/android/camera/ui/FilterSelectorItem;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 445
    iget-object v0, p0, Lcom/android/camera/FilterPhotoMeisheUI;->filterItemList:Ljava/util/ArrayList;

    new-instance v1, Lcom/android/camera/ui/FilterSelectorItem;

    iget-object v2, p0, Lcom/android/camera/FilterPhotoMeisheUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v2}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f12024e

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    const-string v3, "895FC6D3-BE26-4523-96CD-66A618B3BF14"

    invoke-direct {v1, v2, v3}, Lcom/android/camera/ui/FilterSelectorItem;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 446
    iget-object v0, p0, Lcom/android/camera/FilterPhotoMeisheUI;->filterItemList:Ljava/util/ArrayList;

    new-instance v1, Lcom/android/camera/ui/FilterSelectorItem;

    iget-object v2, p0, Lcom/android/camera/FilterPhotoMeisheUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v2}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f120242

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    const-string v3, "CBF2D034-3A1E-4FA0-9D0A-96EC2B916F4D"

    invoke-direct {v1, v2, v3}, Lcom/android/camera/ui/FilterSelectorItem;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 447
    iget-object v0, p0, Lcom/android/camera/FilterPhotoMeisheUI;->filterItemList:Ljava/util/ArrayList;

    new-instance v1, Lcom/android/camera/ui/FilterSelectorItem;

    iget-object v2, p0, Lcom/android/camera/FilterPhotoMeisheUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v2}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f120243

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    const-string v3, "553463AB-6F40-4CAF-B0D8-DB3AD3AA6B24"

    invoke-direct {v1, v2, v3}, Lcom/android/camera/ui/FilterSelectorItem;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 448
    iget-object v0, p0, Lcom/android/camera/FilterPhotoMeisheUI;->filterItemList:Ljava/util/ArrayList;

    new-instance v1, Lcom/android/camera/ui/FilterSelectorItem;

    iget-object v2, p0, Lcom/android/camera/FilterPhotoMeisheUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v2}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f120244

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    const-string v3, "C8C90F0B-2120-4D1A-A538-F59BA39D8F52"

    invoke-direct {v1, v2, v3}, Lcom/android/camera/ui/FilterSelectorItem;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 449
    iget-object v0, p0, Lcom/android/camera/FilterPhotoMeisheUI;->filterItemList:Ljava/util/ArrayList;

    new-instance v1, Lcom/android/camera/ui/FilterSelectorItem;

    iget-object v2, p0, Lcom/android/camera/FilterPhotoMeisheUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v2}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f120245

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    const-string v3, "5051F373-45CC-4FCE-AA7F-1C7B39B66964"

    invoke-direct {v1, v2, v3}, Lcom/android/camera/ui/FilterSelectorItem;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 451
    iget-object v0, p0, Lcom/android/camera/FilterPhotoMeisheUI;->filterItemList:Ljava/util/ArrayList;

    new-instance v1, Lcom/android/camera/ui/FilterSelectorItem;

    iget-object p0, p0, Lcom/android/camera/FilterPhotoMeisheUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {p0}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    const v2, 0x7f120246

    invoke-virtual {p0, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p0

    const-string v2, "BC04A0A5-72A3-4BFB-AF34-62A2410E5847"

    invoke-direct {v1, p0, v2}, Lcom/android/camera/ui/FilterSelectorItem;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method private setContentContainer()V
    .locals 7

    const-string v0, "[MEISHE_FILTER_COMMON]_setContentContainer()+"

    const-string v1, "CAM_FilterPhotoMeisheUI"

    .line 245
    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 246
    iget-object v0, p0, Lcom/android/camera/FilterPhotoMeisheUI;->mActivity:Lcom/android/camera/CameraActivity;

    const-string v2, "layout_inflater"

    .line 247
    invoke-virtual {v0, v2}, Landroid/app/Activity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/LayoutInflater;

    .line 248
    iget-object v2, p0, Lcom/android/camera/FilterPhotoMeisheUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v2}, Lcom/android/camera/CameraActivity;->getRootView()Landroid/widget/FrameLayout;

    move-result-object v2

    const v3, 0x7f090295

    .line 249
    invoke-virtual {v2, v3}, Landroid/widget/FrameLayout;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/ImageView;

    iput-object v3, p0, Lcom/android/camera/FilterPhotoMeisheUI;->mPreviewCover:Landroid/widget/ImageView;

    .line 250
    iget-object v3, p0, Lcom/android/camera/FilterPhotoMeisheUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v3}, Lcom/android/camera/CameraActivity;->getGLContainer()Landroid/widget/FrameLayout;

    move-result-object v3

    const v4, 0x7f0c005f

    const/4 v5, 0x1

    .line 251
    invoke-virtual {v0, v4, v3, v5}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    .line 252
    iget-object v4, p0, Lcom/android/camera/FilterPhotoMeisheUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v4}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    const v6, 0x7f0602b4

    invoke-virtual {v4, v6}, Landroid/content/res/Resources;->getColor(I)I

    move-result v4

    invoke-virtual {v3, v4}, Landroid/widget/FrameLayout;->setBackgroundColor(I)V

    const/4 v4, 0x0

    .line 253
    invoke-virtual {v3, v4}, Landroid/widget/FrameLayout;->setVisibility(I)V

    const v3, 0x7f090165

    .line 254
    invoke-virtual {v2, v3}, Landroid/widget/FrameLayout;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/opengl/GLSurfaceView;

    iput-object v2, p0, Lcom/android/camera/FilterPhotoMeisheUI;->mGlSurfaceView:Landroid/opengl/GLSurfaceView;

    .line 255
    new-instance v3, Lcom/android/camera/FilterPhotoMeisheUI$4;

    invoke-direct {v3, p0}, Lcom/android/camera/FilterPhotoMeisheUI$4;-><init>(Lcom/android/camera/FilterPhotoMeisheUI;)V

    invoke-virtual {v2, v3}, Landroid/opengl/GLSurfaceView;->setOutlineProvider(Landroid/view/ViewOutlineProvider;)V

    .line 269
    iget-object v2, p0, Lcom/android/camera/FilterPhotoMeisheUI;->mGlSurfaceView:Landroid/opengl/GLSurfaceView;

    invoke-virtual {v2, v5}, Landroid/opengl/GLSurfaceView;->setClipToOutline(Z)V

    .line 270
    new-instance v2, Lcom/android/camera/meishecam/GLRenderer;

    iget-object v3, p0, Lcom/android/camera/FilterPhotoMeisheUI;->mActivity:Lcom/android/camera/CameraActivity;

    iget-object v6, p0, Lcom/android/camera/FilterPhotoMeisheUI;->mGlSurfaceView:Landroid/opengl/GLSurfaceView;

    invoke-direct {v2, v3, v6}, Lcom/android/camera/meishecam/GLRenderer;-><init>(Landroid/content/Context;Landroid/opengl/GLSurfaceView;)V

    iput-object v2, p0, Lcom/android/camera/FilterPhotoMeisheUI;->mGLRenderer:Lcom/android/camera/meishecam/GLRenderer;

    .line 271
    new-instance v3, Lcom/android/camera/FilterPhotoMeisheUI$5;

    invoke-direct {v3, p0}, Lcom/android/camera/FilterPhotoMeisheUI$5;-><init>(Lcom/android/camera/FilterPhotoMeisheUI;)V

    invoke-virtual {v2, v3}, Lcom/android/camera/meishecam/GLRenderer;->setMeisheGlSurfaceListener(Lcom/android/camera/meishecam/GLRenderer$OnMEISHEGLSurfaceListener;)V

    .line 301
    iget-object v2, p0, Lcom/android/camera/FilterPhotoMeisheUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v2}, Lcom/android/camera/CameraActivity;->getPrivateLayoutContainer()Landroid/widget/FrameLayout;

    move-result-object v2

    iput-object v2, p0, Lcom/android/camera/FilterPhotoMeisheUI;->mContenContainer:Landroid/widget/FrameLayout;

    const v3, 0x7f0c005a

    .line 302
    invoke-virtual {v0, v3, v2, v5}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    .line 303
    iget-object v0, p0, Lcom/android/camera/FilterPhotoMeisheUI;->mContenContainer:Landroid/widget/FrameLayout;

    const v2, 0x7f090147

    invoke-virtual {v0, v2}, Landroid/widget/FrameLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/android/camera/ui/FilterSelectorView;

    iput-object v0, p0, Lcom/android/camera/FilterPhotoMeisheUI;->filterSelectorView:Lcom/android/camera/ui/FilterSelectorView;

    .line 304
    new-instance v2, Lcom/android/camera/FilterPhotoMeisheUI$6;

    invoke-direct {v2, p0}, Lcom/android/camera/FilterPhotoMeisheUI$6;-><init>(Lcom/android/camera/FilterPhotoMeisheUI;)V

    invoke-virtual {v0, v2}, Lcom/android/camera/ui/FilterSelectorView;->setOnUpdateListener(Lcom/android/camera/ui/FilterSelectorView$OnUpdateListener;)V

    .line 310
    iget-object v0, p0, Lcom/android/camera/FilterPhotoMeisheUI;->filterSelectorView:Lcom/android/camera/ui/FilterSelectorView;

    new-instance v2, Lcom/android/camera/FilterPhotoMeisheUI$7;

    invoke-direct {v2, p0}, Lcom/android/camera/FilterPhotoMeisheUI$7;-><init>(Lcom/android/camera/FilterPhotoMeisheUI;)V

    invoke-virtual {v0, v2}, Lcom/android/camera/ui/FilterSelectorView;->setOnSelectListener(Lcom/android/camera/ui/FilterSelectorView$OnSelectListener;)V

    .line 321
    iget-object v0, p0, Lcom/android/camera/FilterPhotoMeisheUI;->filterSelectorView:Lcom/android/camera/ui/FilterSelectorView;

    iget-object v2, p0, Lcom/android/camera/FilterPhotoMeisheUI;->filterItemList:Ljava/util/ArrayList;

    invoke-virtual {v0, v2}, Lcom/android/camera/ui/FilterSelectorView;->setData(Ljava/util/ArrayList;)V

    .line 322
    iget-object v0, p0, Lcom/android/camera/FilterPhotoMeisheUI;->filterSelectorView:Lcom/android/camera/ui/FilterSelectorView;

    new-instance v2, Lcom/android/camera/FilterPhotoMeisheUI$8;

    invoke-direct {v2, p0}, Lcom/android/camera/FilterPhotoMeisheUI$8;-><init>(Lcom/android/camera/FilterPhotoMeisheUI;)V

    invoke-virtual {v0, v2}, Lcom/android/camera/ui/FilterSelectorView;->setCloseListener(Landroid/view/View$OnClickListener;)V

    .line 332
    iget-object v0, p0, Lcom/android/camera/FilterPhotoMeisheUI;->filterSelectorView:Lcom/android/camera/ui/FilterSelectorView;

    const/16 v2, 0x8

    invoke-virtual {v0, v2}, Landroid/widget/FrameLayout;->setVisibility(I)V

    .line 333
    iget-object v0, p0, Lcom/android/camera/FilterPhotoMeisheUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0, v4}, Lcom/android/camera/CameraActivity;->setModeSwipeNavVisible(Z)V

    .line 334
    iget-object v0, p0, Lcom/android/camera/FilterPhotoMeisheUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object v0

    invoke-virtual {v0, v4}, Lcom/android/camera/CaptureUI;->setZoomLayoutVisibility(Z)V

    .line 335
    iget-object p0, p0, Lcom/android/camera/FilterPhotoMeisheUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object p0

    invoke-virtual {p0, v4}, Lcom/android/camera/CaptureUI;->setQuickZoomTextVisibility(Z)V

    const-string p0, "[MEISHE_FILTER_COMMON]_setContentContainer()-"

    .line 336
    invoke-static {v1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method


# virtual methods
.method public getFilterItemList()Ljava/util/ArrayList;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/ArrayList<",
            "Lcom/android/camera/ui/FilterSelectorItem;",
            ">;"
        }
    .end annotation

    .line 426
    iget-object p0, p0, Lcom/android/camera/FilterPhotoMeisheUI;->filterItemList:Ljava/util/ArrayList;

    return-object p0
.end method

.method public getGLRender()Lcom/android/camera/meishecam/GLRenderer;
    .locals 0

    .line 418
    iget-object p0, p0, Lcom/android/camera/FilterPhotoMeisheUI;->mGLRenderer:Lcom/android/camera/meishecam/GLRenderer;

    return-object p0
.end method

.method public getThumbNoEffectBitmap()Landroid/graphics/Bitmap;
    .locals 0

    .line 422
    iget-object p0, p0, Lcom/android/camera/FilterPhotoMeisheUI;->mThumbNoEffectBitmap:Landroid/graphics/Bitmap;

    return-object p0
.end method

.method public getThumbWithEffect()Landroid/graphics/Bitmap;
    .locals 0

    .line 429
    iget-object p0, p0, Lcom/android/camera/FilterPhotoMeisheUI;->filterSelectorView:Lcom/android/camera/ui/FilterSelectorView;

    if-eqz p0, :cond_0

    .line 430
    invoke-virtual {p0}, Lcom/android/camera/ui/FilterSelectorView;->getThumbBitmap()Landroid/graphics/Bitmap;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public init()V
    .locals 3

    const-string v0, "[MEISHE_FILTER_COMMON]_init +"

    const-string v1, "CAM_FilterPhotoMeisheUI"

    .line 136
    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 137
    invoke-direct {p0}, Lcom/android/camera/FilterPhotoMeisheUI;->initItemList()V

    .line 138
    invoke-direct {p0}, Lcom/android/camera/FilterPhotoMeisheUI;->setContentContainer()V

    .line 139
    iget-object v0, p0, Lcom/android/camera/FilterPhotoMeisheUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCurrentModule()Lcom/android/camera/CaptureModule;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/CaptureModule;->getDisplayOrientation()I

    move-result v0

    iput v0, p0, Lcom/android/camera/FilterPhotoMeisheUI;->mOrientation:I

    .line 140
    iget-object v0, p0, Lcom/android/camera/FilterPhotoMeisheUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCurrentModule()Lcom/android/camera/CaptureModule;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/CaptureModule;->getSensorOrientation()I

    move-result v0

    iput v0, p0, Lcom/android/camera/FilterPhotoMeisheUI;->mSensorOrientation:I

    .line 141
    iget-object v0, p0, Lcom/android/camera/FilterPhotoMeisheUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-static {v0}, Lcom/android/camera/util/CameraUtil;->getDisplayRotation(Landroid/app/Activity;)I

    move-result v0

    iput v0, p0, Lcom/android/camera/FilterPhotoMeisheUI;->mDisplayRotation:I

    .line 142
    iget-object v0, p0, Lcom/android/camera/FilterPhotoMeisheUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCurrentModule()Lcom/android/camera/CaptureModule;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/CaptureModule;->getCameraId()I

    move-result v0

    iput v0, p0, Lcom/android/camera/FilterPhotoMeisheUI;->mCameraId:I

    .line 143
    iget v2, p0, Lcom/android/camera/FilterPhotoMeisheUI;->mDisplayRotation:I

    invoke-static {v2, v0}, Lcom/android/camera/util/CameraUtil;->getDisplayOrientation(II)I

    move-result v0

    iput v0, p0, Lcom/android/camera/FilterPhotoMeisheUI;->mDisplayOrientation:I

    .line 144
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "[MEISHE_FILTER_COMMON] mOrientation = "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/android/camera/FilterPhotoMeisheUI;->mOrientation:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, "  mSensorOrientation = "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/android/camera/FilterPhotoMeisheUI;->mSensorOrientation:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, "  mDisplayRotation = "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/android/camera/FilterPhotoMeisheUI;->mDisplayRotation:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, "  mCameraId = "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/android/camera/FilterPhotoMeisheUI;->mCameraId:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, "    mDisplayOrientation = "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/android/camera/FilterPhotoMeisheUI;->mDisplayOrientation:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 145
    iget-object v0, p0, Lcom/android/camera/FilterPhotoMeisheUI;->mGLRenderer:Lcom/android/camera/meishecam/GLRenderer;

    iget v1, p0, Lcom/android/camera/FilterPhotoMeisheUI;->mSensorOrientation:I

    iget v2, p0, Lcom/android/camera/FilterPhotoMeisheUI;->mDisplayRotation:I

    invoke-virtual {v0, v1, v2}, Lcom/android/camera/meishecam/GLRenderer;->setOrientation(II)V

    .line 146
    iget-object v0, p0, Lcom/android/camera/FilterPhotoMeisheUI;->mGLRenderer:Lcom/android/camera/meishecam/GLRenderer;

    iget v1, p0, Lcom/android/camera/FilterPhotoMeisheUI;->mCameraId:I

    invoke-virtual {v0, v1}, Lcom/android/camera/meishecam/GLRenderer;->setCameraId(I)V

    .line 147
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/android/camera/SettingsManager;->registerListener(Lcom/android/camera/SettingsManager$Listener;)V

    return-void
.end method

.method public nv21ToBitmap(Ljava/nio/ByteBuffer;II)Landroid/graphics/Bitmap;
    .locals 5

    .line 455
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v0

    new-array v1, v0, [B

    .line 456
    invoke-virtual {p1, v1}, Ljava/nio/ByteBuffer;->get([B)Ljava/nio/ByteBuffer;

    .line 464
    iget-object p0, p0, Lcom/android/camera/FilterPhotoMeisheUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-static {p0}, Landroid/renderscript/RenderScript;->create(Landroid/content/Context;)Landroid/renderscript/RenderScript;

    move-result-object p0

    .line 465
    invoke-static {p0}, Landroid/renderscript/Element;->U8_4(Landroid/renderscript/RenderScript;)Landroid/renderscript/Element;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/renderscript/ScriptIntrinsicYuvToRGB;->create(Landroid/renderscript/RenderScript;Landroid/renderscript/Element;)Landroid/renderscript/ScriptIntrinsicYuvToRGB;

    move-result-object p1

    .line 468
    new-instance v2, Landroid/renderscript/Type$Builder;

    invoke-static {p0}, Landroid/renderscript/Element;->U8(Landroid/renderscript/RenderScript;)Landroid/renderscript/Element;

    move-result-object v3

    invoke-direct {v2, p0, v3}, Landroid/renderscript/Type$Builder;-><init>(Landroid/renderscript/RenderScript;Landroid/renderscript/Element;)V

    invoke-virtual {v2, v0}, Landroid/renderscript/Type$Builder;->setX(I)Landroid/renderscript/Type$Builder;

    move-result-object v0

    .line 469
    invoke-virtual {v0}, Landroid/renderscript/Type$Builder;->create()Landroid/renderscript/Type;

    move-result-object v0

    const/4 v2, 0x1

    invoke-static {p0, v0, v2}, Landroid/renderscript/Allocation;->createTyped(Landroid/renderscript/RenderScript;Landroid/renderscript/Type;I)Landroid/renderscript/Allocation;

    move-result-object v0

    .line 471
    new-instance v3, Landroid/renderscript/Type$Builder;

    invoke-static {p0}, Landroid/renderscript/Element;->RGBA_8888(Landroid/renderscript/RenderScript;)Landroid/renderscript/Element;

    move-result-object v4

    invoke-direct {v3, p0, v4}, Landroid/renderscript/Type$Builder;-><init>(Landroid/renderscript/RenderScript;Landroid/renderscript/Element;)V

    invoke-virtual {v3, p2}, Landroid/renderscript/Type$Builder;->setX(I)Landroid/renderscript/Type$Builder;

    move-result-object v3

    invoke-virtual {v3, p3}, Landroid/renderscript/Type$Builder;->setY(I)Landroid/renderscript/Type$Builder;

    move-result-object v3

    .line 472
    invoke-virtual {v3}, Landroid/renderscript/Type$Builder;->create()Landroid/renderscript/Type;

    move-result-object v3

    invoke-static {p0, v3, v2}, Landroid/renderscript/Allocation;->createTyped(Landroid/renderscript/RenderScript;Landroid/renderscript/Type;I)Landroid/renderscript/Allocation;

    move-result-object p0

    .line 475
    invoke-virtual {v0, v1}, Landroid/renderscript/Allocation;->copyFrom([B)V

    .line 477
    invoke-virtual {p1, v0}, Landroid/renderscript/ScriptIntrinsicYuvToRGB;->setInput(Landroid/renderscript/Allocation;)V

    .line 478
    invoke-virtual {p1, p0}, Landroid/renderscript/ScriptIntrinsicYuvToRGB;->forEach(Landroid/renderscript/Allocation;)V

    .line 480
    sget-object p1, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {p2, p3, p1}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object p1

    .line 481
    invoke-virtual {p0, p1}, Landroid/renderscript/Allocation;->copyTo(Landroid/graphics/Bitmap;)V

    return-object p1
.end method

.method public onBackPressed()Z
    .locals 4

    const-string v0, "CAM_FilterPhotoMeisheUI"

    const-string v1, "[MEISHE_FILTER_COMMON]_onbakcpress"

    .line 227
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 228
    iget-object v0, p0, Lcom/android/camera/FilterPhotoMeisheUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCurrentModule()Lcom/android/camera/CaptureModule;

    move-result-object v0

    iget-boolean v0, v0, Lcom/android/camera/CaptureModule;->mTakingPicture:Z

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    return v1

    .line 231
    :cond_0
    iget-object v0, p0, Lcom/android/camera/FilterPhotoMeisheUI;->mGLRenderer:Lcom/android/camera/meishecam/GLRenderer;

    invoke-virtual {v0}, Lcom/android/camera/meishecam/GLRenderer;->isEnableUninit()Z

    move-result v0

    if-nez v0, :cond_1

    return v1

    .line 234
    :cond_1
    iget-object v0, p0, Lcom/android/camera/FilterPhotoMeisheUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getAnimationManager()Lcom/android/camera/AnimationManager;

    move-result-object v0

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Lcom/android/camera/AnimationManager;->moveToPositon(I)V

    .line 235
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v0

    iget-object p0, p0, Lcom/android/camera/FilterPhotoMeisheUI;->mActivity:Lcom/android/camera/CameraActivity;

    .line 236
    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getCurrentModule()Lcom/android/camera/CaptureModule;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/camera/CaptureModule;->getCameraId()I

    move-result p0

    const-string v2, "pref_camera2_filter_mode_key"

    const-string v3, "-1"

    .line 235
    invoke-virtual {v0, v2, v3, p0}, Lcom/android/camera/SettingsManager;->setValue(Ljava/lang/String;Ljava/lang/String;I)Z

    return v1
.end method

.method public onConfigurationChanged(Landroid/content/res/Configuration;)V
    .locals 1

    .line 491
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object p0

    const-string p1, "pref_camera2_flash_mode_bar_show_key"

    invoke-virtual {p0, p1}, Lcom/android/camera/SettingsManager;->getValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 492
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object p1

    const-string v0, "pref_camera2_hdr_mode_bar_show_key"

    invoke-virtual {p1, v0}, Lcom/android/camera/SettingsManager;->getValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string v0, "show"

    if-eqz p1, :cond_0

    .line 493
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_1

    :cond_0
    if-eqz p0, :cond_1

    .line 494
    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    :cond_1
    return-void
.end method

.method public onPause()V
    .locals 2

    const-string v0, "[MEISHE_FILTER_COMMON]UIonPause +"

    const-string v1, "CAM_FilterPhotoMeisheUI"

    .line 189
    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v0, 0x1

    .line 190
    iput-boolean v0, p0, Lcom/android/camera/FilterPhotoMeisheUI;->mPaused:Z

    const-string p0, "[MEISHE_FILTER_COMMON]_onPause -"

    .line 192
    invoke-static {v1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public onResume()V
    .locals 3

    const-string v0, "[MEISHE_FILTER_COMMON]_onResume +"

    const-string v1, "CAM_FilterPhotoMeisheUI"

    .line 178
    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v0, 0x0

    .line 179
    iput-boolean v0, p0, Lcom/android/camera/FilterPhotoMeisheUI;->mPaused:Z

    .line 180
    iget-object v2, p0, Lcom/android/camera/FilterPhotoMeisheUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v2}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object v2

    invoke-virtual {v2, v0}, Lcom/android/camera/CaptureUI;->setZoomLayoutVisibility(Z)V

    .line 181
    iget-object p0, p0, Lcom/android/camera/FilterPhotoMeisheUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object p0

    invoke-virtual {p0, v0}, Lcom/android/camera/CaptureUI;->setQuickZoomTextVisibility(Z)V

    const-string p0, "[MEISHE_FILTER_COMMON]_onResume -"

    .line 182
    invoke-static {v1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public onSettingsChanged(Ljava/lang/String;)V
    .locals 6

    .line 197
    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result v0

    const-string v1, "pref_camera2_hdr_mode_bar_show_key"

    const-string v2, "pref_camera2_flash_mode_bar_show_key"

    const/4 v3, 0x0

    const-string v4, "pref_camera2_scene_recognition_key"

    const/4 v5, -0x1

    sparse-switch v0, :sswitch_data_0

    goto :goto_0

    :sswitch_0
    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v5, 0x2

    goto :goto_0

    :sswitch_1
    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_1

    goto :goto_0

    :cond_1
    const/4 v5, 0x1

    goto :goto_0

    :sswitch_2
    invoke-virtual {p1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_2

    goto :goto_0

    :cond_2
    move v5, v3

    :goto_0
    const-string p1, "hide"

    packed-switch v5, :pswitch_data_0

    goto :goto_1

    .line 208
    :pswitch_0
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object p0

    invoke-virtual {p0, v1}, Lcom/android/camera/SettingsManager;->getValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    if-nez p0, :cond_3

    return-void

    .line 211
    :cond_3
    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    goto :goto_1

    .line 199
    :pswitch_1
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object p0

    invoke-virtual {p0, v2}, Lcom/android/camera/SettingsManager;->getValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    if-nez p0, :cond_4

    return-void

    .line 202
    :cond_4
    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    goto :goto_1

    .line 217
    :pswitch_2
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object p1

    invoke-virtual {p1, v4}, Lcom/android/camera/SettingsManager;->getValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string v0, "off"

    .line 218
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_5

    .line 219
    iget-object p0, p0, Lcom/android/camera/FilterPhotoMeisheUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {p0, v3}, Lcom/android/camera/CameraActivity;->onModuleSelected(I)V

    :cond_5
    :goto_1
    return-void

    nop

    :sswitch_data_0
    .sparse-switch
        -0x7f65aa0a -> :sswitch_2
        -0x72dadb58 -> :sswitch_1
        0x4df47eae -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public removeContentContainer()V
    .locals 0

    .line 340
    iget-object p0, p0, Lcom/android/camera/FilterPhotoMeisheUI;->mContenContainer:Landroid/widget/FrameLayout;

    if-eqz p0, :cond_0

    .line 341
    invoke-virtual {p0}, Landroid/widget/FrameLayout;->removeAllViews()V

    :cond_0
    return-void
.end method

.method public setEffectSelectListener(Lcom/android/camera/FilterPhotoMeisheUI$OnEffectItemSelectedListener;)V
    .locals 0

    .line 123
    iput-object p1, p0, Lcom/android/camera/FilterPhotoMeisheUI;->mEffectSelectListener:Lcom/android/camera/FilterPhotoMeisheUI$OnEffectItemSelectedListener;

    return-void
.end method

.method public setNvCurrentEffectSelected(I)V
    .locals 0

    .line 404
    iget-object p0, p0, Lcom/android/camera/FilterPhotoMeisheUI;->mGLRenderer:Lcom/android/camera/meishecam/GLRenderer;

    invoke-virtual {p0, p1}, Lcom/android/camera/meishecam/GLRenderer;->setCurrentEffectSelected(I)V

    return-void
.end method

.method public setNvEffectSelected(Ljava/lang/String;Lcom/meicam/effect/sdk/NvsEffect;I)V
    .locals 0

    .line 401
    iget-object p0, p0, Lcom/android/camera/FilterPhotoMeisheUI;->mGLRenderer:Lcom/android/camera/meishecam/GLRenderer;

    const/4 p3, 0x7

    invoke-virtual {p0, p1, p2, p3}, Lcom/android/camera/meishecam/GLRenderer;->setEffectModelSelected(Ljava/lang/String;Lcom/meicam/effect/sdk/NvsEffect;I)V

    return-void
.end method

.method public setRenderCore(Lcom/meicam/effect/sdk/NvsEffectRenderCore;)V
    .locals 0

    .line 413
    iget-object p0, p0, Lcom/android/camera/FilterPhotoMeisheUI;->filterSelectorView:Lcom/android/camera/ui/FilterSelectorView;

    if-eqz p0, :cond_0

    .line 414
    invoke-virtual {p0, p1}, Lcom/android/camera/ui/FilterSelectorView;->setRenderCore(Lcom/meicam/effect/sdk/NvsEffectRenderCore;)V

    :cond_0
    return-void
.end method

.method public setRenderEffectEnable(Z)V
    .locals 0

    .line 408
    iget-object p0, p0, Lcom/android/camera/FilterPhotoMeisheUI;->mGLRenderer:Lcom/android/camera/meishecam/GLRenderer;

    if-eqz p0, :cond_0

    .line 409
    invoke-virtual {p0, p1}, Lcom/android/camera/meishecam/GLRenderer;->setRenderEffectRun(Z)V

    :cond_0
    return-void
.end method

.method public unInit()V
    .locals 3

    const-string v0, "[MEISHE_FILTER_COMMON]_uninit +"

    const-string v1, "CAM_FilterPhotoMeisheUI"

    .line 155
    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 156
    iget-object v0, p0, Lcom/android/camera/FilterPhotoMeisheUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCurrentModule()Lcom/android/camera/CaptureModule;

    move-result-object v0

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Lcom/android/camera/CaptureModule;->setGLPreviewSurfaceTexture(Landroid/graphics/SurfaceTexture;)V

    .line 157
    iget-object v0, p0, Lcom/android/camera/FilterPhotoMeisheUI;->mActivity:Lcom/android/camera/CameraActivity;

    new-instance v2, Lcom/android/camera/FilterPhotoMeisheUI$2;

    invoke-direct {v2, p0}, Lcom/android/camera/FilterPhotoMeisheUI$2;-><init>(Lcom/android/camera/FilterPhotoMeisheUI;)V

    invoke-virtual {v0, v2}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 162
    iget-object v0, p0, Lcom/android/camera/FilterPhotoMeisheUI;->mActivity:Lcom/android/camera/CameraActivity;

    new-instance v2, Lcom/android/camera/FilterPhotoMeisheUI$3;

    invoke-direct {v2, p0}, Lcom/android/camera/FilterPhotoMeisheUI$3;-><init>(Lcom/android/camera/FilterPhotoMeisheUI;)V

    invoke-virtual {v0, v2}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 169
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/android/camera/SettingsManager;->unregisterListener(Lcom/android/camera/SettingsManager$Listener;)V

    const-string p0, "[MEISHE_FILTER_COMMON]_uninit -"

    .line 170
    invoke-static {v1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public updateSP([BIII)V
    .locals 7

    mul-int p4, p2, p3

    mul-int/lit8 p4, p4, 0x3

    .line 368
    div-int/lit8 p4, p4, 0x2

    if-eqz p1, :cond_1

    .line 370
    array-length v0, p1

    if-ne v0, p4, :cond_1

    .line 371
    invoke-static {p1}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object p1

    .line 372
    invoke-virtual {p0, p1, p2, p3}, Lcom/android/camera/FilterPhotoMeisheUI;->nv21ToBitmap(Ljava/nio/ByteBuffer;II)Landroid/graphics/Bitmap;

    move-result-object p1

    .line 373
    iput-object p1, p0, Lcom/android/camera/FilterPhotoMeisheUI;->mThumbNoEffectBitmap:Landroid/graphics/Bitmap;

    .line 374
    invoke-static {p1}, Lcom/android/camera/FilterPhotoMeisheUI;->centerCrop1To1(Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;

    move-result-object p1

    const/16 p2, 0x90

    const/4 p3, 0x1

    .line 375
    invoke-static {p1, p2, p2, p3}, Landroid/graphics/Bitmap;->createScaledBitmap(Landroid/graphics/Bitmap;IIZ)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 377
    new-instance v5, Landroid/graphics/Matrix;

    invoke-direct {v5}, Landroid/graphics/Matrix;-><init>()V

    .line 378
    iget-object p1, p0, Lcom/android/camera/FilterPhotoMeisheUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {p1}, Lcom/android/camera/CameraActivity;->getCurrentModule()Lcom/android/camera/CaptureModule;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/camera/CaptureModule;->getCameraId()I

    move-result p1

    const/high16 p2, 0x40000000    # 2.0f

    if-ne p1, p3, :cond_0

    .line 379
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result p1

    int-to-float p1, p1

    div-float/2addr p1, p2

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result p3

    int-to-float p3, p3

    div-float/2addr p3, p2

    const/high16 p2, 0x43870000    # 270.0f

    invoke-virtual {v5, p2, p1, p3}, Landroid/graphics/Matrix;->setRotate(FFF)V

    const/high16 p1, -0x40800000    # -1.0f

    const/high16 p2, 0x3f800000    # 1.0f

    .line 380
    invoke-virtual {v5, p1, p2}, Landroid/graphics/Matrix;->postScale(FF)Z

    goto :goto_0

    .line 382
    :cond_0
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result p1

    int-to-float p1, p1

    div-float/2addr p1, p2

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result p3

    int-to-float p3, p3

    div-float/2addr p3, p2

    const/high16 p2, 0x42b40000    # 90.0f

    invoke-virtual {v5, p2, p1, p3}, Landroid/graphics/Matrix;->setRotate(FFF)V

    :goto_0
    const/4 v1, 0x0

    const/4 v2, 0x0

    .line 384
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v3

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v4

    const/4 v6, 0x1

    invoke-static/range {v0 .. v6}, Landroid/graphics/Bitmap;->createBitmap(Landroid/graphics/Bitmap;IIIILandroid/graphics/Matrix;Z)Landroid/graphics/Bitmap;

    move-result-object p1

    .line 387
    new-instance p2, Landroid/os/Message;

    invoke-direct {p2}, Landroid/os/Message;-><init>()V

    const/16 p3, 0xb

    .line 388
    iput p3, p2, Landroid/os/Message;->what:I

    .line 389
    iput-object p1, p2, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 390
    iget-object p0, p0, Lcom/android/camera/FilterPhotoMeisheUI;->mHandler:Landroid/os/Handler;

    invoke-virtual {p0, p2}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    :cond_1
    return-void
.end method
