.class public Lorg/codeaurora/snapcam/wrapper/ExtendedFaceWrapper;
.super Lorg/codeaurora/snapcam/wrapper/Wrapper;
.source "ExtendedFaceWrapper.java"


# static fields
.field private static final CLASS_NAME:Ljava/lang/String; = "com.android.camera.ExtendedFace"

.field private static mExtendFaceClass:Ljava/lang/Class;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/Class<",
            "*>;"
        }
    .end annotation
.end field

.field private static method_getBlinkDetected:Ljava/lang/reflect/Method;

.field private static method_getFaceRecognized:Ljava/lang/reflect/Method;

.field private static method_getGazeAngle:Ljava/lang/reflect/Method;

.field private static method_getLeftEyeBlinkDegree:Ljava/lang/reflect/Method;

.field private static method_getLeftRightDirection:Ljava/lang/reflect/Method;

.field private static method_getLeftRightGazeDegree:Ljava/lang/reflect/Method;

.field private static method_getRightEyeBlinkDegree:Ljava/lang/reflect/Method;

.field private static method_getRollDirection:Ljava/lang/reflect/Method;

.field private static method_getSmileDegree:Ljava/lang/reflect/Method;

.field private static method_getSmileScore:Ljava/lang/reflect/Method;

.field private static method_getTopBottomGazeDegree:Ljava/lang/reflect/Method;

.field private static method_getUpDownDirection:Ljava/lang/reflect/Method;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    .line 0
    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 39
    invoke-direct {p0}, Lorg/codeaurora/snapcam/wrapper/Wrapper;-><init>()V

    return-void
.end method

.method public static getBlinkDetected(Landroid/hardware/camera2/params/Face;)I
    .locals 3

    const/4 v0, 0x0

    .line 87
    :try_start_0
    sget-object v1, Lorg/codeaurora/snapcam/wrapper/ExtendedFaceWrapper;->method_getBlinkDetected:Ljava/lang/reflect/Method;

    if-nez v1, :cond_0

    const-string v1, "getBlinkDetected"

    .line 88
    invoke-static {v1}, Lorg/codeaurora/snapcam/wrapper/ExtendedFaceWrapper;->getMethod(Ljava/lang/String;)Ljava/lang/reflect/Method;

    move-result-object v1

    sput-object v1, Lorg/codeaurora/snapcam/wrapper/ExtendedFaceWrapper;->method_getBlinkDetected:Ljava/lang/reflect/Method;

    .line 90
    :cond_0
    sget-object v1, Lorg/codeaurora/snapcam/wrapper/ExtendedFaceWrapper;->method_getBlinkDetected:Ljava/lang/reflect/Method;

    new-array v2, v0, [Ljava/lang/Object;

    invoke-virtual {v1, p0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    .line 92
    invoke-virtual {p0}, Ljava/lang/Exception;->printStackTrace()V

    :goto_0
    return v0
.end method

.method public static getFaceRecognized(Landroid/hardware/camera2/params/Face;)I
    .locals 3

    const/4 v0, 0x0

    .line 101
    :try_start_0
    sget-object v1, Lorg/codeaurora/snapcam/wrapper/ExtendedFaceWrapper;->method_getFaceRecognized:Ljava/lang/reflect/Method;

    if-nez v1, :cond_0

    const-string v1, "getFaceRecognized"

    .line 102
    invoke-static {v1}, Lorg/codeaurora/snapcam/wrapper/ExtendedFaceWrapper;->getMethod(Ljava/lang/String;)Ljava/lang/reflect/Method;

    move-result-object v1

    sput-object v1, Lorg/codeaurora/snapcam/wrapper/ExtendedFaceWrapper;->method_getFaceRecognized:Ljava/lang/reflect/Method;

    .line 104
    :cond_0
    sget-object v1, Lorg/codeaurora/snapcam/wrapper/ExtendedFaceWrapper;->method_getFaceRecognized:Ljava/lang/reflect/Method;

    new-array v2, v0, [Ljava/lang/Object;

    invoke-virtual {v1, p0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    .line 106
    invoke-virtual {p0}, Ljava/lang/Exception;->printStackTrace()V

    :goto_0
    return v0
.end method

.method public static getGazeAngle(Landroid/hardware/camera2/params/Face;)I
    .locals 3

    const/4 v0, 0x0

    .line 115
    :try_start_0
    sget-object v1, Lorg/codeaurora/snapcam/wrapper/ExtendedFaceWrapper;->method_getGazeAngle:Ljava/lang/reflect/Method;

    if-nez v1, :cond_0

    const-string v1, "getGazeAngle"

    .line 116
    invoke-static {v1}, Lorg/codeaurora/snapcam/wrapper/ExtendedFaceWrapper;->getMethod(Ljava/lang/String;)Ljava/lang/reflect/Method;

    move-result-object v1

    sput-object v1, Lorg/codeaurora/snapcam/wrapper/ExtendedFaceWrapper;->method_getGazeAngle:Ljava/lang/reflect/Method;

    .line 118
    :cond_0
    sget-object v1, Lorg/codeaurora/snapcam/wrapper/ExtendedFaceWrapper;->method_getGazeAngle:Ljava/lang/reflect/Method;

    new-array v2, v0, [Ljava/lang/Object;

    invoke-virtual {v1, p0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    .line 120
    invoke-virtual {p0}, Ljava/lang/Exception;->printStackTrace()V

    :goto_0
    return v0
.end method

.method public static getLeftEyeBlinkDegree(Landroid/hardware/camera2/params/Face;)I
    .locals 3

    const/4 v0, 0x0

    .line 171
    :try_start_0
    sget-object v1, Lorg/codeaurora/snapcam/wrapper/ExtendedFaceWrapper;->method_getLeftEyeBlinkDegree:Ljava/lang/reflect/Method;

    if-nez v1, :cond_0

    const-string v1, "getLeftEyeBlinkDegree"

    .line 172
    invoke-static {v1}, Lorg/codeaurora/snapcam/wrapper/ExtendedFaceWrapper;->getMethod(Ljava/lang/String;)Ljava/lang/reflect/Method;

    move-result-object v1

    sput-object v1, Lorg/codeaurora/snapcam/wrapper/ExtendedFaceWrapper;->method_getLeftEyeBlinkDegree:Ljava/lang/reflect/Method;

    .line 174
    :cond_0
    sget-object v1, Lorg/codeaurora/snapcam/wrapper/ExtendedFaceWrapper;->method_getLeftEyeBlinkDegree:Ljava/lang/reflect/Method;

    new-array v2, v0, [Ljava/lang/Object;

    invoke-virtual {v1, p0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    .line 176
    invoke-virtual {p0}, Ljava/lang/Exception;->printStackTrace()V

    :goto_0
    return v0
.end method

.method public static getLeftRightDirection(Landroid/hardware/camera2/params/Face;)I
    .locals 3

    const/4 v0, 0x0

    .line 143
    :try_start_0
    sget-object v1, Lorg/codeaurora/snapcam/wrapper/ExtendedFaceWrapper;->method_getLeftRightDirection:Ljava/lang/reflect/Method;

    if-nez v1, :cond_0

    const-string v1, "getLeftRightDirection"

    .line 144
    invoke-static {v1}, Lorg/codeaurora/snapcam/wrapper/ExtendedFaceWrapper;->getMethod(Ljava/lang/String;)Ljava/lang/reflect/Method;

    move-result-object v1

    sput-object v1, Lorg/codeaurora/snapcam/wrapper/ExtendedFaceWrapper;->method_getLeftRightDirection:Ljava/lang/reflect/Method;

    .line 146
    :cond_0
    sget-object v1, Lorg/codeaurora/snapcam/wrapper/ExtendedFaceWrapper;->method_getLeftRightDirection:Ljava/lang/reflect/Method;

    new-array v2, v0, [Ljava/lang/Object;

    invoke-virtual {v1, p0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    .line 148
    invoke-virtual {p0}, Ljava/lang/Exception;->printStackTrace()V

    :goto_0
    return v0
.end method

.method public static getLeftRightGazeDegree(Landroid/hardware/camera2/params/Face;)I
    .locals 3

    const/4 v0, 0x0

    .line 199
    :try_start_0
    sget-object v1, Lorg/codeaurora/snapcam/wrapper/ExtendedFaceWrapper;->method_getLeftRightGazeDegree:Ljava/lang/reflect/Method;

    if-nez v1, :cond_0

    const-string v1, "getLeftRightGazeDegree"

    .line 200
    invoke-static {v1}, Lorg/codeaurora/snapcam/wrapper/ExtendedFaceWrapper;->getMethod(Ljava/lang/String;)Ljava/lang/reflect/Method;

    move-result-object v1

    sput-object v1, Lorg/codeaurora/snapcam/wrapper/ExtendedFaceWrapper;->method_getLeftRightGazeDegree:Ljava/lang/reflect/Method;

    .line 202
    :cond_0
    sget-object v1, Lorg/codeaurora/snapcam/wrapper/ExtendedFaceWrapper;->method_getLeftRightGazeDegree:Ljava/lang/reflect/Method;

    new-array v2, v0, [Ljava/lang/Object;

    invoke-virtual {v1, p0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    .line 204
    invoke-virtual {p0}, Ljava/lang/Exception;->printStackTrace()V

    :goto_0
    return v0
.end method

.method private static getMethod(Ljava/lang/String;)Ljava/lang/reflect/Method;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 225
    sget-boolean v0, Lorg/codeaurora/snapcam/wrapper/Wrapper;->DEBUG:Z

    if-eqz v0, :cond_0

    .line 226
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Debug:com.android.camera.ExtendedFace no "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "Wrapper"

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    return-object p0

    .line 229
    :cond_0
    sget-object v0, Lorg/codeaurora/snapcam/wrapper/ExtendedFaceWrapper;->mExtendFaceClass:Ljava/lang/Class;

    if-nez v0, :cond_1

    .line 230
    const-class v0, Lcom/android/camera/ExtendedFace;

    sput-object v0, Lorg/codeaurora/snapcam/wrapper/ExtendedFaceWrapper;->mExtendFaceClass:Ljava/lang/Class;

    .line 232
    :cond_1
    sget-object v0, Lorg/codeaurora/snapcam/wrapper/ExtendedFaceWrapper;->mExtendFaceClass:Ljava/lang/Class;

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Class;

    invoke-virtual {v0, p0, v1}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p0

    return-object p0
.end method

.method public static getRightEyeBlinkDegree(Landroid/hardware/camera2/params/Face;)I
    .locals 3

    const/4 v0, 0x0

    .line 185
    :try_start_0
    sget-object v1, Lorg/codeaurora/snapcam/wrapper/ExtendedFaceWrapper;->method_getRightEyeBlinkDegree:Ljava/lang/reflect/Method;

    if-nez v1, :cond_0

    const-string v1, "getRightEyeBlinkDegree"

    .line 186
    invoke-static {v1}, Lorg/codeaurora/snapcam/wrapper/ExtendedFaceWrapper;->getMethod(Ljava/lang/String;)Ljava/lang/reflect/Method;

    move-result-object v1

    sput-object v1, Lorg/codeaurora/snapcam/wrapper/ExtendedFaceWrapper;->method_getRightEyeBlinkDegree:Ljava/lang/reflect/Method;

    .line 188
    :cond_0
    sget-object v1, Lorg/codeaurora/snapcam/wrapper/ExtendedFaceWrapper;->method_getRightEyeBlinkDegree:Ljava/lang/reflect/Method;

    new-array v2, v0, [Ljava/lang/Object;

    invoke-virtual {v1, p0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    .line 190
    invoke-virtual {p0}, Ljava/lang/Exception;->printStackTrace()V

    :goto_0
    return v0
.end method

.method public static getRollDirection(Landroid/hardware/camera2/params/Face;)I
    .locals 3

    const/4 v0, 0x0

    .line 157
    :try_start_0
    sget-object v1, Lorg/codeaurora/snapcam/wrapper/ExtendedFaceWrapper;->method_getRollDirection:Ljava/lang/reflect/Method;

    if-nez v1, :cond_0

    const-string v1, "getRollDirection"

    .line 158
    invoke-static {v1}, Lorg/codeaurora/snapcam/wrapper/ExtendedFaceWrapper;->getMethod(Ljava/lang/String;)Ljava/lang/reflect/Method;

    move-result-object v1

    sput-object v1, Lorg/codeaurora/snapcam/wrapper/ExtendedFaceWrapper;->method_getRollDirection:Ljava/lang/reflect/Method;

    .line 160
    :cond_0
    sget-object v1, Lorg/codeaurora/snapcam/wrapper/ExtendedFaceWrapper;->method_getRollDirection:Ljava/lang/reflect/Method;

    new-array v2, v0, [Ljava/lang/Object;

    invoke-virtual {v1, p0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    .line 162
    invoke-virtual {p0}, Ljava/lang/Exception;->printStackTrace()V

    :goto_0
    return v0
.end method

.method public static getSmileDegree(Landroid/hardware/camera2/params/Face;)I
    .locals 3

    const/4 v0, 0x0

    .line 59
    :try_start_0
    sget-object v1, Lorg/codeaurora/snapcam/wrapper/ExtendedFaceWrapper;->method_getSmileDegree:Ljava/lang/reflect/Method;

    if-nez v1, :cond_0

    const-string v1, "getSmileDegree"

    .line 60
    invoke-static {v1}, Lorg/codeaurora/snapcam/wrapper/ExtendedFaceWrapper;->getMethod(Ljava/lang/String;)Ljava/lang/reflect/Method;

    move-result-object v1

    sput-object v1, Lorg/codeaurora/snapcam/wrapper/ExtendedFaceWrapper;->method_getSmileDegree:Ljava/lang/reflect/Method;

    .line 62
    :cond_0
    sget-object v1, Lorg/codeaurora/snapcam/wrapper/ExtendedFaceWrapper;->method_getSmileDegree:Ljava/lang/reflect/Method;

    new-array v2, v0, [Ljava/lang/Object;

    invoke-virtual {v1, p0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    .line 64
    invoke-virtual {p0}, Ljava/lang/Exception;->printStackTrace()V

    :goto_0
    return v0
.end method

.method public static getSmileScore(Landroid/hardware/camera2/params/Face;)I
    .locals 3

    const/4 v0, 0x0

    .line 73
    :try_start_0
    sget-object v1, Lorg/codeaurora/snapcam/wrapper/ExtendedFaceWrapper;->method_getSmileScore:Ljava/lang/reflect/Method;

    if-nez v1, :cond_0

    const-string v1, "getSmileScore"

    .line 74
    invoke-static {v1}, Lorg/codeaurora/snapcam/wrapper/ExtendedFaceWrapper;->getMethod(Ljava/lang/String;)Ljava/lang/reflect/Method;

    move-result-object v1

    sput-object v1, Lorg/codeaurora/snapcam/wrapper/ExtendedFaceWrapper;->method_getSmileScore:Ljava/lang/reflect/Method;

    .line 76
    :cond_0
    sget-object v1, Lorg/codeaurora/snapcam/wrapper/ExtendedFaceWrapper;->method_getSmileScore:Ljava/lang/reflect/Method;

    new-array v2, v0, [Ljava/lang/Object;

    invoke-virtual {v1, p0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    .line 78
    invoke-virtual {p0}, Ljava/lang/Exception;->printStackTrace()V

    :goto_0
    return v0
.end method

.method public static getTopBottomGazeDegree(Landroid/hardware/camera2/params/Face;)I
    .locals 3

    const/4 v0, 0x0

    .line 213
    :try_start_0
    sget-object v1, Lorg/codeaurora/snapcam/wrapper/ExtendedFaceWrapper;->method_getTopBottomGazeDegree:Ljava/lang/reflect/Method;

    if-nez v1, :cond_0

    const-string v1, "getTopBottomGazeDegree"

    .line 214
    invoke-static {v1}, Lorg/codeaurora/snapcam/wrapper/ExtendedFaceWrapper;->getMethod(Ljava/lang/String;)Ljava/lang/reflect/Method;

    move-result-object v1

    sput-object v1, Lorg/codeaurora/snapcam/wrapper/ExtendedFaceWrapper;->method_getTopBottomGazeDegree:Ljava/lang/reflect/Method;

    .line 216
    :cond_0
    sget-object v1, Lorg/codeaurora/snapcam/wrapper/ExtendedFaceWrapper;->method_getTopBottomGazeDegree:Ljava/lang/reflect/Method;

    new-array v2, v0, [Ljava/lang/Object;

    invoke-virtual {v1, p0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    .line 218
    invoke-virtual {p0}, Ljava/lang/Exception;->printStackTrace()V

    :goto_0
    return v0
.end method

.method public static getUpDownDirection(Landroid/hardware/camera2/params/Face;)I
    .locals 3

    const/4 v0, 0x0

    .line 129
    :try_start_0
    sget-object v1, Lorg/codeaurora/snapcam/wrapper/ExtendedFaceWrapper;->method_getUpDownDirection:Ljava/lang/reflect/Method;

    if-nez v1, :cond_0

    const-string v1, "getUpDownDirection"

    .line 130
    invoke-static {v1}, Lorg/codeaurora/snapcam/wrapper/ExtendedFaceWrapper;->getMethod(Ljava/lang/String;)Ljava/lang/reflect/Method;

    move-result-object v1

    sput-object v1, Lorg/codeaurora/snapcam/wrapper/ExtendedFaceWrapper;->method_getUpDownDirection:Ljava/lang/reflect/Method;

    .line 132
    :cond_0
    sget-object v1, Lorg/codeaurora/snapcam/wrapper/ExtendedFaceWrapper;->method_getUpDownDirection:Ljava/lang/reflect/Method;

    new-array v2, v0, [Ljava/lang/Object;

    invoke-virtual {v1, p0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    .line 134
    invoke-virtual {p0}, Ljava/lang/Exception;->printStackTrace()V

    :goto_0
    return v0
.end method

.method public static isExtendedFaceInstance(Ljava/lang/Object;)Z
    .locals 1

    .line 44
    sget-object v0, Lorg/codeaurora/snapcam/wrapper/ExtendedFaceWrapper;->mExtendFaceClass:Ljava/lang/Class;

    if-nez v0, :cond_0

    .line 46
    :try_start_0
    const-class v0, Lcom/android/camera/ExtendedFace;

    sput-object v0, Lorg/codeaurora/snapcam/wrapper/ExtendedFaceWrapper;->mExtendFaceClass:Ljava/lang/Class;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    .line 48
    invoke-virtual {p0}, Ljava/lang/Exception;->printStackTrace()V

    const/4 p0, 0x0

    return p0

    .line 52
    :cond_0
    :goto_0
    sget-object v0, Lorg/codeaurora/snapcam/wrapper/ExtendedFaceWrapper;->mExtendFaceClass:Ljava/lang/Class;

    invoke-virtual {v0, p0}, Ljava/lang/Class;->isInstance(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method
