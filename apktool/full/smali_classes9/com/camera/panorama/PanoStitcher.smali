.class public Lcom/camera/panorama/PanoStitcher;
.super Ljava/lang/Object;
.source "PanoStitcher.java"

# interfaces
.implements Lcom/camera/panorama/SensorFusion$OnSensorEventChanged;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/camera/panorama/PanoStitcher$IPanoStitcherListener;
    }
.end annotation


# static fields
.field public static final BufferRotate0:I = 0x0

.field public static final BufferRotate180:I = 0xb4

.field public static final BufferRotate270:I = 0x10e

.field public static final BufferRotate90:I = 0x5a

.field public static final DEFAULT_W_H_RATIO:F = 4.5f

.field public static final DataFormatNV21:I = 0x1

.field public static final DataFormatYUV420:I = 0x0

.field public static final DataFormatYUV420_888:I = 0x2

.field public static final DirectionLeftToRight:I = 0x0

.field public static final DirectionRightToLeft:I = 0x1

.field public static final DirectionUnknown:I = -0x1

.field private static final LOGTAG:Ljava/lang/String; = "PanoLib"

.field private static final PANO_SUPPORT_DEGREE:I = 0xb4

.field public static final SENSOR_ORIENTATION_LANDSCAPE:I = 0x1

.field public static final SENSOR_ORIENTATION_PORTRAIT:I = 0x0

.field public static final SENSOR_ORIENTATION_REVERSE_LANDSCAPE:I = 0x3

.field public static final SENSOR_ORIENTATION_REVERSE_PORTRAIT:I = 0x2


# instance fields
.field private iDataHeight:I

.field private iDataWidth:I

.field private iRotateRotate:I

.field private iStitchDirection:I

.field private iThumbnailAreaHeight:I

.field private iThumbnailAreaHeightDivide2:I

.field private iThumbnailAreaHeightDivide4:I

.field private iThumbnailAreaWidth:I

.field private inDataFormat:I

.field private isFileLogEnable:Z

.field private isNativeLogEnable:Z

.field private isSensorOn:Z

.field private isSystemLogEnable:Z

.field logger:Lcom/camera/panorama/FileLogger;

.field mActivity:Landroid/app/Activity;

.field private mListener:Lcom/camera/panorama/PanoStitcher$IPanoStitcherListener;

.field mNativeObj:Lcom/camera/panorama/NativeObject;

.field private mSensorFusion:Lcom/camera/panorama/SensorFusion;

.field private outDataFormat:I

.field private xStepOneDegree:F

.field private yStepOneDegree:F


# direct methods
.method public constructor <init>(Landroid/app/Activity;)V
    .locals 3

    .line 71
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, -0x1

    .line 39
    iput v0, p0, Lcom/camera/panorama/PanoStitcher;->iStitchDirection:I

    const/4 v0, 0x0

    .line 48
    iput v0, p0, Lcom/camera/panorama/PanoStitcher;->inDataFormat:I

    const/4 v1, 0x1

    .line 49
    iput v1, p0, Lcom/camera/panorama/PanoStitcher;->outDataFormat:I

    .line 52
    iput v0, p0, Lcom/camera/panorama/PanoStitcher;->iRotateRotate:I

    .line 63
    iput-boolean v0, p0, Lcom/camera/panorama/PanoStitcher;->isSensorOn:Z

    .line 65
    iput-boolean v0, p0, Lcom/camera/panorama/PanoStitcher;->isSystemLogEnable:Z

    .line 66
    iput-boolean v0, p0, Lcom/camera/panorama/PanoStitcher;->isFileLogEnable:Z

    .line 67
    iput-boolean v0, p0, Lcom/camera/panorama/PanoStitcher;->isNativeLogEnable:Z

    .line 72
    iput-object p1, p0, Lcom/camera/panorama/PanoStitcher;->mActivity:Landroid/app/Activity;

    .line 73
    new-instance v1, Lcom/camera/panorama/SensorFusion;

    invoke-direct {v1, p1}, Lcom/camera/panorama/SensorFusion;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lcom/camera/panorama/PanoStitcher;->mSensorFusion:Lcom/camera/panorama/SensorFusion;

    .line 74
    invoke-virtual {v1, p0}, Lcom/camera/panorama/SensorFusion;->setOnSensorEventListener(Lcom/camera/panorama/SensorFusion$OnSensorEventChanged;)V

    .line 75
    iget-object v1, p0, Lcom/camera/panorama/PanoStitcher;->mSensorFusion:Lcom/camera/panorama/SensorFusion;

    invoke-virtual {v1}, Lcom/camera/panorama/SensorFusion;->initListeners()V

    .line 77
    invoke-static {}, Lcom/camera/panorama/NativeObject;->getInstance()Lcom/camera/panorama/NativeObject;

    move-result-object v1

    iput-object v1, p0, Lcom/camera/panorama/PanoStitcher;->mNativeObj:Lcom/camera/panorama/NativeObject;

    .line 78
    new-instance v1, Landroid/util/DisplayMetrics;

    invoke-direct {v1}, Landroid/util/DisplayMetrics;-><init>()V

    .line 79
    invoke-virtual {p1}, Landroid/app/Activity;->getWindowManager()Landroid/view/WindowManager;

    move-result-object p1

    invoke-interface {p1}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object p1

    invoke-virtual {p1, v1}, Landroid/view/Display;->getRealMetrics(Landroid/util/DisplayMetrics;)V

    .line 80
    iget p1, v1, Landroid/util/DisplayMetrics;->widthPixels:I

    iput p1, p0, Lcom/camera/panorama/PanoStitcher;->iThumbnailAreaWidth:I

    int-to-float v1, p1

    const/high16 v2, 0x40900000    # 4.5f

    div-float/2addr v1, v2

    float-to-int v1, v1

    .line 81
    iput v1, p0, Lcom/camera/panorama/PanoStitcher;->iThumbnailAreaHeight:I

    int-to-float p1, p1

    const/high16 v2, 0x43340000    # 180.0f

    div-float/2addr p1, v2

    .line 83
    iput p1, p0, Lcom/camera/panorama/PanoStitcher;->xStepOneDegree:F

    int-to-float p1, v1

    const/high16 v1, 0x42b40000    # 90.0f

    div-float/2addr p1, v1

    .line 84
    iput p1, p0, Lcom/camera/panorama/PanoStitcher;->yStepOneDegree:F

    .line 86
    iput-boolean v0, p0, Lcom/camera/panorama/PanoStitcher;->isSystemLogEnable:Z

    .line 87
    iput-boolean v0, p0, Lcom/camera/panorama/PanoStitcher;->isFileLogEnable:Z

    return-void
.end method


# virtual methods
.method public assembleYuvObject([BIII)Lcom/camera/panorama/YuvObject;
    .locals 7

    .line 233
    new-instance v6, Lcom/camera/panorama/YuvObject;

    iget v4, p0, Lcom/camera/panorama/PanoStitcher;->inDataFormat:I

    move-object v0, v6

    move-object v1, p1

    move v2, p2

    move v3, p3

    move v5, p4

    invoke-direct/range {v0 .. v5}, Lcom/camera/panorama/YuvObject;-><init>([BIIII)V

    .line 234
    iget-boolean p1, p0, Lcom/camera/panorama/PanoStitcher;->isSensorOn:Z

    if-eqz p1, :cond_1

    .line 236
    iget-object p1, p0, Lcom/camera/panorama/PanoStitcher;->mSensorFusion:Lcom/camera/panorama/SensorFusion;

    invoke-virtual {p1}, Lcom/camera/panorama/SensorFusion;->getAxisRotation()[F

    move-result-object p1

    const/4 p2, 0x0

    .line 237
    aget p2, p1, p2

    iput p2, v6, Lcom/camera/panorama/YuvObject;->rotateAxisX:F

    .line 238
    iget p0, p0, Lcom/camera/panorama/PanoStitcher;->iStitchDirection:I

    const/4 p2, 0x1

    if-nez p0, :cond_0

    .line 240
    aget p0, p1, p2

    iput p0, v6, Lcom/camera/panorama/YuvObject;->rotateAxisY:F

    goto :goto_0

    .line 243
    :cond_0
    aget p0, p1, p2

    const/high16 p2, -0x40800000    # -1.0f

    mul-float/2addr p0, p2

    iput p0, v6, Lcom/camera/panorama/YuvObject;->rotateAxisY:F

    :goto_0
    const/4 p0, 0x2

    .line 245
    aget p0, p1, p0

    iput p0, v6, Lcom/camera/panorama/YuvObject;->rotateAxisZ:F

    :cond_1
    return-object v6
.end method

.method public getDirection()I
    .locals 0

    .line 112
    iget p0, p0, Lcom/camera/panorama/PanoStitcher;->iStitchDirection:I

    return p0
.end method

.method public getPanoResultImg()Lcom/camera/panorama/YuvObject;
    .locals 4

    .line 215
    iget-object v0, p0, Lcom/camera/panorama/PanoStitcher;->mNativeObj:Lcom/camera/panorama/NativeObject;

    invoke-virtual {v0}, Lcom/camera/panorama/NativeObject;->GetFullImg()Lcom/camera/panorama/YuvObject;

    move-result-object v0

    .line 216
    iget-boolean v1, p0, Lcom/camera/panorama/PanoStitcher;->isSystemLogEnable:Z

    const-string v2, "getResult :: "

    if-eqz v1, :cond_0

    .line 217
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Lcom/camera/panorama/YuvObject;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v3, "PanoLib"

    invoke-static {v3, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 218
    :cond_0
    iget-boolean v1, p0, Lcom/camera/panorama/PanoStitcher;->isFileLogEnable:Z

    if-eqz v1, :cond_1

    iget-object p0, p0, Lcom/camera/panorama/PanoStitcher;->logger:Lcom/camera/panorama/FileLogger;

    if-eqz p0, :cond_1

    .line 219
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Lcom/camera/panorama/YuvObject;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/camera/panorama/FileLogger;->writeLog(Ljava/lang/String;)V

    :cond_1
    return-object v0
.end method

.method public isFileLogEnable()Z
    .locals 0

    .line 318
    iget-boolean p0, p0, Lcom/camera/panorama/PanoStitcher;->isFileLogEnable:Z

    return p0
.end method

.method public isSystemLogEnable()Z
    .locals 0

    .line 313
    iget-boolean p0, p0, Lcom/camera/panorama/PanoStitcher;->isSystemLogEnable:Z

    return p0
.end method

.method public onOrientationSensorChanged(I)V
    .locals 0

    .line 297
    iget-object p0, p0, Lcom/camera/panorama/PanoStitcher;->mListener:Lcom/camera/panorama/PanoStitcher$IPanoStitcherListener;

    if-eqz p0, :cond_0

    .line 298
    invoke-interface {p0, p1}, Lcom/camera/panorama/PanoStitcher$IPanoStitcherListener;->onDeviceOrientationChanged(I)V

    :cond_0
    return-void
.end method

.method public onStitcherDirectionCallback(I)V
    .locals 0

    .line 278
    iget-object p0, p0, Lcom/camera/panorama/PanoStitcher;->mListener:Lcom/camera/panorama/PanoStitcher$IPanoStitcherListener;

    if-eqz p0, :cond_0

    .line 279
    invoke-interface {p0, p1}, Lcom/camera/panorama/PanoStitcher$IPanoStitcherListener;->onDirectionChanged(I)V

    :cond_0
    return-void
.end method

.method public release()V
    .locals 2

    .line 269
    iget-object v0, p0, Lcom/camera/panorama/PanoStitcher;->mSensorFusion:Lcom/camera/panorama/SensorFusion;

    invoke-virtual {v0}, Lcom/camera/panorama/SensorFusion;->unregisterListeners()V

    .line 270
    iget-boolean v0, p0, Lcom/camera/panorama/PanoStitcher;->isSystemLogEnable:Z

    const-string v1, "Stitcher release"

    if-eqz v0, :cond_0

    const-string v0, "PanoLib"

    .line 271
    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 272
    :cond_0
    iget-boolean v0, p0, Lcom/camera/panorama/PanoStitcher;->isFileLogEnable:Z

    if-eqz v0, :cond_1

    iget-object p0, p0, Lcom/camera/panorama/PanoStitcher;->logger:Lcom/camera/panorama/FileLogger;

    if-eqz p0, :cond_1

    .line 273
    invoke-virtual {p0, v1}, Lcom/camera/panorama/FileLogger;->writeLog(Ljava/lang/String;)V

    :cond_1
    return-void
.end method

.method public setDirection(I)V
    .locals 0

    .line 106
    iput p1, p0, Lcom/camera/panorama/PanoStitcher;->iStitchDirection:I

    .line 107
    iget-object p0, p0, Lcom/camera/panorama/PanoStitcher;->mNativeObj:Lcom/camera/panorama/NativeObject;

    invoke-virtual {p0, p1}, Lcom/camera/panorama/NativeObject;->SetDirection(I)I

    return-void
.end method

.method public setFileLogEnable(Z)V
    .locals 0

    .line 308
    iput-boolean p1, p0, Lcom/camera/panorama/PanoStitcher;->isFileLogEnable:Z

    return-void
.end method

.method public setOnPanoStitcherListener(Lcom/camera/panorama/PanoStitcher$IPanoStitcherListener;)V
    .locals 0

    .line 97
    iput-object p1, p0, Lcom/camera/panorama/PanoStitcher;->mListener:Lcom/camera/panorama/PanoStitcher$IPanoStitcherListener;

    return-void
.end method

.method public setSystemLogEnable(Z)V
    .locals 0

    .line 303
    iput-boolean p1, p0, Lcom/camera/panorama/PanoStitcher;->isSystemLogEnable:Z

    return-void
.end method

.method public startStitcher(III[IIIIIZ)Z
    .locals 32

    move-object/from16 v0, p0

    move/from16 v7, p6

    move/from16 v8, p7

    const/4 v11, 0x0

    if-nez p4, :cond_0

    return v11

    .line 131
    :cond_0
    iget-boolean v1, v0, Lcom/camera/panorama/PanoStitcher;->isFileLogEnable:Z

    if-eqz v1, :cond_1

    .line 133
    new-instance v1, Lcom/camera/panorama/FileLogger;

    invoke-direct {v1}, Lcom/camera/panorama/FileLogger;-><init>()V

    iput-object v1, v0, Lcom/camera/panorama/PanoStitcher;->logger:Lcom/camera/panorama/FileLogger;

    .line 136
    :cond_1
    iput v7, v0, Lcom/camera/panorama/PanoStitcher;->iThumbnailAreaWidth:I

    .line 137
    iput v8, v0, Lcom/camera/panorama/PanoStitcher;->iThumbnailAreaHeight:I

    shr-int/lit8 v1, v8, 0x1

    .line 138
    iput v1, v0, Lcom/camera/panorama/PanoStitcher;->iThumbnailAreaHeightDivide2:I

    shr-int/lit8 v1, v8, 0x2

    .line 139
    iput v1, v0, Lcom/camera/panorama/PanoStitcher;->iThumbnailAreaHeightDivide4:I

    int-to-float v1, v7

    const/high16 v2, 0x43340000    # 180.0f

    div-float/2addr v1, v2

    .line 141
    iput v1, v0, Lcom/camera/panorama/PanoStitcher;->xStepOneDegree:F

    int-to-float v1, v8

    const/high16 v2, 0x42b40000    # 90.0f

    div-float/2addr v1, v2

    .line 142
    iput v1, v0, Lcom/camera/panorama/PanoStitcher;->yStepOneDegree:F

    move/from16 v5, p3

    .line 144
    iput v5, v0, Lcom/camera/panorama/PanoStitcher;->inDataFormat:I

    move/from16 v9, p8

    .line 145
    iput v9, v0, Lcom/camera/panorama/PanoStitcher;->outDataFormat:I

    move/from16 v2, p1

    .line 146
    iput v2, v0, Lcom/camera/panorama/PanoStitcher;->iDataWidth:I

    move/from16 v3, p2

    .line 147
    iput v3, v0, Lcom/camera/panorama/PanoStitcher;->iDataHeight:I

    move/from16 v4, p5

    .line 148
    iput v4, v0, Lcom/camera/panorama/PanoStitcher;->iRotateRotate:I

    move/from16 v10, p9

    .line 149
    iput-boolean v10, v0, Lcom/camera/panorama/PanoStitcher;->isSensorOn:Z

    .line 151
    iget-boolean v1, v0, Lcom/camera/panorama/PanoStitcher;->isSystemLogEnable:Z

    const/4 v6, 0x5

    const/4 v12, 0x4

    const/4 v13, 0x3

    const-string v14, "Init stitch::width=%d,height=%d,rotateDegree=%d,dataFormat=%d,strides=[%d,%d,%d,%d,%d,%d],thumbW=%d,thumbH=%d,outFormat=%d,userSensor=%d"

    const/4 v15, 0x2

    const/16 v16, 0x1

    if-eqz v1, :cond_2

    .line 152
    invoke-static/range {p1 .. p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v17

    invoke-static/range {p2 .. p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v18

    invoke-static/range {p5 .. p5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v19

    invoke-static/range {p3 .. p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v20

    aget v1, p4, v11

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v21

    aget v1, p4, v16

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v22

    aget v1, p4, v15

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v23

    aget v1, p4, v13

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v24

    aget v1, p4, v12

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v25

    aget v1, p4, v6

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v26

    invoke-static/range {p6 .. p6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v27

    invoke-static/range {p7 .. p7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v28

    invoke-static/range {p8 .. p8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v29

    invoke-static/range {p9 .. p9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v30

    filled-new-array/range {v17 .. v30}, [Ljava/lang/Object;

    move-result-object v1

    invoke-static {v14, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    const-string v6, "PanoLib"

    invoke-static {v6, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 153
    :cond_2
    iget-boolean v1, v0, Lcom/camera/panorama/PanoStitcher;->isFileLogEnable:Z

    if-eqz v1, :cond_3

    iget-object v1, v0, Lcom/camera/panorama/PanoStitcher;->logger:Lcom/camera/panorama/FileLogger;

    if-eqz v1, :cond_3

    .line 154
    invoke-static/range {p1 .. p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v18

    invoke-static/range {p2 .. p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v19

    invoke-static/range {p5 .. p5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v20

    invoke-static/range {p3 .. p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v21

    aget v6, p4, v11

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v22

    aget v6, p4, v16

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v23

    aget v6, p4, v15

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v24

    aget v6, p4, v13

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v25

    aget v6, p4, v12

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v26

    const/4 v6, 0x5

    aget v6, p4, v6

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v27

    invoke-static/range {p6 .. p6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v28

    invoke-static/range {p7 .. p7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v29

    invoke-static/range {p8 .. p8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v30

    invoke-static/range {p9 .. p9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v31

    filled-new-array/range {v18 .. v31}, [Ljava/lang/Object;

    move-result-object v6

    invoke-static {v14, v6}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v1, v6}, Lcom/camera/panorama/FileLogger;->writeLog(Ljava/lang/String;)V

    .line 155
    :cond_3
    iget-object v1, v0, Lcom/camera/panorama/PanoStitcher;->mNativeObj:Lcom/camera/panorama/NativeObject;

    move/from16 v2, p1

    move/from16 v3, p2

    move/from16 v4, p5

    move/from16 v5, p3

    move-object/from16 v6, p4

    move/from16 v7, p6

    move/from16 v8, p7

    move/from16 v9, p8

    move/from16 v10, p9

    invoke-virtual/range {v1 .. v10}, Lcom/camera/panorama/NativeObject;->InitStitch(IIII[IIIII)I

    move-result v1

    .line 156
    iget-boolean v2, v0, Lcom/camera/panorama/PanoStitcher;->isSensorOn:Z

    if-eqz v2, :cond_5

    .line 158
    iget-object v2, v0, Lcom/camera/panorama/PanoStitcher;->mSensorFusion:Lcom/camera/panorama/SensorFusion;

    invoke-virtual {v2}, Lcom/camera/panorama/SensorFusion;->isRegistered()Z

    move-result v2

    if-nez v2, :cond_4

    .line 159
    iget-object v2, v0, Lcom/camera/panorama/PanoStitcher;->mSensorFusion:Lcom/camera/panorama/SensorFusion;

    invoke-virtual {v2}, Lcom/camera/panorama/SensorFusion;->initListeners()V

    .line 160
    :cond_4
    iget-object v0, v0, Lcom/camera/panorama/PanoStitcher;->mSensorFusion:Lcom/camera/panorama/SensorFusion;

    invoke-virtual {v0}, Lcom/camera/panorama/SensorFusion;->startCalculate()V

    :cond_5
    if-nez v1, :cond_6

    move/from16 v11, v16

    :cond_6
    return v11
.end method

.method public stitchImgProcess(Lcom/camera/panorama/YuvObject;)Lcom/camera/panorama/YuvObject;
    .locals 11

    .line 173
    iget-boolean v0, p0, Lcom/camera/panorama/PanoStitcher;->isSystemLogEnable:Z

    const-string v1, "before stitch :: "

    const-string v2, "PanoLib"

    if-eqz v0, :cond_0

    .line 174
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/camera/panorama/YuvObject;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 175
    :cond_0
    iget-boolean v0, p0, Lcom/camera/panorama/PanoStitcher;->isFileLogEnable:Z

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/camera/panorama/PanoStitcher;->logger:Lcom/camera/panorama/FileLogger;

    if-eqz v0, :cond_1

    .line 176
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/camera/panorama/YuvObject;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/camera/panorama/FileLogger;->writeLog(Ljava/lang/String;)V

    .line 177
    :cond_1
    iget-object v3, p0, Lcom/camera/panorama/PanoStitcher;->mNativeObj:Lcom/camera/panorama/NativeObject;

    iget-object v4, p1, Lcom/camera/panorama/YuvObject;->buffer:[B

    iget v5, p1, Lcom/camera/panorama/YuvObject;->width:I

    iget v6, p1, Lcom/camera/panorama/YuvObject;->height:I

    iget v7, p1, Lcom/camera/panorama/YuvObject;->type:I

    iget v8, p1, Lcom/camera/panorama/YuvObject;->rotateAxisX:F

    iget v9, p1, Lcom/camera/panorama/YuvObject;->rotateAxisY:F

    iget v10, p1, Lcom/camera/panorama/YuvObject;->rotateAxisZ:F

    invoke-virtual/range {v3 .. v10}, Lcom/camera/panorama/NativeObject;->StitchImg([BIIIFFF)Lcom/camera/panorama/YuvObject;

    move-result-object v0

    if-nez v0, :cond_2

    const/4 p0, 0x0

    return-object p0

    .line 180
    :cond_2
    iget-boolean v1, p0, Lcom/camera/panorama/PanoStitcher;->isSensorOn:Z

    if-eqz v1, :cond_5

    .line 182
    iget p1, p1, Lcom/camera/panorama/YuvObject;->rotateAxisX:F

    iget v1, p0, Lcom/camera/panorama/PanoStitcher;->yStepOneDegree:F

    mul-float/2addr p1, v1

    float-to-int p1, p1

    if-gez p1, :cond_3

    .line 183
    iget v1, p0, Lcom/camera/panorama/PanoStitcher;->iThumbnailAreaHeightDivide2:I

    neg-int v3, v1

    if-ge p1, v3, :cond_3

    neg-int p1, v1

    goto :goto_0

    :cond_3
    if-lez p1, :cond_4

    .line 185
    iget v1, p0, Lcom/camera/panorama/PanoStitcher;->iThumbnailAreaHeightDivide2:I

    if-le p1, v1, :cond_4

    move p1, v1

    .line 187
    :cond_4
    :goto_0
    iput p1, v0, Lcom/camera/panorama/YuvObject;->yOffset:I

    .line 189
    :cond_5
    iget p1, v0, Lcom/camera/panorama/YuvObject;->status:I

    if-nez p1, :cond_9

    .line 191
    iget p1, v0, Lcom/camera/panorama/YuvObject;->yOffset:I

    iget v1, p0, Lcom/camera/panorama/PanoStitcher;->iThumbnailAreaHeightDivide2:I

    if-le p1, v1, :cond_6

    const/16 p1, 0x66

    .line 192
    iput p1, v0, Lcom/camera/panorama/YuvObject;->status:I

    goto :goto_1

    .line 193
    :cond_6
    iget v3, p0, Lcom/camera/panorama/PanoStitcher;->iThumbnailAreaHeightDivide4:I

    if-le p1, v3, :cond_7

    const/16 p1, 0xc

    .line 194
    iput p1, v0, Lcom/camera/panorama/YuvObject;->status:I

    goto :goto_1

    :cond_7
    neg-int v1, v1

    if-ge p1, v1, :cond_8

    const/16 p1, 0x65

    .line 197
    iput p1, v0, Lcom/camera/panorama/YuvObject;->status:I

    goto :goto_1

    :cond_8
    neg-int v1, v3

    if-ge p1, v1, :cond_9

    const/16 p1, 0xb

    .line 199
    iput p1, v0, Lcom/camera/panorama/YuvObject;->status:I

    .line 201
    :cond_9
    :goto_1
    iget-boolean p1, p0, Lcom/camera/panorama/PanoStitcher;->isSystemLogEnable:Z

    const-string v1, "after stitch :: "

    if-eqz p1, :cond_a

    .line 202
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Lcom/camera/panorama/YuvObject;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v2, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 203
    :cond_a
    iget-boolean p1, p0, Lcom/camera/panorama/PanoStitcher;->isFileLogEnable:Z

    if-eqz p1, :cond_b

    iget-object p0, p0, Lcom/camera/panorama/PanoStitcher;->logger:Lcom/camera/panorama/FileLogger;

    if-eqz p0, :cond_b

    .line 204
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Lcom/camera/panorama/YuvObject;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/camera/panorama/FileLogger;->writeLog(Ljava/lang/String;)V

    :cond_b
    return-object v0
.end method

.method public stopStitcher()V
    .locals 2

    .line 255
    iget-object v0, p0, Lcom/camera/panorama/PanoStitcher;->mNativeObj:Lcom/camera/panorama/NativeObject;

    invoke-virtual {v0}, Lcom/camera/panorama/NativeObject;->UnInitStitch()I

    .line 256
    iget-boolean v0, p0, Lcom/camera/panorama/PanoStitcher;->isSystemLogEnable:Z

    const-string v1, "stopStitcher"

    if-eqz v0, :cond_0

    const-string v0, "PanoLib"

    .line 257
    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 258
    :cond_0
    iget-boolean v0, p0, Lcom/camera/panorama/PanoStitcher;->isFileLogEnable:Z

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/camera/panorama/PanoStitcher;->logger:Lcom/camera/panorama/FileLogger;

    if-eqz v0, :cond_1

    .line 259
    invoke-virtual {v0, v1}, Lcom/camera/panorama/FileLogger;->writeLog(Ljava/lang/String;)V

    .line 260
    :cond_1
    iget-object v0, p0, Lcom/camera/panorama/PanoStitcher;->logger:Lcom/camera/panorama/FileLogger;

    if-eqz v0, :cond_2

    .line 262
    invoke-virtual {v0}, Lcom/camera/panorama/FileLogger;->close()V

    const/4 v0, 0x0

    .line 263
    iput-object v0, p0, Lcom/camera/panorama/PanoStitcher;->logger:Lcom/camera/panorama/FileLogger;

    :cond_2
    return-void
.end method
