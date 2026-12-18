.class public Lcom/android/camera/util/VendorTagUtil;
.super Ljava/lang/Object;
.source "VendorTagUtil.java"


# static fields
.field private static CdsModeKey:Landroid/hardware/camera2/CaptureRequest$Key; = null
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/hardware/camera2/CaptureRequest$Key<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private static HDRVideoMode:Landroid/hardware/camera2/CaptureRequest$Key; = null
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/hardware/camera2/CaptureRequest$Key<",
            "Ljava/lang/Byte;",
            ">;"
        }
    .end annotation
.end field

.field private static ISO_EXP:Landroid/hardware/camera2/CaptureRequest$Key; = null
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/hardware/camera2/CaptureRequest$Key<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end field

.field private static JpegCropEnableKey:Landroid/hardware/camera2/CaptureRequest$Key; = null
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/hardware/camera2/CaptureRequest$Key<",
            "Ljava/lang/Byte;",
            ">;"
        }
    .end annotation
.end field

.field private static JpegCropRectKey:Landroid/hardware/camera2/CaptureRequest$Key; = null
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/hardware/camera2/CaptureRequest$Key<",
            "[I>;"
        }
    .end annotation
.end field

.field private static JpegRoiRectKey:Landroid/hardware/camera2/CaptureRequest$Key; = null
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/hardware/camera2/CaptureRequest$Key<",
            "[I>;"
        }
    .end annotation
.end field

.field private static final MANUAL_WB_CCT_MODE:I = 0x1

.field private static final MANUAL_WB_DISABLE_MODE:I = 0x0

.field private static MANUAL_WB_GAINS:Landroid/hardware/camera2/CaptureRequest$Key; = null
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/hardware/camera2/CaptureRequest$Key<",
            "[F>;"
        }
    .end annotation
.end field

.field private static final MANUAL_WB_GAINS_MODE:I = 0x2

.field private static PARTIAL_MANUAL_WB_MODE:Landroid/hardware/camera2/CaptureRequest$Key; = null
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/hardware/camera2/CaptureRequest$Key<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private static SELECT_PRIORITY:Landroid/hardware/camera2/CaptureRequest$Key; = null
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/hardware/camera2/CaptureRequest$Key<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private static final TAG:Ljava/lang/String; = "VendorTagUtil"

.field private static USE_ISO_VALUE:Landroid/hardware/camera2/CaptureRequest$Key;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/hardware/camera2/CaptureRequest$Key<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private static WB_COLOR_TEMPERATURE:Landroid/hardware/camera2/CaptureRequest$Key;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/hardware/camera2/CaptureRequest$Key<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 5

    .line 40
    new-instance v0, Landroid/hardware/camera2/CaptureRequest$Key;

    const-string v1, "org.codeaurora.qcamera3.CDS.cds_mode"

    const-class v2, Ljava/lang/Integer;

    invoke-direct {v0, v1, v2}, Landroid/hardware/camera2/CaptureRequest$Key;-><init>(Ljava/lang/String;Ljava/lang/Class;)V

    sput-object v0, Lcom/android/camera/util/VendorTagUtil;->CdsModeKey:Landroid/hardware/camera2/CaptureRequest$Key;

    .line 43
    new-instance v0, Landroid/hardware/camera2/CaptureRequest$Key;

    const-string v1, "org.codeaurora.qcamera3.jpeg_encode_crop.enable"

    const-class v3, Ljava/lang/Byte;

    invoke-direct {v0, v1, v3}, Landroid/hardware/camera2/CaptureRequest$Key;-><init>(Ljava/lang/String;Ljava/lang/Class;)V

    sput-object v0, Lcom/android/camera/util/VendorTagUtil;->JpegCropEnableKey:Landroid/hardware/camera2/CaptureRequest$Key;

    .line 46
    new-instance v0, Landroid/hardware/camera2/CaptureRequest$Key;

    const-string v1, "org.codeaurora.qcamera3.jpeg_encode_crop.rect"

    const-class v4, [I

    invoke-direct {v0, v1, v4}, Landroid/hardware/camera2/CaptureRequest$Key;-><init>(Ljava/lang/String;Ljava/lang/Class;)V

    sput-object v0, Lcom/android/camera/util/VendorTagUtil;->JpegCropRectKey:Landroid/hardware/camera2/CaptureRequest$Key;

    .line 49
    new-instance v0, Landroid/hardware/camera2/CaptureRequest$Key;

    const-string v1, "org.codeaurora.qcamera3.jpeg_encode_crop.roi"

    invoke-direct {v0, v1, v4}, Landroid/hardware/camera2/CaptureRequest$Key;-><init>(Ljava/lang/String;Ljava/lang/Class;)V

    sput-object v0, Lcom/android/camera/util/VendorTagUtil;->JpegRoiRectKey:Landroid/hardware/camera2/CaptureRequest$Key;

    .line 52
    new-instance v0, Landroid/hardware/camera2/CaptureRequest$Key;

    const-string v1, "org.codeaurora.qcamera3.iso_exp_priority.select_priority"

    invoke-direct {v0, v1, v2}, Landroid/hardware/camera2/CaptureRequest$Key;-><init>(Ljava/lang/String;Ljava/lang/Class;)V

    sput-object v0, Lcom/android/camera/util/VendorTagUtil;->SELECT_PRIORITY:Landroid/hardware/camera2/CaptureRequest$Key;

    .line 55
    new-instance v0, Landroid/hardware/camera2/CaptureRequest$Key;

    const-string v1, "org.codeaurora.qcamera3.iso_exp_priority.use_iso_exp_priority"

    const-class v4, Ljava/lang/Long;

    invoke-direct {v0, v1, v4}, Landroid/hardware/camera2/CaptureRequest$Key;-><init>(Ljava/lang/String;Ljava/lang/Class;)V

    sput-object v0, Lcom/android/camera/util/VendorTagUtil;->ISO_EXP:Landroid/hardware/camera2/CaptureRequest$Key;

    .line 58
    new-instance v0, Landroid/hardware/camera2/CaptureRequest$Key;

    const-string v1, "org.codeaurora.qcamera3.iso_exp_priority.use_iso_value"

    invoke-direct {v0, v1, v2}, Landroid/hardware/camera2/CaptureRequest$Key;-><init>(Ljava/lang/String;Ljava/lang/Class;)V

    sput-object v0, Lcom/android/camera/util/VendorTagUtil;->USE_ISO_VALUE:Landroid/hardware/camera2/CaptureRequest$Key;

    .line 61
    new-instance v0, Landroid/hardware/camera2/CaptureRequest$Key;

    const-string v1, "org.codeaurora.qcamera3.manualWB.color_temperature"

    invoke-direct {v0, v1, v2}, Landroid/hardware/camera2/CaptureRequest$Key;-><init>(Ljava/lang/String;Ljava/lang/Class;)V

    sput-object v0, Lcom/android/camera/util/VendorTagUtil;->WB_COLOR_TEMPERATURE:Landroid/hardware/camera2/CaptureRequest$Key;

    .line 64
    new-instance v0, Landroid/hardware/camera2/CaptureRequest$Key;

    const-string v1, "org.codeaurora.qcamera3.manualWB.gains"

    const-class v4, [F

    invoke-direct {v0, v1, v4}, Landroid/hardware/camera2/CaptureRequest$Key;-><init>(Ljava/lang/String;Ljava/lang/Class;)V

    sput-object v0, Lcom/android/camera/util/VendorTagUtil;->MANUAL_WB_GAINS:Landroid/hardware/camera2/CaptureRequest$Key;

    .line 66
    new-instance v0, Landroid/hardware/camera2/CaptureRequest$Key;

    const-string v1, "org.codeaurora.qcamera3.manualWB.partial_mwb_mode"

    invoke-direct {v0, v1, v2}, Landroid/hardware/camera2/CaptureRequest$Key;-><init>(Ljava/lang/String;Ljava/lang/Class;)V

    sput-object v0, Lcom/android/camera/util/VendorTagUtil;->PARTIAL_MANUAL_WB_MODE:Landroid/hardware/camera2/CaptureRequest$Key;

    .line 68
    new-instance v0, Landroid/hardware/camera2/CaptureRequest$Key;

    const-string v1, "org.quic.camera2.streamconfigs.HDRVideoMode"

    invoke-direct {v0, v1, v3}, Landroid/hardware/camera2/CaptureRequest$Key;-><init>(Ljava/lang/String;Ljava/lang/Class;)V

    sput-object v0, Lcom/android/camera/util/VendorTagUtil;->HDRVideoMode:Landroid/hardware/camera2/CaptureRequest$Key;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 37
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static isCdsModeSupported(Landroid/hardware/camera2/CaptureRequest$Builder;)Z
    .locals 1

    .line 115
    sget-object v0, Lcom/android/camera/util/VendorTagUtil;->CdsModeKey:Landroid/hardware/camera2/CaptureRequest$Key;

    invoke-static {p0, v0}, Lcom/android/camera/util/VendorTagUtil;->isSupported(Landroid/hardware/camera2/CaptureRequest$Builder;Landroid/hardware/camera2/CaptureRequest$Key;)Z

    move-result p0

    return p0
.end method

.method public static isHDRVideoModeSupported(Landroid/hardware/camera2/CameraDevice;)Z
    .locals 1

    const/4 v0, 0x3

    .line 224
    :try_start_0
    invoke-virtual {p0, v0}, Landroid/hardware/camera2/CameraDevice;->createCaptureRequest(I)Landroid/hardware/camera2/CaptureRequest$Builder;

    move-result-object p0

    .line 225
    invoke-static {p0}, Lcom/android/camera/util/VendorTagUtil;->isHDRVideoModeSupported(Landroid/hardware/camera2/CaptureRequest$Builder;)Z

    move-result p0
    :try_end_0
    .catch Landroid/hardware/camera2/CameraAccessException; {:try_start_0 .. :try_end_0} :catch_0

    return p0

    :catch_0
    move-exception p0

    .line 227
    invoke-virtual {p0}, Landroid/hardware/camera2/CameraAccessException;->printStackTrace()V

    const/4 p0, 0x0

    return p0
.end method

.method public static isHDRVideoModeSupported(Landroid/hardware/camera2/CaptureRequest$Builder;)Z
    .locals 1

    .line 219
    sget-object v0, Lcom/android/camera/util/VendorTagUtil;->HDRVideoMode:Landroid/hardware/camera2/CaptureRequest$Key;

    invoke-static {p0, v0}, Lcom/android/camera/util/VendorTagUtil;->isSupported(Landroid/hardware/camera2/CaptureRequest$Builder;Landroid/hardware/camera2/CaptureRequest$Key;)Z

    move-result p0

    return p0
.end method

.method private static isIsoExpPrioritySelectPrioritySupported(Landroid/hardware/camera2/CaptureRequest$Builder;)Z
    .locals 1

    .line 155
    sget-object v0, Lcom/android/camera/util/VendorTagUtil;->SELECT_PRIORITY:Landroid/hardware/camera2/CaptureRequest$Key;

    invoke-static {p0, v0}, Lcom/android/camera/util/VendorTagUtil;->isSupported(Landroid/hardware/camera2/CaptureRequest$Builder;Landroid/hardware/camera2/CaptureRequest$Key;)Z

    move-result p0

    return p0
.end method

.method private static isIsoExpPrioritySupported(Landroid/hardware/camera2/CaptureRequest$Builder;)Z
    .locals 1

    .line 169
    sget-object v0, Lcom/android/camera/util/VendorTagUtil;->ISO_EXP:Landroid/hardware/camera2/CaptureRequest$Key;

    invoke-static {p0, v0}, Lcom/android/camera/util/VendorTagUtil;->isSupported(Landroid/hardware/camera2/CaptureRequest$Builder;Landroid/hardware/camera2/CaptureRequest$Key;)Z

    move-result p0

    return p0
.end method

.method private static isJpegCropEnableSupported(Landroid/hardware/camera2/CaptureRequest$Builder;)Z
    .locals 1

    .line 125
    sget-object v0, Lcom/android/camera/util/VendorTagUtil;->JpegCropEnableKey:Landroid/hardware/camera2/CaptureRequest$Key;

    invoke-static {p0, v0}, Lcom/android/camera/util/VendorTagUtil;->isSupported(Landroid/hardware/camera2/CaptureRequest$Builder;Landroid/hardware/camera2/CaptureRequest$Key;)Z

    move-result p0

    return p0
.end method

.method private static isJpegCropRectSupported(Landroid/hardware/camera2/CaptureRequest$Builder;)Z
    .locals 1

    .line 135
    sget-object v0, Lcom/android/camera/util/VendorTagUtil;->JpegCropRectKey:Landroid/hardware/camera2/CaptureRequest$Key;

    invoke-static {p0, v0}, Lcom/android/camera/util/VendorTagUtil;->isSupported(Landroid/hardware/camera2/CaptureRequest$Builder;Landroid/hardware/camera2/CaptureRequest$Key;)Z

    move-result p0

    return p0
.end method

.method private static isJpegRoiRectSupported(Landroid/hardware/camera2/CaptureRequest$Builder;)Z
    .locals 1

    .line 145
    sget-object v0, Lcom/android/camera/util/VendorTagUtil;->JpegRoiRectKey:Landroid/hardware/camera2/CaptureRequest$Key;

    invoke-static {p0, v0}, Lcom/android/camera/util/VendorTagUtil;->isSupported(Landroid/hardware/camera2/CaptureRequest$Builder;Landroid/hardware/camera2/CaptureRequest$Key;)Z

    move-result p0

    return p0
.end method

.method private static isMWBGainsSupported(Landroid/hardware/camera2/CaptureRequest$Builder;)Z
    .locals 1

    .line 185
    sget-object v0, Lcom/android/camera/util/VendorTagUtil;->MANUAL_WB_GAINS:Landroid/hardware/camera2/CaptureRequest$Key;

    invoke-static {p0, v0}, Lcom/android/camera/util/VendorTagUtil;->isSupported(Landroid/hardware/camera2/CaptureRequest$Builder;Landroid/hardware/camera2/CaptureRequest$Key;)Z

    move-result p0

    return p0
.end method

.method private static isPartialWBModeSupported(Landroid/hardware/camera2/CaptureRequest$Builder;)Z
    .locals 1

    .line 177
    sget-object v0, Lcom/android/camera/util/VendorTagUtil;->PARTIAL_MANUAL_WB_MODE:Landroid/hardware/camera2/CaptureRequest$Key;

    invoke-static {p0, v0}, Lcom/android/camera/util/VendorTagUtil;->isSupported(Landroid/hardware/camera2/CaptureRequest$Builder;Landroid/hardware/camera2/CaptureRequest$Key;)Z

    move-result p0

    return p0
.end method

.method public static isSupported(Landroid/hardware/camera2/CaptureRequest$Builder;Landroid/hardware/camera2/CaptureRequest$Key;)Z
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/hardware/camera2/CaptureRequest$Builder;",
            "Landroid/hardware/camera2/CaptureRequest$Key<",
            "*>;)Z"
        }
    .end annotation

    const-string v0, "vendor tag "

    const-string v1, "VendorTagUtil"

    .line 79
    :try_start_0
    invoke-virtual {p0, p1}, Landroid/hardware/camera2/CaptureRequest$Builder;->get(Landroid/hardware/camera2/CaptureRequest$Key;)Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    const/4 p0, 0x1

    goto :goto_0

    .line 82
    :catch_0
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Landroid/hardware/camera2/CaptureRequest$Key;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " is not supported"

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    :goto_0
    if-eqz p0, :cond_0

    .line 86
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Landroid/hardware/camera2/CaptureRequest$Key;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " is supported"

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    return p0
.end method

.method public static isSupported(Landroid/hardware/camera2/CaptureResult;Landroid/hardware/camera2/CaptureResult$Key;)Z
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/hardware/camera2/CaptureResult;",
            "Landroid/hardware/camera2/CaptureResult$Key<",
            "*>;)Z"
        }
    .end annotation

    const-string v0, "vendor tag "

    const-string v1, "VendorTagUtil"

    .line 93
    :try_start_0
    invoke-virtual {p0, p1}, Landroid/hardware/camera2/CaptureResult;->get(Landroid/hardware/camera2/CaptureResult$Key;)Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    const/4 p0, 0x1

    goto :goto_0

    .line 96
    :catch_0
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Landroid/hardware/camera2/CaptureResult$Key;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " is not supported"

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    :goto_0
    if-eqz p0, :cond_0

    .line 100
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Landroid/hardware/camera2/CaptureResult$Key;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " is supported"

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    return p0
.end method

.method private static isUseIsoValueSupported(Landroid/hardware/camera2/CaptureRequest$Builder;)Z
    .locals 1

    .line 173
    sget-object v0, Lcom/android/camera/util/VendorTagUtil;->USE_ISO_VALUE:Landroid/hardware/camera2/CaptureRequest$Key;

    invoke-static {p0, v0}, Lcom/android/camera/util/VendorTagUtil;->isSupported(Landroid/hardware/camera2/CaptureRequest$Builder;Landroid/hardware/camera2/CaptureRequest$Key;)Z

    move-result p0

    return p0
.end method

.method private static isWBTemperatureSupported(Landroid/hardware/camera2/CaptureRequest$Builder;)Z
    .locals 1

    .line 181
    sget-object v0, Lcom/android/camera/util/VendorTagUtil;->WB_COLOR_TEMPERATURE:Landroid/hardware/camera2/CaptureRequest$Key;

    invoke-static {p0, v0}, Lcom/android/camera/util/VendorTagUtil;->isSupported(Landroid/hardware/camera2/CaptureRequest$Builder;Landroid/hardware/camera2/CaptureRequest$Key;)Z

    move-result p0

    return p0
.end method

.method public static setCdsMode(Landroid/hardware/camera2/CaptureRequest$Builder;Ljava/lang/Integer;)V
    .locals 1

    .line 109
    invoke-static {p0}, Lcom/android/camera/util/VendorTagUtil;->isCdsModeSupported(Landroid/hardware/camera2/CaptureRequest$Builder;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 110
    sget-object v0, Lcom/android/camera/util/VendorTagUtil;->CdsModeKey:Landroid/hardware/camera2/CaptureRequest$Key;

    invoke-virtual {p0, v0, p1}, Landroid/hardware/camera2/CaptureRequest$Builder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    :cond_0
    return-void
.end method

.method public static setHDRVideoMode(Landroid/hardware/camera2/CaptureRequest$Builder;B)V
    .locals 1

    .line 213
    invoke-static {p0}, Lcom/android/camera/util/VendorTagUtil;->isHDRVideoModeSupported(Landroid/hardware/camera2/CaptureRequest$Builder;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 214
    sget-object v0, Lcom/android/camera/util/VendorTagUtil;->HDRVideoMode:Landroid/hardware/camera2/CaptureRequest$Key;

    invoke-static {p1}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object p1

    invoke-virtual {p0, v0, p1}, Landroid/hardware/camera2/CaptureRequest$Builder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    :cond_0
    return-void
.end method

.method public static setIsoExpPriority(Landroid/hardware/camera2/CaptureRequest$Builder;Ljava/lang/Long;)V
    .locals 1

    .line 159
    invoke-static {p0}, Lcom/android/camera/util/VendorTagUtil;->isIsoExpPrioritySupported(Landroid/hardware/camera2/CaptureRequest$Builder;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 160
    sget-object v0, Lcom/android/camera/util/VendorTagUtil;->ISO_EXP:Landroid/hardware/camera2/CaptureRequest$Key;

    invoke-virtual {p0, v0, p1}, Landroid/hardware/camera2/CaptureRequest$Builder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    :cond_0
    return-void
.end method

.method public static setIsoExpPrioritySelectPriority(Landroid/hardware/camera2/CaptureRequest$Builder;Ljava/lang/Integer;)V
    .locals 1

    .line 150
    invoke-static {p0}, Lcom/android/camera/util/VendorTagUtil;->isIsoExpPrioritySelectPrioritySupported(Landroid/hardware/camera2/CaptureRequest$Builder;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 151
    sget-object v0, Lcom/android/camera/util/VendorTagUtil;->SELECT_PRIORITY:Landroid/hardware/camera2/CaptureRequest$Key;

    invoke-virtual {p0, v0, p1}, Landroid/hardware/camera2/CaptureRequest$Builder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    :cond_0
    return-void
.end method

.method public static setJpegCropEnable(Landroid/hardware/camera2/CaptureRequest$Builder;Ljava/lang/Byte;)V
    .locals 1

    .line 119
    invoke-static {p0}, Lcom/android/camera/util/VendorTagUtil;->isJpegCropEnableSupported(Landroid/hardware/camera2/CaptureRequest$Builder;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 120
    sget-object v0, Lcom/android/camera/util/VendorTagUtil;->JpegCropEnableKey:Landroid/hardware/camera2/CaptureRequest$Key;

    invoke-virtual {p0, v0, p1}, Landroid/hardware/camera2/CaptureRequest$Builder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    :cond_0
    return-void
.end method

.method public static setJpegCropRect(Landroid/hardware/camera2/CaptureRequest$Builder;[I)V
    .locals 1

    .line 129
    invoke-static {p0}, Lcom/android/camera/util/VendorTagUtil;->isJpegCropRectSupported(Landroid/hardware/camera2/CaptureRequest$Builder;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 130
    sget-object v0, Lcom/android/camera/util/VendorTagUtil;->JpegCropRectKey:Landroid/hardware/camera2/CaptureRequest$Key;

    invoke-virtual {p0, v0, p1}, Landroid/hardware/camera2/CaptureRequest$Builder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    :cond_0
    return-void
.end method

.method public static setJpegRoiRect(Landroid/hardware/camera2/CaptureRequest$Builder;[I)V
    .locals 1

    .line 139
    invoke-static {p0}, Lcom/android/camera/util/VendorTagUtil;->isJpegRoiRectSupported(Landroid/hardware/camera2/CaptureRequest$Builder;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 140
    sget-object v0, Lcom/android/camera/util/VendorTagUtil;->JpegRoiRectKey:Landroid/hardware/camera2/CaptureRequest$Key;

    invoke-virtual {p0, v0, p1}, Landroid/hardware/camera2/CaptureRequest$Builder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    :cond_0
    return-void
.end method

.method public static setMWBDisableMode(Landroid/hardware/camera2/CaptureRequest$Builder;)V
    .locals 2

    .line 207
    invoke-static {p0}, Lcom/android/camera/util/VendorTagUtil;->isPartialWBModeSupported(Landroid/hardware/camera2/CaptureRequest$Builder;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 208
    sget-object v0, Lcom/android/camera/util/VendorTagUtil;->PARTIAL_MANUAL_WB_MODE:Landroid/hardware/camera2/CaptureRequest$Key;

    const/4 v1, 0x0

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Landroid/hardware/camera2/CaptureRequest$Builder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    :cond_0
    return-void
.end method

.method public static setMWBGainsValue(Landroid/hardware/camera2/CaptureRequest$Builder;[F)V
    .locals 2

    .line 198
    invoke-static {p0}, Lcom/android/camera/util/VendorTagUtil;->isPartialWBModeSupported(Landroid/hardware/camera2/CaptureRequest$Builder;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 199
    sget-object v0, Lcom/android/camera/util/VendorTagUtil;->PARTIAL_MANUAL_WB_MODE:Landroid/hardware/camera2/CaptureRequest$Key;

    const/4 v1, 0x2

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Landroid/hardware/camera2/CaptureRequest$Builder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    .line 200
    invoke-static {p0}, Lcom/android/camera/util/VendorTagUtil;->isMWBGainsSupported(Landroid/hardware/camera2/CaptureRequest$Builder;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 201
    sget-object v0, Lcom/android/camera/util/VendorTagUtil;->MANUAL_WB_GAINS:Landroid/hardware/camera2/CaptureRequest$Key;

    invoke-virtual {p0, v0, p1}, Landroid/hardware/camera2/CaptureRequest$Builder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    :cond_0
    return-void
.end method

.method public static setUseIsoValues(Landroid/hardware/camera2/CaptureRequest$Builder;I)V
    .locals 1

    .line 164
    invoke-static {p0}, Lcom/android/camera/util/VendorTagUtil;->isUseIsoValueSupported(Landroid/hardware/camera2/CaptureRequest$Builder;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 165
    sget-object v0, Lcom/android/camera/util/VendorTagUtil;->USE_ISO_VALUE:Landroid/hardware/camera2/CaptureRequest$Key;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p0, v0, p1}, Landroid/hardware/camera2/CaptureRequest$Builder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    :cond_0
    return-void
.end method

.method public static setWbColorTemperatureValue(Landroid/hardware/camera2/CaptureRequest$Builder;Ljava/lang/Integer;)V
    .locals 2

    .line 189
    invoke-static {p0}, Lcom/android/camera/util/VendorTagUtil;->isPartialWBModeSupported(Landroid/hardware/camera2/CaptureRequest$Builder;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 190
    sget-object v0, Lcom/android/camera/util/VendorTagUtil;->PARTIAL_MANUAL_WB_MODE:Landroid/hardware/camera2/CaptureRequest$Key;

    const/4 v1, 0x1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Landroid/hardware/camera2/CaptureRequest$Builder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    .line 191
    invoke-static {p0}, Lcom/android/camera/util/VendorTagUtil;->isWBTemperatureSupported(Landroid/hardware/camera2/CaptureRequest$Builder;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 192
    sget-object v0, Lcom/android/camera/util/VendorTagUtil;->WB_COLOR_TEMPERATURE:Landroid/hardware/camera2/CaptureRequest$Key;

    invoke-virtual {p0, v0, p1}, Landroid/hardware/camera2/CaptureRequest$Builder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    :cond_0
    return-void
.end method
