.class public Lcom/android/camera/uvfilter/filters/GPUImageOESFilter;
.super Lcom/android/camera/uvfilter/filters/GPUImageFilter;
.source "GPUImageOESFilter.java"


# static fields
.field public static final OES_FRAGMENT_SHADER:Ljava/lang/String; = "#extension GL_OES_EGL_image_external : require\nvarying highp vec2 textureCoordinate;\n \n uniform samplerExternalOES inputImageTexture;\n \n void main()\n {\n     gl_FragColor = texture2D(inputImageTexture, textureCoordinate);\n     \n }"

.field public static final OES_VERTEX_SHADER:Ljava/lang/String; = "attribute vec4 position;\nattribute vec4 inputTextureCoordinate;\n \nvarying vec2 textureCoordinate;\nuniform mat4 matrix;\nuniform mat4 positionMatrix;\n \nvoid main()\n{\n    gl_Position = positionMatrix*position;\n    textureCoordinate = (matrix*inputTextureCoordinate).xy;\n}"


# instance fields
.field private TAG:Ljava/lang/String;

.field private mDefaultPositionMatrix:[F

.field private mMatrix:I

.field protected mPositionMatrix:I

.field private matrix:[F


# direct methods
.method public constructor <init>()V
    .locals 2

    const-string v0, "attribute vec4 position;\nattribute vec4 inputTextureCoordinate;\n \nvarying vec2 textureCoordinate;\nuniform mat4 matrix;\nuniform mat4 positionMatrix;\n \nvoid main()\n{\n    gl_Position = positionMatrix*position;\n    textureCoordinate = (matrix*inputTextureCoordinate).xy;\n}"

    const-string v1, "#extension GL_OES_EGL_image_external : require\nvarying highp vec2 textureCoordinate;\n \n uniform samplerExternalOES inputImageTexture;\n \n void main()\n {\n     gl_FragColor = texture2D(inputImageTexture, textureCoordinate);\n     \n }"

    .line 55
    invoke-direct {p0, v0, v1}, Lcom/android/camera/uvfilter/filters/GPUImageFilter;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "GPUImageOESFilter"

    .line 39
    iput-object v0, p0, Lcom/android/camera/uvfilter/filters/GPUImageOESFilter;->TAG:Ljava/lang/String;

    const/16 v0, 0x10

    new-array v1, v0, [F

    .line 41
    fill-array-data v1, :array_0

    iput-object v1, p0, Lcom/android/camera/uvfilter/filters/GPUImageOESFilter;->matrix:[F

    new-array v0, v0, [F

    .line 47
    fill-array-data v0, :array_1

    iput-object v0, p0, Lcom/android/camera/uvfilter/filters/GPUImageOESFilter;->mDefaultPositionMatrix:[F

    return-void

    :array_0
    .array-data 4
        0x3f800000    # 1.0f
        0x0
        0x0
        0x0
        0x0
        0x3f800000    # 1.0f
        0x0
        0x0
        0x0
        0x0
        0x3f800000    # 1.0f
        0x0
        0x0
        0x0
        0x0
        0x3f800000    # 1.0f
    .end array-data

    :array_1
    .array-data 4
        0x3f800000    # 1.0f
        0x0
        0x0
        0x0
        0x0
        0x3f800000    # 1.0f
        0x0
        0x0
        0x0
        0x0
        0x3f800000    # 1.0f
        0x0
        0x0
        0x0
        0x0
        0x3f800000    # 1.0f
    .end array-data
.end method

.method public constructor <init>(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 61
    invoke-direct {p0, p1, p2, p3}, Lcom/android/camera/uvfilter/filters/GPUImageFilter;-><init>(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    const-string p1, "GPUImageOESFilter"

    .line 39
    iput-object p1, p0, Lcom/android/camera/uvfilter/filters/GPUImageOESFilter;->TAG:Ljava/lang/String;

    const/16 p1, 0x10

    new-array p2, p1, [F

    .line 41
    fill-array-data p2, :array_0

    iput-object p2, p0, Lcom/android/camera/uvfilter/filters/GPUImageOESFilter;->matrix:[F

    new-array p1, p1, [F

    .line 47
    fill-array-data p1, :array_1

    iput-object p1, p0, Lcom/android/camera/uvfilter/filters/GPUImageOESFilter;->mDefaultPositionMatrix:[F

    return-void

    :array_0
    .array-data 4
        0x3f800000    # 1.0f
        0x0
        0x0
        0x0
        0x0
        0x3f800000    # 1.0f
        0x0
        0x0
        0x0
        0x0
        0x3f800000    # 1.0f
        0x0
        0x0
        0x0
        0x0
        0x3f800000    # 1.0f
    .end array-data

    :array_1
    .array-data 4
        0x3f800000    # 1.0f
        0x0
        0x0
        0x0
        0x0
        0x3f800000    # 1.0f
        0x0
        0x0
        0x0
        0x0
        0x3f800000    # 1.0f
        0x0
        0x0
        0x0
        0x0
        0x3f800000    # 1.0f
    .end array-data
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    const-string p1, "attribute vec4 position;\nattribute vec4 inputTextureCoordinate;\n \nvarying vec2 textureCoordinate;\nuniform mat4 matrix;\nuniform mat4 positionMatrix;\n \nvoid main()\n{\n    gl_Position = positionMatrix*position;\n    textureCoordinate = (matrix*inputTextureCoordinate).xy;\n}"

    .line 58
    invoke-direct {p0, p1, p2}, Lcom/android/camera/uvfilter/filters/GPUImageFilter;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    const-string p1, "GPUImageOESFilter"

    .line 39
    iput-object p1, p0, Lcom/android/camera/uvfilter/filters/GPUImageOESFilter;->TAG:Ljava/lang/String;

    const/16 p1, 0x10

    new-array p2, p1, [F

    .line 41
    fill-array-data p2, :array_0

    iput-object p2, p0, Lcom/android/camera/uvfilter/filters/GPUImageOESFilter;->matrix:[F

    new-array p1, p1, [F

    .line 47
    fill-array-data p1, :array_1

    iput-object p1, p0, Lcom/android/camera/uvfilter/filters/GPUImageOESFilter;->mDefaultPositionMatrix:[F

    return-void

    :array_0
    .array-data 4
        0x3f800000    # 1.0f
        0x0
        0x0
        0x0
        0x0
        0x3f800000    # 1.0f
        0x0
        0x0
        0x0
        0x0
        0x3f800000    # 1.0f
        0x0
        0x0
        0x0
        0x0
        0x3f800000    # 1.0f
    .end array-data

    :array_1
    .array-data 4
        0x3f800000    # 1.0f
        0x0
        0x0
        0x0
        0x0
        0x3f800000    # 1.0f
        0x0
        0x0
        0x0
        0x0
        0x3f800000    # 1.0f
        0x0
        0x0
        0x0
        0x0
        0x3f800000    # 1.0f
    .end array-data
.end method


# virtual methods
.method public getMatrix()[F
    .locals 0

    .line 91
    iget-object p0, p0, Lcom/android/camera/uvfilter/filters/GPUImageOESFilter;->matrix:[F

    return-object p0
.end method

.method public getPositionMatrix()[F
    .locals 0

    .line 101
    iget-object p0, p0, Lcom/android/camera/uvfilter/filters/GPUImageOESFilter;->mDefaultPositionMatrix:[F

    return-object p0
.end method

.method public onDrawArraysPre([I[F)V
    .locals 2

    const/4 p2, 0x0

    if-eqz p1, :cond_0

    .line 75
    aget v0, p1, p2

    const/4 v1, -0x1

    if-eq v0, v1, :cond_0

    const v0, 0x84c0

    .line 76
    invoke-static {v0}, Landroid/opengl/GLES20;->glActiveTexture(I)V

    const v0, 0x8d65

    .line 77
    aget p1, p1, p2

    invoke-static {v0, p1}, Landroid/opengl/GLES20;->glBindTexture(II)V

    .line 78
    iget p1, p0, Lcom/android/camera/uvfilter/filters/GPUImageFilter;->mGLUniformTexture:I

    invoke-static {p1, p2}, Landroid/opengl/GLES20;->glUniform1i(II)V

    .line 81
    :cond_0
    iget p1, p0, Lcom/android/camera/uvfilter/filters/GPUImageOESFilter;->mMatrix:I

    iget-object v0, p0, Lcom/android/camera/uvfilter/filters/GPUImageOESFilter;->matrix:[F

    const/4 v1, 0x1

    invoke-static {p1, v1, p2, v0, p2}, Landroid/opengl/GLES20;->glUniformMatrix4fv(IIZ[FI)V

    .line 82
    iget p1, p0, Lcom/android/camera/uvfilter/filters/GPUImageOESFilter;->mPositionMatrix:I

    iget-object p0, p0, Lcom/android/camera/uvfilter/filters/GPUImageOESFilter;->mDefaultPositionMatrix:[F

    invoke-static {p1, v1, p2, p0, p2}, Landroid/opengl/GLES20;->glUniformMatrix4fv(IIZ[FI)V

    return-void
.end method

.method public onInitialized()V
    .locals 2

    .line 66
    invoke-super {p0}, Lcom/android/camera/uvfilter/filters/GPUImageFilter;->onInitialized()V

    .line 67
    iget v0, p0, Lcom/android/camera/uvfilter/filters/GPUImageFilter;->mGLProgId:I

    const-string v1, "matrix"

    invoke-static {v0, v1}, Landroid/opengl/GLES20;->glGetUniformLocation(ILjava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/android/camera/uvfilter/filters/GPUImageOESFilter;->mMatrix:I

    .line 68
    iget v0, p0, Lcom/android/camera/uvfilter/filters/GPUImageFilter;->mGLProgId:I

    const-string v1, "positionMatrix"

    invoke-static {v0, v1}, Landroid/opengl/GLES20;->glGetUniformLocation(ILjava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/android/camera/uvfilter/filters/GPUImageOESFilter;->mPositionMatrix:I

    return-void
.end method

.method public setMatrix([F)V
    .locals 0

    .line 86
    iput-object p1, p0, Lcom/android/camera/uvfilter/filters/GPUImageOESFilter;->matrix:[F

    return-void
.end method

.method public setPositionMatrix([F)V
    .locals 0

    .line 96
    iput-object p1, p0, Lcom/android/camera/uvfilter/filters/GPUImageOESFilter;->mDefaultPositionMatrix:[F

    return-void
.end method
