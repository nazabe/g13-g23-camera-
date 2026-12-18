.class Lcom/android/camera/GLUtils/GLImageFilter$6;
.super Ljava/lang/Object;
.source "GLImageFilter.java"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field final synthetic val$arrayValue:[F

.field final synthetic val$location:I


# virtual methods
.method public run()V
    .locals 2

    .line 417
    iget v0, p0, Lcom/android/camera/GLUtils/GLImageFilter$6;->val$location:I

    iget-object p0, p0, Lcom/android/camera/GLUtils/GLImageFilter$6;->val$arrayValue:[F

    array-length v1, p0

    invoke-static {p0}, Ljava/nio/FloatBuffer;->wrap([F)Ljava/nio/FloatBuffer;

    move-result-object p0

    invoke-static {v0, v1, p0}, Landroid/opengl/GLES30;->glUniform1fv(IILjava/nio/FloatBuffer;)V

    return-void
.end method
