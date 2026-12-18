.class public Lcom/android/camera/deepportrait/CamRenderTexture;
.super Ljava/lang/Object;
.source "CamRenderTexture.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/camera/deepportrait/CamRenderTexture$BlurType;
    }
.end annotation


# instance fields
.field mFBO:[I

.field mRBO:[I

.field mTextureHandle:[I


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 35
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public createTextures(IIIIILcom/android/camera/deepportrait/CamRenderTexture$BlurType;)V
    .locals 29

    move-object/from16 v0, p0

    move/from16 v10, p5

    add-int/lit8 v1, v10, 0x3

    .line 57
    new-array v1, v1, [I

    iput-object v1, v0, Lcom/android/camera/deepportrait/CamRenderTexture;->mTextureHandle:[I

    .line 58
    new-array v2, v10, [I

    iput-object v2, v0, Lcom/android/camera/deepportrait/CamRenderTexture;->mFBO:[I

    .line 59
    new-array v2, v10, [I

    iput-object v2, v0, Lcom/android/camera/deepportrait/CamRenderTexture;->mRBO:[I

    .line 60
    array-length v2, v1

    const/4 v11, 0x0

    invoke-static {v2, v1, v11}, Landroid/opengl/GLES30;->glGenTextures(I[II)V

    .line 63
    iget-object v1, v0, Lcom/android/camera/deepportrait/CamRenderTexture;->mTextureHandle:[I

    aget v1, v1, v11

    const/16 v12, 0xde1

    invoke-static {v12, v1}, Landroid/opengl/GLES30;->glBindTexture(II)V

    const/16 v13, 0x2801

    const/16 v14, 0x2601

    .line 64
    invoke-static {v12, v13, v14}, Landroid/opengl/GLES30;->glTexParameteri(III)V

    const/16 v15, 0x2800

    .line 65
    invoke-static {v12, v15, v14}, Landroid/opengl/GLES30;->glTexParameteri(III)V

    const/16 v9, 0x2802

    const v8, 0x812f

    .line 66
    invoke-static {v12, v9, v8}, Landroid/opengl/GLES30;->glTexParameteri(III)V

    const/16 v7, 0x2803

    .line 67
    invoke-static {v12, v7, v8}, Landroid/opengl/GLES30;->glTexParameteri(III)V

    const/16 v1, 0xde1

    const/4 v2, 0x0

    const/16 v3, 0x1909

    const/4 v6, 0x0

    const/16 v16, 0x1909

    const/16 v17, 0x1401

    const/16 v18, 0x0

    move/from16 v4, p1

    move/from16 v5, p2

    move v11, v7

    move/from16 v7, v16

    move v11, v8

    move/from16 v8, v17

    move-object/from16 v9, v18

    .line 68
    invoke-static/range {v1 .. v9}, Landroid/opengl/GLES30;->glTexImage2D(IIIIIIIILjava/nio/Buffer;)V

    .line 72
    iget-object v1, v0, Lcom/android/camera/deepportrait/CamRenderTexture;->mTextureHandle:[I

    const/4 v2, 0x1

    aget v1, v1, v2

    invoke-static {v12, v1}, Landroid/opengl/GLES30;->glBindTexture(II)V

    .line 73
    invoke-static {v12, v13, v14}, Landroid/opengl/GLES30;->glTexParameteri(III)V

    .line 74
    invoke-static {v12, v15, v14}, Landroid/opengl/GLES30;->glTexParameteri(III)V

    const/16 v1, 0x2802

    .line 75
    invoke-static {v12, v1, v11}, Landroid/opengl/GLES30;->glTexParameteri(III)V

    const/16 v3, 0x2803

    .line 76
    invoke-static {v12, v3, v11}, Landroid/opengl/GLES30;->glTexParameteri(III)V

    const/16 v20, 0xde1

    const/16 v21, 0x0

    const/16 v22, 0x190a

    .line 77
    div-int/lit8 v23, p1, 0x2

    div-int/lit8 v24, p2, 0x2

    const/16 v25, 0x0

    const/16 v26, 0x190a

    const/16 v27, 0x1401

    const/16 v28, 0x0

    invoke-static/range {v20 .. v28}, Landroid/opengl/GLES30;->glTexImage2D(IIIIIIIILjava/nio/Buffer;)V

    .line 81
    iget-object v3, v0, Lcom/android/camera/deepportrait/CamRenderTexture;->mTextureHandle:[I

    const/4 v4, 0x2

    aget v3, v3, v4

    invoke-static {v12, v3}, Landroid/opengl/GLES30;->glBindTexture(II)V

    const/16 v3, 0x2600

    .line 82
    invoke-static {v12, v13, v3}, Landroid/opengl/GLES30;->glTexParameteri(III)V

    .line 83
    invoke-static {v12, v15, v3}, Landroid/opengl/GLES30;->glTexParameteri(III)V

    const/16 v22, 0x1909

    const/16 v26, 0x1909

    move/from16 v23, p3

    move/from16 v24, p4

    .line 84
    invoke-static/range {v20 .. v28}, Landroid/opengl/GLES30;->glTexImage2D(IIIIIIIILjava/nio/Buffer;)V

    .line 88
    iget-object v3, v0, Lcom/android/camera/deepportrait/CamRenderTexture;->mFBO:[I

    const/4 v4, 0x0

    invoke-static {v10, v3, v4}, Landroid/opengl/GLES30;->glGenFramebuffers(I[II)V

    :goto_0
    if-ge v4, v10, :cond_1

    .line 92
    sget-object v3, Lcom/android/camera/deepportrait/CamRenderTexture$BlurType;->BlurTypeGaussianPyramid:Lcom/android/camera/deepportrait/CamRenderTexture$BlurType;

    move-object/from16 v5, p6

    if-ne v5, v3, :cond_0

    add-int/lit8 v3, v4, 0x1

    goto :goto_1

    :cond_0
    move v3, v2

    .line 93
    :goto_1
    iget-object v6, v0, Lcom/android/camera/deepportrait/CamRenderTexture;->mTextureHandle:[I

    add-int/lit8 v7, v4, 0x3

    aget v6, v6, v7

    invoke-static {v12, v6}, Landroid/opengl/GLES30;->glBindTexture(II)V

    .line 94
    invoke-static {v12, v13, v14}, Landroid/opengl/GLES30;->glTexParameteri(III)V

    .line 95
    invoke-static {v12, v15, v14}, Landroid/opengl/GLES30;->glTexParameteri(III)V

    .line 96
    invoke-static {v12, v1, v11}, Landroid/opengl/GLES30;->glTexParameteri(III)V

    const/16 v6, 0x2803

    .line 97
    invoke-static {v12, v6, v11}, Landroid/opengl/GLES30;->glTexParameteri(III)V

    const/16 v16, 0xde1

    const/16 v17, 0x0

    const/16 v18, 0x1907

    .line 98
    div-int v19, p1, v3

    div-int v20, p2, v3

    const/16 v21, 0x0

    const/16 v22, 0x1907

    const/16 v23, 0x1401

    const/16 v24, 0x0

    invoke-static/range {v16 .. v24}, Landroid/opengl/GLES30;->glTexImage2D(IIIIIIIILjava/nio/Buffer;)V

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method public deleteTextures()V
    .locals 3

    .line 110
    iget-object v0, p0, Lcom/android/camera/deepportrait/CamRenderTexture;->mTextureHandle:[I

    array-length v1, v0

    const/4 v2, 0x0

    invoke-static {v1, v0, v2}, Landroid/opengl/GLES30;->glDeleteTextures(I[II)V

    .line 111
    iget-object p0, p0, Lcom/android/camera/deepportrait/CamRenderTexture;->mFBO:[I

    array-length v0, p0

    invoke-static {v0, p0, v2}, Landroid/opengl/GLES30;->glDeleteFramebuffers(I[II)V

    return-void
.end method

.method public getInCTex()I
    .locals 1

    .line 48
    iget-object p0, p0, Lcom/android/camera/deepportrait/CamRenderTexture;->mTextureHandle:[I

    const/4 v0, 0x1

    aget p0, p0, v0

    return p0
.end method

.method public getInRGBFBO(I)I
    .locals 0

    .line 51
    iget-object p0, p0, Lcom/android/camera/deepportrait/CamRenderTexture;->mFBO:[I

    aget p0, p0, p1

    return p0
.end method

.method public getInRGBRBO(I)I
    .locals 0

    .line 52
    iget-object p0, p0, Lcom/android/camera/deepportrait/CamRenderTexture;->mRBO:[I

    aget p0, p0, p1

    return p0
.end method

.method public getInRGBTex(I)I
    .locals 0

    .line 50
    iget-object p0, p0, Lcom/android/camera/deepportrait/CamRenderTexture;->mTextureHandle:[I

    add-int/lit8 p1, p1, 0x3

    aget p0, p0, p1

    return p0
.end method

.method public getInYTex()I
    .locals 1

    .line 47
    iget-object p0, p0, Lcom/android/camera/deepportrait/CamRenderTexture;->mTextureHandle:[I

    const/4 v0, 0x0

    aget p0, p0, v0

    return p0
.end method

.method public getMaskTex()I
    .locals 1

    .line 49
    iget-object p0, p0, Lcom/android/camera/deepportrait/CamRenderTexture;->mTextureHandle:[I

    const/4 v0, 0x2

    aget p0, p0, v0

    return p0
.end method
