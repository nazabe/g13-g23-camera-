.class public final Lcom/android/camera/encoder/utils/RenderHandler;
.super Ljava/lang/Object;
.source "RenderHandler.java"

# interfaces
.implements Ljava/lang/Runnable;


# static fields
.field private static final DEBUG:Z = true

.field private static final TAG:Ljava/lang/String; = "MOTOCAM_RenderHandler"


# instance fields
.field private mDrawer:Lcom/android/camera/encoder/utils/GLDrawer2D;

.field private mEgl:Lcom/android/camera/encoder/utils/EGLBase;

.field private mInputSurface:Lcom/android/camera/encoder/utils/EGLBase$EglSurface;

.field private mIsRecordable:Z

.field private mMatrix:[F

.field private mRequestDraw:I

.field private mRequestRelease:Z

.field private mRequestSetEglContext:Z

.field private mShard_context:Landroid/opengl/EGLContext;

.field private mSurface:Ljava/lang/Object;

.field private final mSync:Ljava/lang/Object;

.field private mTexId:I


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 19
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/android/camera/encoder/utils/RenderHandler;->mSync:Ljava/lang/Object;

    const/4 v0, -0x1

    .line 23
    iput v0, p0, Lcom/android/camera/encoder/utils/RenderHandler;->mTexId:I

    const/16 v0, 0x20

    new-array v0, v0, [F

    .line 24
    iput-object v0, p0, Lcom/android/camera/encoder/utils/RenderHandler;->mMatrix:[F

    return-void
.end method

.method public static final createHandler(Ljava/lang/String;)Lcom/android/camera/encoder/utils/RenderHandler;
    .locals 4

    const-string v0, "MOTOCAM_RenderHandler"

    const-string v1, "createHandler:"

    .line 31
    invoke-static {v0, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 32
    new-instance v0, Lcom/android/camera/encoder/utils/RenderHandler;

    invoke-direct {v0}, Lcom/android/camera/encoder/utils/RenderHandler;-><init>()V

    .line 33
    iget-object v1, v0, Lcom/android/camera/encoder/utils/RenderHandler;->mSync:Ljava/lang/Object;

    monitor-enter v1

    .line 34
    :try_start_0
    new-instance v2, Ljava/lang/Thread;

    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_0

    goto :goto_0

    :cond_0
    const-string p0, "MOTOCAM_RenderHandler"

    :goto_0
    invoke-direct {v2, v0, p0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/lang/Thread;->start()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 36
    :try_start_1
    iget-object p0, v0, Lcom/android/camera/encoder/utils/RenderHandler;->mSync:Ljava/lang/Object;

    invoke-virtual {p0}, Ljava/lang/Object;->wait()V
    :try_end_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 39
    :catch_0
    :try_start_2
    monitor-exit v1

    return-object v0

    :catchall_0
    move-exception p0

    monitor-exit v1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw p0
.end method

.method private final internalPrepare()V
    .locals 4

    const-string v0, "MOTOCAM_RenderHandler"

    const-string v1, "internalPrepare:"

    .line 183
    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 184
    invoke-direct {p0}, Lcom/android/camera/encoder/utils/RenderHandler;->internalRelease()V

    .line 185
    new-instance v0, Lcom/android/camera/encoder/utils/EGLBase;

    iget-object v1, p0, Lcom/android/camera/encoder/utils/RenderHandler;->mShard_context:Landroid/opengl/EGLContext;

    const/4 v2, 0x0

    iget-boolean v3, p0, Lcom/android/camera/encoder/utils/RenderHandler;->mIsRecordable:Z

    invoke-direct {v0, v1, v2, v3}, Lcom/android/camera/encoder/utils/EGLBase;-><init>(Landroid/opengl/EGLContext;ZZ)V

    iput-object v0, p0, Lcom/android/camera/encoder/utils/RenderHandler;->mEgl:Lcom/android/camera/encoder/utils/EGLBase;

    .line 187
    iget-object v1, p0, Lcom/android/camera/encoder/utils/RenderHandler;->mSurface:Ljava/lang/Object;

    invoke-virtual {v0, v1}, Lcom/android/camera/encoder/utils/EGLBase;->createFromSurface(Ljava/lang/Object;)Lcom/android/camera/encoder/utils/EGLBase$EglSurface;

    move-result-object v0

    iput-object v0, p0, Lcom/android/camera/encoder/utils/RenderHandler;->mInputSurface:Lcom/android/camera/encoder/utils/EGLBase$EglSurface;

    .line 189
    invoke-virtual {v0}, Lcom/android/camera/encoder/utils/EGLBase$EglSurface;->makeCurrent()V

    .line 190
    new-instance v0, Lcom/android/camera/encoder/utils/GLDrawer2D;

    invoke-direct {v0}, Lcom/android/camera/encoder/utils/GLDrawer2D;-><init>()V

    iput-object v0, p0, Lcom/android/camera/encoder/utils/RenderHandler;->mDrawer:Lcom/android/camera/encoder/utils/GLDrawer2D;

    const/4 v0, 0x0

    .line 191
    iput-object v0, p0, Lcom/android/camera/encoder/utils/RenderHandler;->mSurface:Ljava/lang/Object;

    .line 192
    iget-object p0, p0, Lcom/android/camera/encoder/utils/RenderHandler;->mSync:Ljava/lang/Object;

    invoke-virtual {p0}, Ljava/lang/Object;->notifyAll()V

    return-void
.end method

.method private final internalRelease()V
    .locals 2

    const-string v0, "MOTOCAM_RenderHandler"

    const-string v1, "internalRelease:"

    .line 196
    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 197
    iget-object v0, p0, Lcom/android/camera/encoder/utils/RenderHandler;->mInputSurface:Lcom/android/camera/encoder/utils/EGLBase$EglSurface;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 198
    invoke-virtual {v0}, Lcom/android/camera/encoder/utils/EGLBase$EglSurface;->release()V

    .line 199
    iput-object v1, p0, Lcom/android/camera/encoder/utils/RenderHandler;->mInputSurface:Lcom/android/camera/encoder/utils/EGLBase$EglSurface;

    .line 201
    :cond_0
    iget-object v0, p0, Lcom/android/camera/encoder/utils/RenderHandler;->mDrawer:Lcom/android/camera/encoder/utils/GLDrawer2D;

    if-eqz v0, :cond_1

    .line 202
    invoke-virtual {v0}, Lcom/android/camera/encoder/utils/GLDrawer2D;->release()V

    .line 203
    iput-object v1, p0, Lcom/android/camera/encoder/utils/RenderHandler;->mDrawer:Lcom/android/camera/encoder/utils/GLDrawer2D;

    .line 205
    :cond_1
    iget-object v0, p0, Lcom/android/camera/encoder/utils/RenderHandler;->mEgl:Lcom/android/camera/encoder/utils/EGLBase;

    if-eqz v0, :cond_2

    .line 206
    invoke-virtual {v0}, Lcom/android/camera/encoder/utils/EGLBase;->release()V

    .line 207
    iput-object v1, p0, Lcom/android/camera/encoder/utils/RenderHandler;->mEgl:Lcom/android/camera/encoder/utils/EGLBase;

    :cond_2
    return-void
.end method


# virtual methods
.method public final draw()V
    .locals 3

    .line 65
    iget v0, p0, Lcom/android/camera/encoder/utils/RenderHandler;->mTexId:I

    iget-object v1, p0, Lcom/android/camera/encoder/utils/RenderHandler;->mMatrix:[F

    const/4 v2, 0x0

    invoke-virtual {p0, v0, v1, v2}, Lcom/android/camera/encoder/utils/RenderHandler;->draw(I[F[F)V

    return-void
.end method

.method public final draw(I)V
    .locals 2

    .line 69
    iget-object v0, p0, Lcom/android/camera/encoder/utils/RenderHandler;->mMatrix:[F

    const/4 v1, 0x0

    invoke-virtual {p0, p1, v0, v1}, Lcom/android/camera/encoder/utils/RenderHandler;->draw(I[F[F)V

    return-void
.end method

.method public final draw(I[F)V
    .locals 1

    const/4 v0, 0x0

    .line 81
    invoke-virtual {p0, p1, p2, v0}, Lcom/android/camera/encoder/utils/RenderHandler;->draw(I[F[F)V

    return-void
.end method

.method public final draw(I[F[F)V
    .locals 3

    .line 85
    iget-object v0, p0, Lcom/android/camera/encoder/utils/RenderHandler;->mSync:Ljava/lang/Object;

    monitor-enter v0

    .line 86
    :try_start_0
    iget-boolean v1, p0, Lcom/android/camera/encoder/utils/RenderHandler;->mRequestRelease:Z

    if-eqz v1, :cond_0

    monitor-exit v0

    return-void

    .line 87
    :cond_0
    iput p1, p0, Lcom/android/camera/encoder/utils/RenderHandler;->mTexId:I

    const/4 p1, 0x0

    const/16 v1, 0x10

    if-eqz p2, :cond_1

    .line 88
    array-length v2, p2

    if-lt v2, v1, :cond_1

    .line 89
    iget-object v2, p0, Lcom/android/camera/encoder/utils/RenderHandler;->mMatrix:[F

    invoke-static {p2, p1, v2, p1, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    goto :goto_0

    .line 91
    :cond_1
    iget-object p2, p0, Lcom/android/camera/encoder/utils/RenderHandler;->mMatrix:[F

    invoke-static {p2, p1}, Landroid/opengl/Matrix;->setIdentityM([FI)V

    :goto_0
    if-eqz p3, :cond_2

    .line 93
    array-length p2, p3

    if-lt p2, v1, :cond_2

    .line 94
    iget-object p2, p0, Lcom/android/camera/encoder/utils/RenderHandler;->mMatrix:[F

    invoke-static {p3, p1, p2, v1, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    goto :goto_1

    .line 96
    :cond_2
    iget-object p1, p0, Lcom/android/camera/encoder/utils/RenderHandler;->mMatrix:[F

    invoke-static {p1, v1}, Landroid/opengl/Matrix;->setIdentityM([FI)V

    .line 98
    :goto_1
    iget p1, p0, Lcom/android/camera/encoder/utils/RenderHandler;->mRequestDraw:I

    add-int/lit8 p1, p1, 0x1

    iput p1, p0, Lcom/android/camera/encoder/utils/RenderHandler;->mRequestDraw:I

    .line 99
    iget-object p0, p0, Lcom/android/camera/encoder/utils/RenderHandler;->mSync:Ljava/lang/Object;

    invoke-virtual {p0}, Ljava/lang/Object;->notifyAll()V

    .line 104
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method

.method public final draw([F)V
    .locals 2

    .line 73
    iget v0, p0, Lcom/android/camera/encoder/utils/RenderHandler;->mTexId:I

    const/4 v1, 0x0

    invoke-virtual {p0, v0, p1, v1}, Lcom/android/camera/encoder/utils/RenderHandler;->draw(I[F[F)V

    return-void
.end method

.method public final draw([F[F)V
    .locals 1

    .line 77
    iget v0, p0, Lcom/android/camera/encoder/utils/RenderHandler;->mTexId:I

    invoke-virtual {p0, v0, p1, p2}, Lcom/android/camera/encoder/utils/RenderHandler;->draw(I[F[F)V

    return-void
.end method

.method public isValid()Z
    .locals 2

    .line 108
    iget-object v0, p0, Lcom/android/camera/encoder/utils/RenderHandler;->mSync:Ljava/lang/Object;

    monitor-enter v0

    .line 109
    :try_start_0
    iget-object p0, p0, Lcom/android/camera/encoder/utils/RenderHandler;->mSurface:Ljava/lang/Object;

    instance-of v1, p0, Landroid/view/Surface;

    if-eqz v1, :cond_1

    check-cast p0, Landroid/view/Surface;

    invoke-virtual {p0}, Landroid/view/Surface;->isValid()Z

    move-result p0

    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p0, 0x1

    :goto_1
    monitor-exit v0

    return p0

    :catchall_0
    move-exception p0

    .line 110
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method

.method public final release()V
    .locals 2

    const-string v0, "MOTOCAM_RenderHandler"

    const-string v1, "release:"

    .line 114
    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 115
    iget-object v0, p0, Lcom/android/camera/encoder/utils/RenderHandler;->mSync:Ljava/lang/Object;

    monitor-enter v0

    .line 116
    :try_start_0
    iget-boolean v1, p0, Lcom/android/camera/encoder/utils/RenderHandler;->mRequestRelease:Z

    if-eqz v1, :cond_0

    monitor-exit v0

    return-void

    :cond_0
    const/4 v1, 0x1

    .line 117
    iput-boolean v1, p0, Lcom/android/camera/encoder/utils/RenderHandler;->mRequestRelease:Z

    .line 118
    iget-object v1, p0, Lcom/android/camera/encoder/utils/RenderHandler;->mSync:Ljava/lang/Object;

    invoke-virtual {v1}, Ljava/lang/Object;->notifyAll()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 120
    :try_start_1
    iget-object p0, p0, Lcom/android/camera/encoder/utils/RenderHandler;->mSync:Ljava/lang/Object;

    invoke-virtual {p0}, Ljava/lang/Object;->wait()V
    :try_end_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 123
    :catch_0
    :try_start_2
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw p0
.end method

.method public final run()V
    .locals 5

    const-string v0, "MOTOCAM_RenderHandler"

    const-string v1, "RenderHandler thread started:"

    .line 134
    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 135
    iget-object v0, p0, Lcom/android/camera/encoder/utils/RenderHandler;->mSync:Ljava/lang/Object;

    monitor-enter v0

    const/4 v1, 0x0

    .line 136
    :try_start_0
    iput-boolean v1, p0, Lcom/android/camera/encoder/utils/RenderHandler;->mRequestRelease:Z

    iput-boolean v1, p0, Lcom/android/camera/encoder/utils/RenderHandler;->mRequestSetEglContext:Z

    .line 137
    iput v1, p0, Lcom/android/camera/encoder/utils/RenderHandler;->mRequestDraw:I

    .line 138
    iget-object v2, p0, Lcom/android/camera/encoder/utils/RenderHandler;->mSync:Ljava/lang/Object;

    invoke-virtual {v2}, Ljava/lang/Object;->notifyAll()V

    .line 139
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_3

    .line 142
    :cond_0
    :goto_0
    iget-object v2, p0, Lcom/android/camera/encoder/utils/RenderHandler;->mSync:Ljava/lang/Object;

    monitor-enter v2

    .line 143
    :try_start_1
    iget-boolean v0, p0, Lcom/android/camera/encoder/utils/RenderHandler;->mRequestRelease:Z

    const/4 v3, 0x1

    if-eqz v0, :cond_1

    monitor-exit v2

    goto :goto_2

    .line 144
    :cond_1
    iget-boolean v0, p0, Lcom/android/camera/encoder/utils/RenderHandler;->mRequestSetEglContext:Z

    if-eqz v0, :cond_2

    .line 145
    iput-boolean v1, p0, Lcom/android/camera/encoder/utils/RenderHandler;->mRequestSetEglContext:Z

    .line 146
    invoke-direct {p0}, Lcom/android/camera/encoder/utils/RenderHandler;->internalPrepare()V

    .line 148
    :cond_2
    iget v0, p0, Lcom/android/camera/encoder/utils/RenderHandler;->mRequestDraw:I

    if-lez v0, :cond_3

    move v4, v3

    goto :goto_1

    :cond_3
    move v4, v1

    :goto_1
    if-eqz v4, :cond_4

    add-int/lit8 v0, v0, -0x1

    .line 150
    iput v0, p0, Lcom/android/camera/encoder/utils/RenderHandler;->mRequestDraw:I

    .line 153
    :cond_4
    monitor-exit v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    if-eqz v4, :cond_5

    .line 155
    iget-object v0, p0, Lcom/android/camera/encoder/utils/RenderHandler;->mEgl:Lcom/android/camera/encoder/utils/EGLBase;

    if-eqz v0, :cond_0

    iget v0, p0, Lcom/android/camera/encoder/utils/RenderHandler;->mTexId:I

    if-ltz v0, :cond_0

    .line 156
    iget-object v0, p0, Lcom/android/camera/encoder/utils/RenderHandler;->mInputSurface:Lcom/android/camera/encoder/utils/EGLBase$EglSurface;

    invoke-virtual {v0}, Lcom/android/camera/encoder/utils/EGLBase$EglSurface;->makeCurrent()V

    const/4 v0, 0x0

    const/high16 v2, 0x3f800000    # 1.0f

    .line 158
    invoke-static {v2, v2, v0, v2}, Landroid/opengl/GLES20;->glClearColor(FFFF)V

    const/16 v0, 0x4000

    .line 159
    invoke-static {v0}, Landroid/opengl/GLES20;->glClear(I)V

    .line 160
    iget-object v0, p0, Lcom/android/camera/encoder/utils/RenderHandler;->mDrawer:Lcom/android/camera/encoder/utils/GLDrawer2D;

    iget-object v2, p0, Lcom/android/camera/encoder/utils/RenderHandler;->mMatrix:[F

    const/16 v3, 0x10

    invoke-virtual {v0, v2, v3}, Lcom/android/camera/encoder/utils/GLDrawer2D;->setMatrix([FI)V

    .line 161
    iget-object v0, p0, Lcom/android/camera/encoder/utils/RenderHandler;->mDrawer:Lcom/android/camera/encoder/utils/GLDrawer2D;

    iget v2, p0, Lcom/android/camera/encoder/utils/RenderHandler;->mTexId:I

    iget-object v3, p0, Lcom/android/camera/encoder/utils/RenderHandler;->mMatrix:[F

    invoke-virtual {v0, v2, v3}, Lcom/android/camera/encoder/utils/GLDrawer2D;->draw(I[F)V

    .line 162
    iget-object v0, p0, Lcom/android/camera/encoder/utils/RenderHandler;->mInputSurface:Lcom/android/camera/encoder/utils/EGLBase$EglSurface;

    invoke-virtual {v0}, Lcom/android/camera/encoder/utils/EGLBase$EglSurface;->swap()V

    goto :goto_0

    .line 165
    :cond_5
    iget-object v0, p0, Lcom/android/camera/encoder/utils/RenderHandler;->mSync:Ljava/lang/Object;

    monitor-enter v0

    .line 167
    :try_start_2
    iget-object v2, p0, Lcom/android/camera/encoder/utils/RenderHandler;->mSync:Ljava/lang/Object;

    invoke-virtual {v2}, Ljava/lang/Object;->wait()V
    :try_end_2
    .catch Ljava/lang/InterruptedException; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 171
    :try_start_3
    monitor-exit v0

    goto :goto_0

    :catchall_0
    move-exception p0

    goto :goto_3

    .line 169
    :catch_0
    monitor-exit v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 174
    :goto_2
    iget-object v1, p0, Lcom/android/camera/encoder/utils/RenderHandler;->mSync:Ljava/lang/Object;

    monitor-enter v1

    .line 175
    :try_start_4
    iput-boolean v3, p0, Lcom/android/camera/encoder/utils/RenderHandler;->mRequestRelease:Z

    .line 176
    invoke-direct {p0}, Lcom/android/camera/encoder/utils/RenderHandler;->internalRelease()V

    .line 177
    iget-object p0, p0, Lcom/android/camera/encoder/utils/RenderHandler;->mSync:Ljava/lang/Object;

    invoke-virtual {p0}, Ljava/lang/Object;->notifyAll()V

    .line 178
    monitor-exit v1
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    const-string p0, "MOTOCAM_RenderHandler"

    const-string v0, "RenderHandler thread finished:"

    .line 179
    invoke-static {p0, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :catchall_1
    move-exception p0

    .line 178
    :try_start_5
    monitor-exit v1
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    throw p0

    .line 171
    :goto_3
    :try_start_6
    monitor-exit v0
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    throw p0

    :catchall_2
    move-exception p0

    .line 153
    :try_start_7
    monitor-exit v2
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_2

    throw p0

    :catchall_3
    move-exception p0

    .line 139
    :try_start_8
    monitor-exit v0
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_3

    throw p0
.end method

.method public final setEglContext(Landroid/opengl/EGLContext;ILjava/lang/Object;Z)V
    .locals 2

    const-string v0, "MOTOCAM_RenderHandler"

    const-string v1, "setEglContext:"

    .line 44
    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 45
    instance-of v0, p3, Landroid/view/Surface;

    if-nez v0, :cond_1

    instance-of v0, p3, Landroid/graphics/SurfaceTexture;

    if-nez v0, :cond_1

    instance-of v0, p3, Landroid/view/SurfaceHolder;

    if-eqz v0, :cond_0

    goto :goto_0

    .line 46
    :cond_0
    new-instance p0, Ljava/lang/RuntimeException;

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "unsupported window type:"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 47
    :cond_1
    :goto_0
    iget-object v0, p0, Lcom/android/camera/encoder/utils/RenderHandler;->mSync:Ljava/lang/Object;

    monitor-enter v0

    .line 48
    :try_start_0
    iget-boolean v1, p0, Lcom/android/camera/encoder/utils/RenderHandler;->mRequestRelease:Z

    if-eqz v1, :cond_2

    monitor-exit v0

    return-void

    .line 49
    :cond_2
    iput-object p1, p0, Lcom/android/camera/encoder/utils/RenderHandler;->mShard_context:Landroid/opengl/EGLContext;

    .line 50
    iput p2, p0, Lcom/android/camera/encoder/utils/RenderHandler;->mTexId:I

    .line 51
    iput-object p3, p0, Lcom/android/camera/encoder/utils/RenderHandler;->mSurface:Ljava/lang/Object;

    .line 52
    iput-boolean p4, p0, Lcom/android/camera/encoder/utils/RenderHandler;->mIsRecordable:Z

    const/4 p1, 0x1

    .line 53
    iput-boolean p1, p0, Lcom/android/camera/encoder/utils/RenderHandler;->mRequestSetEglContext:Z

    .line 54
    iget-object p1, p0, Lcom/android/camera/encoder/utils/RenderHandler;->mMatrix:[F

    const/4 p2, 0x0

    invoke-static {p1, p2}, Landroid/opengl/Matrix;->setIdentityM([FI)V

    .line 55
    iget-object p1, p0, Lcom/android/camera/encoder/utils/RenderHandler;->mMatrix:[F

    const/16 p2, 0x10

    invoke-static {p1, p2}, Landroid/opengl/Matrix;->setIdentityM([FI)V

    .line 56
    iget-object p1, p0, Lcom/android/camera/encoder/utils/RenderHandler;->mSync:Ljava/lang/Object;

    invoke-virtual {p1}, Ljava/lang/Object;->notifyAll()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 58
    :try_start_1
    iget-object p0, p0, Lcom/android/camera/encoder/utils/RenderHandler;->mSync:Ljava/lang/Object;

    invoke-virtual {p0}, Ljava/lang/Object;->wait()V
    :try_end_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 61
    :catch_0
    :try_start_2
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw p0
.end method
