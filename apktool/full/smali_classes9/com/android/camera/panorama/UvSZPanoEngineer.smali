.class public Lcom/android/camera/panorama/UvSZPanoEngineer;
.super Ljava/lang/Object;
.source "UvSZPanoEngineer.java"

# interfaces
.implements Lcom/android/camera/panorama/IPanoEngineer;


# static fields
.field private static final TAG:Ljava/lang/String; = "CAM_UvPanoModule"


# instance fields
.field private IsInit:Z

.field private mUvPanoNativeEngineer:Lcom/android/camera/panorama/UvPanoNativeEngineer;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 14
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 17
    iput-boolean v0, p0, Lcom/android/camera/panorama/UvSZPanoEngineer;->IsInit:Z

    return-void
.end method


# virtual methods
.method public Init(Landroid/content/Context;)V
    .locals 0

    .line 0
    return-void
.end method

.method public Init(Landroid/content/Context;Lcom/android/camera/panorama/IPanoEngineer$PanoListener;IIIIZ)V
    .locals 0

    const-string p1, "Init +"

    const-string p7, "CAM_UvPanoModule"

    .line 25
    invoke-static {p7, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 26
    iget-object p1, p0, Lcom/android/camera/panorama/UvSZPanoEngineer;->mUvPanoNativeEngineer:Lcom/android/camera/panorama/UvPanoNativeEngineer;

    if-nez p1, :cond_0

    .line 27
    new-instance p1, Lcom/android/camera/panorama/UvPanoNativeEngineer;

    invoke-direct {p1, p2}, Lcom/android/camera/panorama/UvPanoNativeEngineer;-><init>(Lcom/android/camera/panorama/IPanoEngineer$PanoListener;)V

    iput-object p1, p0, Lcom/android/camera/panorama/UvSZPanoEngineer;->mUvPanoNativeEngineer:Lcom/android/camera/panorama/UvPanoNativeEngineer;

    .line 29
    :cond_0
    iget-object p1, p0, Lcom/android/camera/panorama/UvSZPanoEngineer;->mUvPanoNativeEngineer:Lcom/android/camera/panorama/UvPanoNativeEngineer;

    if-eqz p1, :cond_1

    .line 30
    invoke-virtual {p1, p3, p4, p5, p6}, Lcom/android/camera/panorama/UvPanoNativeEngineer;->Init(IIII)V

    const/4 p1, 0x1

    .line 31
    iput-boolean p1, p0, Lcom/android/camera/panorama/UvSZPanoEngineer;->IsInit:Z

    :cond_1
    const-string p0, "Init -"

    .line 33
    invoke-static {p7, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public InitEngineer(III)V
    .locals 0

    .line 52
    iget-object p2, p0, Lcom/android/camera/panorama/UvSZPanoEngineer;->mUvPanoNativeEngineer:Lcom/android/camera/panorama/UvPanoNativeEngineer;

    if-eqz p2, :cond_0

    .line 53
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "initPanoEngineer dir = "

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    const-string p3, "CAM_UvPanoModule"

    invoke-static {p3, p2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 54
    iget-object p0, p0, Lcom/android/camera/panorama/UvSZPanoEngineer;->mUvPanoNativeEngineer:Lcom/android/camera/panorama/UvPanoNativeEngineer;

    invoke-virtual {p0, p1}, Lcom/android/camera/panorama/UvPanoNativeEngineer;->InitEngineer(I)V

    :cond_0
    return-void
.end method

.method public IsInited()Z
    .locals 0

    .line 47
    iget-boolean p0, p0, Lcom/android/camera/panorama/UvSZPanoEngineer;->IsInit:Z

    return p0
.end method

.method public Process([BI)I
    .locals 0

    .line 79
    iget-object p0, p0, Lcom/android/camera/panorama/UvSZPanoEngineer;->mUvPanoNativeEngineer:Lcom/android/camera/panorama/UvPanoNativeEngineer;

    if-eqz p0, :cond_0

    .line 80
    invoke-virtual {p0, p1, p2}, Lcom/android/camera/panorama/UvPanoNativeEngineer;->PanoProcess([BI)I

    move-result p0

    goto :goto_0

    :cond_0
    const/4 p0, -0x1

    :goto_0
    return p0
.end method

.method public UnInit()V
    .locals 2

    const-string v0, "unInit +"

    const-string v1, "CAM_UvPanoModule"

    .line 38
    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v0, 0x0

    .line 39
    iput-boolean v0, p0, Lcom/android/camera/panorama/UvSZPanoEngineer;->IsInit:Z

    .line 40
    iget-object p0, p0, Lcom/android/camera/panorama/UvSZPanoEngineer;->mUvPanoNativeEngineer:Lcom/android/camera/panorama/UvPanoNativeEngineer;

    if-eqz p0, :cond_0

    .line 41
    invoke-virtual {p0}, Lcom/android/camera/panorama/UvPanoNativeEngineer;->UnInit()V

    :cond_0
    const-string p0, "unInit -"

    .line 43
    invoke-static {v1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public UnitEngineer()V
    .locals 2

    .line 60
    iget-object v0, p0, Lcom/android/camera/panorama/UvSZPanoEngineer;->mUvPanoNativeEngineer:Lcom/android/camera/panorama/UvPanoNativeEngineer;

    if-eqz v0, :cond_0

    const-string v0, "CAM_UvPanoModule"

    const-string v1, "uninitPanoEngineer"

    .line 61
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 62
    iget-object p0, p0, Lcom/android/camera/panorama/UvSZPanoEngineer;->mUvPanoNativeEngineer:Lcom/android/camera/panorama/UvPanoNativeEngineer;

    invoke-virtual {p0}, Lcom/android/camera/panorama/UvPanoNativeEngineer;->UnitEngineer()V

    :cond_0
    return-void
.end method

.method public getProcessSta()Z
    .locals 2

    .line 68
    iget-object p0, p0, Lcom/android/camera/panorama/UvSZPanoEngineer;->mUvPanoNativeEngineer:Lcom/android/camera/panorama/UvPanoNativeEngineer;

    if-eqz p0, :cond_0

    .line 70
    invoke-virtual {p0}, Lcom/android/camera/panorama/UvPanoNativeEngineer;->getPanoProcessSta()Z

    move-result p0

    .line 71
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "getProcessSta = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "CAM_UvPanoModule"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public isProcessing()Z
    .locals 0

    .line 0
    const/4 p0, 0x0

    return p0
.end method

.method public onPause()V
    .locals 0

    .line 0
    return-void
.end method

.method public onResume()V
    .locals 0

    .line 0
    return-void
.end method

.method public setCameraId(I)V
    .locals 0

    .line 0
    return-void
.end method

.method public setOnPanoActionCallback(Lcom/android/camera/panorama/IPanoEventCallback;)V
    .locals 0

    .line 0
    return-void
.end method

.method public setPreviewStride([I)V
    .locals 0

    .line 0
    return-void
.end method

.method public stopProcess(I)V
    .locals 2

    .line 86
    iget-object v0, p0, Lcom/android/camera/panorama/UvSZPanoEngineer;->mUvPanoNativeEngineer:Lcom/android/camera/panorama/UvPanoNativeEngineer;

    if-eqz v0, :cond_0

    const-string v0, "CAM_UvPanoModule"

    const-string v1, "stopProcess"

    .line 87
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 88
    iget-object p0, p0, Lcom/android/camera/panorama/UvSZPanoEngineer;->mUvPanoNativeEngineer:Lcom/android/camera/panorama/UvPanoNativeEngineer;

    invoke-virtual {p0, p1}, Lcom/android/camera/panorama/UvPanoNativeEngineer;->PanoProcessStop(I)I

    :cond_0
    return-void
.end method
