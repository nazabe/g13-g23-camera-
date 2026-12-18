.class public Lcom/example/hisdefog/HISDefogAdapter;
.super Ljava/lang/Object;
.source "HISDefogAdapter.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "HISDefogAdapter"


# instance fields
.field private mGLRenderer:Lcom/example/hisdefog/CameraV1GLRenderer;

.field private para:[F


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const-string v0, "hisDefogPre"

    .line 23
    invoke-static {v0}, Ljava/lang/System;->loadLibrary(Ljava/lang/String;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 3

    .line 29
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x2

    new-array v0, v0, [F

    .line 28
    iput-object v0, p0, Lcom/example/hisdefog/HISDefogAdapter;->para:[F

    const/4 v1, 0x0

    const/high16 v2, 0x3f000000    # 0.5f

    aput v2, v0, v1

    const/4 v1, 0x1

    const/high16 v2, 0x3f800000    # 1.0f

    aput v2, v0, v1

    .line 32
    new-instance v0, Lcom/example/hisdefog/CameraV1GLRenderer;

    invoke-direct {v0, p1}, Lcom/example/hisdefog/CameraV1GLRenderer;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/example/hisdefog/HISDefogAdapter;->mGLRenderer:Lcom/example/hisdefog/CameraV1GLRenderer;

    return-void
.end method

.method private native getPara([BIII[F)V
.end method


# virtual methods
.method public destroy()V
    .locals 1

    .line 55
    iget-object p0, p0, Lcom/example/hisdefog/HISDefogAdapter;->mGLRenderer:Lcom/example/hisdefog/CameraV1GLRenderer;

    if-eqz p0, :cond_0

    .line 57
    invoke-virtual {p0}, Lcom/example/hisdefog/CameraV1GLRenderer;->destory()V

    goto :goto_0

    :cond_0
    const-string p0, "HISDefogAdapter"

    const-string v0, "mGLRenderer = null"

    .line 61
    invoke-static {p0, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_0
    return-void
.end method

.method public init(Landroid/view/TextureView;)Landroid/graphics/SurfaceTexture;
    .locals 2

    const/4 v0, 0x0

    const-string v1, "HISDefogAdapter"

    if-nez p1, :cond_0

    const-string p0, "textureView = null"

    .line 39
    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-object v0

    .line 42
    :cond_0
    iget-object p0, p0, Lcom/example/hisdefog/HISDefogAdapter;->mGLRenderer:Lcom/example/hisdefog/CameraV1GLRenderer;

    if-nez p0, :cond_1

    const-string p0, "mGLRenderer = null"

    .line 44
    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-object v0

    .line 47
    :cond_1
    invoke-virtual {p0, p1}, Lcom/example/hisdefog/CameraV1GLRenderer;->init(Landroid/view/TextureView;)Landroid/graphics/SurfaceTexture;

    move-result-object p0

    return-object p0
.end method

.method public update([BIII)V
    .locals 8

    const-string v0, "updata start"

    const-string v1, "HISDefogAdapter"

    .line 71
    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    if-eqz p1, :cond_0

    .line 72
    iget-object v7, p0, Lcom/example/hisdefog/HISDefogAdapter;->para:[F

    if-eqz v7, :cond_0

    move-object v2, p0

    move-object v3, p1

    move v4, p2

    move v5, p3

    move v6, p4

    .line 73
    invoke-direct/range {v2 .. v7}, Lcom/example/hisdefog/HISDefogAdapter;->getPara([BIII[F)V

    .line 74
    iget-object p1, p0, Lcom/example/hisdefog/HISDefogAdapter;->mGLRenderer:Lcom/example/hisdefog/CameraV1GLRenderer;

    iget-object p0, p0, Lcom/example/hisdefog/HISDefogAdapter;->para:[F

    invoke-virtual {p1, p0}, Lcom/example/hisdefog/CameraV1GLRenderer;->setPara([F)V

    :cond_0
    const-string p0, "updata end"

    .line 76
    invoke-static {v1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method
