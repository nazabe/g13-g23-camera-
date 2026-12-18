.class public Lcom/morphoinc/core/MorphoSensorFusion;
.super Ljava/lang/Object;
.source "MorphoSensorFusion.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/morphoinc/core/MorphoSensorFusion$SensorData;
    }
.end annotation


# static fields
.field public static final MAXIMUM_DATA_SIZE:I = 0x200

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

.field public static final SENSOR_TYPE_ACCELEROMETER:I = 0x1

.field public static final SENSOR_TYPE_GYROSCOPE:I = 0x0

.field public static final SENSOR_TYPE_MAGNETIC_FIELD:I = 0x2

.field public static final SENSOR_TYPE_ROTATION_VECTOR:I = 0x3

.field public static final STATE_CALC_OFFSET:I = 0x0

.field public static final STATE_PROCESS:I = 0x1


# instance fields
.field private mNative:J


# direct methods
.method static constructor <clinit>()V
    .locals 1

    :try_start_0
    const-string v0, "morpho_sensor_fusion_jni"

    .line 9
    invoke-static {v0}, Ljava/lang/System;->loadLibrary(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/UnsatisfiedLinkError; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 11
    invoke-virtual {v0}, Ljava/lang/UnsatisfiedLinkError;->printStackTrace()V

    :goto_0
    return-void
.end method

.method public constructor <init>()V
    .locals 5

    .line 66
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-wide/16 v0, 0x0

    .line 40
    iput-wide v0, p0, Lcom/morphoinc/core/MorphoSensorFusion;->mNative:J

    .line 67
    invoke-direct {p0}, Lcom/morphoinc/core/MorphoSensorFusion;->createNativeObject()J

    move-result-wide v2

    cmp-long v4, v2, v0

    if-eqz v4, :cond_0

    .line 70
    iput-wide v2, p0, Lcom/morphoinc/core/MorphoSensorFusion;->mNative:J

    goto :goto_0

    .line 74
    :cond_0
    iput-wide v0, p0, Lcom/morphoinc/core/MorphoSensorFusion;->mNative:J

    :goto_0
    return-void
.end method

.method private native calc(J)I
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "mNative"
        }
    .end annotation
.end method

.method private native createNativeObject()J
.end method

.method private native deleteNativeObject(J)V
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "mNative"
        }
    .end annotation
.end method

.method private native finish(J)I
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "mNative"
        }
    .end annotation
.end method

.method public static getVersion()Ljava/lang/String;
    .locals 1

    .line 63
    invoke-static {}, Lcom/morphoinc/core/MorphoSensorFusion;->nativeGetVersion()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private native initialize(J)I
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "mNative"
        }
    .end annotation
.end method

.method private static native nativeGetVersion()Ljava/lang/String;
.end method

.method private native outputRotationAngle(J[D)I
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "mNative",
            "angle"
        }
    .end annotation
.end method

.method private native outputRotationMatrix3x3(JI[D)I
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "mNative",
            "sensor_type",
            "dst_mat"
        }
    .end annotation
.end method

.method private native setAppState(JI)I
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "mNative",
            "state"
        }
    .end annotation
.end method

.method private native setMode(JI)I
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "mNative",
            "mode"
        }
    .end annotation
.end method

.method private native setOffset(JLcom/morphoinc/core/MorphoSensorFusion$SensorData;I)I
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "mNative",
            "data",
            "sensor_type"
        }
    .end annotation
.end method

.method private native setOffsetMode(JI)I
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "mNative",
            "offset_mode"
        }
    .end annotation
.end method

.method private native setRotation(JI)I
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "mNative",
            "rotation"
        }
    .end annotation
.end method

.method private native setSensorData(J[Ljava/lang/Object;I)I
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "mNative",
            "data",
            "sensor_type"
        }
    .end annotation
.end method

.method private native setSensorReliability(JII)I
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "mNative",
            "rel",
            "sensor_type"
        }
    .end annotation
.end method


# virtual methods
.method public calc()I
    .locals 4

    .line 210
    iget-wide v0, p0, Lcom/morphoinc/core/MorphoSensorFusion;->mNative:J

    const-wide/16 v2, 0x0

    cmp-long v2, v0, v2

    if-eqz v2, :cond_0

    .line 212
    invoke-direct {p0, v0, v1}, Lcom/morphoinc/core/MorphoSensorFusion;->calc(J)I

    move-result p0

    goto :goto_0

    :cond_0
    const p0, -0x7ffffffe

    :goto_0
    return p0
.end method

.method public finish()I
    .locals 6

    .line 96
    iget-wide v0, p0, Lcom/morphoinc/core/MorphoSensorFusion;->mNative:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-eqz v4, :cond_0

    .line 98
    invoke-direct {p0, v0, v1}, Lcom/morphoinc/core/MorphoSensorFusion;->finish(J)I

    move-result v0

    .line 99
    iget-wide v4, p0, Lcom/morphoinc/core/MorphoSensorFusion;->mNative:J

    invoke-direct {p0, v4, v5}, Lcom/morphoinc/core/MorphoSensorFusion;->deleteNativeObject(J)V

    .line 100
    iput-wide v2, p0, Lcom/morphoinc/core/MorphoSensorFusion;->mNative:J

    goto :goto_0

    :cond_0
    const v0, -0x7ffffffe

    :goto_0
    return v0
.end method

.method public initialize()I
    .locals 4

    .line 81
    iget-wide v0, p0, Lcom/morphoinc/core/MorphoSensorFusion;->mNative:J

    const-wide/16 v2, 0x0

    cmp-long v2, v0, v2

    if-eqz v2, :cond_0

    .line 83
    invoke-direct {p0, v0, v1}, Lcom/morphoinc/core/MorphoSensorFusion;->initialize(J)I

    move-result p0

    goto :goto_0

    :cond_0
    const p0, -0x7ffffffe

    :goto_0
    return p0
.end method

.method public outputRotationAngle([D)I
    .locals 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "angle"
        }
    .end annotation

    .line 238
    iget-wide v0, p0, Lcom/morphoinc/core/MorphoSensorFusion;->mNative:J

    const-wide/16 v2, 0x0

    cmp-long v2, v0, v2

    if-eqz v2, :cond_0

    .line 240
    invoke-direct {p0, v0, v1, p1}, Lcom/morphoinc/core/MorphoSensorFusion;->outputRotationAngle(J[D)I

    move-result p0

    goto :goto_0

    :cond_0
    const p0, -0x7ffffffe

    :goto_0
    return p0
.end method

.method public outputRotationMatrix3x3(I[D)I
    .locals 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "sensor_type",
            "dst_mat"
        }
    .end annotation

    .line 224
    iget-wide v0, p0, Lcom/morphoinc/core/MorphoSensorFusion;->mNative:J

    const-wide/16 v2, 0x0

    cmp-long v2, v0, v2

    if-eqz v2, :cond_0

    .line 226
    invoke-direct {p0, v0, v1, p1, p2}, Lcom/morphoinc/core/MorphoSensorFusion;->outputRotationMatrix3x3(JI[D)I

    move-result p0

    goto :goto_0

    :cond_0
    const p0, -0x7ffffffe

    :goto_0
    return p0
.end method

.method public setAppState(I)I
    .locals 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "state"
        }
    .end annotation

    .line 126
    iget-wide v0, p0, Lcom/morphoinc/core/MorphoSensorFusion;->mNative:J

    const-wide/16 v2, 0x0

    cmp-long v2, v0, v2

    if-eqz v2, :cond_0

    .line 128
    invoke-direct {p0, v0, v1, p1}, Lcom/morphoinc/core/MorphoSensorFusion;->setAppState(JI)I

    move-result p0

    goto :goto_0

    :cond_0
    const p0, -0x7ffffffe

    :goto_0
    return p0
.end method

.method public setMode(I)I
    .locals 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "mode"
        }
    .end annotation

    .line 112
    iget-wide v0, p0, Lcom/morphoinc/core/MorphoSensorFusion;->mNative:J

    const-wide/16 v2, 0x0

    cmp-long v2, v0, v2

    if-eqz v2, :cond_0

    .line 114
    invoke-direct {p0, v0, v1, p1}, Lcom/morphoinc/core/MorphoSensorFusion;->setMode(JI)I

    move-result p0

    goto :goto_0

    :cond_0
    const p0, -0x7ffffffe

    :goto_0
    return p0
.end method

.method public setOffset(Lcom/morphoinc/core/MorphoSensorFusion$SensorData;I)I
    .locals 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "data",
            "sensor_type"
        }
    .end annotation

    .line 182
    iget-wide v0, p0, Lcom/morphoinc/core/MorphoSensorFusion;->mNative:J

    const-wide/16 v2, 0x0

    cmp-long v2, v0, v2

    if-eqz v2, :cond_0

    .line 184
    invoke-direct {p0, v0, v1, p1, p2}, Lcom/morphoinc/core/MorphoSensorFusion;->setOffset(JLcom/morphoinc/core/MorphoSensorFusion$SensorData;I)I

    move-result p0

    goto :goto_0

    :cond_0
    const p0, -0x7ffffffe

    :goto_0
    return p0
.end method

.method public setOffsetMode(I)I
    .locals 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "offset_mode"
        }
    .end annotation

    .line 168
    iget-wide v0, p0, Lcom/morphoinc/core/MorphoSensorFusion;->mNative:J

    const-wide/16 v2, 0x0

    cmp-long v2, v0, v2

    if-eqz v2, :cond_0

    .line 170
    invoke-direct {p0, v0, v1, p1}, Lcom/morphoinc/core/MorphoSensorFusion;->setOffsetMode(JI)I

    move-result p0

    goto :goto_0

    :cond_0
    const p0, -0x7ffffffe

    :goto_0
    return p0
.end method

.method public setRotation(I)I
    .locals 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "rotation"
        }
    .end annotation

    .line 140
    iget-wide v0, p0, Lcom/morphoinc/core/MorphoSensorFusion;->mNative:J

    const-wide/16 v2, 0x0

    cmp-long v2, v0, v2

    if-eqz v2, :cond_0

    .line 142
    invoke-direct {p0, v0, v1, p1}, Lcom/morphoinc/core/MorphoSensorFusion;->setRotation(JI)I

    move-result p0

    goto :goto_0

    :cond_0
    const p0, -0x7ffffffe

    :goto_0
    return p0
.end method

.method public setSensorData([Ljava/lang/Object;I)I
    .locals 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "data",
            "sensor_type"
        }
    .end annotation

    .line 196
    iget-wide v0, p0, Lcom/morphoinc/core/MorphoSensorFusion;->mNative:J

    const-wide/16 v2, 0x0

    cmp-long v2, v0, v2

    if-eqz v2, :cond_0

    .line 198
    invoke-direct {p0, v0, v1, p1, p2}, Lcom/morphoinc/core/MorphoSensorFusion;->setSensorData(J[Ljava/lang/Object;I)I

    move-result p0

    goto :goto_0

    :cond_0
    const p0, -0x7ffffffe

    :goto_0
    return p0
.end method

.method public setSensorReliability(II)I
    .locals 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "rel",
            "sensor_type"
        }
    .end annotation

    .line 154
    iget-wide v0, p0, Lcom/morphoinc/core/MorphoSensorFusion;->mNative:J

    const-wide/16 v2, 0x0

    cmp-long v2, v0, v2

    if-eqz v2, :cond_0

    .line 156
    invoke-direct {p0, v0, v1, p1, p2}, Lcom/morphoinc/core/MorphoSensorFusion;->setSensorReliability(JII)I

    move-result p0

    goto :goto_0

    :cond_0
    const p0, -0x7ffffffe

    :goto_0
    return p0
.end method
