.class Lcom/android/camera/GLUtils/GLImageFilter$1;
.super Ljava/lang/Object;
.source "GLImageFilter.java"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field final synthetic val$intValue:I

.field final synthetic val$location:I


# virtual methods
.method public run()V
    .locals 1

    .line 372
    iget v0, p0, Lcom/android/camera/GLUtils/GLImageFilter$1;->val$location:I

    iget p0, p0, Lcom/android/camera/GLUtils/GLImageFilter$1;->val$intValue:I

    invoke-static {v0, p0}, Landroid/opengl/GLES30;->glUniform1i(II)V

    return-void
.end method
