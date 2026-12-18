.class public Lcom/camera/panorama/SensorFusion;
.super Ljava/lang/Object;
.source "SensorFusion.java"

# interfaces
.implements Landroid/hardware/SensorEventListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/camera/panorama/SensorFusion$OnSensorEventChanged;
    }
.end annotation


# static fields
.field private static final INDEX_AXIS_X:I = 0x0

.field private static final INDEX_AXIS_Y:I = 0x1

.field private static final INDEX_AXIS_Z:I = 0x2

.field private static final RADIAN_2_PI:D = 6.283185307179586

.field private static final RADIAN_300_DEGREE:D = 5.235987755982989

.field private static mHandler:Landroid/os/Handler;


# instance fields
.field private iCurrentAccuracy:I

.field private iDirection:I

.field private iOrientation:I

.field private isDirectionConfirmed:Z

.field private isRegistered:Z

.field lastXRadian:F

.field lastYRadian:F

.field mAxisRotation:[F

.field private mContext:Landroid/content/Context;

.field mGravity:[F

.field private mListener:Lcom/camera/panorama/SensorFusion$OnSensorEventChanged;

.field mOrientation:[F

.field mRotationMatrix:[F

.field private mSensorManager:Landroid/hardware/SensorManager;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 34
    new-instance v0, Landroid/os/Handler;

    invoke-direct {v0}, Landroid/os/Handler;-><init>()V

    sput-object v0, Lcom/camera/panorama/SensorFusion;->mHandler:Landroid/os/Handler;

    return-void
.end method

.method protected constructor <init>(Landroid/content/Context;)V
    .locals 1

    .line 36
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x4

    new-array v0, v0, [F

    .line 23
    iput-object v0, p0, Lcom/camera/panorama/SensorFusion;->mOrientation:[F

    const/4 v0, 0x3

    new-array v0, v0, [F

    .line 24
    iput-object v0, p0, Lcom/camera/panorama/SensorFusion;->mAxisRotation:[F

    .line 37
    iput-object p1, p0, Lcom/camera/panorama/SensorFusion;->mContext:Landroid/content/Context;

    const-string v0, "sensor"

    .line 38
    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/hardware/SensorManager;

    iput-object p1, p0, Lcom/camera/panorama/SensorFusion;->mSensorManager:Landroid/hardware/SensorManager;

    return-void
.end method

.method static synthetic access$000(Lcom/camera/panorama/SensorFusion;)Z
    .locals 0

    .line 11
    iget-boolean p0, p0, Lcom/camera/panorama/SensorFusion;->isDirectionConfirmed:Z

    return p0
.end method

.method static synthetic access$002(Lcom/camera/panorama/SensorFusion;Z)Z
    .locals 0

    .line 11
    iput-boolean p1, p0, Lcom/camera/panorama/SensorFusion;->isDirectionConfirmed:Z

    return p1
.end method

.method static synthetic access$100(Lcom/camera/panorama/SensorFusion;)I
    .locals 0

    .line 11
    iget p0, p0, Lcom/camera/panorama/SensorFusion;->iDirection:I

    return p0
.end method

.method static synthetic access$102(Lcom/camera/panorama/SensorFusion;I)I
    .locals 0

    .line 11
    iput p1, p0, Lcom/camera/panorama/SensorFusion;->iDirection:I

    return p1
.end method

.method static synthetic access$200(Lcom/camera/panorama/SensorFusion;)Lcom/camera/panorama/SensorFusion$OnSensorEventChanged;
    .locals 0

    .line 11
    iget-object p0, p0, Lcom/camera/panorama/SensorFusion;->mListener:Lcom/camera/panorama/SensorFusion$OnSensorEventChanged;

    return-object p0
.end method

.method private calculateGravity(FF)V
    .locals 7

    div-float/2addr p1, p2

    float-to-double v0, p1

    .line 106
    invoke-static {v0, v1}, Ljava/lang/Math;->atan(D)D

    move-result-wide v0

    .line 108
    invoke-static {v0, v1}, Ljava/lang/Math;->toDegrees(D)D

    move-result-wide v0

    double-to-float p1, v0

    const/4 v0, 0x0

    cmpl-float p2, p2, v0

    const/4 v0, 0x1

    const/4 v1, 0x3

    const/high16 v2, -0x3db80000    # -50.0f

    const/high16 v3, -0x3de00000    # -40.0f

    const/high16 v4, 0x42480000    # 50.0f

    const/high16 v5, 0x42200000    # 40.0f

    const/4 v6, 0x0

    if-lez p2, :cond_2

    cmpg-float p2, p1, v5

    if-gez p2, :cond_0

    cmpl-float p2, p1, v3

    if-lez p2, :cond_0

    goto :goto_1

    :cond_0
    cmpl-float p2, p1, v4

    if-lez p2, :cond_1

    goto :goto_2

    :cond_1
    cmpg-float p1, p1, v2

    if-gez p1, :cond_5

    goto :goto_0

    :cond_2
    cmpg-float p2, p1, v5

    if-gez p2, :cond_3

    cmpl-float p2, p1, v3

    if-lez p2, :cond_3

    const/4 v0, 0x2

    goto :goto_2

    :cond_3
    cmpl-float p2, p1, v4

    if-lez p2, :cond_4

    :goto_0
    move v0, v1

    goto :goto_2

    :cond_4
    cmpg-float p1, p1, v2

    if-gez p1, :cond_5

    goto :goto_2

    :cond_5
    :goto_1
    move v0, v6

    .line 139
    :goto_2
    iget p1, p0, Lcom/camera/panorama/SensorFusion;->iOrientation:I

    if-eq p1, v0, :cond_6

    .line 141
    iput v0, p0, Lcom/camera/panorama/SensorFusion;->iOrientation:I

    .line 142
    iget-object p0, p0, Lcom/camera/panorama/SensorFusion;->mListener:Lcom/camera/panorama/SensorFusion$OnSensorEventChanged;

    if-eqz p0, :cond_6

    .line 143
    invoke-interface {p0, v0}, Lcom/camera/panorama/SensorFusion$OnSensorEventChanged;->onOrientationSensorChanged(I)V

    :cond_6
    return-void
.end method


# virtual methods
.method protected getAxisRotation()[F
    .locals 8

    .line 202
    iget-object v0, p0, Lcom/camera/panorama/SensorFusion;->mOrientation:[F

    const/4 v1, 0x0

    aget v0, v0, v1

    .line 203
    iget v2, p0, Lcom/camera/panorama/SensorFusion;->lastXRadian:F

    sub-float v3, v0, v2

    sub-float v2, v0, v2

    .line 204
    invoke-static {v2}, Ljava/lang/Math;->abs(F)F

    move-result v2

    float-to-double v4, v2

    const-wide v6, 0x4014f1a6c638d03fL    # 5.235987755982989

    cmpl-double v2, v4, v6

    if-lez v2, :cond_1

    .line 206
    iget v2, p0, Lcom/camera/panorama/SensorFusion;->lastXRadian:F

    const/4 v4, 0x0

    cmpl-float v2, v2, v4

    const-wide v4, 0x401921fb54442d18L    # 6.283185307179586

    if-lez v2, :cond_0

    float-to-double v2, v3

    add-double/2addr v2, v4

    goto :goto_0

    :cond_0
    float-to-double v2, v3

    sub-double/2addr v2, v4

    :goto_0
    double-to-float v3, v2

    .line 214
    :cond_1
    iput v0, p0, Lcom/camera/panorama/SensorFusion;->lastXRadian:F

    .line 215
    iget-object v0, p0, Lcom/camera/panorama/SensorFusion;->mAxisRotation:[F

    const/4 v2, 0x1

    aget v4, v0, v2

    float-to-double v5, v3

    invoke-static {v5, v6}, Ljava/lang/Math;->toDegrees(D)D

    move-result-wide v5

    double-to-float v3, v5

    add-float/2addr v4, v3

    aput v4, v0, v2

    .line 216
    iget-object v0, p0, Lcom/camera/panorama/SensorFusion;->mAxisRotation:[F

    iget-object v3, p0, Lcom/camera/panorama/SensorFusion;->mOrientation:[F

    aget v2, v3, v2

    iget v3, p0, Lcom/camera/panorama/SensorFusion;->lastYRadian:F

    sub-float/2addr v2, v3

    float-to-double v2, v2

    invoke-static {v2, v3}, Ljava/lang/Math;->toDegrees(D)D

    move-result-wide v2

    double-to-float v2, v2

    aput v2, v0, v1

    .line 217
    iget-object v0, p0, Lcom/camera/panorama/SensorFusion;->mAxisRotation:[F

    iget-object v1, p0, Lcom/camera/panorama/SensorFusion;->mOrientation:[F

    const/4 v2, 0x2

    aget v1, v1, v2

    float-to-double v3, v1

    invoke-static {v3, v4}, Ljava/lang/Math;->toDegrees(D)D

    move-result-wide v3

    double-to-float v1, v3

    const/high16 v3, 0x42b40000    # 90.0f

    add-float/2addr v1, v3

    aput v1, v0, v2

    .line 218
    iget-object p0, p0, Lcom/camera/panorama/SensorFusion;->mAxisRotation:[F

    return-object p0
.end method

.method protected initListeners()V
    .locals 3

    .line 52
    iget-object v0, p0, Lcom/camera/panorama/SensorFusion;->mSensorManager:Landroid/hardware/SensorManager;

    const/16 v1, 0xf

    .line 53
    invoke-virtual {v0, v1}, Landroid/hardware/SensorManager;->getDefaultSensor(I)Landroid/hardware/Sensor;

    move-result-object v1

    const/4 v2, 0x0

    .line 52
    invoke-virtual {v0, p0, v1, v2}, Landroid/hardware/SensorManager;->registerListener(Landroid/hardware/SensorEventListener;Landroid/hardware/Sensor;I)Z

    .line 55
    iget-object v0, p0, Lcom/camera/panorama/SensorFusion;->mSensorManager:Landroid/hardware/SensorManager;

    const/16 v1, 0x9

    invoke-virtual {v0, v1}, Landroid/hardware/SensorManager;->getDefaultSensor(I)Landroid/hardware/Sensor;

    move-result-object v1

    invoke-virtual {v0, p0, v1, v2}, Landroid/hardware/SensorManager;->registerListener(Landroid/hardware/SensorEventListener;Landroid/hardware/Sensor;I)Z

    const/4 v0, 0x1

    .line 56
    iput-boolean v0, p0, Lcom/camera/panorama/SensorFusion;->isRegistered:Z

    return-void
.end method

.method protected isRegistered()Z
    .locals 0

    .line 91
    iget-boolean p0, p0, Lcom/camera/panorama/SensorFusion;->isRegistered:Z

    return p0
.end method

.method public onAccuracyChanged(Landroid/hardware/Sensor;I)V
    .locals 0

    .line 95
    iget p1, p0, Lcom/camera/panorama/SensorFusion;->iCurrentAccuracy:I

    if-eq p1, p2, :cond_0

    .line 96
    iput p2, p0, Lcom/camera/panorama/SensorFusion;->iCurrentAccuracy:I

    :cond_0
    return-void
.end method

.method public onSensorChanged(Landroid/hardware/SensorEvent;)V
    .locals 4

    .line 61
    iget v0, p0, Lcom/camera/panorama/SensorFusion;->iCurrentAccuracy:I

    if-nez v0, :cond_0

    return-void

    .line 64
    :cond_0
    iget-object v0, p1, Landroid/hardware/SensorEvent;->sensor:Landroid/hardware/Sensor;

    invoke-virtual {v0}, Landroid/hardware/Sensor;->getType()I

    move-result v0

    const/16 v1, 0x9

    const/4 v2, 0x1

    if-ne v0, v1, :cond_2

    .line 66
    iget-object v0, p0, Lcom/camera/panorama/SensorFusion;->mGravity:[F

    if-nez v0, :cond_1

    const/4 v0, 0x2

    new-array v0, v0, [F

    .line 67
    iput-object v0, p0, Lcom/camera/panorama/SensorFusion;->mGravity:[F

    .line 69
    :cond_1
    iget-object v0, p0, Lcom/camera/panorama/SensorFusion;->mGravity:[F

    iget-object p1, p1, Landroid/hardware/SensorEvent;->values:[F

    const/4 v1, 0x0

    aget v3, p1, v1

    aput v3, v0, v1

    .line 70
    aget p1, p1, v2

    aput p1, v0, v2

    .line 73
    invoke-direct {p0, v3, p1}, Lcom/camera/panorama/SensorFusion;->calculateGravity(FF)V

    goto :goto_0

    .line 75
    :cond_2
    iget-object v0, p1, Landroid/hardware/SensorEvent;->sensor:Landroid/hardware/Sensor;

    invoke-virtual {v0}, Landroid/hardware/Sensor;->getType()I

    move-result v0

    const/16 v1, 0xf

    if-ne v0, v1, :cond_4

    .line 77
    iget-object v0, p0, Lcom/camera/panorama/SensorFusion;->mRotationMatrix:[F

    if-nez v0, :cond_3

    const/16 v0, 0x10

    new-array v0, v0, [F

    .line 78
    iput-object v0, p0, Lcom/camera/panorama/SensorFusion;->mRotationMatrix:[F

    .line 80
    :cond_3
    iget-object v0, p0, Lcom/camera/panorama/SensorFusion;->mRotationMatrix:[F

    iget-object p1, p1, Landroid/hardware/SensorEvent;->values:[F

    invoke-static {v0, p1}, Landroid/hardware/SensorManager;->getRotationMatrixFromVector([F[F)V

    .line 81
    iget-object p1, p0, Lcom/camera/panorama/SensorFusion;->mRotationMatrix:[F

    const/4 v0, 0x3

    invoke-static {p1, v2, v0, p1}, Landroid/hardware/SensorManager;->remapCoordinateSystem([FII[F)Z

    .line 82
    iget-object p1, p0, Lcom/camera/panorama/SensorFusion;->mRotationMatrix:[F

    iget-object p0, p0, Lcom/camera/panorama/SensorFusion;->mOrientation:[F

    invoke-static {p1, p0}, Landroid/hardware/SensorManager;->getOrientation([F[F)[F

    :cond_4
    :goto_0
    return-void
.end method

.method protected setOnSensorEventListener(Lcom/camera/panorama/SensorFusion$OnSensorEventChanged;)V
    .locals 0

    .line 48
    iput-object p1, p0, Lcom/camera/panorama/SensorFusion;->mListener:Lcom/camera/panorama/SensorFusion$OnSensorEventChanged;

    return-void
.end method

.method protected startCalculate()V
    .locals 5

    .line 152
    iget-object v0, p0, Lcom/camera/panorama/SensorFusion;->mAxisRotation:[F

    const/4 v1, 0x0

    const/4 v2, 0x0

    aput v2, v0, v1

    const/4 v3, 0x1

    .line 153
    aput v2, v0, v3

    const/4 v4, 0x2

    .line 154
    aput v2, v0, v4

    .line 156
    iget-object v0, p0, Lcom/camera/panorama/SensorFusion;->mOrientation:[F

    aget v2, v0, v1

    iput v2, p0, Lcom/camera/panorama/SensorFusion;->lastXRadian:F

    .line 157
    aget v0, v0, v3

    iput v0, p0, Lcom/camera/panorama/SensorFusion;->lastYRadian:F

    .line 159
    iput-boolean v1, p0, Lcom/camera/panorama/SensorFusion;->isDirectionConfirmed:Z

    .line 161
    sget-object v0, Lcom/camera/panorama/SensorFusion;->mHandler:Landroid/os/Handler;

    new-instance v1, Lcom/camera/panorama/SensorFusion$1;

    invoke-direct {v1, p0}, Lcom/camera/panorama/SensorFusion$1;-><init>(Lcom/camera/panorama/SensorFusion;)V

    const-wide/16 v2, 0x1f4

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method protected unregisterListeners()V
    .locals 1

    .line 42
    iget-object v0, p0, Lcom/camera/panorama/SensorFusion;->mSensorManager:Landroid/hardware/SensorManager;

    invoke-virtual {v0, p0}, Landroid/hardware/SensorManager;->unregisterListener(Landroid/hardware/SensorEventListener;)V

    const/4 v0, 0x0

    .line 43
    iput-boolean v0, p0, Lcom/camera/panorama/SensorFusion;->isRegistered:Z

    return-void
.end method
