.class Lcom/camera/panorama/SensorFusion$1;
.super Ljava/lang/Object;
.source "SensorFusion.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/camera/panorama/SensorFusion;->startCalculate()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/camera/panorama/SensorFusion;


# direct methods
.method constructor <init>(Lcom/camera/panorama/SensorFusion;)V
    .locals 0

    .line 161
    iput-object p1, p0, Lcom/camera/panorama/SensorFusion$1;->this$0:Lcom/camera/panorama/SensorFusion;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 10

    .line 164
    iget-object v0, p0, Lcom/camera/panorama/SensorFusion$1;->this$0:Lcom/camera/panorama/SensorFusion;

    invoke-static {v0}, Lcom/camera/panorama/SensorFusion;->access$000(Lcom/camera/panorama/SensorFusion;)Z

    move-result v0

    if-nez v0, :cond_3

    .line 166
    iget-object v0, p0, Lcom/camera/panorama/SensorFusion$1;->this$0:Lcom/camera/panorama/SensorFusion;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/camera/panorama/SensorFusion;->access$002(Lcom/camera/panorama/SensorFusion;Z)Z

    .line 167
    iget-object v0, p0, Lcom/camera/panorama/SensorFusion$1;->this$0:Lcom/camera/panorama/SensorFusion;

    iget-object v2, v0, Lcom/camera/panorama/SensorFusion;->mOrientation:[F

    const/4 v3, 0x0

    aget v2, v2, v3

    .line 168
    iget v0, v0, Lcom/camera/panorama/SensorFusion;->lastXRadian:F

    sub-float v4, v2, v0

    sub-float v0, v2, v0

    .line 169
    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    float-to-double v5, v0

    const-wide v7, 0x4014f1a6c638d03fL    # 5.235987755982989

    cmpl-double v0, v5, v7

    const/4 v5, 0x0

    if-lez v0, :cond_1

    .line 171
    iget-object v0, p0, Lcom/camera/panorama/SensorFusion$1;->this$0:Lcom/camera/panorama/SensorFusion;

    iget v0, v0, Lcom/camera/panorama/SensorFusion;->lastXRadian:F

    cmpl-float v0, v0, v5

    const-wide v6, 0x401921fb54442d18L    # 6.283185307179586

    if-lez v0, :cond_0

    float-to-double v8, v4

    add-double/2addr v8, v6

    goto :goto_0

    :cond_0
    float-to-double v8, v4

    sub-double/2addr v8, v6

    :goto_0
    double-to-float v4, v8

    .line 178
    :cond_1
    iget-object v0, p0, Lcom/camera/panorama/SensorFusion$1;->this$0:Lcom/camera/panorama/SensorFusion;

    iput v2, v0, Lcom/camera/panorama/SensorFusion;->lastXRadian:F

    cmpl-float v2, v4, v5

    if-lez v2, :cond_2

    move v1, v3

    .line 179
    :cond_2
    invoke-static {v0, v1}, Lcom/camera/panorama/SensorFusion;->access$102(Lcom/camera/panorama/SensorFusion;I)I

    .line 180
    iget-object v0, p0, Lcom/camera/panorama/SensorFusion$1;->this$0:Lcom/camera/panorama/SensorFusion;

    invoke-static {v0}, Lcom/camera/panorama/SensorFusion;->access$200(Lcom/camera/panorama/SensorFusion;)Lcom/camera/panorama/SensorFusion$OnSensorEventChanged;

    move-result-object v0

    if-eqz v0, :cond_3

    .line 181
    iget-object v0, p0, Lcom/camera/panorama/SensorFusion$1;->this$0:Lcom/camera/panorama/SensorFusion;

    invoke-static {v0}, Lcom/camera/panorama/SensorFusion;->access$200(Lcom/camera/panorama/SensorFusion;)Lcom/camera/panorama/SensorFusion$OnSensorEventChanged;

    move-result-object v0

    iget-object p0, p0, Lcom/camera/panorama/SensorFusion$1;->this$0:Lcom/camera/panorama/SensorFusion;

    invoke-static {p0}, Lcom/camera/panorama/SensorFusion;->access$100(Lcom/camera/panorama/SensorFusion;)I

    move-result p0

    invoke-interface {v0, p0}, Lcom/camera/panorama/SensorFusion$OnSensorEventChanged;->onStitcherDirectionCallback(I)V

    :cond_3
    return-void
.end method
