.class public Lcom/android/camera/uvfilter/GPUImageRenderer;
.super Ljava/lang/Object;
.source "GPUImageRenderer.java"


# static fields
.field public static final TAG:Ljava/lang/String; = "filter_GPUImageRenderer"


# instance fields
.field private mFilter:Lcom/android/camera/uvfilter/filters/GPUImageFilter;

.field private mFilterId:I

.field private final mGLCubeBuffer:Ljava/nio/FloatBuffer;

.field private final mGLTextureBuffer:Ljava/nio/FloatBuffer;

.field private mHeight:I

.field private final mRunOnDraw:Ljava/util/Queue;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Queue<",
            "Ljava/lang/Runnable;",
            ">;"
        }
    .end annotation
.end field

.field private mShaderUtil:Lcom/android/camera/uvfilter/filters/ShaderUtil;

.field private mWidth:I


# direct methods
.method public constructor <init>()V
    .locals 4

    .line 35
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, "filter_GPUImageRenderer"

    const-string v1, "init"

    .line 36
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 37
    new-instance v0, Lcom/android/camera/uvfilter/filters/ShaderUtil;

    invoke-direct {v0}, Lcom/android/camera/uvfilter/filters/ShaderUtil;-><init>()V

    iput-object v0, p0, Lcom/android/camera/uvfilter/GPUImageRenderer;->mShaderUtil:Lcom/android/camera/uvfilter/filters/ShaderUtil;

    .line 38
    new-instance v0, Ljava/util/LinkedList;

    invoke-direct {v0}, Ljava/util/LinkedList;-><init>()V

    iput-object v0, p0, Lcom/android/camera/uvfilter/GPUImageRenderer;->mRunOnDraw:Ljava/util/Queue;

    .line 40
    sget-object v0, Lcom/android/camera/uvfilter/util/OpenGlUtils;->CUBE:[F

    array-length v1, v0

    mul-int/lit8 v1, v1, 0x4

    invoke-static {v1}, Ljava/nio/ByteBuffer;->allocateDirect(I)Ljava/nio/ByteBuffer;

    move-result-object v1

    .line 41
    invoke-static {}, Ljava/nio/ByteOrder;->nativeOrder()Ljava/nio/ByteOrder;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v1

    .line 42
    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->asFloatBuffer()Ljava/nio/FloatBuffer;

    move-result-object v1

    iput-object v1, p0, Lcom/android/camera/uvfilter/GPUImageRenderer;->mGLCubeBuffer:Ljava/nio/FloatBuffer;

    .line 43
    invoke-virtual {v1, v0}, Ljava/nio/FloatBuffer;->put([F)Ljava/nio/FloatBuffer;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/nio/FloatBuffer;->position(I)Ljava/nio/Buffer;

    .line 45
    sget-object v0, Lcom/android/camera/uvfilter/util/TextureRotationUtil;->TEXTURE_NO_ROTATION:[F

    array-length v2, v0

    mul-int/lit8 v2, v2, 0x4

    invoke-static {v2}, Ljava/nio/ByteBuffer;->allocateDirect(I)Ljava/nio/ByteBuffer;

    move-result-object v2

    .line 46
    invoke-static {}, Ljava/nio/ByteOrder;->nativeOrder()Ljava/nio/ByteOrder;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v2

    .line 47
    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->asFloatBuffer()Ljava/nio/FloatBuffer;

    move-result-object v2

    iput-object v2, p0, Lcom/android/camera/uvfilter/GPUImageRenderer;->mGLTextureBuffer:Ljava/nio/FloatBuffer;

    .line 48
    invoke-virtual {v2, v0}, Ljava/nio/FloatBuffer;->put([F)Ljava/nio/FloatBuffer;

    move-result-object p0

    invoke-virtual {p0, v1}, Ljava/nio/FloatBuffer;->position(I)Ljava/nio/Buffer;

    return-void
.end method

.method static synthetic access$000(Lcom/android/camera/uvfilter/GPUImageRenderer;)Lcom/android/camera/uvfilter/filters/GPUImageFilter;
    .locals 0

    .line 25
    iget-object p0, p0, Lcom/android/camera/uvfilter/GPUImageRenderer;->mFilter:Lcom/android/camera/uvfilter/filters/GPUImageFilter;

    return-object p0
.end method

.method static synthetic access$002(Lcom/android/camera/uvfilter/GPUImageRenderer;Lcom/android/camera/uvfilter/filters/GPUImageFilter;)Lcom/android/camera/uvfilter/filters/GPUImageFilter;
    .locals 0

    .line 25
    iput-object p1, p0, Lcom/android/camera/uvfilter/GPUImageRenderer;->mFilter:Lcom/android/camera/uvfilter/filters/GPUImageFilter;

    return-object p1
.end method

.method static synthetic access$100(Lcom/android/camera/uvfilter/GPUImageRenderer;)I
    .locals 0

    .line 25
    iget p0, p0, Lcom/android/camera/uvfilter/GPUImageRenderer;->mWidth:I

    return p0
.end method

.method static synthetic access$200(Lcom/android/camera/uvfilter/GPUImageRenderer;)I
    .locals 0

    .line 25
    iget p0, p0, Lcom/android/camera/uvfilter/GPUImageRenderer;->mHeight:I

    return p0
.end method

.method static synthetic access$300(Lcom/android/camera/uvfilter/GPUImageRenderer;)I
    .locals 0

    .line 25
    iget p0, p0, Lcom/android/camera/uvfilter/GPUImageRenderer;->mFilterId:I

    return p0
.end method

.method static synthetic access$302(Lcom/android/camera/uvfilter/GPUImageRenderer;I)I
    .locals 0

    .line 25
    iput p1, p0, Lcom/android/camera/uvfilter/GPUImageRenderer;->mFilterId:I

    return p1
.end method

.method static synthetic access$400(Lcom/android/camera/uvfilter/GPUImageRenderer;)Lcom/android/camera/uvfilter/filters/ShaderUtil;
    .locals 0

    .line 25
    iget-object p0, p0, Lcom/android/camera/uvfilter/GPUImageRenderer;->mShaderUtil:Lcom/android/camera/uvfilter/filters/ShaderUtil;

    return-object p0
.end method


# virtual methods
.method public destroy()V
    .locals 2

    const-string v0, "filter_GPUImageRenderer"

    const-string v1, "destroy"

    .line 115
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 116
    iget-object p0, p0, Lcom/android/camera/uvfilter/GPUImageRenderer;->mFilter:Lcom/android/camera/uvfilter/filters/GPUImageFilter;

    if-eqz p0, :cond_0

    .line 117
    invoke-virtual {p0}, Lcom/android/camera/uvfilter/filters/GPUImageFilter;->destroy()V

    :cond_0
    return-void
.end method

.method public onFilterDraw([I[F)V
    .locals 2

    const-string v0, "filter_GPUImageRenderer"

    const-string v1, "onFilterDraw"

    .line 99
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v0, 0x0

    .line 100
    invoke-static {v0, v0, v0, v0}, Landroid/opengl/GLES20;->glClearColor(FFFF)V

    const/16 v0, 0x4100

    .line 101
    invoke-static {v0}, Landroid/opengl/GLES20;->glClear(I)V

    .line 102
    iget-object v0, p0, Lcom/android/camera/uvfilter/GPUImageRenderer;->mRunOnDraw:Ljava/util/Queue;

    monitor-enter v0

    .line 103
    :goto_0
    :try_start_0
    iget-object v1, p0, Lcom/android/camera/uvfilter/GPUImageRenderer;->mRunOnDraw:Ljava/util/Queue;

    invoke-interface {v1}, Ljava/util/Queue;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_0

    .line 104
    iget-object v1, p0, Lcom/android/camera/uvfilter/GPUImageRenderer;->mRunOnDraw:Ljava/util/Queue;

    invoke-interface {v1}, Ljava/util/Queue;->poll()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Runnable;

    invoke-interface {v1}, Ljava/lang/Runnable;->run()V

    goto :goto_0

    .line 106
    :cond_0
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 107
    iget-object v0, p0, Lcom/android/camera/uvfilter/GPUImageRenderer;->mFilter:Lcom/android/camera/uvfilter/filters/GPUImageFilter;

    if-eqz v0, :cond_1

    .line 108
    invoke-virtual {v0, p2}, Lcom/android/camera/uvfilter/filters/GPUImageFilter;->setMatrix([F)V

    .line 109
    iget-object p2, p0, Lcom/android/camera/uvfilter/GPUImageRenderer;->mFilter:Lcom/android/camera/uvfilter/filters/GPUImageFilter;

    iget-object v0, p0, Lcom/android/camera/uvfilter/GPUImageRenderer;->mGLCubeBuffer:Ljava/nio/FloatBuffer;

    iget-object p0, p0, Lcom/android/camera/uvfilter/GPUImageRenderer;->mGLTextureBuffer:Ljava/nio/FloatBuffer;

    invoke-virtual {p2, p1, v0, p0}, Lcom/android/camera/uvfilter/filters/GPUImageFilter;->onDraw([ILjava/nio/FloatBuffer;Ljava/nio/FloatBuffer;)V

    :cond_1
    return-void

    :catchall_0
    move-exception p0

    .line 106
    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0
.end method

.method protected runOnDraw(Ljava/lang/Runnable;)V
    .locals 1

    .line 129
    iget-object v0, p0, Lcom/android/camera/uvfilter/GPUImageRenderer;->mRunOnDraw:Ljava/util/Queue;

    monitor-enter v0

    .line 130
    :try_start_0
    iget-object p0, p0, Lcom/android/camera/uvfilter/GPUImageRenderer;->mRunOnDraw:Ljava/util/Queue;

    invoke-interface {p0, p1}, Ljava/util/Queue;->add(Ljava/lang/Object;)Z

    .line 131
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method

.method public setFilter(Lcom/android/camera/uvfilter/filters/GPUImageFilter;)V
    .locals 2

    const-string v0, "filter_GPUImageRenderer"

    const-string v1, "setFilter"

    .line 51
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 52
    new-instance v0, Lcom/android/camera/uvfilter/GPUImageRenderer$1;

    invoke-direct {v0, p0, p1}, Lcom/android/camera/uvfilter/GPUImageRenderer$1;-><init>(Lcom/android/camera/uvfilter/GPUImageRenderer;Lcom/android/camera/uvfilter/filters/GPUImageFilter;)V

    invoke-virtual {p0, v0}, Lcom/android/camera/uvfilter/GPUImageRenderer;->runOnDraw(Ljava/lang/Runnable;)V

    return-void
.end method

.method public setFilterId(I)V
    .locals 2

    const-string v0, "filter_GPUImageRenderer"

    const-string v1, "setFilterId"

    .line 69
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 70
    new-instance v0, Lcom/android/camera/uvfilter/GPUImageRenderer$2;

    invoke-direct {v0, p0, p1}, Lcom/android/camera/uvfilter/GPUImageRenderer$2;-><init>(Lcom/android/camera/uvfilter/GPUImageRenderer;I)V

    invoke-virtual {p0, v0}, Lcom/android/camera/uvfilter/GPUImageRenderer;->runOnDraw(Ljava/lang/Runnable;)V

    return-void
.end method

.method public setViewSize(II)V
    .locals 2

    const-string v0, "filter_GPUImageRenderer"

    const-string v1, "setViewSize"

    .line 122
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 123
    iput p1, p0, Lcom/android/camera/uvfilter/GPUImageRenderer;->mWidth:I

    .line 124
    iput p2, p0, Lcom/android/camera/uvfilter/GPUImageRenderer;->mHeight:I

    return-void
.end method
