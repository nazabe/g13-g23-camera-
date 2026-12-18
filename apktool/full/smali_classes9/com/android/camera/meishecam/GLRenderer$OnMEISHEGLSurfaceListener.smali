.class public interface abstract Lcom/android/camera/meishecam/GLRenderer$OnMEISHEGLSurfaceListener;
.super Ljava/lang/Object;
.source "GLRenderer.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/camera/meishecam/GLRenderer;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "OnMEISHEGLSurfaceListener"
.end annotation


# virtual methods
.method public abstract onFrameAvailable()V
.end method

.method public abstract onSurfaceChanged(Landroid/graphics/SurfaceTexture;)V
.end method

.method public abstract onSurfaceCreated(Landroid/graphics/SurfaceTexture;)V
.end method

.method public abstract onSurfaceUpdated(Landroid/graphics/SurfaceTexture;)V
.end method
