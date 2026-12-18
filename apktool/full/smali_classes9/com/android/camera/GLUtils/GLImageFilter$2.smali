.class Lcom/android/camera/GLUtils/GLImageFilter$2;
.super Ljava/lang/Object;
.source "GLImageFilter.java"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field final synthetic val$floatValue:F

.field final synthetic val$location:I


# virtual methods
.method public run()V
    .locals 1

    .line 381
    iget v0, p0, Lcom/android/camera/GLUtils/GLImageFilter$2;->val$location:I

    iget p0, p0, Lcom/android/camera/GLUtils/GLImageFilter$2;->val$floatValue:F

    invoke-static {v0, p0}, Landroid/opengl/GLES30;->glUniform1f(IF)V

    return-void
.end method
