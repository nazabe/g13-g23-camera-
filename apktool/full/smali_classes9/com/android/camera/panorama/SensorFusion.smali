.class public Lcom/android/camera/panorama/SensorFusion;
.super Ljava/lang/Object;
.source "SensorFusion.java"

# interfaces
.implements Landroid/hardware/SensorEventListener;


# instance fields
.field private iCurrentAccuracy:I

.field mOrientation:[F

.field mRotationMatrix:[F

.field private mSensorManager:Landroid/hardware/SensorManager;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    .line 16
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x4

    new-array v0, v0, [F

    .line 13
    iput-object v0, p0, Lcom/android/camera/panorama/SensorFusion;->mOrientation:[F

    const-string v0, "sensor"

    .line 17
    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/hardware/SensorManager;

    iput-object p1, p0, Lcom/android/camera/panorama/SensorFusion;->mSensorManager:Landroid/hardware/SensorManager;

    .line 18
    invoke-virtual {p0}, Lcom/android/camera/panorama/SensorFusion;->initListeners()V

    return-void
.end method


# virtual methods
.method public getOrientation()[F
    .locals 0

    .line 54
    iget-object p0, p0, Lcom/android/camera/panorama/SensorFusion;->mOrientation:[F

    return-object p0
.end method

.method public getRotationMatrix()[F
    .locals 0

    .line 58
    iget-object p0, p0, Lcom/android/camera/panorama/SensorFusion;->mRotationMatrix:[F

    return-object p0
.end method

.method public initListeners()V
    .locals 3

    .line 30
    iget-object v0, p0, Lcom/android/camera/panorama/SensorFusion;->mSensorManager:Landroid/hardware/SensorManager;

    const/16 v1, 0xf

    .line 31
    invoke-virtual {v0, v1}, Landroid/hardware/SensorManager;->getDefaultSensor(I)Landroid/hardware/Sensor;

    move-result-object v1

    const/4 v2, 0x0

    .line 30
    invoke-virtual {v0, p0, v1, v2}, Landroid/hardware/SensorManager;->registerListener(Landroid/hardware/SensorEventListener;Landroid/hardware/Sensor;I)Z

    return-void
.end method

.method public onAccuracyChanged(Landroid/hardware/Sensor;I)V
    .locals 0

    .line 49
    iget p1, p0, Lcom/android/camera/panorama/SensorFusion;->iCurrentAccuracy:I

    if-eq p1, p2, :cond_0

    .line 50
    iput p2, p0, Lcom/android/camera/panorama/SensorFusion;->iCurrentAccuracy:I

    :cond_0
    return-void
.end method

.method public onPauseOrStop()V
    .locals 1

    .line 22
    iget-object v0, p0, Lcom/android/camera/panorama/SensorFusion;->mSensorManager:Landroid/hardware/SensorManager;

    invoke-virtual {v0, p0}, Landroid/hardware/SensorManager;->unregisterListener(Landroid/hardware/SensorEventListener;)V

    return-void
.end method

.method public onResume()V
    .locals 0

    .line 26
    invoke-virtual {p0}, Lcom/android/camera/panorama/SensorFusion;->initListeners()V

    return-void
.end method

.method public onSensorChanged(Landroid/hardware/SensorEvent;)V
    .locals 2

    .line 37
    iget-object v0, p0, Lcom/android/camera/panorama/SensorFusion;->mRotationMatrix:[F

    if-nez v0, :cond_0

    const/16 v0, 0x10

    new-array v0, v0, [F

    .line 38
    iput-object v0, p0, Lcom/android/camera/panorama/SensorFusion;->mRotationMatrix:[F

    .line 40
    :cond_0
    iget v0, p0, Lcom/android/camera/panorama/SensorFusion;->iCurrentAccuracy:I

    if-nez v0, :cond_1

    return-void

    .line 42
    :cond_1
    iget-object v0, p0, Lcom/android/camera/panorama/SensorFusion;->mRotationMatrix:[F

    iget-object p1, p1, Landroid/hardware/SensorEvent;->values:[F

    invoke-static {v0, p1}, Landroid/hardware/SensorManager;->getRotationMatrixFromVector([F[F)V

    .line 43
    iget-object p1, p0, Lcom/android/camera/panorama/SensorFusion;->mRotationMatrix:[F

    const/4 v0, 0x1

    const/4 v1, 0x3

    invoke-static {p1, v0, v1, p1}, Landroid/hardware/SensorManager;->remapCoordinateSystem([FII[F)Z

    .line 44
    iget-object p1, p0, Lcom/android/camera/panorama/SensorFusion;->mRotationMatrix:[F

    iget-object p0, p0, Lcom/android/camera/panorama/SensorFusion;->mOrientation:[F

    invoke-static {p1, p0}, Landroid/hardware/SensorManager;->getOrientation([F[F)[F

    return-void
.end method
