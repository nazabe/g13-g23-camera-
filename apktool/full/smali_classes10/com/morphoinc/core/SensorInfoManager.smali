.class public Lcom/morphoinc/core/SensorInfoManager;
.super Ljava/lang/Object;
.source "SensorInfoManager.java"


# instance fields
.field public a_ix:I

.field public exposureTime:J

.field public g_ix:I

.field public imageTimeStamp:J

.field public img_ix:J

.field public r_ix:I

.field public rollingShutterSkew:J

.field public sensitivity:I

.field public sensorData:[Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "[",
            "Ljava/util/ArrayList<",
            "Lcom/morphoinc/core/MorphoSensorFusion$SensorData;",
            ">;"
        }
    .end annotation
.end field

.field public sensorTimeStamp:J

.field public timeMillis:J


# direct methods
.method public constructor <init>(I)V
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "sensorNum"
        }
    .end annotation

    .line 23
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-wide/16 v0, 0x0

    .line 24
    iput-wide v0, p0, Lcom/morphoinc/core/SensorInfoManager;->timeMillis:J

    .line 25
    iput-wide v0, p0, Lcom/morphoinc/core/SensorInfoManager;->imageTimeStamp:J

    .line 26
    iput-wide v0, p0, Lcom/morphoinc/core/SensorInfoManager;->sensorTimeStamp:J

    const/4 v2, 0x0

    .line 27
    iput v2, p0, Lcom/morphoinc/core/SensorInfoManager;->sensitivity:I

    .line 28
    iput-wide v0, p0, Lcom/morphoinc/core/SensorInfoManager;->exposureTime:J

    .line 29
    iput-wide v0, p0, Lcom/morphoinc/core/SensorInfoManager;->rollingShutterSkew:J

    const-wide/16 v0, -0x1

    .line 30
    iput-wide v0, p0, Lcom/morphoinc/core/SensorInfoManager;->img_ix:J

    const/4 v0, -0x1

    .line 31
    iput v0, p0, Lcom/morphoinc/core/SensorInfoManager;->g_ix:I

    .line 32
    iput v0, p0, Lcom/morphoinc/core/SensorInfoManager;->r_ix:I

    .line 33
    iput v0, p0, Lcom/morphoinc/core/SensorInfoManager;->a_ix:I

    .line 34
    new-array p1, p1, [Ljava/util/ArrayList;

    iput-object p1, p0, Lcom/morphoinc/core/SensorInfoManager;->sensorData:[Ljava/util/ArrayList;

    return-void
.end method
