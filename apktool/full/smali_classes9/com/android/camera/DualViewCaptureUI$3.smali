.class Lcom/android/camera/DualViewCaptureUI$3;
.super Ljava/lang/Object;
.source "DualViewCaptureUI.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/DualViewCaptureUI;->initPrivateUI()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/camera/DualViewCaptureUI;


# direct methods
.method constructor <init>(Lcom/android/camera/DualViewCaptureUI;)V
    .locals 0

    .line 279
    iput-object p1, p0, Lcom/android/camera/DualViewCaptureUI$3;->this$0:Lcom/android/camera/DualViewCaptureUI;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 9

    .line 282
    iget-object p1, p0, Lcom/android/camera/DualViewCaptureUI$3;->this$0:Lcom/android/camera/DualViewCaptureUI;

    invoke-static {p1}, Lcom/android/camera/DualViewCaptureUI;->access$000(Lcom/android/camera/DualViewCaptureUI;)Lcom/android/camera/CameraActivity;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/camera/CameraActivity;->getCurrentModule()Lcom/android/camera/CaptureModule;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/camera/CaptureModule;->getCameraState()I

    move-result p1

    if-eqz p1, :cond_0

    return-void

    .line 283
    :cond_0
    iget-object p1, p0, Lcom/android/camera/DualViewCaptureUI$3;->this$0:Lcom/android/camera/DualViewCaptureUI;

    invoke-static {p1}, Lcom/android/camera/DualViewCaptureUI;->access$000(Lcom/android/camera/DualViewCaptureUI;)Lcom/android/camera/CameraActivity;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/camera/CameraActivity;->getAnimationManager()Lcom/android/camera/AnimationManager;

    move-result-object v0

    iget-object p1, p0, Lcom/android/camera/DualViewCaptureUI$3;->this$0:Lcom/android/camera/DualViewCaptureUI;

    invoke-static {p1}, Lcom/android/camera/DualViewCaptureUI;->access$000(Lcom/android/camera/DualViewCaptureUI;)Lcom/android/camera/CameraActivity;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result v1

    iget-object p1, p0, Lcom/android/camera/DualViewCaptureUI$3;->this$0:Lcom/android/camera/DualViewCaptureUI;

    .line 284
    invoke-static {p1}, Lcom/android/camera/DualViewCaptureUI;->access$000(Lcom/android/camera/DualViewCaptureUI;)Lcom/android/camera/CameraActivity;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/camera/CameraActivity;->getPreviewCover()Landroid/widget/ImageView;

    move-result-object v2

    iget-object p1, p0, Lcom/android/camera/DualViewCaptureUI$3;->this$0:Lcom/android/camera/DualViewCaptureUI;

    .line 285
    invoke-static {p1}, Lcom/android/camera/DualViewCaptureUI;->access$000(Lcom/android/camera/DualViewCaptureUI;)Lcom/android/camera/CameraActivity;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/camera/CameraActivity;->getCurrentModule()Lcom/android/camera/CaptureModule;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/camera/CaptureModule;->getCaptureUI()Lcom/android/camera/CaptureUI;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/camera/CaptureUI;->getTextureViewContent()Landroid/graphics/Bitmap;

    move-result-object v3

    const/4 v4, 0x0

    iget-object p1, p0, Lcom/android/camera/DualViewCaptureUI$3;->this$0:Lcom/android/camera/DualViewCaptureUI;

    .line 286
    invoke-static {p1}, Lcom/android/camera/DualViewCaptureUI;->access$000(Lcom/android/camera/DualViewCaptureUI;)Lcom/android/camera/CameraActivity;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/camera/CameraActivity;->getTopBlokerView()Landroid/view/View;

    move-result-object v5

    iget-object p1, p0, Lcom/android/camera/DualViewCaptureUI$3;->this$0:Lcom/android/camera/DualViewCaptureUI;

    .line 287
    invoke-static {p1}, Lcom/android/camera/DualViewCaptureUI;->access$000(Lcom/android/camera/DualViewCaptureUI;)Lcom/android/camera/CameraActivity;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/camera/CameraActivity;->getBottomBlokerView()Landroid/view/View;

    move-result-object v6

    iget-object p1, p0, Lcom/android/camera/DualViewCaptureUI$3;->this$0:Lcom/android/camera/DualViewCaptureUI;

    .line 288
    invoke-static {p1}, Lcom/android/camera/DualViewCaptureUI;->access$000(Lcom/android/camera/DualViewCaptureUI;)Lcom/android/camera/CameraActivity;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/camera/CameraActivity;->getNavigationBlockerView()Landroid/view/View;

    move-result-object v7

    .line 283
    invoke-virtual/range {v0 .. v7}, Lcom/android/camera/AnimationManager;->startCameraSwitchAnimation3(ILandroid/widget/ImageView;Landroid/graphics/Bitmap;ILandroid/view/View;Landroid/view/View;Landroid/view/View;)V

    .line 289
    iget-object p1, p0, Lcom/android/camera/DualViewCaptureUI$3;->this$0:Lcom/android/camera/DualViewCaptureUI;

    iget-object p1, p1, Lcom/android/camera/DualViewCaptureUI;->mDualViewPreviewSwapButton:Landroid/widget/ImageButton;

    const/4 v0, 0x4

    invoke-virtual {p1, v0}, Landroid/widget/ImageButton;->setVisibility(I)V

    .line 290
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object p1

    const-string v0, "pref_camera2_dualview_layoutswap_key"

    invoke-virtual {p1, v0}, Lcom/android/camera/SettingsManager;->getValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 291
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v1

    const-string v2, "pref_camera2_dualview_pipswap_key"

    invoke-virtual {v1, v2}, Lcom/android/camera/SettingsManager;->getValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 292
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "[DualView] currentLayout = "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "MOTOCAM_DualViewCaptureUI"

    invoke-static {v3, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v2, 0x0

    const-string v3, "off"

    const-string v4, "on"

    const/4 v5, 0x1

    if-eqz p1, :cond_3

    const-string v6, "PIP"

    .line 293
    invoke-virtual {p1, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    goto/16 :goto_0

    .line 309
    :cond_1
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object p1

    invoke-virtual {p1, v0, v6}, Lcom/android/camera/SettingsManager;->setValue(Ljava/lang/String;Ljava/lang/String;)Z

    .line 310
    iget-object p1, p0, Lcom/android/camera/DualViewCaptureUI$3;->this$0:Lcom/android/camera/DualViewCaptureUI;

    iget-object v0, p1, Lcom/android/camera/DualViewCaptureUI;->mDualViewLayoutSwapButton:Landroid/widget/ImageButton;

    invoke-static {p1}, Lcom/android/camera/DualViewCaptureUI;->access$000(Lcom/android/camera/DualViewCaptureUI;)Lcom/android/camera/CameraActivity;

    move-result-object p1

    invoke-virtual {p1}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const v7, 0x7f0800f7

    invoke-virtual {p1, v7}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/ImageButton;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 311
    iget-object p1, p0, Lcom/android/camera/DualViewCaptureUI$3;->this$0:Lcom/android/camera/DualViewCaptureUI;

    invoke-static {p1}, Lcom/android/camera/DualViewCaptureUI;->access$100(Lcom/android/camera/DualViewCaptureUI;)Lcom/android/camera/DualViewCaptureModuleProxy;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/camera/DualViewCaptureModuleProxy;->getGLRenderer()Lcom/android/camera/GLUtils/GLRenderer;

    move-result-object p1

    invoke-virtual {p1, v6}, Lcom/android/camera/GLUtils/GLRenderer;->onLayoutSwap(Ljava/lang/String;)V

    .line 312
    iget-object p1, p0, Lcom/android/camera/DualViewCaptureUI$3;->this$0:Lcom/android/camera/DualViewCaptureUI;

    invoke-static {p1}, Lcom/android/camera/DualViewCaptureUI;->access$000(Lcom/android/camera/DualViewCaptureUI;)Lcom/android/camera/CameraActivity;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/camera/CameraActivity;->getCurrentModule()Lcom/android/camera/CaptureModule;

    move-result-object p1

    invoke-virtual {p1, v6}, Lcom/android/camera/CaptureModule;->onDualViewLayoutSwap(Ljava/lang/String;)V

    .line 313
    iget-object p1, p0, Lcom/android/camera/DualViewCaptureUI$3;->this$0:Lcom/android/camera/DualViewCaptureUI;

    invoke-static {p1}, Lcom/android/camera/DualViewCaptureUI;->access$300(Lcom/android/camera/DualViewCaptureUI;)F

    move-result v0

    iget-object v6, p0, Lcom/android/camera/DualViewCaptureUI$3;->this$0:Lcom/android/camera/DualViewCaptureUI;

    invoke-static {v6}, Lcom/android/camera/DualViewCaptureUI;->access$400(Lcom/android/camera/DualViewCaptureUI;)F

    move-result v6

    iget-object v7, p0, Lcom/android/camera/DualViewCaptureUI$3;->this$0:Lcom/android/camera/DualViewCaptureUI;

    invoke-static {v7}, Lcom/android/camera/DualViewCaptureUI;->access$500(Lcom/android/camera/DualViewCaptureUI;)F

    move-result v7

    iget-object v8, p0, Lcom/android/camera/DualViewCaptureUI$3;->this$0:Lcom/android/camera/DualViewCaptureUI;

    invoke-static {v8}, Lcom/android/camera/DualViewCaptureUI;->access$600(Lcom/android/camera/DualViewCaptureUI;)F

    move-result v8

    invoke-static {p1, v0, v6, v7, v8}, Lcom/android/camera/DualViewCaptureUI;->access$200(Lcom/android/camera/DualViewCaptureUI;FFFF)V

    .line 314
    invoke-virtual {v4, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2

    .line 315
    iget-object p1, p0, Lcom/android/camera/DualViewCaptureUI$3;->this$0:Lcom/android/camera/DualViewCaptureUI;

    invoke-static {p1}, Lcom/android/camera/DualViewCaptureUI;->access$000(Lcom/android/camera/DualViewCaptureUI;)Lcom/android/camera/CameraActivity;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/camera/CaptureUI;->initQucikZoomPosition()V

    .line 316
    iget-object p1, p0, Lcom/android/camera/DualViewCaptureUI$3;->this$0:Lcom/android/camera/DualViewCaptureUI;

    invoke-static {p1}, Lcom/android/camera/DualViewCaptureUI;->access$000(Lcom/android/camera/DualViewCaptureUI;)Lcom/android/camera/CameraActivity;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/camera/CaptureUI;->initRulerViewPosition()V

    .line 317
    iget-object p1, p0, Lcom/android/camera/DualViewCaptureUI$3;->this$0:Lcom/android/camera/DualViewCaptureUI;

    invoke-static {p1}, Lcom/android/camera/DualViewCaptureUI;->access$000(Lcom/android/camera/DualViewCaptureUI;)Lcom/android/camera/CameraActivity;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/camera/CaptureUI;->initRulerBackgroundPosition()V

    .line 318
    iget-object p1, p0, Lcom/android/camera/DualViewCaptureUI$3;->this$0:Lcom/android/camera/DualViewCaptureUI;

    invoke-static {p1}, Lcom/android/camera/DualViewCaptureUI;->access$000(Lcom/android/camera/DualViewCaptureUI;)Lcom/android/camera/CameraActivity;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object p1

    invoke-virtual {p1, v5}, Lcom/android/camera/CaptureUI;->setQuickZoomTextVisibility(Z)V

    goto/16 :goto_1

    .line 319
    :cond_2
    invoke-virtual {v3, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_5

    .line 320
    iget-object p1, p0, Lcom/android/camera/DualViewCaptureUI$3;->this$0:Lcom/android/camera/DualViewCaptureUI;

    invoke-static {p1}, Lcom/android/camera/DualViewCaptureUI;->access$000(Lcom/android/camera/DualViewCaptureUI;)Lcom/android/camera/CameraActivity;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object p1

    invoke-virtual {p1, v2}, Lcom/android/camera/CaptureUI;->setQuickZoomTextVisibility(Z)V

    goto/16 :goto_1

    .line 294
    :cond_3
    :goto_0
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object p1

    const-string v6, "SS"

    invoke-virtual {p1, v0, v6}, Lcom/android/camera/SettingsManager;->setValue(Ljava/lang/String;Ljava/lang/String;)Z

    .line 295
    iget-object p1, p0, Lcom/android/camera/DualViewCaptureUI$3;->this$0:Lcom/android/camera/DualViewCaptureUI;

    iget-object v0, p1, Lcom/android/camera/DualViewCaptureUI;->mDualViewLayoutSwapButton:Landroid/widget/ImageButton;

    invoke-static {p1}, Lcom/android/camera/DualViewCaptureUI;->access$000(Lcom/android/camera/DualViewCaptureUI;)Lcom/android/camera/CameraActivity;

    move-result-object p1

    invoke-virtual {p1}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const v7, 0x7f0800f8

    invoke-virtual {p1, v7}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/ImageButton;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 296
    iget-object p1, p0, Lcom/android/camera/DualViewCaptureUI$3;->this$0:Lcom/android/camera/DualViewCaptureUI;

    invoke-static {p1}, Lcom/android/camera/DualViewCaptureUI;->access$100(Lcom/android/camera/DualViewCaptureUI;)Lcom/android/camera/DualViewCaptureModuleProxy;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/camera/DualViewCaptureModuleProxy;->getGLRenderer()Lcom/android/camera/GLUtils/GLRenderer;

    move-result-object p1

    invoke-virtual {p1, v6}, Lcom/android/camera/GLUtils/GLRenderer;->onLayoutSwap(Ljava/lang/String;)V

    .line 297
    iget-object p1, p0, Lcom/android/camera/DualViewCaptureUI$3;->this$0:Lcom/android/camera/DualViewCaptureUI;

    invoke-static {p1}, Lcom/android/camera/DualViewCaptureUI;->access$000(Lcom/android/camera/DualViewCaptureUI;)Lcom/android/camera/CameraActivity;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/camera/CameraActivity;->getCurrentModule()Lcom/android/camera/CaptureModule;

    move-result-object p1

    invoke-virtual {p1, v6}, Lcom/android/camera/CaptureModule;->onDualViewLayoutSwap(Ljava/lang/String;)V

    .line 298
    iget-object p1, p0, Lcom/android/camera/DualViewCaptureUI$3;->this$0:Lcom/android/camera/DualViewCaptureUI;

    const/4 v0, 0x0

    invoke-static {p1, v0, v0, v0, v0}, Lcom/android/camera/DualViewCaptureUI;->access$200(Lcom/android/camera/DualViewCaptureUI;FFFF)V

    .line 299
    invoke-virtual {v4, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_4

    .line 300
    iget-object p1, p0, Lcom/android/camera/DualViewCaptureUI$3;->this$0:Lcom/android/camera/DualViewCaptureUI;

    invoke-static {p1}, Lcom/android/camera/DualViewCaptureUI;->access$000(Lcom/android/camera/DualViewCaptureUI;)Lcom/android/camera/CameraActivity;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/camera/CaptureUI;->setZoomPostionBtmSS()V

    .line 301
    iget-object p1, p0, Lcom/android/camera/DualViewCaptureUI$3;->this$0:Lcom/android/camera/DualViewCaptureUI;

    invoke-static {p1}, Lcom/android/camera/DualViewCaptureUI;->access$000(Lcom/android/camera/DualViewCaptureUI;)Lcom/android/camera/CameraActivity;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/camera/CaptureUI;->setRulerBackgroundPostionBtmSS()V

    .line 302
    iget-object p1, p0, Lcom/android/camera/DualViewCaptureUI$3;->this$0:Lcom/android/camera/DualViewCaptureUI;

    invoke-static {p1}, Lcom/android/camera/DualViewCaptureUI;->access$000(Lcom/android/camera/DualViewCaptureUI;)Lcom/android/camera/CameraActivity;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object p1

    invoke-virtual {p1, v5}, Lcom/android/camera/CaptureUI;->setQuickZoomTextVisibility(Z)V

    goto :goto_1

    .line 303
    :cond_4
    invoke-virtual {v3, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_5

    .line 304
    iget-object p1, p0, Lcom/android/camera/DualViewCaptureUI$3;->this$0:Lcom/android/camera/DualViewCaptureUI;

    invoke-static {p1}, Lcom/android/camera/DualViewCaptureUI;->access$000(Lcom/android/camera/DualViewCaptureUI;)Lcom/android/camera/CameraActivity;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/camera/CaptureUI;->setZoomPostionTopSS()V

    .line 305
    iget-object p1, p0, Lcom/android/camera/DualViewCaptureUI$3;->this$0:Lcom/android/camera/DualViewCaptureUI;

    invoke-static {p1}, Lcom/android/camera/DualViewCaptureUI;->access$000(Lcom/android/camera/DualViewCaptureUI;)Lcom/android/camera/CameraActivity;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/camera/CaptureUI;->setRulerBackgroundPostionTopSS()V

    .line 306
    iget-object p1, p0, Lcom/android/camera/DualViewCaptureUI$3;->this$0:Lcom/android/camera/DualViewCaptureUI;

    invoke-static {p1}, Lcom/android/camera/DualViewCaptureUI;->access$000(Lcom/android/camera/DualViewCaptureUI;)Lcom/android/camera/CameraActivity;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object p1

    invoke-virtual {p1, v5}, Lcom/android/camera/CaptureUI;->setQuickZoomTextVisibility(Z)V

    .line 323
    :cond_5
    :goto_1
    iget-object p0, p0, Lcom/android/camera/DualViewCaptureUI$3;->this$0:Lcom/android/camera/DualViewCaptureUI;

    invoke-static {p0}, Lcom/android/camera/DualViewCaptureUI;->access$000(Lcom/android/camera/DualViewCaptureUI;)Lcom/android/camera/CameraActivity;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object p0

    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object p1

    const-string v0, "pref_camera2_grid_key"

    invoke-virtual {p1, v0}, Lcom/android/camera/SettingsManager;->getValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, v2, p1}, Lcom/android/camera/CaptureUI;->createPreviewLine(ILjava/lang/String;)V

    return-void
.end method
