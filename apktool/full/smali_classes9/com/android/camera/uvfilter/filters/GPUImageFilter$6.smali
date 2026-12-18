.class Lcom/android/camera/uvfilter/filters/GPUImageFilter$6;
.super Ljava/lang/Object;
.source "GPUImageFilter.java"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field final synthetic val$arrayValue:[F

.field final synthetic val$location:I


# virtual methods
.method public run()V
    .locals 2

    .line 252
    iget v0, p0, Lcom/android/camera/uvfilter/filters/GPUImageFilter$6;->val$location:I

    iget-object p0, p0, Lcom/android/camera/uvfilter/filters/GPUImageFilter$6;->val$arrayValue:[F

    array-length v1, p0

    invoke-static {p0}, Ljava/nio/FloatBuffer;->wrap([F)Ljava/nio/FloatBuffer;

    move-result-object p0

    invoke-static {v0, v1, p0}, Landroid/opengl/GLES20;->glUniform1fv(IILjava/nio/FloatBuffer;)V

    return-void
.end method
