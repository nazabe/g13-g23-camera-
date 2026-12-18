.class Lcom/android/camera/CameraActivity$41;
.super Ljava/lang/Object;
.source "CameraActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/CameraActivity;->specialProcessForVideoAndPhotoQuickChange(I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/camera/CameraActivity;

.field final synthetic val$moduleIndexForQuick:I


# direct methods
.method constructor <init>(Lcom/android/camera/CameraActivity;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 4870
    iput-object p1, p0, Lcom/android/camera/CameraActivity$41;->this$0:Lcom/android/camera/CameraActivity;

    iput p2, p0, Lcom/android/camera/CameraActivity$41;->val$moduleIndexForQuick:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 9

    .line 4873
    iget-object v0, p0, Lcom/android/camera/CameraActivity$41;->this$0:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/CaptureUI;->hideToast()V

    .line 4874
    iget-object v0, p0, Lcom/android/camera/CameraActivity$41;->this$0:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/CaptureUI;->hideToastText()V

    .line 4875
    iget-object v0, p0, Lcom/android/camera/CameraActivity$41;->this$0:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCameraUI()Lcom/android/camera/CameraUI;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/android/camera/CameraActivity$41;->this$0:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCameraUI()Lcom/android/camera/CameraUI;

    move-result-object v0

    invoke-virtual {v0, v1}, Lcom/android/camera/CameraUI;->setPreLineVisible(Z)V

    .line 4876
    :cond_0
    iget-object v0, p0, Lcom/android/camera/CameraActivity$41;->this$0:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object v0

    invoke-virtual {v0, v1, v1}, Lcom/android/camera/CaptureUI;->showASDLabel(IZ)V

    .line 4877
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v0

    const-string v1, "pref_camera2_ruler_view_key"

    const-string v2, "off"

    invoke-virtual {v0, v1, v2}, Lcom/android/camera/SettingsManager;->setValue(Ljava/lang/String;Ljava/lang/String;)Z

    .line 4878
    iget-object v0, p0, Lcom/android/camera/CameraActivity$41;->this$0:Lcom/android/camera/CameraActivity;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/android/camera/CameraActivity;->setControlPanelButtonVisible(Z)V

    .line 4879
    iget-object v0, p0, Lcom/android/camera/CameraActivity$41;->this$0:Lcom/android/camera/CameraActivity;

    invoke-static {v0}, Lcom/android/camera/CameraActivity;->access$1800(Lcom/android/camera/CameraActivity;)Lcom/android/camera/IModuleProxy;

    move-result-object v0

    invoke-interface {v0}, Lcom/android/camera/IModuleProxy;->getSpecialCameraPopup()Lcom/android/camera/ui/SpecialCameraPopup;

    move-result-object v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/android/camera/CameraActivity$41;->this$0:Lcom/android/camera/CameraActivity;

    .line 4880
    invoke-static {v0}, Lcom/android/camera/CameraActivity;->access$1800(Lcom/android/camera/CameraActivity;)Lcom/android/camera/IModuleProxy;

    move-result-object v0

    invoke-interface {v0}, Lcom/android/camera/IModuleProxy;->getSpecialCameraPopup()Lcom/android/camera/ui/SpecialCameraPopup;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/ui/SpecialCameraPopup;->showsPopup()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 4881
    iget-object v0, p0, Lcom/android/camera/CameraActivity$41;->this$0:Lcom/android/camera/CameraActivity;

    invoke-static {v0}, Lcom/android/camera/CameraActivity;->access$1800(Lcom/android/camera/CameraActivity;)Lcom/android/camera/IModuleProxy;

    move-result-object v0

    invoke-interface {v0}, Lcom/android/camera/IModuleProxy;->getSpecialCameraPopup()Lcom/android/camera/ui/SpecialCameraPopup;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/ui/SpecialCameraPopup;->closePopup()V

    .line 4884
    :cond_1
    iget-object v0, p0, Lcom/android/camera/CameraActivity$41;->this$0:Lcom/android/camera/CameraActivity;

    iget v1, p0, Lcom/android/camera/CameraActivity$41;->val$moduleIndexForQuick:I

    invoke-static {v0, v1}, Lcom/android/camera/CameraActivity;->insertUEDModule(Landroid/content/Context;I)V

    .line 4885
    iget-object v0, p0, Lcom/android/camera/CameraActivity$41;->this$0:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCurrentModule()Lcom/android/camera/CaptureModule;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/CaptureModule;->clearFocus()V

    .line 4886
    iget-object v0, p0, Lcom/android/camera/CameraActivity$41;->this$0:Lcom/android/camera/CameraActivity;

    iget-object v0, v0, Lcom/android/camera/CameraActivity;->mAnimationManager:Lcom/android/camera/AnimationManager;

    iget v1, p0, Lcom/android/camera/CameraActivity$41;->val$moduleIndexForQuick:I

    invoke-virtual {v0, v1}, Lcom/android/camera/AnimationManager;->checkModeTab(I)V

    .line 4887
    iget-object v0, p0, Lcom/android/camera/CameraActivity$41;->this$0:Lcom/android/camera/CameraActivity;

    invoke-static {v0}, Lcom/android/camera/CameraActivity;->access$900(Lcom/android/camera/CameraActivity;)Lcom/android/camera/CaptureModule;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/CaptureModule;->onModuleProxyClose()V

    .line 4888
    iget-object v0, p0, Lcom/android/camera/CameraActivity$41;->this$0:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCurrentModule()Lcom/android/camera/CaptureModule;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/CaptureModule;->writeXMLForWarmAwb()V

    .line 4890
    iget-object v0, p0, Lcom/android/camera/CameraActivity$41;->this$0:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f050038

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v0

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/android/camera/CameraActivity$41;->this$0:Lcom/android/camera/CameraActivity;

    invoke-static {v0}, Lcom/android/camera/CameraActivity;->access$5500(Lcom/android/camera/CameraActivity;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 4892
    iget-object v0, p0, Lcom/android/camera/CameraActivity$41;->this$0:Lcom/android/camera/CameraActivity;

    iget-object v0, v0, Lcom/android/camera/CameraActivity;->mAnimationManager:Lcom/android/camera/AnimationManager;

    invoke-virtual {v0}, Lcom/android/camera/AnimationManager;->isPreviewBlurShown()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 4893
    iget-object v0, p0, Lcom/android/camera/CameraActivity$41;->this$0:Lcom/android/camera/CameraActivity;

    iget-object v0, v0, Lcom/android/camera/CameraActivity;->mAnimationManager:Lcom/android/camera/AnimationManager;

    invoke-virtual {v0}, Lcom/android/camera/AnimationManager;->getPreviewCoverBlurBitmap()Landroid/graphics/Bitmap;

    move-result-object v0

    goto :goto_0

    .line 4895
    :cond_2
    iget-object v0, p0, Lcom/android/camera/CameraActivity$41;->this$0:Lcom/android/camera/CameraActivity;

    iget-object v1, v0, Lcom/android/camera/CameraActivity;->mAnimationManager:Lcom/android/camera/AnimationManager;

    invoke-static {v0}, Lcom/android/camera/CameraActivity;->access$900(Lcom/android/camera/CameraActivity;)Lcom/android/camera/CaptureModule;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/CaptureModule;->getTextureViewContent()Landroid/graphics/Bitmap;

    move-result-object v0

    invoke-virtual {v1, v0}, Lcom/android/camera/AnimationManager;->getBlurBitmap(Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;

    move-result-object v0

    :goto_0
    move-object v4, v0

    .line 4897
    iget-object v0, p0, Lcom/android/camera/CameraActivity$41;->this$0:Lcom/android/camera/CameraActivity;

    iget-object v1, v0, Lcom/android/camera/CameraActivity;->mAnimationManager:Lcom/android/camera/AnimationManager;

    iget v2, v0, Lcom/android/camera/CameraActivity;->mCurrentIndexForQuick:I

    iget-object v3, v0, Lcom/android/camera/CameraActivity;->mPreviewCover:Landroid/widget/ImageView;

    .line 4898
    invoke-static {v0}, Lcom/android/camera/CameraActivity;->access$5700(Lcom/android/camera/CameraActivity;)Landroid/view/View;

    move-result-object v5

    iget-object v0, p0, Lcom/android/camera/CameraActivity$41;->this$0:Lcom/android/camera/CameraActivity;

    invoke-static {v0}, Lcom/android/camera/CameraActivity;->access$5800(Lcom/android/camera/CameraActivity;)Landroid/view/View;

    move-result-object v6

    iget-object v0, p0, Lcom/android/camera/CameraActivity$41;->this$0:Lcom/android/camera/CameraActivity;

    invoke-static {v0}, Lcom/android/camera/CameraActivity;->access$5900(Lcom/android/camera/CameraActivity;)Landroid/view/View;

    move-result-object v7

    iget-object v0, p0, Lcom/android/camera/CameraActivity$41;->this$0:Lcom/android/camera/CameraActivity;

    invoke-static {v0}, Lcom/android/camera/CameraActivity;->access$6000(Lcom/android/camera/CameraActivity;)Lcom/android/camera/IModuleProxy;

    move-result-object v0

    invoke-interface {v0}, Lcom/android/camera/IModuleProxy;->getCameraID()I

    move-result v8

    .line 4897
    invoke-virtual/range {v1 .. v8}, Lcom/android/camera/AnimationManager;->startModuleSwitchAnimation2(ILandroid/widget/ImageView;Landroid/graphics/Bitmap;Landroid/view/View;Landroid/view/View;Landroid/view/View;I)V

    .line 4900
    :cond_3
    iget-object v0, p0, Lcom/android/camera/CameraActivity$41;->this$0:Lcom/android/camera/CameraActivity;

    invoke-static {v0}, Lcom/android/camera/CameraActivity;->access$8200(Lcom/android/camera/CameraActivity;)Lcom/android/camera/IModuleProxy;

    move-result-object v0

    invoke-interface {v0}, Lcom/android/camera/IModuleProxy;->unInit()V

    .line 4901
    iget-object v0, p0, Lcom/android/camera/CameraActivity$41;->this$0:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->clearPrivateUI()V

    .line 4902
    iget-object p0, p0, Lcom/android/camera/CameraActivity$41;->this$0:Lcom/android/camera/CameraActivity;

    invoke-static {p0}, Lcom/android/camera/CameraActivity;->access$6000(Lcom/android/camera/CameraActivity;)Lcom/android/camera/IModuleProxy;

    move-result-object p0

    invoke-interface {p0}, Lcom/android/camera/IModuleProxy;->init()V

    return-void
.end method
