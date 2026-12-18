.class public Lcom/meicam/effect/sdk/NvsMakeupEffectInfo$MakeupEffectLayerHighlight;
.super Lcom/meicam/effect/sdk/NvsMakeupEffectInfo$MakeupEffectLayer;
.source "NvsMakeupEffectInfo.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/meicam/effect/sdk/NvsMakeupEffectInfo;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "MakeupEffectLayerHighlight"
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 1

    const/4 v0, 0x2

    .line 312
    invoke-direct {p0, v0}, Lcom/meicam/effect/sdk/NvsMakeupEffectInfo$MakeupEffectLayer;-><init>(I)V

    return-void
.end method
