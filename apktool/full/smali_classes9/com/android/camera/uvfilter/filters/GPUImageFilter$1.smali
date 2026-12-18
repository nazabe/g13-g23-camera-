.class Lcom/android/camera/uvfilter/filters/GPUImageFilter$1;
.super Ljava/lang/Object;
.source "GPUImageFilter.java"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field final synthetic val$intValue:I

.field final synthetic val$location:I


# virtual methods
.method public run()V
    .locals 1

    .line 207
    iget v0, p0, Lcom/android/camera/uvfilter/filters/GPUImageFilter$1;->val$location:I

    iget p0, p0, Lcom/android/camera/uvfilter/filters/GPUImageFilter$1;->val$intValue:I

    invoke-static {v0, p0}, Landroid/opengl/GLES20;->glUniform1i(II)V

    return-void
.end method
