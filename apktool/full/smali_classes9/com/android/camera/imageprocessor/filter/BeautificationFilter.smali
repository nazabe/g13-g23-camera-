.class public Lcom/android/camera/imageprocessor/filter/BeautificationFilter;
.super Ljava/lang/Object;
.source "BeautificationFilter.java"

# interfaces
.implements Lcom/android/camera/imageprocessor/filter/ImageFilter;


# static fields
.field private static FACE_TIMEOUT_VALUE:I = 0x3c

.field private static TAG:Ljava/lang/String; = "BeautificationFilter"

.field private static mIsSupported:Z = false


# instance fields
.field private mFaceTimeOut:I

.field mHeight:I

.field private mModule:Lcom/android/camera/CaptureModule;

.field mStrideVU:I

.field mStrideY:I

.field mWidth:I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    :try_start_0
    const-string v0, "jni_makeupV2"

    .line 172
    invoke-static {v0}, Ljava/lang/System;->loadLibrary(Ljava/lang/String;)V

    const/4 v0, 0x1

    .line 173
    sput-boolean v0, Lcom/android/camera/imageprocessor/filter/BeautificationFilter;->mIsSupported:Z
    :try_end_0
    .catch Ljava/lang/UnsatisfiedLinkError; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    const/4 v0, 0x0

    .line 175
    sput-boolean v0, Lcom/android/camera/imageprocessor/filter/BeautificationFilter;->mIsSupported:Z

    :goto_0
    return-void
.end method

.method public constructor <init>(Lcom/android/camera/CaptureModule;)V
    .locals 1

    .line 60
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 58
    sget v0, Lcom/android/camera/imageprocessor/filter/BeautificationFilter;->FACE_TIMEOUT_VALUE:I

    iput v0, p0, Lcom/android/camera/imageprocessor/filter/BeautificationFilter;->mFaceTimeOut:I

    .line 61
    iput-object p1, p0, Lcom/android/camera/imageprocessor/filter/BeautificationFilter;->mModule:Lcom/android/camera/CaptureModule;

    return-void
.end method

.method public static isSupportedStatic()Z
    .locals 1

    .line 148
    sget-boolean v0, Lcom/android/camera/imageprocessor/filter/BeautificationFilter;->mIsSupported:Z

    return v0
.end method

.method private native nativeBeautificationProcess(Ljava/nio/ByteBuffer;Ljava/nio/ByteBuffer;IIIIIIIII)I
.end method


# virtual methods
.method public addImage(Ljava/nio/ByteBuffer;Ljava/nio/ByteBuffer;ILjava/lang/Object;)V
    .locals 17

    move-object/from16 v0, p0

    .line 94
    iget-object v1, v0, Lcom/android/camera/imageprocessor/filter/BeautificationFilter;->mModule:Lcom/android/camera/CaptureModule;

    invoke-virtual {v1}, Lcom/android/camera/CaptureModule;->getCameraRegion()Landroid/graphics/Rect;

    move-result-object v1

    .line 96
    move-object/from16 v12, p4

    check-cast v12, Ljava/lang/Boolean;

    invoke-virtual {v12}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    if-eqz v2, :cond_2

    .line 97
    iget-object v2, v0, Lcom/android/camera/imageprocessor/filter/BeautificationFilter;->mModule:Lcom/android/camera/CaptureModule;

    invoke-virtual {v2}, Lcom/android/camera/CaptureModule;->getPreviewFaces()[Landroid/hardware/camera2/params/Face;

    move-result-object v2

    if-eqz v2, :cond_1

    .line 98
    array-length v3, v2

    if-nez v3, :cond_0

    goto :goto_0

    .line 104
    :cond_0
    sget v3, Lcom/android/camera/imageprocessor/filter/BeautificationFilter;->FACE_TIMEOUT_VALUE:I

    iput v3, v0, Lcom/android/camera/imageprocessor/filter/BeautificationFilter;->mFaceTimeOut:I

    goto :goto_1

    .line 99
    :cond_1
    :goto_0
    iget v3, v0, Lcom/android/camera/imageprocessor/filter/BeautificationFilter;->mFaceTimeOut:I

    if-lez v3, :cond_3

    .line 100
    iget-object v2, v0, Lcom/android/camera/imageprocessor/filter/BeautificationFilter;->mModule:Lcom/android/camera/CaptureModule;

    invoke-virtual {v2}, Lcom/android/camera/CaptureModule;->getStickyFaces()[Landroid/hardware/camera2/params/Face;

    move-result-object v2

    .line 101
    iget v3, v0, Lcom/android/camera/imageprocessor/filter/BeautificationFilter;->mFaceTimeOut:I

    add-int/lit8 v3, v3, -0x1

    iput v3, v0, Lcom/android/camera/imageprocessor/filter/BeautificationFilter;->mFaceTimeOut:I

    goto :goto_1

    .line 107
    :cond_2
    iget-object v2, v0, Lcom/android/camera/imageprocessor/filter/BeautificationFilter;->mModule:Lcom/android/camera/CaptureModule;

    invoke-virtual {v2}, Lcom/android/camera/CaptureModule;->getStickyFaces()[Landroid/hardware/camera2/params/Face;

    move-result-object v2

    :cond_3
    :goto_1
    move-object v13, v2

    .line 109
    iget v2, v0, Lcom/android/camera/imageprocessor/filter/BeautificationFilter;->mWidth:I

    int-to-float v2, v2

    invoke-virtual {v1}, Landroid/graphics/Rect;->width()I

    move-result v3

    int-to-float v3, v3

    div-float v14, v2, v3

    .line 110
    iget v2, v0, Lcom/android/camera/imageprocessor/filter/BeautificationFilter;->mHeight:I

    int-to-float v2, v2

    invoke-virtual {v1}, Landroid/graphics/Rect;->height()I

    move-result v1

    int-to-float v1, v1

    div-float v15, v2, v1

    if-eqz v13, :cond_7

    .line 111
    array-length v1, v13

    if-nez v1, :cond_4

    goto/16 :goto_4

    :cond_4
    const/16 v16, 0x0

    .line 114
    aget-object v1, v13, v16

    invoke-virtual {v1}, Landroid/hardware/camera2/params/Face;->getBounds()Landroid/graphics/Rect;

    move-result-object v1

    .line 117
    :try_start_0
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v2

    const-string v3, "pref_camera2_makeup_key"

    invoke-virtual {v2, v3}, Lcom/android/camera/SettingsManager;->getValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 118
    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_2

    :catch_0
    const/16 v2, 0x64

    :goto_2
    move v11, v2

    .line 121
    iget v3, v0, Lcom/android/camera/imageprocessor/filter/BeautificationFilter;->mWidth:I

    iget v4, v0, Lcom/android/camera/imageprocessor/filter/BeautificationFilter;->mHeight:I

    iget v5, v0, Lcom/android/camera/imageprocessor/filter/BeautificationFilter;->mStrideY:I

    iget v2, v1, Landroid/graphics/Rect;->left:I

    int-to-float v2, v2

    mul-float/2addr v2, v14

    float-to-int v6, v2

    iget v2, v1, Landroid/graphics/Rect;->top:I

    int-to-float v2, v2

    mul-float/2addr v2, v15

    float-to-int v7, v2

    iget v2, v1, Landroid/graphics/Rect;->right:I

    int-to-float v2, v2

    mul-float/2addr v2, v14

    float-to-int v8, v2

    iget v1, v1, Landroid/graphics/Rect;->bottom:I

    int-to-float v1, v1

    mul-float/2addr v1, v15

    float-to-int v9, v1

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move v10, v11

    move/from16 p0, v11

    invoke-direct/range {v0 .. v11}, Lcom/android/camera/imageprocessor/filter/BeautificationFilter;->nativeBeautificationProcess(Ljava/nio/ByteBuffer;Ljava/nio/ByteBuffer;IIIIIIIII)I

    move-result v0

    .line 124
    sget-boolean v1, Lcom/android/camera/imageprocessor/filter/ImageFilter;->DEBUG:Z

    if-eqz v1, :cond_6

    const/4 v1, -0x1

    if-ne v0, v1, :cond_5

    .line 126
    sget-object v1, Lcom/android/camera/imageprocessor/filter/BeautificationFilter;->TAG:Ljava/lang/String;

    const-string v2, "library initialization is failed."

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_3

    :cond_5
    const/4 v1, -0x2

    if-ne v0, v1, :cond_6

    .line 128
    sget-object v1, Lcom/android/camera/imageprocessor/filter/BeautificationFilter;->TAG:Ljava/lang/String;

    const-string v2, "No face is recognized"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_6
    :goto_3
    if-ltz v0, :cond_7

    .line 131
    invoke-virtual {v12}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-nez v0, :cond_7

    .line 132
    sget-object v0, Lcom/android/camera/imageprocessor/filter/BeautificationFilter;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Successful beautification at "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-object v2, v13, v16

    invoke-virtual {v2}, Landroid/hardware/camera2/params/Face;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " widthRatio: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v14}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v2, " heightRatio: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v15}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v2, " Strength: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move/from16 v2, p0

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :cond_7
    :goto_4
    return-void
.end method

.method public deinit()V
    .locals 0

    .line 0
    return-void
.end method

.method public getNumRequiredImage()I
    .locals 0

    .line 0
    const/4 p0, 0x0

    return p0
.end method

.method public getStringName()Ljava/lang/String;
    .locals 0

    .line 0
    const-string p0, "BeautificationFilter"

    return-object p0
.end method

.method public init(IIII)V
    .locals 0

    .line 81
    iput p1, p0, Lcom/android/camera/imageprocessor/filter/BeautificationFilter;->mWidth:I

    .line 82
    iput p2, p0, Lcom/android/camera/imageprocessor/filter/BeautificationFilter;->mHeight:I

    .line 83
    iput p3, p0, Lcom/android/camera/imageprocessor/filter/BeautificationFilter;->mStrideY:I

    .line 84
    iput p4, p0, Lcom/android/camera/imageprocessor/filter/BeautificationFilter;->mStrideVU:I

    return-void
.end method

.method public isFrameListener()Z
    .locals 0

    .line 0
    const/4 p0, 0x0

    return p0
.end method

.method public isManualMode()Z
    .locals 0

    .line 0
    const/4 p0, 0x0

    return p0
.end method

.method public isSupported()Z
    .locals 0

    .line 144
    sget-boolean p0, Lcom/android/camera/imageprocessor/filter/BeautificationFilter;->mIsSupported:Z

    return p0
.end method

.method public manualCapture(Landroid/hardware/camera2/CaptureRequest$Builder;Landroid/hardware/camera2/CameraCaptureSession;Landroid/hardware/camera2/CameraCaptureSession$CaptureCallback;Landroid/os/Handler;)V
    .locals 0

    .line 0
    return-void
.end method

.method public processImage()Lcom/android/camera/imageprocessor/filter/ImageFilter$ResultImage;
    .locals 0

    .line 0
    const/4 p0, 0x0

    return-object p0
.end method

.method public setRequiredImages(Landroid/hardware/camera2/CaptureRequest$Builder;)Ljava/util/List;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/hardware/camera2/CaptureRequest$Builder;",
            ")",
            "Ljava/util/List<",
            "Landroid/hardware/camera2/CaptureRequest;",
            ">;"
        }
    .end annotation

    .line 0
    const/4 p0, 0x0

    return-object p0
.end method
