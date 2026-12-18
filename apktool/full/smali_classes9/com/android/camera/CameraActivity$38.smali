.class Lcom/android/camera/CameraActivity$38;
.super Ljava/lang/Object;
.source "CameraActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/CameraActivity;->restartModuleAfterRestoreSettings()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/camera/CameraActivity;


# direct methods
.method constructor <init>(Lcom/android/camera/CameraActivity;)V
    .locals 0

    .line 4625
    iput-object p1, p0, Lcom/android/camera/CameraActivity$38;->this$0:Lcom/android/camera/CameraActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 4628
    iget-object v0, p0, Lcom/android/camera/CameraActivity$38;->this$0:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->makeFrontSoftUIBack()V

    .line 4629
    iget-object v0, p0, Lcom/android/camera/CameraActivity$38;->this$0:Lcom/android/camera/CameraActivity;

    invoke-static {v0}, Lcom/android/camera/CameraActivity;->access$8100(Lcom/android/camera/CameraActivity;)V

    .line 4630
    sget-object v0, Lcom/android/camera/ui/tabedit/SharedPreferencesKeys;->KEY_CAM_EDIT_SORT:Ljava/lang/String;

    invoke-static {}, Lcom/android/camera/ui/tabedit/ModeCreate;->getDefaultSorted()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/android/camera/ui/tabedit/SharedPreferencesUtil;->putData(Ljava/lang/String;Ljava/lang/Object;)Z

    .line 4631
    iget-object v0, p0, Lcom/android/camera/CameraActivity$38;->this$0:Lcom/android/camera/CameraActivity;

    invoke-static {v0}, Lcom/android/camera/CameraActivity;->access$4100(Lcom/android/camera/CameraActivity;)Landroid/content/Context;

    move-result-object v0

    check-cast v0, Lcom/android/camera/CameraActivity;

    invoke-static {v0}, Lcom/android/camera/ui/tabedit/ModeCreate;->createTabModeDraw(Landroid/content/Context;)V

    .line 4632
    iget-object v0, p0, Lcom/android/camera/CameraActivity$38;->this$0:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/CaptureUI;->getCameraTabEditView()Lcom/android/camera/ui/tabedit/CameraTabEditView;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/ui/tabedit/CameraTabEditView;->initData()V

    .line 4633
    iget-object v0, p0, Lcom/android/camera/CameraActivity$38;->this$0:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/CaptureUI;->getCameraTabEditView()Lcom/android/camera/ui/tabedit/CameraTabEditView;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/ui/tabedit/CameraTabEditView;->initTabEdit()V

    .line 4634
    iget-object v0, p0, Lcom/android/camera/CameraActivity$38;->this$0:Lcom/android/camera/CameraActivity;

    iget-object v0, v0, Lcom/android/camera/CameraActivity;->mAnimationManager:Lcom/android/camera/AnimationManager;

    invoke-virtual {v0}, Lcom/android/camera/AnimationManager;->reCreateModeTab()V

    .line 4635
    iget-object p0, p0, Lcom/android/camera/CameraActivity$38;->this$0:Lcom/android/camera/CameraActivity;

    iget-object p0, p0, Lcom/android/camera/CameraActivity;->mAnimationManager:Lcom/android/camera/AnimationManager;

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/android/camera/AnimationManager;->moveToPositon(I)V

    return-void
.end method
