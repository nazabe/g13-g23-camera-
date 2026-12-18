.class Lcom/android/camera/uvfilter/filters/GPUImageFilter$9;
.super Ljava/lang/Object;
.source "GPUImageFilter.java"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field final synthetic val$location:I

.field final synthetic val$matrix:[F


# virtual methods
.method public run()V
    .locals 3

    .line 285
    iget v0, p0, Lcom/android/camera/uvfilter/filters/GPUImageFilter$9;->val$location:I

    const/4 v1, 0x0

    iget-object p0, p0, Lcom/android/camera/uvfilter/filters/GPUImageFilter$9;->val$matrix:[F

    const/4 v2, 0x1

    invoke-static {v0, v2, v1, p0, v1}, Landroid/opengl/GLES20;->glUniformMatrix4fv(IIZ[FI)V

    return-void
.end method
