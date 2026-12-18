.class public Lcom/android/camera/GLUtils/CameraFilter;
.super Lcom/android/camera/GLUtils/AbstractFBOFilter;
.source "CameraFilter.java"


# static fields
.field private static frag:Ljava/lang/String; = "#extension GL_OES_EGL_image_external : require\nprecision mediump float;\nvarying vec2 aCoord;\nuniform samplerExternalOES vTexture;\nvoid main(){\ngl_FragColor = texture2D(vTexture, aCoord);\n}"

.field private static vertex:Ljava/lang/String; = "attribute vec4 vPosition;\nattribute vec4 vCoord;\nuniform mat4 vMatrix;\n\nvarying vec2 aCoord;\n\nvoid main(){\n    gl_Position = vPosition;\n    aCoord = (vMatrix*vCoord).xy;\n}"


# instance fields
.field protected matrix:[F


# direct methods
.method static constructor <clinit>()V
    .locals 0

    .line 0
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 2

    .line 38
    sget-object v0, Lcom/android/camera/GLUtils/CameraFilter;->vertex:Ljava/lang/String;

    sget-object v1, Lcom/android/camera/GLUtils/CameraFilter;->frag:Ljava/lang/String;

    invoke-direct {p0, p1, v0, v1}, Lcom/android/camera/GLUtils/AbstractFBOFilter;-><init>(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public onDrawFrame(I)I
    .locals 9

    .line 59
    iget v0, p0, Lcom/android/camera/GLUtils/BaseFilter;->mOutputWidth:I

    iget v1, p0, Lcom/android/camera/GLUtils/BaseFilter;->mOutputHeight:I

    const/4 v2, 0x0

    invoke-static {v2, v2, v0, v1}, Landroid/opengl/GLES20;->glViewport(IIII)V

    .line 61
    iget-object v0, p0, Lcom/android/camera/GLUtils/AbstractFBOFilter;->mFrameBuffers:[I

    aget v0, v0, v2

    const v1, 0x8d40

    invoke-static {v1, v0}, Landroid/opengl/GLES20;->glBindFramebuffer(II)V

    .line 64
    iget v0, p0, Lcom/android/camera/GLUtils/BaseFilter;->mProgramId:I

    invoke-static {v0}, Landroid/opengl/GLES20;->glUseProgram(I)V

    .line 67
    iget-object v0, p0, Lcom/android/camera/GLUtils/BaseFilter;->mGlVertexBuffer:Ljava/nio/FloatBuffer;

    invoke-virtual {v0, v2}, Ljava/nio/FloatBuffer;->position(I)Ljava/nio/Buffer;

    .line 68
    iget v3, p0, Lcom/android/camera/GLUtils/BaseFilter;->vPosition:I

    const/4 v4, 0x2

    const/16 v5, 0x1406

    const/4 v6, 0x0

    const/4 v7, 0x0

    iget-object v8, p0, Lcom/android/camera/GLUtils/BaseFilter;->mGlVertexBuffer:Ljava/nio/FloatBuffer;

    invoke-static/range {v3 .. v8}, Landroid/opengl/GLES20;->glVertexAttribPointer(IIIZILjava/nio/Buffer;)V

    .line 69
    iget v0, p0, Lcom/android/camera/GLUtils/BaseFilter;->vPosition:I

    invoke-static {v0}, Landroid/opengl/GLES20;->glEnableVertexAttribArray(I)V

    .line 72
    iget-object v0, p0, Lcom/android/camera/GLUtils/BaseFilter;->mGlTextureBuffer:Ljava/nio/FloatBuffer;

    invoke-virtual {v0, v2}, Ljava/nio/FloatBuffer;->position(I)Ljava/nio/Buffer;

    .line 73
    iget v3, p0, Lcom/android/camera/GLUtils/BaseFilter;->vCoord:I

    iget-object v8, p0, Lcom/android/camera/GLUtils/BaseFilter;->mGlTextureBuffer:Ljava/nio/FloatBuffer;

    invoke-static/range {v3 .. v8}, Landroid/opengl/GLES20;->glVertexAttribPointer(IIIZILjava/nio/Buffer;)V

    .line 74
    iget v0, p0, Lcom/android/camera/GLUtils/BaseFilter;->vCoord:I

    invoke-static {v0}, Landroid/opengl/GLES20;->glEnableVertexAttribArray(I)V

    .line 76
    iget v0, p0, Lcom/android/camera/GLUtils/BaseFilter;->vMatrix:I

    const/4 v3, 0x1

    iget-object v4, p0, Lcom/android/camera/GLUtils/CameraFilter;->matrix:[F

    invoke-static {v0, v3, v2, v4, v2}, Landroid/opengl/GLES20;->glUniformMatrix4fv(IIZ[FI)V

    const v0, 0x84c0

    .line 78
    invoke-static {v0}, Landroid/opengl/GLES20;->glActiveTexture(I)V

    const v0, 0x8d65

    .line 80
    invoke-static {v0, p1}, Landroid/opengl/GLES20;->glBindTexture(II)V

    .line 82
    iget p1, p0, Lcom/android/camera/GLUtils/BaseFilter;->vTexture:I

    invoke-static {p1, v2}, Landroid/opengl/GLES20;->glUniform1i(II)V

    const/4 p1, 0x5

    const/4 v3, 0x4

    .line 83
    invoke-static {p1, v2, v3}, Landroid/opengl/GLES20;->glDrawArrays(III)V

    .line 85
    invoke-static {v1, v2}, Landroid/opengl/GLES20;->glBindFramebuffer(II)V

    .line 86
    invoke-static {v0, v2}, Landroid/opengl/GLES20;->glBindTexture(II)V

    .line 88
    iget-object p0, p0, Lcom/android/camera/GLUtils/AbstractFBOFilter;->mFBOTextures:[I

    aget p0, p0, v2

    return p0
.end method

.method public onDrawFrame(ILjava/nio/FloatBuffer;Ljava/nio/FloatBuffer;)I
    .locals 9

    .line 96
    iget v0, p0, Lcom/android/camera/GLUtils/BaseFilter;->mOutputWidth:I

    iget v1, p0, Lcom/android/camera/GLUtils/BaseFilter;->mOutputHeight:I

    const/4 v2, 0x0

    invoke-static {v2, v2, v0, v1}, Landroid/opengl/GLES20;->glViewport(IIII)V

    .line 98
    iget-object v0, p0, Lcom/android/camera/GLUtils/AbstractFBOFilter;->mFrameBuffers:[I

    aget v0, v0, v2

    const v1, 0x8d40

    invoke-static {v1, v0}, Landroid/opengl/GLES20;->glBindFramebuffer(II)V

    .line 101
    iget v0, p0, Lcom/android/camera/GLUtils/BaseFilter;->mProgramId:I

    invoke-static {v0}, Landroid/opengl/GLES20;->glUseProgram(I)V

    .line 104
    iget-object v0, p0, Lcom/android/camera/GLUtils/BaseFilter;->mGlVertexBuffer:Ljava/nio/FloatBuffer;

    invoke-virtual {v0, v2}, Ljava/nio/FloatBuffer;->position(I)Ljava/nio/Buffer;

    .line 105
    iget v3, p0, Lcom/android/camera/GLUtils/BaseFilter;->vPosition:I

    const/4 v4, 0x2

    const/16 v5, 0x1406

    const/4 v6, 0x0

    const/4 v7, 0x0

    move-object v8, p2

    invoke-static/range {v3 .. v8}, Landroid/opengl/GLES20;->glVertexAttribPointer(IIIZILjava/nio/Buffer;)V

    .line 106
    iget p2, p0, Lcom/android/camera/GLUtils/BaseFilter;->vPosition:I

    invoke-static {p2}, Landroid/opengl/GLES20;->glEnableVertexAttribArray(I)V

    .line 109
    iget-object p2, p0, Lcom/android/camera/GLUtils/BaseFilter;->mGlTextureBuffer:Ljava/nio/FloatBuffer;

    invoke-virtual {p2, v2}, Ljava/nio/FloatBuffer;->position(I)Ljava/nio/Buffer;

    .line 110
    iget v3, p0, Lcom/android/camera/GLUtils/BaseFilter;->vCoord:I

    move-object v8, p3

    invoke-static/range {v3 .. v8}, Landroid/opengl/GLES20;->glVertexAttribPointer(IIIZILjava/nio/Buffer;)V

    .line 111
    iget p2, p0, Lcom/android/camera/GLUtils/BaseFilter;->vCoord:I

    invoke-static {p2}, Landroid/opengl/GLES20;->glEnableVertexAttribArray(I)V

    .line 113
    iget p2, p0, Lcom/android/camera/GLUtils/BaseFilter;->vMatrix:I

    const/4 p3, 0x1

    iget-object v0, p0, Lcom/android/camera/GLUtils/CameraFilter;->matrix:[F

    invoke-static {p2, p3, v2, v0, v2}, Landroid/opengl/GLES20;->glUniformMatrix4fv(IIZ[FI)V

    const p2, 0x84c0

    .line 114
    invoke-static {p2}, Landroid/opengl/GLES20;->glActiveTexture(I)V

    const p2, 0x8d65

    .line 116
    invoke-static {p2, p1}, Landroid/opengl/GLES20;->glBindTexture(II)V

    .line 118
    iget p1, p0, Lcom/android/camera/GLUtils/BaseFilter;->vTexture:I

    invoke-static {p1, v2}, Landroid/opengl/GLES20;->glUniform1i(II)V

    const/4 p1, 0x5

    const/4 p3, 0x4

    .line 119
    invoke-static {p1, v2, p3}, Landroid/opengl/GLES20;->glDrawArrays(III)V

    .line 121
    invoke-static {v1, v2}, Landroid/opengl/GLES20;->glBindFramebuffer(II)V

    .line 122
    invoke-static {p2, v2}, Landroid/opengl/GLES20;->glBindTexture(II)V

    .line 124
    iget-object p0, p0, Lcom/android/camera/GLUtils/AbstractFBOFilter;->mFBOTextures:[I

    aget p0, p0, v2

    return p0
.end method

.method public onDrawFrame(ILjava/nio/FloatBuffer;Ljava/nio/FloatBuffer;Landroid/graphics/Rect;)I
    .locals 8

    .line 130
    iget v0, p4, Landroid/graphics/Rect;->left:I

    iget v1, p0, Lcom/android/camera/GLUtils/BaseFilter;->mOutputHeight:I

    iget v2, p4, Landroid/graphics/Rect;->bottom:I

    sub-int/2addr v1, v2

    invoke-virtual {p4}, Landroid/graphics/Rect;->width()I

    move-result v2

    invoke-virtual {p4}, Landroid/graphics/Rect;->height()I

    move-result p4

    invoke-static {v0, v1, v2, p4}, Landroid/opengl/GLES30;->glViewport(IIII)V

    .line 133
    iget-object p4, p0, Lcom/android/camera/GLUtils/AbstractFBOFilter;->mFrameBuffers:[I

    const/4 v0, 0x0

    aget p4, p4, v0

    const v1, 0x8d40

    invoke-static {v1, p4}, Landroid/opengl/GLES20;->glBindFramebuffer(II)V

    .line 136
    iget p4, p0, Lcom/android/camera/GLUtils/BaseFilter;->mProgramId:I

    invoke-static {p4}, Landroid/opengl/GLES20;->glUseProgram(I)V

    .line 139
    iget-object p4, p0, Lcom/android/camera/GLUtils/BaseFilter;->mGlVertexBuffer:Ljava/nio/FloatBuffer;

    invoke-virtual {p4, v0}, Ljava/nio/FloatBuffer;->position(I)Ljava/nio/Buffer;

    .line 140
    iget v2, p0, Lcom/android/camera/GLUtils/BaseFilter;->vPosition:I

    const/4 v3, 0x2

    const/16 v4, 0x1406

    const/4 v5, 0x0

    const/4 v6, 0x0

    move-object v7, p2

    invoke-static/range {v2 .. v7}, Landroid/opengl/GLES20;->glVertexAttribPointer(IIIZILjava/nio/Buffer;)V

    .line 141
    iget p2, p0, Lcom/android/camera/GLUtils/BaseFilter;->vPosition:I

    invoke-static {p2}, Landroid/opengl/GLES20;->glEnableVertexAttribArray(I)V

    .line 144
    iget-object p2, p0, Lcom/android/camera/GLUtils/BaseFilter;->mGlTextureBuffer:Ljava/nio/FloatBuffer;

    invoke-virtual {p2, v0}, Ljava/nio/FloatBuffer;->position(I)Ljava/nio/Buffer;

    .line 145
    iget v2, p0, Lcom/android/camera/GLUtils/BaseFilter;->vCoord:I

    move-object v7, p3

    invoke-static/range {v2 .. v7}, Landroid/opengl/GLES20;->glVertexAttribPointer(IIIZILjava/nio/Buffer;)V

    .line 146
    iget p2, p0, Lcom/android/camera/GLUtils/BaseFilter;->vCoord:I

    invoke-static {p2}, Landroid/opengl/GLES20;->glEnableVertexAttribArray(I)V

    .line 148
    iget p2, p0, Lcom/android/camera/GLUtils/BaseFilter;->vMatrix:I

    const/4 p3, 0x1

    iget-object p4, p0, Lcom/android/camera/GLUtils/CameraFilter;->matrix:[F

    invoke-static {p2, p3, v0, p4, v0}, Landroid/opengl/GLES20;->glUniformMatrix4fv(IIZ[FI)V

    const p2, 0x84c0

    .line 149
    invoke-static {p2}, Landroid/opengl/GLES20;->glActiveTexture(I)V

    const p2, 0x8d65

    .line 151
    invoke-static {p2, p1}, Landroid/opengl/GLES20;->glBindTexture(II)V

    .line 153
    iget p1, p0, Lcom/android/camera/GLUtils/BaseFilter;->vTexture:I

    invoke-static {p1, v0}, Landroid/opengl/GLES20;->glUniform1i(II)V

    const/4 p1, 0x5

    const/4 p3, 0x4

    .line 154
    invoke-static {p1, v0, p3}, Landroid/opengl/GLES20;->glDrawArrays(III)V

    .line 156
    invoke-static {v1, v0}, Landroid/opengl/GLES20;->glBindFramebuffer(II)V

    .line 157
    invoke-static {p2, v0}, Landroid/opengl/GLES20;->glBindTexture(II)V

    .line 159
    iget-object p0, p0, Lcom/android/camera/GLUtils/AbstractFBOFilter;->mFBOTextures:[I

    aget p0, p0, v0

    return p0
.end method

.method protected resetCoordinate()V
    .locals 0

    .line 0
    return-void
.end method

.method public setMatrix([F)V
    .locals 0

    .line 163
    iput-object p1, p0, Lcom/android/camera/GLUtils/CameraFilter;->matrix:[F

    return-void
.end method
