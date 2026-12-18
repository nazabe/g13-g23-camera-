.class public Lcom/meicam/effect/sdk/NvsStoryboard3DMorphingData;
.super Lcom/meicam/effect/sdk/NvsArbitraryData;
.source "NvsStoryboard3DMorphingData.java"


# instance fields
.field private name:Ljava/lang/String;

.field private weight:F


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 20
    invoke-direct {p0}, Lcom/meicam/effect/sdk/NvsArbitraryData;-><init>()V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;F)V
    .locals 0

    .line 23
    invoke-direct {p0}, Lcom/meicam/effect/sdk/NvsArbitraryData;-><init>()V

    .line 24
    iput-object p1, p0, Lcom/meicam/effect/sdk/NvsStoryboard3DMorphingData;->name:Ljava/lang/String;

    .line 25
    iput p2, p0, Lcom/meicam/effect/sdk/NvsStoryboard3DMorphingData;->weight:F

    return-void
.end method


# virtual methods
.method public getName()Ljava/lang/String;
    .locals 0

    .line 29
    iget-object p0, p0, Lcom/meicam/effect/sdk/NvsStoryboard3DMorphingData;->name:Ljava/lang/String;

    return-object p0
.end method

.method public getWeight()F
    .locals 0

    .line 37
    iget p0, p0, Lcom/meicam/effect/sdk/NvsStoryboard3DMorphingData;->weight:F

    return p0
.end method

.method public setName(Ljava/lang/String;)V
    .locals 0

    .line 33
    iput-object p1, p0, Lcom/meicam/effect/sdk/NvsStoryboard3DMorphingData;->name:Ljava/lang/String;

    return-void
.end method

.method public setWeight(F)V
    .locals 0

    .line 41
    iput p1, p0, Lcom/meicam/effect/sdk/NvsStoryboard3DMorphingData;->weight:F

    return-void
.end method
