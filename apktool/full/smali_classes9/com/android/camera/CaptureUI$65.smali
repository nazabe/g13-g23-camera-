.class Lcom/android/camera/CaptureUI$65;
.super Ljava/lang/Object;
.source "CaptureUI.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/CaptureUI;->setTransformMatrix()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/camera/CaptureUI;


# direct methods
.method constructor <init>(Lcom/android/camera/CaptureUI;)V
    .locals 0

    .line 4285
    iput-object p1, p0, Lcom/android/camera/CaptureUI$65;->this$0:Lcom/android/camera/CaptureUI;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 14

    .line 4288
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "setTransformMatrix mPreviewWidth = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/camera/CaptureUI$65;->this$0:Lcom/android/camera/CaptureUI;

    invoke-static {v1}, Lcom/android/camera/CaptureUI;->access$4000(Lcom/android/camera/CaptureUI;)I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ";mPreviewHeight = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/camera/CaptureUI$65;->this$0:Lcom/android/camera/CaptureUI;

    invoke-static {v1}, Lcom/android/camera/CaptureUI;->access$4100(Lcom/android/camera/CaptureUI;)I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "CAM_CaptureUI"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 4289
    iget-object v0, p0, Lcom/android/camera/CaptureUI$65;->this$0:Lcom/android/camera/CaptureUI;

    invoke-static {v0}, Lcom/android/camera/CaptureUI;->access$4000(Lcom/android/camera/CaptureUI;)I

    move-result v0

    int-to-float v0, v0

    iget-object v1, p0, Lcom/android/camera/CaptureUI$65;->this$0:Lcom/android/camera/CaptureUI;

    invoke-static {v1}, Lcom/android/camera/CaptureUI;->access$4100(Lcom/android/camera/CaptureUI;)I

    move-result v1

    int-to-float v1, v1

    div-float/2addr v0, v1

    .line 4291
    iget-object v1, p0, Lcom/android/camera/CaptureUI$65;->this$0:Lcom/android/camera/CaptureUI;

    invoke-virtual {v1, v0}, Lcom/android/camera/CaptureUI;->getTopBarMargin(F)I

    move-result v1

    .line 4292
    iget-object v2, p0, Lcom/android/camera/CaptureUI$65;->this$0:Lcom/android/camera/CaptureUI;

    invoke-static {v2}, Lcom/android/camera/CaptureUI;->access$300(Lcom/android/camera/CaptureUI;)Lcom/android/camera/CameraActivity;

    move-result-object v2

    invoke-static {v2}, Lcom/android/camera/util/CameraUtil;->isCameraInFloatWindow(Landroid/content/Context;)Z

    move-result v2

    .line 4293
    iget-object v3, p0, Lcom/android/camera/CaptureUI$65;->this$0:Lcom/android/camera/CaptureUI;

    invoke-static {v3}, Lcom/android/camera/CaptureUI;->access$300(Lcom/android/camera/CaptureUI;)Lcom/android/camera/CameraActivity;

    move-result-object v3

    invoke-virtual {v3}, Lcom/android/camera/CameraActivity;->isCaptureIntent()Z

    move-result v3

    if-eqz v3, :cond_0

    if-eqz v2, :cond_0

    .line 4294
    iget-object v1, p0, Lcom/android/camera/CaptureUI$65;->this$0:Lcom/android/camera/CaptureUI;

    invoke-static {v1, v0}, Lcom/android/camera/CaptureUI;->access$4200(Lcom/android/camera/CaptureUI;F)V

    .line 4295
    iget-object v1, p0, Lcom/android/camera/CaptureUI$65;->this$0:Lcom/android/camera/CaptureUI;

    invoke-static {v1}, Lcom/android/camera/CaptureUI;->access$4300(Lcom/android/camera/CaptureUI;)I

    move-result v1

    .line 4297
    :cond_0
    iget-object v3, p0, Lcom/android/camera/CaptureUI$65;->this$0:Lcom/android/camera/CaptureUI;

    invoke-static {v3}, Lcom/android/camera/CaptureUI;->access$4600(Lcom/android/camera/CaptureUI;)Landroid/graphics/Matrix;

    move-result-object v3

    iget-object v4, p0, Lcom/android/camera/CaptureUI$65;->this$0:Lcom/android/camera/CaptureUI;

    invoke-static {v4}, Lcom/android/camera/CaptureUI;->access$4400(Lcom/android/camera/CaptureUI;)F

    move-result v4

    iget-object v5, p0, Lcom/android/camera/CaptureUI$65;->this$0:Lcom/android/camera/CaptureUI;

    invoke-static {v5}, Lcom/android/camera/CaptureUI;->access$4500(Lcom/android/camera/CaptureUI;)F

    move-result v5

    invoke-virtual {v3, v4, v5}, Landroid/graphics/Matrix;->setScale(FF)V

    .line 4298
    iget-object v3, p0, Lcom/android/camera/CaptureUI$65;->this$0:Lcom/android/camera/CaptureUI;

    invoke-static {v3}, Lcom/android/camera/CaptureUI;->access$4700(Lcom/android/camera/CaptureUI;)F

    move-result v3

    float-to-int v3, v3

    .line 4299
    iget-object v4, p0, Lcom/android/camera/CaptureUI$65;->this$0:Lcom/android/camera/CaptureUI;

    invoke-static {v4}, Lcom/android/camera/CaptureUI;->access$4800(Lcom/android/camera/CaptureUI;)F

    move-result v4

    float-to-int v4, v4

    .line 4301
    iget-object v5, p0, Lcom/android/camera/CaptureUI$65;->this$0:Lcom/android/camera/CaptureUI;

    invoke-static {v5}, Lcom/android/camera/CaptureUI;->access$300(Lcom/android/camera/CaptureUI;)Lcom/android/camera/CameraActivity;

    move-result-object v5

    invoke-virtual {v5}, Lcom/android/camera/CameraActivity;->isCaptureIntent()Z

    move-result v5

    const/4 v6, 0x0

    if-eqz v5, :cond_5

    if-eqz v2, :cond_5

    .line 4302
    iget-object v5, p0, Lcom/android/camera/CaptureUI$65;->this$0:Lcom/android/camera/CaptureUI;

    invoke-static {v5}, Lcom/android/camera/CaptureUI;->access$300(Lcom/android/camera/CaptureUI;)Lcom/android/camera/CameraActivity;

    move-result-object v5

    invoke-static {v5}, Lcom/android/camera/util/CameraUtil;->getDisplayRotationFromId0(Landroid/content/Context;)I

    move-result v5

    const/16 v7, 0x10e

    const/16 v8, 0x5a

    if-eq v5, v8, :cond_1

    const/16 v9, 0xb4

    if-eq v5, v9, :cond_1

    if-ne v5, v7, :cond_2

    .line 4304
    :cond_1
    iget-object v9, p0, Lcom/android/camera/CaptureUI$65;->this$0:Lcom/android/camera/CaptureUI;

    invoke-static {v9}, Lcom/android/camera/CaptureUI;->access$4600(Lcom/android/camera/CaptureUI;)Landroid/graphics/Matrix;

    move-result-object v9

    int-to-float v10, v5

    iget-object v11, p0, Lcom/android/camera/CaptureUI$65;->this$0:Lcom/android/camera/CaptureUI;

    invoke-static {v11}, Lcom/android/camera/CaptureUI;->access$4700(Lcom/android/camera/CaptureUI;)F

    move-result v11

    const/high16 v12, 0x40000000    # 2.0f

    div-float/2addr v11, v12

    iget-object v13, p0, Lcom/android/camera/CaptureUI$65;->this$0:Lcom/android/camera/CaptureUI;

    invoke-static {v13}, Lcom/android/camera/CaptureUI;->access$4800(Lcom/android/camera/CaptureUI;)F

    move-result v13

    div-float/2addr v13, v12

    invoke-virtual {v9, v10, v11, v13}, Landroid/graphics/Matrix;->postRotate(FFF)Z

    :cond_2
    if-eq v5, v8, :cond_4

    if-ne v5, v7, :cond_3

    goto :goto_0

    :cond_3
    move v5, v1

    goto :goto_1

    .line 4307
    :cond_4
    :goto_0
    iget-object v3, p0, Lcom/android/camera/CaptureUI$65;->this$0:Lcom/android/camera/CaptureUI;

    invoke-static {v3}, Lcom/android/camera/CaptureUI;->access$4800(Lcom/android/camera/CaptureUI;)F

    move-result v3

    float-to-int v3, v3

    .line 4308
    iget-object v4, p0, Lcom/android/camera/CaptureUI$65;->this$0:Lcom/android/camera/CaptureUI;

    invoke-static {v4}, Lcom/android/camera/CaptureUI;->access$4700(Lcom/android/camera/CaptureUI;)F

    move-result v4

    float-to-int v4, v4

    .line 4309
    iget-object v5, p0, Lcom/android/camera/CaptureUI$65;->this$0:Lcom/android/camera/CaptureUI;

    invoke-static {v5}, Lcom/android/camera/CaptureUI;->access$4800(Lcom/android/camera/CaptureUI;)F

    move-result v5

    float-to-int v5, v5

    div-int/lit8 v5, v5, 0x2

    iget-object v7, p0, Lcom/android/camera/CaptureUI$65;->this$0:Lcom/android/camera/CaptureUI;

    invoke-static {v7}, Lcom/android/camera/CaptureUI;->access$4700(Lcom/android/camera/CaptureUI;)F

    move-result v7

    float-to-int v7, v7

    div-int/lit8 v7, v7, 0x2

    sub-int/2addr v5, v7

    sub-int v5, v1, v5

    .line 4311
    :goto_1
    iget-object v7, p0, Lcom/android/camera/CaptureUI$65;->this$0:Lcom/android/camera/CaptureUI;

    invoke-static {v7}, Lcom/android/camera/CaptureUI;->access$4600(Lcom/android/camera/CaptureUI;)Landroid/graphics/Matrix;

    move-result-object v7

    iget-object v8, p0, Lcom/android/camera/CaptureUI$65;->this$0:Lcom/android/camera/CaptureUI;

    invoke-static {v8}, Lcom/android/camera/CaptureUI;->access$4900(Lcom/android/camera/CaptureUI;)F

    move-result v8

    invoke-virtual {v7, v8, v6}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    goto :goto_2

    :cond_5
    move v5, v1

    .line 4313
    :goto_2
    iget-object v7, p0, Lcom/android/camera/CaptureUI$65;->this$0:Lcom/android/camera/CaptureUI;

    invoke-static {v7}, Lcom/android/camera/CaptureUI;->access$4600(Lcom/android/camera/CaptureUI;)Landroid/graphics/Matrix;

    move-result-object v7

    int-to-float v5, v5

    invoke-virtual {v7, v6, v5}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    .line 4314
    iget-object v5, p0, Lcom/android/camera/CaptureUI$65;->this$0:Lcom/android/camera/CaptureUI;

    iget-object v5, v5, Lcom/android/camera/CaptureUI;->mRenderOverlay:Lcom/android/camera/ui/RenderOverlay;

    invoke-virtual {v5}, Landroid/widget/FrameLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v5

    check-cast v5, Landroid/widget/FrameLayout$LayoutParams;

    .line 4315
    iput v3, v5, Landroid/widget/FrameLayout$LayoutParams;->width:I

    .line 4316
    iput v4, v5, Landroid/widget/FrameLayout$LayoutParams;->height:I

    .line 4317
    iput v1, v5, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    .line 4318
    iget-object v3, p0, Lcom/android/camera/CaptureUI$65;->this$0:Lcom/android/camera/CaptureUI;

    invoke-static {v3}, Lcom/android/camera/CaptureUI;->access$5000(Lcom/android/camera/CaptureUI;)I

    move-result v3

    iput v3, v5, Landroid/widget/FrameLayout$LayoutParams;->bottomMargin:I

    .line 4320
    iget-object v3, p0, Lcom/android/camera/CaptureUI$65;->this$0:Lcom/android/camera/CaptureUI;

    iget-object v3, v3, Lcom/android/camera/CaptureUI;->mRenderOverlay:Lcom/android/camera/ui/RenderOverlay;

    invoke-virtual {v3, v5}, Landroid/widget/FrameLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 4323
    iget-object v3, p0, Lcom/android/camera/CaptureUI$65;->this$0:Lcom/android/camera/CaptureUI;

    invoke-static {v3}, Lcom/android/camera/CaptureUI;->access$700(Lcom/android/camera/CaptureUI;)Lcom/android/camera/ui/RoundTextureView;

    move-result-object v3

    iget-object v4, p0, Lcom/android/camera/CaptureUI$65;->this$0:Lcom/android/camera/CaptureUI;

    invoke-static {v4}, Lcom/android/camera/CaptureUI;->access$4600(Lcom/android/camera/CaptureUI;)Landroid/graphics/Matrix;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/view/TextureView;->setTransform(Landroid/graphics/Matrix;)V

    .line 4324
    iget-object v3, p0, Lcom/android/camera/CaptureUI$65;->this$0:Lcom/android/camera/CaptureUI;

    invoke-virtual {v3, v0, v1}, Lcom/android/camera/CaptureUI;->setFrontSoftLightViewPos(FI)V

    .line 4325
    iget-object v0, p0, Lcom/android/camera/CaptureUI$65;->this$0:Lcom/android/camera/CaptureUI;

    invoke-static {v0}, Lcom/android/camera/CaptureUI;->access$5100(Lcom/android/camera/CaptureUI;)Lcom/android/camera/ui/FaceView;

    move-result-object v0

    if-eqz v0, :cond_7

    .line 4326
    iget-object v0, p0, Lcom/android/camera/CaptureUI$65;->this$0:Lcom/android/camera/CaptureUI;

    invoke-static {v0}, Lcom/android/camera/CaptureUI;->access$300(Lcom/android/camera/CaptureUI;)Lcom/android/camera/CameraActivity;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->isCaptureIntent()Z

    move-result v0

    if-eqz v0, :cond_6

    if-eqz v2, :cond_6

    .line 4327
    iget-object p0, p0, Lcom/android/camera/CaptureUI$65;->this$0:Lcom/android/camera/CaptureUI;

    invoke-virtual {p0}, Lcom/android/camera/CaptureUI;->hideFaces()V

    return-void

    .line 4330
    :cond_6
    iget-object v0, p0, Lcom/android/camera/CaptureUI$65;->this$0:Lcom/android/camera/CaptureUI;

    invoke-static {v0}, Lcom/android/camera/CaptureUI;->access$5100(Lcom/android/camera/CaptureUI;)Lcom/android/camera/ui/FaceView;

    move-result-object v0

    iget-object v2, p0, Lcom/android/camera/CaptureUI$65;->this$0:Lcom/android/camera/CaptureUI;

    invoke-static {v2}, Lcom/android/camera/CaptureUI;->access$4700(Lcom/android/camera/CaptureUI;)F

    move-result v2

    float-to-int v2, v2

    iget-object v3, p0, Lcom/android/camera/CaptureUI$65;->this$0:Lcom/android/camera/CaptureUI;

    .line 4331
    invoke-static {v3}, Lcom/android/camera/CaptureUI;->access$4800(Lcom/android/camera/CaptureUI;)F

    move-result v3

    float-to-int v3, v3

    iget-object v4, p0, Lcom/android/camera/CaptureUI$65;->this$0:Lcom/android/camera/CaptureUI;

    invoke-static {v4}, Lcom/android/camera/CaptureUI;->access$5200(Lcom/android/camera/CaptureUI;)I

    move-result v4

    iget-object v5, p0, Lcom/android/camera/CaptureUI$65;->this$0:Lcom/android/camera/CaptureUI;

    invoke-static {v5}, Lcom/android/camera/CaptureUI;->access$5000(Lcom/android/camera/CaptureUI;)I

    move-result v5

    .line 4330
    invoke-virtual {v0, v2, v3, v4, v5}, Lcom/android/camera/ui/FaceView;->onSurfaceTextureSizeChanged(IIII)V

    .line 4333
    :cond_7
    iget-object v0, p0, Lcom/android/camera/CaptureUI$65;->this$0:Lcom/android/camera/CaptureUI;

    invoke-static {v0}, Lcom/android/camera/CaptureUI;->access$300(Lcom/android/camera/CaptureUI;)Lcom/android/camera/CameraActivity;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getRootView()Landroid/widget/FrameLayout;

    move-result-object v0

    const v2, 0x7f090168

    .line 4334
    invoke-virtual {v0, v2}, Landroid/widget/FrameLayout;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/view/TextureView;

    const/4 v3, 0x0

    if-eqz v2, :cond_8

    .line 4336
    iget-object v4, p0, Lcom/android/camera/CaptureUI$65;->this$0:Lcom/android/camera/CaptureUI;

    invoke-static {v4}, Lcom/android/camera/CaptureUI;->access$4600(Lcom/android/camera/CaptureUI;)Landroid/graphics/Matrix;

    move-result-object v4

    invoke-virtual {v2, v4}, Landroid/view/TextureView;->setTransform(Landroid/graphics/Matrix;)V

    .line 4338
    iget-object v2, p0, Lcom/android/camera/CaptureUI$65;->this$0:Lcom/android/camera/CaptureUI;

    invoke-static {v2}, Lcom/android/camera/CaptureUI;->access$300(Lcom/android/camera/CaptureUI;)Lcom/android/camera/CameraActivity;

    move-result-object v2

    invoke-virtual {v2}, Lcom/android/camera/CameraActivity;->getGLContainer()Landroid/widget/FrameLayout;

    move-result-object v2

    invoke-virtual {v2, v3}, Landroid/widget/FrameLayout;->setVisibility(I)V

    :cond_8
    const v2, 0x7f090165

    .line 4340
    invoke-virtual {v0, v2}, Landroid/widget/FrameLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/opengl/GLSurfaceView;

    if-eqz v0, :cond_9

    .line 4342
    invoke-virtual {v0}, Landroid/opengl/GLSurfaceView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    check-cast v2, Landroid/widget/FrameLayout$LayoutParams;

    .line 4343
    iput v1, v2, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    .line 4344
    iget-object v4, p0, Lcom/android/camera/CaptureUI$65;->this$0:Lcom/android/camera/CaptureUI;

    invoke-static {v4}, Lcom/android/camera/CaptureUI;->access$4700(Lcom/android/camera/CaptureUI;)F

    move-result v4

    float-to-int v4, v4

    iput v4, v2, Landroid/widget/FrameLayout$LayoutParams;->width:I

    .line 4345
    iget-object v4, p0, Lcom/android/camera/CaptureUI$65;->this$0:Lcom/android/camera/CaptureUI;

    invoke-static {v4}, Lcom/android/camera/CaptureUI;->access$4800(Lcom/android/camera/CaptureUI;)F

    move-result v4

    float-to-int v4, v4

    iput v4, v2, Landroid/widget/FrameLayout$LayoutParams;->height:I

    .line 4346
    invoke-virtual {v0, v2}, Landroid/opengl/GLSurfaceView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 4347
    iget-object v0, p0, Lcom/android/camera/CaptureUI$65;->this$0:Lcom/android/camera/CaptureUI;

    invoke-static {v0}, Lcom/android/camera/CaptureUI;->access$300(Lcom/android/camera/CaptureUI;)Lcom/android/camera/CameraActivity;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getGLContainer()Landroid/widget/FrameLayout;

    move-result-object v0

    invoke-virtual {v0, v3}, Landroid/widget/FrameLayout;->setVisibility(I)V

    .line 4349
    :cond_9
    iget-object v0, p0, Lcom/android/camera/CaptureUI$65;->this$0:Lcom/android/camera/CaptureUI;

    invoke-static {v0}, Lcom/android/camera/CaptureUI;->access$2800(Lcom/android/camera/CaptureUI;)Lcom/android/camera/SettingsManager;

    move-result-object v2

    const-string v4, "pref_camera2_grid_key"

    invoke-virtual {v2, v4}, Lcom/android/camera/SettingsManager;->getValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v3, v2}, Lcom/android/camera/CaptureUI;->createPreviewLine(ILjava/lang/String;)V

    .line 4350
    iget-object v0, p0, Lcom/android/camera/CaptureUI$65;->this$0:Lcom/android/camera/CaptureUI;

    invoke-static {v0}, Lcom/android/camera/CaptureUI;->access$5000(Lcom/android/camera/CaptureUI;)I

    move-result v2

    invoke-virtual {v0, v1, v2}, Lcom/android/camera/CaptureUI;->createLevelerView(II)V

    .line 4351
    iget-object v0, p0, Lcom/android/camera/CaptureUI$65;->this$0:Lcom/android/camera/CaptureUI;

    invoke-static {v0}, Lcom/android/camera/CaptureUI;->access$4800(Lcom/android/camera/CaptureUI;)F

    move-result v2

    float-to-int v2, v2

    div-int/lit8 v2, v2, 0x2

    invoke-static {v0, v2}, Lcom/android/camera/CaptureUI;->access$5302(Lcom/android/camera/CaptureUI;I)I

    .line 4352
    iget-object v0, p0, Lcom/android/camera/CaptureUI$65;->this$0:Lcom/android/camera/CaptureUI;

    invoke-static {v0}, Lcom/android/camera/CaptureUI;->access$300(Lcom/android/camera/CaptureUI;)Lcom/android/camera/CameraActivity;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCameraUI()Lcom/android/camera/CameraUI;

    move-result-object v0

    iget-object v2, p0, Lcom/android/camera/CaptureUI$65;->this$0:Lcom/android/camera/CaptureUI;

    invoke-static {v2}, Lcom/android/camera/CaptureUI;->access$5000(Lcom/android/camera/CaptureUI;)I

    move-result v2

    invoke-virtual {v0, v1, v2}, Lcom/android/camera/CameraUI;->setPreviewMargin(II)V

    .line 4353
    iget-object v0, p0, Lcom/android/camera/CaptureUI$65;->this$0:Lcom/android/camera/CaptureUI;

    invoke-virtual {v0, v3}, Lcom/android/camera/CaptureUI;->setFocusExpoViewVisible(Z)V

    .line 4354
    iget-object v0, p0, Lcom/android/camera/CaptureUI$65;->this$0:Lcom/android/camera/CaptureUI;

    invoke-static {v0}, Lcom/android/camera/CaptureUI;->access$500(Lcom/android/camera/CaptureUI;)Lcom/android/camera/CaptureModule;

    move-result-object v0

    if-eqz v0, :cond_a

    iget-object v0, p0, Lcom/android/camera/CaptureUI$65;->this$0:Lcom/android/camera/CaptureUI;

    invoke-static {v0}, Lcom/android/camera/CaptureUI;->access$500(Lcom/android/camera/CaptureUI;)Lcom/android/camera/CaptureModule;

    move-result-object v0

    invoke-virtual {v0, v3}, Lcom/android/camera/CaptureModule;->setNeedLockAFAE(Z)V

    .line 4355
    :cond_a
    iget-object p0, p0, Lcom/android/camera/CaptureUI$65;->this$0:Lcom/android/camera/CaptureUI;

    invoke-virtual {p0}, Lcom/android/camera/CaptureUI;->showAIDetectedIcon()V

    return-void
.end method
