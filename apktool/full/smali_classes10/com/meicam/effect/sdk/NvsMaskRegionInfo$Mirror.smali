.class public Lcom/meicam/effect/sdk/NvsMaskRegionInfo$Mirror;
.super Ljava/lang/Object;
.source "NvsMaskRegionInfo.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/meicam/effect/sdk/NvsMaskRegionInfo;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Mirror"
.end annotation


# instance fields
.field private center:Lcom/meicam/effect/sdk/NvsPosition2D;

.field private distance:F

.field private theta:F


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 177
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 178
    new-instance v0, Lcom/meicam/effect/sdk/NvsPosition2D;

    const/4 v1, 0x0

    invoke-direct {v0, v1, v1}, Lcom/meicam/effect/sdk/NvsPosition2D;-><init>(FF)V

    iput-object v0, p0, Lcom/meicam/effect/sdk/NvsMaskRegionInfo$Mirror;->center:Lcom/meicam/effect/sdk/NvsPosition2D;

    .line 179
    iput v1, p0, Lcom/meicam/effect/sdk/NvsMaskRegionInfo$Mirror;->theta:F

    iput v1, p0, Lcom/meicam/effect/sdk/NvsMaskRegionInfo$Mirror;->distance:F

    return-void
.end method

.method public constructor <init>(Lcom/meicam/effect/sdk/NvsPosition2D;FF)V
    .locals 0

    .line 182
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 183
    iput-object p1, p0, Lcom/meicam/effect/sdk/NvsMaskRegionInfo$Mirror;->center:Lcom/meicam/effect/sdk/NvsPosition2D;

    .line 184
    iput p2, p0, Lcom/meicam/effect/sdk/NvsMaskRegionInfo$Mirror;->distance:F

    .line 185
    iput p3, p0, Lcom/meicam/effect/sdk/NvsMaskRegionInfo$Mirror;->theta:F

    return-void
.end method


# virtual methods
.method public getCenter()Lcom/meicam/effect/sdk/NvsPosition2D;
    .locals 0

    .line 189
    iget-object p0, p0, Lcom/meicam/effect/sdk/NvsMaskRegionInfo$Mirror;->center:Lcom/meicam/effect/sdk/NvsPosition2D;

    return-object p0
.end method

.method public getDistance()F
    .locals 0

    .line 193
    iget p0, p0, Lcom/meicam/effect/sdk/NvsMaskRegionInfo$Mirror;->distance:F

    return p0
.end method

.method public getTheta()F
    .locals 0

    .line 197
    iget p0, p0, Lcom/meicam/effect/sdk/NvsMaskRegionInfo$Mirror;->theta:F

    return p0
.end method

.method public setCenter(Lcom/meicam/effect/sdk/NvsPosition2D;)V
    .locals 0

    .line 201
    iput-object p1, p0, Lcom/meicam/effect/sdk/NvsMaskRegionInfo$Mirror;->center:Lcom/meicam/effect/sdk/NvsPosition2D;

    return-void
.end method

.method public setDistance(F)V
    .locals 0

    .line 205
    iput p1, p0, Lcom/meicam/effect/sdk/NvsMaskRegionInfo$Mirror;->distance:F

    return-void
.end method

.method public setTheta(F)V
    .locals 0

    .line 209
    iput p1, p0, Lcom/meicam/effect/sdk/NvsMaskRegionInfo$Mirror;->theta:F

    return-void
.end method
