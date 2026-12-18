.class public Lcom/morphoinc/app/sdk/MorphoSensorFusion;
.super Ljava/lang/Object;
.source "MorphoSensorFusion.java"


# static fields
.field private static final LOG_TAG:Ljava/lang/String; = "SensorFusion"

.field private static final MAX_DATA_NUM:I = 0x200

.field public static final MODE_USE_ACCELEROMETER_AND_MAGNETIC_FIELD:I = 0x3

.field public static final MODE_USE_ALL_SENSORS:I = 0x0

.field public static final MODE_USE_GYROSCOPE:I = 0x1

.field public static final MODE_USE_GYROSCOPE_AND_ROTATION_VECTOR:I = 0x4

.field public static final MODE_USE_GYROSCOPE_WITH_ACCELEROMETER:I = 0x2

.field public static final OFFSET_MODE_DYNAMIC:I = 0x1

.field public static final OFFSET_MODE_STATIC:I = 0x0

.field public static final ROTATE_0:I = 0x0

.field public static final ROTATE_180:I = 0x2

.field public static final ROTATE_270:I = 0x3

.field public static final ROTATE_90:I = 0x1

.field public static final SENSOR_MODE_GYROSCOPE:I = 0x1

.field public static final SENSOR_MODE_GYROSCOPE_UNCALIBRATED:I = 0x2

.field public static final SENSOR_MODE_GYROSCOPE_WITH_ACCELEROMETER:I = 0x4

.field public static final SENSOR_MODE_MODE_USE_GYROSCOPE_AND_ROTATION_VECTOR:I = 0x5

.field public static final SENSOR_MODE_OFF:I = 0x0

.field public static final SENSOR_MODE_ROTATION_VECTOR:I = 0x3

.field public static final SENSOR_TYPE_ACCELEROMETER:I = 0x1

.field public static final SENSOR_TYPE_GYROSCOPE:I = 0x0

.field public static final SENSOR_TYPE_MAGNETIC_FIELD:I = 0x2

.field public static final SENSOR_TYPE_NUM:I = 0x4

.field public static final SENSOR_TYPE_ROTATION_VECTOR:I = 0x3

.field public static final STATE_CALC_OFFSET:I = 0x0

.field public static final STATE_PROCESS:I = 0x1

.field public static final SensorSynchronizedObject:Ljava/lang/Object;


# instance fields
.field private camera_rotation:I

.field private mAllValueList:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/util/ArrayList<",
            "Lcom/morphoinc/core/MorphoSensorFusion$SensorData;",
            ">;>;"
        }
    .end annotation
.end field

.field private mIsCalibrated:Z

.field private mMode:I

.field private mMorphoSensorFusion:Lcom/morphoinc/core/MorphoSensorFusion;

.field private final mPartOfAccelerometerList:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/morphoinc/core/MorphoSensorFusion$SensorData;",
            ">;"
        }
    .end annotation
.end field

.field private final mPartOfGyroscopeList:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/morphoinc/core/MorphoSensorFusion$SensorData;",
            ">;"
        }
    .end annotation
.end field

.field private final mPartOfGyroscopeUncalibratedList:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/morphoinc/core/MorphoSensorFusion$SensorData;",
            ">;"
        }
    .end annotation
.end field

.field private final mPartOfMagneticFieldList:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/morphoinc/core/MorphoSensorFusion$SensorData;",
            ">;"
        }
    .end annotation
.end field

.field private final mPartOfRotationVectorList:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/morphoinc/core/MorphoSensorFusion$SensorData;",
            ">;"
        }
    .end annotation
.end field

.field private final mSensorMatrix:[[D


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 60
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/morphoinc/app/sdk/MorphoSensorFusion;->SensorSynchronizedObject:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>()V
    .locals 5

    .line 64
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    .line 62
    iput v0, p0, Lcom/morphoinc/app/sdk/MorphoSensorFusion;->camera_rotation:I

    .line 65
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lcom/morphoinc/app/sdk/MorphoSensorFusion;->mPartOfGyroscopeList:Ljava/util/ArrayList;

    .line 66
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lcom/morphoinc/app/sdk/MorphoSensorFusion;->mPartOfAccelerometerList:Ljava/util/ArrayList;

    .line 67
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lcom/morphoinc/app/sdk/MorphoSensorFusion;->mPartOfMagneticFieldList:Ljava/util/ArrayList;

    .line 68
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lcom/morphoinc/app/sdk/MorphoSensorFusion;->mPartOfRotationVectorList:Ljava/util/ArrayList;

    .line 69
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lcom/morphoinc/app/sdk/MorphoSensorFusion;->mPartOfGyroscopeUncalibratedList:Ljava/util/ArrayList;

    .line 71
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lcom/morphoinc/app/sdk/MorphoSensorFusion;->mAllValueList:Ljava/util/ArrayList;

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    const/4 v3, 0x4

    if-ge v2, v3, :cond_0

    .line 73
    iget-object v3, p0, Lcom/morphoinc/app/sdk/MorphoSensorFusion;->mAllValueList:Ljava/util/ArrayList;

    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v3, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    new-array v2, v3, [[D

    .line 76
    iput-object v2, p0, Lcom/morphoinc/app/sdk/MorphoSensorFusion;->mSensorMatrix:[[D

    move v2, v1

    .line 77
    :goto_1
    iget-object v3, p0, Lcom/morphoinc/app/sdk/MorphoSensorFusion;->mSensorMatrix:[[D

    array-length v4, v3

    if-ge v2, v4, :cond_1

    .line 78
    invoke-direct {p0}, Lcom/morphoinc/app/sdk/MorphoSensorFusion;->createMatrix()[D

    move-result-object v4

    aput-object v4, v3, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    .line 81
    :cond_1
    new-instance v2, Lcom/morphoinc/core/MorphoSensorFusion;

    invoke-direct {v2}, Lcom/morphoinc/core/MorphoSensorFusion;-><init>()V

    iput-object v2, p0, Lcom/morphoinc/app/sdk/MorphoSensorFusion;->mMorphoSensorFusion:Lcom/morphoinc/core/MorphoSensorFusion;

    .line 82
    invoke-virtual {v2}, Lcom/morphoinc/core/MorphoSensorFusion;->initialize()I

    move-result v2

    if-eqz v2, :cond_2

    .line 84
    sget-object v3, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    const-string v4, "MorphoSensorFusion.initialize error ret:0x%08X"

    invoke-static {v3, v4, v2}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "SensorFusion"

    invoke-static {v3, v2}, Lcom/morphoinc/app/LogFilter;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 87
    :cond_2
    invoke-virtual {p0, v1}, Lcom/morphoinc/app/sdk/MorphoSensorFusion;->setOffsetMode(I)I

    .line 88
    invoke-virtual {p0, v0}, Lcom/morphoinc/app/sdk/MorphoSensorFusion;->setAppState(I)I

    return-void
.end method

.method private calcRotationMatrix([DDDD)V
    .locals 12
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "dst_mat",
            "alpah",
            "beta",
            "gamma"
        }
    .end annotation

    move-object v0, p0

    .line 407
    invoke-direct {p0}, Lcom/morphoinc/app/sdk/MorphoSensorFusion;->createMatrix()[D

    move-result-object v1

    .line 408
    invoke-direct {p0}, Lcom/morphoinc/app/sdk/MorphoSensorFusion;->createMatrix()[D

    move-result-object v2

    .line 409
    invoke-direct {p0}, Lcom/morphoinc/app/sdk/MorphoSensorFusion;->createMatrix()[D

    move-result-object v3

    .line 410
    invoke-direct {p0}, Lcom/morphoinc/app/sdk/MorphoSensorFusion;->createMatrix()[D

    move-result-object v4

    .line 412
    invoke-static/range {p4 .. p5}, Ljava/lang/Math;->cos(D)D

    move-result-wide v5

    const/4 v7, 0x4

    aput-wide v5, v1, v7

    .line 413
    invoke-static/range {p4 .. p5}, Ljava/lang/Math;->sin(D)D

    move-result-wide v5

    neg-double v5, v5

    const/4 v8, 0x5

    aput-wide v5, v1, v8

    const/4 v5, 0x7

    .line 414
    invoke-static/range {p4 .. p5}, Ljava/lang/Math;->sin(D)D

    move-result-wide v8

    aput-wide v8, v1, v5

    .line 415
    invoke-static/range {p4 .. p5}, Ljava/lang/Math;->cos(D)D

    move-result-wide v5

    const/16 v8, 0x8

    aput-wide v5, v1, v8

    .line 417
    invoke-static {p2, p3}, Ljava/lang/Math;->cos(D)D

    move-result-wide v5

    const/4 v9, 0x0

    aput-wide v5, v2, v9

    const/4 v5, 0x2

    .line 418
    invoke-static {p2, p3}, Ljava/lang/Math;->sin(D)D

    move-result-wide v10

    aput-wide v10, v2, v5

    .line 419
    invoke-static {p2, p3}, Ljava/lang/Math;->sin(D)D

    move-result-wide v5

    neg-double v5, v5

    const/4 v10, 0x6

    aput-wide v5, v2, v10

    .line 420
    invoke-static {p2, p3}, Ljava/lang/Math;->cos(D)D

    move-result-wide v5

    aput-wide v5, v2, v8

    .line 422
    invoke-static/range {p6 .. p7}, Ljava/lang/Math;->cos(D)D

    move-result-wide v5

    aput-wide v5, v3, v9

    .line 423
    invoke-static/range {p6 .. p7}, Ljava/lang/Math;->sin(D)D

    move-result-wide v5

    neg-double v5, v5

    const/4 v8, 0x1

    aput-wide v5, v3, v8

    const/4 v5, 0x3

    .line 424
    invoke-static/range {p6 .. p7}, Ljava/lang/Math;->sin(D)D

    move-result-wide v8

    aput-wide v8, v3, v5

    .line 425
    invoke-static/range {p6 .. p7}, Ljava/lang/Math;->cos(D)D

    move-result-wide v5

    aput-wide v5, v3, v7

    .line 427
    invoke-direct {p0, v4, v1, v2}, Lcom/morphoinc/app/sdk/MorphoSensorFusion;->multMatrix([D[D[D)V

    move-object v1, p1

    .line 428
    invoke-direct {p0, p1, v4, v3}, Lcom/morphoinc/app/sdk/MorphoSensorFusion;->multMatrix([D[D[D)V

    return-void
.end method

.method private createMatrix()[D
    .locals 0

    const/16 p0, 0x9

    new-array p0, p0, [D

    .line 432
    fill-array-data p0, :array_0

    return-object p0

    :array_0
    .array-data 8
        0x3ff0000000000000L    # 1.0
        0x0
        0x0
        0x0
        0x3ff0000000000000L    # 1.0
        0x0
        0x0
        0x0
        0x3ff0000000000000L    # 1.0
    .end array-data
.end method

.method private getSensorDataArray(Ljava/util/ArrayList;)[Ljava/lang/Object;
    .locals 6
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "sd_list"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Lcom/morphoinc/core/MorphoSensorFusion$SensorData;",
            ">;)[",
            "Ljava/lang/Object;"
        }
    .end annotation

    .line 389
    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result p0

    .line 390
    new-array v0, p0, [Ljava/lang/Object;

    const/4 v1, 0x0

    :goto_0
    if-ge v1, p0, :cond_0

    .line 392
    new-instance v2, Lcom/morphoinc/core/MorphoSensorFusion$SensorData;

    invoke-virtual {p1, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/morphoinc/core/MorphoSensorFusion$SensorData;

    iget-wide v3, v3, Lcom/morphoinc/core/MorphoSensorFusion$SensorData;->mTimeStamp:J

    invoke-virtual {p1, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/morphoinc/core/MorphoSensorFusion$SensorData;

    iget-object v5, v5, Lcom/morphoinc/core/MorphoSensorFusion$SensorData;->mValues:[D

    invoke-direct {v2, v3, v4, v5}, Lcom/morphoinc/core/MorphoSensorFusion$SensorData;-><init>(J[D)V

    aput-object v2, v0, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 394
    :cond_0
    invoke-virtual {p1}, Ljava/util/ArrayList;->clear()V

    return-object v0
.end method

.method private isUpdateSensorMatrix()Z
    .locals 5

    .line 268
    sget-object v0, Lcom/morphoinc/app/sdk/MorphoSensorFusion;->SensorSynchronizedObject:Ljava/lang/Object;

    monitor-enter v0

    .line 269
    :try_start_0
    iget v1, p0, Lcom/morphoinc/app/sdk/MorphoSensorFusion;->mMode:I

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-eqz v1, :cond_13

    if-eq v1, v3, :cond_f

    const/4 v4, 0x2

    if-eq v1, v4, :cond_9

    const/4 v4, 0x3

    if-eq v1, v4, :cond_6

    const/4 v4, 0x4

    if-eq v1, v4, :cond_0

    .line 302
    monitor-exit v0

    return v2

    .line 292
    :cond_0
    iget-boolean v1, p0, Lcom/morphoinc/app/sdk/MorphoSensorFusion;->mIsCalibrated:Z

    if-eqz v1, :cond_3

    .line 293
    iget-object v1, p0, Lcom/morphoinc/app/sdk/MorphoSensorFusion;->mPartOfGyroscopeList:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_1

    move v1, v3

    goto :goto_0

    :cond_1
    move v1, v2

    :goto_0
    iget-object p0, p0, Lcom/morphoinc/app/sdk/MorphoSensorFusion;->mPartOfRotationVectorList:Ljava/util/ArrayList;

    .line 294
    invoke-virtual {p0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result p0

    if-nez p0, :cond_2

    move v2, v3

    :cond_2
    and-int p0, v1, v2

    monitor-exit v0

    return p0

    .line 296
    :cond_3
    iget-object v1, p0, Lcom/morphoinc/app/sdk/MorphoSensorFusion;->mPartOfGyroscopeUncalibratedList:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_4

    move v1, v3

    goto :goto_1

    :cond_4
    move v1, v2

    :goto_1
    iget-object p0, p0, Lcom/morphoinc/app/sdk/MorphoSensorFusion;->mPartOfRotationVectorList:Ljava/util/ArrayList;

    .line 297
    invoke-virtual {p0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result p0

    if-nez p0, :cond_5

    move v2, v3

    :cond_5
    and-int p0, v1, v2

    monitor-exit v0

    return p0

    .line 289
    :cond_6
    iget-object v1, p0, Lcom/morphoinc/app/sdk/MorphoSensorFusion;->mPartOfAccelerometerList:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_7

    move v1, v3

    goto :goto_2

    :cond_7
    move v1, v2

    :goto_2
    iget-object p0, p0, Lcom/morphoinc/app/sdk/MorphoSensorFusion;->mPartOfMagneticFieldList:Ljava/util/ArrayList;

    .line 290
    invoke-virtual {p0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result p0

    if-nez p0, :cond_8

    move v2, v3

    :cond_8
    and-int p0, v1, v2

    monitor-exit v0

    return p0

    .line 281
    :cond_9
    iget-boolean v1, p0, Lcom/morphoinc/app/sdk/MorphoSensorFusion;->mIsCalibrated:Z

    if-eqz v1, :cond_c

    .line 282
    iget-object v1, p0, Lcom/morphoinc/app/sdk/MorphoSensorFusion;->mPartOfGyroscopeList:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_a

    move v1, v3

    goto :goto_3

    :cond_a
    move v1, v2

    :goto_3
    iget-object p0, p0, Lcom/morphoinc/app/sdk/MorphoSensorFusion;->mPartOfAccelerometerList:Ljava/util/ArrayList;

    .line 283
    invoke-virtual {p0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result p0

    if-nez p0, :cond_b

    move v2, v3

    :cond_b
    and-int p0, v1, v2

    monitor-exit v0

    return p0

    .line 285
    :cond_c
    iget-object v1, p0, Lcom/morphoinc/app/sdk/MorphoSensorFusion;->mPartOfGyroscopeUncalibratedList:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_d

    move v1, v3

    goto :goto_4

    :cond_d
    move v1, v2

    :goto_4
    iget-object p0, p0, Lcom/morphoinc/app/sdk/MorphoSensorFusion;->mPartOfAccelerometerList:Ljava/util/ArrayList;

    .line 286
    invoke-virtual {p0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result p0

    if-nez p0, :cond_e

    move v2, v3

    :cond_e
    and-int p0, v1, v2

    monitor-exit v0

    return p0

    .line 275
    :cond_f
    iget-boolean v1, p0, Lcom/morphoinc/app/sdk/MorphoSensorFusion;->mIsCalibrated:Z

    if-eqz v1, :cond_11

    .line 276
    iget-object p0, p0, Lcom/morphoinc/app/sdk/MorphoSensorFusion;->mPartOfGyroscopeList:Ljava/util/ArrayList;

    invoke-virtual {p0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result p0

    if-nez p0, :cond_10

    move v2, v3

    :cond_10
    monitor-exit v0

    return v2

    .line 278
    :cond_11
    iget-object p0, p0, Lcom/morphoinc/app/sdk/MorphoSensorFusion;->mPartOfGyroscopeUncalibratedList:Ljava/util/ArrayList;

    invoke-virtual {p0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result p0

    if-nez p0, :cond_12

    move v2, v3

    :cond_12
    monitor-exit v0

    return v2

    .line 271
    :cond_13
    iget-object v1, p0, Lcom/morphoinc/app/sdk/MorphoSensorFusion;->mPartOfGyroscopeList:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_14

    move v1, v3

    goto :goto_5

    :cond_14
    move v1, v2

    :goto_5
    iget-object v4, p0, Lcom/morphoinc/app/sdk/MorphoSensorFusion;->mPartOfAccelerometerList:Ljava/util/ArrayList;

    .line 272
    invoke-virtual {v4}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_15

    move v4, v3

    goto :goto_6

    :cond_15
    move v4, v2

    :goto_6
    and-int/2addr v1, v4

    iget-object p0, p0, Lcom/morphoinc/app/sdk/MorphoSensorFusion;->mPartOfMagneticFieldList:Ljava/util/ArrayList;

    .line 273
    invoke-virtual {p0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result p0

    if-nez p0, :cond_16

    move v2, v3

    :cond_16
    and-int p0, v1, v2

    monitor-exit v0

    return p0

    :catchall_0
    move-exception p0

    .line 302
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method

.method private multMatrix([D[D[D)V
    .locals 12
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "dst_mat",
            "src_mat1",
            "src_m2"
        }
    .end annotation

    const/16 p0, 0x9

    new-array v0, p0, [D

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    const/4 v3, 0x3

    if-ge v2, v3, :cond_2

    move v4, v1

    :goto_1
    if-ge v4, v3, :cond_1

    const-wide/16 v5, 0x0

    move v7, v1

    :goto_2
    if-ge v7, v3, :cond_0

    mul-int/lit8 v8, v2, 0x3

    add-int/2addr v8, v7

    .line 445
    aget-wide v8, p2, v8

    mul-int/lit8 v10, v7, 0x3

    add-int/2addr v10, v4

    aget-wide v10, p3, v10

    mul-double/2addr v8, v10

    add-double/2addr v5, v8

    add-int/lit8 v7, v7, 0x1

    goto :goto_2

    :cond_0
    mul-int/lit8 v7, v2, 0x3

    add-int/2addr v7, v4

    .line 447
    aput-wide v5, v0, v7

    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 450
    :cond_2
    invoke-static {v0, v1, p1, v1, p0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-void
.end method

.method private setInputSensorData([Ljava/lang/Object;I)I
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "sd_array",
            "sensor_type"
        }
    .end annotation

    if-nez p1, :cond_0

    const p0, -0x7fffffff

    return p0

    .line 402
    :cond_0
    iget-object p0, p0, Lcom/morphoinc/app/sdk/MorphoSensorFusion;->mMorphoSensorFusion:Lcom/morphoinc/core/MorphoSensorFusion;

    invoke-virtual {p0, p1, p2}, Lcom/morphoinc/core/MorphoSensorFusion;->setSensorData([Ljava/lang/Object;I)I

    move-result p0

    return p0
.end method

.method private updateSensorMatrix()I
    .locals 12

    .line 314
    sget-object v0, Lcom/morphoinc/app/sdk/MorphoSensorFusion;->SensorSynchronizedObject:Ljava/lang/Object;

    monitor-enter v0

    .line 315
    :try_start_0
    iget-object v1, p0, Lcom/morphoinc/app/sdk/MorphoSensorFusion;->mPartOfGyroscopeList:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->clone()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/ArrayList;

    .line 316
    iget-object v2, p0, Lcom/morphoinc/app/sdk/MorphoSensorFusion;->mPartOfGyroscopeUncalibratedList:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->clone()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    .line 317
    iget-object v3, p0, Lcom/morphoinc/app/sdk/MorphoSensorFusion;->mPartOfAccelerometerList:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->clone()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/ArrayList;

    .line 318
    iget-object v4, p0, Lcom/morphoinc/app/sdk/MorphoSensorFusion;->mPartOfMagneticFieldList:Ljava/util/ArrayList;

    invoke-virtual {v4}, Ljava/util/ArrayList;->clone()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/ArrayList;

    .line 319
    iget-object v5, p0, Lcom/morphoinc/app/sdk/MorphoSensorFusion;->mPartOfRotationVectorList:Ljava/util/ArrayList;

    invoke-virtual {v5}, Ljava/util/ArrayList;->clone()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/ArrayList;

    .line 320
    iget-object v6, p0, Lcom/morphoinc/app/sdk/MorphoSensorFusion;->mPartOfGyroscopeList:Ljava/util/ArrayList;

    invoke-virtual {v6}, Ljava/util/ArrayList;->clear()V

    .line 321
    iget-object v6, p0, Lcom/morphoinc/app/sdk/MorphoSensorFusion;->mPartOfGyroscopeUncalibratedList:Ljava/util/ArrayList;

    invoke-virtual {v6}, Ljava/util/ArrayList;->clear()V

    .line 322
    iget-object v6, p0, Lcom/morphoinc/app/sdk/MorphoSensorFusion;->mPartOfAccelerometerList:Ljava/util/ArrayList;

    invoke-virtual {v6}, Ljava/util/ArrayList;->clear()V

    .line 323
    iget-object v6, p0, Lcom/morphoinc/app/sdk/MorphoSensorFusion;->mPartOfMagneticFieldList:Ljava/util/ArrayList;

    invoke-virtual {v6}, Ljava/util/ArrayList;->clear()V

    .line 324
    iget-object v6, p0, Lcom/morphoinc/app/sdk/MorphoSensorFusion;->mPartOfRotationVectorList:Ljava/util/ArrayList;

    invoke-virtual {v6}, Ljava/util/ArrayList;->clear()V

    .line 325
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 327
    iget-boolean v0, p0, Lcom/morphoinc/app/sdk/MorphoSensorFusion;->mIsCalibrated:Z

    const/4 v6, 0x0

    if-eqz v0, :cond_0

    .line 328
    iget-object v0, p0, Lcom/morphoinc/app/sdk/MorphoSensorFusion;->mAllValueList:Ljava/util/ArrayList;

    invoke-virtual {v0, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/ArrayList;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    goto :goto_0

    .line 330
    :cond_0
    iget-object v0, p0, Lcom/morphoinc/app/sdk/MorphoSensorFusion;->mAllValueList:Ljava/util/ArrayList;

    invoke-virtual {v0, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/ArrayList;

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    .line 332
    :goto_0
    iget-object v0, p0, Lcom/morphoinc/app/sdk/MorphoSensorFusion;->mAllValueList:Ljava/util/ArrayList;

    const/4 v7, 0x1

    invoke-virtual {v0, v7}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/ArrayList;

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    .line 333
    iget-object v0, p0, Lcom/morphoinc/app/sdk/MorphoSensorFusion;->mAllValueList:Ljava/util/ArrayList;

    const/4 v8, 0x2

    invoke-virtual {v0, v8}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/ArrayList;

    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    .line 334
    iget-object v0, p0, Lcom/morphoinc/app/sdk/MorphoSensorFusion;->mAllValueList:Ljava/util/ArrayList;

    const/4 v9, 0x3

    invoke-virtual {v0, v9}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/ArrayList;

    invoke-virtual {v0, v5}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    .line 337
    iget-boolean v0, p0, Lcom/morphoinc/app/sdk/MorphoSensorFusion;->mIsCalibrated:Z

    if-eqz v0, :cond_1

    .line 338
    invoke-virtual {v1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_2

    .line 339
    invoke-direct {p0, v1}, Lcom/morphoinc/app/sdk/MorphoSensorFusion;->getSensorDataArray(Ljava/util/ArrayList;)[Ljava/lang/Object;

    move-result-object v0

    .line 340
    invoke-direct {p0, v0, v6}, Lcom/morphoinc/app/sdk/MorphoSensorFusion;->setInputSensorData([Ljava/lang/Object;I)I

    move-result v0

    if-eqz v0, :cond_3

    const-string v1, "SensorFusion"

    .line 342
    sget-object v2, Ljava/util/Locale;->US:Ljava/util/Locale;

    const-string v10, "SensorFusion.setSensorData(SENSOR_TYPE_GYROSCOPE) error ret:0x%08X"

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    filled-new-array {v11}, [Ljava/lang/Object;

    move-result-object v11

    invoke-static {v2, v10, v11}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/morphoinc/app/LogFilter;->e(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_1

    .line 346
    :cond_1
    invoke-virtual {v2}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_2

    .line 347
    invoke-direct {p0, v2}, Lcom/morphoinc/app/sdk/MorphoSensorFusion;->getSensorDataArray(Ljava/util/ArrayList;)[Ljava/lang/Object;

    move-result-object v0

    .line 348
    invoke-direct {p0, v0, v6}, Lcom/morphoinc/app/sdk/MorphoSensorFusion;->setInputSensorData([Ljava/lang/Object;I)I

    move-result v0

    if-eqz v0, :cond_3

    const-string v1, "SensorFusion"

    .line 350
    sget-object v2, Ljava/util/Locale;->US:Ljava/util/Locale;

    const-string v10, "SensorFusion.setSensorData(SENSOR_TYPE_GYROSCOPE) error ret:0x%08X"

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    filled-new-array {v11}, [Ljava/lang/Object;

    move-result-object v11

    invoke-static {v2, v10, v11}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/morphoinc/app/LogFilter;->e(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_1

    :cond_2
    move v0, v6

    .line 354
    :cond_3
    :goto_1
    invoke-virtual {v3}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_4

    .line 355
    invoke-direct {p0, v3}, Lcom/morphoinc/app/sdk/MorphoSensorFusion;->getSensorDataArray(Ljava/util/ArrayList;)[Ljava/lang/Object;

    move-result-object v0

    .line 356
    invoke-direct {p0, v0, v7}, Lcom/morphoinc/app/sdk/MorphoSensorFusion;->setInputSensorData([Ljava/lang/Object;I)I

    move-result v0

    if-eqz v0, :cond_4

    const-string v1, "SensorFusion"

    .line 358
    sget-object v2, Ljava/util/Locale;->US:Ljava/util/Locale;

    const-string v3, "SensorFusion.setSensorData(SENSOR_TYPE_ACCELEROMETER) error ret:0x%08X"

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    filled-new-array {v10}, [Ljava/lang/Object;

    move-result-object v10

    invoke-static {v2, v3, v10}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/morphoinc/app/LogFilter;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 361
    :cond_4
    invoke-virtual {v4}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_5

    .line 362
    invoke-direct {p0, v4}, Lcom/morphoinc/app/sdk/MorphoSensorFusion;->getSensorDataArray(Ljava/util/ArrayList;)[Ljava/lang/Object;

    move-result-object v0

    .line 363
    invoke-direct {p0, v0, v8}, Lcom/morphoinc/app/sdk/MorphoSensorFusion;->setInputSensorData([Ljava/lang/Object;I)I

    move-result v0

    if-eqz v0, :cond_5

    const-string v1, "SensorFusion"

    .line 365
    sget-object v2, Ljava/util/Locale;->US:Ljava/util/Locale;

    const-string v3, "SensorFusion.setSensorData(SENSOR_TYPE_MAGNETIC_FIELD) error ret:0x%08X"

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    filled-new-array {v4}, [Ljava/lang/Object;

    move-result-object v4

    invoke-static {v2, v3, v4}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/morphoinc/app/LogFilter;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 368
    :cond_5
    invoke-virtual {v5}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_6

    .line 369
    invoke-direct {p0, v5}, Lcom/morphoinc/app/sdk/MorphoSensorFusion;->getSensorDataArray(Ljava/util/ArrayList;)[Ljava/lang/Object;

    move-result-object v0

    .line 370
    invoke-direct {p0, v0, v9}, Lcom/morphoinc/app/sdk/MorphoSensorFusion;->setInputSensorData([Ljava/lang/Object;I)I

    move-result v0

    if-eqz v0, :cond_6

    const-string v1, "SensorFusion"

    .line 372
    sget-object v2, Ljava/util/Locale;->US:Ljava/util/Locale;

    const-string v3, "SensorFusion.setSensorData(SENSOR_TYPE_ROTATION_VECTOR) error ret:0x%08X"

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    filled-new-array {v4}, [Ljava/lang/Object;

    move-result-object v4

    invoke-static {v2, v3, v4}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/morphoinc/app/LogFilter;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 375
    :cond_6
    iget-object v1, p0, Lcom/morphoinc/app/sdk/MorphoSensorFusion;->mMorphoSensorFusion:Lcom/morphoinc/core/MorphoSensorFusion;

    invoke-virtual {v1}, Lcom/morphoinc/core/MorphoSensorFusion;->calc()I

    move-result v1

    or-int/2addr v0, v1

    .line 377
    iget-object v1, p0, Lcom/morphoinc/app/sdk/MorphoSensorFusion;->mMorphoSensorFusion:Lcom/morphoinc/core/MorphoSensorFusion;

    iget-object v2, p0, Lcom/morphoinc/app/sdk/MorphoSensorFusion;->mSensorMatrix:[[D

    aget-object v2, v2, v7

    invoke-virtual {v1, v7, v2}, Lcom/morphoinc/core/MorphoSensorFusion;->outputRotationMatrix3x3(I[D)I

    move-result v1

    or-int/2addr v0, v1

    .line 379
    iget-object v1, p0, Lcom/morphoinc/app/sdk/MorphoSensorFusion;->mMorphoSensorFusion:Lcom/morphoinc/core/MorphoSensorFusion;

    iget-object v2, p0, Lcom/morphoinc/app/sdk/MorphoSensorFusion;->mSensorMatrix:[[D

    aget-object v2, v2, v6

    invoke-virtual {v1, v6, v2}, Lcom/morphoinc/core/MorphoSensorFusion;->outputRotationMatrix3x3(I[D)I

    move-result v1

    or-int/2addr v0, v1

    .line 381
    iget-object v1, p0, Lcom/morphoinc/app/sdk/MorphoSensorFusion;->mMorphoSensorFusion:Lcom/morphoinc/core/MorphoSensorFusion;

    iget-object p0, p0, Lcom/morphoinc/app/sdk/MorphoSensorFusion;->mSensorMatrix:[[D

    aget-object p0, p0, v9

    invoke-virtual {v1, v9, p0}, Lcom/morphoinc/core/MorphoSensorFusion;->outputRotationMatrix3x3(I[D)I

    move-result p0

    or-int/2addr p0, v0

    return p0

    :catchall_0
    move-exception p0

    .line 325
    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0
.end method


# virtual methods
.method public clearData()V
    .locals 2

    .line 210
    monitor-enter p0

    const/4 v0, 0x0

    .line 211
    :goto_0
    :try_start_0
    iget-object v1, p0, Lcom/morphoinc/app/sdk/MorphoSensorFusion;->mAllValueList:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-ge v0, v1, :cond_0

    .line 212
    iget-object v1, p0, Lcom/morphoinc/app/sdk/MorphoSensorFusion;->mAllValueList:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->clear()V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 214
    :cond_0
    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0
.end method

.method public createSensorMatrix()I
    .locals 1

    const/4 v0, 0x0

    .line 169
    invoke-virtual {p0, v0, v0, v0, v0}, Lcom/morphoinc/app/sdk/MorphoSensorFusion;->createSensorMatrix([D[D[D[I)I

    move-result p0

    return p0
.end method

.method createSensorMatrix([D[D[D[I)I
    .locals 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "gyro_mat",
            "rv_mat",
            "acc_mat",
            "sensor_ix"
        }
    .end annotation

    .line 174
    monitor-enter p0

    .line 175
    :try_start_0
    invoke-direct {p0}, Lcom/morphoinc/app/sdk/MorphoSensorFusion;->isUpdateSensorMatrix()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 176
    invoke-direct {p0}, Lcom/morphoinc/app/sdk/MorphoSensorFusion;->updateSensorMatrix()I

    move-result v0

    or-int/2addr v0, v1

    goto :goto_0

    :cond_0
    move v0, v1

    :goto_0
    if-eqz p1, :cond_1

    .line 179
    iget-object v2, p0, Lcom/morphoinc/app/sdk/MorphoSensorFusion;->mSensorMatrix:[[D

    aget-object v2, v2, v1

    array-length v3, v2

    invoke-static {v2, v1, p1, v1, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    :cond_1
    if-eqz p2, :cond_2

    .line 183
    iget-object p1, p0, Lcom/morphoinc/app/sdk/MorphoSensorFusion;->mSensorMatrix:[[D

    const/4 v2, 0x3

    aget-object p1, p1, v2

    array-length v2, p1

    invoke-static {p1, v1, p2, v1, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    :cond_2
    const/4 p1, 0x1

    if-eqz p3, :cond_3

    .line 187
    iget-object p2, p0, Lcom/morphoinc/app/sdk/MorphoSensorFusion;->mSensorMatrix:[[D

    aget-object p2, p2, p1

    array-length v2, p2

    invoke-static {p2, v1, p3, v1, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    :cond_3
    if-eqz p4, :cond_4

    .line 190
    array-length p2, p4

    iget-object p3, p0, Lcom/morphoinc/app/sdk/MorphoSensorFusion;->mAllValueList:Ljava/util/ArrayList;

    invoke-virtual {p3}, Ljava/util/ArrayList;->size()I

    move-result p3

    if-ne p2, p3, :cond_4

    .line 191
    :goto_1
    iget-object p2, p0, Lcom/morphoinc/app/sdk/MorphoSensorFusion;->mAllValueList:Ljava/util/ArrayList;

    invoke-virtual {p2}, Ljava/util/ArrayList;->size()I

    move-result p2

    if-ge v1, p2, :cond_4

    .line 192
    iget-object p2, p0, Lcom/morphoinc/app/sdk/MorphoSensorFusion;->mAllValueList:Ljava/util/ArrayList;

    invoke-virtual {p2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/util/ArrayList;

    invoke-virtual {p2}, Ljava/util/ArrayList;->size()I

    move-result p2

    sub-int/2addr p2, p1

    aput p2, p4, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    .line 195
    :cond_4
    monitor-exit p0

    return v0

    :catchall_0
    move-exception p1

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method public getData()Ljava/util/ArrayList;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/ArrayList<",
            "Ljava/util/ArrayList<",
            "Lcom/morphoinc/core/MorphoSensorFusion$SensorData;",
            ">;>;"
        }
    .end annotation

    .line 202
    monitor-enter p0

    .line 203
    :try_start_0
    iget-object v0, p0, Lcom/morphoinc/app/sdk/MorphoSensorFusion;->mAllValueList:Ljava/util/ArrayList;

    .line 204
    monitor-exit p0

    return-object v0

    :catchall_0
    move-exception v0

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0
.end method

.method public release()V
    .locals 6

    .line 92
    monitor-enter p0

    .line 93
    :try_start_0
    iget-object v0, p0, Lcom/morphoinc/app/sdk/MorphoSensorFusion;->mMorphoSensorFusion:Lcom/morphoinc/core/MorphoSensorFusion;

    invoke-virtual {v0}, Lcom/morphoinc/core/MorphoSensorFusion;->finish()I

    move-result v0

    if-eqz v0, :cond_0

    const-string v1, "SensorFusion"

    .line 95
    sget-object v2, Ljava/util/Locale;->US:Ljava/util/Locale;

    const-string v3, "MorphoSensorFusion.finish error ret:0x%08X"

    const/4 v4, 0x1

    new-array v4, v4, [Ljava/lang/Object;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const/4 v5, 0x0

    aput-object v0, v4, v5

    invoke-static {v2, v3, v4}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/morphoinc/app/LogFilter;->e(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    const/4 v0, 0x0

    .line 97
    iput-object v0, p0, Lcom/morphoinc/app/sdk/MorphoSensorFusion;->mMorphoSensorFusion:Lcom/morphoinc/core/MorphoSensorFusion;

    .line 98
    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0
.end method

.method public resetOffsetValue()V
    .locals 2

    .line 162
    monitor-enter p0

    .line 163
    :try_start_0
    iget-object v0, p0, Lcom/morphoinc/app/sdk/MorphoSensorFusion;->mMorphoSensorFusion:Lcom/morphoinc/core/MorphoSensorFusion;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/morphoinc/core/MorphoSensorFusion;->setAppState(I)I

    .line 164
    iget-object v0, p0, Lcom/morphoinc/app/sdk/MorphoSensorFusion;->mMorphoSensorFusion:Lcom/morphoinc/core/MorphoSensorFusion;

    invoke-virtual {v0}, Lcom/morphoinc/core/MorphoSensorFusion;->calc()I

    .line 165
    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0
.end method

.method setAppState(I)I
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "state"
        }
    .end annotation

    .line 139
    monitor-enter p0

    .line 140
    :try_start_0
    iget-object v0, p0, Lcom/morphoinc/app/sdk/MorphoSensorFusion;->mMorphoSensorFusion:Lcom/morphoinc/core/MorphoSensorFusion;

    invoke-virtual {v0, p1}, Lcom/morphoinc/core/MorphoSensorFusion;->setAppState(I)I

    move-result p1

    or-int/lit8 p1, p1, 0x0

    .line 141
    monitor-exit p0

    return p1

    :catchall_0
    move-exception p1

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method public setCalibrated(Z)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "is_calibrated"
        }
    .end annotation

    .line 111
    monitor-enter p0

    .line 112
    :try_start_0
    iput-boolean p1, p0, Lcom/morphoinc/app/sdk/MorphoSensorFusion;->mIsCalibrated:Z

    .line 113
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method public setInitialOrientation(I)V
    .locals 10
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "orientation"
        }
    .end annotation

    int-to-double v0, p1

    .line 155
    invoke-static {v0, v1}, Ljava/lang/Math;->toRadians(D)D

    move-result-wide v0

    .line 156
    iget-object p1, p0, Lcom/morphoinc/app/sdk/MorphoSensorFusion;->mSensorMatrix:[[D

    const/4 v2, 0x0

    aget-object v3, p1, v2

    const-wide/16 v4, 0x0

    const-wide/16 v6, 0x0

    move-object v2, p0

    move-wide v8, v0

    invoke-direct/range {v2 .. v9}, Lcom/morphoinc/app/sdk/MorphoSensorFusion;->calcRotationMatrix([DDDD)V

    .line 157
    iget-object p1, p0, Lcom/morphoinc/app/sdk/MorphoSensorFusion;->mSensorMatrix:[[D

    const/4 v2, 0x3

    aget-object v3, p1, v2

    move-object v2, p0

    invoke-direct/range {v2 .. v9}, Lcom/morphoinc/app/sdk/MorphoSensorFusion;->calcRotationMatrix([DDDD)V

    .line 158
    iget-object p1, p0, Lcom/morphoinc/app/sdk/MorphoSensorFusion;->mSensorMatrix:[[D

    const/4 v2, 0x1

    aget-object v3, p1, v2

    move-object v2, p0

    invoke-direct/range {v2 .. v9}, Lcom/morphoinc/app/sdk/MorphoSensorFusion;->calcRotationMatrix([DDDD)V

    return-void
.end method

.method public setMode(I)I
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "mode"
        }
    .end annotation

    .line 103
    monitor-enter p0

    .line 104
    :try_start_0
    iput p1, p0, Lcom/morphoinc/app/sdk/MorphoSensorFusion;->mMode:I

    .line 105
    iget-object v0, p0, Lcom/morphoinc/app/sdk/MorphoSensorFusion;->mMorphoSensorFusion:Lcom/morphoinc/core/MorphoSensorFusion;

    invoke-virtual {v0, p1}, Lcom/morphoinc/core/MorphoSensorFusion;->setMode(I)I

    move-result p1

    or-int/lit8 p1, p1, 0x0

    .line 106
    monitor-exit p0

    return p1

    :catchall_0
    move-exception p1

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method setOffsetMode(I)I
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "offset_mode"
        }
    .end annotation

    .line 118
    monitor-enter p0

    .line 119
    :try_start_0
    iget-object v0, p0, Lcom/morphoinc/app/sdk/MorphoSensorFusion;->mMorphoSensorFusion:Lcom/morphoinc/core/MorphoSensorFusion;

    invoke-virtual {v0, p1}, Lcom/morphoinc/core/MorphoSensorFusion;->setOffsetMode(I)I

    move-result p1

    or-int/lit8 p1, p1, 0x0

    .line 120
    monitor-exit p0

    return p1

    :catchall_0
    move-exception p1

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method public setRotation(I)I
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "rotation"
        }
    .end annotation

    .line 147
    iput p1, p0, Lcom/morphoinc/app/sdk/MorphoSensorFusion;->camera_rotation:I

    .line 148
    monitor-enter p0

    .line 149
    :try_start_0
    iget-object v0, p0, Lcom/morphoinc/app/sdk/MorphoSensorFusion;->mMorphoSensorFusion:Lcom/morphoinc/core/MorphoSensorFusion;

    invoke-virtual {v0, p1}, Lcom/morphoinc/core/MorphoSensorFusion;->setRotation(I)I

    move-result p1

    or-int/lit8 p1, p1, 0x0

    .line 150
    monitor-exit p0

    return p1

    :catchall_0
    move-exception p1

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method public setSensorData(Landroid/hardware/SensorEvent;)V
    .locals 9
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "event"
        }
    .end annotation

    .line 218
    sget-object v0, Lcom/morphoinc/app/sdk/MorphoSensorFusion;->SensorSynchronizedObject:Ljava/lang/Object;

    monitor-enter v0

    .line 220
    :try_start_0
    iget-object v1, p1, Landroid/hardware/SensorEvent;->sensor:Landroid/hardware/Sensor;

    invoke-virtual {v1}, Landroid/hardware/Sensor;->getType()I

    move-result v1

    const/16 v2, 0x10

    const/4 v3, 0x3

    const/4 v4, 0x0

    if-ne v1, v2, :cond_1

    new-array v5, v3, [F

    move v6, v4

    :goto_0
    if-ge v6, v3, :cond_0

    .line 225
    iget-object v7, p1, Landroid/hardware/SensorEvent;->values:[F

    aget v7, v7, v6

    aput v7, v5, v6

    add-int/lit8 v6, v6, 0x1

    goto :goto_0

    .line 227
    :cond_0
    new-instance v6, Lcom/morphoinc/core/MorphoSensorFusion$SensorData;

    iget-wide v7, p1, Landroid/hardware/SensorEvent;->timestamp:J

    invoke-direct {v6, v7, v8, v5}, Lcom/morphoinc/core/MorphoSensorFusion$SensorData;-><init>(J[F)V

    goto :goto_1

    .line 229
    :cond_1
    new-instance v6, Lcom/morphoinc/core/MorphoSensorFusion$SensorData;

    iget-wide v7, p1, Landroid/hardware/SensorEvent;->timestamp:J

    iget-object p1, p1, Landroid/hardware/SensorEvent;->values:[F

    invoke-direct {v6, v7, v8, p1}, Lcom/morphoinc/core/MorphoSensorFusion$SensorData;-><init>(J[F)V

    :goto_1
    const/4 p1, 0x1

    if-eq v1, p1, :cond_8

    const/4 v5, 0x2

    if-eq v1, v5, :cond_7

    const/4 v5, 0x4

    if-eq v1, v5, :cond_5

    const/16 v5, 0xf

    if-eq v1, v5, :cond_4

    if-eq v1, v2, :cond_2

    goto :goto_2

    .line 247
    :cond_2
    iget v1, p0, Lcom/morphoinc/app/sdk/MorphoSensorFusion;->camera_rotation:I

    if-ne v1, v3, :cond_3

    .line 248
    iget-object v1, v6, Lcom/morphoinc/core/MorphoSensorFusion$SensorData;->mValues:[D

    aget-wide v2, v1, v4

    neg-double v2, v2

    aput-wide v2, v1, v4

    .line 249
    aget-wide v2, v1, p1

    neg-double v2, v2

    aput-wide v2, v1, p1

    .line 251
    :cond_3
    iget-object p1, p0, Lcom/morphoinc/app/sdk/MorphoSensorFusion;->mPartOfGyroscopeUncalibratedList:Ljava/util/ArrayList;

    invoke-virtual {p1, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_2

    .line 254
    :cond_4
    iget-object p1, p0, Lcom/morphoinc/app/sdk/MorphoSensorFusion;->mPartOfRotationVectorList:Ljava/util/ArrayList;

    invoke-virtual {p1, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_2

    .line 240
    :cond_5
    iget v1, p0, Lcom/morphoinc/app/sdk/MorphoSensorFusion;->camera_rotation:I

    if-ne v1, v3, :cond_6

    .line 241
    iget-object v1, v6, Lcom/morphoinc/core/MorphoSensorFusion$SensorData;->mValues:[D

    aget-wide v2, v1, v4

    neg-double v2, v2

    aput-wide v2, v1, v4

    .line 242
    aget-wide v2, v1, p1

    neg-double v2, v2

    aput-wide v2, v1, p1

    .line 244
    :cond_6
    iget-object p1, p0, Lcom/morphoinc/app/sdk/MorphoSensorFusion;->mPartOfGyroscopeList:Ljava/util/ArrayList;

    invoke-virtual {p1, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_2

    .line 237
    :cond_7
    iget-object p1, p0, Lcom/morphoinc/app/sdk/MorphoSensorFusion;->mPartOfMagneticFieldList:Ljava/util/ArrayList;

    invoke-virtual {p1, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_2

    .line 234
    :cond_8
    iget-object p1, p0, Lcom/morphoinc/app/sdk/MorphoSensorFusion;->mPartOfAccelerometerList:Ljava/util/ArrayList;

    invoke-virtual {p1, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 259
    :goto_2
    iget-object p1, p0, Lcom/morphoinc/app/sdk/MorphoSensorFusion;->mPartOfGyroscopeList:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result p1

    const/16 v1, 0x200

    if-le p1, v1, :cond_9

    iget-object p1, p0, Lcom/morphoinc/app/sdk/MorphoSensorFusion;->mPartOfGyroscopeList:Ljava/util/ArrayList;

    invoke-virtual {p1, v4}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    goto :goto_2

    .line 260
    :cond_9
    :goto_3
    iget-object p1, p0, Lcom/morphoinc/app/sdk/MorphoSensorFusion;->mPartOfGyroscopeUncalibratedList:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result p1

    if-le p1, v1, :cond_a

    iget-object p1, p0, Lcom/morphoinc/app/sdk/MorphoSensorFusion;->mPartOfGyroscopeUncalibratedList:Ljava/util/ArrayList;

    invoke-virtual {p1, v4}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    goto :goto_3

    .line 261
    :cond_a
    :goto_4
    iget-object p1, p0, Lcom/morphoinc/app/sdk/MorphoSensorFusion;->mPartOfAccelerometerList:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result p1

    if-le p1, v1, :cond_b

    iget-object p1, p0, Lcom/morphoinc/app/sdk/MorphoSensorFusion;->mPartOfAccelerometerList:Ljava/util/ArrayList;

    invoke-virtual {p1, v4}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    goto :goto_4

    .line 262
    :cond_b
    :goto_5
    iget-object p1, p0, Lcom/morphoinc/app/sdk/MorphoSensorFusion;->mPartOfMagneticFieldList:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result p1

    if-le p1, v1, :cond_c

    iget-object p1, p0, Lcom/morphoinc/app/sdk/MorphoSensorFusion;->mPartOfMagneticFieldList:Ljava/util/ArrayList;

    invoke-virtual {p1, v4}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    goto :goto_5

    .line 263
    :cond_c
    :goto_6
    iget-object p1, p0, Lcom/morphoinc/app/sdk/MorphoSensorFusion;->mPartOfRotationVectorList:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result p1

    if-le p1, v1, :cond_d

    iget-object p1, p0, Lcom/morphoinc/app/sdk/MorphoSensorFusion;->mPartOfRotationVectorList:Ljava/util/ArrayList;

    invoke-virtual {p1, v4}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    goto :goto_6

    .line 264
    :cond_d
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method
