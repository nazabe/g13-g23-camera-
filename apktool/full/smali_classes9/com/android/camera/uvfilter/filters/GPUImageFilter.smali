.class public Lcom/android/camera/uvfilter/filters/GPUImageFilter;
.super Ljava/lang/Object;
.source "GPUImageFilter.java"


# static fields
.field public static final NO_FILTER_FRAGMENT_SHADER:Ljava/lang/String; = "varying highp vec2 textureCoordinate;\n \nuniform sampler2D inputImageTexture;\n \nvoid main()\n{\n     gl_FragColor = texture2D(inputImageTexture, textureCoordinate);\n}"

.field public static final NO_FILTER_VERTEX_SHADER:Ljava/lang/String; = "attribute vec4 position;\nattribute vec4 inputTextureCoordinate;\n \nvarying vec2 textureCoordinate;\n \nvoid main()\n{\n    gl_Position = position;\n    textureCoordinate = inputTextureCoordinate.xy;\n}"

.field public static final OES_VERTEX_SHADER:Ljava/lang/String; = "attribute vec4 position;\nattribute vec4 inputTextureCoordinate;\n \nvarying vec2 textureCoordinate;\nuniform mat4 matrix;\nuniform mat4 positionMatrix;\n \nvoid main()\n{\n    gl_Position = positionMatrix*position;\n    textureCoordinate = (matrix*inputTextureCoordinate).xy;\n}"


# instance fields
.field private TAG:Ljava/lang/String;

.field private final mFragmentShader:Ljava/lang/String;

.field protected mGLAttribPosition:I

.field protected mGLAttribTextureCoordinate:I

.field protected mGLProgId:I

.field protected mGLUniformTexture:I

.field private mIsInitialized:Z

.field private mOutputHeight:I

.field private mOutputWidth:I

.field private final mRunOnDraw:Ljava/util/LinkedList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/LinkedList<",
            "Ljava/lang/Runnable;",
            ">;"
        }
    .end annotation
.end field

.field private final mVertexShader:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 2

    const-string v0, "attribute vec4 position;\nattribute vec4 inputTextureCoordinate;\n \nvarying vec2 textureCoordinate;\n \nvoid main()\n{\n    gl_Position = position;\n    textureCoordinate = inputTextureCoordinate.xy;\n}"

    const-string v1, "varying highp vec2 textureCoordinate;\n \nuniform sampler2D inputImageTexture;\n \nvoid main()\n{\n     gl_FragColor = texture2D(inputImageTexture, textureCoordinate);\n}"

    .line 83
    invoke-direct {p0, v0, v1}, Lcom/android/camera/uvfilter/filters/GPUImageFilter;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 92
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, "GPUImageFilter"

    .line 80
    iput-object v0, p0, Lcom/android/camera/uvfilter/filters/GPUImageFilter;->TAG:Ljava/lang/String;

    .line 93
    new-instance v0, Ljava/util/LinkedList;

    invoke-direct {v0}, Ljava/util/LinkedList;-><init>()V

    iput-object v0, p0, Lcom/android/camera/uvfilter/filters/GPUImageFilter;->mRunOnDraw:Ljava/util/LinkedList;

    .line 94
    iput-object p2, p0, Lcom/android/camera/uvfilter/filters/GPUImageFilter;->mVertexShader:Ljava/lang/String;

    .line 95
    invoke-static {p1, p3}, Lcom/android/camera/uvfilter/util/ReadFileUtil;->readTextFileFromRawResource(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/android/camera/uvfilter/filters/GPUImageFilter;->mFragmentShader:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 86
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, "GPUImageFilter"

    .line 80
    iput-object v0, p0, Lcom/android/camera/uvfilter/filters/GPUImageFilter;->TAG:Ljava/lang/String;

    .line 87
    new-instance v0, Ljava/util/LinkedList;

    invoke-direct {v0}, Ljava/util/LinkedList;-><init>()V

    iput-object v0, p0, Lcom/android/camera/uvfilter/filters/GPUImageFilter;->mRunOnDraw:Ljava/util/LinkedList;

    .line 88
    iput-object p1, p0, Lcom/android/camera/uvfilter/filters/GPUImageFilter;->mVertexShader:Ljava/lang/String;

    .line 89
    iput-object p2, p0, Lcom/android/camera/uvfilter/filters/GPUImageFilter;->mFragmentShader:Ljava/lang/String;

    return-void
.end method

.method public static convertStreamToString(Ljava/io/InputStream;)Ljava/lang/String;
    .locals 1

    .line 312
    new-instance v0, Ljava/util/Scanner;

    invoke-direct {v0, p0}, Ljava/util/Scanner;-><init>(Ljava/io/InputStream;)V

    const-string p0, "\\A"

    invoke-virtual {v0, p0}, Ljava/util/Scanner;->useDelimiter(Ljava/lang/String;)Ljava/util/Scanner;

    move-result-object p0

    .line 313
    invoke-virtual {p0}, Ljava/util/Scanner;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Ljava/util/Scanner;->next()Ljava/lang/String;

    move-result-object p0

    goto :goto_0

    :cond_0
    const-string p0, ""

    :goto_0
    return-object p0
.end method

.method public static loadShader(Ljava/lang/String;Landroid/content/Context;)Ljava/lang/String;
    .locals 0

    .line 298
    :try_start_0
    invoke-virtual {p1}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object p1

    .line 299
    invoke-virtual {p1, p0}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p0

    .line 301
    invoke-static {p0}, Lcom/android/camera/uvfilter/filters/GPUImageFilter;->convertStreamToString(Ljava/io/InputStream;)Ljava/lang/String;

    move-result-object p1

    .line 302
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p1

    :catch_0
    move-exception p0

    .line 305
    invoke-virtual {p0}, Ljava/lang/Exception;->printStackTrace()V

    const-string p0, ""

    return-object p0
.end method


# virtual methods
.method public final destroy()V
    .locals 1

    const/4 v0, 0x0

    .line 121
    iput-boolean v0, p0, Lcom/android/camera/uvfilter/filters/GPUImageFilter;->mIsInitialized:Z

    .line 122
    iget v0, p0, Lcom/android/camera/uvfilter/filters/GPUImageFilter;->mGLProgId:I

    invoke-static {v0}, Landroid/opengl/GLES20;->glDeleteProgram(I)V

    .line 123
    invoke-virtual {p0}, Lcom/android/camera/uvfilter/filters/GPUImageFilter;->onDestroy()V

    return-void
.end method

.method public getAttribPosition()I
    .locals 0

    .line 192
    iget p0, p0, Lcom/android/camera/uvfilter/filters/GPUImageFilter;->mGLAttribPosition:I

    return p0
.end method

.method public getAttribTextureCoordinate()I
    .locals 0

    .line 196
    iget p0, p0, Lcom/android/camera/uvfilter/filters/GPUImageFilter;->mGLAttribTextureCoordinate:I

    return p0
.end method

.method public getMatrix()[F
    .locals 0

    .line 0
    const/4 p0, 0x0

    return-object p0
.end method

.method public getOutputHeight()I
    .locals 0

    .line 184
    iget p0, p0, Lcom/android/camera/uvfilter/filters/GPUImageFilter;->mOutputHeight:I

    return p0
.end method

.method public getOutputWidth()I
    .locals 0

    .line 180
    iget p0, p0, Lcom/android/camera/uvfilter/filters/GPUImageFilter;->mOutputWidth:I

    return p0
.end method

.method public getPositionMatrix()[F
    .locals 0

    .line 0
    const/4 p0, 0x0

    return-object p0
.end method

.method public getProgram()I
    .locals 0

    .line 188
    iget p0, p0, Lcom/android/camera/uvfilter/filters/GPUImageFilter;->mGLProgId:I

    return p0
.end method

.method public getUniformTexture()I
    .locals 0

    .line 200
    iget p0, p0, Lcom/android/camera/uvfilter/filters/GPUImageFilter;->mGLUniformTexture:I

    return p0
.end method

.method public final init()V
    .locals 1

    .line 99
    invoke-virtual {p0}, Lcom/android/camera/uvfilter/filters/GPUImageFilter;->onInit()V

    const/4 v0, 0x1

    .line 100
    iput-boolean v0, p0, Lcom/android/camera/uvfilter/filters/GPUImageFilter;->mIsInitialized:Z

    .line 101
    invoke-virtual {p0}, Lcom/android/camera/uvfilter/filters/GPUImageFilter;->onInitialized()V

    return-void
.end method

.method public isInitialized()Z
    .locals 0

    .line 176
    iget-boolean p0, p0, Lcom/android/camera/uvfilter/filters/GPUImageFilter;->mIsInitialized:Z

    return p0
.end method

.method public onDestroy()V
    .locals 0

    .line 0
    return-void
.end method

.method public onDraw([ILjava/nio/FloatBuffer;Ljava/nio/FloatBuffer;)V
    .locals 7

    .line 136
    iget v0, p0, Lcom/android/camera/uvfilter/filters/GPUImageFilter;->mGLProgId:I

    invoke-static {v0}, Landroid/opengl/GLES20;->glUseProgram(I)V

    .line 137
    invoke-virtual {p0}, Lcom/android/camera/uvfilter/filters/GPUImageFilter;->runPendingOnDrawTasks()V

    .line 138
    iget-boolean v0, p0, Lcom/android/camera/uvfilter/filters/GPUImageFilter;->mIsInitialized:Z

    if-nez v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x0

    .line 142
    invoke-virtual {p2, v0}, Ljava/nio/FloatBuffer;->position(I)Ljava/nio/Buffer;

    .line 143
    iget v1, p0, Lcom/android/camera/uvfilter/filters/GPUImageFilter;->mGLAttribPosition:I

    const/4 v2, 0x2

    const/16 v3, 0x1406

    const/4 v4, 0x0

    const/4 v5, 0x0

    move-object v6, p2

    invoke-static/range {v1 .. v6}, Landroid/opengl/GLES20;->glVertexAttribPointer(IIIZILjava/nio/Buffer;)V

    .line 144
    iget p2, p0, Lcom/android/camera/uvfilter/filters/GPUImageFilter;->mGLAttribPosition:I

    invoke-static {p2}, Landroid/opengl/GLES20;->glEnableVertexAttribArray(I)V

    .line 145
    invoke-virtual {p3, v0}, Ljava/nio/FloatBuffer;->position(I)Ljava/nio/Buffer;

    .line 146
    iget v1, p0, Lcom/android/camera/uvfilter/filters/GPUImageFilter;->mGLAttribTextureCoordinate:I

    move-object v6, p3

    invoke-static/range {v1 .. v6}, Landroid/opengl/GLES20;->glVertexAttribPointer(IIIZILjava/nio/Buffer;)V

    .line 148
    iget p2, p0, Lcom/android/camera/uvfilter/filters/GPUImageFilter;->mGLAttribTextureCoordinate:I

    invoke-static {p2}, Landroid/opengl/GLES20;->glEnableVertexAttribArray(I)V

    const/4 p2, 0x0

    .line 150
    invoke-virtual {p0, p1, p2}, Lcom/android/camera/uvfilter/filters/GPUImageFilter;->onDrawArraysPre([I[F)V

    const/4 p1, 0x5

    const/4 p2, 0x4

    .line 151
    invoke-static {p1, v0, p2}, Landroid/opengl/GLES20;->glDrawArrays(III)V

    .line 152
    iget p1, p0, Lcom/android/camera/uvfilter/filters/GPUImageFilter;->mGLAttribPosition:I

    invoke-static {p1}, Landroid/opengl/GLES20;->glDisableVertexAttribArray(I)V

    .line 153
    iget p0, p0, Lcom/android/camera/uvfilter/filters/GPUImageFilter;->mGLAttribTextureCoordinate:I

    invoke-static {p0}, Landroid/opengl/GLES20;->glDisableVertexAttribArray(I)V

    return-void
.end method

.method public onDrawArraysPre([I[F)V
    .locals 2

    if-eqz p1, :cond_0

    const/4 p2, 0x0

    .line 162
    aget v0, p1, p2

    const/4 v1, -0x1

    if-eq v0, v1, :cond_0

    const v0, 0x84c0

    .line 163
    invoke-static {v0}, Landroid/opengl/GLES20;->glActiveTexture(I)V

    const/16 v0, 0xde1

    .line 164
    aget p1, p1, p2

    invoke-static {v0, p1}, Landroid/opengl/GLES20;->glBindTexture(II)V

    .line 165
    iget p0, p0, Lcom/android/camera/uvfilter/filters/GPUImageFilter;->mGLUniformTexture:I

    invoke-static {p0, p2}, Landroid/opengl/GLES20;->glUniform1i(II)V

    :cond_0
    return-void
.end method

.method public onInit()V
    .locals 2

    .line 105
    iget-object v0, p0, Lcom/android/camera/uvfilter/filters/GPUImageFilter;->mVertexShader:Ljava/lang/String;

    iget-object v1, p0, Lcom/android/camera/uvfilter/filters/GPUImageFilter;->mFragmentShader:Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/android/camera/uvfilter/util/OpenGlUtils;->loadProgram(Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/android/camera/uvfilter/filters/GPUImageFilter;->mGLProgId:I

    const-string v1, "position"

    .line 106
    invoke-static {v0, v1}, Landroid/opengl/GLES20;->glGetAttribLocation(ILjava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/android/camera/uvfilter/filters/GPUImageFilter;->mGLAttribPosition:I

    .line 107
    iget v0, p0, Lcom/android/camera/uvfilter/filters/GPUImageFilter;->mGLProgId:I

    const-string v1, "inputImageTexture"

    invoke-static {v0, v1}, Landroid/opengl/GLES20;->glGetUniformLocation(ILjava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/android/camera/uvfilter/filters/GPUImageFilter;->mGLUniformTexture:I

    .line 108
    iget v0, p0, Lcom/android/camera/uvfilter/filters/GPUImageFilter;->mGLProgId:I

    const-string v1, "inputTextureCoordinate"

    invoke-static {v0, v1}, Landroid/opengl/GLES20;->glGetAttribLocation(ILjava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/android/camera/uvfilter/filters/GPUImageFilter;->mGLAttribTextureCoordinate:I

    const/4 v0, 0x1

    .line 110
    iput-boolean v0, p0, Lcom/android/camera/uvfilter/filters/GPUImageFilter;->mIsInitialized:Z

    return-void
.end method

.method public onInitialized()V
    .locals 0

    .line 0
    return-void
.end method

.method public onOutputSizeChanged(II)V
    .locals 0

    .line 130
    iput p1, p0, Lcom/android/camera/uvfilter/filters/GPUImageFilter;->mOutputWidth:I

    .line 131
    iput p2, p0, Lcom/android/camera/uvfilter/filters/GPUImageFilter;->mOutputHeight:I

    return-void
.end method

.method protected runPendingOnDrawTasks()V
    .locals 1

    .line 170
    :goto_0
    iget-object v0, p0, Lcom/android/camera/uvfilter/filters/GPUImageFilter;->mRunOnDraw:Ljava/util/LinkedList;

    invoke-virtual {v0}, Ljava/util/LinkedList;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    .line 171
    iget-object v0, p0, Lcom/android/camera/uvfilter/filters/GPUImageFilter;->mRunOnDraw:Ljava/util/LinkedList;

    invoke-virtual {v0}, Ljava/util/LinkedList;->removeFirst()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Runnable;

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public setBitmap(Landroid/graphics/Bitmap;)V
    .locals 0

    .line 0
    return-void
.end method

.method public setMatrix([F)V
    .locals 0

    .line 0
    return-void
.end method

.method public setPositionMatrix([F)V
    .locals 0

    .line 0
    return-void
.end method
