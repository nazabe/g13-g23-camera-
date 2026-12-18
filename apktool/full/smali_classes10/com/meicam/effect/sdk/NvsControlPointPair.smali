.class public Lcom/meicam/effect/sdk/NvsControlPointPair;
.super Ljava/lang/Object;
.source "NvsControlPointPair.java"


# instance fields
.field public backwardControlPoint:Lcom/meicam/effect/sdk/NvsPointD;

.field public forwardControlPoint:Lcom/meicam/effect/sdk/NvsPointD;


# direct methods
.method public constructor <init>(Lcom/meicam/effect/sdk/NvsPointD;Lcom/meicam/effect/sdk/NvsPointD;)V
    .locals 0

    .line 38
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 39
    iput-object p1, p0, Lcom/meicam/effect/sdk/NvsControlPointPair;->backwardControlPoint:Lcom/meicam/effect/sdk/NvsPointD;

    .line 40
    iput-object p2, p0, Lcom/meicam/effect/sdk/NvsControlPointPair;->forwardControlPoint:Lcom/meicam/effect/sdk/NvsPointD;

    return-void
.end method
