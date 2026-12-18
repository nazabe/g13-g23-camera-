.class Lcom/android/camera/ui/SpecialCameraPopup$3;
.super Ljava/lang/Object;
.source "SpecialCameraPopup.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/ui/SpecialCameraPopup;->initPopup()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/camera/ui/SpecialCameraPopup;


# direct methods
.method constructor <init>(Lcom/android/camera/ui/SpecialCameraPopup;)V
    .locals 0

    .line 689
    iput-object p1, p0, Lcom/android/camera/ui/SpecialCameraPopup$3;->this$0:Lcom/android/camera/ui/SpecialCameraPopup;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 692
    iget-object p1, p0, Lcom/android/camera/ui/SpecialCameraPopup$3;->this$0:Lcom/android/camera/ui/SpecialCameraPopup;

    invoke-static {p1}, Lcom/android/camera/ui/SpecialCameraPopup;->access$100(Lcom/android/camera/ui/SpecialCameraPopup;)Lcom/android/camera/ui/tabedit/CameraTabEditView;

    sget-boolean p1, Lcom/android/camera/ui/tabedit/CameraTabEditView;->isLongClickModule:Z

    if-eqz p1, :cond_0

    return-void

    .line 693
    :cond_0
    iget-object p1, p0, Lcom/android/camera/ui/SpecialCameraPopup$3;->this$0:Lcom/android/camera/ui/SpecialCameraPopup;

    invoke-static {p1}, Lcom/android/camera/ui/SpecialCameraPopup;->access$100(Lcom/android/camera/ui/SpecialCameraPopup;)Lcom/android/camera/ui/tabedit/CameraTabEditView;

    move-result-object p1

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Lcom/android/camera/ui/tabedit/CameraTabEditView;->setCanEdit(Z)V

    .line 694
    iget-object p1, p0, Lcom/android/camera/ui/SpecialCameraPopup$3;->this$0:Lcom/android/camera/ui/SpecialCameraPopup;

    invoke-static {p1}, Lcom/android/camera/ui/SpecialCameraPopup;->access$100(Lcom/android/camera/ui/SpecialCameraPopup;)Lcom/android/camera/ui/tabedit/CameraTabEditView;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/camera/ui/tabedit/CameraTabEditView;->getSorted()Ljava/util/List;

    move-result-object p1

    .line 695
    invoke-static {p1}, Lcom/android/camera/ui/tabedit/ModeCreate;->saveSorted(Ljava/util/List;)V

    .line 696
    iget-object p1, p0, Lcom/android/camera/ui/SpecialCameraPopup$3;->this$0:Lcom/android/camera/ui/SpecialCameraPopup;

    invoke-static {p1}, Lcom/android/camera/ui/SpecialCameraPopup;->access$000(Lcom/android/camera/ui/SpecialCameraPopup;)Landroid/content/Context;

    move-result-object p1

    check-cast p1, Lcom/android/camera/CameraActivity;

    invoke-static {p1}, Lcom/android/camera/ui/tabedit/ModeCreate;->createTabModeDraw(Landroid/content/Context;)V

    .line 697
    iget-object p1, p0, Lcom/android/camera/ui/SpecialCameraPopup$3;->this$0:Lcom/android/camera/ui/SpecialCameraPopup;

    invoke-static {p1}, Lcom/android/camera/ui/SpecialCameraPopup;->access$000(Lcom/android/camera/ui/SpecialCameraPopup;)Landroid/content/Context;

    move-result-object p1

    check-cast p1, Lcom/android/camera/CameraActivity;

    invoke-virtual {p1}, Lcom/android/camera/CameraActivity;->getAnimationManager()Lcom/android/camera/AnimationManager;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/camera/AnimationManager;->reCreateModeTab()V

    .line 698
    iget-object p1, p0, Lcom/android/camera/ui/SpecialCameraPopup$3;->this$0:Lcom/android/camera/ui/SpecialCameraPopup;

    invoke-static {p1}, Lcom/android/camera/ui/SpecialCameraPopup;->access$000(Lcom/android/camera/ui/SpecialCameraPopup;)Landroid/content/Context;

    move-result-object p1

    check-cast p1, Lcom/android/camera/CameraActivity;

    invoke-virtual {p1}, Lcom/android/camera/CameraActivity;->getAnimationManager()Lcom/android/camera/AnimationManager;

    move-result-object p1

    iput-boolean v0, p1, Lcom/android/camera/AnimationManager;->mFirstLocated:Z

    .line 699
    iget-object p1, p0, Lcom/android/camera/ui/SpecialCameraPopup$3;->this$0:Lcom/android/camera/ui/SpecialCameraPopup;

    invoke-virtual {p1}, Lcom/android/camera/ui/SpecialCameraPopup;->addModeIcon()V

    .line 700
    iget-object p0, p0, Lcom/android/camera/ui/SpecialCameraPopup$3;->this$0:Lcom/android/camera/ui/SpecialCameraPopup;

    invoke-virtual {p0}, Lcom/android/camera/ui/SpecialCameraPopup;->hideTabEdit()V

    return-void
.end method
