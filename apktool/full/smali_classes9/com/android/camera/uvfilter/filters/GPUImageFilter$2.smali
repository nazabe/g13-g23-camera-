.class Lcom/android/camera/uvfilter/filters/GPUImageFilter$2;
.super Ljava/lang/Object;
.source "GPUImageFilter.java"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field final synthetic val$floatValue:F

.field final synthetic val$location:I


# virtual methods
.method public run()V
    .locals 1

    .line 216
    iget v0, p0, Lcom/android/camera/uvfilter/filters/GPUImageFilter$2;->val$location:I

    iget p0, p0, Lcom/android/camera/uvfilter/filters/GPUImageFilter$2;->val$floatValue:F

    invoke-static {v0, p0}, Landroid/opengl/GLES20;->glUniform1f(IF)V

    return-void
.end method
