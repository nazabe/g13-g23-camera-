.class Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Impl$SensorEventListenerImpl;
.super Ljava/lang/Object;
.source "MorphoPanoramaGP3Impl.java"

# interfaces
.implements Landroid/hardware/SensorEventListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Impl;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "SensorEventListenerImpl"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Impl;


# direct methods
.method constructor <init>(Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Impl;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            "this$0"
        }
    .end annotation

    .line 448
    iput-object p1, p0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Impl$SensorEventListenerImpl;->this$0:Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Impl;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAccuracyChanged(Landroid/hardware/Sensor;I)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "sensor",
            "accuracy"
        }
    .end annotation

    .line 0
    return-void
.end method

.method public onSensorChanged(Landroid/hardware/SensorEvent;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "event"
        }
    .end annotation

    .line 451
    iget-object p0, p0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Impl$SensorEventListenerImpl;->this$0:Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Impl;

    invoke-static {p0, p1}, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Impl;->access$000(Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Impl;Landroid/hardware/SensorEvent;)V

    return-void
.end method
