.class public Lcom/android/camera/DualViewCaptureModuleProxy;
.super Lcom/android/camera/PhotoModuleProxy;
.source "DualViewCaptureModuleProxy.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "MOTOCAM_DualViewCaptureModuleProxy"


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

.field private mGLRenderer:Lcom/android/camera/GLUtils/GLRenderer;

.field mJpegData:[B

.field private mParent:Landroid/widget/FrameLayout;

.field private mUI:Lcom/android/camera/DualViewCaptureUI;

.field protected modeIcon:Lcom/android/camera/ui/SpecialCameraPopup;


# direct methods
.method public constructor <init>(Lcom/android/camera/CameraActivity;)V
    .locals 0

    .line 61
    invoke-direct {p0, p1}, Lcom/android/camera/PhotoModuleProxy;-><init>(Lcom/android/camera/CameraActivity;)V

    .line 53
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lcom/android/camera/DualViewCaptureModuleProxy;->firstLines:Ljava/util/List;

    const/4 p1, 0x0

    .line 55
    iput-object p1, p0, Lcom/android/camera/DualViewCaptureModuleProxy;->mJpegData:[B

    .line 58
    iput-object p1, p0, Lcom/android/camera/DualViewCaptureModuleProxy;->mGLRenderer:Lcom/android/camera/GLUtils/GLRenderer;

    return-void
.end method

.method static synthetic access$000(Lcom/android/camera/DualViewCaptureModuleProxy;)Landroid/widget/FrameLayout;
    .locals 0

    .line 48
    iget-object p0, p0, Lcom/android/camera/DualViewCaptureModuleProxy;->mParent:Landroid/widget/FrameLayout;

    return-object p0
.end method

.method private addWaterBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;
    .locals 12

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return-object v0

    .line 203
    :cond_0
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    .line 204
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v2

    .line 205
    invoke-virtual {p2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v3

    .line 206
    invoke-virtual {p2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v4

    .line 207
    iget-object v5, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v5}, Lcom/android/camera/CameraActivity;->getCurrentModule()Lcom/android/camera/CaptureModule;

    move-result-object v5

    invoke-virtual {v5}, Lcom/android/camera/CaptureModule;->isWaterMaskOn()Z

    move-result v6

    .line 208
    iget-object p0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getCurrentModule()Lcom/android/camera/CaptureModule;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/camera/CaptureModule;->isTimeWaterMaskOn()Z

    move-result v7

    .line 209
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object p0

    const-string v5, "pref_camera2_signature_watermark_key"

    invoke-virtual {p0, v5}, Lcom/android/camera/SettingsManager;->getValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    .line 211
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v9

    new-instance v11, Landroid/util/Size;

    invoke-direct {v11, v1, v2}, Landroid/util/Size;-><init>(II)V

    .line 210
    invoke-static/range {v6 .. v11}, Lcom/android/camera/WatermarkGenerator;->createWatermarkBitmap(ZZLjava/lang/String;JLandroid/util/Size;)Landroid/graphics/Bitmap;

    move-result-object p0

    .line 212
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v5

    .line 213
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result p0

    .line 214
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "mbitmap.getHeight = "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, " ; mbitmap.getHeight = "

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v5, "MOTOCAM_DualViewCaptureModuleProxy"

    invoke-static {v5, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 215
    sget-object p0, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v1, v2, p0}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object p0

    .line 216
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v6

    .line 217
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v7

    .line 218
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "newb.getHeight = "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, " ; newb.getWidth = "

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 219
    new-instance v5, Landroid/graphics/Canvas;

    invoke-direct {v5, p0}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 220
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v6

    if-nez v6, :cond_1

    const/4 v6, 0x0

    invoke-virtual {v5, p1, v6, v6, v0}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    .line 221
    :cond_1
    invoke-virtual {p2}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result p1

    if-nez p1, :cond_2

    sub-int/2addr v1, v3

    add-int/lit8 v1, v1, 0x5

    int-to-float p1, v1

    sub-int/2addr v2, v4

    add-int/lit8 v2, v2, 0x5

    int-to-float v1, v2

    invoke-virtual {v5, p2, p1, v1, v0}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    :cond_2
    return-object p0
.end method

.method private updateExifInfo(Landroid/graphics/Bitmap;J)[B
    .locals 9

    .line 226
    new-instance v0, Lcom/android/camera/exif/ExifInterface;

    invoke-direct {v0}, Lcom/android/camera/exif/ExifInterface;-><init>()V

    invoke-virtual {v0}, Lcom/android/camera/exif/ExifInterface;->addMakeAndModelTag()Z

    .line 227
    iget-object p0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getOrientation()I

    move-result p0

    invoke-virtual {v0, p0}, Lcom/android/camera/exif/ExifInterface;->addOrientationTag(I)Z

    .line 228
    sget p0, Lcom/android/camera/exif/ExifInterface;->TAG_DATE_TIME:I

    invoke-static {}, Ljava/util/TimeZone;->getDefault()Ljava/util/TimeZone;

    move-result-object v1

    invoke-virtual {v0, p0, p2, p3, v1}, Lcom/android/camera/exif/ExifInterface;->addDateTimeStampTag(IJLjava/util/TimeZone;)Z

    .line 229
    sget p0, Lcom/android/camera/exif/ExifInterface;->TAG_DATE_TIME_DIGITIZED:I

    invoke-static {}, Ljava/util/TimeZone;->getDefault()Ljava/util/TimeZone;

    move-result-object v1

    invoke-virtual {v0, p0, p2, p3, v1}, Lcom/android/camera/exif/ExifInterface;->addDateTimeStampTag(IJLjava/util/TimeZone;)Z

    .line 230
    sget p0, Lcom/android/camera/exif/ExifInterface;->TAG_DATE_TIME_ORIGINAL:I

    invoke-static {}, Ljava/util/TimeZone;->getDefault()Ljava/util/TimeZone;

    move-result-object v1

    invoke-virtual {v0, p0, p2, p3, v1}, Lcom/android/camera/exif/ExifInterface;->addDateTimeStampTag(IJLjava/util/TimeZone;)Z

    const/4 p0, 0x0

    .line 234
    :try_start_0
    new-instance p2, Ljava/io/ByteArrayOutputStream;

    invoke-direct {p2}, Ljava/io/ByteArrayOutputStream;-><init>()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_4
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 236
    :try_start_1
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result p3

    .line 237
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v7

    .line 238
    invoke-static {p3, v7, p1}, Lcom/android/camera/ui/tabedit/ImageUtils;->getNV21(IILandroid/graphics/Bitmap;)[B

    move-result-object v2

    .line 239
    new-instance p1, Landroid/graphics/YuvImage;

    const/16 v3, 0x11

    const/4 v6, 0x0

    move-object v1, p1

    move v4, p3

    move v5, v7

    invoke-direct/range {v1 .. v6}, Landroid/graphics/YuvImage;-><init>([BIII[I)V

    .line 241
    new-instance v1, Landroid/graphics/Rect;

    const/4 v2, 0x0

    invoke-direct {v1, v2, v2, p3, v7}, Landroid/graphics/Rect;-><init>(IIII)V

    const/16 p3, 0x64

    invoke-virtual {p1, v1, p3, p2}, Landroid/graphics/YuvImage;->compressToJpeg(Landroid/graphics/Rect;ILjava/io/OutputStream;)Z

    .line 242
    new-instance p1, Ljava/io/ByteArrayOutputStream;

    invoke-direct {p1}, Ljava/io/ByteArrayOutputStream;-><init>()V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_3
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 243
    :try_start_2
    invoke-virtual {p2}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p3

    invoke-virtual {v0, p3, p1}, Lcom/android/camera/exif/ExifInterface;->writeExif([BLjava/io/OutputStream;)V

    .line 244
    invoke-virtual {p1}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p0
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 250
    :try_start_3
    invoke-virtual {p2}, Ljava/io/ByteArrayOutputStream;->close()V
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_0

    goto :goto_0

    :catch_0
    move-exception p2

    .line 252
    invoke-virtual {p2}, Ljava/io/IOException;->printStackTrace()V

    .line 257
    :goto_0
    :try_start_4
    invoke-virtual {p1}, Ljava/io/ByteArrayOutputStream;->close()V
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_1

    goto :goto_1

    :catch_1
    move-exception p1

    .line 259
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
    const-string v0, "MOTOCAM_DualViewCaptureModuleProxy"

    const-string v1, "Cannot set exif"

    .line 246
    invoke-static {v0, v1, p3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    if-eqz p2, :cond_0

    .line 250
    :try_start_6
    invoke-virtual {p2}, Ljava/io/ByteArrayOutputStream;->close()V
    :try_end_6
    .catch Ljava/io/IOException; {:try_start_6 .. :try_end_6} :catch_5

    goto :goto_3

    :catch_5
    move-exception p2

    .line 252
    invoke-virtual {p2}, Ljava/io/IOException;->printStackTrace()V

    :cond_0
    :goto_3
    if-eqz p1, :cond_1

    .line 257
    :try_start_7
    invoke-virtual {p1}, Ljava/io/ByteArrayOutputStream;->close()V
    :try_end_7
    .catch Ljava/io/IOException; {:try_start_7 .. :try_end_7} :catch_6

    goto :goto_4

    :catch_6
    move-exception p1

    .line 259
    invoke-virtual {p1}, Ljava/io/IOException;->printStackTrace()V

    :cond_1
    :goto_4
    return-object p0

    :catchall_2
    move-exception p0

    :goto_5
    if-eqz p2, :cond_2

    .line 250
    :try_start_8
    invoke-virtual {p2}, Ljava/io/ByteArrayOutputStream;->close()V
    :try_end_8
    .catch Ljava/io/IOException; {:try_start_8 .. :try_end_8} :catch_7

    goto :goto_6

    :catch_7
    move-exception p2

    .line 252
    invoke-virtual {p2}, Ljava/io/IOException;->printStackTrace()V

    :cond_2
    :goto_6
    if-eqz p1, :cond_3

    .line 257
    :try_start_9
    invoke-virtual {p1}, Ljava/io/ByteArrayOutputStream;->close()V
    :try_end_9
    .catch Ljava/io/IOException; {:try_start_9 .. :try_end_9} :catch_8

    goto :goto_7

    :catch_8
    move-exception p1

    .line 259
    invoke-virtual {p1}, Ljava/io/IOException;->printStackTrace()V

    .line 262
    :cond_3
    :goto_7
    throw p0
.end method


# virtual methods
.method public clearSettingsFromCameraDevice(Landroid/hardware/camera2/CaptureRequest$Builder;)V
    .locals 0

    .line 286
    invoke-super {p0, p1}, Lcom/android/camera/ModuleProxyBase;->clearSettingsFromCameraDevice(Landroid/hardware/camera2/CaptureRequest$Builder;)V

    return-void
.end method

.method public getCameraID()I
    .locals 1

    const/4 v0, 0x0

    .line 135
    iput v0, p0, Lcom/android/camera/PhotoModuleProxy;->mCameraId:I

    return v0
.end method

.method public getDualViewPreviewSwapButton()Landroid/widget/ImageButton;
    .locals 0

    .line 87
    iget-object p0, p0, Lcom/android/camera/DualViewCaptureModuleProxy;->mUI:Lcom/android/camera/DualViewCaptureUI;

    invoke-virtual {p0}, Lcom/android/camera/DualViewCaptureUI;->getDualViewPreviewSwapButton()Landroid/widget/ImageButton;

    move-result-object p0

    return-object p0
.end method

.method public getGLRenderer()Lcom/android/camera/GLUtils/GLRenderer;
    .locals 0

    .line 84
    iget-object p0, p0, Lcom/android/camera/DualViewCaptureModuleProxy;->mGLRenderer:Lcom/android/camera/GLUtils/GLRenderer;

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

.method public getSpecialCameraPopup()Lcom/android/camera/ui/SpecialCameraPopup;
    .locals 0

    .line 92
    iget-object p0, p0, Lcom/android/camera/DualViewCaptureModuleProxy;->modeIcon:Lcom/android/camera/ui/SpecialCameraPopup;

    return-object p0
.end method

.method public init()V
    .locals 2

    const-string v0, "MOTOCAM_DualViewCaptureModuleProxy"

    const-string v1, "[DualView] init "

    .line 66
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 68
    invoke-virtual {p0}, Lcom/android/camera/PhotoModuleProxy;->initSettingList()V

    .line 69
    invoke-virtual {p0}, Lcom/android/camera/DualViewCaptureModuleProxy;->initPrivateUI()V

    .line 70
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/android/camera/SettingsManager;->registerListener(Lcom/android/camera/SettingsManager$Listener;)V

    .line 71
    new-instance v0, Lcom/android/camera/ui/SpecialCameraPopup;

    iget-object v1, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-direct {v0, v1}, Lcom/android/camera/ui/SpecialCameraPopup;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/android/camera/DualViewCaptureModuleProxy;->modeIcon:Lcom/android/camera/ui/SpecialCameraPopup;

    return-void
.end method

.method public initGLRenderer()V
    .locals 2

    .line 76
    new-instance v0, Lcom/android/camera/GLUtils/GLRenderer;

    iget-object v1, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-direct {v0, v1}, Lcom/android/camera/GLUtils/GLRenderer;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/android/camera/DualViewCaptureModuleProxy;->mGLRenderer:Lcom/android/camera/GLUtils/GLRenderer;

    .line 77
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

    .line 80
    :cond_0
    iget-object v0, p0, Lcom/android/camera/DualViewCaptureModuleProxy;->mGLRenderer:Lcom/android/camera/GLUtils/GLRenderer;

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

    .line 78
    :try_start_0
    invoke-static {v0, v1}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0
.end method

.method protected initPrivateUI()V
    .locals 3

    const-string v0, "MOTOCAM_DualViewCaptureModuleProxy"

    const-string v1, "initPrivateUI "

    .line 97
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 98
    new-instance v0, Lcom/android/camera/DualViewCaptureUI;

    iget-object v1, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-direct {v0, v1, p0}, Lcom/android/camera/DualViewCaptureUI;-><init>(Lcom/android/camera/CameraActivity;Lcom/android/camera/DualViewCaptureModuleProxy;)V

    iput-object v0, p0, Lcom/android/camera/DualViewCaptureModuleProxy;->mUI:Lcom/android/camera/DualViewCaptureUI;

    .line 99
    invoke-virtual {v0}, Lcom/android/camera/DualViewCaptureUI;->init()V

    .line 101
    iget-object v0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCameraUI()Lcom/android/camera/CameraUI;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/CameraUI;->clearTopBarContainer()V

    .line 103
    iget-object v0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCameraUI()Lcom/android/camera/CameraUI;

    move-result-object v0

    iget-object v1, p0, Lcom/android/camera/PhotoModuleProxy;->mSettingsIcon:Lcom/android/camera/ui/CameraSettingPopupList;

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-virtual {v0, v1, v2}, Lcom/android/camera/CameraUI;->fitTopBarMenu(Landroid/view/View;F)V

    .line 104
    iget-object p0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/android/camera/CameraActivity;->setControlPanelButtonVisible(Z)V

    return-void
.end method

.method protected initSupportedSettings()V
    .locals 4

    const-string v0, "MOTOCAM_DualViewCaptureModuleProxy"

    const-string v1, "initSupportedSettings"

    .line 123
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 124
    iget-object v0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getSettingsList()Ljava/util/List;

    .line 125
    new-instance v0, Lcom/android/camera/settings/picturesize/PictureSize;

    iget-object v1, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-direct {v0, v1}, Lcom/android/camera/settings/picturesize/PictureSize;-><init>(Lcom/android/camera/CameraActivity;)V

    new-instance v1, Lcom/android/camera/settings/flash/Flash;

    iget-object v2, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-direct {v1, v2}, Lcom/android/camera/settings/flash/Flash;-><init>(Lcom/android/camera/CameraActivity;)V

    new-instance v2, Lcom/android/camera/settings/countdown/CountDown;

    iget-object v3, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-direct {v2, v3}, Lcom/android/camera/settings/countdown/CountDown;-><init>(Lcom/android/camera/CameraActivity;)V

    filled-new-array {v0, v1, v2}, [Lcom/android/camera/ISettings;

    move-result-object v0

    iput-object v0, p0, Lcom/android/camera/PhotoModuleProxy;->mSupportedSettings:[Lcom/android/camera/ISettings;

    const/4 v0, 0x0

    .line 127
    :goto_0
    iget-object v1, p0, Lcom/android/camera/PhotoModuleProxy;->mSupportedSettings:[Lcom/android/camera/ISettings;

    array-length v2, v1

    if-ge v0, v2, :cond_0

    .line 128
    aget-object v1, v1, v0

    invoke-interface {v1}, Lcom/android/camera/ISettings;->init()V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public needRemoveSettingItems()V
    .locals 6

    .line 291
    iget-object v0, p0, Lcom/android/camera/PhotoModuleProxy;->mSettingsIcon:Lcom/android/camera/ui/CameraSettingPopupList;

    if-nez v0, :cond_0

    return-void

    .line 295
    :cond_0
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v0

    invoke-virtual {p0}, Lcom/android/camera/DualViewCaptureModuleProxy;->getCameraID()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/camera/SettingsManager;->isFacingFront(I)Z

    move-result v0

    const/4 v1, 0x0

    .line 296
    :goto_0
    iget-object v2, p0, Lcom/android/camera/PhotoModuleProxy;->arrayKey:[Ljava/lang/String;

    array-length v3, v2

    if-ge v1, v3, :cond_f

    .line 297
    aget-object v2, v2, v1

    const-string v3, "pref_camera2_picturesize_key"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    const/4 v3, -0x1

    if-eqz v2, :cond_1

    .line 298
    iget-object v2, p0, Lcom/android/camera/PhotoModuleProxy;->arrayWhichRow:[I

    aput v3, v2, v1

    .line 300
    :cond_1
    iget-object v2, p0, Lcom/android/camera/PhotoModuleProxy;->arrayKey:[Ljava/lang/String;

    aget-object v2, v2, v1

    const-string v4, "pref_camera2_scene_recognition_key"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    .line 301
    iget-object v2, p0, Lcom/android/camera/PhotoModuleProxy;->arrayWhichRow:[I

    aput v3, v2, v1

    .line 303
    :cond_2
    iget-object v2, p0, Lcom/android/camera/PhotoModuleProxy;->arrayKey:[Ljava/lang/String;

    aget-object v2, v2, v1

    const-string v4, "pref_camera2_savepath_key"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3

    .line 304
    invoke-static {}, Lcom/android/camera/Storage;->isWriteable()Z

    move-result v2

    if-nez v2, :cond_3

    iget-object v2, p0, Lcom/android/camera/PhotoModuleProxy;->arrayWhichRow:[I

    aput v3, v2, v1

    .line 306
    :cond_3
    iget-object v2, p0, Lcom/android/camera/PhotoModuleProxy;->arrayKey:[Ljava/lang/String;

    aget-object v2, v2, v1

    const-string v4, "pref_camera2_selfiemirror_key"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4

    if-nez v0, :cond_4

    .line 308
    iget-object v2, p0, Lcom/android/camera/PhotoModuleProxy;->arrayWhichRow:[I

    aput v3, v2, v1

    .line 310
    :cond_4
    iget-object v2, p0, Lcom/android/camera/PhotoModuleProxy;->arrayKey:[Ljava/lang/String;

    aget-object v2, v2, v1

    const-string v4, "pref_camera2_auto_night_scene_key"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_5

    .line 311
    iget-object v2, p0, Lcom/android/camera/PhotoModuleProxy;->arrayWhichRow:[I

    aput v3, v2, v1

    .line 313
    :cond_5
    iget-object v2, p0, Lcom/android/camera/PhotoModuleProxy;->arrayKey:[Ljava/lang/String;

    aget-object v2, v2, v1

    const-string v4, "pref_camera2_48M_key"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_7

    .line 314
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v2

    invoke-virtual {v2}, Lcom/android/camera/SettingsManager;->isSupportSetting48M()Z

    move-result v2

    if-eqz v2, :cond_6

    iget-object v2, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    .line 315
    invoke-virtual {v2}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result v2

    if-eqz v2, :cond_9

    .line 316
    :cond_6
    iget-object v2, p0, Lcom/android/camera/PhotoModuleProxy;->arrayWhichRow:[I

    aput v3, v2, v1

    goto :goto_1

    .line 318
    :cond_7
    iget-object v2, p0, Lcom/android/camera/PhotoModuleProxy;->arrayKey:[Ljava/lang/String;

    aget-object v2, v2, v1

    const-string v4, "pref_camera2_20M_back_key"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_9

    .line 319
    iget-object v2, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v2}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v4, 0x7f050028

    invoke-virtual {v2, v4}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v2

    if-eqz v2, :cond_8

    iget-object v2, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    .line 320
    invoke-virtual {v2}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result v2

    if-eqz v2, :cond_9

    .line 321
    :cond_8
    iget-object v2, p0, Lcom/android/camera/PhotoModuleProxy;->arrayWhichRow:[I

    aput v3, v2, v1

    .line 324
    :cond_9
    :goto_1
    iget-object v2, p0, Lcom/android/camera/PhotoModuleProxy;->arrayKey:[Ljava/lang/String;

    aget-object v2, v2, v1

    const-string v4, "pref_camera2_20M_front_key"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_b

    .line 325
    iget-object v2, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v2}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v4, 0x7f050029

    invoke-virtual {v2, v4}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v2

    if-eqz v2, :cond_a

    iget-object v2, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    .line 326
    invoke-virtual {v2}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result v2

    if-eqz v2, :cond_b

    .line 327
    :cond_a
    iget-object v2, p0, Lcom/android/camera/PhotoModuleProxy;->arrayWhichRow:[I

    aput v3, v2, v1

    .line 330
    :cond_b
    iget-object v2, p0, Lcom/android/camera/PhotoModuleProxy;->arrayKey:[Ljava/lang/String;

    aget-object v2, v2, v1

    const-string v4, "pref_camera2_watermark_key"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    const v4, 0x7f050043

    if-eqz v2, :cond_c

    if-eqz v0, :cond_c

    .line 331
    iget-object v2, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v2}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2, v4}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v2

    if-nez v2, :cond_c

    iget-object v2, p0, Lcom/android/camera/PhotoModuleProxy;->arrayWhichRow:[I

    aput v3, v2, v1

    .line 333
    :cond_c
    iget-object v2, p0, Lcom/android/camera/PhotoModuleProxy;->arrayKey:[Ljava/lang/String;

    aget-object v2, v2, v1

    const-string v5, "pref_camera2_time_watermark_key"

    invoke-virtual {v2, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_e

    .line 334
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v2

    invoke-virtual {v2}, Lcom/android/camera/SettingsManager;->isSupportTimeWaterMark()Z

    move-result v2

    if-eqz v2, :cond_d

    if-eqz v0, :cond_e

    iget-object v2, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    .line 335
    invoke-virtual {v2}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2, v4}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v2

    if-nez v2, :cond_e

    :cond_d
    iget-object v2, p0, Lcom/android/camera/PhotoModuleProxy;->arrayWhichRow:[I

    aput v3, v2, v1

    :cond_e
    add-int/lit8 v1, v1, 0x1

    goto/16 :goto_0

    .line 338
    :cond_f
    iget-object v0, p0, Lcom/android/camera/PhotoModuleProxy;->mSettingsIcon:Lcom/android/camera/ui/CameraSettingPopupList;

    iget-object p0, p0, Lcom/android/camera/PhotoModuleProxy;->arrayWhichRow:[I

    invoke-virtual {v0, p0}, Lcom/android/camera/ui/CameraSettingPopupList;->rewriteWhichRow([I)V

    return-void
.end method

.method public onMediaSaved()V
    .locals 0

    .line 0
    return-void
.end method

.method public onShutterButtonClick()V
    .locals 18

    move-object/from16 v0, p0

    const-string v1, "[DualView] onShutterButtonClick"

    const-string v2, "MOTOCAM_DualViewCaptureModuleProxy"

    .line 156
    invoke-static {v2, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 157
    iget-object v1, v0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v1}, Lcom/android/camera/CameraActivity;->getCurrentModule()Lcom/android/camera/CaptureModule;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/camera/CaptureModule;->getCaptureUI()Lcom/android/camera/CaptureUI;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/camera/CaptureUI;->getTextureViewContentForTakePicture()Landroid/graphics/Bitmap;

    move-result-object v1

    .line 158
    iget-object v3, v0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v3}, Lcom/android/camera/CameraActivity;->getCurrentModule()Lcom/android/camera/CaptureModule;

    move-result-object v3

    const/4 v4, 0x0

    invoke-virtual {v3, v4}, Lcom/android/camera/CaptureModule;->setIsPlayShutterSoundBefore(Z)V

    .line 159
    iget-object v3, v0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v3}, Lcom/android/camera/CameraActivity;->getCurrentModule()Lcom/android/camera/CaptureModule;

    move-result-object v3

    invoke-virtual {v3, v4}, Lcom/android/camera/CaptureModule;->setIsupdateThumbnailFromPreview(Z)V

    if-nez v1, :cond_0

    const-string v0, "[DualView] srcBitmap == null"

    .line 161
    invoke-static {v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 166
    :cond_0
    iget-object v3, v0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v3}, Lcom/android/camera/CameraActivity;->getCurrentModule()Lcom/android/camera/CaptureModule;

    move-result-object v3

    invoke-virtual {v3}, Lcom/android/camera/CaptureModule;->isWaterMaskOn()Z

    move-result v3

    .line 167
    iget-object v5, v0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v5}, Lcom/android/camera/CameraActivity;->getCurrentModule()Lcom/android/camera/CaptureModule;

    move-result-object v5

    invoke-virtual {v5}, Lcom/android/camera/CaptureModule;->isTimeWaterMaskOn()Z

    move-result v11

    .line 168
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v5

    const-string v6, "pref_camera2_signature_watermark_key"

    invoke-virtual {v5, v6}, Lcom/android/camera/SettingsManager;->getValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 169
    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v5

    .line 170
    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v6

    .line 172
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v8

    new-instance v10, Landroid/util/Size;

    invoke-direct {v10, v5, v6}, Landroid/util/Size;-><init>(II)V

    move v5, v3

    move v6, v11

    .line 171
    invoke-static/range {v5 .. v10}, Lcom/android/camera/WatermarkGenerator;->createWatermarkBitmap(ZZLjava/lang/String;JLandroid/util/Size;)Landroid/graphics/Bitmap;

    move-result-object v5

    if-nez v3, :cond_2

    if-eqz v11, :cond_1

    goto :goto_0

    :cond_1
    move-object v3, v1

    goto :goto_1

    .line 174
    :cond_2
    :goto_0
    invoke-direct {v0, v1, v5}, Lcom/android/camera/DualViewCaptureModuleProxy;->addWaterBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;

    move-result-object v3

    .line 178
    :goto_1
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v8

    .line 179
    invoke-static {v8, v9, v4}, Lcom/android/camera/util/CameraUtil;->createJpegName(JZ)Ljava/lang/String;

    move-result-object v4

    .line 180
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "_DUP"

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    .line 181
    invoke-direct {v0, v3, v8, v9}, Lcom/android/camera/DualViewCaptureModuleProxy;->updateExifInfo(Landroid/graphics/Bitmap;J)[B

    move-result-object v4

    iput-object v4, v0, Lcom/android/camera/DualViewCaptureModuleProxy;->mJpegData:[B

    if-eqz v4, :cond_3

    .line 182
    array-length v4, v4

    const/16 v5, 0xa

    if-le v4, v5, :cond_3

    .line 183
    iget-object v2, v0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v2}, Lcom/android/camera/CameraActivity;->getCurrentModule()Lcom/android/camera/CaptureModule;

    move-result-object v2

    invoke-virtual {v2}, Lcom/android/camera/CaptureModule;->checkAndPlayShutterSound()V

    .line 184
    iget-object v2, v0, Lcom/android/camera/DualViewCaptureModuleProxy;->mJpegData:[B

    invoke-static {v2}, Lcom/android/camera/Exif;->getExif([B)Lcom/android/camera/exif/ExifInterface;

    move-result-object v14

    .line 185
    iget-object v2, v0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v2}, Lcom/android/camera/CameraActivity;->getMediaSaveService()Lcom/android/camera/MediaSaveService;

    move-result-object v5

    iget-object v6, v0, Lcom/android/camera/DualViewCaptureModuleProxy;->mJpegData:[B

    iget-object v2, v0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    .line 186
    invoke-virtual {v2}, Lcom/android/camera/CameraActivity;->getCurrentModule()Lcom/android/camera/CaptureModule;

    move-result-object v2

    invoke-virtual {v2}, Lcom/android/camera/CaptureModule;->getLocationManager()Lcom/android/camera/LocationManager;

    move-result-object v2

    invoke-virtual {v2}, Lcom/android/camera/LocationManager;->getCurrentLocation()Landroid/location/Location;

    move-result-object v10

    const/16 v11, 0x500

    const/16 v12, 0x2d0

    iget-object v2, v0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    .line 189
    invoke-virtual {v2}, Lcom/android/camera/CameraActivity;->getOrientation()I

    move-result v13

    iget-object v2, v0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    .line 190
    invoke-virtual {v2}, Lcom/android/camera/CameraActivity;->getCurrentModule()Lcom/android/camera/CaptureModule;

    move-result-object v2

    invoke-virtual {v2}, Lcom/android/camera/CaptureModule;->getMediaSavedListener()Lcom/android/camera/MediaSaveService$OnMediaSavedListener;

    move-result-object v15

    iget-object v0, v0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    .line 191
    invoke-virtual {v0}, Landroid/app/Activity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v16

    const-string v17, "jpeg"

    .line 185
    invoke-virtual/range {v5 .. v17}, Lcom/android/camera/MediaSaveService;->addImage([BLjava/lang/String;JLandroid/location/Location;IIILcom/android/camera/exif/ExifInterface;Lcom/android/camera/MediaSaveService$OnMediaSavedListener;Landroid/content/ContentResolver;Ljava/lang/String;)V

    goto :goto_2

    :cond_3
    const-string v0, "[DualView] jpegData == null"

    .line 193
    invoke-static {v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 195
    :goto_2
    invoke-virtual {v1}, Landroid/graphics/Bitmap;->recycle()V

    .line 196
    invoke-virtual {v3}, Landroid/graphics/Bitmap;->recycle()V

    return-void
.end method

.method protected removePrivateUI()V
    .locals 2

    const-string v0, "MOTOCAM_DualViewCaptureModuleProxy"

    const-string v1, "[DualView] removePrivateUI "

    .line 109
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 110
    iget-object v0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    new-instance v1, Lcom/android/camera/DualViewCaptureModuleProxy$1;

    invoke-direct {v1, p0}, Lcom/android/camera/DualViewCaptureModuleProxy$1;-><init>(Lcom/android/camera/DualViewCaptureModuleProxy;)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public unInit()V
    .locals 2

    .line 274
    invoke-super {p0}, Lcom/android/camera/PhotoModuleProxy;->unInit()V

    const-string v0, "MOTOCAM_DualViewCaptureModuleProxy"

    const-string v1, "[DualView] unInit "

    .line 275
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 276
    iget-object v0, p0, Lcom/android/camera/DualViewCaptureModuleProxy;->mUI:Lcom/android/camera/DualViewCaptureUI;

    invoke-virtual {v0}, Lcom/android/camera/DualViewCaptureUI;->unInit()V

    .line 277
    invoke-virtual {p0}, Lcom/android/camera/DualViewCaptureModuleProxy;->removePrivateUI()V

    .line 278
    iget-object v0, p0, Lcom/android/camera/DualViewCaptureModuleProxy;->mGLRenderer:Lcom/android/camera/GLUtils/GLRenderer;

    if-eqz v0, :cond_0

    .line 279
    invoke-virtual {v0}, Lcom/android/camera/GLUtils/GLRenderer;->destroy()V

    const/4 v0, 0x0

    .line 280
    iput-object v0, p0, Lcom/android/camera/DualViewCaptureModuleProxy;->mGLRenderer:Lcom/android/camera/GLUtils/GLRenderer;

    :cond_0
    return-void
.end method
