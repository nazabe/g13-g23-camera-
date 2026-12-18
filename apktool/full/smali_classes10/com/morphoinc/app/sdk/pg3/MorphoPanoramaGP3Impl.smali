.class public Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Impl;
.super Ljava/lang/Object;
.source "MorphoPanoramaGP3Impl.java"

# interfaces
.implements Lcom/morphoinc/app/sdk/MorphoPanoramaGP3;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Impl$SensorEventListenerImpl;
    }
.end annotation


# static fields
.field private static final LOG_TAG:Ljava/lang/String; = "MorphoPanoramaGP3Impl"

.field private static final STATUS_ENGINE_ATTACHED:I = 0x3

.field private static final STATUS_ENGINE_FINISHED:I = 0x5

.field private static final STATUS_ENGINE_INITED:I = 0x1

.field private static final STATUS_ENGINE_STARTED:I = 0x2

.field private static final STATUS_ENGINE_STOPED:I = 0x4


# instance fields
.field private mContext:Landroid/content/Context;

.field private mEngineInited:Z

.field private mEngineStatus:I

.field private mFrameCallback:Lcom/morphoinc/app/sdk/MorphoPanoramaGP3$OnFrameCallback;

.field private mGyroscope:Landroid/hardware/Sensor;

.field private mHandler:Landroid/os/Handler;

.field private mMorphoPanoramaGP3Thread:Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread;

.field private mParam:Lcom/morphoinc/app/sdk/InitParam;

.field private mPreviewBitmap:Landroid/graphics/Bitmap;

.field private mPreviewBitmapInit:Z

.field private mSensorEvent:Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Impl$SensorEventListenerImpl;

.field private mSensorFusion:Lcom/morphoinc/app/sdk/MorphoSensorFusion;

.field private mSensorManager:Landroid/hardware/SensorManager;

.field private mSensorThread:Landroid/os/HandlerThread;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 6
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "context"
        }
    .end annotation

    .line 63
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 42
    iput-object v0, p0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Impl;->mMorphoPanoramaGP3Thread:Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread;

    const/4 v1, 0x0

    .line 47
    iput-boolean v1, p0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Impl;->mPreviewBitmapInit:Z

    .line 50
    iput-object v0, p0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Impl;->mGyroscope:Landroid/hardware/Sensor;

    .line 51
    iput-object v0, p0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Impl;->mSensorThread:Landroid/os/HandlerThread;

    .line 52
    iput-object v0, p0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Impl;->mSensorEvent:Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Impl$SensorEventListenerImpl;

    .line 53
    iput-boolean v1, p0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Impl;->mEngineInited:Z

    .line 55
    iput v1, p0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Impl;->mEngineStatus:I

    .line 64
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Manufacturer----->"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v2, Landroid/os/Build;->MANUFACTURER:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v2, "MORPHO"

    invoke-static {v2, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const-string v0, "GP3_AAR_VERSION----->V1.0.6_20220620"

    .line 65
    invoke-static {v2, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const-string v0, "new MorphoPanoramaGP3Impl(Context context)"

    const-string v2, "MorphoPanoramaGP3Impl"

    .line 66
    invoke-static {v2, v0}, Lcom/morphoinc/app/LogFilter;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 67
    iget-object v0, p0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Impl;->mMorphoPanoramaGP3Thread:Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread;

    if-nez v0, :cond_0

    .line 68
    new-instance v0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread;

    invoke-direct {v0}, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread;-><init>()V

    iput-object v0, p0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Impl;->mMorphoPanoramaGP3Thread:Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread;

    .line 69
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 71
    :cond_0
    iput-object p1, p0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Impl;->mContext:Landroid/content/Context;

    const-string v0, "sensor"

    .line 72
    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/hardware/SensorManager;

    iput-object p1, p0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Impl;->mSensorManager:Landroid/hardware/SensorManager;

    .line 73
    new-instance p1, Landroid/os/HandlerThread;

    const-string v0, "SensorThread"

    invoke-direct {p1, v0}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    iput-object p1, p0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Impl;->mSensorThread:Landroid/os/HandlerThread;

    .line 74
    invoke-virtual {p1}, Landroid/os/HandlerThread;->start()V

    .line 75
    new-instance p1, Landroid/os/Handler;

    iget-object v0, p0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Impl;->mSensorThread:Landroid/os/HandlerThread;

    invoke-virtual {v0}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-direct {p1, v0}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object p1, p0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Impl;->mHandler:Landroid/os/Handler;

    .line 76
    new-instance p1, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Impl$SensorEventListenerImpl;

    invoke-direct {p1, p0}, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Impl$SensorEventListenerImpl;-><init>(Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Impl;)V

    iput-object p1, p0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Impl;->mSensorEvent:Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Impl$SensorEventListenerImpl;

    .line 77
    iget-object p1, p0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Impl;->mSensorManager:Landroid/hardware/SensorManager;

    const/4 v0, -0x1

    invoke-virtual {p1, v0}, Landroid/hardware/SensorManager;->getSensorList(I)Ljava/util/List;

    move-result-object p1

    .line 78
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_1
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/hardware/Sensor;

    .line 79
    sget-object v3, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v0}, Landroid/hardware/Sensor;->getType()I

    move-result v4

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    filled-new-array {v4}, [Ljava/lang/Object;

    move-result-object v4

    const-string v5, "sensor.getType() --> %d"

    invoke-static {v3, v5, v4}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/morphoinc/app/LogFilter;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 80
    invoke-virtual {v0}, Landroid/hardware/Sensor;->getType()I

    move-result v0

    const/4 v3, 0x4

    if-ne v0, v3, :cond_1

    .line 81
    iget-object v0, p0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Impl;->mSensorManager:Landroid/hardware/SensorManager;

    invoke-virtual {v0, v3}, Landroid/hardware/SensorManager;->getDefaultSensor(I)Landroid/hardware/Sensor;

    move-result-object v0

    iput-object v0, p0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Impl;->mGyroscope:Landroid/hardware/Sensor;

    goto :goto_0

    .line 84
    :cond_2
    iput v1, p0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Impl;->mEngineStatus:I

    return-void
.end method

.method static synthetic access$000(Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Impl;Landroid/hardware/SensorEvent;)V
    .locals 0

    .line 39
    invoke-direct {p0, p1}, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Impl;->setSensorData(Landroid/hardware/SensorEvent;)V

    return-void
.end method

.method private getDirection()I
    .locals 0

    .line 404
    iget-object p0, p0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Impl;->mMorphoPanoramaGP3Thread:Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread;

    invoke-virtual {p0}, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread;->getDirection()I

    move-result p0

    return p0
.end method

.method private registGravitySensorListener()V
    .locals 4

    .line 462
    iget-object v0, p0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Impl;->mGyroscope:Landroid/hardware/Sensor;

    if-eqz v0, :cond_0

    iget-object v1, p0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Impl;->mSensorManager:Landroid/hardware/SensorManager;

    if-eqz v1, :cond_0

    .line 463
    iget-object v2, p0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Impl;->mSensorEvent:Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Impl$SensorEventListenerImpl;

    const/4 v3, 0x0

    iget-object p0, p0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Impl;->mHandler:Landroid/os/Handler;

    invoke-virtual {v1, v2, v0, v3, p0}, Landroid/hardware/SensorManager;->registerListener(Landroid/hardware/SensorEventListener;Landroid/hardware/Sensor;ILandroid/os/Handler;)Z

    :cond_0
    return-void
.end method

.method private saveYUV([B)V
    .locals 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "data"
        }
    .end annotation

    const-string p0, "\u4fdd\u5b58YUV"

    const-string v0, "eric"

    .line 257
    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 259
    new-instance p0, Ljava/io/File;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "/storage/emulated/0/DCIM/"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v2, ".yuv"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 260
    invoke-virtual {p0}, Ljava/io/File;->exists()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 261
    invoke-virtual {p0}, Ljava/io/File;->delete()Z

    .line 264
    :cond_0
    :try_start_0
    new-instance v1, Ljava/io/FileOutputStream;

    invoke-direct {v1, p0}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    .line 265
    invoke-virtual {v1, p1}, Ljava/io/FileOutputStream;->write([B)V

    .line 266
    invoke-virtual {v1}, Ljava/io/FileOutputStream;->flush()V

    .line 267
    invoke-virtual {v1}, Ljava/io/FileOutputStream;->close()V

    const-string p0, "YUV\u5df2\u7ecf\u4fdd\u5b58"

    .line 268
    invoke-static {v0, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catch Ljava/io/FileNotFoundException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    const-string p1, "YUV\u4fdd\u5b58\u5931\u8d252"

    .line 274
    invoke-static {v0, p1, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_0

    :catch_1
    move-exception p0

    const-string p1, "YUV\u4fdd\u5b58\u5931\u8d25"

    .line 271
    invoke-static {v0, p1, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_0
    return-void
.end method

.method private setSensorData(Landroid/hardware/SensorEvent;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "event"
        }
    .end annotation

    .line 408
    iget-object v0, p0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Impl;->mGyroscope:Landroid/hardware/Sensor;

    if-eqz v0, :cond_0

    iget-object p0, p0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Impl;->mSensorFusion:Lcom/morphoinc/app/sdk/MorphoSensorFusion;

    if-eqz p0, :cond_0

    .line 409
    invoke-virtual {p0, p1}, Lcom/morphoinc/app/sdk/MorphoSensorFusion;->setSensorData(Landroid/hardware/SensorEvent;)V

    :cond_0
    return-void
.end method

.method private setSensorFusionValue()V
    .locals 8

    .line 414
    iget-object v0, p0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Impl;->mSensorFusion:Lcom/morphoinc/app/sdk/MorphoSensorFusion;

    if-eqz v0, :cond_4

    iget-object v1, p0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Impl;->mParam:Lcom/morphoinc/app/sdk/InitParam;

    iget v1, v1, Lcom/morphoinc/app/sdk/InitParam;->sensor_mode:I

    if-eqz v1, :cond_4

    .line 415
    invoke-virtual {v0}, Lcom/morphoinc/app/sdk/MorphoSensorFusion;->createSensorMatrix()I

    move-result v0

    const-string v1, "MorphoPanoramaGP3Impl"

    if-eqz v0, :cond_0

    .line 417
    sget-object v2, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    const-string v3, "SensorFusion.getSensorMatrix error ret:0x%08X"

    invoke-static {v2, v3, v0}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/morphoinc/app/LogFilter;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 419
    :cond_0
    iget-object v0, p0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Impl;->mSensorFusion:Lcom/morphoinc/app/sdk/MorphoSensorFusion;

    invoke-virtual {v0}, Lcom/morphoinc/app/sdk/MorphoSensorFusion;->getData()Ljava/util/ArrayList;

    move-result-object v0

    .line 421
    iget-object v2, p0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Impl;->mParam:Lcom/morphoinc/app/sdk/InitParam;

    iget v2, v2, Lcom/morphoinc/app/sdk/InitParam;->sensor_mode:I

    const/4 v3, 0x1

    if-eq v2, v3, :cond_2

    const/4 v4, 0x2

    if-ne v2, v4, :cond_1

    goto :goto_0

    :cond_1
    const/4 v4, 0x5

    if-ne v2, v4, :cond_3

    const/4 v2, 0x3

    .line 432
    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/ArrayList;

    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v4

    if-lez v4, :cond_3

    .line 435
    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/ArrayList;

    sub-int/2addr v4, v3

    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/morphoinc/core/MorphoSensorFusion$SensorData;

    .line 436
    iget-object v2, p0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Impl;->mMorphoPanoramaGP3Thread:Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread;

    iget-object v0, v0, Lcom/morphoinc/core/MorphoSensorFusion$SensorData;->mValues:[D

    invoke-virtual {v2, v0}, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread;->setRotationVector([D)I

    move-result v0

    if-eqz v0, :cond_3

    .line 438
    sget-object v2, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    const-string v3, "MorphoPanoramaGP3.setRotationVector error ret:0x%08X"

    invoke-static {v2, v3, v0}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/morphoinc/app/LogFilter;->e(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_1

    .line 422
    :cond_2
    :goto_0
    iget-object v2, p0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Impl;->mMorphoPanoramaGP3Thread:Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread;

    invoke-virtual {v2}, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread;->getAttachCount()J

    move-result-wide v2

    const/4 v4, 0x0

    .line 423
    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/ArrayList;

    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v5

    if-lez v5, :cond_3

    const-wide/16 v6, 0x0

    cmp-long v2, v2, v6

    if-lez v2, :cond_3

    .line 425
    iget-object v2, p0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Impl;->mMorphoPanoramaGP3Thread:Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread;

    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/ArrayList;

    new-array v3, v5, [Lcom/morphoinc/core/MorphoSensorFusion$SensorData;

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/morphoinc/core/MorphoSensorFusion$SensorData;

    invoke-virtual {v2, v0}, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread;->setGyroscopeData([Lcom/morphoinc/core/MorphoSensorFusion$SensorData;)I

    move-result v0

    if-eqz v0, :cond_3

    .line 428
    sget-object v2, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    const-string v3, "MorphoPanoramaGP3.setGyroscopeData error ret:0x%08X"

    invoke-static {v2, v3, v0}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/morphoinc/app/LogFilter;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 442
    :cond_3
    :goto_1
    iget-object p0, p0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Impl;->mSensorFusion:Lcom/morphoinc/app/sdk/MorphoSensorFusion;

    invoke-virtual {p0}, Lcom/morphoinc/app/sdk/MorphoSensorFusion;->clearData()V

    :cond_4
    return-void
.end method

.method private unregistGravitySensorListener()V
    .locals 1

    .line 468
    iget-object v0, p0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Impl;->mGyroscope:Landroid/hardware/Sensor;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Impl;->mSensorManager:Landroid/hardware/SensorManager;

    if-eqz v0, :cond_0

    .line 470
    :try_start_0
    iget-object p0, p0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Impl;->mSensorEvent:Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Impl$SensorEventListenerImpl;

    invoke-virtual {v0, p0}, Landroid/hardware/SensorManager;->unregisterListener(Landroid/hardware/SensorEventListener;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    .line 472
    invoke-virtual {p0}, Ljava/lang/Exception;->printStackTrace()V

    :cond_0
    :goto_0
    return-void
.end method


# virtual methods
.method public attach(Lcom/morphoinc/app/sdk/CaptureImage;[D[I)I
    .locals 23
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "captureImage",
            "cur_center",
            "attach_status"
        }
    .end annotation

    move-object/from16 v0, p0

    .line 205
    iget v1, v0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Impl;->mEngineStatus:I

    const v2, -0x7ffffffe

    const/4 v3, 0x2

    if-ge v1, v3, :cond_0

    return v2

    .line 208
    :cond_0
    iget-object v1, v0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Impl;->mMorphoPanoramaGP3Thread:Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread;

    if-nez v1, :cond_1

    return v2

    .line 211
    :cond_1
    iget-object v1, v0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Impl;->mGyroscope:Landroid/hardware/Sensor;

    if-eqz v1, :cond_2

    .line 212
    invoke-direct/range {p0 .. p0}, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Impl;->setSensorFusionValue()V

    .line 216
    :cond_2
    invoke-virtual/range {p1 .. p1}, Lcom/morphoinc/app/sdk/CaptureImage;->getByteBuffer()[Ljava/nio/ByteBuffer;

    move-result-object v1

    .line 217
    invoke-virtual/range {p1 .. p1}, Lcom/morphoinc/app/sdk/CaptureImage;->getRowStride()[I

    move-result-object v2

    .line 218
    invoke-virtual/range {p1 .. p1}, Lcom/morphoinc/app/sdk/CaptureImage;->getPixelStride()[I

    move-result-object v4

    if-nez v1, :cond_3

    const/high16 v0, -0x40000000    # -2.0f

    return v0

    .line 224
    :cond_3
    iget-object v5, v0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Impl;->mParam:Lcom/morphoinc/app/sdk/InitParam;

    iget v5, v5, Lcom/morphoinc/app/sdk/InitParam;->preview_img_width:I

    const/4 v6, 0x1

    const-string v7, "MorphoPanoramaGP3Impl"

    if-lez v5, :cond_5

    .line 225
    iget-boolean v5, v0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Impl;->mPreviewBitmapInit:Z

    if-nez v5, :cond_5

    .line 226
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "InitParam---->"

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v8, v0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Impl;->mParam:Lcom/morphoinc/app/sdk/InitParam;

    invoke-virtual {v8}, Lcom/morphoinc/app/sdk/InitParam;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v7, v5}, Lcom/morphoinc/app/LogFilter;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 227
    iget-object v5, v0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Impl;->mParam:Lcom/morphoinc/app/sdk/InitParam;

    iget v8, v5, Lcom/morphoinc/app/sdk/InitParam;->preview_img_width:I

    iget v5, v5, Lcom/morphoinc/app/sdk/InitParam;->preview_img_height:I

    sget-object v9, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v8, v5, v9}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v5

    iput-object v5, v0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Impl;->mPreviewBitmap:Landroid/graphics/Bitmap;

    const-string v5, "mPreviewBitmap created"

    .line 229
    invoke-static {v7, v5}, Lcom/morphoinc/app/LogFilter;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 230
    iget-object v5, v0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Impl;->mMorphoPanoramaGP3Thread:Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread;

    iget-object v8, v0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Impl;->mParam:Lcom/morphoinc/app/sdk/InitParam;

    iget v9, v8, Lcom/morphoinc/app/sdk/InitParam;->preview_img_width:I

    iget v8, v8, Lcom/morphoinc/app/sdk/InitParam;->preview_img_height:I

    iget-object v10, v0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Impl;->mPreviewBitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v5, v9, v8, v10}, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread;->setPreviewImageSize(IILandroid/graphics/Bitmap;)I

    move-result v5

    if-eqz v5, :cond_4

    .line 232
    sget-object v8, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    filled-new-array {v5}, [Ljava/lang/Object;

    move-result-object v5

    const-string v9, "Failed to setPreviewImage, error code = 0x%08X"

    invoke-static {v8, v9, v5}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    invoke-static {v7, v5}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 234
    :cond_4
    iput-boolean v6, v0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Impl;->mPreviewBitmapInit:Z

    .line 238
    :cond_5
    sget-boolean v5, Lcom/morphoinc/app/LogFilter;->I:Z

    if-eqz v5, :cond_6

    iget-boolean v5, v0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Impl;->mPreviewBitmapInit:Z

    if-nez v5, :cond_6

    .line 239
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "attach image size ---->width:"

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual/range {p1 .. p1}, Lcom/morphoinc/app/sdk/CaptureImage;->getWidth()I

    move-result v8

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v8, ", height:"

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual/range {p1 .. p1}, Lcom/morphoinc/app/sdk/CaptureImage;->getHeight()I

    move-result v8

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v7, v5}, Lcom/morphoinc/app/LogFilter;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 241
    :cond_6
    iget-object v8, v0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Impl;->mMorphoPanoramaGP3Thread:Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread;

    const/4 v5, 0x0

    aget-object v9, v1, v5

    aget-object v10, v1, v6

    aget-object v11, v1, v3

    aget v12, v2, v5

    aget v13, v2, v6

    aget v14, v2, v3

    aget v15, v4, v5

    aget v16, v4, v6

    aget v17, v4, v3

    const/16 v18, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    move-object/from16 v19, p2

    move-object/from16 v22, p3

    invoke-virtual/range {v8 .. v22}, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread;->attach(Ljava/nio/ByteBuffer;Ljava/nio/ByteBuffer;Ljava/nio/ByteBuffer;IIIIIILcom/morphoinc/core/SensorInfoManager;[DLandroid/content/Context;Ljava/lang/Object;[I)I

    move-result v1

    if-eqz v1, :cond_7

    .line 244
    sget-object v2, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v3

    const-string v4, "MorphoPanoramaGP3.attach ret:0x%08X"

    invoke-static {v2, v4, v3}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v7, v2}, Lcom/morphoinc/app/LogFilter;->d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_7
    if-nez v1, :cond_8

    .line 249
    iget-object v1, v0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Impl;->mFrameCallback:Lcom/morphoinc/app/sdk/MorphoPanoramaGP3$OnFrameCallback;

    iget-object v2, v0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Impl;->mPreviewBitmap:Landroid/graphics/Bitmap;

    iget-object v3, v0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Impl;->mParam:Lcom/morphoinc/app/sdk/InitParam;

    iget v4, v3, Lcom/morphoinc/app/sdk/InitParam;->preview_img_width:I

    iget v3, v3, Lcom/morphoinc/app/sdk/InitParam;->preview_img_height:I

    invoke-interface {v1, v2, v4, v3}, Lcom/morphoinc/app/sdk/MorphoPanoramaGP3$OnFrameCallback;->onPreviewUpdate(Landroid/graphics/Bitmap;II)V

    .line 251
    :cond_8
    iget-object v1, v0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Impl;->mFrameCallback:Lcom/morphoinc/app/sdk/MorphoPanoramaGP3$OnFrameCallback;

    invoke-direct/range {p0 .. p0}, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Impl;->getDirection()I

    move-result v2

    invoke-interface {v1, v2}, Lcom/morphoinc/app/sdk/MorphoPanoramaGP3$OnFrameCallback;->onDirectionUpdate(I)V

    const/4 v1, 0x3

    .line 252
    iput v1, v0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Impl;->mEngineStatus:I

    return v5
.end method

.method public finish()I
    .locals 6

    .line 346
    iget v0, p0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Impl;->mEngineStatus:I

    const/4 v1, 0x4

    const v2, -0x7ffffffe

    if-ge v0, v1, :cond_0

    return v2

    .line 349
    :cond_0
    iget-object v0, p0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Impl;->mMorphoPanoramaGP3Thread:Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread;

    if-nez v0, :cond_1

    return v2

    .line 352
    :cond_1
    iget-object v0, p0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Impl;->mPreviewBitmap:Landroid/graphics/Bitmap;

    const/4 v1, 0x0

    const-string v2, "MorphoPanoramaGP3Impl"

    if-eqz v0, :cond_2

    .line 353
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->recycle()V

    .line 354
    iput-object v1, p0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Impl;->mPreviewBitmap:Landroid/graphics/Bitmap;

    const-string v0, "mPreviewBitmap.recycle() and set null"

    .line 355
    invoke-static {v2, v0}, Lcom/morphoinc/app/LogFilter;->i(Ljava/lang/String;Ljava/lang/String;)V

    :cond_2
    const-string v0, "finish"

    .line 357
    invoke-static {v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 359
    iget-object v0, p0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Impl;->mMorphoPanoramaGP3Thread:Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread;

    invoke-virtual {v0}, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread;->deleteNativeOutputInfo()I

    move-result v0

    if-eqz v0, :cond_3

    .line 361
    sget-object v3, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    const-string v4, "MorphoPanoramaGP3.deleteNativeOutputInfo ret:0x%08X"

    invoke-static {v3, v4, v0}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Lcom/morphoinc/app/LogFilter;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 364
    :cond_3
    iget-object v0, p0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Impl;->mMorphoPanoramaGP3Thread:Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread;

    const/4 v3, 0x1

    invoke-virtual {v0, v3}, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread;->finish(Z)I

    move-result v0

    if-eqz v0, :cond_4

    .line 366
    sget-object v3, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    filled-new-array {v4}, [Ljava/lang/Object;

    move-result-object v4

    const-string v5, "MorphoPanoramaGP3.finish ret:0x%08X"

    invoke-static {v3, v5, v4}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/morphoinc/app/LogFilter;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 368
    :cond_4
    iget-object v3, p0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Impl;->mGyroscope:Landroid/hardware/Sensor;

    if-eqz v3, :cond_5

    .line 369
    iget-object v3, p0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Impl;->mSensorFusion:Lcom/morphoinc/app/sdk/MorphoSensorFusion;

    invoke-virtual {v3}, Lcom/morphoinc/app/sdk/MorphoSensorFusion;->release()V

    .line 370
    iput-object v1, p0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Impl;->mSensorFusion:Lcom/morphoinc/app/sdk/MorphoSensorFusion;

    .line 371
    invoke-direct {p0}, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Impl;->unregistGravitySensorListener()V

    .line 374
    :cond_5
    iget-object v3, p0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Impl;->mMorphoPanoramaGP3Thread:Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread;

    invoke-virtual {v3}, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread;->terminate()V

    .line 375
    iput-object v1, p0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Impl;->mMorphoPanoramaGP3Thread:Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread;

    .line 378
    :try_start_0
    iget-object v1, p0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Impl;->mSensorThread:Landroid/os/HandlerThread;

    invoke-virtual {v1}, Landroid/os/HandlerThread;->quitSafely()Z

    .line 379
    iget-object v1, p0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Impl;->mSensorThread:Landroid/os/HandlerThread;

    invoke-virtual {v1}, Landroid/os/HandlerThread;->interrupt()V

    .line 380
    iget-object v1, p0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Impl;->mHandler:Landroid/os/Handler;

    invoke-virtual {v1}, Landroid/os/Handler;->getLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-virtual {v1}, Landroid/os/Looper;->quitSafely()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v1

    .line 382
    invoke-virtual {v1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Lcom/morphoinc/app/LogFilter;->e(Ljava/lang/String;Ljava/lang/String;)V

    :goto_0
    const/4 v1, 0x0

    .line 385
    iput-boolean v1, p0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Impl;->mEngineInited:Z

    .line 386
    iput-boolean v1, p0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Impl;->mPreviewBitmapInit:Z

    const/4 v1, 0x5

    .line 387
    iput v1, p0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Impl;->mEngineStatus:I

    return v0
.end method

.method public getOutputImageSize([I)I
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "output_size"
        }
    .end annotation

    .line 399
    iget-object p0, p0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Impl;->mMorphoPanoramaGP3Thread:Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread;

    invoke-virtual {p0, p1}, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread;->getOutputImageSize([I)I

    move-result p0

    return p0
.end method

.method public getVersion()Ljava/lang/String;
    .locals 0

    .line 393
    iget-object p0, p0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Impl;->mMorphoPanoramaGP3Thread:Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread;

    invoke-virtual {p0}, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread;->getVersion()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public init(Lcom/morphoinc/app/sdk/InitParam;Lcom/morphoinc/app/sdk/MorphoPanoramaGP3$OnFrameCallback;)I
    .locals 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "param",
            "frameCallback"
        }
    .end annotation

    .line 88
    iget-object v0, p0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Impl;->mFrameCallback:Lcom/morphoinc/app/sdk/MorphoPanoramaGP3$OnFrameCallback;

    if-nez v0, :cond_0

    .line 89
    iput-object p2, p0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Impl;->mFrameCallback:Lcom/morphoinc/app/sdk/MorphoPanoramaGP3$OnFrameCallback;

    .line 91
    :cond_0
    iget-object p2, p0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Impl;->mMorphoPanoramaGP3Thread:Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread;

    if-nez p2, :cond_1

    .line 92
    new-instance p2, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread;

    invoke-direct {p2}, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread;-><init>()V

    iput-object p2, p0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Impl;->mMorphoPanoramaGP3Thread:Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread;

    .line 93
    invoke-virtual {p2}, Ljava/lang/Thread;->start()V

    .line 95
    :cond_1
    iput-object p1, p0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Impl;->mParam:Lcom/morphoinc/app/sdk/InitParam;

    const/4 p2, 0x0

    .line 97
    iput p2, p1, Lcom/morphoinc/app/sdk/InitParam;->preview_img_width:I

    .line 98
    iput p2, p1, Lcom/morphoinc/app/sdk/InitParam;->preview_img_height:I

    .line 100
    iget-object v0, p0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Impl;->mGyroscope:Landroid/hardware/Sensor;

    const-string v1, "MorphoPanoramaGP3Impl"

    const/4 v2, 0x1

    if-eqz v0, :cond_7

    .line 101
    iget-object v0, p0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Impl;->mSensorFusion:Lcom/morphoinc/app/sdk/MorphoSensorFusion;

    if-nez v0, :cond_2

    .line 102
    new-instance v0, Lcom/morphoinc/app/sdk/MorphoSensorFusion;

    invoke-direct {v0}, Lcom/morphoinc/app/sdk/MorphoSensorFusion;-><init>()V

    iput-object v0, p0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Impl;->mSensorFusion:Lcom/morphoinc/app/sdk/MorphoSensorFusion;

    .line 104
    :cond_2
    invoke-direct {p0}, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Impl;->registGravitySensorListener()V

    .line 106
    iget-object v0, p0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Impl;->mParam:Lcom/morphoinc/app/sdk/InitParam;

    iget v0, v0, Lcom/morphoinc/app/sdk/InitParam;->sensor_mode:I

    if-eqz v0, :cond_6

    if-eq v0, v2, :cond_5

    const/4 v3, 0x2

    if-eq v0, v3, :cond_4

    const/4 p2, 0x3

    if-eq v0, p2, :cond_3

    goto :goto_0

    .line 119
    :cond_3
    iget-object p2, p0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Impl;->mSensorFusion:Lcom/morphoinc/app/sdk/MorphoSensorFusion;

    const/4 v0, 0x4

    invoke-virtual {p2, v0}, Lcom/morphoinc/app/sdk/MorphoSensorFusion;->setMode(I)I

    goto :goto_0

    .line 115
    :cond_4
    iget-object v0, p0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Impl;->mSensorFusion:Lcom/morphoinc/app/sdk/MorphoSensorFusion;

    invoke-virtual {v0, v2}, Lcom/morphoinc/app/sdk/MorphoSensorFusion;->setMode(I)I

    .line 116
    iget-object v0, p0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Impl;->mSensorFusion:Lcom/morphoinc/app/sdk/MorphoSensorFusion;

    invoke-virtual {v0, p2}, Lcom/morphoinc/app/sdk/MorphoSensorFusion;->setCalibrated(Z)V

    goto :goto_0

    .line 111
    :cond_5
    iget-object p2, p0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Impl;->mSensorFusion:Lcom/morphoinc/app/sdk/MorphoSensorFusion;

    invoke-virtual {p2, v2}, Lcom/morphoinc/app/sdk/MorphoSensorFusion;->setMode(I)I

    .line 112
    iget-object p2, p0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Impl;->mSensorFusion:Lcom/morphoinc/app/sdk/MorphoSensorFusion;

    invoke-virtual {p2, v2}, Lcom/morphoinc/app/sdk/MorphoSensorFusion;->setCalibrated(Z)V

    goto :goto_0

    .line 108
    :cond_6
    iget-object p2, p0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Impl;->mSensorFusion:Lcom/morphoinc/app/sdk/MorphoSensorFusion;

    const/4 v0, -0x1

    invoke-virtual {p2, v0}, Lcom/morphoinc/app/sdk/MorphoSensorFusion;->setMode(I)I

    .line 122
    :goto_0
    iget-object p2, p0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Impl;->mSensorFusion:Lcom/morphoinc/app/sdk/MorphoSensorFusion;

    iget-object v0, p0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Impl;->mParam:Lcom/morphoinc/app/sdk/InitParam;

    iget v0, v0, Lcom/morphoinc/app/sdk/InitParam;->sensor_rotation:I

    invoke-virtual {p2, v0}, Lcom/morphoinc/app/sdk/MorphoSensorFusion;->setRotation(I)I

    move-result p2

    if-eqz p2, :cond_8

    .line 124
    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    filled-new-array {p2}, [Ljava/lang/Object;

    move-result-object p2

    const-string v3, "SensorFusion.setRotation error ret:0x%08X"

    invoke-static {v0, v3, p2}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    invoke-static {v1, p2}, Lcom/morphoinc/app/LogFilter;->e(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_1

    .line 127
    :cond_7
    iput p2, p1, Lcom/morphoinc/app/sdk/InitParam;->sensor_mode:I

    .line 130
    :cond_8
    :goto_1
    iget-object p2, p0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Impl;->mMorphoPanoramaGP3Thread:Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread;

    invoke-virtual {p2}, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread;->createNativeOutputInfo()I

    move-result p2

    if-eqz p2, :cond_9

    return p2

    .line 135
    :cond_9
    iget-object p2, p0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Impl;->mPreviewBitmap:Landroid/graphics/Bitmap;

    if-eqz p2, :cond_a

    .line 136
    invoke-virtual {p2}, Landroid/graphics/Bitmap;->recycle()V

    const/4 p2, 0x0

    .line 137
    iput-object p2, p0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Impl;->mPreviewBitmap:Landroid/graphics/Bitmap;

    const-string p2, "mPreviewBitmap.recycle() and set null"

    .line 138
    invoke-static {v1, p2}, Lcom/morphoinc/app/LogFilter;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 141
    :cond_a
    iget-object p2, p0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Impl;->mMorphoPanoramaGP3Thread:Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread;

    invoke-virtual {p2, p1}, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread;->initialize(Lcom/morphoinc/app/sdk/InitParam;)I

    move-result p2

    if-eqz p2, :cond_b

    .line 143
    sget-object p0, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    const-string v2, "MorphoPanoramaGP3.initialize error ret:0x%08X"

    invoke-static {p0, v2, v0}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Lcom/morphoinc/app/LogFilter;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 144
    invoke-virtual {p1}, Lcom/morphoinc/app/sdk/InitParam;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Lcom/morphoinc/app/LogFilter;->e(Ljava/lang/String;Ljava/lang/String;)V

    return p2

    .line 148
    :cond_b
    iget-object v0, p0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Impl;->mMorphoPanoramaGP3Thread:Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread;

    invoke-virtual {v0, v2}, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread;->setAttachEnabled(Z)V

    .line 150
    iget-object v0, p0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Impl;->mMorphoPanoramaGP3Thread:Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread;

    iget-object p1, p1, Lcom/morphoinc/app/sdk/InitParam;->input_format:Ljava/lang/String;

    invoke-virtual {v0, p1}, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread;->setInputImageFormat(Ljava/lang/String;)I

    .line 152
    iput-boolean v2, p0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Impl;->mEngineInited:Z

    .line 153
    iput v2, p0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Impl;->mEngineStatus:I

    return p2
.end method

.method public start()I
    .locals 4

    .line 159
    iget v0, p0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Impl;->mEngineStatus:I

    const/4 v1, 0x1

    const v2, -0x7ffffffe

    if-ge v0, v1, :cond_0

    return v2

    .line 162
    :cond_0
    iget-object v0, p0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Impl;->mMorphoPanoramaGP3Thread:Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread;

    if-nez v0, :cond_1

    return v2

    .line 195
    :cond_1
    iget-object v1, p0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Impl;->mParam:Lcom/morphoinc/app/sdk/InitParam;

    iget v2, v1, Lcom/morphoinc/app/sdk/InitParam;->input_width:I

    iget v1, v1, Lcom/morphoinc/app/sdk/InitParam;->input_height:I

    invoke-virtual {v0, v2, v1}, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread;->start(II)I

    move-result v0

    if-eqz v0, :cond_2

    .line 197
    sget-object v1, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    const-string v3, "MorphoPanoramaGP3.start ret:0x%08X"

    invoke-static {v1, v3, v2}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "MorphoPanoramaGP3Impl"

    invoke-static {v2, v1}, Lcom/morphoinc/app/LogFilter;->e(Ljava/lang/String;Ljava/lang/String;)V

    :cond_2
    const/4 v1, 0x2

    .line 199
    iput v1, p0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Impl;->mEngineStatus:I

    return v0
.end method

.method public stop(Lcom/morphoinc/app/sdk/MorphoPanoramaGP3$OnResultCallback;)I
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "resultCallback"
        }
    .end annotation

    const/4 v0, 0x1

    const-wide/16 v1, 0x0

    .line 281
    invoke-virtual {p0, p1, v0, v1, v2}, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Impl;->stop(Lcom/morphoinc/app/sdk/MorphoPanoramaGP3$OnResultCallback;ID)I

    move-result p0

    return p0
.end method

.method public stop(Lcom/morphoinc/app/sdk/MorphoPanoramaGP3$OnResultCallback;D)I
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "resultCallback",
            "degree"
        }
    .end annotation

    const/4 v0, 0x1

    .line 286
    invoke-virtual {p0, p1, v0, p2, p3}, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Impl;->stop(Lcom/morphoinc/app/sdk/MorphoPanoramaGP3$OnResultCallback;ID)I

    move-result p0

    return p0
.end method

.method public stop(Lcom/morphoinc/app/sdk/MorphoPanoramaGP3$OnResultCallback;ID)I
    .locals 9
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "resultCallback",
            "mode",
            "degree"
        }
    .end annotation

    .line 290
    iget-object v0, p0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Impl;->mMorphoPanoramaGP3Thread:Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread;

    if-nez v0, :cond_0

    const p0, -0x7ffffffe

    return p0

    .line 297
    :cond_0
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    const/4 v1, 0x4

    new-array v8, v1, [I

    const-wide/16 v2, 0x0

    cmpl-double v2, p3, v2

    if-lez v2, :cond_1

    .line 302
    iget-object v2, p0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Impl;->mMorphoPanoramaGP3Thread:Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread;

    const/4 v7, 0x0

    move-object v3, v8

    move v4, p2

    move-wide v5, p3

    invoke-virtual/range {v2 .. v7}, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread;->end([IIDLjava/lang/Object;)I

    move-result p2

    goto :goto_0

    .line 304
    :cond_1
    iget-object v2, p0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Impl;->mMorphoPanoramaGP3Thread:Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread;

    const/4 v4, 0x1

    const-wide/16 v5, 0x0

    const/4 v7, 0x0

    move-object v3, v8

    invoke-virtual/range {v2 .. v7}, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread;->end([IIDLjava/lang/Object;)I

    move-result p2

    :goto_0
    const-string p3, "MorphoPanoramaGP3Impl"

    if-eqz p2, :cond_2

    .line 307
    sget-object p4, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    filled-new-array {p2}, [Ljava/lang/Object;

    move-result-object p2

    const-string v2, "MorphoPanoramaGP3.end ret:0x%08X"

    invoke-static {p4, v2, p2}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    invoke-static {p3, p2}, Lcom/morphoinc/app/LogFilter;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 309
    :cond_2
    iget p2, p0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Impl;->mEngineStatus:I

    const/4 p4, 0x0

    const/4 v2, 0x3

    if-lt p2, v2, :cond_7

    aget p2, v8, p4

    const/4 v3, 0x1

    aget v4, v8, v3

    const/4 v5, 0x2

    aget v6, v8, v5

    aget v7, v8, v2

    .line 310
    invoke-virtual {v0, p2, v4, v6, v7}, Landroid/graphics/Rect;->set(IIII)V

    .line 311
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "rectArray[0]->"

    invoke-virtual {p2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget v4, v8, p4

    invoke-virtual {p2, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, ", rectArray[1]->"

    invoke-virtual {p2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget v3, v8, v3

    invoke-virtual {p2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, ", rectArray[2]->"

    invoke-virtual {p2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget v3, v8, v5

    invoke-virtual {p2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, ",rectArray[3]->"

    invoke-virtual {p2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget v3, v8, v2

    invoke-virtual {p2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    const-string v3, "yyyy"

    invoke-static {v3, p2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 314
    iget-object p2, p0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Impl;->mMorphoPanoramaGP3Thread:Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread;

    invoke-virtual {p2, v0}, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread;->createOutputImage(Landroid/graphics/Rect;)I

    move-result p2

    if-eqz p2, :cond_3

    .line 316
    sget-object v3, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    filled-new-array {p2}, [Ljava/lang/Object;

    move-result-object p2

    const-string v4, "MorphoPanoramaGP3.createOutputImage ret:0x%08X"

    invoke-static {v3, v4, p2}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    invoke-static {p3, p2}, Lcom/morphoinc/app/LogFilter;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 319
    :cond_3
    iget p2, v0, Landroid/graphics/Rect;->right:I

    iget v3, v0, Landroid/graphics/Rect;->left:I

    sub-int/2addr p2, v3

    .line 320
    iget v3, v0, Landroid/graphics/Rect;->bottom:I

    iget v4, v0, Landroid/graphics/Rect;->top:I

    sub-int/2addr v3, v4

    .line 322
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, " getClippingRect width = "

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, ", height = "

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {p3, v4}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    if-lez p2, :cond_6

    if-gtz v3, :cond_4

    goto :goto_2

    :cond_4
    mul-int v4, p2, v3

    mul-int/2addr v4, v2

    .line 328
    div-int/2addr v4, v5

    .line 329
    new-array v2, v4, [B

    .line 331
    iget-object v4, p0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Impl;->mMorphoPanoramaGP3Thread:Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread;

    invoke-virtual {v4, v2, v0}, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread;->getOutputImage([BLandroid/graphics/Rect;)I

    move-result v0

    .line 332
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, " getOutputImage ret = "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {p3, v4}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    if-nez v0, :cond_7

    if-eqz p1, :cond_7

    .line 334
    iget-object p3, p0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Impl;->mParam:Lcom/morphoinc/app/sdk/InitParam;

    iget-object p3, p3, Lcom/morphoinc/app/sdk/InitParam;->input_format:Ljava/lang/String;

    const-string v0, "YVU420_SEMIPLANAR"

    invoke-virtual {v0, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_5

    .line 335
    sget-object p3, Lcom/morphoinc/app/sdk/MorphoPanoramaImageFormat$ImageType;->NV21:Lcom/morphoinc/app/sdk/MorphoPanoramaImageFormat$ImageType;

    goto :goto_1

    :cond_5
    sget-object p3, Lcom/morphoinc/app/sdk/MorphoPanoramaImageFormat$ImageType;->NV12:Lcom/morphoinc/app/sdk/MorphoPanoramaImageFormat$ImageType;

    .line 334
    :goto_1
    invoke-interface {p1, v2, p3, p2, v3}, Lcom/morphoinc/app/sdk/MorphoPanoramaGP3$OnResultCallback;->onDataAvailable([BLcom/morphoinc/app/sdk/MorphoPanoramaImageFormat$ImageType;II)V

    goto :goto_3

    :cond_6
    :goto_2
    const/high16 p0, -0x80000000

    return p0

    .line 339
    :cond_7
    :goto_3
    iput-boolean p4, p0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Impl;->mPreviewBitmapInit:Z

    .line 340
    iput v1, p0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Impl;->mEngineStatus:I

    return p4
.end method
