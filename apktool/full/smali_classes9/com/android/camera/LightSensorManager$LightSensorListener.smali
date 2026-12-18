.class Lcom/android/camera/LightSensorManager$LightSensorListener;
.super Ljava/lang/Object;
.source "LightSensorManager.java"

# interfaces
.implements Landroid/hardware/SensorEventListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/camera/LightSensorManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "LightSensorListener"
.end annotation


# instance fields
.field private lux:F

.field final synthetic this$0:Lcom/android/camera/LightSensorManager;


# direct methods
.method private constructor <init>(Lcom/android/camera/LightSensorManager;)V
    .locals 0

    .line 120
    iput-object p1, p0, Lcom/android/camera/LightSensorManager$LightSensorListener;->this$0:Lcom/android/camera/LightSensorManager;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/camera/LightSensorManager;Lcom/android/camera/LightSensorManager$1;)V
    .locals 0

    .line 120
    invoke-direct {p0, p1}, Lcom/android/camera/LightSensorManager$LightSensorListener;-><init>(Lcom/android/camera/LightSensorManager;)V

    return-void
.end method

.method static synthetic access$100(Lcom/android/camera/LightSensorManager$LightSensorListener;)F
    .locals 0

    .line 120
    iget p0, p0, Lcom/android/camera/LightSensorManager$LightSensorListener;->lux:F

    return p0
.end method


# virtual methods
.method public onAccuracyChanged(Landroid/hardware/Sensor;I)V
    .locals 0

    .line 0
    return-void
.end method

.method public onSensorChanged(Landroid/hardware/SensorEvent;)V
    .locals 3

    .line 128
    iget-object v0, p1, Landroid/hardware/SensorEvent;->sensor:Landroid/hardware/Sensor;

    invoke-virtual {v0}, Landroid/hardware/Sensor;->getType()I

    move-result v0

    const/4 v1, 0x5

    if-ne v0, v1, :cond_6

    .line 129
    iget-object p1, p1, Landroid/hardware/SensorEvent;->values:[F

    const/4 v0, 0x0

    aget p1, p1, v0

    iput p1, p0, Lcom/android/camera/LightSensorManager$LightSensorListener;->lux:F

    .line 130
    iget-object p1, p0, Lcom/android/camera/LightSensorManager$LightSensorListener;->this$0:Lcom/android/camera/LightSensorManager;

    invoke-static {p1}, Lcom/android/camera/LightSensorManager;->access$200(Lcom/android/camera/LightSensorManager;)I

    move-result p1

    iget-object v1, p0, Lcom/android/camera/LightSensorManager$LightSensorListener;->this$0:Lcom/android/camera/LightSensorManager;

    invoke-static {v1}, Lcom/android/camera/LightSensorManager;->access$300(Lcom/android/camera/LightSensorManager;)I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    if-ge p1, v1, :cond_0

    invoke-static {}, Lcom/android/camera/LightSensorManager;->access$400()Ljava/util/HashMap;

    move-result-object p1

    iget-object v1, p0, Lcom/android/camera/LightSensorManager$LightSensorListener;->this$0:Lcom/android/camera/LightSensorManager;

    invoke-static {v1}, Lcom/android/camera/LightSensorManager;->access$200(Lcom/android/camera/LightSensorManager;)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    int-to-float p1, p1

    iget v1, p0, Lcom/android/camera/LightSensorManager$LightSensorListener;->lux:F

    cmpg-float p1, p1, v1

    if-gtz p1, :cond_0

    .line 131
    iget-object p1, p0, Lcom/android/camera/LightSensorManager$LightSensorListener;->this$0:Lcom/android/camera/LightSensorManager;

    invoke-static {p1}, Lcom/android/camera/LightSensorManager;->access$508(Lcom/android/camera/LightSensorManager;)I

    goto :goto_0

    .line 132
    :cond_0
    iget-object p1, p0, Lcom/android/camera/LightSensorManager$LightSensorListener;->this$0:Lcom/android/camera/LightSensorManager;

    invoke-static {p1}, Lcom/android/camera/LightSensorManager;->access$200(Lcom/android/camera/LightSensorManager;)I

    move-result p1

    if-lez p1, :cond_1

    invoke-static {}, Lcom/android/camera/LightSensorManager;->access$400()Ljava/util/HashMap;

    move-result-object p1

    iget-object v1, p0, Lcom/android/camera/LightSensorManager$LightSensorListener;->this$0:Lcom/android/camera/LightSensorManager;

    invoke-static {v1}, Lcom/android/camera/LightSensorManager;->access$200(Lcom/android/camera/LightSensorManager;)I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    int-to-float p1, p1

    iget v1, p0, Lcom/android/camera/LightSensorManager$LightSensorListener;->lux:F

    cmpl-float p1, p1, v1

    if-lez p1, :cond_1

    .line 133
    iget-object p1, p0, Lcom/android/camera/LightSensorManager$LightSensorListener;->this$0:Lcom/android/camera/LightSensorManager;

    invoke-static {p1}, Lcom/android/camera/LightSensorManager;->access$510(Lcom/android/camera/LightSensorManager;)I

    .line 135
    :cond_1
    :goto_0
    iget-object p1, p0, Lcom/android/camera/LightSensorManager$LightSensorListener;->this$0:Lcom/android/camera/LightSensorManager;

    invoke-static {p1}, Lcom/android/camera/LightSensorManager;->access$500(Lcom/android/camera/LightSensorManager;)I

    move-result p1

    const/16 v1, 0xc

    if-ge p1, v1, :cond_2

    iget-object p1, p0, Lcom/android/camera/LightSensorManager$LightSensorListener;->this$0:Lcom/android/camera/LightSensorManager;

    invoke-static {p1}, Lcom/android/camera/LightSensorManager;->access$500(Lcom/android/camera/LightSensorManager;)I

    move-result p1

    const/4 v1, 0x7

    if-gt p1, v1, :cond_6

    .line 136
    :cond_2
    :goto_1
    iget-object p1, p0, Lcom/android/camera/LightSensorManager$LightSensorListener;->this$0:Lcom/android/camera/LightSensorManager;

    invoke-static {p1}, Lcom/android/camera/LightSensorManager;->access$300(Lcom/android/camera/LightSensorManager;)I

    move-result p1

    if-ge v0, p1, :cond_5

    .line 137
    iget p1, p0, Lcom/android/camera/LightSensorManager$LightSensorListener;->lux:F

    invoke-static {}, Lcom/android/camera/LightSensorManager;->access$400()Ljava/util/HashMap;

    move-result-object v1

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    int-to-float v1, v1

    cmpg-float p1, p1, v1

    if-gez p1, :cond_3

    .line 138
    iget-object p1, p0, Lcom/android/camera/LightSensorManager$LightSensorListener;->this$0:Lcom/android/camera/LightSensorManager;

    invoke-static {p1}, Lcom/android/camera/LightSensorManager;->access$200(Lcom/android/camera/LightSensorManager;)I

    move-result p1

    if-eq p1, v0, :cond_5

    .line 139
    iget-object p1, p0, Lcom/android/camera/LightSensorManager$LightSensorListener;->this$0:Lcom/android/camera/LightSensorManager;

    invoke-static {p1, v0}, Lcom/android/camera/LightSensorManager;->access$202(Lcom/android/camera/LightSensorManager;I)I

    goto :goto_2

    .line 142
    :cond_3
    iget p1, p0, Lcom/android/camera/LightSensorManager$LightSensorListener;->lux:F

    invoke-static {}, Lcom/android/camera/LightSensorManager;->access$400()Ljava/util/HashMap;

    move-result-object v1

    iget-object v2, p0, Lcom/android/camera/LightSensorManager$LightSensorListener;->this$0:Lcom/android/camera/LightSensorManager;

    invoke-static {v2}, Lcom/android/camera/LightSensorManager;->access$300(Lcom/android/camera/LightSensorManager;)I

    move-result v2

    add-int/lit8 v2, v2, -0x1

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    int-to-float v1, v1

    cmpl-float p1, p1, v1

    if-ltz p1, :cond_4

    .line 143
    iget-object p1, p0, Lcom/android/camera/LightSensorManager$LightSensorListener;->this$0:Lcom/android/camera/LightSensorManager;

    invoke-static {p1}, Lcom/android/camera/LightSensorManager;->access$200(Lcom/android/camera/LightSensorManager;)I

    move-result p1

    iget-object v0, p0, Lcom/android/camera/LightSensorManager$LightSensorListener;->this$0:Lcom/android/camera/LightSensorManager;

    invoke-static {v0}, Lcom/android/camera/LightSensorManager;->access$300(Lcom/android/camera/LightSensorManager;)I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    if-eq p1, v0, :cond_5

    .line 144
    iget-object p1, p0, Lcom/android/camera/LightSensorManager$LightSensorListener;->this$0:Lcom/android/camera/LightSensorManager;

    invoke-static {p1}, Lcom/android/camera/LightSensorManager;->access$300(Lcom/android/camera/LightSensorManager;)I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    invoke-static {p1, v0}, Lcom/android/camera/LightSensorManager;->access$202(Lcom/android/camera/LightSensorManager;I)I

    goto :goto_2

    :cond_4
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 149
    :cond_5
    :goto_2
    iget-object p1, p0, Lcom/android/camera/LightSensorManager$LightSensorListener;->this$0:Lcom/android/camera/LightSensorManager;

    const/16 v0, 0xa

    invoke-static {p1, v0}, Lcom/android/camera/LightSensorManager;->access$502(Lcom/android/camera/LightSensorManager;I)I

    .line 150
    iget-object p1, p0, Lcom/android/camera/LightSensorManager$LightSensorListener;->this$0:Lcom/android/camera/LightSensorManager;

    iget-object p1, p1, Lcom/android/camera/LightSensorManager;->mListener:Lcom/android/camera/LightSensorManager$LightSensorManagerListener;

    if-eqz p1, :cond_6

    .line 151
    invoke-static {}, Lcom/android/camera/LightSensorManager;->access$600()Ljava/util/HashMap;

    move-result-object v0

    iget-object p0, p0, Lcom/android/camera/LightSensorManager$LightSensorListener;->this$0:Lcom/android/camera/LightSensorManager;

    invoke-static {p0}, Lcom/android/camera/LightSensorManager;->access$200(Lcom/android/camera/LightSensorManager;)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    invoke-interface {p1, p0}, Lcom/android/camera/LightSensorManager$LightSensorManagerListener;->changeScreenBrightness(I)V

    :cond_6
    return-void
.end method
