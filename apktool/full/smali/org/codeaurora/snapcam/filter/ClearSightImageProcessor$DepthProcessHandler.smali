.class Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor$DepthProcessHandler;
.super Landroid/os/Handler;
.source "ClearSightImageProcessor.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "DepthProcessHandler"
.end annotation


# instance fields
.field private mDDMNativeEngine:Lorg/codeaurora/snapcam/filter/DDMNativeEngine;

.field private mReprocessCaptureResult:Landroid/hardware/camera2/TotalCaptureResult;

.field final synthetic this$0:Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor;


# direct methods
.method public constructor <init>(Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor;Landroid/os/Looper;)V
    .locals 0

    .line 1317
    iput-object p1, p0, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor$DepthProcessHandler;->this$0:Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor;

    .line 1318
    invoke-direct {p0, p2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 1319
    new-instance p1, Lorg/codeaurora/snapcam/filter/DDMNativeEngine;

    invoke-direct {p1}, Lorg/codeaurora/snapcam/filter/DDMNativeEngine;-><init>()V

    iput-object p1, p0, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor$DepthProcessHandler;->mDDMNativeEngine:Lorg/codeaurora/snapcam/filter/DDMNativeEngine;

    return-void
.end method

.method private dumpCameraParam()V
    .locals 4

    .line 1425
    iget-object v0, p0, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor$DepthProcessHandler;->this$0:Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor;

    iget-object v1, p0, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor$DepthProcessHandler;->mDDMNativeEngine:Lorg/codeaurora/snapcam/filter/DDMNativeEngine;

    invoke-virtual {v1}, Lorg/codeaurora/snapcam/filter/DDMNativeEngine;->getOTPCalibration()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->getBytes()[B

    move-result-object v1

    const-string v2, "OTPdata"

    const-string v3, "txt"

    invoke-static {v0, v1, v2, v3}, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor;->access$2400(Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor;[BLjava/lang/String;Ljava/lang/String;)V

    .line 1426
    iget-object v0, p0, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor$DepthProcessHandler;->this$0:Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor;

    iget-object v1, p0, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor$DepthProcessHandler;->mDDMNativeEngine:Lorg/codeaurora/snapcam/filter/DDMNativeEngine;

    invoke-virtual {v1}, Lorg/codeaurora/snapcam/filter/DDMNativeEngine;->getBayerScaleCrop()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->getBytes()[B

    move-result-object v1

    const-string v2, "BayerScaleCrop"

    invoke-static {v0, v1, v2, v3}, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor;->access$2400(Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor;[BLjava/lang/String;Ljava/lang/String;)V

    .line 1427
    iget-object v0, p0, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor$DepthProcessHandler;->this$0:Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor;

    iget-object p0, p0, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor$DepthProcessHandler;->mDDMNativeEngine:Lorg/codeaurora/snapcam/filter/DDMNativeEngine;

    invoke-virtual {p0}, Lorg/codeaurora/snapcam/filter/DDMNativeEngine;->getMonoScaleCrop()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->getBytes()[B

    move-result-object p0

    const-string v1, "MonoScaleCrop"

    invoke-static {v0, p0, v1, v3}, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor;->access$2400(Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor;[BLjava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private generateDepthmap()V
    .locals 9

    .line 1391
    iget-object v0, p0, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor$DepthProcessHandler;->this$0:Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor;

    invoke-static {v0}, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor;->access$300(Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor;)Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor$ImageEncodeHandler;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {v0}, Landroid/os/Message;->sendToTarget()V

    const/4 v0, 0x2

    new-array v0, v0, [I

    .line 1394
    iget-object v2, p0, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor$DepthProcessHandler;->mDDMNativeEngine:Lorg/codeaurora/snapcam/filter/DDMNativeEngine;

    invoke-virtual {v2, v0}, Lorg/codeaurora/snapcam/filter/DDMNativeEngine;->getDepthMapSize([I)Z

    move-result v2

    const-string v3, "ClearSightImageProcessor"

    const/4 v4, 0x0

    if-eqz v2, :cond_2

    aget v2, v0, v1

    const/4 v5, 0x1

    aget v0, v0, v5

    .line 1397
    sget-object v5, Landroid/graphics/Bitmap$Config;->ALPHA_8:Landroid/graphics/Bitmap$Config;

    invoke-static {v2, v0, v5}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v5

    .line 1399
    invoke-virtual {v5}, Landroid/graphics/Bitmap;->getRowBytes()I

    move-result v5

    mul-int v6, v5, v0

    .line 1400
    new-array v6, v6, [B

    .line 1401
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "depthMapWidth="

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v8, " depthMapHeight="

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v8, " stride="

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v3, v7}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1403
    new-instance v7, Landroid/graphics/Rect;

    invoke-direct {v7}, Landroid/graphics/Rect;-><init>()V

    .line 1405
    iget-object v8, p0, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor$DepthProcessHandler;->mDDMNativeEngine:Lorg/codeaurora/snapcam/filter/DDMNativeEngine;

    invoke-virtual {v8, v6, v5, v7}, Lorg/codeaurora/snapcam/filter/DDMNativeEngine;->dualCameraGenerateDDM([BILandroid/graphics/Rect;)Z

    move-result v5

    if-eqz v5, :cond_1

    .line 1406
    iget-object v3, p0, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor$DepthProcessHandler;->this$0:Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor;

    invoke-static {v3}, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor;->access$2300(Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor;)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 1407
    iget-object v3, p0, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor$DepthProcessHandler;->this$0:Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor;

    invoke-static {v3, v6, v2, v0}, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor;->access$2600(Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor;[BII)V

    .line 1409
    :cond_0
    new-instance v3, Lorg/codeaurora/snapcam/filter/GDepth$DepthMap;

    invoke-direct {v3, v2, v0}, Lorg/codeaurora/snapcam/filter/GDepth$DepthMap;-><init>(II)V

    .line 1410
    iput-object v7, v3, Lorg/codeaurora/snapcam/filter/GDepth$DepthMap;->roi:Landroid/graphics/Rect;

    .line 1411
    iput-object v6, v3, Lorg/codeaurora/snapcam/filter/GDepth$DepthMap;->rawDepth:[B

    move-object v4, v3

    goto :goto_0

    :cond_1
    const-string v0, "dualCameraGenerateDDM failure"

    .line 1413
    invoke-static {v3, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    :cond_2
    const-string v0, "getDepthMapSize failure"

    .line 1416
    invoke-static {v3, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1418
    :goto_0
    iget-object v0, p0, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor$DepthProcessHandler;->this$0:Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor;

    invoke-static {v0}, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor;->access$2300(Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 1419
    invoke-direct {p0}, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor$DepthProcessHandler;->dumpCameraParam()V

    .line 1421
    :cond_3
    iget-object p0, p0, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor$DepthProcessHandler;->this$0:Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor;

    invoke-static {p0}, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor;->access$300(Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor;)Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor$ImageEncodeHandler;

    move-result-object p0

    const/16 v0, 0x9

    invoke-virtual {p0, v0, v1, v1, v4}, Landroid/os/Handler;->obtainMessage(IIILjava/lang/Object;)Landroid/os/Message;

    move-result-object p0

    invoke-virtual {p0}, Landroid/os/Message;->sendToTarget()V

    return-void
.end method

.method private registerImage(Landroid/os/Message;)V
    .locals 1

    .line 1360
    iget v0, p1, Landroid/os/Message;->arg1:I

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 1361
    :goto_0
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Landroid/media/Image;

    if-eqz v0, :cond_1

    .line 1363
    iget-object v0, p0, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor$DepthProcessHandler;->mDDMNativeEngine:Lorg/codeaurora/snapcam/filter/DDMNativeEngine;

    invoke-virtual {v0, p1}, Lorg/codeaurora/snapcam/filter/DDMNativeEngine;->setBayerImage(Landroid/media/Image;)V

    goto :goto_1

    .line 1365
    :cond_1
    iget-object v0, p0, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor$DepthProcessHandler;->mDDMNativeEngine:Lorg/codeaurora/snapcam/filter/DDMNativeEngine;

    invoke-virtual {v0, p1}, Lorg/codeaurora/snapcam/filter/DDMNativeEngine;->setMonoImage(Landroid/media/Image;)V

    .line 1368
    :goto_1
    iget-object p1, p0, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor$DepthProcessHandler;->mDDMNativeEngine:Lorg/codeaurora/snapcam/filter/DDMNativeEngine;

    invoke-virtual {p1}, Lorg/codeaurora/snapcam/filter/DDMNativeEngine;->isReadyForGenerateDepth()Z

    move-result p1

    if-eqz p1, :cond_2

    .line 1369
    invoke-direct {p0}, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor$DepthProcessHandler;->generateDepthmap()V

    :cond_2
    return-void
.end method

.method private registerReprocessResult(Landroid/os/Message;)V
    .locals 3

    .line 1375
    iget v0, p1, Landroid/os/Message;->arg1:I

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 1376
    :goto_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "registerReprocessResult bayer="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "ClearSightImageProcessor"

    invoke-static {v2, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1377
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Landroid/hardware/camera2/TotalCaptureResult;

    if-eqz v0, :cond_1

    .line 1379
    iget-object v0, p0, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor$DepthProcessHandler;->mDDMNativeEngine:Lorg/codeaurora/snapcam/filter/DDMNativeEngine;

    invoke-virtual {v0, p1}, Lorg/codeaurora/snapcam/filter/DDMNativeEngine;->setBayerReprocessResult(Landroid/hardware/camera2/CaptureResult;)V

    goto :goto_1

    .line 1381
    :cond_1
    iget-object v0, p0, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor$DepthProcessHandler;->mDDMNativeEngine:Lorg/codeaurora/snapcam/filter/DDMNativeEngine;

    invoke-virtual {v0, p1}, Lorg/codeaurora/snapcam/filter/DDMNativeEngine;->setMonoReprocessResult(Landroid/hardware/camera2/CaptureResult;)V

    .line 1384
    :goto_1
    iget-object p1, p0, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor$DepthProcessHandler;->mDDMNativeEngine:Lorg/codeaurora/snapcam/filter/DDMNativeEngine;

    invoke-virtual {p1}, Lorg/codeaurora/snapcam/filter/DDMNativeEngine;->isReadyForGenerateDepth()Z

    move-result p1

    if-eqz p1, :cond_2

    .line 1385
    invoke-direct {p0}, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor$DepthProcessHandler;->generateDepthmap()V

    :cond_2
    return-void
.end method

.method private resetParams()V
    .locals 2

    const-string v0, "ClearSightImageProcessor"

    const-string v1, "resetParams"

    .line 1351
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1352
    iget-object p0, p0, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor$DepthProcessHandler;->mDDMNativeEngine:Lorg/codeaurora/snapcam/filter/DDMNativeEngine;

    invoke-virtual {p0}, Lorg/codeaurora/snapcam/filter/DDMNativeEngine;->reset()V

    return-void
.end method

.method private setBayerLensFocusDistance(Landroid/os/Message;)V
    .locals 0

    .line 1356
    iget-object p0, p0, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor$DepthProcessHandler;->mDDMNativeEngine:Lorg/codeaurora/snapcam/filter/DDMNativeEngine;

    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Ljava/lang/Float;

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    invoke-virtual {p0, p1}, Lorg/codeaurora/snapcam/filter/DDMNativeEngine;->setBayerLensFocusDistance(F)V

    return-void
.end method

.method private setCalibrationdata(Landroid/os/Message;)V
    .locals 0

    .line 1348
    iget-object p0, p0, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor$DepthProcessHandler;->mDDMNativeEngine:Lorg/codeaurora/snapcam/filter/DDMNativeEngine;

    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Lorg/codeaurora/snapcam/filter/ClearSightNativeEngine$CamSystemCalibrationData;

    invoke-virtual {p0, p1}, Lorg/codeaurora/snapcam/filter/DDMNativeEngine;->setCamSystemCalibrationData(Lorg/codeaurora/snapcam/filter/ClearSightNativeEngine$CamSystemCalibrationData;)V

    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .locals 2

    .line 1324
    iget v0, p1, Landroid/os/Message;->what:I

    if-eqz v0, :cond_4

    const/4 v1, 0x1

    if-eq v0, v1, :cond_3

    const/4 v1, 0x4

    if-eq v0, v1, :cond_2

    const/4 v1, 0x7

    if-eq v0, v1, :cond_1

    const/16 v1, 0x8

    if-eq v0, v1, :cond_0

    goto :goto_0

    .line 1330
    :cond_0
    invoke-direct {p0, p1}, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor$DepthProcessHandler;->setBayerLensFocusDistance(Landroid/os/Message;)V

    goto :goto_0

    .line 1326
    :cond_1
    invoke-direct {p0, p1}, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor$DepthProcessHandler;->setCalibrationdata(Landroid/os/Message;)V

    goto :goto_0

    .line 1342
    :cond_2
    invoke-direct {p0, p1}, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor$DepthProcessHandler;->registerReprocessResult(Landroid/os/Message;)V

    goto :goto_0

    .line 1338
    :cond_3
    invoke-direct {p0, p1}, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor$DepthProcessHandler;->registerImage(Landroid/os/Message;)V

    goto :goto_0

    .line 1334
    :cond_4
    invoke-direct {p0}, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor$DepthProcessHandler;->resetParams()V

    :goto_0
    return-void
.end method
