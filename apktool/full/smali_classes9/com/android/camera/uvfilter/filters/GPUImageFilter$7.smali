.class Lcom/android/camera/uvfilter/filters/GPUImageFilter$7;
.super Ljava/lang/Object;
.source "GPUImageFilter.java"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field final synthetic val$location:I

.field final synthetic val$point:Landroid/graphics/PointF;


# virtual methods
.method public run()V
    .locals 4

    const/4 v0, 0x2

    new-array v0, v0, [F

    .line 263
    iget-object v1, p0, Lcom/android/camera/uvfilter/filters/GPUImageFilter$7;->val$point:Landroid/graphics/PointF;

    iget v2, v1, Landroid/graphics/PointF;->x:F

    const/4 v3, 0x0

    aput v2, v0, v3

    .line 264
    iget v1, v1, Landroid/graphics/PointF;->y:F

    const/4 v2, 0x1

    aput v1, v0, v2

    .line 265
    iget p0, p0, Lcom/android/camera/uvfilter/filters/GPUImageFilter$7;->val$location:I

    invoke-static {p0, v2, v0, v3}, Landroid/opengl/GLES20;->glUniform2fv(II[FI)V

    return-void
.end method
