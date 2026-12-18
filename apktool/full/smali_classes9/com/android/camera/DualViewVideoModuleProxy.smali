.class public Lcom/android/camera/DualViewVideoModuleProxy;
.super Lcom/android/camera/VideoModuleProxy;
.source "DualViewVideoModuleProxy.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "MOTOCAM_DualViewVideoModuleProxy"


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

.field private mFlashOverlay:Landroid/view/View;

.field private mGLRenderer:Lcom/android/camera/GLUtils/GLRenderer;

.field mJpegData:[B

.field private mParent:Landroid/widget/FrameLayout;

.field protected mPauseButton:Lcom/android/camera/PauseButton;

.field private mUI:Lcom/android/camera/DualViewVideoUI;

.field private mVideoRootView:Landroid/widget/FrameLayout;

.field protected mVideoSnapshot:Lcom/android/camera/ui/RotateImageView;

.field protected modeIcon:Lcom/android/camera/ui/SpecialCameraPopup;


# direct methods
.method public constructor <init>(Lcom/android/camera/CameraActivity;)V
    .locals 0

    .line 67
    invoke-direct {p0, p1}, Lcom/android/camera/VideoModuleProxy;-><init>(Lcom/android/camera/CameraActivity;)V

    .line 56
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lcom/android/camera/DualViewVideoModuleProxy;->firstLines:Ljava/util/List;

    const/4 p1, 0x0

    .line 58
    iput-object p1, p0, Lcom/android/camera/DualViewVideoModuleProxy;->mJpegData:[B

    .line 60
    iput-object p1, p0, Lcom/android/camera/DualViewVideoModuleProxy;->mGLRenderer:Lcom/android/camera/GLUtils/GLRenderer;

    return-void
.end method

.method static synthetic access$000(Lcom/android/camera/DualViewVideoModuleProxy;)Landroid/view/View;
    .locals 0

    .line 51
    iget-object p0, p0, Lcom/android/camera/DualViewVideoModuleProxy;->mFlashOverlay:Landroid/view/View;

    return-object p0
.end method

.method static synthetic access$100(Lcom/android/camera/DualViewVideoModuleProxy;)Landroid/widget/FrameLayout;
    .locals 0

    .line 51
    iget-object p0, p0, Lcom/android/camera/DualViewVideoModuleProxy;->mParent:Landroid/widget/FrameLayout;

    return-object p0
.end method

.method private updateExifInfo(Landroid/graphics/Bitmap;J)[B
    .locals 9

    .line 234
    new-instance v0, Lcom/android/camera/exif/ExifInterface;

    invoke-direct {v0}, Lcom/android/camera/exif/ExifInterface;-><init>()V

    invoke-virtual {v0}, Lcom/android/camera/exif/ExifInterface;->addMakeAndModelTag()Z

    .line 235
    iget-object p0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getOrientation()I

    move-result p0

    invoke-virtual {v0, p0}, Lcom/android/camera/exif/ExifInterface;->addOrientationTag(I)Z

    .line 236
    sget p0, Lcom/android/camera/exif/ExifInterface;->TAG_DATE_TIME:I

    invoke-static {}, Ljava/util/TimeZone;->getDefault()Ljava/util/TimeZone;

    move-result-object v1

    invoke-virtual {v0, p0, p2, p3, v1}, Lcom/android/camera/exif/ExifInterface;->addDateTimeStampTag(IJLjava/util/TimeZone;)Z

    const/4 p0, 0x0

    .line 240
    :try_start_0
    new-instance p2, Ljava/io/ByteArrayOutputStream;

    invoke-direct {p2}, Ljava/io/ByteArrayOutputStream;-><init>()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_4
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 242
    :try_start_1
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result p3

    .line 243
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v7

    .line 244
    invoke-static {p3, v7, p1}, Lcom/android/camera/ui/tabedit/ImageUtils;->getNV21(IILandroid/graphics/Bitmap;)[B

    move-result-object v2

    .line 245
    new-instance p1, Landroid/graphics/YuvImage;

    const/16 v3, 0x11

    const/4 v6, 0x0

    move-object v1, p1

    move v4, p3

    move v5, v7

    invoke-direct/range {v1 .. v6}, Landroid/graphics/YuvImage;-><init>([BIII[I)V

    .line 247
    new-instance v1, Landroid/graphics/Rect;

    const/4 v2, 0x0

    invoke-direct {v1, v2, v2, p3, v7}, Landroid/graphics/Rect;-><init>(IIII)V

    const/16 p3, 0x64

    invoke-virtual {p1, v1, p3, p2}, Landroid/graphics/YuvImage;->compressToJpeg(Landroid/graphics/Rect;ILjava/io/OutputStream;)Z

    .line 248
    new-instance p1, Ljava/io/ByteArrayOutputStream;

    invoke-direct {p1}, Ljava/io/ByteArrayOutputStream;-><init>()V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_3
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 249
    :try_start_2
    invoke-virtual {p2}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p3

    invoke-virtual {v0, p3, p1}, Lcom/android/camera/exif/ExifInterface;->writeExif([BLjava/io/OutputStream;)V

    .line 250
    invoke-virtual {p1}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p0
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 256
    :try_start_3
    invoke-virtual {p2}, Ljava/io/ByteArrayOutputStream;->close()V
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_0

    goto :goto_0

    :catch_0
    move-exception p2

    .line 258
    invoke-virtual {p2}, Ljava/io/IOException;->printStackTrace()V

    .line 263
    :goto_0
    :try_start_4
    invoke-virtual {p1}, Ljava/io/ByteArrayOutputStream;->close()V
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_1

    goto :goto_1

    :catch_1
    move-exception p1

    .line 265
    invoke-virtual {p1}, Ljava/io/IOException;->printStackTrace()V

    :goto_1
    return-object p0

    :catch_2
    move-exception p3

    goto :goto_2

    :catchall_0
    move-exception p1

    move-object v8, p1

    move-object p1, p0

    move-object p0, v8

    goto :goto_5

    :catch_3
    move-exception p3

    move-object p1, p0

    goto :goto_2

    :catchall_1
    move-exception p1

    move-object p2, p0

    move-object p0, p1

    move-object p1, p2

    goto :goto_5

    :catch_4
    move-exception p3

    move-object p1, p0

    move-object p2, p1

    :goto_2
    :try_start_5
    const-string v0, "MOTOCAM_DualViewVideoModuleProxy"

    const-string v1, "Cannot set exif"

    .line 252
    invoke-static {v0, v1, p3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    if-eqz p2, :cond_0

    .line 256
    :try_start_6
    invoke-virtual {p2}, Ljava/io/ByteArrayOutputStream;->close()V
    :try_end_6
    .catch Ljava/io/IOException; {:try_start_6 .. :try_end_6} :catch_5

    goto :goto_3

    :catch_5
    move-exception p2

    .line 258
    invoke-virtual {p2}, Ljava/io/IOException;->printStackTrace()V

    :cond_0
    :goto_3
    if-eqz p1, :cond_1

    .line 263
    :try_start_7
    invoke-virtual {p1}, Ljava/io/ByteArrayOutputStream;->close()V
    :try_end_7
    .catch Ljava/io/IOException; {:try_start_7 .. :try_end_7} :catch_6

    goto :goto_4

    :catch_6
    move-exception p1

    .line 265
    invoke-virtual {p1}, Ljava/io/IOException;->printStackTrace()V

    :cond_1
    :goto_4
    return-object p0

    :catchall_2
    move-exception p0

    :goto_5
    if-eqz p2, :cond_2

    .line 256
    :try_start_8
    invoke-virtual {p2}, Ljava/io/ByteArrayOutputStream;->close()V
    :try_end_8
    .catch Ljava/io/IOException; {:try_start_8 .. :try_end_8} :catch_7

    goto :goto_6

    :catch_7
    move-exception p2

    .line 258
    invoke-virtual {p2}, Ljava/io/IOException;->printStackTrace()V

    :cond_2
    :goto_6
    if-eqz p1, :cond_3

    .line 263
    :try_start_9
    invoke-virtual {p1}, Ljava/io/ByteArrayOutputStream;->close()V
    :try_end_9
    .catch Ljava/io/IOException; {:try_start_9 .. :try_end_9} :catch_8

    goto :goto_7

    :catch_8
    move-exception p1

    .line 265
    invoke-virtual {p1}, Ljava/io/IOException;->printStackTrace()V

    .line 268
    :cond_3
    :goto_7
    throw p0
.end method


# virtual methods
.method public captureDualVideoSnapshot()V
    .locals 17

    move-object/from16 v0, p0

    .line 209
    iget-object v1, v0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v1}, Lcom/android/camera/CameraActivity;->getCurrentModule()Lcom/android/camera/CaptureModule;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/camera/CaptureModule;->getCaptureUI()Lcom/android/camera/CaptureUI;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/camera/CaptureUI;->getTextureViewContentForTakePicture()Landroid/graphics/Bitmap;

    move-result-object v1

    const-string v2, "MOTOCAM_DualViewVideoModuleProxy"

    if-nez v1, :cond_0

    const-string v0, "[DualView] srcBitmap == null"

    .line 211
    invoke-static {v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_0
    const-string v3, "captureDualVideoSnapshot"

    .line 214
    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 215
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v7

    const/4 v3, 0x0

    .line 216
    invoke-static {v7, v8, v3}, Lcom/android/camera/util/CameraUtil;->createJpegName(JZ)Ljava/lang/String;

    move-result-object v6

    .line 217
    invoke-direct {v0, v1, v7, v8}, Lcom/android/camera/DualViewVideoModuleProxy;->updateExifInfo(Landroid/graphics/Bitmap;J)[B

    move-result-object v3

    iput-object v3, v0, Lcom/android/camera/DualViewVideoModuleProxy;->mJpegData:[B

    if-eqz v3, :cond_1

    .line 218
    array-length v4, v3

    const/16 v5, 0xa

    if-le v4, v5, :cond_1

    .line 219
    invoke-static {v3}, Lcom/android/camera/Exif;->getExif([B)Lcom/android/camera/exif/ExifInterface;

    move-result-object v13

    .line 220
    iget-object v2, v0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v2}, Lcom/android/camera/CameraActivity;->getMediaSaveService()Lcom/android/camera/MediaSaveService;

    move-result-object v4

    iget-object v5, v0, Lcom/android/camera/DualViewVideoModuleProxy;->mJpegData:[B

    iget-object v2, v0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    .line 221
    invoke-virtual {v2}, Lcom/android/camera/CameraActivity;->getCurrentModule()Lcom/android/camera/CaptureModule;

    move-result-object v2

    invoke-virtual {v2}, Lcom/android/camera/CaptureModule;->getLocationManager()Lcom/android/camera/LocationManager;

    move-result-object v2

    invoke-virtual {v2}, Lcom/android/camera/LocationManager;->getCurrentLocation()Landroid/location/Location;

    move-result-object v9

    const/16 v10, 0x500

    const/16 v11, 0x2d0

    iget-object v2, v0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    .line 224
    invoke-virtual {v2}, Lcom/android/camera/CameraActivity;->getOrientation()I

    move-result v12

    iget-object v2, v0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    .line 225
    invoke-virtual {v2}, Lcom/android/camera/CameraActivity;->getCurrentModule()Lcom/android/camera/CaptureModule;

    move-result-object v2

    invoke-virtual {v2}, Lcom/android/camera/CaptureModule;->getMediaSavedListener()Lcom/android/camera/MediaSaveService$OnMediaSavedListener;

    move-result-object v14

    iget-object v0, v0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    .line 226
    invoke-virtual {v0}, Landroid/app/Activity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v15

    const-string v16, "jpeg"

    .line 220
    invoke-virtual/range {v4 .. v16}, Lcom/android/camera/MediaSaveService;->addImage([BLjava/lang/String;JLandroid/location/Location;IIILcom/android/camera/exif/ExifInterface;Lcom/android/camera/MediaSaveService$OnMediaSavedListener;Landroid/content/ContentResolver;Ljava/lang/String;)V

    goto :goto_0

    :cond_1
    const-string v0, "[DualView] jpegData == null"

    .line 228
    invoke-static {v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 230
    :goto_0
    invoke-virtual {v1}, Landroid/graphics/Bitmap;->recycle()V

    return-void
.end method

.method public clearSettingsFromCameraDevice(Landroid/hardware/camera2/CaptureRequest$Builder;)V
    .locals 0

    .line 291
    invoke-super {p0, p1}, Lcom/android/camera/ModuleProxyBase;->clearSettingsFromCameraDevice(Landroid/hardware/camera2/CaptureRequest$Builder;)V

    return-void
.end method

.method public getCameraID()I
    .locals 1

    const/4 v0, 0x0

    .line 162
    iput v0, p0, Lcom/android/camera/VideoModuleProxy;->mCameraId:I

    return v0
.end method

.method public getDualViewPreviewSwapButton()Landroid/widget/ImageButton;
    .locals 0

    .line 94
    iget-object p0, p0, Lcom/android/camera/DualViewVideoModuleProxy;->mUI:Lcom/android/camera/DualViewVideoUI;

    invoke-virtual {p0}, Lcom/android/camera/DualViewVideoUI;->getDualViewPreviewSwapButton()Landroid/widget/ImageButton;

    move-result-object p0

    return-object p0
.end method

.method public getGLRenderer()Lcom/android/camera/GLUtils/GLRenderer;
    .locals 0

    .line 90
    iget-object p0, p0, Lcom/android/camera/DualViewVideoModuleProxy;->mGLRenderer:Lcom/android/camera/GLUtils/GLRenderer;

    return-object p0
.end method

.method public getPictureSize()Ljava/lang/String;
    .locals 0

    .line 0
    const-string p0, "1280x720"

    return-object p0
.end method

.method public getPreviewSize()Ljava/lang/String;
    .locals 0

    .line 0
    const-string p0, "1280x720"

    return-object p0
.end method

.method public getSnapshotButtonView()Lcom/android/camera/ui/RotateImageView;
    .locals 0

    .line 112
    iget-object p0, p0, Lcom/android/camera/DualViewVideoModuleProxy;->mVideoSnapshot:Lcom/android/camera/ui/RotateImageView;

    return-object p0
.end method

.method public getSpecialCameraPopup()Lcom/android/camera/ui/SpecialCameraPopup;
    .locals 0

    .line 103
    iget-object p0, p0, Lcom/android/camera/DualViewVideoModuleProxy;->modeIcon:Lcom/android/camera/ui/SpecialCameraPopup;

    return-object p0
.end method

.method public init()V
    .locals 2

    const-string v0, "MOTOCAM_DualViewVideoModuleProxy"

    const-string v1, "[DualView] init "

    .line 72
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 74
    invoke-virtual {p0}, Lcom/android/camera/VideoModuleProxy;->initSettingList()V

    .line 76
    invoke-virtual {p0}, Lcom/android/camera/DualViewVideoModuleProxy;->initPrivateUI()V

    .line 77
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/android/camera/SettingsManager;->registerListener(Lcom/android/camera/SettingsManager$Listener;)V

    .line 78
    new-instance v0, Lcom/android/camera/ui/SpecialCameraPopup;

    iget-object v1, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-direct {v0, v1}, Lcom/android/camera/ui/SpecialCameraPopup;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/android/camera/DualViewVideoModuleProxy;->modeIcon:Lcom/android/camera/ui/SpecialCameraPopup;

    return-void
.end method

.method public initGLRenderer()V
    .locals 2

    .line 82
    new-instance v0, Lcom/android/camera/GLUtils/GLRenderer;

    iget-object v1, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-direct {v0, v1}, Lcom/android/camera/GLUtils/GLRenderer;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/android/camera/DualViewVideoModuleProxy;->mGLRenderer:Lcom/android/camera/GLUtils/GLRenderer;

    .line 83
    :catch_0
    :goto_0
    iget-object v0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCurrentModule()Lcom/android/camera/CaptureModule;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/CaptureModule;->getCaptureUI()Lcom/android/camera/CaptureUI;

    move-result-object v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCurrentModule()Lcom/android/camera/CaptureModule;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/CaptureModule;->getCaptureUI()Lcom/android/camera/CaptureUI;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/CaptureUI;->getSurfaceTexture()Landroid/graphics/SurfaceTexture;

    move-result-object v0

    if-nez v0, :cond_0

    goto :goto_1

    .line 86
    :cond_0
    iget-object v0, p0, Lcom/android/camera/DualViewVideoModuleProxy;->mGLRenderer:Lcom/android/camera/GLUtils/GLRenderer;

    iget-object p0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getCurrentModule()Lcom/android/camera/CaptureModule;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/camera/CaptureModule;->getCaptureUI()Lcom/android/camera/CaptureUI;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/camera/CaptureUI;->getSurfaceTexture()Landroid/graphics/SurfaceTexture;

    move-result-object p0

    const/4 v1, 0x1

    invoke-virtual {v0, p0, v1}, Lcom/android/camera/GLUtils/GLRenderer;->init(Landroid/graphics/SurfaceTexture;I)V

    return-void

    :cond_1
    :goto_1
    const-wide/16 v0, 0x5

    .line 84
    :try_start_0
    invoke-static {v0, v1}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0
.end method

.method protected initPrivateUI()V
    .locals 4

    const-string v0, "MOTOCAM_DualViewVideoModuleProxy"

    const-string v1, "initPrivateUI "

    .line 117
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 118
    invoke-virtual {p0}, Lcom/android/camera/DualViewVideoModuleProxy;->initVideoShutterButton()V

    .line 119
    iget-object v0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getPrivateLayoutContainer()Landroid/widget/FrameLayout;

    move-result-object v0

    iput-object v0, p0, Lcom/android/camera/DualViewVideoModuleProxy;->mVideoRootView:Landroid/widget/FrameLayout;

    .line 120
    iget-object v0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    const-string v1, "layout_inflater"

    .line 121
    invoke-virtual {v0, v1}, Landroid/app/Activity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/LayoutInflater;

    .line 122
    iget-object v1, p0, Lcom/android/camera/DualViewVideoModuleProxy;->mVideoRootView:Landroid/widget/FrameLayout;

    const/4 v2, 0x1

    const v3, 0x7f0c00f0

    invoke-virtual {v0, v3, v1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    .line 123
    iget-object v0, p0, Lcom/android/camera/DualViewVideoModuleProxy;->mVideoRootView:Landroid/widget/FrameLayout;

    const v1, 0x7f0903a9

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/android/camera/PauseButton;

    iput-object v0, p0, Lcom/android/camera/DualViewVideoModuleProxy;->mPauseButton:Lcom/android/camera/PauseButton;

    .line 124
    invoke-virtual {v0, p0}, Lcom/android/camera/PauseButton;->setOnPauseButtonListener(Lcom/android/camera/PauseButton$OnPauseButtonListener;)V

    .line 125
    iget-object v0, p0, Lcom/android/camera/DualViewVideoModuleProxy;->mVideoRootView:Landroid/widget/FrameLayout;

    const v1, 0x7f090154

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/android/camera/DualViewVideoModuleProxy;->mFlashOverlay:Landroid/view/View;

    .line 126
    iget-object v0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCurrentModule()Lcom/android/camera/CaptureModule;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/CaptureModule;->getCaptureUI()Lcom/android/camera/CaptureUI;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/CaptureUI;->initRecordingText()V

    .line 127
    iget-object v0, p0, Lcom/android/camera/DualViewVideoModuleProxy;->mVideoRootView:Landroid/widget/FrameLayout;

    const v1, 0x7f0903ac

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/android/camera/ui/RotateImageView;

    iput-object v0, p0, Lcom/android/camera/DualViewVideoModuleProxy;->mVideoSnapshot:Lcom/android/camera/ui/RotateImageView;

    .line 128
    new-instance v1, Lcom/android/camera/DualViewVideoModuleProxy$1;

    invoke-direct {v1, p0}, Lcom/android/camera/DualViewVideoModuleProxy$1;-><init>(Lcom/android/camera/DualViewVideoModuleProxy;)V

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 139
    new-instance v0, Lcom/android/camera/DualViewVideoUI;

    iget-object v1, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-direct {v0, v1, p0}, Lcom/android/camera/DualViewVideoUI;-><init>(Lcom/android/camera/CameraActivity;Lcom/android/camera/DualViewVideoModuleProxy;)V

    iput-object v0, p0, Lcom/android/camera/DualViewVideoModuleProxy;->mUI:Lcom/android/camera/DualViewVideoUI;

    .line 140
    invoke-virtual {v0}, Lcom/android/camera/DualViewVideoUI;->init()V

    .line 141
    iget-object v0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCameraUI()Lcom/android/camera/CameraUI;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/CameraUI;->clearTopBarContainer()V

    .line 142
    iget-object v0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCameraUI()Lcom/android/camera/CameraUI;

    move-result-object v0

    iget-object v1, p0, Lcom/android/camera/VideoModuleProxy;->mSettingsIcon:Lcom/android/camera/ui/CameraSettingPopupList;

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-virtual {v0, v1, v2}, Lcom/android/camera/CameraUI;->fitTopBarMenu(Landroid/view/View;F)V

    .line 143
    iget-object p0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/android/camera/CameraActivity;->setControlPanelButtonVisible(Z)V

    return-void
.end method

.method public initVideoShutterButton()V
    .locals 2

    .line 107
    iget-object v0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/android/camera/CaptureUI;->setVideoBtnPlayVisible(Z)V

    .line 108
    iget-object p0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object p0

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/android/camera/CaptureUI;->setShutterButtonVisible(Z)V

    return-void
.end method

.method public needRemoveSettingItems()V
    .locals 6

    .line 296
    iget-object v0, p0, Lcom/android/camera/VideoModuleProxy;->mSettingsIcon:Lcom/android/camera/ui/CameraSettingPopupList;

    if-nez v0, :cond_0

    return-void

    .line 300
    :cond_0
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v0

    invoke-virtual {p0}, Lcom/android/camera/DualViewVideoModuleProxy;->getCameraID()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/camera/SettingsManager;->isFacingFront(I)Z

    move-result v0

    const/4 v1, 0x0

    .line 301
    :goto_0
    iget-object v2, p0, Lcom/android/camera/VideoModuleProxy;->arrayKey:[Ljava/lang/String;

    array-length v3, v2

    if-ge v1, v3, :cond_f

    .line 302
    aget-object v2, v2, v1

    const-string v3, "pref_camera2_picturesize_key"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    const/4 v3, -0x1

    if-eqz v2, :cond_1

    .line 303
    iget-object v2, p0, Lcom/android/camera/VideoModuleProxy;->arrayWhichRow:[I

    aput v3, v2, v1

    .line 305
    :cond_1
    iget-object v2, p0, Lcom/android/camera/VideoModuleProxy;->arrayKey:[Ljava/lang/String;

    aget-object v2, v2, v1

    const-string v4, "pref_camera2_scene_recognition_key"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    .line 306
    iget-object v2, p0, Lcom/android/camera/VideoModuleProxy;->arrayWhichRow:[I

    aput v3, v2, v1

    .line 308
    :cond_2
    iget-object v2, p0, Lcom/android/camera/VideoModuleProxy;->arrayKey:[Ljava/lang/String;

    aget-object v2, v2, v1

    const-string v4, "pref_camera2_savepath_key"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3

    .line 309
    invoke-static {}, Lcom/android/camera/Storage;->isWriteable()Z

    move-result v2

    if-nez v2, :cond_3

    iget-object v2, p0, Lcom/android/camera/VideoModuleProxy;->arrayWhichRow:[I

    aput v3, v2, v1

    .line 311
    :cond_3
    iget-object v2, p0, Lcom/android/camera/VideoModuleProxy;->arrayKey:[Ljava/lang/String;

    aget-object v2, v2, v1

    const-string v4, "pref_camera2_selfiemirror_key"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4

    if-nez v0, :cond_4

    .line 313
    iget-object v2, p0, Lcom/android/camera/VideoModuleProxy;->arrayWhichRow:[I

    aput v3, v2, v1

    .line 315
    :cond_4
    iget-object v2, p0, Lcom/android/camera/VideoModuleProxy;->arrayKey:[Ljava/lang/String;

    aget-object v2, v2, v1

    const-string v4, "pref_camera2_auto_night_scene_key"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_5

    .line 316
    iget-object v2, p0, Lcom/android/camera/VideoModuleProxy;->arrayWhichRow:[I

    aput v3, v2, v1

    .line 318
    :cond_5
    iget-object v2, p0, Lcom/android/camera/VideoModuleProxy;->arrayKey:[Ljava/lang/String;

    aget-object v2, v2, v1

    const-string v4, "pref_camera2_48M_key"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_7

    .line 319
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v2

    invoke-virtual {v2}, Lcom/android/camera/SettingsManager;->isSupportSetting48M()Z

    move-result v2

    if-eqz v2, :cond_6

    iget-object v2, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    .line 320
    invoke-virtual {v2}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result v2

    if-eqz v2, :cond_9

    .line 321
    :cond_6
    iget-object v2, p0, Lcom/android/camera/VideoModuleProxy;->arrayWhichRow:[I

    aput v3, v2, v1

    goto :goto_1

    .line 323
    :cond_7
    iget-object v2, p0, Lcom/android/camera/VideoModuleProxy;->arrayKey:[Ljava/lang/String;

    aget-object v2, v2, v1

    const-string v4, "pref_camera2_20M_back_key"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_9

    .line 324
    iget-object v2, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v2}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v4, 0x7f050028

    invoke-virtual {v2, v4}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v2

    if-eqz v2, :cond_8

    iget-object v2, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    .line 325
    invoke-virtual {v2}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result v2

    if-eqz v2, :cond_9

    .line 326
    :cond_8
    iget-object v2, p0, Lcom/android/camera/VideoModuleProxy;->arrayWhichRow:[I

    aput v3, v2, v1

    .line 329
    :cond_9
    :goto_1
    iget-object v2, p0, Lcom/android/camera/VideoModuleProxy;->arrayKey:[Ljava/lang/String;

    aget-object v2, v2, v1

    const-string v4, "pref_camera2_20M_front_key"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_b

    .line 330
    iget-object v2, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v2}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v4, 0x7f050029

    invoke-virtual {v2, v4}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v2

    if-eqz v2, :cond_a

    iget-object v2, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    .line 331
    invoke-virtual {v2}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result v2

    if-eqz v2, :cond_b

    .line 332
    :cond_a
    iget-object v2, p0, Lcom/android/camera/VideoModuleProxy;->arrayWhichRow:[I

    aput v3, v2, v1

    .line 335
    :cond_b
    iget-object v2, p0, Lcom/android/camera/VideoModuleProxy;->arrayKey:[Ljava/lang/String;

    aget-object v2, v2, v1

    const-string v4, "pref_camera2_watermark_key"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    const v4, 0x7f050043

    if-eqz v2, :cond_c

    if-eqz v0, :cond_c

    .line 336
    iget-object v2, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v2}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2, v4}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v2

    if-nez v2, :cond_c

    iget-object v2, p0, Lcom/android/camera/VideoModuleProxy;->arrayWhichRow:[I

    aput v3, v2, v1

    .line 338
    :cond_c
    iget-object v2, p0, Lcom/android/camera/VideoModuleProxy;->arrayKey:[Ljava/lang/String;

    aget-object v2, v2, v1

    const-string v5, "pref_camera2_time_watermark_key"

    invoke-virtual {v2, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_e

    .line 339
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v2

    invoke-virtual {v2}, Lcom/android/camera/SettingsManager;->isSupportTimeWaterMark()Z

    move-result v2

    if-eqz v2, :cond_d

    if-eqz v0, :cond_e

    iget-object v2, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    .line 340
    invoke-virtual {v2}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2, v4}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v2

    if-nez v2, :cond_e

    :cond_d
    iget-object v2, p0, Lcom/android/camera/VideoModuleProxy;->arrayWhichRow:[I

    aput v3, v2, v1

    :cond_e
    add-int/lit8 v1, v1, 0x1

    goto/16 :goto_0

    .line 343
    :cond_f
    iget-object v0, p0, Lcom/android/camera/VideoModuleProxy;->mSettingsIcon:Lcom/android/camera/ui/CameraSettingPopupList;

    iget-object p0, p0, Lcom/android/camera/VideoModuleProxy;->arrayWhichRow:[I

    invoke-virtual {v0, p0}, Lcom/android/camera/ui/CameraSettingPopupList;->rewriteWhichRow([I)V

    return-void
.end method

.method public onBackPressed()Z
    .locals 3

    .line 193
    iget-object v0, p0, Lcom/android/camera/DualViewVideoModuleProxy;->modeIcon:Lcom/android/camera/ui/SpecialCameraPopup;

    invoke-virtual {v0}, Lcom/android/camera/ui/SpecialCameraPopup;->showsPopup()Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    .line 194
    iget-object v0, p0, Lcom/android/camera/DualViewVideoModuleProxy;->modeIcon:Lcom/android/camera/ui/SpecialCameraPopup;

    invoke-virtual {v0}, Lcom/android/camera/ui/SpecialCameraPopup;->closePopup()V

    move v0, v1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 197
    :goto_0
    iget-object v2, p0, Lcom/android/camera/VideoModuleProxy;->mSettingsIcon:Lcom/android/camera/ui/CameraSettingPopupList;

    invoke-virtual {v2}, Lcom/android/camera/ui/CameraSettingPopupList;->showsPopup()Z

    move-result v2

    if-eqz v2, :cond_1

    .line 198
    iget-object v0, p0, Lcom/android/camera/VideoModuleProxy;->mSettingsIcon:Lcom/android/camera/ui/CameraSettingPopupList;

    invoke-virtual {v0}, Lcom/android/camera/ui/CameraSettingPopupList;->closePopup()Z

    move v0, v1

    .line 201
    :cond_1
    iget-object v2, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v2}, Lcom/android/camera/CameraActivity;->getCurrentModule()Lcom/android/camera/CaptureModule;

    move-result-object v2

    invoke-virtual {v2}, Lcom/android/camera/CaptureModule;->isRecordingVideo()Z

    move-result v2

    if-eqz v2, :cond_2

    .line 202
    iget-object p0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getCurrentModule()Lcom/android/camera/CaptureModule;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/camera/CaptureModule;->stopRecordingVideoAndSwitchPic()V

    goto :goto_1

    :cond_2
    move v1, v0

    :goto_1
    return v1
.end method

.method public onMediaSaved()V
    .locals 2

    const-string v0, "MOTOCAM_DualViewVideoModuleProxy"

    const-string v1, "[DualView] onMediaSaved"

    .line 273
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 274
    iget-object v0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    iget-object p0, p0, Lcom/android/camera/DualViewVideoModuleProxy;->mJpegData:[B

    const/4 v1, 0x0

    invoke-virtual {v0, p0, v1}, Lcom/android/camera/CameraActivity;->updateThumbnail([BZ)V

    return-void
.end method

.method public onShutterButtonClick()V
    .locals 2

    const-string v0, "MOTOCAM_DualViewVideoModuleProxy"

    const-string v1, "[DualViewVideo] onShutterButtonClick"

    .line 184
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 185
    iget-object v0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCurrentModule()Lcom/android/camera/CaptureModule;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/CaptureModule;->onDualVideoButtonClick()V

    .line 186
    invoke-virtual {p0}, Lcom/android/camera/VideoModuleProxy;->closeSettingPopupList()Z

    .line 187
    invoke-virtual {p0}, Lcom/android/camera/VideoModuleProxy;->closeModePopupList()V

    return-void
.end method

.method protected removePrivateUI()V
    .locals 2

    const-string v0, "MOTOCAM_DualViewVideoModuleProxy"

    const-string v1, "[DualView] removePrivateUI "

    .line 148
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 149
    iget-object v0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    new-instance v1, Lcom/android/camera/DualViewVideoModuleProxy$2;

    invoke-direct {v1, p0}, Lcom/android/camera/DualViewVideoModuleProxy$2;-><init>(Lcom/android/camera/DualViewVideoModuleProxy;)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public setDualViewBottomLayoutVisible(Z)V
    .locals 0

    .line 98
    iget-object p0, p0, Lcom/android/camera/DualViewVideoModuleProxy;->mUI:Lcom/android/camera/DualViewVideoUI;

    invoke-virtual {p0, p1}, Lcom/android/camera/DualViewVideoUI;->setDualViewBottomLayoutVisible(Z)V

    return-void
.end method

.method public unInit()V
    .locals 2

    .line 279
    invoke-super {p0}, Lcom/android/camera/VideoModuleProxy;->unInit()V

    const-string v0, "MOTOCAM_DualViewVideoModuleProxy"

    const-string v1, "[DualView] unInit "

    .line 280
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 281
    iget-object v0, p0, Lcom/android/camera/DualViewVideoModuleProxy;->mUI:Lcom/android/camera/DualViewVideoUI;

    invoke-virtual {v0}, Lcom/android/camera/DualViewVideoUI;->unInit()V

    .line 282
    invoke-virtual {p0}, Lcom/android/camera/DualViewVideoModuleProxy;->removePrivateUI()V

    .line 283
    iget-object v0, p0, Lcom/android/camera/DualViewVideoModuleProxy;->mGLRenderer:Lcom/android/camera/GLUtils/GLRenderer;

    if-eqz v0, :cond_0

    .line 284
    invoke-virtual {v0}, Lcom/android/camera/GLUtils/GLRenderer;->destroy()V

    const/4 v0, 0x0

    .line 285
    iput-object v0, p0, Lcom/android/camera/DualViewVideoModuleProxy;->mGLRenderer:Lcom/android/camera/GLUtils/GLRenderer;

    :cond_0
    return-void
.end method
