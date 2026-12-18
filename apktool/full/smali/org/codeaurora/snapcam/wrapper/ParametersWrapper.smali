.class public Lorg/codeaurora/snapcam/wrapper/ParametersWrapper;
.super Lorg/codeaurora/snapcam/wrapper/Wrapper;
.source "ParametersWrapper.java"


# static fields
.field public static final DENOISE_OFF:Ljava/lang/String;

.field public static final DENOISE_ON:Ljava/lang/String;

.field public static final FACE_DETECTION_OFF:Ljava/lang/String;

.field public static final FACE_DETECTION_ON:Ljava/lang/String;

.field public static final FOCUS_MODE_MANUAL_POSITION:Ljava/lang/String;

.field public static final ISO_AUTO:Ljava/lang/String;

.field private static final TAG:Ljava/lang/String; = "ParametersWrapper"

.field public static final TOUCH_AF_AEC_OFF:Ljava/lang/String;

.field public static final TOUCH_AF_AEC_ON:Ljava/lang/String;

.field public static final ZSL_OFF:Ljava/lang/String;

.field private static method_getAutoExposure:Ljava/lang/reflect/Method;

.field private static method_getContrast:Ljava/lang/reflect/Method;

.field private static method_getISOValue:Ljava/lang/reflect/Method;

.field private static method_getMaxContrast:Ljava/lang/reflect/Method;

.field private static method_getMaxSaturation:Ljava/lang/reflect/Method;

.field private static method_getMaxSharpness:Ljava/lang/reflect/Method;

.field private static method_getPowerMode:Ljava/lang/reflect/Method;

.field private static method_getSaturation:Ljava/lang/reflect/Method;

.field private static method_getSharpness:Ljava/lang/reflect/Method;

.field private static method_getSupportedAutoexposure:Ljava/lang/reflect/Method;

.field private static method_getSupportedDenoiseModes:Ljava/lang/reflect/Method;

.field private static method_getSupportedFaceDetectionModes:Ljava/lang/reflect/Method;

.field private static method_getSupportedHfrSizes:Ljava/lang/reflect/Method;

.field private static method_getSupportedHistogramModes:Ljava/lang/reflect/Method;

.field private static method_getSupportedIsoValues:Ljava/lang/reflect/Method;

.field private static method_getSupportedRedeyeReductionModes:Ljava/lang/reflect/Method;

.field private static method_getSupportedSelectableZoneAf:Ljava/lang/reflect/Method;

.field private static method_getSupportedTouchAfAec:Ljava/lang/reflect/Method;

.field private static method_getSupportedVideoHDRModes:Ljava/lang/reflect/Method;

.field private static method_getSupportedVideoHighFrameRateModes:Ljava/lang/reflect/Method;

.field private static method_getSupportedVideoRotationValues:Ljava/lang/reflect/Method;

.field private static method_getSupportedZSLModes:Ljava/lang/reflect/Method;

.field private static method_getTouchAfAec:Ljava/lang/reflect/Method;

.field private static method_getVideoHDRMode:Ljava/lang/reflect/Method;

.field private static method_getVideoHighFrameRate:Ljava/lang/reflect/Method;

.field private static method_isPowerModeSupported:Ljava/lang/reflect/Method;

.field private static method_setAutoExposure:Ljava/lang/reflect/Method;

.field private static method_setCameraMode:Ljava/lang/reflect/Method;

.field private static method_setContrast:Ljava/lang/reflect/Method;

.field private static method_setDenoise:Ljava/lang/reflect/Method;

.field private static method_setFaceDetectionMode:Ljava/lang/reflect/Method;

.field private static method_setISOValue:Ljava/lang/reflect/Method;

.field private static method_setPowerMode:Ljava/lang/reflect/Method;

.field private static method_setRedeyeReductionMode:Ljava/lang/reflect/Method;

.field private static method_setSaturation:Ljava/lang/reflect/Method;

.field private static method_setSelectableZoneAf:Ljava/lang/reflect/Method;

.field private static method_setSharpness:Ljava/lang/reflect/Method;

.field private static method_setTouchAfAec:Ljava/lang/reflect/Method;

.field private static method_setVideoHDRMode:Ljava/lang/reflect/Method;

.field private static method_setVideoHighFrameRate:Ljava/lang/reflect/Method;

.field private static method_setVideoRotation:Ljava/lang/reflect/Method;

.field private static method_setZSLMode:Ljava/lang/reflect/Method;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 42
    const-class v0, Landroid/hardware/Camera$Parameters;

    const-string v1, "FACE_DETECTION_ON"

    .line 43
    invoke-static {v0, v1}, Lorg/codeaurora/snapcam/wrapper/Wrapper;->getField(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    const-string v1, "off"

    .line 42
    invoke-static {v0, v1}, Lorg/codeaurora/snapcam/wrapper/Wrapper;->getFieldValue(Ljava/lang/reflect/Field;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lorg/codeaurora/snapcam/wrapper/ParametersWrapper;->FACE_DETECTION_ON:Ljava/lang/String;

    .line 44
    const-class v0, Landroid/hardware/Camera$Parameters;

    const-string v2, "FACE_DETECTION_OFF"

    .line 45
    invoke-static {v0, v2}, Lorg/codeaurora/snapcam/wrapper/Wrapper;->getField(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    .line 44
    invoke-static {v0, v1}, Lorg/codeaurora/snapcam/wrapper/Wrapper;->getFieldValue(Ljava/lang/reflect/Field;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lorg/codeaurora/snapcam/wrapper/ParametersWrapper;->FACE_DETECTION_OFF:Ljava/lang/String;

    .line 46
    const-class v0, Landroid/hardware/Camera$Parameters;

    const-string v2, "ZSL_OFF"

    .line 47
    invoke-static {v0, v2}, Lorg/codeaurora/snapcam/wrapper/Wrapper;->getField(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    .line 46
    invoke-static {v0, v1}, Lorg/codeaurora/snapcam/wrapper/Wrapper;->getFieldValue(Ljava/lang/reflect/Field;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lorg/codeaurora/snapcam/wrapper/ParametersWrapper;->ZSL_OFF:Ljava/lang/String;

    .line 48
    const-class v0, Landroid/hardware/Camera$Parameters;

    const-string v1, "TOUCH_AF_AEC_ON"

    .line 49
    invoke-static {v0, v1}, Lorg/codeaurora/snapcam/wrapper/Wrapper;->getField(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    const-string v1, "touch-off"

    .line 48
    invoke-static {v0, v1}, Lorg/codeaurora/snapcam/wrapper/Wrapper;->getFieldValue(Ljava/lang/reflect/Field;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lorg/codeaurora/snapcam/wrapper/ParametersWrapper;->TOUCH_AF_AEC_ON:Ljava/lang/String;

    .line 50
    const-class v0, Landroid/hardware/Camera$Parameters;

    const-string v2, "TOUCH_AF_AEC_OFF"

    .line 51
    invoke-static {v0, v2}, Lorg/codeaurora/snapcam/wrapper/Wrapper;->getField(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    .line 50
    invoke-static {v0, v1}, Lorg/codeaurora/snapcam/wrapper/Wrapper;->getFieldValue(Ljava/lang/reflect/Field;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lorg/codeaurora/snapcam/wrapper/ParametersWrapper;->TOUCH_AF_AEC_OFF:Ljava/lang/String;

    .line 52
    const-class v0, Landroid/hardware/Camera$Parameters;

    const-string v1, "DENOISE_OFF"

    .line 53
    invoke-static {v0, v1}, Lorg/codeaurora/snapcam/wrapper/Wrapper;->getField(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    const-string v1, "denoise-off"

    .line 52
    invoke-static {v0, v1}, Lorg/codeaurora/snapcam/wrapper/Wrapper;->getFieldValue(Ljava/lang/reflect/Field;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lorg/codeaurora/snapcam/wrapper/ParametersWrapper;->DENOISE_OFF:Ljava/lang/String;

    .line 54
    const-class v0, Landroid/hardware/Camera$Parameters;

    const-string v2, "DENOISE_ON"

    .line 55
    invoke-static {v0, v2}, Lorg/codeaurora/snapcam/wrapper/Wrapper;->getField(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    .line 54
    invoke-static {v0, v1}, Lorg/codeaurora/snapcam/wrapper/Wrapper;->getFieldValue(Ljava/lang/reflect/Field;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lorg/codeaurora/snapcam/wrapper/ParametersWrapper;->DENOISE_ON:Ljava/lang/String;

    .line 56
    const-class v0, Landroid/hardware/Camera$Parameters;

    const-string v1, "ISO_AUTO"

    .line 57
    invoke-static {v0, v1}, Lorg/codeaurora/snapcam/wrapper/Wrapper;->getField(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    const-string v1, "auto"

    .line 56
    invoke-static {v0, v1}, Lorg/codeaurora/snapcam/wrapper/Wrapper;->getFieldValue(Ljava/lang/reflect/Field;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lorg/codeaurora/snapcam/wrapper/ParametersWrapper;->ISO_AUTO:Ljava/lang/String;

    .line 58
    const-class v0, Landroid/hardware/Camera$Parameters;

    const-string v1, "FOCUS_MODE_MANUAL_POSITION"

    .line 59
    invoke-static {v0, v1}, Lorg/codeaurora/snapcam/wrapper/Wrapper;->getField(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    const-string v1, "manual"

    .line 58
    invoke-static {v0, v1}, Lorg/codeaurora/snapcam/wrapper/Wrapper;->getFieldValue(Ljava/lang/reflect/Field;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lorg/codeaurora/snapcam/wrapper/ParametersWrapper;->FOCUS_MODE_MANUAL_POSITION:Ljava/lang/String;

    const/4 v0, 0x0

    .line 61
    sput-object v0, Lorg/codeaurora/snapcam/wrapper/ParametersWrapper;->method_isPowerModeSupported:Ljava/lang/reflect/Method;

    .line 80
    sput-object v0, Lorg/codeaurora/snapcam/wrapper/ParametersWrapper;->method_setPowerMode:Ljava/lang/reflect/Method;

    .line 97
    sput-object v0, Lorg/codeaurora/snapcam/wrapper/ParametersWrapper;->method_getPowerMode:Ljava/lang/reflect/Method;

    .line 115
    sput-object v0, Lorg/codeaurora/snapcam/wrapper/ParametersWrapper;->method_setCameraMode:Ljava/lang/reflect/Method;

    .line 132
    sput-object v0, Lorg/codeaurora/snapcam/wrapper/ParametersWrapper;->method_getSupportedIsoValues:Ljava/lang/reflect/Method;

    .line 151
    sput-object v0, Lorg/codeaurora/snapcam/wrapper/ParametersWrapper;->method_getISOValue:Ljava/lang/reflect/Method;

    .line 169
    sput-object v0, Lorg/codeaurora/snapcam/wrapper/ParametersWrapper;->method_setISOValue:Ljava/lang/reflect/Method;

    .line 186
    sput-object v0, Lorg/codeaurora/snapcam/wrapper/ParametersWrapper;->method_getSupportedAutoexposure:Ljava/lang/reflect/Method;

    .line 205
    sput-object v0, Lorg/codeaurora/snapcam/wrapper/ParametersWrapper;->method_getAutoExposure:Ljava/lang/reflect/Method;

    .line 223
    sput-object v0, Lorg/codeaurora/snapcam/wrapper/ParametersWrapper;->method_setAutoExposure:Ljava/lang/reflect/Method;

    .line 240
    sput-object v0, Lorg/codeaurora/snapcam/wrapper/ParametersWrapper;->method_getSupportedTouchAfAec:Ljava/lang/reflect/Method;

    .line 259
    sput-object v0, Lorg/codeaurora/snapcam/wrapper/ParametersWrapper;->method_getTouchAfAec:Ljava/lang/reflect/Method;

    .line 277
    sput-object v0, Lorg/codeaurora/snapcam/wrapper/ParametersWrapper;->method_setTouchAfAec:Ljava/lang/reflect/Method;

    .line 294
    sput-object v0, Lorg/codeaurora/snapcam/wrapper/ParametersWrapper;->method_getSupportedSelectableZoneAf:Ljava/lang/reflect/Method;

    .line 313
    sput-object v0, Lorg/codeaurora/snapcam/wrapper/ParametersWrapper;->method_setSelectableZoneAf:Ljava/lang/reflect/Method;

    .line 330
    sput-object v0, Lorg/codeaurora/snapcam/wrapper/ParametersWrapper;->method_getSupportedRedeyeReductionModes:Ljava/lang/reflect/Method;

    .line 349
    sput-object v0, Lorg/codeaurora/snapcam/wrapper/ParametersWrapper;->method_setRedeyeReductionMode:Ljava/lang/reflect/Method;

    .line 366
    sput-object v0, Lorg/codeaurora/snapcam/wrapper/ParametersWrapper;->method_getSupportedDenoiseModes:Ljava/lang/reflect/Method;

    .line 385
    sput-object v0, Lorg/codeaurora/snapcam/wrapper/ParametersWrapper;->method_setDenoise:Ljava/lang/reflect/Method;

    .line 402
    sput-object v0, Lorg/codeaurora/snapcam/wrapper/ParametersWrapper;->method_getSupportedVideoHDRModes:Ljava/lang/reflect/Method;

    .line 421
    sput-object v0, Lorg/codeaurora/snapcam/wrapper/ParametersWrapper;->method_getVideoHDRMode:Ljava/lang/reflect/Method;

    .line 439
    sput-object v0, Lorg/codeaurora/snapcam/wrapper/ParametersWrapper;->method_setVideoHDRMode:Ljava/lang/reflect/Method;

    .line 456
    sput-object v0, Lorg/codeaurora/snapcam/wrapper/ParametersWrapper;->method_getSupportedHistogramModes:Ljava/lang/reflect/Method;

    .line 475
    sput-object v0, Lorg/codeaurora/snapcam/wrapper/ParametersWrapper;->method_getSupportedHfrSizes:Ljava/lang/reflect/Method;

    .line 494
    sput-object v0, Lorg/codeaurora/snapcam/wrapper/ParametersWrapper;->method_getSupportedVideoHighFrameRateModes:Ljava/lang/reflect/Method;

    .line 514
    sput-object v0, Lorg/codeaurora/snapcam/wrapper/ParametersWrapper;->method_getVideoHighFrameRate:Ljava/lang/reflect/Method;

    .line 533
    sput-object v0, Lorg/codeaurora/snapcam/wrapper/ParametersWrapper;->method_setVideoHighFrameRate:Ljava/lang/reflect/Method;

    .line 550
    sput-object v0, Lorg/codeaurora/snapcam/wrapper/ParametersWrapper;->method_getSupportedVideoRotationValues:Ljava/lang/reflect/Method;

    .line 569
    sput-object v0, Lorg/codeaurora/snapcam/wrapper/ParametersWrapper;->method_setVideoRotation:Ljava/lang/reflect/Method;

    .line 586
    sput-object v0, Lorg/codeaurora/snapcam/wrapper/ParametersWrapper;->method_setFaceDetectionMode:Ljava/lang/reflect/Method;

    .line 603
    sput-object v0, Lorg/codeaurora/snapcam/wrapper/ParametersWrapper;->method_getSupportedFaceDetectionModes:Ljava/lang/reflect/Method;

    .line 622
    sput-object v0, Lorg/codeaurora/snapcam/wrapper/ParametersWrapper;->method_getSupportedZSLModes:Ljava/lang/reflect/Method;

    .line 641
    sput-object v0, Lorg/codeaurora/snapcam/wrapper/ParametersWrapper;->method_setZSLMode:Ljava/lang/reflect/Method;

    .line 658
    sput-object v0, Lorg/codeaurora/snapcam/wrapper/ParametersWrapper;->method_getSharpness:Ljava/lang/reflect/Method;

    .line 676
    sput-object v0, Lorg/codeaurora/snapcam/wrapper/ParametersWrapper;->method_setSharpness:Ljava/lang/reflect/Method;

    .line 693
    sput-object v0, Lorg/codeaurora/snapcam/wrapper/ParametersWrapper;->method_getMaxSharpness:Ljava/lang/reflect/Method;

    .line 711
    sput-object v0, Lorg/codeaurora/snapcam/wrapper/ParametersWrapper;->method_getSaturation:Ljava/lang/reflect/Method;

    .line 729
    sput-object v0, Lorg/codeaurora/snapcam/wrapper/ParametersWrapper;->method_setSaturation:Ljava/lang/reflect/Method;

    .line 746
    sput-object v0, Lorg/codeaurora/snapcam/wrapper/ParametersWrapper;->method_getMaxSaturation:Ljava/lang/reflect/Method;

    .line 764
    sput-object v0, Lorg/codeaurora/snapcam/wrapper/ParametersWrapper;->method_getContrast:Ljava/lang/reflect/Method;

    .line 782
    sput-object v0, Lorg/codeaurora/snapcam/wrapper/ParametersWrapper;->method_setContrast:Ljava/lang/reflect/Method;

    .line 799
    sput-object v0, Lorg/codeaurora/snapcam/wrapper/ParametersWrapper;->method_getMaxContrast:Ljava/lang/reflect/Method;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 40
    invoke-direct {p0}, Lorg/codeaurora/snapcam/wrapper/Wrapper;-><init>()V

    return-void
.end method

.method public static getAutoExposure(Landroid/hardware/Camera$Parameters;)Ljava/lang/String;
    .locals 5

    .line 207
    sget-boolean v0, Lorg/codeaurora/snapcam/wrapper/Wrapper;->DEBUG:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 208
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Debug:"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-class v0, Landroid/hardware/Camera$Parameters;

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, " no getAutoExposure"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "ParametersWrapper"

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-object v1

    .line 213
    :cond_0
    :try_start_0
    sget-object v0, Lorg/codeaurora/snapcam/wrapper/ParametersWrapper;->method_getAutoExposure:Ljava/lang/reflect/Method;

    const/4 v2, 0x0

    if-nez v0, :cond_1

    .line 214
    const-class v0, Landroid/hardware/Camera$Parameters;

    const-string v3, "getAutoExposure"

    new-array v4, v2, [Ljava/lang/Class;

    invoke-virtual {v0, v3, v4}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    sput-object v0, Lorg/codeaurora/snapcam/wrapper/ParametersWrapper;->method_getAutoExposure:Ljava/lang/reflect/Method;

    .line 216
    :cond_1
    sget-object v0, Lorg/codeaurora/snapcam/wrapper/ParametersWrapper;->method_getAutoExposure:Ljava/lang/reflect/Method;

    new-array v2, v2, [Ljava/lang/Object;

    invoke-virtual {v0, p0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    move-object v1, p0

    goto :goto_0

    :catch_0
    move-exception p0

    .line 218
    invoke-virtual {p0}, Ljava/lang/Exception;->printStackTrace()V

    :goto_0
    return-object v1
.end method

.method public static getContrast(Landroid/hardware/Camera$Parameters;)I
    .locals 5

    .line 766
    sget-boolean v0, Lorg/codeaurora/snapcam/wrapper/Wrapper;->DEBUG:Z

    const/4 v1, -0x1

    if-eqz v0, :cond_0

    .line 767
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Debug:"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-class v0, Landroid/hardware/Camera$Parameters;

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, " no getContrast"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "ParametersWrapper"

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v1

    .line 772
    :cond_0
    :try_start_0
    sget-object v0, Lorg/codeaurora/snapcam/wrapper/ParametersWrapper;->method_getContrast:Ljava/lang/reflect/Method;

    const/4 v2, 0x0

    if-nez v0, :cond_1

    .line 773
    const-class v0, Landroid/hardware/Camera$Parameters;

    const-string v3, "getContrast"

    new-array v4, v2, [Ljava/lang/Class;

    invoke-virtual {v0, v3, v4}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    sput-object v0, Lorg/codeaurora/snapcam/wrapper/ParametersWrapper;->method_getContrast:Ljava/lang/reflect/Method;

    .line 775
    :cond_1
    sget-object v0, Lorg/codeaurora/snapcam/wrapper/ParametersWrapper;->method_getContrast:Ljava/lang/reflect/Method;

    new-array v2, v2, [Ljava/lang/Object;

    invoke-virtual {v0, p0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result v1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    .line 777
    invoke-virtual {p0}, Ljava/lang/Exception;->printStackTrace()V

    :goto_0
    return v1
.end method

.method public static getISOValue(Landroid/hardware/Camera$Parameters;)Ljava/lang/String;
    .locals 5

    .line 153
    sget-boolean v0, Lorg/codeaurora/snapcam/wrapper/Wrapper;->DEBUG:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 154
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Debug:"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-class v0, Landroid/hardware/Camera$Parameters;

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, " no getISOValue"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "ParametersWrapper"

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-object v1

    .line 159
    :cond_0
    :try_start_0
    sget-object v0, Lorg/codeaurora/snapcam/wrapper/ParametersWrapper;->method_getISOValue:Ljava/lang/reflect/Method;

    const/4 v2, 0x0

    if-nez v0, :cond_1

    .line 160
    const-class v0, Landroid/hardware/Camera$Parameters;

    const-string v3, "getISOValue"

    new-array v4, v2, [Ljava/lang/Class;

    invoke-virtual {v0, v3, v4}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    sput-object v0, Lorg/codeaurora/snapcam/wrapper/ParametersWrapper;->method_getISOValue:Ljava/lang/reflect/Method;

    .line 162
    :cond_1
    sget-object v0, Lorg/codeaurora/snapcam/wrapper/ParametersWrapper;->method_getISOValue:Ljava/lang/reflect/Method;

    new-array v2, v2, [Ljava/lang/Object;

    invoke-virtual {v0, p0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    move-object v1, p0

    goto :goto_0

    :catch_0
    move-exception p0

    .line 164
    invoke-virtual {p0}, Ljava/lang/Exception;->printStackTrace()V

    :goto_0
    return-object v1
.end method

.method public static getMaxContrast(Landroid/hardware/Camera$Parameters;)I
    .locals 5

    .line 801
    sget-boolean v0, Lorg/codeaurora/snapcam/wrapper/Wrapper;->DEBUG:Z

    const/4 v1, -0x1

    if-eqz v0, :cond_0

    .line 802
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Debug:"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-class v0, Landroid/hardware/Camera$Parameters;

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, " no getMaxContrast"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "ParametersWrapper"

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v1

    .line 807
    :cond_0
    :try_start_0
    sget-object v0, Lorg/codeaurora/snapcam/wrapper/ParametersWrapper;->method_getMaxContrast:Ljava/lang/reflect/Method;

    const/4 v2, 0x0

    if-nez v0, :cond_1

    .line 808
    const-class v0, Landroid/hardware/Camera$Parameters;

    const-string v3, "getMaxContrast"

    new-array v4, v2, [Ljava/lang/Class;

    invoke-virtual {v0, v3, v4}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    sput-object v0, Lorg/codeaurora/snapcam/wrapper/ParametersWrapper;->method_getMaxContrast:Ljava/lang/reflect/Method;

    .line 810
    :cond_1
    sget-object v0, Lorg/codeaurora/snapcam/wrapper/ParametersWrapper;->method_getMaxContrast:Ljava/lang/reflect/Method;

    new-array v2, v2, [Ljava/lang/Object;

    invoke-virtual {v0, p0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result v1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    .line 812
    invoke-virtual {p0}, Ljava/lang/Exception;->printStackTrace()V

    :goto_0
    return v1
.end method

.method public static getMaxSaturation(Landroid/hardware/Camera$Parameters;)I
    .locals 5

    .line 748
    sget-boolean v0, Lorg/codeaurora/snapcam/wrapper/Wrapper;->DEBUG:Z

    const/4 v1, -0x1

    if-eqz v0, :cond_0

    .line 749
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Debug:"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-class v0, Landroid/hardware/Camera$Parameters;

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, " no getMaxSaturation"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "ParametersWrapper"

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v1

    .line 754
    :cond_0
    :try_start_0
    sget-object v0, Lorg/codeaurora/snapcam/wrapper/ParametersWrapper;->method_getMaxSaturation:Ljava/lang/reflect/Method;

    const/4 v2, 0x0

    if-nez v0, :cond_1

    .line 755
    const-class v0, Landroid/hardware/Camera$Parameters;

    const-string v3, "getMaxSaturation"

    new-array v4, v2, [Ljava/lang/Class;

    invoke-virtual {v0, v3, v4}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    sput-object v0, Lorg/codeaurora/snapcam/wrapper/ParametersWrapper;->method_getMaxSaturation:Ljava/lang/reflect/Method;

    .line 757
    :cond_1
    sget-object v0, Lorg/codeaurora/snapcam/wrapper/ParametersWrapper;->method_getMaxSaturation:Ljava/lang/reflect/Method;

    new-array v2, v2, [Ljava/lang/Object;

    invoke-virtual {v0, p0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result v1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    .line 759
    invoke-virtual {p0}, Ljava/lang/Exception;->printStackTrace()V

    :goto_0
    return v1
.end method

.method public static getMaxSharpness(Landroid/hardware/Camera$Parameters;)I
    .locals 5

    .line 695
    sget-boolean v0, Lorg/codeaurora/snapcam/wrapper/Wrapper;->DEBUG:Z

    const/4 v1, -0x1

    if-eqz v0, :cond_0

    .line 696
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Debug:"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-class v0, Landroid/hardware/Camera$Parameters;

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, " no getMaxSharpness"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "ParametersWrapper"

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v1

    .line 701
    :cond_0
    :try_start_0
    sget-object v0, Lorg/codeaurora/snapcam/wrapper/ParametersWrapper;->method_getMaxSharpness:Ljava/lang/reflect/Method;

    const/4 v2, 0x0

    if-nez v0, :cond_1

    .line 702
    const-class v0, Landroid/hardware/Camera$Parameters;

    const-string v3, "getMaxSharpness"

    new-array v4, v2, [Ljava/lang/Class;

    invoke-virtual {v0, v3, v4}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    sput-object v0, Lorg/codeaurora/snapcam/wrapper/ParametersWrapper;->method_getMaxSharpness:Ljava/lang/reflect/Method;

    .line 704
    :cond_1
    sget-object v0, Lorg/codeaurora/snapcam/wrapper/ParametersWrapper;->method_getMaxSharpness:Ljava/lang/reflect/Method;

    new-array v2, v2, [Ljava/lang/Object;

    invoke-virtual {v0, p0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result v1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    .line 706
    invoke-virtual {p0}, Ljava/lang/Exception;->printStackTrace()V

    :goto_0
    return v1
.end method

.method public static getPowerMode(Landroid/hardware/Camera$Parameters;)Ljava/lang/String;
    .locals 5

    .line 99
    sget-boolean v0, Lorg/codeaurora/snapcam/wrapper/Wrapper;->DEBUG:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 100
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Debug:"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-class v0, Landroid/hardware/Camera$Parameters;

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, " no getPowerMode"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "ParametersWrapper"

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-object v1

    .line 105
    :cond_0
    :try_start_0
    sget-object v0, Lorg/codeaurora/snapcam/wrapper/ParametersWrapper;->method_getPowerMode:Ljava/lang/reflect/Method;

    const/4 v2, 0x0

    if-nez v0, :cond_1

    .line 106
    const-class v0, Landroid/hardware/Camera$Parameters;

    const-string v3, "getPowerMode"

    new-array v4, v2, [Ljava/lang/Class;

    invoke-virtual {v0, v3, v4}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    sput-object v0, Lorg/codeaurora/snapcam/wrapper/ParametersWrapper;->method_getPowerMode:Ljava/lang/reflect/Method;

    .line 108
    :cond_1
    sget-object v0, Lorg/codeaurora/snapcam/wrapper/ParametersWrapper;->method_getPowerMode:Ljava/lang/reflect/Method;

    new-array v2, v2, [Ljava/lang/Object;

    invoke-virtual {v0, p0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    move-object v1, p0

    goto :goto_0

    :catch_0
    move-exception p0

    .line 110
    invoke-virtual {p0}, Ljava/lang/Exception;->printStackTrace()V

    :goto_0
    return-object v1
.end method

.method public static getSaturation(Landroid/hardware/Camera$Parameters;)I
    .locals 5

    .line 713
    sget-boolean v0, Lorg/codeaurora/snapcam/wrapper/Wrapper;->DEBUG:Z

    const/4 v1, -0x1

    if-eqz v0, :cond_0

    .line 714
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Debug:"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-class v0, Landroid/hardware/Camera$Parameters;

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, " no getSaturation"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "ParametersWrapper"

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v1

    .line 719
    :cond_0
    :try_start_0
    sget-object v0, Lorg/codeaurora/snapcam/wrapper/ParametersWrapper;->method_getSaturation:Ljava/lang/reflect/Method;

    const/4 v2, 0x0

    if-nez v0, :cond_1

    .line 720
    const-class v0, Landroid/hardware/Camera$Parameters;

    const-string v3, "getSaturation"

    new-array v4, v2, [Ljava/lang/Class;

    invoke-virtual {v0, v3, v4}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    sput-object v0, Lorg/codeaurora/snapcam/wrapper/ParametersWrapper;->method_getSaturation:Ljava/lang/reflect/Method;

    .line 722
    :cond_1
    sget-object v0, Lorg/codeaurora/snapcam/wrapper/ParametersWrapper;->method_getSaturation:Ljava/lang/reflect/Method;

    new-array v2, v2, [Ljava/lang/Object;

    invoke-virtual {v0, p0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result v1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    .line 724
    invoke-virtual {p0}, Ljava/lang/Exception;->printStackTrace()V

    :goto_0
    return v1
.end method

.method public static getSharpness(Landroid/hardware/Camera$Parameters;)I
    .locals 5

    .line 660
    sget-boolean v0, Lorg/codeaurora/snapcam/wrapper/Wrapper;->DEBUG:Z

    const/4 v1, -0x1

    if-eqz v0, :cond_0

    .line 661
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Debug:"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-class v0, Landroid/hardware/Camera$Parameters;

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, " no getSharpness"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "ParametersWrapper"

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v1

    .line 666
    :cond_0
    :try_start_0
    sget-object v0, Lorg/codeaurora/snapcam/wrapper/ParametersWrapper;->method_getSharpness:Ljava/lang/reflect/Method;

    const/4 v2, 0x0

    if-nez v0, :cond_1

    .line 667
    const-class v0, Landroid/hardware/Camera$Parameters;

    const-string v3, "getSharpness"

    new-array v4, v2, [Ljava/lang/Class;

    invoke-virtual {v0, v3, v4}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    sput-object v0, Lorg/codeaurora/snapcam/wrapper/ParametersWrapper;->method_getSharpness:Ljava/lang/reflect/Method;

    .line 669
    :cond_1
    sget-object v0, Lorg/codeaurora/snapcam/wrapper/ParametersWrapper;->method_getSharpness:Ljava/lang/reflect/Method;

    new-array v2, v2, [Ljava/lang/Object;

    invoke-virtual {v0, p0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result v1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    .line 671
    invoke-virtual {p0}, Ljava/lang/Exception;->printStackTrace()V

    :goto_0
    return v1
.end method

.method public static getSupportedAutoexposure(Landroid/hardware/Camera$Parameters;)Ljava/util/List;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/hardware/Camera$Parameters;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 188
    sget-boolean v0, Lorg/codeaurora/snapcam/wrapper/Wrapper;->DEBUG:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 189
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Debug:"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-class v0, Landroid/hardware/Camera$Parameters;

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, " no getSupportedAutoexposure"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "ParametersWrapper"

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-object v1

    .line 194
    :cond_0
    :try_start_0
    sget-object v0, Lorg/codeaurora/snapcam/wrapper/ParametersWrapper;->method_getSupportedAutoexposure:Ljava/lang/reflect/Method;

    const/4 v2, 0x0

    if-nez v0, :cond_1

    .line 195
    const-class v0, Landroid/hardware/Camera$Parameters;

    const-string v3, "getSupportedAutoexposure"

    new-array v4, v2, [Ljava/lang/Class;

    .line 196
    invoke-virtual {v0, v3, v4}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    sput-object v0, Lorg/codeaurora/snapcam/wrapper/ParametersWrapper;->method_getSupportedAutoexposure:Ljava/lang/reflect/Method;

    .line 198
    :cond_1
    sget-object v0, Lorg/codeaurora/snapcam/wrapper/ParametersWrapper;->method_getSupportedAutoexposure:Ljava/lang/reflect/Method;

    new-array v2, v2, [Ljava/lang/Object;

    invoke-virtual {v0, p0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/List;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    move-object v1, p0

    goto :goto_0

    :catch_0
    move-exception p0

    .line 200
    invoke-virtual {p0}, Ljava/lang/Exception;->printStackTrace()V

    :goto_0
    return-object v1
.end method

.method public static getSupportedDenoiseModes(Landroid/hardware/Camera$Parameters;)Ljava/util/List;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/hardware/Camera$Parameters;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 368
    sget-boolean v0, Lorg/codeaurora/snapcam/wrapper/Wrapper;->DEBUG:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 369
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Debug:"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-class v0, Landroid/hardware/Camera$Parameters;

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, " no getSupportedDenoiseModes"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "ParametersWrapper"

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-object v1

    .line 374
    :cond_0
    :try_start_0
    sget-object v0, Lorg/codeaurora/snapcam/wrapper/ParametersWrapper;->method_getSupportedDenoiseModes:Ljava/lang/reflect/Method;

    const/4 v2, 0x0

    if-nez v0, :cond_1

    .line 375
    const-class v0, Landroid/hardware/Camera$Parameters;

    const-string v3, "getSupportedDenoiseModes"

    new-array v4, v2, [Ljava/lang/Class;

    .line 376
    invoke-virtual {v0, v3, v4}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    sput-object v0, Lorg/codeaurora/snapcam/wrapper/ParametersWrapper;->method_getSupportedDenoiseModes:Ljava/lang/reflect/Method;

    .line 378
    :cond_1
    sget-object v0, Lorg/codeaurora/snapcam/wrapper/ParametersWrapper;->method_getSupportedDenoiseModes:Ljava/lang/reflect/Method;

    new-array v2, v2, [Ljava/lang/Object;

    invoke-virtual {v0, p0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/List;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    move-object v1, p0

    goto :goto_0

    :catch_0
    move-exception p0

    .line 380
    invoke-virtual {p0}, Ljava/lang/Exception;->printStackTrace()V

    :goto_0
    return-object v1
.end method

.method public static getSupportedFaceDetectionModes(Landroid/hardware/Camera$Parameters;)Ljava/util/List;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/hardware/Camera$Parameters;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 605
    sget-boolean v0, Lorg/codeaurora/snapcam/wrapper/Wrapper;->DEBUG:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 606
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Debug:"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-class v0, Landroid/hardware/Camera$Parameters;

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, " no getSupportedFaceDetectionModes"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "ParametersWrapper"

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-object v1

    .line 611
    :cond_0
    :try_start_0
    sget-object v0, Lorg/codeaurora/snapcam/wrapper/ParametersWrapper;->method_getSupportedFaceDetectionModes:Ljava/lang/reflect/Method;

    const/4 v2, 0x0

    if-nez v0, :cond_1

    .line 612
    const-class v0, Landroid/hardware/Camera$Parameters;

    const-string v3, "getSupportedFaceDetectionModes"

    new-array v4, v2, [Ljava/lang/Class;

    .line 613
    invoke-virtual {v0, v3, v4}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    sput-object v0, Lorg/codeaurora/snapcam/wrapper/ParametersWrapper;->method_getSupportedFaceDetectionModes:Ljava/lang/reflect/Method;

    .line 615
    :cond_1
    sget-object v0, Lorg/codeaurora/snapcam/wrapper/ParametersWrapper;->method_getSupportedFaceDetectionModes:Ljava/lang/reflect/Method;

    new-array v2, v2, [Ljava/lang/Object;

    invoke-virtual {v0, p0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/List;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    move-object v1, p0

    goto :goto_0

    :catch_0
    move-exception p0

    .line 617
    invoke-virtual {p0}, Ljava/lang/Exception;->printStackTrace()V

    :goto_0
    return-object v1
.end method

.method public static getSupportedHfrSizes(Landroid/hardware/Camera$Parameters;)Ljava/util/List;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/hardware/Camera$Parameters;",
            ")",
            "Ljava/util/List<",
            "Landroid/hardware/Camera$Size;",
            ">;"
        }
    .end annotation

    .line 477
    sget-boolean v0, Lorg/codeaurora/snapcam/wrapper/Wrapper;->DEBUG:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 478
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Debug:"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-class v0, Landroid/hardware/Camera$Parameters;

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, " no getSupportedHfrSizes"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "ParametersWrapper"

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-object v1

    .line 483
    :cond_0
    :try_start_0
    sget-object v0, Lorg/codeaurora/snapcam/wrapper/ParametersWrapper;->method_getSupportedHfrSizes:Ljava/lang/reflect/Method;

    const/4 v2, 0x0

    if-nez v0, :cond_1

    .line 484
    const-class v0, Landroid/hardware/Camera$Parameters;

    const-string v3, "getSupportedHfrSizes"

    new-array v4, v2, [Ljava/lang/Class;

    .line 485
    invoke-virtual {v0, v3, v4}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    sput-object v0, Lorg/codeaurora/snapcam/wrapper/ParametersWrapper;->method_getSupportedHfrSizes:Ljava/lang/reflect/Method;

    .line 487
    :cond_1
    sget-object v0, Lorg/codeaurora/snapcam/wrapper/ParametersWrapper;->method_getSupportedHfrSizes:Ljava/lang/reflect/Method;

    new-array v2, v2, [Ljava/lang/Object;

    invoke-virtual {v0, p0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/List;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    move-object v1, p0

    goto :goto_0

    :catch_0
    move-exception p0

    .line 489
    invoke-virtual {p0}, Ljava/lang/Exception;->printStackTrace()V

    :goto_0
    return-object v1
.end method

.method public static getSupportedHistogramModes(Landroid/hardware/Camera$Parameters;)Ljava/util/List;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/hardware/Camera$Parameters;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 458
    sget-boolean v0, Lorg/codeaurora/snapcam/wrapper/Wrapper;->DEBUG:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 459
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Debug:"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-class v0, Landroid/hardware/Camera$Parameters;

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, " no getSupportedHistogramModes"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "ParametersWrapper"

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-object v1

    .line 464
    :cond_0
    :try_start_0
    sget-object v0, Lorg/codeaurora/snapcam/wrapper/ParametersWrapper;->method_getSupportedHistogramModes:Ljava/lang/reflect/Method;

    const/4 v2, 0x0

    if-nez v0, :cond_1

    .line 465
    const-class v0, Landroid/hardware/Camera$Parameters;

    const-string v3, "getSupportedHistogramModes"

    new-array v4, v2, [Ljava/lang/Class;

    .line 466
    invoke-virtual {v0, v3, v4}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    sput-object v0, Lorg/codeaurora/snapcam/wrapper/ParametersWrapper;->method_getSupportedHistogramModes:Ljava/lang/reflect/Method;

    .line 468
    :cond_1
    sget-object v0, Lorg/codeaurora/snapcam/wrapper/ParametersWrapper;->method_getSupportedHistogramModes:Ljava/lang/reflect/Method;

    new-array v2, v2, [Ljava/lang/Object;

    invoke-virtual {v0, p0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/List;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    move-object v1, p0

    goto :goto_0

    :catch_0
    move-exception p0

    .line 470
    invoke-virtual {p0}, Ljava/lang/Exception;->printStackTrace()V

    :goto_0
    return-object v1
.end method

.method public static getSupportedIsoValues(Landroid/hardware/Camera$Parameters;)Ljava/util/List;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/hardware/Camera$Parameters;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 134
    sget-boolean v0, Lorg/codeaurora/snapcam/wrapper/Wrapper;->DEBUG:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 135
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Debug:"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-class v0, Landroid/hardware/Camera$Parameters;

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, " no getSupportedIsoValues"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "ParametersWrapper"

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-object v1

    .line 140
    :cond_0
    :try_start_0
    sget-object v0, Lorg/codeaurora/snapcam/wrapper/ParametersWrapper;->method_getSupportedIsoValues:Ljava/lang/reflect/Method;

    const/4 v2, 0x0

    if-nez v0, :cond_1

    .line 141
    const-class v0, Landroid/hardware/Camera$Parameters;

    const-string v3, "getSupportedIsoValues"

    new-array v4, v2, [Ljava/lang/Class;

    .line 142
    invoke-virtual {v0, v3, v4}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    sput-object v0, Lorg/codeaurora/snapcam/wrapper/ParametersWrapper;->method_getSupportedIsoValues:Ljava/lang/reflect/Method;

    .line 144
    :cond_1
    sget-object v0, Lorg/codeaurora/snapcam/wrapper/ParametersWrapper;->method_getSupportedIsoValues:Ljava/lang/reflect/Method;

    new-array v2, v2, [Ljava/lang/Object;

    invoke-virtual {v0, p0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/List;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    move-object v1, p0

    goto :goto_0

    :catch_0
    move-exception p0

    .line 146
    invoke-virtual {p0}, Ljava/lang/Exception;->printStackTrace()V

    :goto_0
    return-object v1
.end method

.method public static getSupportedRedeyeReductionModes(Landroid/hardware/Camera$Parameters;)Ljava/util/List;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/hardware/Camera$Parameters;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 332
    sget-boolean v0, Lorg/codeaurora/snapcam/wrapper/Wrapper;->DEBUG:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 333
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Debug:"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-class v0, Landroid/hardware/Camera$Parameters;

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, " no getSupportedRedeyeReductionModes"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "ParametersWrapper"

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-object v1

    .line 338
    :cond_0
    :try_start_0
    sget-object v0, Lorg/codeaurora/snapcam/wrapper/ParametersWrapper;->method_getSupportedRedeyeReductionModes:Ljava/lang/reflect/Method;

    const/4 v2, 0x0

    if-nez v0, :cond_1

    .line 339
    const-class v0, Landroid/hardware/Camera$Parameters;

    const-string v3, "getSupportedRedeyeReductionModes"

    new-array v4, v2, [Ljava/lang/Class;

    .line 340
    invoke-virtual {v0, v3, v4}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    sput-object v0, Lorg/codeaurora/snapcam/wrapper/ParametersWrapper;->method_getSupportedRedeyeReductionModes:Ljava/lang/reflect/Method;

    .line 342
    :cond_1
    sget-object v0, Lorg/codeaurora/snapcam/wrapper/ParametersWrapper;->method_getSupportedRedeyeReductionModes:Ljava/lang/reflect/Method;

    new-array v2, v2, [Ljava/lang/Object;

    invoke-virtual {v0, p0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/List;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    move-object v1, p0

    goto :goto_0

    :catch_0
    move-exception p0

    .line 344
    invoke-virtual {p0}, Ljava/lang/Exception;->printStackTrace()V

    :goto_0
    return-object v1
.end method

.method public static getSupportedSelectableZoneAf(Landroid/hardware/Camera$Parameters;)Ljava/util/List;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/hardware/Camera$Parameters;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 296
    sget-boolean v0, Lorg/codeaurora/snapcam/wrapper/Wrapper;->DEBUG:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 297
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Debug:"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-class v0, Landroid/hardware/Camera$Parameters;

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, " no getSupportedSelectableZoneAf"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "ParametersWrapper"

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-object v1

    .line 302
    :cond_0
    :try_start_0
    sget-object v0, Lorg/codeaurora/snapcam/wrapper/ParametersWrapper;->method_getSupportedSelectableZoneAf:Ljava/lang/reflect/Method;

    const/4 v2, 0x0

    if-nez v0, :cond_1

    .line 303
    const-class v0, Landroid/hardware/Camera$Parameters;

    const-string v3, "getSupportedSelectableZoneAf"

    new-array v4, v2, [Ljava/lang/Class;

    .line 304
    invoke-virtual {v0, v3, v4}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    sput-object v0, Lorg/codeaurora/snapcam/wrapper/ParametersWrapper;->method_getSupportedSelectableZoneAf:Ljava/lang/reflect/Method;

    .line 306
    :cond_1
    sget-object v0, Lorg/codeaurora/snapcam/wrapper/ParametersWrapper;->method_getSupportedSelectableZoneAf:Ljava/lang/reflect/Method;

    new-array v2, v2, [Ljava/lang/Object;

    invoke-virtual {v0, p0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/List;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    move-object v1, p0

    goto :goto_0

    :catch_0
    move-exception p0

    .line 308
    invoke-virtual {p0}, Ljava/lang/Exception;->printStackTrace()V

    :goto_0
    return-object v1
.end method

.method public static getSupportedTouchAfAec(Landroid/hardware/Camera$Parameters;)Ljava/util/List;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/hardware/Camera$Parameters;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 242
    sget-boolean v0, Lorg/codeaurora/snapcam/wrapper/Wrapper;->DEBUG:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 243
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Debug:"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-class v0, Landroid/hardware/Camera$Parameters;

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, " no getSupportedTouchAfAec"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "ParametersWrapper"

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-object v1

    .line 248
    :cond_0
    :try_start_0
    sget-object v0, Lorg/codeaurora/snapcam/wrapper/ParametersWrapper;->method_getSupportedTouchAfAec:Ljava/lang/reflect/Method;

    const/4 v2, 0x0

    if-nez v0, :cond_1

    .line 249
    const-class v0, Landroid/hardware/Camera$Parameters;

    const-string v3, "getSupportedTouchAfAec"

    new-array v4, v2, [Ljava/lang/Class;

    .line 250
    invoke-virtual {v0, v3, v4}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    sput-object v0, Lorg/codeaurora/snapcam/wrapper/ParametersWrapper;->method_getSupportedTouchAfAec:Ljava/lang/reflect/Method;

    .line 252
    :cond_1
    sget-object v0, Lorg/codeaurora/snapcam/wrapper/ParametersWrapper;->method_getSupportedTouchAfAec:Ljava/lang/reflect/Method;

    new-array v2, v2, [Ljava/lang/Object;

    invoke-virtual {v0, p0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/List;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    move-object v1, p0

    goto :goto_0

    :catch_0
    move-exception p0

    .line 254
    invoke-virtual {p0}, Ljava/lang/Exception;->printStackTrace()V

    :goto_0
    return-object v1
.end method

.method public static getSupportedVideoHDRModes(Landroid/hardware/Camera$Parameters;)Ljava/util/List;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/hardware/Camera$Parameters;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 404
    sget-boolean v0, Lorg/codeaurora/snapcam/wrapper/Wrapper;->DEBUG:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 405
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Debug:"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-class v0, Landroid/hardware/Camera$Parameters;

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, " no getSupportedVideoHDRModes"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "ParametersWrapper"

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-object v1

    .line 410
    :cond_0
    :try_start_0
    sget-object v0, Lorg/codeaurora/snapcam/wrapper/ParametersWrapper;->method_getSupportedVideoHDRModes:Ljava/lang/reflect/Method;

    const/4 v2, 0x0

    if-nez v0, :cond_1

    .line 411
    const-class v0, Landroid/hardware/Camera$Parameters;

    const-string v3, "getSupportedVideoHDRModes"

    new-array v4, v2, [Ljava/lang/Class;

    .line 412
    invoke-virtual {v0, v3, v4}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    sput-object v0, Lorg/codeaurora/snapcam/wrapper/ParametersWrapper;->method_getSupportedVideoHDRModes:Ljava/lang/reflect/Method;

    .line 414
    :cond_1
    sget-object v0, Lorg/codeaurora/snapcam/wrapper/ParametersWrapper;->method_getSupportedVideoHDRModes:Ljava/lang/reflect/Method;

    new-array v2, v2, [Ljava/lang/Object;

    invoke-virtual {v0, p0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/List;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    move-object v1, p0

    goto :goto_0

    :catch_0
    move-exception p0

    .line 416
    invoke-virtual {p0}, Ljava/lang/Exception;->printStackTrace()V

    :goto_0
    return-object v1
.end method

.method public static getSupportedVideoHighFrameRateModes(Landroid/hardware/Camera$Parameters;)Ljava/util/List;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/hardware/Camera$Parameters;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 496
    sget-boolean v0, Lorg/codeaurora/snapcam/wrapper/Wrapper;->DEBUG:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 497
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Debug:"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-class v0, Landroid/hardware/Camera$Parameters;

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, " no getSupportedVideoHighFrameRateModes"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "ParametersWrapper"

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-object v1

    .line 502
    :cond_0
    :try_start_0
    sget-object v0, Lorg/codeaurora/snapcam/wrapper/ParametersWrapper;->method_getSupportedVideoHighFrameRateModes:Ljava/lang/reflect/Method;

    const/4 v2, 0x0

    if-nez v0, :cond_1

    .line 503
    const-class v0, Landroid/hardware/Camera$Parameters;

    const-string v3, "getSupportedVideoHighFrameRateModes"

    new-array v4, v2, [Ljava/lang/Class;

    .line 504
    invoke-virtual {v0, v3, v4}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    sput-object v0, Lorg/codeaurora/snapcam/wrapper/ParametersWrapper;->method_getSupportedVideoHighFrameRateModes:Ljava/lang/reflect/Method;

    .line 506
    :cond_1
    sget-object v0, Lorg/codeaurora/snapcam/wrapper/ParametersWrapper;->method_getSupportedVideoHighFrameRateModes:Ljava/lang/reflect/Method;

    new-array v2, v2, [Ljava/lang/Object;

    .line 507
    invoke-virtual {v0, p0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/List;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    move-object v1, p0

    goto :goto_0

    :catch_0
    move-exception p0

    .line 509
    invoke-virtual {p0}, Ljava/lang/Exception;->printStackTrace()V

    :goto_0
    return-object v1
.end method

.method public static getSupportedVideoRotationValues(Landroid/hardware/Camera$Parameters;)Ljava/util/List;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/hardware/Camera$Parameters;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 552
    sget-boolean v0, Lorg/codeaurora/snapcam/wrapper/Wrapper;->DEBUG:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 553
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Debug:"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-class v0, Landroid/hardware/Camera$Parameters;

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, " no getSupportedVideoRotationValues"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "ParametersWrapper"

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-object v1

    .line 558
    :cond_0
    :try_start_0
    sget-object v0, Lorg/codeaurora/snapcam/wrapper/ParametersWrapper;->method_getSupportedVideoRotationValues:Ljava/lang/reflect/Method;

    const/4 v2, 0x0

    if-nez v0, :cond_1

    .line 559
    const-class v0, Landroid/hardware/Camera$Parameters;

    const-string v3, "getSupportedVideoRotationValues"

    new-array v4, v2, [Ljava/lang/Class;

    .line 560
    invoke-virtual {v0, v3, v4}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    sput-object v0, Lorg/codeaurora/snapcam/wrapper/ParametersWrapper;->method_getSupportedVideoRotationValues:Ljava/lang/reflect/Method;

    .line 562
    :cond_1
    sget-object v0, Lorg/codeaurora/snapcam/wrapper/ParametersWrapper;->method_getSupportedVideoRotationValues:Ljava/lang/reflect/Method;

    new-array v2, v2, [Ljava/lang/Object;

    invoke-virtual {v0, p0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/List;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    move-object v1, p0

    goto :goto_0

    :catch_0
    move-exception p0

    .line 564
    invoke-virtual {p0}, Ljava/lang/Exception;->printStackTrace()V

    :goto_0
    return-object v1
.end method

.method public static getSupportedZSLModes(Landroid/hardware/Camera$Parameters;)Ljava/util/List;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/hardware/Camera$Parameters;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 624
    sget-boolean v0, Lorg/codeaurora/snapcam/wrapper/Wrapper;->DEBUG:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 625
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Debug:"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-class v0, Landroid/hardware/Camera$Parameters;

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, " no getSupportedZSLModes"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "ParametersWrapper"

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-object v1

    .line 630
    :cond_0
    :try_start_0
    sget-object v0, Lorg/codeaurora/snapcam/wrapper/ParametersWrapper;->method_getSupportedZSLModes:Ljava/lang/reflect/Method;

    const/4 v2, 0x0

    if-nez v0, :cond_1

    .line 631
    const-class v0, Landroid/hardware/Camera$Parameters;

    const-string v3, "getSupportedZSLModes"

    new-array v4, v2, [Ljava/lang/Class;

    .line 632
    invoke-virtual {v0, v3, v4}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    sput-object v0, Lorg/codeaurora/snapcam/wrapper/ParametersWrapper;->method_getSupportedZSLModes:Ljava/lang/reflect/Method;

    .line 634
    :cond_1
    sget-object v0, Lorg/codeaurora/snapcam/wrapper/ParametersWrapper;->method_getSupportedZSLModes:Ljava/lang/reflect/Method;

    new-array v2, v2, [Ljava/lang/Object;

    invoke-virtual {v0, p0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/List;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    move-object v1, p0

    goto :goto_0

    :catch_0
    move-exception p0

    .line 636
    invoke-virtual {p0}, Ljava/lang/Exception;->printStackTrace()V

    :goto_0
    return-object v1
.end method

.method public static getTouchAfAec(Landroid/hardware/Camera$Parameters;)Ljava/lang/String;
    .locals 5

    .line 261
    sget-boolean v0, Lorg/codeaurora/snapcam/wrapper/Wrapper;->DEBUG:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 262
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Debug:"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-class v0, Landroid/hardware/Camera$Parameters;

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, " no getTouchAfAec"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "ParametersWrapper"

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-object v1

    .line 267
    :cond_0
    :try_start_0
    sget-object v0, Lorg/codeaurora/snapcam/wrapper/ParametersWrapper;->method_getTouchAfAec:Ljava/lang/reflect/Method;

    const/4 v2, 0x0

    if-nez v0, :cond_1

    .line 268
    const-class v0, Landroid/hardware/Camera$Parameters;

    const-string v3, "getTouchAfAec"

    new-array v4, v2, [Ljava/lang/Class;

    invoke-virtual {v0, v3, v4}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    sput-object v0, Lorg/codeaurora/snapcam/wrapper/ParametersWrapper;->method_getTouchAfAec:Ljava/lang/reflect/Method;

    .line 270
    :cond_1
    sget-object v0, Lorg/codeaurora/snapcam/wrapper/ParametersWrapper;->method_getTouchAfAec:Ljava/lang/reflect/Method;

    new-array v2, v2, [Ljava/lang/Object;

    invoke-virtual {v0, p0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    move-object v1, p0

    goto :goto_0

    :catch_0
    move-exception p0

    .line 272
    invoke-virtual {p0}, Ljava/lang/Exception;->printStackTrace()V

    :goto_0
    return-object v1
.end method

.method public static getVideoHDRMode(Landroid/hardware/Camera$Parameters;)Ljava/lang/String;
    .locals 5

    .line 423
    sget-boolean v0, Lorg/codeaurora/snapcam/wrapper/Wrapper;->DEBUG:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 424
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Debug:"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-class v0, Landroid/hardware/Camera$Parameters;

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, " no getVideoHDRMode"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "ParametersWrapper"

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-object v1

    .line 429
    :cond_0
    :try_start_0
    sget-object v0, Lorg/codeaurora/snapcam/wrapper/ParametersWrapper;->method_getVideoHDRMode:Ljava/lang/reflect/Method;

    const/4 v2, 0x0

    if-nez v0, :cond_1

    .line 430
    const-class v0, Landroid/hardware/Camera$Parameters;

    const-string v3, "getVideoHDRMode"

    new-array v4, v2, [Ljava/lang/Class;

    invoke-virtual {v0, v3, v4}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    sput-object v0, Lorg/codeaurora/snapcam/wrapper/ParametersWrapper;->method_getVideoHDRMode:Ljava/lang/reflect/Method;

    .line 432
    :cond_1
    sget-object v0, Lorg/codeaurora/snapcam/wrapper/ParametersWrapper;->method_getVideoHDRMode:Ljava/lang/reflect/Method;

    new-array v2, v2, [Ljava/lang/Object;

    invoke-virtual {v0, p0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    move-object v1, p0

    goto :goto_0

    :catch_0
    move-exception p0

    .line 434
    invoke-virtual {p0}, Ljava/lang/Exception;->printStackTrace()V

    :goto_0
    return-object v1
.end method

.method public static getVideoHighFrameRate(Landroid/hardware/Camera$Parameters;)Ljava/lang/String;
    .locals 5

    .line 516
    sget-boolean v0, Lorg/codeaurora/snapcam/wrapper/Wrapper;->DEBUG:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 517
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Debug:"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-class v0, Landroid/hardware/Camera$Parameters;

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, " no getVideoHighFrameRate"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "ParametersWrapper"

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-object v1

    .line 522
    :cond_0
    :try_start_0
    sget-object v0, Lorg/codeaurora/snapcam/wrapper/ParametersWrapper;->method_getVideoHighFrameRate:Ljava/lang/reflect/Method;

    const/4 v2, 0x0

    if-nez v0, :cond_1

    .line 523
    const-class v0, Landroid/hardware/Camera$Parameters;

    const-string v3, "getVideoHighFrameRate"

    new-array v4, v2, [Ljava/lang/Class;

    .line 524
    invoke-virtual {v0, v3, v4}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    sput-object v0, Lorg/codeaurora/snapcam/wrapper/ParametersWrapper;->method_getVideoHighFrameRate:Ljava/lang/reflect/Method;

    .line 526
    :cond_1
    sget-object v0, Lorg/codeaurora/snapcam/wrapper/ParametersWrapper;->method_getVideoHighFrameRate:Ljava/lang/reflect/Method;

    new-array v2, v2, [Ljava/lang/Object;

    invoke-virtual {v0, p0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    move-object v1, p0

    goto :goto_0

    :catch_0
    move-exception p0

    .line 528
    invoke-virtual {p0}, Ljava/lang/Exception;->printStackTrace()V

    :goto_0
    return-object v1
.end method

.method public static isPowerModeSupported(Landroid/hardware/Camera$Parameters;)Z
    .locals 4

    .line 63
    sget-boolean v0, Lorg/codeaurora/snapcam/wrapper/Wrapper;->DEBUG:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 64
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Debug:"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-class v0, Landroid/hardware/Camera$Parameters;

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, " no isPowerModeSupported"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "ParametersWrapper"

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v1

    .line 69
    :cond_0
    :try_start_0
    sget-object v0, Lorg/codeaurora/snapcam/wrapper/ParametersWrapper;->method_isPowerModeSupported:Ljava/lang/reflect/Method;

    if-nez v0, :cond_1

    .line 70
    const-class v0, Landroid/hardware/Camera$Parameters;

    const-string v2, "isPowerModeSupported"

    new-array v3, v1, [Ljava/lang/Class;

    .line 71
    invoke-virtual {v0, v2, v3}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    sput-object v0, Lorg/codeaurora/snapcam/wrapper/ParametersWrapper;->method_isPowerModeSupported:Ljava/lang/reflect/Method;

    .line 73
    :cond_1
    sget-object v0, Lorg/codeaurora/snapcam/wrapper/ParametersWrapper;->method_isPowerModeSupported:Ljava/lang/reflect/Method;

    new-array v2, v1, [Ljava/lang/Object;

    invoke-virtual {v0, p0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    .line 75
    invoke-virtual {p0}, Ljava/lang/Exception;->printStackTrace()V

    :goto_0
    return v1
.end method

.method public static setAutoExposure(Landroid/hardware/Camera$Parameters;Ljava/lang/String;)V
    .locals 5

    .line 225
    sget-boolean v0, Lorg/codeaurora/snapcam/wrapper/Wrapper;->DEBUG:Z

    if-eqz v0, :cond_0

    .line 226
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string p1, "Debug:"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-class p1, Landroid/hardware/Camera$Parameters;

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p1, " no setAutoExposure"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "ParametersWrapper"

    invoke-static {p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 230
    :cond_0
    :try_start_0
    sget-object v0, Lorg/codeaurora/snapcam/wrapper/ParametersWrapper;->method_setAutoExposure:Ljava/lang/reflect/Method;

    if-nez v0, :cond_1

    .line 231
    const-class v0, Landroid/hardware/Camera$Parameters;

    const-string v1, "setAutoExposure"

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Class;

    const-class v3, Ljava/lang/String;

    const/4 v4, 0x0

    aput-object v3, v2, v4

    invoke-virtual {v0, v1, v2}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    sput-object v0, Lorg/codeaurora/snapcam/wrapper/ParametersWrapper;->method_setAutoExposure:Ljava/lang/reflect/Method;

    .line 234
    :cond_1
    sget-object v0, Lorg/codeaurora/snapcam/wrapper/ParametersWrapper;->method_setAutoExposure:Ljava/lang/reflect/Method;

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {v0, p0, p1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    .line 236
    invoke-virtual {p0}, Ljava/lang/Exception;->printStackTrace()V

    :goto_0
    return-void
.end method

.method public static setCameraMode(Landroid/hardware/Camera$Parameters;I)V
    .locals 6

    .line 117
    sget-boolean v0, Lorg/codeaurora/snapcam/wrapper/Wrapper;->DEBUG:Z

    if-eqz v0, :cond_0

    .line 118
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string p1, "Debug:"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-class p1, Landroid/hardware/Camera$Parameters;

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p1, " no setCameraMode"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "ParametersWrapper"

    invoke-static {p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 122
    :cond_0
    :try_start_0
    sget-object v0, Lorg/codeaurora/snapcam/wrapper/ParametersWrapper;->method_setCameraMode:Ljava/lang/reflect/Method;

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-nez v0, :cond_1

    .line 123
    const-class v0, Landroid/hardware/Camera$Parameters;

    const-string v3, "setCameraMode"

    new-array v4, v2, [Ljava/lang/Class;

    sget-object v5, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v5, v4, v1

    invoke-virtual {v0, v3, v4}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    sput-object v0, Lorg/codeaurora/snapcam/wrapper/ParametersWrapper;->method_setCameraMode:Ljava/lang/reflect/Method;

    .line 126
    :cond_1
    sget-object v0, Lorg/codeaurora/snapcam/wrapper/ParametersWrapper;->method_setCameraMode:Ljava/lang/reflect/Method;

    new-array v2, v2, [Ljava/lang/Object;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    aput-object p1, v2, v1

    invoke-virtual {v0, p0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    .line 128
    invoke-virtual {p0}, Ljava/lang/Exception;->printStackTrace()V

    :goto_0
    return-void
.end method

.method public static setContrast(Landroid/hardware/Camera$Parameters;I)V
    .locals 6

    .line 784
    sget-boolean v0, Lorg/codeaurora/snapcam/wrapper/Wrapper;->DEBUG:Z

    if-eqz v0, :cond_0

    .line 785
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string p1, "Debug:"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-class p1, Landroid/hardware/Camera$Parameters;

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p1, " no setContrast"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "ParametersWrapper"

    invoke-static {p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 789
    :cond_0
    :try_start_0
    sget-object v0, Lorg/codeaurora/snapcam/wrapper/ParametersWrapper;->method_setContrast:Ljava/lang/reflect/Method;

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-nez v0, :cond_1

    .line 790
    const-class v0, Landroid/hardware/Camera$Parameters;

    const-string v3, "setContrast"

    new-array v4, v2, [Ljava/lang/Class;

    sget-object v5, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v5, v4, v1

    .line 791
    invoke-virtual {v0, v3, v4}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    sput-object v0, Lorg/codeaurora/snapcam/wrapper/ParametersWrapper;->method_setContrast:Ljava/lang/reflect/Method;

    .line 793
    :cond_1
    sget-object v0, Lorg/codeaurora/snapcam/wrapper/ParametersWrapper;->method_setContrast:Ljava/lang/reflect/Method;

    new-array v2, v2, [Ljava/lang/Object;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    aput-object p1, v2, v1

    invoke-virtual {v0, p0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    .line 795
    invoke-virtual {p0}, Ljava/lang/Exception;->printStackTrace()V

    :goto_0
    return-void
.end method

.method public static setDenoise(Landroid/hardware/Camera$Parameters;Ljava/lang/String;)V
    .locals 5

    .line 387
    sget-boolean v0, Lorg/codeaurora/snapcam/wrapper/Wrapper;->DEBUG:Z

    if-eqz v0, :cond_0

    .line 388
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string p1, "Debug:"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-class p1, Landroid/hardware/Camera$Parameters;

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p1, " no setDenoise"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "ParametersWrapper"

    invoke-static {p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 392
    :cond_0
    :try_start_0
    sget-object v0, Lorg/codeaurora/snapcam/wrapper/ParametersWrapper;->method_setDenoise:Ljava/lang/reflect/Method;

    if-nez v0, :cond_1

    .line 393
    const-class v0, Landroid/hardware/Camera$Parameters;

    const-string v1, "setDenoise"

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Class;

    const-class v3, Ljava/lang/String;

    const/4 v4, 0x0

    aput-object v3, v2, v4

    invoke-virtual {v0, v1, v2}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    sput-object v0, Lorg/codeaurora/snapcam/wrapper/ParametersWrapper;->method_setDenoise:Ljava/lang/reflect/Method;

    .line 396
    :cond_1
    sget-object v0, Lorg/codeaurora/snapcam/wrapper/ParametersWrapper;->method_setDenoise:Ljava/lang/reflect/Method;

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {v0, p0, p1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    .line 398
    invoke-virtual {p0}, Ljava/lang/Exception;->printStackTrace()V

    :goto_0
    return-void
.end method

.method public static setFaceDetectionMode(Landroid/hardware/Camera$Parameters;Ljava/lang/String;)V
    .locals 5

    .line 588
    sget-boolean v0, Lorg/codeaurora/snapcam/wrapper/Wrapper;->DEBUG:Z

    if-eqz v0, :cond_0

    .line 589
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string p1, "Debug:"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-class p1, Landroid/hardware/Camera$Parameters;

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p1, " no setFaceDetectionMode"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "ParametersWrapper"

    invoke-static {p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 593
    :cond_0
    :try_start_0
    sget-object v0, Lorg/codeaurora/snapcam/wrapper/ParametersWrapper;->method_setFaceDetectionMode:Ljava/lang/reflect/Method;

    if-nez v0, :cond_1

    .line 594
    const-class v0, Landroid/hardware/Camera$Parameters;

    const-string v1, "setFaceDetectionMode"

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Class;

    const-class v3, Ljava/lang/String;

    const/4 v4, 0x0

    aput-object v3, v2, v4

    invoke-virtual {v0, v1, v2}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    sput-object v0, Lorg/codeaurora/snapcam/wrapper/ParametersWrapper;->method_setFaceDetectionMode:Ljava/lang/reflect/Method;

    .line 597
    :cond_1
    sget-object v0, Lorg/codeaurora/snapcam/wrapper/ParametersWrapper;->method_setFaceDetectionMode:Ljava/lang/reflect/Method;

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {v0, p0, p1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    .line 599
    invoke-virtual {p0}, Ljava/lang/Exception;->printStackTrace()V

    :goto_0
    return-void
.end method

.method public static setISOValue(Landroid/hardware/Camera$Parameters;Ljava/lang/String;)V
    .locals 5

    .line 171
    sget-boolean v0, Lorg/codeaurora/snapcam/wrapper/Wrapper;->DEBUG:Z

    if-eqz v0, :cond_0

    .line 172
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string p1, "Debug:"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-class p1, Landroid/hardware/Camera$Parameters;

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p1, " no setISOValue"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "ParametersWrapper"

    invoke-static {p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 176
    :cond_0
    :try_start_0
    sget-object v0, Lorg/codeaurora/snapcam/wrapper/ParametersWrapper;->method_setISOValue:Ljava/lang/reflect/Method;

    if-nez v0, :cond_1

    .line 177
    const-class v0, Landroid/hardware/Camera$Parameters;

    const-string v1, "setISOValue"

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Class;

    const-class v3, Ljava/lang/String;

    const/4 v4, 0x0

    aput-object v3, v2, v4

    invoke-virtual {v0, v1, v2}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    sput-object v0, Lorg/codeaurora/snapcam/wrapper/ParametersWrapper;->method_setISOValue:Ljava/lang/reflect/Method;

    .line 180
    :cond_1
    sget-object v0, Lorg/codeaurora/snapcam/wrapper/ParametersWrapper;->method_setISOValue:Ljava/lang/reflect/Method;

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {v0, p0, p1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    .line 182
    invoke-virtual {p0}, Ljava/lang/Exception;->printStackTrace()V

    :goto_0
    return-void
.end method

.method public static setPowerMode(Landroid/hardware/Camera$Parameters;Ljava/lang/String;)V
    .locals 5

    .line 82
    sget-boolean v0, Lorg/codeaurora/snapcam/wrapper/Wrapper;->DEBUG:Z

    if-eqz v0, :cond_0

    .line 83
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string p1, "Debug:"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-class p1, Landroid/hardware/Camera$Parameters;

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p1, " no setPowerMode"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "ParametersWrapper"

    invoke-static {p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 87
    :cond_0
    :try_start_0
    sget-object v0, Lorg/codeaurora/snapcam/wrapper/ParametersWrapper;->method_setPowerMode:Ljava/lang/reflect/Method;

    if-nez v0, :cond_1

    .line 88
    const-class v0, Landroid/hardware/Camera$Parameters;

    const-string v1, "setPowerMode"

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Class;

    const-class v3, Ljava/lang/String;

    const/4 v4, 0x0

    aput-object v3, v2, v4

    .line 89
    invoke-virtual {v0, v1, v2}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    sput-object v0, Lorg/codeaurora/snapcam/wrapper/ParametersWrapper;->method_setPowerMode:Ljava/lang/reflect/Method;

    .line 91
    :cond_1
    sget-object v0, Lorg/codeaurora/snapcam/wrapper/ParametersWrapper;->method_setPowerMode:Ljava/lang/reflect/Method;

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {v0, p0, p1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    .line 93
    invoke-virtual {p0}, Ljava/lang/Exception;->printStackTrace()V

    :goto_0
    return-void
.end method

.method public static setRedeyeReductionMode(Landroid/hardware/Camera$Parameters;Ljava/lang/String;)V
    .locals 5

    .line 351
    sget-boolean v0, Lorg/codeaurora/snapcam/wrapper/Wrapper;->DEBUG:Z

    if-eqz v0, :cond_0

    .line 352
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string p1, "Debug:"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-class p1, Landroid/hardware/Camera$Parameters;

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p1, " no setRedeyeReductionMode"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "ParametersWrapper"

    invoke-static {p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 356
    :cond_0
    :try_start_0
    sget-object v0, Lorg/codeaurora/snapcam/wrapper/ParametersWrapper;->method_setRedeyeReductionMode:Ljava/lang/reflect/Method;

    if-nez v0, :cond_1

    .line 357
    const-class v0, Landroid/hardware/Camera$Parameters;

    const-string v1, "setRedeyeReductionMode"

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Class;

    const-class v3, Ljava/lang/String;

    const/4 v4, 0x0

    aput-object v3, v2, v4

    invoke-virtual {v0, v1, v2}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    sput-object v0, Lorg/codeaurora/snapcam/wrapper/ParametersWrapper;->method_setRedeyeReductionMode:Ljava/lang/reflect/Method;

    .line 360
    :cond_1
    sget-object v0, Lorg/codeaurora/snapcam/wrapper/ParametersWrapper;->method_setRedeyeReductionMode:Ljava/lang/reflect/Method;

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {v0, p0, p1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    .line 362
    invoke-virtual {p0}, Ljava/lang/Exception;->printStackTrace()V

    :goto_0
    return-void
.end method

.method public static setSaturation(Landroid/hardware/Camera$Parameters;I)V
    .locals 6

    .line 731
    sget-boolean v0, Lorg/codeaurora/snapcam/wrapper/Wrapper;->DEBUG:Z

    if-eqz v0, :cond_0

    .line 732
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string p1, "Debug:"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-class p1, Landroid/hardware/Camera$Parameters;

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p1, " no setSaturation"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "ParametersWrapper"

    invoke-static {p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 736
    :cond_0
    :try_start_0
    sget-object v0, Lorg/codeaurora/snapcam/wrapper/ParametersWrapper;->method_setSaturation:Ljava/lang/reflect/Method;

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-nez v0, :cond_1

    .line 737
    const-class v0, Landroid/hardware/Camera$Parameters;

    const-string v3, "setSaturation"

    new-array v4, v2, [Ljava/lang/Class;

    sget-object v5, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v5, v4, v1

    .line 738
    invoke-virtual {v0, v3, v4}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    sput-object v0, Lorg/codeaurora/snapcam/wrapper/ParametersWrapper;->method_setSaturation:Ljava/lang/reflect/Method;

    .line 740
    :cond_1
    sget-object v0, Lorg/codeaurora/snapcam/wrapper/ParametersWrapper;->method_setSaturation:Ljava/lang/reflect/Method;

    new-array v2, v2, [Ljava/lang/Object;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    aput-object p1, v2, v1

    invoke-virtual {v0, p0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    .line 742
    invoke-virtual {p0}, Ljava/lang/Exception;->printStackTrace()V

    :goto_0
    return-void
.end method

.method public static setSelectableZoneAf(Landroid/hardware/Camera$Parameters;Ljava/lang/String;)V
    .locals 5

    .line 315
    sget-boolean v0, Lorg/codeaurora/snapcam/wrapper/Wrapper;->DEBUG:Z

    if-eqz v0, :cond_0

    .line 316
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string p1, "Debug:"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-class p1, Landroid/hardware/Camera$Parameters;

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p1, " no setSelectableZoneAf"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "ParametersWrapper"

    invoke-static {p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 320
    :cond_0
    :try_start_0
    sget-object v0, Lorg/codeaurora/snapcam/wrapper/ParametersWrapper;->method_setSelectableZoneAf:Ljava/lang/reflect/Method;

    if-nez v0, :cond_1

    .line 321
    const-class v0, Landroid/hardware/Camera$Parameters;

    const-string v1, "setSelectableZoneAf"

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Class;

    const-class v3, Ljava/lang/String;

    const/4 v4, 0x0

    aput-object v3, v2, v4

    .line 322
    invoke-virtual {v0, v1, v2}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    sput-object v0, Lorg/codeaurora/snapcam/wrapper/ParametersWrapper;->method_setSelectableZoneAf:Ljava/lang/reflect/Method;

    .line 324
    :cond_1
    sget-object v0, Lorg/codeaurora/snapcam/wrapper/ParametersWrapper;->method_setSelectableZoneAf:Ljava/lang/reflect/Method;

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {v0, p0, p1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    .line 326
    invoke-virtual {p0}, Ljava/lang/Exception;->printStackTrace()V

    :goto_0
    return-void
.end method

.method public static setSharpness(Landroid/hardware/Camera$Parameters;I)V
    .locals 6

    .line 678
    sget-boolean v0, Lorg/codeaurora/snapcam/wrapper/Wrapper;->DEBUG:Z

    if-eqz v0, :cond_0

    .line 679
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string p1, "Debug:"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-class p1, Landroid/hardware/Camera$Parameters;

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p1, " no setSharpness"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "ParametersWrapper"

    invoke-static {p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 683
    :cond_0
    :try_start_0
    sget-object v0, Lorg/codeaurora/snapcam/wrapper/ParametersWrapper;->method_setSharpness:Ljava/lang/reflect/Method;

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-nez v0, :cond_1

    .line 684
    const-class v0, Landroid/hardware/Camera$Parameters;

    const-string v3, "setSharpness"

    new-array v4, v2, [Ljava/lang/Class;

    sget-object v5, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v5, v4, v1

    .line 685
    invoke-virtual {v0, v3, v4}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    sput-object v0, Lorg/codeaurora/snapcam/wrapper/ParametersWrapper;->method_setSharpness:Ljava/lang/reflect/Method;

    .line 687
    :cond_1
    sget-object v0, Lorg/codeaurora/snapcam/wrapper/ParametersWrapper;->method_setSharpness:Ljava/lang/reflect/Method;

    new-array v2, v2, [Ljava/lang/Object;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    aput-object p1, v2, v1

    invoke-virtual {v0, p0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    .line 689
    invoke-virtual {p0}, Ljava/lang/Exception;->printStackTrace()V

    :goto_0
    return-void
.end method

.method public static setTouchAfAec(Landroid/hardware/Camera$Parameters;Ljava/lang/String;)V
    .locals 5

    .line 279
    sget-boolean v0, Lorg/codeaurora/snapcam/wrapper/Wrapper;->DEBUG:Z

    if-eqz v0, :cond_0

    .line 280
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string p1, "Debug:"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-class p1, Landroid/hardware/Camera$Parameters;

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p1, " no setTouchAfAec"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "ParametersWrapper"

    invoke-static {p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 284
    :cond_0
    :try_start_0
    sget-object v0, Lorg/codeaurora/snapcam/wrapper/ParametersWrapper;->method_setTouchAfAec:Ljava/lang/reflect/Method;

    if-nez v0, :cond_1

    .line 285
    const-class v0, Landroid/hardware/Camera$Parameters;

    const-string v1, "setTouchAfAec"

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Class;

    const-class v3, Ljava/lang/String;

    const/4 v4, 0x0

    aput-object v3, v2, v4

    invoke-virtual {v0, v1, v2}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    sput-object v0, Lorg/codeaurora/snapcam/wrapper/ParametersWrapper;->method_setTouchAfAec:Ljava/lang/reflect/Method;

    .line 288
    :cond_1
    sget-object v0, Lorg/codeaurora/snapcam/wrapper/ParametersWrapper;->method_setTouchAfAec:Ljava/lang/reflect/Method;

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {v0, p0, p1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    .line 290
    invoke-virtual {p0}, Ljava/lang/Exception;->printStackTrace()V

    :goto_0
    return-void
.end method

.method public static setVideoHDRMode(Landroid/hardware/Camera$Parameters;Ljava/lang/String;)V
    .locals 5

    .line 441
    sget-boolean v0, Lorg/codeaurora/snapcam/wrapper/Wrapper;->DEBUG:Z

    if-eqz v0, :cond_0

    .line 442
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string p1, "Debug:"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-class p1, Landroid/hardware/Camera$Parameters;

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p1, " no setVideoHDRMode"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "ParametersWrapper"

    invoke-static {p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 446
    :cond_0
    :try_start_0
    sget-object v0, Lorg/codeaurora/snapcam/wrapper/ParametersWrapper;->method_setVideoHDRMode:Ljava/lang/reflect/Method;

    if-nez v0, :cond_1

    .line 447
    const-class v0, Landroid/hardware/Camera$Parameters;

    const-string v1, "setVideoHDRMode"

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Class;

    const-class v3, Ljava/lang/String;

    const/4 v4, 0x0

    aput-object v3, v2, v4

    invoke-virtual {v0, v1, v2}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    sput-object v0, Lorg/codeaurora/snapcam/wrapper/ParametersWrapper;->method_setVideoHDRMode:Ljava/lang/reflect/Method;

    .line 450
    :cond_1
    sget-object v0, Lorg/codeaurora/snapcam/wrapper/ParametersWrapper;->method_setVideoHDRMode:Ljava/lang/reflect/Method;

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {v0, p0, p1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    .line 452
    invoke-virtual {p0}, Ljava/lang/Exception;->printStackTrace()V

    :goto_0
    return-void
.end method

.method public static setVideoHighFrameRate(Landroid/hardware/Camera$Parameters;Ljava/lang/String;)V
    .locals 5

    .line 535
    sget-boolean v0, Lorg/codeaurora/snapcam/wrapper/Wrapper;->DEBUG:Z

    if-eqz v0, :cond_0

    .line 536
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string p1, "Debug:"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-class p1, Landroid/hardware/Camera$Parameters;

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p1, " no setVideoHighFrameRate"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "ParametersWrapper"

    invoke-static {p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 540
    :cond_0
    :try_start_0
    sget-object v0, Lorg/codeaurora/snapcam/wrapper/ParametersWrapper;->method_setVideoHighFrameRate:Ljava/lang/reflect/Method;

    if-nez v0, :cond_1

    .line 541
    const-class v0, Landroid/hardware/Camera$Parameters;

    const-string v1, "setVideoHighFrameRate"

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Class;

    const-class v3, Ljava/lang/String;

    const/4 v4, 0x0

    aput-object v3, v2, v4

    invoke-virtual {v0, v1, v2}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    sput-object v0, Lorg/codeaurora/snapcam/wrapper/ParametersWrapper;->method_setVideoHighFrameRate:Ljava/lang/reflect/Method;

    .line 544
    :cond_1
    sget-object v0, Lorg/codeaurora/snapcam/wrapper/ParametersWrapper;->method_setVideoHighFrameRate:Ljava/lang/reflect/Method;

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {v0, p0, p1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    .line 546
    invoke-virtual {p0}, Ljava/lang/Exception;->printStackTrace()V

    :goto_0
    return-void
.end method

.method public static setVideoRotation(Landroid/hardware/Camera$Parameters;Ljava/lang/String;)V
    .locals 5

    .line 571
    sget-boolean v0, Lorg/codeaurora/snapcam/wrapper/Wrapper;->DEBUG:Z

    if-eqz v0, :cond_0

    .line 572
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string p1, "Debug:"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-class p1, Landroid/hardware/Camera$Parameters;

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p1, " no setVideoRotation"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "ParametersWrapper"

    invoke-static {p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 576
    :cond_0
    :try_start_0
    sget-object v0, Lorg/codeaurora/snapcam/wrapper/ParametersWrapper;->method_setVideoRotation:Ljava/lang/reflect/Method;

    if-nez v0, :cond_1

    .line 577
    const-class v0, Landroid/hardware/Camera$Parameters;

    const-string v1, "setVideoRotation"

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Class;

    const-class v3, Ljava/lang/String;

    const/4 v4, 0x0

    aput-object v3, v2, v4

    invoke-virtual {v0, v1, v2}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    sput-object v0, Lorg/codeaurora/snapcam/wrapper/ParametersWrapper;->method_setVideoRotation:Ljava/lang/reflect/Method;

    .line 580
    :cond_1
    sget-object v0, Lorg/codeaurora/snapcam/wrapper/ParametersWrapper;->method_setVideoRotation:Ljava/lang/reflect/Method;

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {v0, p0, p1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    .line 582
    invoke-virtual {p0}, Ljava/lang/Exception;->printStackTrace()V

    :goto_0
    return-void
.end method

.method public static setZSLMode(Landroid/hardware/Camera$Parameters;Ljava/lang/String;)V
    .locals 5

    .line 643
    sget-boolean v0, Lorg/codeaurora/snapcam/wrapper/Wrapper;->DEBUG:Z

    if-eqz v0, :cond_0

    .line 644
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string p1, "Debug:"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-class p1, Landroid/hardware/Camera$Parameters;

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p1, " no setZSLMode"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "ParametersWrapper"

    invoke-static {p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 648
    :cond_0
    :try_start_0
    sget-object v0, Lorg/codeaurora/snapcam/wrapper/ParametersWrapper;->method_setZSLMode:Ljava/lang/reflect/Method;

    if-nez v0, :cond_1

    .line 649
    const-class v0, Landroid/hardware/Camera$Parameters;

    const-string v1, "setZSLMode"

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Class;

    const-class v3, Ljava/lang/String;

    const/4 v4, 0x0

    aput-object v3, v2, v4

    invoke-virtual {v0, v1, v2}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    sput-object v0, Lorg/codeaurora/snapcam/wrapper/ParametersWrapper;->method_setZSLMode:Ljava/lang/reflect/Method;

    .line 652
    :cond_1
    sget-object v0, Lorg/codeaurora/snapcam/wrapper/ParametersWrapper;->method_setZSLMode:Ljava/lang/reflect/Method;

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {v0, p0, p1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    .line 654
    invoke-virtual {p0}, Ljava/lang/Exception;->printStackTrace()V

    :goto_0
    return-void
.end method
