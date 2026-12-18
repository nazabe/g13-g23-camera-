.class Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$AttachParam;
.super Ljava/lang/Object;
.source "MorphoPanoramaGP3Thread.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "AttachParam"
.end annotation


# instance fields
.field attach_status:[I

.field context:Landroid/content/Context;

.field cur_center:[D

.field instance:Ljava/lang/Object;

.field sensorInfoManager:Lcom/morphoinc/core/SensorInfoManager;

.field final synthetic this$0:Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread;

.field uBuffer:Ljava/nio/ByteBuffer;

.field uPixelStride:I

.field uRowStride:I

.field vBuffer:Ljava/nio/ByteBuffer;

.field vPixelStride:I

.field vRowStride:I

.field yBuffer:Ljava/nio/ByteBuffer;

.field yPixelStride:I

.field yRowStride:I


# direct methods
.method private constructor <init>(Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010
        }
        names = {
            "this$0"
        }
    .end annotation

    .line 217
    iput-object p1, p0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$AttachParam;->this$0:Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread;Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$1;)V
    .locals 0

    .line 217
    invoke-direct {p0, p1}, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$AttachParam;-><init>(Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread;)V

    return-void
.end method
