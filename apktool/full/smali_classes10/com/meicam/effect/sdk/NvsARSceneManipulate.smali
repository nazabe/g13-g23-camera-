.class public Lcom/meicam/effect/sdk/NvsARSceneManipulate;
.super Ljava/lang/Object;
.source "NvsARSceneManipulate.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/meicam/effect/sdk/NvsARSceneManipulate$NvsARSceneManipulateCallback;,
        Lcom/meicam/effect/sdk/NvsARSceneManipulate$NvsFaceFeatureInfo;,
        Lcom/meicam/effect/sdk/NvsARSceneManipulate$NvsFaceBoundingRectInfo;
    }
.end annotation


# instance fields
.field m_callback:Lcom/meicam/effect/sdk/NvsARSceneManipulate$NvsARSceneManipulateCallback;

.field private m_contextInterface:J


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 34
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 37
    iput-object v0, p0, Lcom/meicam/effect/sdk/NvsARSceneManipulate;->m_callback:Lcom/meicam/effect/sdk/NvsARSceneManipulate$NvsARSceneManipulateCallback;

    return-void
.end method

.method private native nativeCleanup(J)V
.end method

.method private native nativeResetSkinColor(J)V
.end method

.method private native nativeResetTracking(J)V
.end method

.method private native nativeSetARSceneManipulateCallback(JLcom/meicam/effect/sdk/NvsARSceneManipulate$NvsARSceneManipulateCallback;)V
.end method

.method private native nativeSetDetectionAutoProbe(JZ)V
.end method

.method private native nativeSetDetectionMode(JI)V
.end method


# virtual methods
.method protected finalize()V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 122
    invoke-virtual {p0}, Lcom/meicam/effect/sdk/NvsARSceneManipulate;->release()V

    .line 123
    invoke-super {p0}, Ljava/lang/Object;->finalize()V

    return-void
.end method

.method public release()V
    .locals 5

    const/4 v0, 0x0

    .line 113
    iput-object v0, p0, Lcom/meicam/effect/sdk/NvsARSceneManipulate;->m_callback:Lcom/meicam/effect/sdk/NvsARSceneManipulate$NvsARSceneManipulateCallback;

    .line 114
    iget-wide v0, p0, Lcom/meicam/effect/sdk/NvsARSceneManipulate;->m_contextInterface:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-eqz v4, :cond_0

    .line 115
    invoke-direct {p0, v0, v1}, Lcom/meicam/effect/sdk/NvsARSceneManipulate;->nativeCleanup(J)V

    .line 116
    iput-wide v2, p0, Lcom/meicam/effect/sdk/NvsARSceneManipulate;->m_contextInterface:J

    :cond_0
    return-void
.end method

.method public resetSkinColor()V
    .locals 2

    .line 89
    iget-wide v0, p0, Lcom/meicam/effect/sdk/NvsARSceneManipulate;->m_contextInterface:J

    invoke-direct {p0, v0, v1}, Lcom/meicam/effect/sdk/NvsARSceneManipulate;->nativeResetSkinColor(J)V

    return-void
.end method

.method public resetTracking()V
    .locals 2

    .line 77
    iget-wide v0, p0, Lcom/meicam/effect/sdk/NvsARSceneManipulate;->m_contextInterface:J

    invoke-direct {p0, v0, v1}, Lcom/meicam/effect/sdk/NvsARSceneManipulate;->nativeResetTracking(J)V

    return-void
.end method

.method public setARSceneCallback(Lcom/meicam/effect/sdk/NvsARSceneManipulate$NvsARSceneManipulateCallback;)V
    .locals 2

    .line 50
    iput-object p1, p0, Lcom/meicam/effect/sdk/NvsARSceneManipulate;->m_callback:Lcom/meicam/effect/sdk/NvsARSceneManipulate$NvsARSceneManipulateCallback;

    .line 51
    iget-wide v0, p0, Lcom/meicam/effect/sdk/NvsARSceneManipulate;->m_contextInterface:J

    invoke-direct {p0, v0, v1, p1}, Lcom/meicam/effect/sdk/NvsARSceneManipulate;->nativeSetARSceneManipulateCallback(JLcom/meicam/effect/sdk/NvsARSceneManipulate$NvsARSceneManipulateCallback;)V

    return-void
.end method

.method protected setContextInterface(J)V
    .locals 0

    .line 108
    iput-wide p1, p0, Lcom/meicam/effect/sdk/NvsARSceneManipulate;->m_contextInterface:J

    return-void
.end method

.method public setDetectionAutoProbe(Z)V
    .locals 2

    .line 103
    iget-wide v0, p0, Lcom/meicam/effect/sdk/NvsARSceneManipulate;->m_contextInterface:J

    invoke-direct {p0, v0, v1, p1}, Lcom/meicam/effect/sdk/NvsARSceneManipulate;->nativeSetDetectionAutoProbe(JZ)V

    return-void
.end method

.method public setDetectionMode(I)V
    .locals 2

    .line 65
    iget-wide v0, p0, Lcom/meicam/effect/sdk/NvsARSceneManipulate;->m_contextInterface:J

    invoke-direct {p0, v0, v1, p1}, Lcom/meicam/effect/sdk/NvsARSceneManipulate;->nativeSetDetectionMode(JI)V

    return-void
.end method
