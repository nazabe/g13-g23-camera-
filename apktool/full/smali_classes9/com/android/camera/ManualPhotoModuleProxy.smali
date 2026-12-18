.class public Lcom/android/camera/ManualPhotoModuleProxy;
.super Lcom/android/camera/PhotoModuleProxy;
.source "ManualPhotoModuleProxy.java"

# interfaces
.implements Lcom/android/camera/ui/CameraSettingPopupList$Listener;


# static fields
.field public static final AUTO:I = 0x0

.field private static final PROGRESSBAR_LENGTH:I = 0x5a

.field private static final START_MANUAL_CONTROL_VALUE:I = 0xa

.field private static final TAG:Ljava/lang/String; = "CAM_ManualPhotoModuleProxy"

.field private static sIndex:I = 0x2


# instance fields
.field private flashIcon:Lcom/android/camera/ui/FlashSwitcher;

.field private mUI:Lcom/android/camera/ManualPhotoUI;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    .line 0
    return-void
.end method

.method public constructor <init>(Lcom/android/camera/CameraActivity;)V
    .locals 0

    .line 57
    invoke-direct {p0, p1}, Lcom/android/camera/PhotoModuleProxy;-><init>(Lcom/android/camera/CameraActivity;)V

    return-void
.end method

.method private applyEV(Landroid/hardware/camera2/CaptureRequest$Builder;)V
    .locals 4

    .line 353
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v0

    const-string v1, "pref_camera2_flashmode_key"

    invoke-virtual {p0}, Lcom/android/camera/PhotoModuleProxy;->getCameraID()I

    move-result v2

    invoke-virtual {v0, v1, v2}, Lcom/android/camera/SettingsManager;->getValue(Ljava/lang/String;I)Ljava/lang/String;

    .line 354
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v0

    const-string v1, "pref_camera2_app_ev_key"

    invoke-virtual {p0}, Lcom/android/camera/PhotoModuleProxy;->getCameraID()I

    move-result v2

    invoke-virtual {v0, v1, v2}, Lcom/android/camera/SettingsManager;->getValue(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    .line 355
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v1

    const-string v2, "pref_camera2_app_iso_key"

    invoke-virtual {p0}, Lcom/android/camera/PhotoModuleProxy;->getCameraID()I

    move-result v3

    invoke-virtual {v1, v2, v3}, Lcom/android/camera/SettingsManager;->getValue(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    .line 356
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v2

    const-string v3, "pref_camera2_app_exptime_key"

    invoke-virtual {p0}, Lcom/android/camera/PhotoModuleProxy;->getCameraID()I

    move-result p0

    invoke-virtual {v2, v3, p0}, Lcom/android/camera/SettingsManager;->getValue(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result p0

    .line 357
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "applyISO applyEV = "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "CAM_ManualPhotoModuleProxy"

    invoke-static {v3, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    if-eqz v1, :cond_0

    const/4 v1, 0x0

    cmpl-float p0, p0, v1

    if-eqz p0, :cond_0

    goto :goto_0

    .line 362
    :cond_0
    sget-object p0, Landroid/hardware/camera2/CaptureRequest;->CONTROL_AE_EXPOSURE_COMPENSATION:Landroid/hardware/camera2/CaptureRequest$Key;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {p1, p0, v0}, Landroid/hardware/camera2/CaptureRequest$Builder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    :goto_0
    return-void
.end method

.method private applyExpTime(Landroid/hardware/camera2/CaptureRequest$Builder;)V
    .locals 6

    .line 309
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v0

    const-string v1, "pref_camera2_flashmode_key"

    invoke-virtual {p0}, Lcom/android/camera/PhotoModuleProxy;->getCameraID()I

    move-result v2

    invoke-virtual {v0, v1, v2}, Lcom/android/camera/SettingsManager;->getValue(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v0

    .line 310
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v1

    const-string v2, "pref_camera2_app_exptime_key"

    invoke-virtual {p0}, Lcom/android/camera/PhotoModuleProxy;->getCameraID()I

    move-result v3

    invoke-virtual {v1, v2, v3}, Lcom/android/camera/SettingsManager;->getValue(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v1

    .line 311
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v2

    const-string v3, "pref_camera2_app_iso_key"

    invoke-virtual {p0}, Lcom/android/camera/PhotoModuleProxy;->getCameraID()I

    move-result p0

    invoke-virtual {v2, v3, p0}, Lcom/android/camera/SettingsManager;->getValue(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0

    const v2, 0x4e6e6b28    # 1.0E9f

    mul-float/2addr v2, v1

    float-to-long v2, v2

    const/4 v4, 0x0

    cmpl-float v4, v1, v4

    if-nez v4, :cond_1

    if-nez p0, :cond_3

    if-eqz v0, :cond_0

    const-string p0, "off"

    .line 314
    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_3

    :cond_0
    sget-object p0, Landroid/hardware/camera2/CaptureRequest;->CONTROL_AE_MODE:Landroid/hardware/camera2/CaptureRequest$Key;

    const/4 v0, 0x1

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {p1, p0, v0}, Landroid/hardware/camera2/CaptureRequest$Builder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    goto :goto_1

    .line 316
    :cond_1
    sget-object v0, Landroid/hardware/camera2/CaptureRequest;->CONTROL_AE_MODE:Landroid/hardware/camera2/CaptureRequest$Key;

    const/4 v4, 0x0

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {p1, v0, v5}, Landroid/hardware/camera2/CaptureRequest$Builder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    const/high16 v0, 0x3e000000    # 0.125f

    cmpg-float v0, v1, v0

    if-gtz v0, :cond_2

    .line 318
    sget-object v0, Landroid/hardware/camera2/CaptureRequest;->SENSOR_EXPOSURE_TIME:Landroid/hardware/camera2/CaptureRequest$Key;

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Landroid/hardware/camera2/CaptureRequest$Builder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    goto :goto_0

    .line 320
    :cond_2
    sget-object v0, Landroid/hardware/camera2/CaptureRequest;->SENSOR_EXPOSURE_TIME:Landroid/hardware/camera2/CaptureRequest$Key;

    const-wide/32 v1, 0x7735940

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Landroid/hardware/camera2/CaptureRequest$Builder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    :goto_0
    if-nez p0, :cond_3

    .line 323
    sget-object p0, Landroid/hardware/camera2/CaptureRequest;->SENSOR_SENSITIVITY:Landroid/hardware/camera2/CaptureRequest$Key;

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {p1, p0, v0}, Landroid/hardware/camera2/CaptureRequest$Builder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    :cond_3
    :goto_1
    return-void
.end method

.method private applyFocusLength(Landroid/hardware/camera2/CaptureRequest$Builder;)V
    .locals 2

    .line 277
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v0

    const-string v1, "pref_camera2_app_focus_key"

    invoke-virtual {p0}, Lcom/android/camera/PhotoModuleProxy;->getCameraID()I

    move-result p0

    invoke-virtual {v0, v1, p0}, Lcom/android/camera/SettingsManager;->getValue(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result p0

    .line 278
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "applyFocusLength focusLength = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "CAM_ManualPhotoModuleProxy"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v0, 0x0

    cmpl-float v1, p0, v0

    if-nez v1, :cond_0

    .line 280
    sget-object p0, Landroid/hardware/camera2/CaptureRequest;->CONTROL_AF_MODE:Landroid/hardware/camera2/CaptureRequest$Key;

    const/4 v1, 0x4

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {p1, p0, v1}, Landroid/hardware/camera2/CaptureRequest$Builder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    .line 281
    sget-object p0, Landroid/hardware/camera2/CaptureRequest;->LENS_FOCUS_DISTANCE:Landroid/hardware/camera2/CaptureRequest$Key;

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    invoke-virtual {p1, p0, v0}, Landroid/hardware/camera2/CaptureRequest$Builder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    goto :goto_0

    .line 283
    :cond_0
    sget-object v0, Landroid/hardware/camera2/CaptureRequest;->CONTROL_AF_MODE:Landroid/hardware/camera2/CaptureRequest$Key;

    const/4 v1, 0x0

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Landroid/hardware/camera2/CaptureRequest$Builder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    .line 284
    sget-object v0, Landroid/hardware/camera2/CaptureRequest;->LENS_FOCUS_DISTANCE:Landroid/hardware/camera2/CaptureRequest$Key;

    invoke-static {p0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p0

    invoke-virtual {p1, v0, p0}, Landroid/hardware/camera2/CaptureRequest$Builder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    :goto_0
    return-void
.end method

.method private applyIso(Landroid/hardware/camera2/CaptureRequest$Builder;)V
    .locals 4

    .line 332
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v0

    const-string v1, "pref_camera2_flashmode_key"

    invoke-virtual {p0}, Lcom/android/camera/PhotoModuleProxy;->getCameraID()I

    move-result v2

    invoke-virtual {v0, v1, v2}, Lcom/android/camera/SettingsManager;->getValue(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v0

    .line 333
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v1

    const-string v2, "pref_camera2_app_iso_key"

    invoke-virtual {p0}, Lcom/android/camera/PhotoModuleProxy;->getCameraID()I

    move-result v3

    invoke-virtual {v1, v2, v3}, Lcom/android/camera/SettingsManager;->getValue(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    .line 334
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v2

    const-string v3, "pref_camera2_app_exptime_key"

    invoke-virtual {p0}, Lcom/android/camera/PhotoModuleProxy;->getCameraID()I

    move-result p0

    invoke-virtual {v2, v3, p0}, Lcom/android/camera/SettingsManager;->getValue(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result p0

    const/4 v2, 0x0

    if-nez v1, :cond_1

    cmpl-float p0, p0, v2

    if-nez p0, :cond_2

    if-eqz v0, :cond_0

    const-string p0, "off"

    .line 336
    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_2

    .line 337
    :cond_0
    sget-object p0, Landroid/hardware/camera2/CaptureRequest;->CONTROL_AE_MODE:Landroid/hardware/camera2/CaptureRequest$Key;

    const/4 v0, 0x1

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {p1, p0, v0}, Landroid/hardware/camera2/CaptureRequest$Builder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    goto :goto_0

    .line 340
    :cond_1
    sget-object v0, Landroid/hardware/camera2/CaptureRequest;->CONTROL_AE_MODE:Landroid/hardware/camera2/CaptureRequest$Key;

    const/4 v3, 0x0

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {p1, v0, v3}, Landroid/hardware/camera2/CaptureRequest$Builder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    .line 341
    sget-object v0, Landroid/hardware/camera2/CaptureRequest;->SENSOR_SENSITIVITY:Landroid/hardware/camera2/CaptureRequest$Key;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Landroid/hardware/camera2/CaptureRequest$Builder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    cmpl-float p0, p0, v2

    if-nez p0, :cond_2

    .line 343
    sget-object p0, Landroid/hardware/camera2/CaptureRequest;->SENSOR_EXPOSURE_TIME:Landroid/hardware/camera2/CaptureRequest$Key;

    const-wide/16 v0, 0x0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-virtual {p1, p0, v0}, Landroid/hardware/camera2/CaptureRequest$Builder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    :cond_2
    :goto_0
    return-void
.end method

.method private applyWhiteBalance(Landroid/hardware/camera2/CaptureRequest$Builder;)V
    .locals 2

    .line 290
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v0

    const-string v1, "pref_camera2_app_wb_key"

    invoke-virtual {p0}, Lcom/android/camera/PhotoModuleProxy;->getCameraID()I

    move-result p0

    invoke-virtual {v0, v1, p0}, Lcom/android/camera/SettingsManager;->getValue(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0

    .line 292
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "applyWhiteBalance wbTemperature = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "CAM_ManualPhotoModuleProxy"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    if-nez p0, :cond_0

    .line 294
    sget-object p0, Landroid/hardware/camera2/CaptureRequest;->CONTROL_AWB_MODE:Landroid/hardware/camera2/CaptureRequest$Key;

    const/4 v0, 0x1

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {p1, p0, v0}, Landroid/hardware/camera2/CaptureRequest$Builder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    goto :goto_0

    .line 297
    :cond_0
    sget-object v0, Landroid/hardware/camera2/CaptureRequest;->CONTROL_AWB_MODE:Landroid/hardware/camera2/CaptureRequest$Key;

    const/16 v1, 0xa

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Landroid/hardware/camera2/CaptureRequest$Builder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    .line 298
    sget-object v0, Lcom/android/camera/CaptureModule;->MTK_MWB_VALUE:Landroid/hardware/camera2/CaptureRequest$Key;

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-virtual {p1, v0, p0}, Landroid/hardware/camera2/CaptureRequest$Builder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    :goto_0
    return-void
.end method

.method private convertTemperatureToRggb(I)Landroid/hardware/camera2/params/RggbChannelVector;
    .locals 10

    int-to-float p0, p1

    const/high16 v0, 0x42c80000    # 100.0f

    div-float/2addr p0, v0

    const/high16 v0, 0x42840000    # 66.0f

    cmpg-float v1, p0, v0

    const/high16 v2, 0x42700000    # 60.0f

    const/4 v3, 0x0

    const/high16 v4, 0x437f0000    # 255.0f

    if-gtz v1, :cond_0

    :goto_0
    move v5, v4

    goto :goto_1

    :cond_0
    sub-float v5, p0, v2

    float-to-double v5, v5

    const-wide v7, -0x403ef3257dc83fbbL    # -0.1332047592

    .line 670
    invoke-static {v5, v6, v7, v8}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v5

    const-wide v7, 0x40749b2dfcd49634L    # 329.698727446

    mul-double/2addr v5, v7

    double-to-float v5, v5

    cmpg-float v6, v5, v3

    if-gez v6, :cond_1

    move v5, v3

    :cond_1
    cmpl-float v6, v5, v4

    if-lez v6, :cond_2

    goto :goto_0

    :cond_2
    :goto_1
    if-gtz v1, :cond_4

    float-to-double v1, p0

    .line 679
    invoke-static {v1, v2}, Ljava/lang/Math;->log(D)D

    move-result-wide v1

    const-wide v6, 0x4058de21a12b8afeL    # 99.4708025861

    mul-double/2addr v1, v6

    const-wide v6, 0x406423d3809e615aL    # 161.1195681661

    sub-double/2addr v1, v6

    double-to-float v1, v1

    cmpg-float v2, v1, v3

    if-gez v2, :cond_3

    move v1, v3

    :cond_3
    cmpl-float v2, v1, v4

    if-lez v2, :cond_6

    goto :goto_2

    :cond_4
    sub-float v1, p0, v2

    float-to-double v1, v1

    const-wide v6, -0x404cab0f1052d94dL    # -0.0755148492

    .line 686
    invoke-static {v1, v2, v6, v7}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v1

    const-wide v6, 0x407201f4680909dcL    # 288.1221695283

    mul-double/2addr v1, v6

    double-to-float v1, v1

    cmpg-float v2, v1, v3

    if-gez v2, :cond_5

    move v1, v3

    :cond_5
    cmpl-float v2, v1, v4

    if-lez v2, :cond_6

    :goto_2
    move v1, v4

    :cond_6
    cmpl-float v0, p0, v0

    if-ltz v0, :cond_7

    :goto_3
    move v3, v4

    goto :goto_5

    :cond_7
    const/high16 v0, 0x41980000    # 19.0f

    cmpg-float v0, p0, v0

    if-gtz v0, :cond_8

    goto :goto_5

    :cond_8
    const/high16 v0, 0x41200000    # 10.0f

    sub-float/2addr p0, v0

    float-to-double v6, p0

    .line 699
    invoke-static {v6, v7}, Ljava/lang/Math;->log(D)D

    move-result-wide v6

    const-wide v8, 0x406150914111eaa4L    # 138.5177312231

    mul-double/2addr v6, v8

    const-wide v8, 0x407310b778951748L    # 305.0447927307

    sub-double/2addr v6, v8

    double-to-float p0, v6

    cmpg-float v0, p0, v3

    if-gez v0, :cond_9

    goto :goto_4

    :cond_9
    move v3, p0

    :goto_4
    cmpl-float p0, v3, v4

    if-lez p0, :cond_a

    goto :goto_3

    .line 706
    :cond_a
    :goto_5
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, " [AWB] temperature_kelvin:"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, "===> red: "

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v5}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string p1, ",green: "

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string p1, ", blue: "

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "CAM_ManualPhotoModuleProxy"

    invoke-static {p1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 707
    new-instance p0, Landroid/hardware/camera2/params/RggbChannelVector;

    div-float/2addr v5, v4

    const/high16 p1, 0x40000000    # 2.0f

    mul-float/2addr v5, p1

    div-float/2addr v1, v4

    div-float/2addr v3, v4

    mul-float/2addr v3, p1

    invoke-direct {p0, v5, v1, v1, v3}, Landroid/hardware/camera2/params/RggbChannelVector;-><init>(FFFF)V

    return-object p0
.end method

.method private getExposureCompensatuion(I)F
    .locals 5

    .line 793
    iget-object v0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    .line 794
    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCurrentModule()Lcom/android/camera/CaptureModule;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/CaptureModule;->getMainCameraCharacteristics()Landroid/hardware/camera2/CameraCharacteristics;

    move-result-object v0

    sget-object v1, Landroid/hardware/camera2/CameraCharacteristics;->CONTROL_AE_COMPENSATION_RANGE:Landroid/hardware/camera2/CameraCharacteristics$Key;

    .line 795
    invoke-virtual {v0, v1}, Landroid/hardware/camera2/CameraCharacteristics;->get(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/util/Range;

    .line 796
    invoke-virtual {v0}, Landroid/util/Range;->getLower()Ljava/lang/Comparable;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    .line 797
    invoke-virtual {v0}, Landroid/util/Range;->getUpper()Ljava/lang/Comparable;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    .line 798
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "getExposureCompensatuion , max = "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, ", min = "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, ", value = "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v4, "CAM_ManualPhotoModuleProxy"

    invoke-static {v4, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 800
    invoke-virtual {v0}, Landroid/util/Range;->getLower()Ljava/lang/Comparable;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    if-nez v3, :cond_1

    invoke-virtual {v0}, Landroid/util/Range;->getUpper()Ljava/lang/Comparable;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/high16 p0, -0x40800000    # -1.0f

    return p0

    .line 801
    :cond_1
    :goto_0
    invoke-virtual {p0}, Lcom/android/camera/ManualPhotoModuleProxy;->getExposureCompensationStep()F

    move-result p0

    .line 802
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "getExposureCompensatuion , step = "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v4, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    int-to-float p0, p1

    const/high16 p1, 0x40800000    # 4.0f

    div-float/2addr p0, p1

    int-to-float p1, v1

    sub-int/2addr v2, v1

    int-to-float v0, v2

    mul-float/2addr v0, p0

    add-float/2addr p1, v0

    return p1
.end method

.method private initManualUI()V
    .locals 2

    .line 125
    new-instance v0, Lcom/android/camera/ManualPhotoUI;

    iget-object v1, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-direct {v0, v1, p0}, Lcom/android/camera/ManualPhotoUI;-><init>(Lcom/android/camera/CameraActivity;Lcom/android/camera/ManualPhotoModuleProxy;)V

    iput-object v0, p0, Lcom/android/camera/ManualPhotoModuleProxy;->mUI:Lcom/android/camera/ManualPhotoUI;

    .line 126
    invoke-virtual {v0}, Lcom/android/camera/ManualPhotoUI;->init()V

    return-void
.end method


# virtual methods
.method public applySettingsToCameraDevice(Landroid/hardware/camera2/CaptureRequest$Builder;)V
    .locals 2

    const-string v0, "CAM_ManualPhotoModuleProxy"

    const-string v1, "applySettingsToCameraDevice"

    .line 264
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 265
    invoke-super {p0, p1}, Lcom/android/camera/PhotoModuleProxy;->applySettingsToCameraDevice(Landroid/hardware/camera2/CaptureRequest$Builder;)V

    .line 266
    invoke-direct {p0, p1}, Lcom/android/camera/ManualPhotoModuleProxy;->applyFocusLength(Landroid/hardware/camera2/CaptureRequest$Builder;)V

    .line 267
    invoke-direct {p0, p1}, Lcom/android/camera/ManualPhotoModuleProxy;->applyWhiteBalance(Landroid/hardware/camera2/CaptureRequest$Builder;)V

    .line 268
    invoke-direct {p0, p1}, Lcom/android/camera/ManualPhotoModuleProxy;->applyExpTime(Landroid/hardware/camera2/CaptureRequest$Builder;)V

    .line 269
    invoke-direct {p0, p1}, Lcom/android/camera/ManualPhotoModuleProxy;->applyIso(Landroid/hardware/camera2/CaptureRequest$Builder;)V

    .line 270
    invoke-direct {p0, p1}, Lcom/android/camera/ManualPhotoModuleProxy;->applyEV(Landroid/hardware/camera2/CaptureRequest$Builder;)V

    .line 271
    sget-object p0, Landroid/hardware/camera2/CaptureRequest;->CONTROL_SCENE_MODE:Landroid/hardware/camera2/CaptureRequest$Key;

    const/16 v0, 0xe

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {p1, p0, v0}, Landroid/hardware/camera2/CaptureRequest$Builder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    .line 272
    sget-object p0, Landroid/hardware/camera2/CaptureRequest;->CONTROL_MODE:Landroid/hardware/camera2/CaptureRequest$Key;

    const/4 v0, 0x2

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {p1, p0, v0}, Landroid/hardware/camera2/CaptureRequest$Builder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    return-void
.end method

.method public clearSettingsFromCameraDevice(Landroid/hardware/camera2/CaptureRequest$Builder;)V
    .locals 3

    .line 244
    invoke-super {p0, p1}, Lcom/android/camera/ModuleProxyBase;->clearSettingsFromCameraDevice(Landroid/hardware/camera2/CaptureRequest$Builder;)V

    .line 246
    :try_start_0
    sget-object p0, Landroid/hardware/camera2/CaptureRequest;->CONTROL_AWB_MODE:Landroid/hardware/camera2/CaptureRequest$Key;

    const/4 v0, 0x0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {p1, p0, v1}, Landroid/hardware/camera2/CaptureRequest$Builder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    .line 247
    sget-object p0, Lcom/android/camera/CaptureModule;->SATURATION:Landroid/hardware/camera2/CaptureRequest$Key;

    const/4 v1, 0x5

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {p1, p0, v1}, Landroid/hardware/camera2/CaptureRequest$Builder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    .line 248
    sget-object p0, Lcom/android/camera/CaptureModule;->sharpness_control:Landroid/hardware/camera2/CaptureRequest$Key;

    const/4 v1, 0x3

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {p1, p0, v1}, Landroid/hardware/camera2/CaptureRequest$Builder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    .line 250
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-static {p1, p0}, Lcom/android/camera/util/VendorTagUtil;->setIsoExpPrioritySelectPriority(Landroid/hardware/camera2/CaptureRequest$Builder;Ljava/lang/Integer;)V

    const-wide/16 v1, 0x0

    .line 251
    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p0

    invoke-static {p1, p0}, Lcom/android/camera/util/VendorTagUtil;->setIsoExpPriority(Landroid/hardware/camera2/CaptureRequest$Builder;Ljava/lang/Long;)V

    .line 252
    invoke-static {p1, v0}, Lcom/android/camera/util/VendorTagUtil;->setUseIsoValues(Landroid/hardware/camera2/CaptureRequest$Builder;I)V

    .line 254
    sget-object p0, Landroid/hardware/camera2/CaptureRequest;->SENSOR_EXPOSURE_TIME:Landroid/hardware/camera2/CaptureRequest$Key;

    const/4 v1, 0x0

    invoke-virtual {p1, p0, v1}, Landroid/hardware/camera2/CaptureRequest$Builder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    .line 255
    sget-object p0, Landroid/hardware/camera2/CaptureRequest;->SENSOR_SENSITIVITY:Landroid/hardware/camera2/CaptureRequest$Key;

    invoke-virtual {p1, p0, v1}, Landroid/hardware/camera2/CaptureRequest$Builder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    .line 256
    sget-object p0, Landroid/hardware/camera2/CaptureRequest;->CONTROL_AE_EXPOSURE_COMPENSATION:Landroid/hardware/camera2/CaptureRequest$Key;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {p1, p0, v0}, Landroid/hardware/camera2/CaptureRequest$Builder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    .line 258
    invoke-virtual {p0}, Ljava/lang/IllegalArgumentException;->printStackTrace()V

    :goto_0
    return-void
.end method

.method public convertRggbToTemperature(Landroid/hardware/camera2/params/RggbChannelVector;)I
    .locals 10

    .line 719
    invoke-virtual {p1}, Landroid/hardware/camera2/params/RggbChannelVector;->getRed()F

    move-result p0

    .line 720
    invoke-virtual {p1}, Landroid/hardware/camera2/params/RggbChannelVector;->getGreenEven()F

    move-result v0

    .line 721
    invoke-virtual {p1}, Landroid/hardware/camera2/params/RggbChannelVector;->getGreenOdd()F

    move-result v1

    .line 722
    invoke-virtual {p1}, Landroid/hardware/camera2/params/RggbChannelVector;->getBlue()F

    move-result p1

    const/high16 v2, 0x3f000000    # 0.5f

    add-float/2addr v0, v1

    mul-float/2addr v0, v2

    .line 725
    invoke-static {p0, p1}, Ljava/lang/Math;->max(FF)F

    move-result v1

    cmpl-float v2, v0, v1

    if-lez v2, :cond_0

    move v0, v1

    :cond_0
    const/high16 v2, 0x437f0000    # 255.0f

    div-float/2addr v2, v1

    mul-float/2addr p0, v2

    mul-float/2addr v0, v2

    mul-float/2addr p1, v2

    float-to-int p0, p0

    float-to-int v0, v0

    float-to-int p1, p1

    const/16 v1, 0x2328

    if-ne p0, p1, :cond_1

    const/16 p0, 0x19c8

    goto :goto_1

    :cond_1
    const-wide/high16 v2, 0x4059000000000000L    # 100.0

    if-le p0, p1, :cond_3

    int-to-double v4, v0

    const-wide v6, 0x406423d3809e615aL    # 161.1195681661

    add-double/2addr v4, v6

    const-wide v6, 0x4058de21a12b8afeL    # 99.4708025861

    div-double/2addr v4, v6

    .line 743
    invoke-static {v4, v5}, Ljava/lang/Math;->exp(D)D

    move-result-wide v4

    mul-double/2addr v4, v2

    double-to-int p0, v4

    if-nez p1, :cond_2

    goto :goto_1

    :cond_2
    int-to-double v4, p1

    const-wide v6, 0x407310b778951748L    # 305.0447927307

    add-double/2addr v4, v6

    const-wide v6, 0x406150914111eaa4L    # 138.5177312231

    div-double/2addr v4, v6

    .line 748
    invoke-static {v4, v5}, Ljava/lang/Math;->exp(D)D

    move-result-wide v4

    const-wide/high16 v6, 0x4024000000000000L    # 10.0

    add-double/2addr v4, v6

    mul-double/2addr v4, v2

    double-to-int p1, v4

    add-int/2addr p0, p1

    .line 749
    div-int/lit8 p0, p0, 0x2

    goto :goto_1

    :cond_3
    const/4 p1, 0x1

    if-le p0, p1, :cond_5

    if-gt v0, p1, :cond_4

    goto :goto_0

    :cond_4
    int-to-double p0, p0

    const-wide v4, 0x40749b2dfcd49634L    # 329.698727446

    div-double/2addr p0, v4

    const-wide v4, -0x3fe1f896446b7185L    # -7.507239275877164

    .line 758
    invoke-static {p0, p1, v4, v5}, Ljava/lang/Math;->pow(DD)D

    move-result-wide p0

    const-wide/high16 v4, 0x404e000000000000L    # 60.0

    add-double/2addr p0, v4

    mul-double/2addr p0, v2

    double-to-int p0, p0

    int-to-double v6, v0

    const-wide v8, 0x407201f4680909dcL    # 288.1221695283

    div-double/2addr v6, v8

    const-wide v8, -0x3fd583e0657af152L    # -13.24242861627803

    .line 759
    invoke-static {v6, v7, v8, v9}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v6

    add-double/2addr v6, v4

    mul-double/2addr v6, v2

    double-to-int p1, v6

    add-int/2addr p0, p1

    .line 760
    div-int/lit8 p0, p0, 0x2

    goto :goto_1

    :cond_5
    :goto_0
    move p0, v1

    :goto_1
    const/16 p1, 0x7d0

    .line 763
    invoke-static {p0, p1}, Ljava/lang/Math;->max(II)I

    move-result p0

    .line 764
    invoke-static {p0, v1}, Ljava/lang/Math;->min(II)I

    move-result p0

    return p0
.end method

.method public getDeviceEvRange()Landroid/util/Range;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Landroid/util/Range<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .line 785
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v0

    invoke-virtual {p0}, Lcom/android/camera/PhotoModuleProxy;->getCameraID()I

    move-result p0

    invoke-virtual {v0, p0}, Lcom/android/camera/SettingsManager;->getSupportedEvRange(I)Landroid/util/Range;

    move-result-object p0

    return-object p0
.end method

.method public getDeviceEvStep()D
    .locals 2

    .line 789
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v0

    invoke-virtual {p0}, Lcom/android/camera/PhotoModuleProxy;->getCameraID()I

    move-result p0

    invoke-virtual {v0, p0}, Lcom/android/camera/SettingsManager;->getEvStep(I)D

    move-result-wide v0

    return-wide v0
.end method

.method public getDeviceMinFocusDistance()F
    .locals 1

    .line 781
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v0

    invoke-virtual {p0}, Lcom/android/camera/PhotoModuleProxy;->getCameraID()I

    move-result p0

    invoke-virtual {v0, p0}, Lcom/android/camera/SettingsManager;->getMinimumFocusDistance(I)F

    move-result p0

    return p0
.end method

.method public getExposureCompensationStep()F
    .locals 1

    .line 812
    iget-object p0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getCurrentModule()Lcom/android/camera/CaptureModule;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/camera/CaptureModule;->getMainCameraCharacteristics()Landroid/hardware/camera2/CameraCharacteristics;

    move-result-object p0

    sget-object v0, Landroid/hardware/camera2/CameraCharacteristics;->CONTROL_AE_COMPENSATION_STEP:Landroid/hardware/camera2/CameraCharacteristics$Key;

    invoke-virtual {p0, v0}, Landroid/hardware/camera2/CameraCharacteristics;->get(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/util/Rational;

    .line 814
    invoke-virtual {p0}, Landroid/util/Rational;->getNumerator()I

    move-result v0

    int-to-float v0, v0

    invoke-virtual {p0}, Landroid/util/Rational;->getDenominator()I

    move-result p0

    int-to-float p0, p0

    div-float/2addr v0, p0

    return v0
.end method

.method public getManualPhotoUI()Lcom/android/camera/ManualPhotoUI;
    .locals 0

    .line 130
    iget-object p0, p0, Lcom/android/camera/ManualPhotoModuleProxy;->mUI:Lcom/android/camera/ManualPhotoUI;

    return-object p0
.end method

.method public getSlideBeans()Ljava/util/ArrayList;
    .locals 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/ArrayList<",
            "Lcom/android/camera/ui/SlideBean;",
            ">;"
        }
    .end annotation

    .line 222
    iget-object v0, p0, Lcom/android/camera/PhotoModuleProxy;->mSlideBeans:Ljava/util/ArrayList;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 223
    :cond_0
    iget-object v0, p0, Lcom/android/camera/ManualPhotoModuleProxy;->flashIcon:Lcom/android/camera/ui/FlashSwitcher;

    if-eqz v0, :cond_1

    iget v0, p0, Lcom/android/camera/PhotoModuleProxy;->mCameraId:I

    invoke-static {}, Lcom/android/camera/util/CameraUtil;->getWideAngleCameraId()I

    move-result v1

    if-eq v0, v1, :cond_1

    .line 224
    new-instance v0, Lcom/android/camera/ui/SlideBean;

    iget-object v1, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v1}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f1204c2

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v3

    iget-object v1, p0, Lcom/android/camera/ManualPhotoModuleProxy;->flashIcon:Lcom/android/camera/ui/FlashSwitcher;

    invoke-virtual {v1}, Lcom/android/camera/ui/FlashSwitcher;->getEntries()[Ljava/lang/String;

    move-result-object v4

    iget-object v1, p0, Lcom/android/camera/ManualPhotoModuleProxy;->flashIcon:Lcom/android/camera/ui/FlashSwitcher;

    invoke-virtual {v1}, Lcom/android/camera/ui/FlashSwitcher;->getEntryValues()[Ljava/lang/String;

    move-result-object v5

    iget-object v1, p0, Lcom/android/camera/ManualPhotoModuleProxy;->flashIcon:Lcom/android/camera/ui/FlashSwitcher;

    invoke-virtual {v1}, Lcom/android/camera/ui/FlashSwitcher;->getDrawableList()[I

    move-result-object v6

    iget-object v1, p0, Lcom/android/camera/ManualPhotoModuleProxy;->flashIcon:Lcom/android/camera/ui/FlashSwitcher;

    invoke-virtual {v1}, Lcom/android/camera/ui/FlashSwitcher;->getCurrentIndex()I

    move-result v7

    iget-object v1, p0, Lcom/android/camera/ManualPhotoModuleProxy;->flashIcon:Lcom/android/camera/ui/FlashSwitcher;

    invoke-virtual {v1}, Lcom/android/camera/ui/FlashSwitcher;->getKey()Ljava/lang/String;

    move-result-object v8

    iget-object v1, p0, Lcom/android/camera/ManualPhotoModuleProxy;->flashIcon:Lcom/android/camera/ui/FlashSwitcher;

    invoke-virtual {v1}, Lcom/android/camera/ui/FlashSwitcher;->getNeedCameraId()Z

    move-result v9

    move-object v2, v0

    invoke-direct/range {v2 .. v9}, Lcom/android/camera/ui/SlideBean;-><init>(Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;[IILjava/lang/String;Z)V

    .line 225
    iget-object v1, p0, Lcom/android/camera/PhotoModuleProxy;->mSlideBeans:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 227
    :cond_1
    iget-object v0, p0, Lcom/android/camera/PhotoModuleProxy;->timeIcon:Lcom/android/camera/ui/TimeSwitcher;

    if-eqz v0, :cond_2

    .line 228
    new-instance v0, Lcom/android/camera/ui/SlideBean;

    iget-object v1, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v1}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f1206f1

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    iget-object v1, p0, Lcom/android/camera/PhotoModuleProxy;->timeIcon:Lcom/android/camera/ui/TimeSwitcher;

    invoke-virtual {v1}, Lcom/android/camera/ui/TimeSwitcher;->getEntries()[Ljava/lang/String;

    move-result-object v3

    iget-object v1, p0, Lcom/android/camera/PhotoModuleProxy;->timeIcon:Lcom/android/camera/ui/TimeSwitcher;

    invoke-virtual {v1}, Lcom/android/camera/ui/TimeSwitcher;->getEntryValues()[Ljava/lang/String;

    move-result-object v4

    iget-object v1, p0, Lcom/android/camera/PhotoModuleProxy;->timeIcon:Lcom/android/camera/ui/TimeSwitcher;

    invoke-virtual {v1}, Lcom/android/camera/ui/TimeSwitcher;->getDrawableList()[I

    move-result-object v5

    iget-object v1, p0, Lcom/android/camera/PhotoModuleProxy;->timeIcon:Lcom/android/camera/ui/TimeSwitcher;

    invoke-virtual {v1}, Lcom/android/camera/ui/TimeSwitcher;->getCurrentIndex()I

    move-result v6

    iget-object v1, p0, Lcom/android/camera/PhotoModuleProxy;->timeIcon:Lcom/android/camera/ui/TimeSwitcher;

    invoke-virtual {v1}, Lcom/android/camera/ui/TimeSwitcher;->getKey()Ljava/lang/String;

    move-result-object v7

    iget-object v1, p0, Lcom/android/camera/PhotoModuleProxy;->timeIcon:Lcom/android/camera/ui/TimeSwitcher;

    invoke-virtual {v1}, Lcom/android/camera/ui/TimeSwitcher;->getNeedCameraId()Z

    move-result v8

    move-object v1, v0

    invoke-direct/range {v1 .. v8}, Lcom/android/camera/ui/SlideBean;-><init>(Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;[IILjava/lang/String;Z)V

    .line 229
    iget-object v1, p0, Lcom/android/camera/PhotoModuleProxy;->mSlideBeans:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 231
    :cond_2
    iget-object v0, p0, Lcom/android/camera/PhotoModuleProxy;->ratioIcon:Lcom/android/camera/ui/RatioSwitcher;

    if-eqz v0, :cond_3

    .line 232
    new-instance v0, Lcom/android/camera/ui/SlideBean;

    iget-object v1, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v1}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f120662

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    iget-object v1, p0, Lcom/android/camera/PhotoModuleProxy;->ratioIcon:Lcom/android/camera/ui/RatioSwitcher;

    invoke-virtual {v1}, Lcom/android/camera/ui/RatioSwitcher;->getEntries()[Ljava/lang/String;

    move-result-object v3

    iget-object v1, p0, Lcom/android/camera/PhotoModuleProxy;->ratioIcon:Lcom/android/camera/ui/RatioSwitcher;

    invoke-virtual {v1}, Lcom/android/camera/ui/RatioSwitcher;->getEntryValues()[Ljava/lang/String;

    move-result-object v4

    iget-object v1, p0, Lcom/android/camera/PhotoModuleProxy;->ratioIcon:Lcom/android/camera/ui/RatioSwitcher;

    invoke-virtual {v1}, Lcom/android/camera/ui/RatioSwitcher;->getDrawableList()[I

    move-result-object v5

    iget-object v1, p0, Lcom/android/camera/PhotoModuleProxy;->ratioIcon:Lcom/android/camera/ui/RatioSwitcher;

    invoke-virtual {v1}, Lcom/android/camera/ui/RatioSwitcher;->getCurrentIndex()I

    move-result v6

    iget-object v1, p0, Lcom/android/camera/PhotoModuleProxy;->ratioIcon:Lcom/android/camera/ui/RatioSwitcher;

    invoke-virtual {v1}, Lcom/android/camera/ui/RatioSwitcher;->getKey()Ljava/lang/String;

    move-result-object v7

    iget-object v1, p0, Lcom/android/camera/PhotoModuleProxy;->ratioIcon:Lcom/android/camera/ui/RatioSwitcher;

    invoke-virtual {v1}, Lcom/android/camera/ui/RatioSwitcher;->getNeedCameraId()Z

    move-result v8

    move-object v1, v0

    invoke-direct/range {v1 .. v8}, Lcom/android/camera/ui/SlideBean;-><init>(Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;[IILjava/lang/String;Z)V

    .line 233
    iget-object v1, p0, Lcom/android/camera/PhotoModuleProxy;->mSlideBeans:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 235
    :cond_3
    iget-object v0, p0, Lcom/android/camera/PhotoModuleProxy;->formatIcon:Lcom/android/camera/ui/FormatSwitcher;

    if-eqz v0, :cond_4

    .line 236
    new-instance v0, Lcom/android/camera/ui/SlideBean;

    iget-object v1, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v1}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f120582

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    iget-object v1, p0, Lcom/android/camera/PhotoModuleProxy;->formatIcon:Lcom/android/camera/ui/FormatSwitcher;

    invoke-virtual {v1}, Lcom/android/camera/ui/FormatSwitcher;->getEntries()[Ljava/lang/String;

    move-result-object v3

    iget-object v1, p0, Lcom/android/camera/PhotoModuleProxy;->formatIcon:Lcom/android/camera/ui/FormatSwitcher;

    invoke-virtual {v1}, Lcom/android/camera/ui/FormatSwitcher;->getEntryValues()[Ljava/lang/String;

    move-result-object v4

    iget-object v1, p0, Lcom/android/camera/PhotoModuleProxy;->formatIcon:Lcom/android/camera/ui/FormatSwitcher;

    invoke-virtual {v1}, Lcom/android/camera/ui/FormatSwitcher;->getDrawableList()[I

    move-result-object v5

    iget-object v1, p0, Lcom/android/camera/PhotoModuleProxy;->formatIcon:Lcom/android/camera/ui/FormatSwitcher;

    invoke-virtual {v1}, Lcom/android/camera/ui/FormatSwitcher;->getCurrentIndex()I

    move-result v6

    iget-object v1, p0, Lcom/android/camera/PhotoModuleProxy;->formatIcon:Lcom/android/camera/ui/FormatSwitcher;

    invoke-virtual {v1}, Lcom/android/camera/ui/FormatSwitcher;->getKey()Ljava/lang/String;

    move-result-object v7

    iget-object v1, p0, Lcom/android/camera/PhotoModuleProxy;->formatIcon:Lcom/android/camera/ui/FormatSwitcher;

    invoke-virtual {v1}, Lcom/android/camera/ui/FormatSwitcher;->getNeedCameraId()Z

    move-result v8

    move-object v1, v0

    invoke-direct/range {v1 .. v8}, Lcom/android/camera/ui/SlideBean;-><init>(Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;[IILjava/lang/String;Z)V

    .line 237
    iget-object v1, p0, Lcom/android/camera/PhotoModuleProxy;->mSlideBeans:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 239
    :cond_4
    iget-object p0, p0, Lcom/android/camera/PhotoModuleProxy;->mSlideBeans:Ljava/util/ArrayList;

    return-object p0
.end method

.method public bridge synthetic getSlideBeans()Ljava/util/List;
    .locals 0

    .line 44
    invoke-virtual {p0}, Lcom/android/camera/ManualPhotoModuleProxy;->getSlideBeans()Ljava/util/ArrayList;

    move-result-object p0

    return-object p0
.end method

.method public init()V
    .locals 2

    const-string v0, "CAM_ManualPhotoModuleProxy"

    const-string v1, "init"

    .line 66
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 67
    invoke-super {p0}, Lcom/android/camera/PhotoModuleProxy;->init()V

    return-void
.end method

.method protected initPrivateUI()V
    .locals 4

    const-string v0, "CAM_ManualPhotoModuleProxy"

    const-string v1, "initPrivateUI"

    .line 102
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 103
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 104
    iget-object v1, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v1}, Lcom/android/camera/CameraActivity;->getCameraUI()Lcom/android/camera/CameraUI;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/camera/CameraUI;->clearTopBarContainer()V

    .line 105
    new-instance v1, Lcom/android/camera/ui/FlashSwitcher;

    iget-object v2, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    const/4 v3, 0x0

    invoke-direct {v1, v2, v3}, Lcom/android/camera/ui/FlashSwitcher;-><init>(Landroid/content/Context;Z)V

    iput-object v1, p0, Lcom/android/camera/ManualPhotoModuleProxy;->flashIcon:Lcom/android/camera/ui/FlashSwitcher;

    .line 106
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 108
    new-instance v1, Lcom/android/camera/ui/TimeSwitcher;

    iget-object v2, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-direct {v1, v2}, Lcom/android/camera/ui/TimeSwitcher;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lcom/android/camera/PhotoModuleProxy;->timeIcon:Lcom/android/camera/ui/TimeSwitcher;

    .line 109
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 111
    new-instance v1, Lcom/android/camera/ui/RatioSwitcher;

    iget-object v2, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-direct {v1, v2, v3}, Lcom/android/camera/ui/RatioSwitcher;-><init>(Landroid/content/Context;Z)V

    iput-object v1, p0, Lcom/android/camera/PhotoModuleProxy;->ratioIcon:Lcom/android/camera/ui/RatioSwitcher;

    .line 112
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 114
    new-instance v1, Lcom/android/camera/ui/FormatSwitcher;

    iget-object v2, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-direct {v1, v2}, Lcom/android/camera/ui/FormatSwitcher;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lcom/android/camera/PhotoModuleProxy;->formatIcon:Lcom/android/camera/ui/FormatSwitcher;

    .line 115
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 117
    iget-object v1, p0, Lcom/android/camera/PhotoModuleProxy;->mSettingsIcon:Lcom/android/camera/ui/CameraSettingPopupList;

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 118
    iget-object v1, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v1}, Lcom/android/camera/CameraActivity;->getCameraUI()Lcom/android/camera/CameraUI;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/android/camera/CameraUI;->fitTopBarMenu(Ljava/util/List;)V

    .line 119
    iget-object v0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCameraUI()Lcom/android/camera/CameraUI;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/CameraUI;->updateControlPanel()V

    .line 120
    iget-object v0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/android/camera/CameraActivity;->setControlPanelButtonVisible(Z)V

    .line 121
    invoke-direct {p0}, Lcom/android/camera/ManualPhotoModuleProxy;->initManualUI()V

    return-void
.end method

.method protected initSupportedSettings()V
    .locals 11

    const-string v0, "CAM_ManualPhotoModuleProxy"

    const-string v1, "initSupportedSettings"

    .line 135
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 136
    iget-object v0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getSettingsList()Ljava/util/List;

    .line 137
    new-instance v1, Lcom/android/camera/settings/picturesize/PictureSize;

    iget-object v0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-direct {v1, v0}, Lcom/android/camera/settings/picturesize/PictureSize;-><init>(Lcom/android/camera/CameraActivity;)V

    new-instance v2, Lcom/android/camera/settings/flash/Flash;

    iget-object v0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-direct {v2, v0}, Lcom/android/camera/settings/flash/Flash;-><init>(Lcom/android/camera/CameraActivity;)V

    new-instance v3, Lcom/android/camera/settings/focus/Focus;

    iget-object v0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-direct {v3, v0}, Lcom/android/camera/settings/focus/Focus;-><init>(Lcom/android/camera/CameraActivity;)V

    new-instance v4, Lcom/android/camera/settings/zoom/Zoom;

    iget-object v0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-direct {v4, v0}, Lcom/android/camera/settings/zoom/Zoom;-><init>(Lcom/android/camera/CameraActivity;)V

    new-instance v5, Lcom/android/camera/settings/countdown/CountDown;

    iget-object v0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-direct {v5, v0}, Lcom/android/camera/settings/countdown/CountDown;-><init>(Lcom/android/camera/CameraActivity;)V

    new-instance v6, Lcom/android/camera/settings/extrafeature/ExtraFeature;

    iget-object v0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-direct {v6, v0}, Lcom/android/camera/settings/extrafeature/ExtraFeature;-><init>(Lcom/android/camera/CameraActivity;)V

    new-instance v7, Lcom/android/camera/settings/shuttertrigger/ShutterTrigger;

    iget-object v0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-direct {v7, v0}, Lcom/android/camera/settings/shuttertrigger/ShutterTrigger;-><init>(Lcom/android/camera/CameraActivity;)V

    new-instance v8, Lcom/android/camera/settings/volumekey/VolumeKey;

    iget-object v0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-direct {v8, v0}, Lcom/android/camera/settings/volumekey/VolumeKey;-><init>(Lcom/android/camera/CameraActivity;)V

    new-instance v9, Lcom/android/camera/settings/watermark/WaterMark;

    iget-object v0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-direct {v9, v0}, Lcom/android/camera/settings/watermark/WaterMark;-><init>(Lcom/android/camera/CameraActivity;)V

    new-instance v10, Lcom/android/camera/settings/wideangle/WideAngle;

    iget-object v0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-direct {v10, v0}, Lcom/android/camera/settings/wideangle/WideAngle;-><init>(Lcom/android/camera/CameraActivity;)V

    filled-new-array/range {v1 .. v10}, [Lcom/android/camera/ISettings;

    move-result-object v0

    iput-object v0, p0, Lcom/android/camera/PhotoModuleProxy;->mSupportedSettings:[Lcom/android/camera/ISettings;

    const/4 v0, 0x0

    .line 142
    :goto_0
    iget-object v1, p0, Lcom/android/camera/PhotoModuleProxy;->mSupportedSettings:[Lcom/android/camera/ISettings;

    array-length v2, v1

    if-ge v0, v2, :cond_0

    .line 143
    aget-object v1, v1, v0

    invoke-interface {v1}, Lcom/android/camera/ISettings;->init()V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public isSeekbarShown()Z
    .locals 0

    .line 216
    iget-object p0, p0, Lcom/android/camera/ManualPhotoModuleProxy;->mUI:Lcom/android/camera/ManualPhotoUI;

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Lcom/android/camera/ManualPhotoUI;->isSeekbarShown()Z

    move-result p0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public needRemoveSettingItems()V
    .locals 6

    .line 149
    iget-object v0, p0, Lcom/android/camera/PhotoModuleProxy;->mSettingsIcon:Lcom/android/camera/ui/CameraSettingPopupList;

    if-nez v0, :cond_0

    const-string p0, "CAM_ManualPhotoModuleProxy"

    const-string v0, "setting icon is null"

    .line 150
    invoke-static {p0, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 153
    :cond_0
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v0

    invoke-virtual {p0}, Lcom/android/camera/PhotoModuleProxy;->getCameraID()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/camera/SettingsManager;->isFacingFront(I)Z

    move-result v0

    const/4 v1, 0x0

    .line 154
    :goto_0
    iget-object v2, p0, Lcom/android/camera/PhotoModuleProxy;->arrayKey:[Ljava/lang/String;

    array-length v3, v2

    if-ge v1, v3, :cond_f

    .line 155
    aget-object v2, v2, v1

    const-string v3, "pref_camera2_savepath_key"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    const/4 v3, -0x1

    if-eqz v2, :cond_1

    .line 156
    invoke-static {}, Lcom/android/camera/Storage;->isWriteable()Z

    move-result v2

    if-nez v2, :cond_1

    iget-object v2, p0, Lcom/android/camera/PhotoModuleProxy;->arrayWhichRow:[I

    aput v3, v2, v1

    .line 158
    :cond_1
    iget-object v2, p0, Lcom/android/camera/PhotoModuleProxy;->arrayKey:[Ljava/lang/String;

    aget-object v2, v2, v1

    const-string v4, "pref_camera2_selfiemirror_key"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3

    if-eqz v0, :cond_2

    .line 159
    invoke-static {}, Lcom/android/camera/util/CameraUtil;->isSupportQcomSelfieMirror()Z

    move-result v2

    if-nez v2, :cond_3

    .line 160
    invoke-static {}, Lcom/android/camera/util/CameraUtil;->isMediaTekPlatform()Z

    move-result v2

    if-nez v2, :cond_3

    .line 161
    :cond_2
    iget-object v2, p0, Lcom/android/camera/PhotoModuleProxy;->arrayWhichRow:[I

    aput v3, v2, v1

    .line 164
    :cond_3
    iget-object v2, p0, Lcom/android/camera/PhotoModuleProxy;->arrayKey:[Ljava/lang/String;

    aget-object v2, v2, v1

    const-string v4, "pref_camera2_watermark_key"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    const v4, 0x7f050043

    if-eqz v2, :cond_4

    if-eqz v0, :cond_4

    .line 165
    iget-object v2, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v2}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2, v4}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v2

    if-nez v2, :cond_4

    iget-object v2, p0, Lcom/android/camera/PhotoModuleProxy;->arrayWhichRow:[I

    aput v3, v2, v1

    .line 167
    :cond_4
    iget-object v2, p0, Lcom/android/camera/PhotoModuleProxy;->arrayKey:[Ljava/lang/String;

    aget-object v2, v2, v1

    const-string v5, "pref_camera2_time_watermark_key"

    invoke-virtual {v2, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_6

    .line 168
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v2

    invoke-virtual {v2}, Lcom/android/camera/SettingsManager;->isSupportTimeWaterMark()Z

    move-result v2

    if-eqz v2, :cond_5

    if-eqz v0, :cond_6

    iget-object v2, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    .line 169
    invoke-virtual {v2}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2, v4}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v2

    if-nez v2, :cond_6

    :cond_5
    iget-object v2, p0, Lcom/android/camera/PhotoModuleProxy;->arrayWhichRow:[I

    aput v3, v2, v1

    .line 171
    :cond_6
    iget-object v2, p0, Lcom/android/camera/PhotoModuleProxy;->arrayKey:[Ljava/lang/String;

    aget-object v2, v2, v1

    const-string v4, "pref_camera2_auto_night_scene_key"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_7

    .line 172
    iget-object v2, p0, Lcom/android/camera/PhotoModuleProxy;->arrayWhichRow:[I

    aput v3, v2, v1

    .line 174
    :cond_7
    iget-object v2, p0, Lcom/android/camera/PhotoModuleProxy;->arrayKey:[Ljava/lang/String;

    aget-object v2, v2, v1

    const-string v4, "pref_camera2_scene_recognition_key"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_8

    .line 175
    iget-object v2, p0, Lcom/android/camera/PhotoModuleProxy;->arrayWhichRow:[I

    aput v3, v2, v1

    .line 177
    :cond_8
    iget-object v2, p0, Lcom/android/camera/PhotoModuleProxy;->arrayKey:[Ljava/lang/String;

    aget-object v2, v2, v1

    const-string v4, "pref_camera2_48M_key"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_a

    .line 178
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v2

    invoke-virtual {v2}, Lcom/android/camera/SettingsManager;->isSupportSetting48M()Z

    move-result v2

    if-eqz v2, :cond_9

    if-nez v0, :cond_9

    iget-object v2, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    .line 180
    invoke-virtual {v2}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result v2

    if-eqz v2, :cond_c

    .line 181
    :cond_9
    iget-object v2, p0, Lcom/android/camera/PhotoModuleProxy;->arrayWhichRow:[I

    aput v3, v2, v1

    goto :goto_1

    .line 183
    :cond_a
    iget-object v2, p0, Lcom/android/camera/PhotoModuleProxy;->arrayKey:[Ljava/lang/String;

    aget-object v2, v2, v1

    const-string v4, "pref_camera2_20M_back_key"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_c

    .line 184
    iget-object v2, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v2}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v4, 0x7f050028

    invoke-virtual {v2, v4}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v2

    if-eqz v2, :cond_b

    if-nez v0, :cond_b

    iget-object v2, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    .line 186
    invoke-virtual {v2}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result v2

    if-eqz v2, :cond_c

    .line 187
    :cond_b
    iget-object v2, p0, Lcom/android/camera/PhotoModuleProxy;->arrayWhichRow:[I

    aput v3, v2, v1

    .line 190
    :cond_c
    :goto_1
    iget-object v2, p0, Lcom/android/camera/PhotoModuleProxy;->arrayKey:[Ljava/lang/String;

    aget-object v2, v2, v1

    const-string v4, "pref_camera2_20M_front_key"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_e

    .line 191
    iget-object v2, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v2}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v4, 0x7f050029

    invoke-virtual {v2, v4}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v2

    if-eqz v2, :cond_d

    if-eqz v0, :cond_d

    iget-object v2, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    .line 193
    invoke-virtual {v2}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result v2

    if-eqz v2, :cond_e

    .line 194
    :cond_d
    iget-object v2, p0, Lcom/android/camera/PhotoModuleProxy;->arrayWhichRow:[I

    aput v3, v2, v1

    :cond_e
    add-int/lit8 v1, v1, 0x1

    goto/16 :goto_0

    .line 198
    :cond_f
    iget-object v0, p0, Lcom/android/camera/PhotoModuleProxy;->mSettingsIcon:Lcom/android/camera/ui/CameraSettingPopupList;

    iget-object p0, p0, Lcom/android/camera/PhotoModuleProxy;->arrayWhichRow:[I

    invoke-virtual {v0, p0}, Lcom/android/camera/ui/CameraSettingPopupList;->rewriteWhichRow([I)V

    return-void
.end method

.method public onOrientationChanged(I)V
    .locals 0

    .line 838
    iget-object p0, p0, Lcom/android/camera/ManualPhotoModuleProxy;->mUI:Lcom/android/camera/ManualPhotoUI;

    invoke-virtual {p0, p1}, Lcom/android/camera/ManualPhotoUI;->onOrientationChanged(I)V

    return-void
.end method

.method public onPause()V
    .locals 2

    const-string v0, "CAM_ManualPhotoModuleProxy"

    const-string v1, "onPause"

    .line 83
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 84
    invoke-super {p0}, Lcom/android/camera/PhotoModuleProxy;->onPause()V

    return-void
.end method

.method public onProgressValueChanged(Ljava/lang/String;I)V
    .locals 19

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v2, p2

    .line 367
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "onValueChanged, key = "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, ", progress = "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v4, "CAM_ManualPhotoModuleProxy"

    invoke-static {v4, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 368
    invoke-virtual/range {p1 .. p1}, Ljava/lang/String;->hashCode()I

    invoke-virtual/range {p1 .. p1}, Ljava/lang/String;->hashCode()I

    move-result v3

    const-string v7, "pref_camera2_app_exptime_key"

    const/4 v8, 0x2

    const-string v9, "pref_camera2_app_focus_key"

    const-string v10, "pref_camera2_app_iso_key"

    const-string v11, "pref_camera2_app_wb_key"

    const-string v12, "pref_camera2_app_ev_key"

    const/4 v13, 0x1

    const/4 v14, 0x0

    sparse-switch v3, :sswitch_data_0

    :goto_0
    const/4 v1, -0x1

    goto :goto_1

    :sswitch_0
    invoke-virtual {v1, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x4

    goto :goto_1

    :sswitch_1
    invoke-virtual {v1, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    goto :goto_0

    :cond_1
    const/4 v1, 0x3

    goto :goto_1

    :sswitch_2
    invoke-virtual {v1, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    goto :goto_0

    :cond_2
    move v1, v8

    goto :goto_1

    :sswitch_3
    invoke-virtual {v1, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3

    goto :goto_0

    :cond_3
    move v1, v13

    goto :goto_1

    :sswitch_4
    invoke-virtual {v1, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_4

    goto :goto_0

    :cond_4
    move v1, v14

    :goto_1
    const/16 v3, 0x19

    const/16 v5, 0x64

    const-string v6, "0"

    const/16 v15, 0xa

    packed-switch v1, :pswitch_data_0

    goto/16 :goto_b

    :pswitch_0
    const-wide/16 v8, 0x0

    const-wide/high16 v15, 0x3fe0000000000000L    # 0.5

    const-wide/high16 v17, 0x3ff0000000000000L    # 1.0

    packed-switch v2, :pswitch_data_1

    move-wide v1, v8

    goto/16 :goto_2

    :pswitch_1
    const-wide/high16 v1, 0x4040000000000000L    # 32.0

    goto/16 :goto_2

    :pswitch_2
    const-wide/high16 v1, 0x4030000000000000L    # 16.0

    goto/16 :goto_2

    :pswitch_3
    const-wide/high16 v1, 0x4028000000000000L    # 12.0

    goto/16 :goto_2

    :pswitch_4
    const-wide/high16 v1, 0x4020000000000000L    # 8.0

    goto/16 :goto_2

    :pswitch_5
    const-wide/high16 v1, 0x4018000000000000L    # 6.0

    goto/16 :goto_2

    :pswitch_6
    const-wide/high16 v1, 0x4010000000000000L    # 4.0

    goto/16 :goto_2

    :pswitch_7
    const-wide/high16 v1, 0x4008000000000000L    # 3.0

    goto/16 :goto_2

    :pswitch_8
    const-wide/high16 v1, 0x4000000000000000L    # 2.0

    goto/16 :goto_2

    :pswitch_9
    move-wide/from16 v1, v17

    goto/16 :goto_2

    :pswitch_a
    move-wide v1, v15

    goto/16 :goto_2

    :pswitch_b
    const-wide v1, 0x3fd5555560000000L    # 0.3333333432674408

    goto/16 :goto_2

    :pswitch_c
    const-wide/high16 v1, 0x3fd0000000000000L    # 0.25

    goto/16 :goto_2

    :pswitch_d
    const-wide v1, 0x3fc5555560000000L    # 0.1666666716337204

    goto/16 :goto_2

    :pswitch_e
    const-wide/high16 v1, 0x3fc0000000000000L    # 0.125

    goto/16 :goto_2

    :pswitch_f
    const-wide v1, 0x3fb99999a0000000L    # 0.10000000149011612

    goto/16 :goto_2

    :pswitch_10
    const-wide v1, 0x3fb1111120000000L    # 0.06666667014360428

    goto/16 :goto_2

    :pswitch_11
    const-wide v1, 0x3fa99999a0000000L    # 0.05000000074505806

    goto/16 :goto_2

    :pswitch_12
    const-wide v1, 0x3fa1111120000000L    # 0.03333333507180214

    goto :goto_2

    :pswitch_13
    const-wide v1, 0x3f96c16c20000000L    # 0.02222222276031971

    goto :goto_2

    :pswitch_14
    const-wide v1, 0x3f91111120000000L    # 0.01666666753590107

    goto :goto_2

    :pswitch_15
    const-wide v1, 0x3f86c16c20000000L    # 0.011111111380159855

    goto :goto_2

    :pswitch_16
    const-wide v1, 0x3f80624de0000000L    # 0.00800000037997961

    goto :goto_2

    :pswitch_17
    const-wide v1, 0x3f76c16c20000000L    # 0.0055555556900799274

    goto :goto_2

    :pswitch_18
    const-wide v1, 0x3f70624de0000000L    # 0.004000000189989805

    goto :goto_2

    :pswitch_19
    const-wide v1, 0x3f6767dce0000000L    # 0.0028571428265422583

    goto :goto_2

    :pswitch_1a
    const-wide v1, 0x3f60624de0000000L    # 0.0020000000949949026

    goto :goto_2

    :pswitch_1b
    const-wide v1, 0x3f55d867c0000000L    # 0.0013333333190530539

    goto :goto_2

    :pswitch_1c
    const-wide v1, 0x3f50624de0000000L    # 0.0010000000474974513

    goto :goto_2

    :pswitch_1d
    const-wide v1, 0x3f45d867c0000000L    # 6.666666595265269E-4

    goto :goto_2

    :pswitch_1e
    const-wide v1, 0x3f40624de0000000L    # 5.000000237487257E-4

    goto :goto_2

    :pswitch_1f
    const-wide v1, 0x3f35d867c0000000L    # 3.3333332976326346E-4

    goto :goto_2

    :pswitch_20
    const-wide v1, 0x3f30624de0000000L    # 2.500000118743628E-4

    goto :goto_2

    :pswitch_21
    const-wide v1, 0x3f25d867c0000000L    # 1.6666666488163173E-4

    .line 562
    :goto_2
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v3

    invoke-static {v1, v2}, Ljava/lang/String;->valueOf(D)Ljava/lang/String;

    move-result-object v5

    invoke-virtual/range {p0 .. p0}, Lcom/android/camera/PhotoModuleProxy;->getCameraID()I

    move-result v11

    invoke-virtual {v3, v7, v5, v11}, Lcom/android/camera/SettingsManager;->setValue(Ljava/lang/String;Ljava/lang/String;I)Z

    .line 563
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v3

    invoke-virtual/range {p0 .. p0}, Lcom/android/camera/PhotoModuleProxy;->getCameraID()I

    move-result v5

    invoke-virtual {v3, v10, v5}, Lcom/android/camera/SettingsManager;->getValue(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v3

    .line 564
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, " expTime = "

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v1, v2}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    cmpl-double v4, v1, v8

    if-eqz v4, :cond_7

    div-double v4, v17, v1

    .line 567
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, " 1/"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-double/2addr v4, v15

    double-to-int v4, v4

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    cmpl-double v5, v1, v17

    if-ltz v5, :cond_5

    .line 568
    invoke-static {v1, v2}, Ljava/lang/String;->valueOf(D)Ljava/lang/String;

    move-result-object v4

    .line 569
    :cond_5
    iget-object v1, v0, Lcom/android/camera/ManualPhotoModuleProxy;->mUI:Lcom/android/camera/ManualPhotoUI;

    invoke-virtual {v1, v4, v14}, Lcom/android/camera/ManualPhotoUI;->setExpTimeText(Ljava/lang/String;Z)V

    if-eqz v3, :cond_6

    .line 571
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v1

    invoke-virtual/range {p0 .. p0}, Lcom/android/camera/PhotoModuleProxy;->getCameraID()I

    move-result v2

    invoke-virtual {v1, v12, v6, v2}, Lcom/android/camera/SettingsManager;->setValue(Ljava/lang/String;Ljava/lang/String;I)Z

    .line 572
    iget-object v1, v0, Lcom/android/camera/ManualPhotoModuleProxy;->mUI:Lcom/android/camera/ManualPhotoUI;

    invoke-virtual {v1, v6, v14}, Lcom/android/camera/ManualPhotoUI;->setEvText(Ljava/lang/String;Z)V

    .line 573
    iget-object v1, v0, Lcom/android/camera/ManualPhotoModuleProxy;->mUI:Lcom/android/camera/ManualPhotoUI;

    invoke-virtual {v1, v14}, Lcom/android/camera/ManualPhotoUI;->setEvButtonEnable(Z)V

    .line 575
    :cond_6
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v1

    const-string v2, "off"

    invoke-virtual/range {p0 .. p0}, Lcom/android/camera/PhotoModuleProxy;->getCameraID()I

    move-result v0

    const-string v3, "pref_camera2_flashmode_key"

    invoke-virtual {v1, v3, v2, v0}, Lcom/android/camera/SettingsManager;->setValue(Ljava/lang/String;Ljava/lang/String;I)Z

    goto/16 :goto_b

    .line 577
    :cond_7
    iget-object v0, v0, Lcom/android/camera/ManualPhotoModuleProxy;->mUI:Lcom/android/camera/ManualPhotoUI;

    invoke-virtual {v0, v13}, Lcom/android/camera/ManualPhotoUI;->setEvButtonEnable(Z)V

    goto/16 :goto_b

    :pswitch_22
    const/16 v1, 0x8

    if-ge v2, v1, :cond_8

    .line 386
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v1

    invoke-virtual/range {p0 .. p0}, Lcom/android/camera/PhotoModuleProxy;->getCameraID()I

    move-result v0

    invoke-virtual {v1, v11, v6, v0}, Lcom/android/camera/SettingsManager;->setValue(Ljava/lang/String;Ljava/lang/String;I)Z

    goto :goto_4

    :cond_8
    const/16 v3, 0x10

    if-lt v2, v1, :cond_9

    if-gt v2, v3, :cond_9

    .line 388
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v1

    const-string v2, "2300"

    invoke-virtual/range {p0 .. p0}, Lcom/android/camera/PhotoModuleProxy;->getCameraID()I

    move-result v3

    invoke-virtual {v1, v11, v2, v3}, Lcom/android/camera/SettingsManager;->setValue(Ljava/lang/String;Ljava/lang/String;I)Z

    .line 391
    iget-object v0, v0, Lcom/android/camera/ManualPhotoModuleProxy;->mUI:Lcom/android/camera/ManualPhotoUI;

    const/16 v1, 0x8fc

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2, v14}, Lcom/android/camera/ManualPhotoUI;->setWbText(Ljava/lang/String;Z)V

    goto :goto_3

    :cond_9
    add-int/lit8 v1, v2, -0x10

    mul-int/lit8 v1, v1, 0x54

    add-int/lit16 v1, v1, 0x8fc

    const/16 v2, 0x2328

    if-le v1, v2, :cond_a

    const/16 v1, 0x2328

    .line 395
    :cond_a
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v2

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual/range {p0 .. p0}, Lcom/android/camera/PhotoModuleProxy;->getCameraID()I

    move-result v5

    invoke-virtual {v2, v11, v3, v5}, Lcom/android/camera/SettingsManager;->setValue(Ljava/lang/String;Ljava/lang/String;I)Z

    .line 396
    iget-object v0, v0, Lcom/android/camera/ManualPhotoModuleProxy;->mUI:Lcom/android/camera/ManualPhotoUI;

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2, v14}, Lcom/android/camera/ManualPhotoUI;->setWbText(Ljava/lang/String;Z)V

    :goto_3
    move v14, v1

    .line 398
    :goto_4
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, " wbValue = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v4, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_b

    .line 370
    :pswitch_23
    invoke-virtual/range {p0 .. p0}, Lcom/android/camera/ManualPhotoModuleProxy;->getDeviceMinFocusDistance()F

    move-result v1

    const/high16 v3, 0x42b40000    # 90.0f

    div-float v3, v1, v3

    if-le v2, v15, :cond_c

    if-ne v2, v5, :cond_b

    const/16 v2, 0x63

    :cond_b
    sub-int/2addr v2, v15

    int-to-float v2, v2

    mul-float/2addr v2, v3

    sub-float/2addr v1, v2

    .line 375
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v2

    invoke-static {v1}, Ljava/lang/String;->valueOf(F)Ljava/lang/String;

    move-result-object v1

    invoke-virtual/range {p0 .. p0}, Lcom/android/camera/PhotoModuleProxy;->getCameraID()I

    move-result v3

    invoke-virtual {v2, v9, v1, v3}, Lcom/android/camera/SettingsManager;->setValue(Ljava/lang/String;Ljava/lang/String;I)Z

    .line 376
    iget-object v1, v0, Lcom/android/camera/ManualPhotoModuleProxy;->mUI:Lcom/android/camera/ManualPhotoUI;

    iget-object v0, v0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v2, 0x7f120228

    invoke-virtual {v0, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0, v14}, Lcom/android/camera/ManualPhotoUI;->setFocusText(Ljava/lang/String;Z)V

    goto/16 :goto_b

    .line 378
    :cond_c
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v1

    invoke-virtual/range {p0 .. p0}, Lcom/android/camera/PhotoModuleProxy;->getCameraID()I

    move-result v2

    invoke-virtual {v1, v9, v6, v2}, Lcom/android/camera/SettingsManager;->setValue(Ljava/lang/String;Ljava/lang/String;I)Z

    .line 379
    iget-object v1, v0, Lcom/android/camera/ManualPhotoModuleProxy;->mUI:Lcom/android/camera/ManualPhotoUI;

    iget-object v0, v0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v2, 0x7f120227

    invoke-virtual {v0, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0, v13}, Lcom/android/camera/ManualPhotoUI;->setFocusText(Ljava/lang/String;Z)V

    goto/16 :goto_b

    .line 627
    :pswitch_24
    invoke-virtual/range {p0 .. p0}, Lcom/android/camera/ManualPhotoModuleProxy;->getDeviceEvRange()Landroid/util/Range;

    move-result-object v1

    .line 628
    invoke-virtual/range {p0 .. p0}, Lcom/android/camera/ManualPhotoModuleProxy;->getDeviceEvStep()D

    move-result-wide v6

    .line 631
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, " ev range = "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Landroid/util/Range;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v9, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " evStep = "

    invoke-virtual {v9, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v6, v7}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v4, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/16 v1, 0xd

    if-ge v2, v1, :cond_d

    const/4 v5, -0x4

    goto :goto_5

    :cond_d
    if-lt v2, v1, :cond_e

    if-ge v2, v3, :cond_e

    const/4 v5, -0x3

    goto :goto_5

    :cond_e
    if-lt v2, v3, :cond_f

    const/16 v1, 0x26

    if-ge v2, v1, :cond_f

    const/4 v5, -0x2

    goto :goto_5

    :cond_f
    const/16 v1, 0x26

    if-lt v2, v1, :cond_10

    const/16 v1, 0x32

    if-ge v2, v1, :cond_10

    const/4 v5, -0x1

    goto :goto_5

    :cond_10
    const/16 v1, 0x32

    if-lt v2, v1, :cond_11

    const/16 v1, 0x3f

    if-ge v2, v1, :cond_11

    move v5, v14

    goto :goto_5

    :cond_11
    const/16 v1, 0x3f

    if-lt v2, v1, :cond_12

    const/16 v1, 0x4b

    if-ge v2, v1, :cond_12

    move v5, v13

    goto :goto_5

    :cond_12
    const/16 v1, 0x4b

    if-lt v2, v1, :cond_13

    const/16 v1, 0x58

    if-ge v2, v1, :cond_13

    move v5, v8

    goto :goto_5

    :cond_13
    const/16 v1, 0x58

    if-lt v2, v1, :cond_14

    if-ge v2, v5, :cond_14

    const/4 v5, 0x3

    goto :goto_5

    :cond_14
    const/4 v5, 0x4

    :goto_5
    const/high16 v1, 0x40800000    # 4.0f

    int-to-float v2, v2

    mul-float/2addr v2, v1

    const/high16 v1, 0x42c80000    # 100.0f

    div-float/2addr v2, v1

    const/high16 v1, -0x40000000    # -2.0f

    add-float/2addr v2, v1

    float-to-double v1, v2

    .line 652
    new-instance v3, Ljava/math/BigDecimal;

    invoke-direct {v3, v1, v2}, Ljava/math/BigDecimal;-><init>(D)V

    sget-object v1, Ljava/math/RoundingMode;->HALF_UP:Ljava/math/RoundingMode;

    invoke-virtual {v3, v13, v1}, Ljava/math/BigDecimal;->setScale(ILjava/math/RoundingMode;)Ljava/math/BigDecimal;

    move-result-object v1

    .line 653
    invoke-virtual {v1}, Ljava/math/BigDecimal;->doubleValue()D

    move-result-wide v1

    .line 654
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v3

    invoke-static {v5}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual/range {p0 .. p0}, Lcom/android/camera/PhotoModuleProxy;->getCameraID()I

    move-result v5

    invoke-virtual {v3, v12, v4, v5}, Lcom/android/camera/SettingsManager;->setValue(Ljava/lang/String;Ljava/lang/String;I)Z

    .line 655
    iget-object v0, v0, Lcom/android/camera/ManualPhotoModuleProxy;->mUI:Lcom/android/camera/ManualPhotoUI;

    invoke-static {v1, v2}, Ljava/lang/String;->valueOf(D)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1, v14}, Lcom/android/camera/ManualPhotoUI;->setEvText(Ljava/lang/String;Z)V

    goto/16 :goto_b

    .line 582
    :pswitch_25
    invoke-static {}, Lcom/android/camera/util/CameraUtil;->isHighConfigDevice()Z

    move-result v1

    if-eqz v1, :cond_1a

    invoke-virtual/range {p0 .. p0}, Lcom/android/camera/PhotoModuleProxy;->getCameraID()I

    move-result v1

    if-ne v1, v8, :cond_1a

    if-gt v2, v15, :cond_15

    goto :goto_6

    :cond_15
    if-le v2, v15, :cond_16

    const/16 v1, 0x1c

    if-gt v2, v1, :cond_16

    goto :goto_a

    :cond_16
    const/16 v1, 0x1c

    if-le v2, v1, :cond_17

    const/16 v1, 0x2e

    if-gt v2, v1, :cond_17

    goto :goto_7

    :cond_17
    const/16 v1, 0x2e

    if-le v2, v1, :cond_18

    const/16 v1, 0x40

    if-gt v2, v1, :cond_18

    goto :goto_8

    :cond_18
    const/16 v1, 0x40

    if-le v2, v1, :cond_19

    const/16 v1, 0x52

    if-gt v2, v1, :cond_19

    goto :goto_9

    :cond_19
    const/16 v5, 0x4b0

    goto :goto_a

    :cond_1a
    if-gt v2, v15, :cond_1b

    :goto_6
    move v5, v14

    goto :goto_a

    :cond_1b
    if-le v2, v15, :cond_1c

    if-gt v2, v3, :cond_1c

    goto :goto_a

    :cond_1c
    if-le v2, v3, :cond_1d

    const/16 v1, 0x28

    if-gt v2, v1, :cond_1d

    :goto_7
    const/16 v5, 0xc8

    goto :goto_a

    :cond_1d
    const/16 v1, 0x28

    if-le v2, v1, :cond_1e

    const/16 v1, 0x37

    if-gt v2, v1, :cond_1e

    :goto_8
    const/16 v5, 0x190

    goto :goto_a

    :cond_1e
    const/16 v1, 0x37

    if-le v2, v1, :cond_1f

    const/16 v1, 0x46

    if-gt v2, v1, :cond_1f

    :goto_9
    const/16 v5, 0x320

    goto :goto_a

    :cond_1f
    const/16 v1, 0x46

    if-le v2, v1, :cond_20

    const/16 v1, 0x55

    if-gt v2, v1, :cond_20

    const/16 v5, 0x640

    goto :goto_a

    :cond_20
    const/16 v5, 0xc80

    .line 613
    :goto_a
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v1

    invoke-static {v5}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual/range {p0 .. p0}, Lcom/android/camera/PhotoModuleProxy;->getCameraID()I

    move-result v3

    invoke-virtual {v1, v10, v2, v3}, Lcom/android/camera/SettingsManager;->setValue(Ljava/lang/String;Ljava/lang/String;I)Z

    .line 614
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v1

    invoke-virtual/range {p0 .. p0}, Lcom/android/camera/PhotoModuleProxy;->getCameraID()I

    move-result v2

    invoke-virtual {v1, v7, v2}, Lcom/android/camera/SettingsManager;->getValue(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v1

    if-eqz v5, :cond_21

    .line 616
    iget-object v2, v0, Lcom/android/camera/ManualPhotoModuleProxy;->mUI:Lcom/android/camera/ManualPhotoUI;

    invoke-static {v5}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3, v14}, Lcom/android/camera/ManualPhotoUI;->setIsoText(Ljava/lang/String;Z)V

    const/4 v2, 0x0

    cmpl-float v1, v1, v2

    if-eqz v1, :cond_22

    .line 618
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v1

    invoke-virtual/range {p0 .. p0}, Lcom/android/camera/PhotoModuleProxy;->getCameraID()I

    move-result v2

    invoke-virtual {v1, v12, v6, v2}, Lcom/android/camera/SettingsManager;->setValue(Ljava/lang/String;Ljava/lang/String;I)Z

    .line 619
    iget-object v1, v0, Lcom/android/camera/ManualPhotoModuleProxy;->mUI:Lcom/android/camera/ManualPhotoUI;

    invoke-virtual {v1, v6, v14}, Lcom/android/camera/ManualPhotoUI;->setEvText(Ljava/lang/String;Z)V

    .line 620
    iget-object v0, v0, Lcom/android/camera/ManualPhotoModuleProxy;->mUI:Lcom/android/camera/ManualPhotoUI;

    invoke-virtual {v0, v14}, Lcom/android/camera/ManualPhotoUI;->setEvButtonEnable(Z)V

    goto :goto_b

    .line 623
    :cond_21
    iget-object v0, v0, Lcom/android/camera/ManualPhotoModuleProxy;->mUI:Lcom/android/camera/ManualPhotoUI;

    invoke-virtual {v0, v13}, Lcom/android/camera/ManualPhotoUI;->setEvButtonEnable(Z)V

    :cond_22
    :goto_b
    return-void

    :sswitch_data_0
    .sparse-switch
        -0x11ed5027 -> :sswitch_4
        -0xf8650e3 -> :sswitch_3
        0x301cdac -> :sswitch_2
        0xe171437 -> :sswitch_1
        0x719be93e -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_25
        :pswitch_24
        :pswitch_23
        :pswitch_22
        :pswitch_0
    .end packed-switch

    :pswitch_data_1
    .packed-switch 0xc
        :pswitch_21
        :pswitch_21
        :pswitch_20
        :pswitch_20
        :pswitch_1f
        :pswitch_1f
        :pswitch_1e
        :pswitch_1e
        :pswitch_1d
        :pswitch_1d
        :pswitch_1c
        :pswitch_1c
        :pswitch_1b
        :pswitch_1b
        :pswitch_1a
        :pswitch_1a
        :pswitch_19
        :pswitch_19
        :pswitch_19
        :pswitch_18
        :pswitch_18
        :pswitch_18
        :pswitch_17
        :pswitch_17
        :pswitch_17
        :pswitch_16
        :pswitch_16
        :pswitch_16
        :pswitch_15
        :pswitch_15
        :pswitch_15
        :pswitch_14
        :pswitch_14
        :pswitch_14
        :pswitch_13
        :pswitch_13
        :pswitch_13
        :pswitch_12
        :pswitch_12
        :pswitch_12
        :pswitch_11
        :pswitch_11
        :pswitch_11
        :pswitch_10
        :pswitch_10
        :pswitch_10
        :pswitch_f
        :pswitch_f
        :pswitch_f
        :pswitch_e
        :pswitch_e
        :pswitch_e
        :pswitch_d
        :pswitch_d
        :pswitch_d
        :pswitch_c
        :pswitch_c
        :pswitch_c
        :pswitch_b
        :pswitch_b
        :pswitch_b
        :pswitch_a
        :pswitch_a
        :pswitch_a
        :pswitch_9
        :pswitch_9
        :pswitch_9
        :pswitch_8
        :pswitch_8
        :pswitch_8
        :pswitch_7
        :pswitch_7
        :pswitch_7
        :pswitch_6
        :pswitch_6
        :pswitch_6
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_4
        :pswitch_4
        :pswitch_4
        :pswitch_3
        :pswitch_3
        :pswitch_3
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_1
    .end packed-switch
.end method

.method public onResume()V
    .locals 2

    const-string v0, "CAM_ManualPhotoModuleProxy"

    const-string v1, "onResume"

    .line 75
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 76
    invoke-super {p0}, Lcom/android/camera/PhotoModuleProxy;->onResume()V

    return-void
.end method

.method public onSettingsChanged(Ljava/lang/String;)V
    .locals 0

    .line 0
    return-void
.end method

.method public onShutterButtonClick()V
    .locals 0

    .line 203
    invoke-super {p0}, Lcom/android/camera/PhotoModuleProxy;->onShutterButtonClick()V

    return-void
.end method

.method public onShutterButtonLongClick()V
    .locals 3

    .line 771
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v0

    const-string v1, "pref_camera2_app_exptime_key"

    invoke-virtual {p0}, Lcom/android/camera/PhotoModuleProxy;->getCameraID()I

    move-result v2

    invoke-virtual {v0, v1, v2}, Lcom/android/camera/SettingsManager;->getValue(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v0

    const/4 v1, 0x0

    cmpl-float v0, v0, v1

    if-nez v0, :cond_1

    .line 772
    iget-object v0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCurrentModule()Lcom/android/camera/CaptureModule;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/CaptureModule;->isRawCaptureOn()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const-string v0, "CAM_ManualPhotoModuleProxy"

    const-string v1, "onShutterButtonLongClick"

    .line 776
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 777
    iget-object p0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getCurrentModule()Lcom/android/camera/CaptureModule;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/camera/CaptureModule;->captureBurst()V

    return-void

    .line 773
    :cond_1
    :goto_0
    iget-object p0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getCurrentModule()Lcom/android/camera/CaptureModule;

    move-result-object p0

    const v0, 0x7f120916

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1, v1}, Lcom/android/camera/CaptureModule;->showRotateToast(IIZ)V

    return-void
.end method

.method public onSingleTapUp(Landroid/view/View;II)V
    .locals 2

    const-string v0, "CAM_ManualPhotoModuleProxy"

    const-string v1, "onSingleTapUp:"

    .line 208
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 209
    invoke-super {p0, p1, p2, p3}, Lcom/android/camera/ModuleProxyBase;->onSingleTapUp(Landroid/view/View;II)V

    .line 211
    iget-object p0, p0, Lcom/android/camera/ManualPhotoModuleProxy;->mUI:Lcom/android/camera/ManualPhotoUI;

    invoke-virtual {p0}, Lcom/android/camera/ManualPhotoUI;->setZoomPostionBeforeClick()V

    return-void
.end method

.method public setExpTimeText(Ljava/lang/String;Z)V
    .locals 0

    .line 826
    iget-object p0, p0, Lcom/android/camera/ManualPhotoModuleProxy;->mUI:Lcom/android/camera/ManualPhotoUI;

    invoke-virtual {p0, p1, p2}, Lcom/android/camera/ManualPhotoUI;->setExpTimeText(Ljava/lang/String;Z)V

    return-void
.end method

.method public setFullLayoutVisibility(Z)V
    .locals 0

    if-eqz p1, :cond_0

    .line 831
    iget-object p0, p0, Lcom/android/camera/ManualPhotoModuleProxy;->mUI:Lcom/android/camera/ManualPhotoUI;

    const/4 p1, 0x1

    invoke-virtual {p0, p1}, Lcom/android/camera/ManualPhotoUI;->setFullLayoutVisibility(Z)V

    goto :goto_0

    .line 833
    :cond_0
    iget-object p0, p0, Lcom/android/camera/ManualPhotoModuleProxy;->mUI:Lcom/android/camera/ManualPhotoUI;

    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Lcom/android/camera/ManualPhotoUI;->setFullLayoutVisibility(Z)V

    :goto_0
    return-void
.end method

.method public setIsoText(Ljava/lang/String;Z)V
    .locals 0

    .line 822
    iget-object p0, p0, Lcom/android/camera/ManualPhotoModuleProxy;->mUI:Lcom/android/camera/ManualPhotoUI;

    invoke-virtual {p0, p1, p2}, Lcom/android/camera/ManualPhotoUI;->setIsoText(Ljava/lang/String;Z)V

    return-void
.end method

.method public setWbText(Ljava/lang/String;Z)V
    .locals 0

    .line 818
    iget-object p0, p0, Lcom/android/camera/ManualPhotoModuleProxy;->mUI:Lcom/android/camera/ManualPhotoUI;

    invoke-virtual {p0, p1, p2}, Lcom/android/camera/ManualPhotoUI;->setWbText(Ljava/lang/String;Z)V

    return-void
.end method

.method public unInit()V
    .locals 2

    const-string v0, "CAM_ManualPhotoModuleProxy"

    const-string v1, "unInit"

    .line 93
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 94
    invoke-super {p0}, Lcom/android/camera/PhotoModuleProxy;->unInit()V

    return-void
.end method
