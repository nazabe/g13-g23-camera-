.class public Lcom/morphoinc/app/panoramagp31/PanoramaState;
.super Ljava/lang/Object;
.source "PanoramaState.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/morphoinc/app/panoramagp31/PanoramaState$IPanoramaStateEventListener;
    }
.end annotation


# instance fields
.field public listener:Lcom/morphoinc/app/panoramagp31/PanoramaState$IPanoramaStateEventListener;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 28
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 29
    invoke-virtual {p0}, Lcom/morphoinc/app/panoramagp31/PanoramaState;->clearListener()V

    return-void
.end method


# virtual methods
.method public clearListener()V
    .locals 1

    .line 16
    new-instance v0, Lcom/morphoinc/app/panoramagp31/PanoramaState$1;

    invoke-direct {v0, p0}, Lcom/morphoinc/app/panoramagp31/PanoramaState$1;-><init>(Lcom/morphoinc/app/panoramagp31/PanoramaState;)V

    iput-object v0, p0, Lcom/morphoinc/app/panoramagp31/PanoramaState;->listener:Lcom/morphoinc/app/panoramagp31/PanoramaState$IPanoramaStateEventListener;

    return-void
.end method

.method public hasImage()Z
    .locals 0

    .line 0
    const/4 p0, 0x0

    return p0
.end method

.method public isEnableTvAnalysis()Z
    .locals 0

    .line 0
    const/4 p0, 0x0

    return p0
.end method

.method public isEnableTvChange()Z
    .locals 0

    .line 0
    const/4 p0, 0x0

    return p0
.end method

.method public notifyTvAnalyzed()V
    .locals 0

    .line 0
    return-void
.end method

.method public notifyTvChanged()V
    .locals 0

    .line 0
    return-void
.end method

.method public onSaveImage(Lcom/morphoinc/app/sdk/CaptureImage;)Z
    .locals 0

    .line 33
    invoke-virtual {p1}, Lcom/morphoinc/app/sdk/CaptureImage;->close()V

    const/4 p0, 0x1

    return p0
.end method

.method public repeatTakePicture()V
    .locals 0

    .line 0
    return-void
.end method

.method public setPanoramaStateEventListener(Lcom/morphoinc/app/panoramagp31/PanoramaState$IPanoramaStateEventListener;)V
    .locals 0

    .line 25
    iput-object p1, p0, Lcom/morphoinc/app/panoramagp31/PanoramaState;->listener:Lcom/morphoinc/app/panoramagp31/PanoramaState$IPanoramaStateEventListener;

    return-void
.end method
