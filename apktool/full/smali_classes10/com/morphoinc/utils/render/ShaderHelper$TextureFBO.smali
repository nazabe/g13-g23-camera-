.class public Lcom/morphoinc/utils/render/ShaderHelper$TextureFBO;
.super Ljava/lang/Object;
.source "ShaderHelper.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/morphoinc/utils/render/ShaderHelper;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "TextureFBO"
.end annotation


# instance fields
.field public final mFrameBuffer:[I

.field public final mHeight:I

.field public final mTexture:[I

.field public final mWidth:I


# direct methods
.method public constructor <init>(II)V
    .locals 13
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "w",
            "h"
        }
    .end annotation

    .line 258
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    new-array v1, v0, [I

    .line 255
    iput-object v1, p0, Lcom/morphoinc/utils/render/ShaderHelper$TextureFBO;->mFrameBuffer:[I

    new-array v2, v0, [I

    .line 256
    iput-object v2, p0, Lcom/morphoinc/utils/render/ShaderHelper$TextureFBO;->mTexture:[I

    .line 259
    iput p1, p0, Lcom/morphoinc/utils/render/ShaderHelper$TextureFBO;->mWidth:I

    .line 260
    iput p2, p0, Lcom/morphoinc/utils/render/ShaderHelper$TextureFBO;->mHeight:I

    const/4 p0, 0x0

    .line 262
    invoke-static {v0, v1, p0}, Landroid/opengl/GLES20;->glGenFramebuffers(I[II)V

    .line 265
    invoke-static {v0, v2, p0}, Landroid/opengl/GLES20;->glGenTextures(I[II)V

    aget v0, v2, p0

    const/16 v3, 0xde1

    .line 266
    invoke-static {v3, v0}, Landroid/opengl/GLES20;->glBindTexture(II)V

    const/16 v4, 0xde1

    const/4 v5, 0x0

    const/16 v6, 0x1908

    const/4 v9, 0x0

    const/16 v10, 0x1908

    const/16 v11, 0x1401

    const/4 v12, 0x0

    move v7, p1

    move v8, p2

    .line 269
    invoke-static/range {v4 .. v12}, Landroid/opengl/GLES20;->glTexImage2D(IIIIIIIILjava/nio/Buffer;)V

    const/16 p1, 0x2802

    const p2, 0x812f

    .line 272
    invoke-static {v3, p1, p2}, Landroid/opengl/GLES20;->glTexParameteri(III)V

    const/16 p1, 0x2803

    .line 273
    invoke-static {v3, p1, p2}, Landroid/opengl/GLES20;->glTexParameteri(III)V

    const/16 p1, 0x2800

    const/16 p2, 0x2601

    .line 274
    invoke-static {v3, p1, p2}, Landroid/opengl/GLES20;->glTexParameteri(III)V

    const/16 p1, 0x2801

    .line 275
    invoke-static {v3, p1, p2}, Landroid/opengl/GLES20;->glTexParameteri(III)V

    .line 277
    invoke-static {v3, p0}, Landroid/opengl/GLES20;->glBindTexture(II)V

    aget p1, v1, p0

    const p2, 0x8d40

    .line 279
    invoke-static {p2, p1}, Landroid/opengl/GLES20;->glBindFramebuffer(II)V

    const p1, 0x8ce0

    aget v0, v2, p0

    .line 282
    invoke-static {p2, p1, v3, v0, p0}, Landroid/opengl/GLES20;->glFramebufferTexture2D(IIIII)V

    .line 284
    invoke-static {p2, p0}, Landroid/opengl/GLES20;->glBindFramebuffer(II)V

    return-void
.end method


# virtual methods
.method public release()V
    .locals 3

    .line 288
    iget-object v0, p0, Lcom/morphoinc/utils/render/ShaderHelper$TextureFBO;->mFrameBuffer:[I

    const/4 v1, 0x1

    const/4 v2, 0x0

    invoke-static {v1, v0, v2}, Landroid/opengl/GLES20;->glDeleteFramebuffers(I[II)V

    .line 289
    iget-object p0, p0, Lcom/morphoinc/utils/render/ShaderHelper$TextureFBO;->mTexture:[I

    invoke-static {v1, p0, v2}, Landroid/opengl/GLES20;->glDeleteTextures(I[II)V

    return-void
.end method
