.class public Lcom/android/camera/UVFilterEntrance;
.super Ljava/lang/Object;
.source "UVFilterEntrance.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "CAM_UVFilterEntrance"


# instance fields
.field private mActivity:Lcom/android/camera/CameraActivity;

.field private mCameraId:I

.field private mDebug:Z

.field private mIsSPInited:Z

.field private mSurfaceTexture:Landroid/graphics/SurfaceTexture;

.field private mUVFilterAdapter:Lcom/android/camera/uvfilter/UVFilterAdapter;


# direct methods
.method public constructor <init>(Lcom/android/camera/CameraActivity;I)V
    .locals 1

    .line 51
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 42
    iput-boolean v0, p0, Lcom/android/camera/UVFilterEntrance;->mDebug:Z

    .line 43
    iput-boolean v0, p0, Lcom/android/camera/UVFilterEntrance;->mIsSPInited:Z

    const/4 v0, 0x0

    .line 48
    iput-object v0, p0, Lcom/android/camera/UVFilterEntrance;->mUVFilterAdapter:Lcom/android/camera/uvfilter/UVFilterAdapter;

    .line 52
    iput-object p1, p0, Lcom/android/camera/UVFilterEntrance;->mActivity:Lcom/android/camera/CameraActivity;

    .line 53
    iput p2, p0, Lcom/android/camera/UVFilterEntrance;->mCameraId:I

    .line 54
    invoke-direct {p0, p1}, Lcom/android/camera/UVFilterEntrance;->createAdapter(Landroid/content/Context;)V

    return-void
.end method

.method private createAdapter(Landroid/content/Context;)V
    .locals 2

    const-string v0, "createAdapter +"

    const-string v1, "CAM_UVFilterEntrance"

    .line 129
    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 130
    new-instance v0, Lcom/android/camera/uvfilter/UVFilterAdapter;

    invoke-direct {v0, p1}, Lcom/android/camera/uvfilter/UVFilterAdapter;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/android/camera/UVFilterEntrance;->mUVFilterAdapter:Lcom/android/camera/uvfilter/UVFilterAdapter;

    const-string p0, "createAdapter -"

    .line 131
    invoke-static {v1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method


# virtual methods
.method public destroyDSP()V
    .locals 2

    const-string v0, "destroyDSP +"

    const-string v1, "CAM_UVFilterEntrance"

    .line 73
    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 74
    iget-object p0, p0, Lcom/android/camera/UVFilterEntrance;->mUVFilterAdapter:Lcom/android/camera/uvfilter/UVFilterAdapter;

    if-nez p0, :cond_0

    const-string p0, "destroy mUVFilterAdapter == null err"

    .line 75
    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 78
    :cond_0
    invoke-virtual {p0}, Lcom/android/camera/uvfilter/UVFilterAdapter;->destroy()V

    const-string p0, "destroyDSP -"

    .line 79
    invoke-static {v1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public destroySP()V
    .locals 2

    const-string v0, "destroySP +"

    const-string v1, "CAM_UVFilterEntrance"

    .line 108
    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 109
    iget-boolean v0, p0, Lcom/android/camera/UVFilterEntrance;->mIsSPInited:Z

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/android/camera/UVFilterEntrance;->mUVFilterAdapter:Lcom/android/camera/uvfilter/UVFilterAdapter;

    if-nez v0, :cond_0

    goto :goto_0

    .line 113
    :cond_0
    invoke-virtual {v0}, Lcom/android/camera/uvfilter/UVFilterAdapter;->destroySP()V

    const/4 v0, 0x0

    .line 114
    iput-boolean v0, p0, Lcom/android/camera/UVFilterEntrance;->mIsSPInited:Z

    const-string p0, "destroySP -"

    .line 115
    invoke-static {v1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_1
    :goto_0
    const-string p0, "destroySP mUVFilterAdapter == null"

    .line 110
    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public getSurfaceTexture()Landroid/graphics/SurfaceTexture;
    .locals 2

    const-string v0, "CAM_UVFilterEntrance"

    const-string v1, "UVFilterEntrance.java getSurfaceTexture"

    .line 58
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 59
    iget-object p0, p0, Lcom/android/camera/UVFilterEntrance;->mSurfaceTexture:Landroid/graphics/SurfaceTexture;

    return-object p0
.end method

.method public initDSP(Landroid/view/TextureView;)V
    .locals 2

    const-string v0, "initDSP +"

    const-string v1, "CAM_UVFilterEntrance"

    .line 63
    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 64
    iget-object v0, p0, Lcom/android/camera/UVFilterEntrance;->mUVFilterAdapter:Lcom/android/camera/uvfilter/UVFilterAdapter;

    if-nez v0, :cond_0

    const-string p0, "initDSP mUVFilterAdapter == null err"

    .line 65
    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 68
    :cond_0
    invoke-virtual {v0, p1}, Lcom/android/camera/uvfilter/UVFilterAdapter;->init(Landroid/view/TextureView;)Landroid/graphics/SurfaceTexture;

    move-result-object p1

    iput-object p1, p0, Lcom/android/camera/UVFilterEntrance;->mSurfaceTexture:Landroid/graphics/SurfaceTexture;

    const-string p0, "initDSP -"

    .line 69
    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public initSP(Ljava/util/List;III)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/view/SurfaceView;",
            ">;III)V"
        }
    .end annotation

    const-string v0, "initSP  +"

    const-string v1, "CAM_UVFilterEntrance"

    .line 96
    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 97
    iget-object v0, p0, Lcom/android/camera/UVFilterEntrance;->mUVFilterAdapter:Lcom/android/camera/uvfilter/UVFilterAdapter;

    if-nez v0, :cond_0

    const-string p0, "initSP mUVFilterAdapter == null"

    .line 98
    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 102
    :cond_0
    invoke-virtual {v0, p1, p3, p2, p4}, Lcom/android/camera/uvfilter/UVFilterAdapter;->init(Ljava/util/List;III)V

    const/4 p1, 0x1

    .line 103
    iput-boolean p1, p0, Lcom/android/camera/UVFilterEntrance;->mIsSPInited:Z

    const-string p0, "initSP  -"

    .line 104
    invoke-static {v1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public updateClickId(I)V
    .locals 0

    .line 83
    iget-object p0, p0, Lcom/android/camera/UVFilterEntrance;->mUVFilterAdapter:Lcom/android/camera/uvfilter/UVFilterAdapter;

    if-eqz p0, :cond_0

    .line 84
    invoke-virtual {p0, p1}, Lcom/android/camera/uvfilter/UVFilterAdapter;->updateId(I)V

    :cond_0
    return-void
.end method

.method public updateId(I)V
    .locals 0

    .line 89
    iget-object p0, p0, Lcom/android/camera/UVFilterEntrance;->mUVFilterAdapter:Lcom/android/camera/uvfilter/UVFilterAdapter;

    if-eqz p0, :cond_0

    .line 90
    invoke-virtual {p0, p1}, Lcom/android/camera/uvfilter/UVFilterAdapter;->update(I)V

    :cond_0
    return-void
.end method

.method public updateSP([BIIII)V
    .locals 7

    .line 120
    iget-boolean v0, p0, Lcom/android/camera/UVFilterEntrance;->mIsSPInited:Z

    if-eqz v0, :cond_1

    iget-object v1, p0, Lcom/android/camera/UVFilterEntrance;->mUVFilterAdapter:Lcom/android/camera/uvfilter/UVFilterAdapter;

    if-nez v1, :cond_0

    goto :goto_0

    :cond_0
    move-object v2, p1

    move v3, p2

    move v4, p3

    move v5, p4

    move v6, p5

    .line 124
    invoke-virtual/range {v1 .. v6}, Lcom/android/camera/uvfilter/UVFilterAdapter;->update([BIIII)V

    return-void

    :cond_1
    :goto_0
    const-string p0, "CAM_UVFilterEntrance"

    const-string p1, "updateSP mUVFilterAdapter == null err"

    .line 121
    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method
