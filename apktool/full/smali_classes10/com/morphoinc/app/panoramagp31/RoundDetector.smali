.class public Lcom/morphoinc/app/panoramagp31/RoundDetector;
.super Ljava/lang/Object;
.source "RoundDetector.java"

# interfaces
.implements Landroid/hardware/SensorEventListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/morphoinc/app/panoramagp31/RoundDetector$LoopRange;,
        Lcom/morphoinc/app/panoramagp31/RoundDetector$LoopRangeLeft;
    }
.end annotation


# static fields
.field private static final MATRIX_SIZE:I = 0x10

.field public static final SynchronizedObject:Ljava/lang/Object;


# instance fields
.field protected isLandscape:Z

.field private mAccelerometerValues:[F

.field protected mClassName:Ljava/lang/String;

.field protected mCurrentDegreeLandscape:I

.field protected mCurrentDegreePortrait:I

.field protected mDirection:I

.field private mEndDegreeRange:Lcom/morphoinc/app/panoramagp31/RoundDetector$LoopRange;

.field private mI:[F

.field private mInR:[F

.field protected mIsEndOk:Z

.field private mMagneticValues:[F

.field private mOutR:[F

.field private mStartDegree:I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 112
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/morphoinc/app/panoramagp31/RoundDetector;->SynchronizedObject:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    .line 114
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 115
    invoke-direct {p0}, Lcom/morphoinc/app/panoramagp31/RoundDetector;->emptyRange()Lcom/morphoinc/app/panoramagp31/RoundDetector$LoopRange;

    move-result-object v0

    iput-object v0, p0, Lcom/morphoinc/app/panoramagp31/RoundDetector;->mEndDegreeRange:Lcom/morphoinc/app/panoramagp31/RoundDetector$LoopRange;

    const/4 v0, 0x1

    .line 116
    iput v0, p0, Lcom/morphoinc/app/panoramagp31/RoundDetector;->mDirection:I

    const/16 v0, 0x10

    new-array v1, v0, [F

    .line 118
    iput-object v1, p0, Lcom/morphoinc/app/panoramagp31/RoundDetector;->mInR:[F

    new-array v1, v0, [F

    .line 119
    iput-object v1, p0, Lcom/morphoinc/app/panoramagp31/RoundDetector;->mOutR:[F

    new-array v0, v0, [F

    .line 120
    iput-object v0, p0, Lcom/morphoinc/app/panoramagp31/RoundDetector;->mI:[F

    const/4 v0, 0x0

    new-array v1, v0, [F

    .line 122
    iput-object v1, p0, Lcom/morphoinc/app/panoramagp31/RoundDetector;->mMagneticValues:[F

    new-array v0, v0, [F

    .line 123
    iput-object v0, p0, Lcom/morphoinc/app/panoramagp31/RoundDetector;->mAccelerometerValues:[F

    const-string v0, "RoundDetector"

    .line 125
    iput-object v0, p0, Lcom/morphoinc/app/panoramagp31/RoundDetector;->mClassName:Ljava/lang/String;

    return-void
.end method

.method private static correctionCircleDegree(I)I
    .locals 1

    .line 0
    const/16 v0, 0x168

    if-gez p0, :cond_0

    add-int/2addr p0, v0

    return p0

    :cond_0
    if-ge v0, p0, :cond_1

    sub-int/2addr p0, v0

    :cond_1
    return p0
.end method

.method private emptyRange()Lcom/morphoinc/app/panoramagp31/RoundDetector$LoopRange;
    .locals 3

    .line 87
    new-instance v0, Lcom/morphoinc/app/panoramagp31/RoundDetector$LoopRange;

    const/4 v1, -0x1

    const/16 v2, 0x168

    invoke-direct {v0, p0, v1, v1, v2}, Lcom/morphoinc/app/panoramagp31/RoundDetector$LoopRange;-><init>(Lcom/morphoinc/app/panoramagp31/RoundDetector;III)V

    return-object v0
.end method

.method protected static radianToDegree(F)I
    .locals 2

    float-to-double v0, p0

    .line 266
    invoke-static {v0, v1}, Ljava/lang/Math;->toDegrees(D)D

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Math;->floor(D)D

    move-result-wide v0

    double-to-int p0, v0

    return p0
.end method


# virtual methods
.method protected currentDegree()I
    .locals 1

    .line 187
    iget-boolean v0, p0, Lcom/morphoinc/app/panoramagp31/RoundDetector;->isLandscape:Z

    if-eqz v0, :cond_0

    iget p0, p0, Lcom/morphoinc/app/panoramagp31/RoundDetector;->mCurrentDegreeLandscape:I

    goto :goto_0

    :cond_0
    iget p0, p0, Lcom/morphoinc/app/panoramagp31/RoundDetector;->mCurrentDegreePortrait:I

    :goto_0
    return p0
.end method

.method public currentDegree0Base()I
    .locals 1

    .line 191
    invoke-virtual {p0}, Lcom/morphoinc/app/panoramagp31/RoundDetector;->currentDegree()I

    move-result v0

    .line 192
    iget p0, p0, Lcom/morphoinc/app/panoramagp31/RoundDetector;->mDirection:I

    if-eqz p0, :cond_0

    rsub-int v0, v0, 0x168

    :cond_0
    return v0
.end method

.method public detect()Z
    .locals 4

    .line 199
    sget-object v0, Lcom/morphoinc/app/panoramagp31/RoundDetector;->SynchronizedObject:Ljava/lang/Object;

    monitor-enter v0

    .line 200
    :try_start_0
    iget-boolean v1, p0, Lcom/morphoinc/app/panoramagp31/RoundDetector;->mIsEndOk:Z

    const/4 v2, 0x0

    if-nez v1, :cond_0

    .line 201
    monitor-exit v0

    return v2

    .line 204
    :cond_0
    iget v1, p0, Lcom/morphoinc/app/panoramagp31/RoundDetector;->mDirection:I

    const/4 v3, 0x1

    if-nez v1, :cond_2

    .line 206
    iget v1, p0, Lcom/morphoinc/app/panoramagp31/RoundDetector;->mStartDegree:I

    invoke-virtual {p0}, Lcom/morphoinc/app/panoramagp31/RoundDetector;->currentDegree()I

    move-result p0

    if-lt v1, p0, :cond_1

    move v2, v3

    :cond_1
    monitor-exit v0

    return v2

    .line 209
    :cond_2
    iget v1, p0, Lcom/morphoinc/app/panoramagp31/RoundDetector;->mStartDegree:I

    invoke-virtual {p0}, Lcom/morphoinc/app/panoramagp31/RoundDetector;->currentDegree()I

    move-result p0

    if-gt v1, p0, :cond_3

    move v2, v3

    :cond_3
    monitor-exit v0

    return v2

    :catchall_0
    move-exception p0

    .line 210
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method

.method public getName()Ljava/lang/String;
    .locals 0

    .line 129
    iget-object p0, p0, Lcom/morphoinc/app/panoramagp31/RoundDetector;->mClassName:Ljava/lang/String;

    return-object p0
.end method

.method public onAccuracyChanged(Landroid/hardware/Sensor;I)V
    .locals 0

    .line 0
    return-void
.end method

.method public onSensorChanged(Landroid/hardware/SensorEvent;)V
    .locals 6

    .line 218
    iget-object v0, p1, Landroid/hardware/SensorEvent;->sensor:Landroid/hardware/Sensor;

    invoke-virtual {v0}, Landroid/hardware/Sensor;->getType()I

    move-result v0

    const/4 v1, 0x1

    if-eq v0, v1, :cond_1

    const/4 v2, 0x2

    if-eq v0, v2, :cond_0

    return-void

    .line 223
    :cond_0
    iget-object p1, p1, Landroid/hardware/SensorEvent;->values:[F

    invoke-virtual {p1}, [F->clone()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [F

    iput-object p1, p0, Lcom/morphoinc/app/panoramagp31/RoundDetector;->mMagneticValues:[F

    goto :goto_0

    .line 220
    :cond_1
    iget-object p1, p1, Landroid/hardware/SensorEvent;->values:[F

    invoke-virtual {p1}, [F->clone()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [F

    iput-object p1, p0, Lcom/morphoinc/app/panoramagp31/RoundDetector;->mAccelerometerValues:[F

    .line 229
    :goto_0
    iget-object p1, p0, Lcom/morphoinc/app/panoramagp31/RoundDetector;->mMagneticValues:[F

    array-length v0, p1

    if-lez v0, :cond_5

    iget-object v0, p0, Lcom/morphoinc/app/panoramagp31/RoundDetector;->mAccelerometerValues:[F

    array-length v2, v0

    if-gtz v2, :cond_2

    goto :goto_1

    .line 233
    :cond_2
    iget-object v2, p0, Lcom/morphoinc/app/panoramagp31/RoundDetector;->mInR:[F

    iget-object v3, p0, Lcom/morphoinc/app/panoramagp31/RoundDetector;->mI:[F

    invoke-static {v2, v3, v0, p1}, Landroid/hardware/SensorManager;->getRotationMatrix([F[F[F[F)Z

    const/4 p1, 0x3

    new-array v0, p1, [F

    .line 237
    iget-object v2, p0, Lcom/morphoinc/app/panoramagp31/RoundDetector;->mInR:[F

    const/16 v3, 0x81

    iget-object v4, p0, Lcom/morphoinc/app/panoramagp31/RoundDetector;->mOutR:[F

    invoke-static {v2, p1, v3, v4}, Landroid/hardware/SensorManager;->remapCoordinateSystem([FII[F)Z

    .line 238
    iget-object v2, p0, Lcom/morphoinc/app/panoramagp31/RoundDetector;->mOutR:[F

    invoke-static {v2, v0}, Landroid/hardware/SensorManager;->getOrientation([F[F)[F

    const/4 v2, 0x0

    aget v3, v0, v2

    .line 239
    invoke-static {v3}, Lcom/morphoinc/app/panoramagp31/RoundDetector;->radianToDegree(F)I

    move-result v3

    if-gez v3, :cond_3

    add-int/lit16 v3, v3, 0x168

    .line 244
    :cond_3
    iget-object v4, p0, Lcom/morphoinc/app/panoramagp31/RoundDetector;->mInR:[F

    iget-object v5, p0, Lcom/morphoinc/app/panoramagp31/RoundDetector;->mOutR:[F

    invoke-static {v4, v1, p1, v5}, Landroid/hardware/SensorManager;->remapCoordinateSystem([FII[F)Z

    .line 245
    iget-object p1, p0, Lcom/morphoinc/app/panoramagp31/RoundDetector;->mOutR:[F

    invoke-static {p1, v0}, Landroid/hardware/SensorManager;->getOrientation([F[F)[F

    aget p1, v0, v2

    .line 246
    invoke-static {p1}, Lcom/morphoinc/app/panoramagp31/RoundDetector;->radianToDegree(F)I

    move-result p1

    if-gez p1, :cond_4

    add-int/lit16 p1, p1, 0x168

    .line 251
    :cond_4
    sget-object v0, Lcom/morphoinc/app/panoramagp31/RoundDetector;->SynchronizedObject:Ljava/lang/Object;

    monitor-enter v0

    .line 252
    :try_start_0
    iput v3, p0, Lcom/morphoinc/app/panoramagp31/RoundDetector;->mCurrentDegreeLandscape:I

    .line 253
    iput p1, p0, Lcom/morphoinc/app/panoramagp31/RoundDetector;->mCurrentDegreePortrait:I

    .line 256
    iget-object p1, p0, Lcom/morphoinc/app/panoramagp31/RoundDetector;->mEndDegreeRange:Lcom/morphoinc/app/panoramagp31/RoundDetector$LoopRange;

    invoke-virtual {p0}, Lcom/morphoinc/app/panoramagp31/RoundDetector;->currentDegree()I

    move-result v1

    invoke-virtual {p1, v1}, Lcom/morphoinc/app/panoramagp31/RoundDetector$LoopRange;->contains(I)Z

    move-result p1

    iput-boolean p1, p0, Lcom/morphoinc/app/panoramagp31/RoundDetector;->mIsEndOk:Z

    .line 257
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0

    :cond_5
    :goto_1
    return-void
.end method

.method public setStartPosition(IIFFZ)V
    .locals 5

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

    .line 133
    :goto_1
    iput-boolean p1, p0, Lcom/morphoinc/app/panoramagp31/RoundDetector;->isLandscape:Z

    if-eqz p1, :cond_2

    float-to-int p1, p3

    goto :goto_2

    :cond_2
    float-to-int p1, p4

    .line 135
    :goto_2
    sget-object p3, Lcom/morphoinc/app/panoramagp31/RoundDetector;->SynchronizedObject:Ljava/lang/Object;

    monitor-enter p3

    if-eqz p5, :cond_3

    .line 138
    :try_start_0
    invoke-virtual {p0}, Lcom/morphoinc/app/panoramagp31/RoundDetector;->currentDegree()I

    move-result p4

    goto :goto_3

    :catchall_0
    move-exception p0

    goto/16 :goto_6

    :cond_3
    if-nez p2, :cond_4

    .line 142
    invoke-virtual {p0}, Lcom/morphoinc/app/panoramagp31/RoundDetector;->currentDegree()I

    move-result p4

    add-int/lit8 p5, p1, 0x0

    add-int/2addr p4, p5

    invoke-static {p4}, Lcom/morphoinc/app/panoramagp31/RoundDetector;->correctionCircleDegree(I)I

    move-result p4

    goto :goto_3

    .line 145
    :cond_4
    invoke-virtual {p0}, Lcom/morphoinc/app/panoramagp31/RoundDetector;->currentDegree()I

    move-result p4

    add-int/lit8 p5, p1, 0x0

    sub-int/2addr p4, p5

    invoke-static {p4}, Lcom/morphoinc/app/panoramagp31/RoundDetector;->correctionCircleDegree(I)I

    move-result p4

    :goto_3
    const/4 p5, 0x2

    if-eqz p2, :cond_6

    if-eq p2, v0, :cond_5

    .line 158
    iput-boolean v1, p0, Lcom/morphoinc/app/panoramagp31/RoundDetector;->mIsEndOk:Z

    .line 159
    invoke-direct {p0}, Lcom/morphoinc/app/panoramagp31/RoundDetector;->emptyRange()Lcom/morphoinc/app/panoramagp31/RoundDetector$LoopRange;

    move-result-object p1

    iput-object p1, p0, Lcom/morphoinc/app/panoramagp31/RoundDetector;->mEndDegreeRange:Lcom/morphoinc/app/panoramagp31/RoundDetector$LoopRange;

    const-string p0, "Camera2App"

    const-string p1, "Unsupported Direction."

    .line 160
    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 161
    monitor-exit p3

    return-void

    :cond_5
    mul-int/lit8 v2, p1, 0x3

    .line 152
    div-int/2addr v2, p5

    sub-int v2, p4, v2

    goto :goto_4

    :cond_6
    add-int v2, p4, p1

    .line 163
    :goto_4
    div-int/2addr p1, p5

    add-int/2addr p1, v2

    .line 164
    invoke-static {v2}, Lcom/morphoinc/app/panoramagp31/RoundDetector;->correctionCircleDegree(I)I

    move-result v2

    .line 165
    invoke-static {p1}, Lcom/morphoinc/app/panoramagp31/RoundDetector;->correctionCircleDegree(I)I

    move-result p1

    const/16 v3, 0x168

    if-nez p2, :cond_8

    if-ge v2, p4, :cond_7

    move v2, v3

    .line 171
    :cond_7
    new-instance v4, Lcom/morphoinc/app/panoramagp31/RoundDetector$LoopRangeLeft;

    invoke-direct {v4, p0, v2, p1, v3}, Lcom/morphoinc/app/panoramagp31/RoundDetector$LoopRangeLeft;-><init>(Lcom/morphoinc/app/panoramagp31/RoundDetector;III)V

    iput-object v4, p0, Lcom/morphoinc/app/panoramagp31/RoundDetector;->mEndDegreeRange:Lcom/morphoinc/app/panoramagp31/RoundDetector$LoopRange;

    goto :goto_5

    :cond_8
    if-ge p4, p1, :cond_9

    move p1, v1

    .line 176
    :cond_9
    new-instance v4, Lcom/morphoinc/app/panoramagp31/RoundDetector$LoopRange;

    invoke-direct {v4, p0, v2, p1, v3}, Lcom/morphoinc/app/panoramagp31/RoundDetector$LoopRange;-><init>(Lcom/morphoinc/app/panoramagp31/RoundDetector;III)V

    iput-object v4, p0, Lcom/morphoinc/app/panoramagp31/RoundDetector;->mEndDegreeRange:Lcom/morphoinc/app/panoramagp31/RoundDetector$LoopRange;

    .line 179
    :goto_5
    iput p2, p0, Lcom/morphoinc/app/panoramagp31/RoundDetector;->mDirection:I

    .line 180
    iput p4, p0, Lcom/morphoinc/app/panoramagp31/RoundDetector;->mStartDegree:I

    .line 181
    iput-boolean v1, p0, Lcom/morphoinc/app/panoramagp31/RoundDetector;->mIsEndOk:Z

    const-string p1, "Camera2App"

    .line 182
    sget-object p2, Ljava/util/Locale;->US:Ljava/util/Locale;

    const-string p4, "%s, start:%d(>>%d)"

    const/4 v2, 0x3

    new-array v2, v2, [Ljava/lang/Object;

    iget-object v3, p0, Lcom/morphoinc/app/panoramagp31/RoundDetector;->mEndDegreeRange:Lcom/morphoinc/app/panoramagp31/RoundDetector$LoopRange;

    invoke-virtual {v3}, Lcom/morphoinc/app/panoramagp31/RoundDetector$LoopRange;->toString()Ljava/lang/String;

    move-result-object v3

    aput-object v3, v2, v1

    invoke-virtual {p0}, Lcom/morphoinc/app/panoramagp31/RoundDetector;->currentDegree()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    aput-object v1, v2, v0

    iget p0, p0, Lcom/morphoinc/app/panoramagp31/RoundDetector;->mStartDegree:I

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    aput-object p0, v2, p5

    invoke-static {p2, p4, v2}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 183
    monitor-exit p3

    return-void

    :goto_6
    monitor-exit p3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method

.method public stop()V
    .locals 0

    .line 0
    return-void
.end method
