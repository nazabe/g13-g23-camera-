.class public Lorg/codeaurora/snapcam/filter/DDMNativeEngine;
.super Ljava/lang/Object;
.source "DDMNativeEngine.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/codeaurora/snapcam/filter/DDMNativeEngine$CamReprocessInfo;,
        Lorg/codeaurora/snapcam/filter/DDMNativeEngine$CamRotationInfo;,
        Lorg/codeaurora/snapcam/filter/DDMNativeEngine$CamStreamCropInfo;,
        Lorg/codeaurora/snapcam/filter/DDMNativeEngine$DepthMap;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "DDMNativeEngine"

.field private static final VU_PLANE:I = 0x2

.field private static final Y_PLANE:I

.field private static mLibLoaded:Z


# instance fields
.field private SCALE_CROP_ROTATION_REPROCESS_BLOB:Landroid/hardware/camera2/CaptureResult$Key;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/hardware/camera2/CaptureResult$Key<",
            "[B>;"
        }
    .end annotation
.end field

.field mBayerCamReprocessInfo:Lorg/codeaurora/snapcam/filter/DDMNativeEngine$CamReprocessInfo;

.field private mBayerImage:Landroid/media/Image;

.field mCamSystemCalibrationData:Lorg/codeaurora/snapcam/filter/ClearSightNativeEngine$CamSystemCalibrationData;

.field private mLensFocusDistance:F

.field mMonoCamReprocessInfo:Lorg/codeaurora/snapcam/filter/DDMNativeEngine$CamReprocessInfo;

.field private mMonoImage:Landroid/media/Image;

.field private mPrimaryY:Ljava/nio/ByteBuffer;

.field private mPrivaryVU:Ljava/nio/ByteBuffer;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    const-string v0, "DDMNativeEngine"

    :try_start_0
    const-string v1, "jni_dualcamera"

    .line 49
    invoke-static {v1}, Ljava/lang/System;->loadLibrary(Ljava/lang/String;)V

    const/4 v1, 0x1

    .line 50
    sput-boolean v1, Lorg/codeaurora/snapcam/filter/DDMNativeEngine;->mLibLoaded:Z

    const-string v1, "successfully loaded jni_dualcamera lib"

    .line 51
    invoke-static {v0, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catch Ljava/lang/UnsatisfiedLinkError; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v1

    const-string v2, "failed to load jni_dualcamera lib"

    .line 53
    invoke-static {v0, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 54
    invoke-virtual {v1}, Ljava/lang/UnsatisfiedLinkError;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 55
    invoke-virtual {v1}, Ljava/lang/UnsatisfiedLinkError;->printStackTrace()V

    const/4 v0, 0x0

    .line 56
    sput-boolean v0, Lorg/codeaurora/snapcam/filter/DDMNativeEngine;->mLibLoaded:Z

    :goto_0
    return-void
.end method

.method public constructor <init>()V
    .locals 3

    .line 45
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 61
    new-instance v0, Landroid/hardware/camera2/CaptureResult$Key;

    const-string v1, "org.codeaurora.qcamera3.hal_private_data.reprocess_data_blob"

    const-class v2, [B

    invoke-direct {v0, v1, v2}, Landroid/hardware/camera2/CaptureResult$Key;-><init>(Ljava/lang/String;Ljava/lang/Class;)V

    iput-object v0, p0, Lorg/codeaurora/snapcam/filter/DDMNativeEngine;->SCALE_CROP_ROTATION_REPROCESS_BLOB:Landroid/hardware/camera2/CaptureResult$Key;

    return-void
.end method

.method private native nativeDualCameraGenerateDDM(Ljava/nio/ByteBuffer;Ljava/nio/ByteBuffer;IIIILjava/nio/ByteBuffer;Ljava/nio/ByteBuffer;IIII[BI[ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;FZ)Z
.end method

.method private native nativeGetDepthMapSize(II[I)Z
.end method


# virtual methods
.method public dualCameraGenerateDDM([BILandroid/graphics/Rect;)Z
    .locals 25

    move-object/from16 v0, p0

    move-object/from16 v14, p3

    .line 132
    iget v1, v0, Lorg/codeaurora/snapcam/filter/DDMNativeEngine;->mLensFocusDistance:F

    const/4 v2, 0x0

    cmpl-float v1, v1, v2

    const-string v2, "DDMNativeEngine"

    const/16 v21, 0x0

    if-nez v1, :cond_0

    const-string v0, " dualCameraGenerateDDM error: mLensFocusDistance is 0"

    .line 133
    invoke-static {v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v21

    .line 137
    :cond_0
    iget-object v1, v0, Lorg/codeaurora/snapcam/filter/DDMNativeEngine;->mBayerImage:Landroid/media/Image;

    const/16 v22, 0x1

    if-eqz v1, :cond_8

    iget-object v3, v0, Lorg/codeaurora/snapcam/filter/DDMNativeEngine;->mMonoImage:Landroid/media/Image;

    if-nez v3, :cond_1

    goto/16 :goto_4

    :cond_1
    if-nez p1, :cond_2

    const-string v0, "depthMapBuffer can\'t be null"

    .line 143
    invoke-static {v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v21

    .line 147
    :cond_2
    iget-object v3, v0, Lorg/codeaurora/snapcam/filter/DDMNativeEngine;->mMonoCamReprocessInfo:Lorg/codeaurora/snapcam/filter/DDMNativeEngine$CamReprocessInfo;

    if-eqz v3, :cond_4

    iget-object v3, v0, Lorg/codeaurora/snapcam/filter/DDMNativeEngine;->mBayerCamReprocessInfo:Lorg/codeaurora/snapcam/filter/DDMNativeEngine$CamReprocessInfo;

    if-eqz v3, :cond_4

    iget-object v3, v0, Lorg/codeaurora/snapcam/filter/DDMNativeEngine;->mCamSystemCalibrationData:Lorg/codeaurora/snapcam/filter/ClearSightNativeEngine$CamSystemCalibrationData;

    if-nez v3, :cond_3

    goto/16 :goto_0

    .line 156
    :cond_3
    invoke-virtual {v1}, Landroid/media/Image;->getPlanes()[Landroid/media/Image$Plane;

    move-result-object v6

    .line 157
    iget-object v1, v0, Lorg/codeaurora/snapcam/filter/DDMNativeEngine;->mMonoImage:Landroid/media/Image;

    invoke-virtual {v1}, Landroid/media/Image;->getPlanes()[Landroid/media/Image$Plane;

    move-result-object v12

    const/4 v1, 0x4

    new-array v13, v1, [I

    move-object v15, v13

    .line 159
    aget-object v1, v6, v21

    .line 160
    invoke-virtual {v1}, Landroid/media/Image$Plane;->getBuffer()Ljava/nio/ByteBuffer;

    move-result-object v1

    const/16 v23, 0x2

    aget-object v2, v6, v23

    .line 161
    invoke-virtual {v2}, Landroid/media/Image$Plane;->getBuffer()Ljava/nio/ByteBuffer;

    move-result-object v2

    iget-object v3, v0, Lorg/codeaurora/snapcam/filter/DDMNativeEngine;->mBayerImage:Landroid/media/Image;

    .line 162
    invoke-virtual {v3}, Landroid/media/Image;->getWidth()I

    move-result v3

    iget-object v4, v0, Lorg/codeaurora/snapcam/filter/DDMNativeEngine;->mBayerImage:Landroid/media/Image;

    .line 163
    invoke-virtual {v4}, Landroid/media/Image;->getHeight()I

    move-result v4

    aget-object v5, v6, v21

    .line 164
    invoke-virtual {v5}, Landroid/media/Image$Plane;->getRowStride()I

    move-result v5

    aget-object v6, v6, v23

    .line 165
    invoke-virtual {v6}, Landroid/media/Image$Plane;->getRowStride()I

    move-result v6

    aget-object v7, v12, v21

    .line 167
    invoke-virtual {v7}, Landroid/media/Image$Plane;->getBuffer()Ljava/nio/ByteBuffer;

    move-result-object v7

    aget-object v8, v12, v23

    .line 168
    invoke-virtual {v8}, Landroid/media/Image$Plane;->getBuffer()Ljava/nio/ByteBuffer;

    move-result-object v8

    iget-object v9, v0, Lorg/codeaurora/snapcam/filter/DDMNativeEngine;->mMonoImage:Landroid/media/Image;

    .line 169
    invoke-virtual {v9}, Landroid/media/Image;->getWidth()I

    move-result v9

    iget-object v10, v0, Lorg/codeaurora/snapcam/filter/DDMNativeEngine;->mMonoImage:Landroid/media/Image;

    .line 170
    invoke-virtual {v10}, Landroid/media/Image;->getHeight()I

    move-result v10

    aget-object v11, v12, v21

    .line 171
    invoke-virtual {v11}, Landroid/media/Image$Plane;->getRowStride()I

    move-result v11

    aget-object v12, v12, v23

    .line 172
    invoke-virtual {v12}, Landroid/media/Image$Plane;->getRowStride()I

    move-result v12

    move-object/from16 v24, v13

    iget-object v13, v0, Lorg/codeaurora/snapcam/filter/DDMNativeEngine;->mBayerCamReprocessInfo:Lorg/codeaurora/snapcam/filter/DDMNativeEngine$CamReprocessInfo;

    .line 179
    invoke-virtual {v13}, Lorg/codeaurora/snapcam/filter/DDMNativeEngine$CamReprocessInfo;->toString()Ljava/lang/String;

    move-result-object v16

    iget-object v13, v0, Lorg/codeaurora/snapcam/filter/DDMNativeEngine;->mMonoCamReprocessInfo:Lorg/codeaurora/snapcam/filter/DDMNativeEngine$CamReprocessInfo;

    .line 180
    invoke-virtual {v13}, Lorg/codeaurora/snapcam/filter/DDMNativeEngine$CamReprocessInfo;->toString()Ljava/lang/String;

    move-result-object v17

    iget-object v13, v0, Lorg/codeaurora/snapcam/filter/DDMNativeEngine;->mCamSystemCalibrationData:Lorg/codeaurora/snapcam/filter/ClearSightNativeEngine$CamSystemCalibrationData;

    .line 181
    invoke-virtual {v13}, Lorg/codeaurora/snapcam/filter/ClearSightNativeEngine$CamSystemCalibrationData;->toString()Ljava/lang/String;

    move-result-object v18

    iget v13, v0, Lorg/codeaurora/snapcam/filter/DDMNativeEngine;->mLensFocusDistance:F

    move/from16 v19, v13

    const/16 v20, 0x1

    move-object/from16 v0, p0

    move-object/from16 v13, p1

    move/from16 v14, p2

    .line 159
    invoke-direct/range {v0 .. v20}, Lorg/codeaurora/snapcam/filter/DDMNativeEngine;->nativeDualCameraGenerateDDM(Ljava/nio/ByteBuffer;Ljava/nio/ByteBuffer;IIIILjava/nio/ByteBuffer;Ljava/nio/ByteBuffer;IIII[BI[ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;FZ)Z

    move-result v0

    aget v1, v24, v21

    move-object/from16 v2, p3

    .line 184
    iput v1, v2, Landroid/graphics/Rect;->left:I

    aget v3, v24, v22

    .line 185
    iput v3, v2, Landroid/graphics/Rect;->top:I

    aget v4, v24, v23

    add-int/2addr v1, v4

    .line 186
    iput v1, v2, Landroid/graphics/Rect;->right:I

    const/4 v1, 0x3

    aget v1, v24, v1

    add-int/2addr v3, v1

    .line 187
    iput v3, v2, Landroid/graphics/Rect;->bottom:I

    return v0

    .line 150
    :cond_4
    :goto_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "mMonoCamReprocessInfo== null:"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, v0, Lorg/codeaurora/snapcam/filter/DDMNativeEngine;->mMonoCamReprocessInfo:Lorg/codeaurora/snapcam/filter/DDMNativeEngine$CamReprocessInfo;

    if-nez v3, :cond_5

    move/from16 v3, v22

    goto :goto_1

    :cond_5
    move/from16 v3, v21

    :goto_1
    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v3, " mBayerCamReprocessInfo == null:"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, v0, Lorg/codeaurora/snapcam/filter/DDMNativeEngine;->mBayerCamReprocessInfo:Lorg/codeaurora/snapcam/filter/DDMNativeEngine$CamReprocessInfo;

    if-nez v3, :cond_6

    move/from16 v3, v22

    goto :goto_2

    :cond_6
    move/from16 v3, v21

    :goto_2
    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v3, " mCamSystemCalibrationData == null:"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, v0, Lorg/codeaurora/snapcam/filter/DDMNativeEngine;->mCamSystemCalibrationData:Lorg/codeaurora/snapcam/filter/ClearSightNativeEngine$CamSystemCalibrationData;

    if-nez v0, :cond_7

    move/from16 v0, v22

    goto :goto_3

    :cond_7
    move/from16 v0, v21

    :goto_3
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v21

    .line 138
    :cond_8
    :goto_4
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "mBayerImage="

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, v0, Lorg/codeaurora/snapcam/filter/DDMNativeEngine;->mBayerImage:Landroid/media/Image;

    if-nez v3, :cond_9

    move/from16 v3, v22

    goto :goto_5

    :cond_9
    move/from16 v3, v21

    :goto_5
    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v3, " mMonoImage="

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, v0, Lorg/codeaurora/snapcam/filter/DDMNativeEngine;->mMonoImage:Landroid/media/Image;

    if-nez v0, :cond_a

    move/from16 v0, v22

    goto :goto_6

    :cond_a
    move/from16 v0, v21

    :goto_6
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v21
.end method

.method public getBayerScaleCrop()Ljava/lang/String;
    .locals 0

    .line 119
    iget-object p0, p0, Lorg/codeaurora/snapcam/filter/DDMNativeEngine;->mBayerCamReprocessInfo:Lorg/codeaurora/snapcam/filter/DDMNativeEngine$CamReprocessInfo;

    invoke-virtual {p0}, Lorg/codeaurora/snapcam/filter/DDMNativeEngine$CamReprocessInfo;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getDepthMapSize([I)Z
    .locals 2

    .line 79
    iget-object v0, p0, Lorg/codeaurora/snapcam/filter/DDMNativeEngine;->mBayerImage:Landroid/media/Image;

    invoke-virtual {v0}, Landroid/media/Image;->getWidth()I

    move-result v0

    iget-object v1, p0, Lorg/codeaurora/snapcam/filter/DDMNativeEngine;->mBayerImage:Landroid/media/Image;

    invoke-virtual {v1}, Landroid/media/Image;->getHeight()I

    move-result v1

    invoke-direct {p0, v0, v1, p1}, Lorg/codeaurora/snapcam/filter/DDMNativeEngine;->nativeGetDepthMapSize(II[I)Z

    move-result p0

    return p0
.end method

.method public getMonoScaleCrop()Ljava/lang/String;
    .locals 0

    .line 128
    iget-object p0, p0, Lorg/codeaurora/snapcam/filter/DDMNativeEngine;->mMonoCamReprocessInfo:Lorg/codeaurora/snapcam/filter/DDMNativeEngine$CamReprocessInfo;

    invoke-virtual {p0}, Lorg/codeaurora/snapcam/filter/DDMNativeEngine$CamReprocessInfo;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getOTPCalibration()Ljava/lang/String;
    .locals 0

    .line 87
    iget-object p0, p0, Lorg/codeaurora/snapcam/filter/DDMNativeEngine;->mCamSystemCalibrationData:Lorg/codeaurora/snapcam/filter/ClearSightNativeEngine$CamSystemCalibrationData;

    invoke-virtual {p0}, Lorg/codeaurora/snapcam/filter/ClearSightNativeEngine$CamSystemCalibrationData;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public isReadyForGenerateDepth()Z
    .locals 1

    .line 98
    iget-object v0, p0, Lorg/codeaurora/snapcam/filter/DDMNativeEngine;->mBayerImage:Landroid/media/Image;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lorg/codeaurora/snapcam/filter/DDMNativeEngine;->mMonoImage:Landroid/media/Image;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lorg/codeaurora/snapcam/filter/DDMNativeEngine;->mBayerCamReprocessInfo:Lorg/codeaurora/snapcam/filter/DDMNativeEngine$CamReprocessInfo;

    if-eqz v0, :cond_0

    iget-object p0, p0, Lorg/codeaurora/snapcam/filter/DDMNativeEngine;->mMonoCamReprocessInfo:Lorg/codeaurora/snapcam/filter/DDMNativeEngine$CamReprocessInfo;

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public reset()V
    .locals 1

    const/4 v0, 0x0

    .line 91
    iput-object v0, p0, Lorg/codeaurora/snapcam/filter/DDMNativeEngine;->mBayerImage:Landroid/media/Image;

    .line 92
    iput-object v0, p0, Lorg/codeaurora/snapcam/filter/DDMNativeEngine;->mMonoImage:Landroid/media/Image;

    .line 93
    iput-object v0, p0, Lorg/codeaurora/snapcam/filter/DDMNativeEngine;->mBayerCamReprocessInfo:Lorg/codeaurora/snapcam/filter/DDMNativeEngine$CamReprocessInfo;

    .line 94
    iput-object v0, p0, Lorg/codeaurora/snapcam/filter/DDMNativeEngine;->mMonoCamReprocessInfo:Lorg/codeaurora/snapcam/filter/DDMNativeEngine$CamReprocessInfo;

    const/4 v0, 0x0

    .line 95
    iput v0, p0, Lorg/codeaurora/snapcam/filter/DDMNativeEngine;->mLensFocusDistance:F

    return-void
.end method

.method public setBayerImage(Landroid/media/Image;)V
    .locals 0

    .line 106
    iput-object p1, p0, Lorg/codeaurora/snapcam/filter/DDMNativeEngine;->mBayerImage:Landroid/media/Image;

    return-void
.end method

.method public setBayerLensFocusDistance(F)V
    .locals 0

    .line 103
    iput p1, p0, Lorg/codeaurora/snapcam/filter/DDMNativeEngine;->mLensFocusDistance:F

    return-void
.end method

.method public setBayerReprocessResult(Landroid/hardware/camera2/CaptureResult;)V
    .locals 1

    .line 114
    iget-object v0, p0, Lorg/codeaurora/snapcam/filter/DDMNativeEngine;->SCALE_CROP_ROTATION_REPROCESS_BLOB:Landroid/hardware/camera2/CaptureResult$Key;

    invoke-virtual {p1, v0}, Landroid/hardware/camera2/CaptureResult;->get(Landroid/hardware/camera2/CaptureResult$Key;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [B

    .line 115
    invoke-static {p1}, Lorg/codeaurora/snapcam/filter/DDMNativeEngine$CamReprocessInfo;->createCamReprocessFromBytes([B)Lorg/codeaurora/snapcam/filter/DDMNativeEngine$CamReprocessInfo;

    move-result-object p1

    iput-object p1, p0, Lorg/codeaurora/snapcam/filter/DDMNativeEngine;->mBayerCamReprocessInfo:Lorg/codeaurora/snapcam/filter/DDMNativeEngine$CamReprocessInfo;

    return-void
.end method

.method public setCamSystemCalibrationData(Lorg/codeaurora/snapcam/filter/ClearSightNativeEngine$CamSystemCalibrationData;)V
    .locals 0

    .line 83
    iput-object p1, p0, Lorg/codeaurora/snapcam/filter/DDMNativeEngine;->mCamSystemCalibrationData:Lorg/codeaurora/snapcam/filter/ClearSightNativeEngine$CamSystemCalibrationData;

    return-void
.end method

.method public setMonoImage(Landroid/media/Image;)V
    .locals 0

    .line 110
    iput-object p1, p0, Lorg/codeaurora/snapcam/filter/DDMNativeEngine;->mMonoImage:Landroid/media/Image;

    return-void
.end method

.method public setMonoReprocessResult(Landroid/hardware/camera2/CaptureResult;)V
    .locals 1

    .line 123
    iget-object v0, p0, Lorg/codeaurora/snapcam/filter/DDMNativeEngine;->SCALE_CROP_ROTATION_REPROCESS_BLOB:Landroid/hardware/camera2/CaptureResult$Key;

    invoke-virtual {p1, v0}, Landroid/hardware/camera2/CaptureResult;->get(Landroid/hardware/camera2/CaptureResult$Key;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [B

    .line 124
    invoke-static {p1}, Lorg/codeaurora/snapcam/filter/DDMNativeEngine$CamReprocessInfo;->createCamReprocessFromBytes([B)Lorg/codeaurora/snapcam/filter/DDMNativeEngine$CamReprocessInfo;

    move-result-object p1

    iput-object p1, p0, Lorg/codeaurora/snapcam/filter/DDMNativeEngine;->mMonoCamReprocessInfo:Lorg/codeaurora/snapcam/filter/DDMNativeEngine$CamReprocessInfo;

    return-void
.end method
