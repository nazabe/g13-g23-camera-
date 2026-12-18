.class public Lcom/android/camera/ui/RotateSensorUtil;
.super Ljava/lang/Object;
.source "RotateSensorUtil.java"

# interfaces
.implements Landroid/hardware/SensorEventListener;


# static fields
.field private static final TAG:Ljava/lang/String; = "CAM_RotateSensorUtil"


# instance fields
.field private context:Landroid/content/Context;

.field private curAngle:I

.field private curRotateCode:I

.field private rotateCount:I

.field private rotateCountCode:I

.field private sensorManager:Landroid/hardware/SensorManager;

.field private views:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Landroid/view/View;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Landroid/content/Context;Ljava/util/ArrayList;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/util/ArrayList<",
            "Landroid/view/View;",
            ">;)V"
        }
    .end annotation

    .line 38
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 33
    iput v0, p0, Lcom/android/camera/ui/RotateSensorUtil;->curRotateCode:I

    .line 34
    iput v0, p0, Lcom/android/camera/ui/RotateSensorUtil;->curAngle:I

    .line 35
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 81
    iput v0, p0, Lcom/android/camera/ui/RotateSensorUtil;->rotateCount:I

    .line 82
    iput v0, p0, Lcom/android/camera/ui/RotateSensorUtil;->rotateCountCode:I

    .line 40
    iput-object p1, p0, Lcom/android/camera/ui/RotateSensorUtil;->context:Landroid/content/Context;

    .line 41
    iput-object p2, p0, Lcom/android/camera/ui/RotateSensorUtil;->views:Ljava/util/ArrayList;

    const-string p2, "sensor"

    .line 42
    invoke-virtual {p1, p2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/hardware/SensorManager;

    iput-object p1, p0, Lcom/android/camera/ui/RotateSensorUtil;->sensorManager:Landroid/hardware/SensorManager;

    const/4 p2, 0x1

    .line 43
    invoke-virtual {p1, p2}, Landroid/hardware/SensorManager;->getDefaultSensor(I)Landroid/hardware/Sensor;

    move-result-object p2

    const/4 v0, 0x3

    invoke-virtual {p1, p0, p2, v0}, Landroid/hardware/SensorManager;->registerListener(Landroid/hardware/SensorEventListener;Landroid/hardware/Sensor;I)Z

    return-void
.end method

.method private checkBundray(F)V
    .locals 11

    .line 86
    iget v0, p0, Lcom/android/camera/ui/RotateSensorUtil;->curRotateCode:I

    float-to-double v1, p1

    const-wide/high16 v3, -0x4018000000000000L    # -0.75

    cmpl-double p1, v1, v3

    const/4 v5, 0x3

    const/4 v6, 0x2

    const/4 v7, 0x1

    const/4 v8, 0x0

    if-ltz p1, :cond_0

    const-wide/high16 v9, 0x3fe8000000000000L    # 0.75

    cmpg-double p1, v1, v9

    if-gtz p1, :cond_0

    :goto_0
    move p1, v8

    goto :goto_1

    :cond_0
    const-wide/high16 v9, 0x3ff4000000000000L    # 1.25

    cmpl-double p1, v1, v9

    if-lez p1, :cond_1

    const-wide/high16 v9, 0x4000000000000000L    # 2.0

    cmpg-double p1, v1, v9

    if-gtz p1, :cond_1

    move p1, v7

    goto :goto_1

    :cond_1
    const-wide/high16 v9, 0x4006000000000000L    # 2.75

    cmpl-double p1, v1, v9

    if-lez p1, :cond_2

    const-wide/high16 v9, 0x400c000000000000L    # 3.5

    cmpg-double p1, v1, v9

    if-gtz p1, :cond_2

    move p1, v6

    goto :goto_1

    :cond_2
    const-wide/high16 v9, 0x4011000000000000L    # 4.25

    cmpl-double p1, v1, v9

    if-lez p1, :cond_3

    const-wide/high16 v9, 0x4014000000000000L    # 5.0

    cmpg-double p1, v1, v9

    if-gtz p1, :cond_3

    move p1, v5

    goto :goto_1

    :cond_3
    cmpg-double p1, v1, v3

    if-gez p1, :cond_4

    goto :goto_0

    :cond_4
    const-wide/high16 v3, 0x4016000000000000L    # 5.5

    cmpl-double p1, v1, v3

    if-lez p1, :cond_5

    goto :goto_0

    :cond_5
    move p1, v0

    :goto_1
    if-eqz p1, :cond_6

    if-eq p1, v7, :cond_9

    if-eq p1, v6, :cond_8

    if-eq p1, v5, :cond_7

    :cond_6
    move v1, v8

    goto :goto_2

    :cond_7
    const/16 v1, 0x10e

    goto :goto_2

    :cond_8
    const/16 v1, 0xb4

    goto :goto_2

    :cond_9
    const/16 v1, 0x5a

    :goto_2
    if-ne p1, v0, :cond_a

    goto :goto_3

    .line 112
    :cond_a
    iget v0, p0, Lcom/android/camera/ui/RotateSensorUtil;->rotateCountCode:I

    if-ne v0, p1, :cond_b

    .line 113
    iget v0, p0, Lcom/android/camera/ui/RotateSensorUtil;->rotateCount:I

    add-int/2addr v0, v7

    iput v0, p0, Lcom/android/camera/ui/RotateSensorUtil;->rotateCount:I

    const/16 v2, 0xa

    if-ne v0, v2, :cond_c

    .line 115
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "checkBundray rotateCode = "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " , angle = "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v2, "CAM_RotateSensorUtil"

    invoke-static {v2, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 116
    invoke-direct {p0, v1}, Lcom/android/camera/ui/RotateSensorUtil;->valueRotateAnim(I)V

    .line 117
    iput v1, p0, Lcom/android/camera/ui/RotateSensorUtil;->curAngle:I

    .line 118
    iput p1, p0, Lcom/android/camera/ui/RotateSensorUtil;->curRotateCode:I

    .line 119
    iput v8, p0, Lcom/android/camera/ui/RotateSensorUtil;->rotateCount:I

    goto :goto_3

    .line 122
    :cond_b
    iput p1, p0, Lcom/android/camera/ui/RotateSensorUtil;->rotateCountCode:I

    .line 123
    iput v8, p0, Lcom/android/camera/ui/RotateSensorUtil;->rotateCount:I

    :cond_c
    :goto_3
    return-void
.end method

.method private valueRotateAnim(I)V
    .locals 8

    .line 129
    iget v0, p0, Lcom/android/camera/ui/RotateSensorUtil;->curAngle:I

    const/16 v1, 0x10e

    if-ne v0, v1, :cond_0

    if-nez p1, :cond_0

    const/16 p1, 0x168

    goto :goto_0

    :cond_0
    if-nez v0, :cond_1

    if-ne p1, v1, :cond_1

    const/16 p1, -0x5a

    :cond_1
    :goto_0
    const/4 v0, 0x0

    .line 136
    :goto_1
    iget-object v1, p0, Lcom/android/camera/ui/RotateSensorUtil;->views:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-ge v0, v1, :cond_2

    .line 138
    iget-object v1, p0, Lcom/android/camera/ui/RotateSensorUtil;->views:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    move-object v3, v1

    check-cast v3, Landroid/view/View;

    const-wide/16 v4, 0x0

    iget v6, p0, Lcom/android/camera/ui/RotateSensorUtil;->curAngle:I

    int-to-float v7, p1

    move-object v2, p0

    invoke-virtual/range {v2 .. v7}, Lcom/android/camera/ui/RotateSensorUtil;->startRotateAnim(Landroid/view/View;JIF)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_2
    return-void
.end method


# virtual methods
.method public onAccuracyChanged(Landroid/hardware/Sensor;I)V
    .locals 0

    .line 0
    return-void
.end method

.method public onSensorChanged(Landroid/hardware/SensorEvent;)V
    .locals 8

    const-string v0, "cdk onSensorChanged "

    const-string v1, "CAM_RotateSensorUtil"

    .line 48
    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 49
    iget-object v0, p1, Landroid/hardware/SensorEvent;->sensor:Landroid/hardware/Sensor;

    invoke-virtual {v0}, Landroid/hardware/Sensor;->getType()I

    move-result v0

    const/4 v2, 0x1

    if-eq v0, v2, :cond_0

    return-void

    .line 53
    :cond_0
    iget-object p1, p1, Landroid/hardware/SensorEvent;->values:[F

    const/4 v0, 0x0

    .line 54
    aget v0, p1, v0

    .line 55
    aget p1, p1, v2

    mul-float v2, v0, v0

    mul-float v3, p1, p1

    add-float/2addr v2, v3

    float-to-double v2, v2

    .line 58
    invoke-static {v2, v3}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v2

    float-to-double v4, p1

    div-double/2addr v4, v2

    const-wide/high16 v2, 0x3ff0000000000000L    # 1.0

    cmpl-double p1, v4, v2

    if-lez p1, :cond_1

    :goto_0
    move-wide v4, v2

    goto :goto_1

    :cond_1
    const-wide/high16 v2, -0x4010000000000000L    # -1.0

    cmpg-double p1, v4, v2

    if-gez p1, :cond_2

    goto :goto_0

    .line 65
    :cond_2
    :goto_1
    invoke-static {v4, v5}, Ljava/lang/Math;->acos(D)D

    move-result-wide v2

    const/4 p1, 0x0

    cmpg-float p1, v0, p1

    if-gez p1, :cond_3

    const-wide v4, 0x401921fb54442d18L    # 6.283185307179586

    sub-double v2, v4, v2

    .line 70
    :cond_3
    iget-object p1, p0, Lcom/android/camera/ui/RotateSensorUtil;->context:Landroid/content/Context;

    check-cast p1, Landroid/app/Activity;

    invoke-virtual {p1}, Landroid/app/Activity;->getWindowManager()Landroid/view/WindowManager;

    move-result-object p1

    invoke-interface {p1}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/Display;->getRotation()I

    move-result p1

    const-wide v4, 0x3ff921fb54442d18L    # 1.5707963267948966

    int-to-double v6, p1

    mul-double/2addr v6, v4

    sub-double/2addr v2, v6

    .line 73
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "cdk rad = "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v2, v3}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    double-to-float p1, v2

    .line 74
    invoke-direct {p0, p1}, Lcom/android/camera/ui/RotateSensorUtil;->checkBundray(F)V

    return-void
.end method

.method public startRotateAnim(Landroid/view/View;JIF)V
    .locals 1

    const/4 p0, 0x2

    new-array p0, p0, [F

    const/4 v0, 0x0

    int-to-float p4, p4

    aput p4, p0, v0

    const/4 p4, 0x1

    aput p5, p0, p4

    const-string p4, "rotation"

    .line 156
    invoke-static {p1, p4, p0}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object p0

    .line 158
    invoke-virtual {p0, p2, p3}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    .line 160
    invoke-virtual {p0}, Landroid/animation/ObjectAnimator;->start()V

    return-void
.end method

.method public unregisterSensor()V
    .locals 1

    .line 148
    iget-object v0, p0, Lcom/android/camera/ui/RotateSensorUtil;->sensorManager:Landroid/hardware/SensorManager;

    invoke-virtual {v0, p0}, Landroid/hardware/SensorManager;->unregisterListener(Landroid/hardware/SensorEventListener;)V

    const-string p0, "CAM_RotateSensorUtil"

    const-string v0, "cdk unregistersensor "

    .line 149
    invoke-static {p0, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method
