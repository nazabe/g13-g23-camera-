.class public Lcom/morphoinc/app/panoramagp31/GyroscopeRoundDetector;
.super Lcom/morphoinc/app/panoramagp31/RoundDetector;
.source "GyroscopeRoundDetector.java"


# static fields
.field private static final NS2S:F = 1.0E-9f

.field private static final TAG:Ljava/lang/String; = "CAM_GyroscopeRoundDetector"


# instance fields
.field private mLastTimestamp:F

.field private mRadianLandscape:F

.field private mRadianPortrait:F

.field private mTargetDegree:F

.field private useSensor:Z


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 22
    invoke-direct {p0}, Lcom/morphoinc/app/panoramagp31/RoundDetector;-><init>()V

    const/high16 v0, 0x43b40000    # 360.0f

    .line 19
    iput v0, p0, Lcom/morphoinc/app/panoramagp31/GyroscopeRoundDetector;->mTargetDegree:F

    const-string v0, "GyroscopeRoundDetector"

    .line 23
    iput-object v0, p0, Lcom/morphoinc/app/panoramagp31/RoundDetector;->mClassName:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public detect()Z
    .locals 10

    .line 53
    sget-object v0, Lcom/morphoinc/app/panoramagp31/RoundDetector;->SynchronizedObject:Ljava/lang/Object;

    monitor-enter v0

    .line 54
    :try_start_0
    iget-boolean v1, p0, Lcom/morphoinc/app/panoramagp31/RoundDetector;->mIsEndOk:Z

    const/4 v2, 0x0

    if-nez v1, :cond_0

    .line 55
    monitor-exit v0

    return v2

    .line 58
    :cond_0
    iget v1, p0, Lcom/morphoinc/app/panoramagp31/RoundDetector;->mDirection:I

    const/4 v3, 0x1

    if-nez v1, :cond_2

    .line 60
    iget v1, p0, Lcom/morphoinc/app/panoramagp31/GyroscopeRoundDetector;->mTargetDegree:F

    invoke-virtual {p0}, Lcom/morphoinc/app/panoramagp31/RoundDetector;->currentDegree()I

    move-result p0

    int-to-float p0, p0

    cmpg-float p0, v1, p0

    if-gtz p0, :cond_1

    move v2, v3

    :cond_1
    monitor-exit v0

    return v2

    .line 63
    :cond_2
    invoke-virtual {p0}, Lcom/morphoinc/app/panoramagp31/RoundDetector;->currentDegree()I

    move-result v1

    int-to-double v4, v1

    iget p0, p0, Lcom/morphoinc/app/panoramagp31/GyroscopeRoundDetector;->mTargetDegree:F

    float-to-double v6, p0

    const-wide v8, 0x4076800000000000L    # 360.0

    sub-double/2addr v8, v6

    cmpg-double p0, v4, v8

    if-gtz p0, :cond_3

    move v2, v3

    :cond_3
    monitor-exit v0

    return v2

    :catchall_0
    move-exception p0

    .line 64
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method

.method public onSensorChanged(Landroid/hardware/SensorEvent;)V
    .locals 8

    .line 77
    iget-object v0, p1, Landroid/hardware/SensorEvent;->sensor:Landroid/hardware/Sensor;

    invoke-virtual {v0}, Landroid/hardware/Sensor;->getType()I

    move-result v0

    const/4 v1, 0x4

    if-eq v0, v1, :cond_0

    iget-object v0, p1, Landroid/hardware/SensorEvent;->sensor:Landroid/hardware/Sensor;

    invoke-virtual {v0}, Landroid/hardware/Sensor;->getType()I

    move-result v0

    const/16 v1, 0x10

    if-eq v0, v1, :cond_0

    return-void

    .line 81
    :cond_0
    sget-object v0, Lcom/morphoinc/app/panoramagp31/RoundDetector;->SynchronizedObject:Ljava/lang/Object;

    monitor-enter v0

    .line 82
    :try_start_0
    iget-boolean v1, p0, Lcom/morphoinc/app/panoramagp31/GyroscopeRoundDetector;->useSensor:Z

    if-nez v1, :cond_1

    .line 83
    monitor-exit v0

    return-void

    .line 86
    :cond_1
    iget v1, p0, Lcom/morphoinc/app/panoramagp31/GyroscopeRoundDetector;->mLastTimestamp:F

    const/4 v2, 0x0

    cmpl-float v2, v1, v2

    const/4 v3, 0x0

    const/4 v4, 0x1

    if-eqz v2, :cond_2

    .line 87
    iget-wide v5, p1, Landroid/hardware/SensorEvent;->timestamp:J

    long-to-float v2, v5

    sub-float/2addr v2, v1

    const v1, 0x3089705f    # 1.0E-9f

    mul-float/2addr v2, v1

    .line 88
    iget-object v1, p1, Landroid/hardware/SensorEvent;->values:[F

    aget v5, v1, v3

    .line 89
    aget v1, v1, v4

    .line 92
    iget v6, p0, Lcom/morphoinc/app/panoramagp31/GyroscopeRoundDetector;->mRadianLandscape:F

    mul-float/2addr v5, v2

    add-float/2addr v6, v5

    iput v6, p0, Lcom/morphoinc/app/panoramagp31/GyroscopeRoundDetector;->mRadianLandscape:F

    .line 93
    iget v5, p0, Lcom/morphoinc/app/panoramagp31/GyroscopeRoundDetector;->mRadianPortrait:F

    mul-float/2addr v1, v2

    add-float/2addr v5, v1

    iput v5, p0, Lcom/morphoinc/app/panoramagp31/GyroscopeRoundDetector;->mRadianPortrait:F

    .line 96
    :cond_2
    iget-wide v1, p1, Landroid/hardware/SensorEvent;->timestamp:J

    long-to-float p1, v1

    iput p1, p0, Lcom/morphoinc/app/panoramagp31/GyroscopeRoundDetector;->mLastTimestamp:F

    .line 97
    iget p1, p0, Lcom/morphoinc/app/panoramagp31/GyroscopeRoundDetector;->mRadianLandscape:F

    invoke-static {p1}, Lcom/morphoinc/app/panoramagp31/RoundDetector;->radianToDegree(F)I

    move-result p1

    .line 98
    iget v1, p0, Lcom/morphoinc/app/panoramagp31/GyroscopeRoundDetector;->mRadianPortrait:F

    invoke-static {v1}, Lcom/morphoinc/app/panoramagp31/RoundDetector;->radianToDegree(F)I

    move-result v1

    const-string v2, "CAM_GyroscopeRoundDetector"

    .line 99
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "onSensorChanged, degreeLandscape = "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, ", degreePortrait = "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v2, v5}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    if-gtz p1, :cond_3

    .line 102
    iget v2, p0, Lcom/morphoinc/app/panoramagp31/RoundDetector;->mDirection:I

    if-ne v2, v4, :cond_3

    add-int/lit16 p1, p1, 0x168

    :cond_3
    if-gtz v1, :cond_4

    .line 105
    iget v2, p0, Lcom/morphoinc/app/panoramagp31/RoundDetector;->mDirection:I

    if-ne v2, v4, :cond_4

    add-int/lit16 v1, v1, 0x168

    .line 109
    :cond_4
    iget-boolean v2, p0, Lcom/morphoinc/app/panoramagp31/RoundDetector;->isLandscape:Z

    if-eqz v2, :cond_5

    move v5, p1

    goto :goto_0

    :cond_5
    move v5, v1

    :goto_0
    if-eqz v2, :cond_6

    .line 110
    iget v2, p0, Lcom/morphoinc/app/panoramagp31/RoundDetector;->mCurrentDegreeLandscape:I

    goto :goto_1

    :cond_6
    iget v2, p0, Lcom/morphoinc/app/panoramagp31/RoundDetector;->mCurrentDegreePortrait:I

    .line 114
    :goto_1
    iget v6, p0, Lcom/morphoinc/app/panoramagp31/RoundDetector;->mDirection:I

    const/16 v7, 0xb4

    if-eqz v6, :cond_9

    if-eqz v2, :cond_8

    if-lt v2, v5, :cond_7

    sub-int/2addr v5, v2

    .line 119
    invoke-static {v5}, Ljava/lang/Math;->abs(I)I

    move-result v5

    if-ge v5, v7, :cond_7

    goto :goto_2

    :cond_7
    move v5, v3

    goto :goto_3

    :cond_8
    :goto_2
    move v5, v4

    goto :goto_3

    :cond_9
    if-eqz v2, :cond_8

    if-gt v2, v5, :cond_7

    sub-int/2addr v5, v2

    .line 116
    invoke-static {v5}, Ljava/lang/Math;->abs(I)I

    move-result v5

    if-ge v5, v7, :cond_7

    goto :goto_2

    :goto_3
    if-eqz v5, :cond_a

    .line 124
    iput p1, p0, Lcom/morphoinc/app/panoramagp31/RoundDetector;->mCurrentDegreeLandscape:I

    .line 125
    iput v1, p0, Lcom/morphoinc/app/panoramagp31/RoundDetector;->mCurrentDegreePortrait:I

    .line 129
    :cond_a
    iget-boolean p1, p0, Lcom/morphoinc/app/panoramagp31/RoundDetector;->mIsEndOk:Z

    if-nez p1, :cond_c

    .line 130
    invoke-virtual {p0}, Lcom/morphoinc/app/panoramagp31/RoundDetector;->currentDegree()I

    move-result p1

    if-gt v7, p1, :cond_b

    invoke-virtual {p0}, Lcom/morphoinc/app/panoramagp31/RoundDetector;->currentDegree()I

    move-result p1

    const/16 v1, 0xbe

    if-gt p1, v1, :cond_b

    move v3, v4

    :cond_b
    iput-boolean v3, p0, Lcom/morphoinc/app/panoramagp31/RoundDetector;->mIsEndOk:Z

    :cond_c
    const-string p1, "CAM_GyroscopeRoundDetector"

    .line 132
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "onSensorChanged, mCurrentDegreeLandscape = "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v3, p0, Lcom/morphoinc/app/panoramagp31/RoundDetector;->mCurrentDegreeLandscape:I

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, ", mCurrentDegreePortrait = "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v3, p0, Lcom/morphoinc/app/panoramagp31/RoundDetector;->mCurrentDegreePortrait:I

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, ", currentDegree = "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", mIsEndOk = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v2, p0, Lcom/morphoinc/app/panoramagp31/RoundDetector;->mIsEndOk:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v2, ", mDirection = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p0, p0, Lcom/morphoinc/app/panoramagp31/RoundDetector;->mDirection:I

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 135
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method

.method public setStartPosition(IIFFZ)V
    .locals 5

    const-string v0, "CAM_GyroscopeRoundDetector"

    .line 28
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "setStartPosition, rotation = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", direction = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", wide[H,V] = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v2, ","

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p4}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v2, ", make_360 = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p5}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v0, 0x1

    const/4 v1, 0x0

    if-eqz p1, :cond_1

    const/16 v2, 0xb4

    if-ne p1, v2, :cond_0

    goto :goto_0

    :cond_0
    move p1, v1

    goto :goto_1

    :cond_1
    :goto_0
    move p1, v0

    .line 30
    :goto_1
    iput-boolean p1, p0, Lcom/morphoinc/app/panoramagp31/RoundDetector;->isLandscape:Z

    .line 31
    sget-object p1, Lcom/morphoinc/app/panoramagp31/RoundDetector;->SynchronizedObject:Ljava/lang/Object;

    monitor-enter p1

    const/4 v2, 0x0

    .line 32
    :try_start_0
    iput v2, p0, Lcom/morphoinc/app/panoramagp31/GyroscopeRoundDetector;->mLastTimestamp:F

    .line 33
    iput v2, p0, Lcom/morphoinc/app/panoramagp31/GyroscopeRoundDetector;->mRadianLandscape:F

    .line 34
    iput v2, p0, Lcom/morphoinc/app/panoramagp31/GyroscopeRoundDetector;->mRadianPortrait:F

    const/16 v3, 0x168

    if-nez p2, :cond_2

    move v4, v1

    goto :goto_2

    :cond_2
    move v4, v3

    .line 35
    :goto_2
    iput v4, p0, Lcom/morphoinc/app/panoramagp31/RoundDetector;->mCurrentDegreeLandscape:I

    if-nez p2, :cond_3

    move v3, v1

    .line 36
    :cond_3
    iput v3, p0, Lcom/morphoinc/app/panoramagp31/RoundDetector;->mCurrentDegreePortrait:I

    .line 37
    iput p2, p0, Lcom/morphoinc/app/panoramagp31/RoundDetector;->mDirection:I

    .line 38
    iput-boolean v1, p0, Lcom/morphoinc/app/panoramagp31/RoundDetector;->mIsEndOk:Z

    .line 39
    iput-boolean v0, p0, Lcom/morphoinc/app/panoramagp31/GyroscopeRoundDetector;->useSensor:Z

    if-nez p5, :cond_5

    .line 41
    iget-boolean p2, p0, Lcom/morphoinc/app/panoramagp31/RoundDetector;->isLandscape:Z

    const/high16 p5, 0x43b40000    # 360.0f

    if-eqz p2, :cond_4

    sub-float/2addr p5, p3

    add-float/2addr p5, v2

    .line 42
    iput p5, p0, Lcom/morphoinc/app/panoramagp31/GyroscopeRoundDetector;->mTargetDegree:F

    goto :goto_3

    :cond_4
    sub-float/2addr p5, p4

    add-float/2addr p5, v2

    .line 44
    iput p5, p0, Lcom/morphoinc/app/panoramagp31/GyroscopeRoundDetector;->mTargetDegree:F

    .line 48
    :cond_5
    :goto_3
    monitor-exit p1

    return-void

    :catchall_0
    move-exception p0

    monitor-exit p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method

.method public stop()V
    .locals 2

    .line 69
    sget-object v0, Lcom/morphoinc/app/panoramagp31/RoundDetector;->SynchronizedObject:Ljava/lang/Object;

    monitor-enter v0

    const/4 v1, 0x0

    .line 71
    :try_start_0
    iput-boolean v1, p0, Lcom/morphoinc/app/panoramagp31/GyroscopeRoundDetector;->useSensor:Z

    .line 72
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method
