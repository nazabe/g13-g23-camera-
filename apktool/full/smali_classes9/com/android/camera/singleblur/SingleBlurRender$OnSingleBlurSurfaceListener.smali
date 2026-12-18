.class public interface abstract Lcom/android/camera/singleblur/SingleBlurRender$OnSingleBlurSurfaceListener;
.super Ljava/lang/Object;
.source "SingleBlurRender.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/camera/singleblur/SingleBlurRender;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "OnSingleBlurSurfaceListener"
.end annotation


# virtual methods
.method public abstract onSurfaceChanged(Landroid/graphics/SurfaceTexture;)V
.end method

.method public abstract onSurfaceCreated(Landroid/graphics/SurfaceTexture;Lcom/android/camera/singleblur/FrameDataCallback;)V
.end method

.method public abstract onSurfaceUpdated(Landroid/graphics/SurfaceTexture;)V
.end method
