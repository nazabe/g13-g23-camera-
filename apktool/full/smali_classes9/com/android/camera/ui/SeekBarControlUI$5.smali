.class Lcom/android/camera/ui/SeekBarControlUI$5;
.super Ljava/lang/Object;
.source "SeekBarControlUI.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/ui/SeekBarControlUI;->loadView()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/camera/ui/SeekBarControlUI;


# direct methods
.method constructor <init>(Lcom/android/camera/ui/SeekBarControlUI;)V
    .locals 0

    .line 222
    iput-object p1, p0, Lcom/android/camera/ui/SeekBarControlUI$5;->this$0:Lcom/android/camera/ui/SeekBarControlUI;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    .line 227
    iget-object p1, p0, Lcom/android/camera/ui/SeekBarControlUI$5;->this$0:Lcom/android/camera/ui/SeekBarControlUI;

    iget-boolean v0, p1, Lcom/android/camera/ui/SeekBarControlUI;->showSelector:Z

    const/4 v1, 0x0

    if-nez v0, :cond_0

    iget-boolean v0, p1, Lcom/android/camera/ui/SeekBarControlUI;->showSeekBar:Z

    if-eqz v0, :cond_0

    .line 228
    invoke-virtual {p1, v1}, Lcom/android/camera/ui/SeekBarControlUI;->setSeekBarUIVisibility(Z)V

    goto :goto_0

    :cond_0
    const-string v0, "pref_camera2_front_boken_key"

    .line 231
    iput-object v0, p1, Lcom/android/camera/ui/SeekBarControlUI;->key:Ljava/lang/String;

    const/4 v2, 0x1

    .line 232
    invoke-virtual {p1, v2}, Lcom/android/camera/ui/SeekBarControlUI;->setSeekBarUIVisibility(Z)V

    .line 234
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object p1

    iget-object v2, p0, Lcom/android/camera/ui/SeekBarControlUI$5;->this$0:Lcom/android/camera/ui/SeekBarControlUI;

    iget-object v2, v2, Lcom/android/camera/ui/SeekBarControlUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v2}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxy()Lcom/android/camera/IModuleProxy;

    move-result-object v2

    invoke-interface {v2}, Lcom/android/camera/IModuleProxy;->getCameraID()I

    move-result v2

    invoke-virtual {p1, v0, v2}, Lcom/android/camera/SettingsManager;->getValue(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p1

    .line 235
    iget-object v0, p0, Lcom/android/camera/ui/SeekBarControlUI$5;->this$0:Lcom/android/camera/ui/SeekBarControlUI;

    iget-object v0, v0, Lcom/android/camera/ui/SeekBarControlUI;->seekBar:Landroid/widget/SeekBar;

    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1

    invoke-virtual {v0, p1}, Landroid/widget/SeekBar;->setProgress(I)V

    .line 237
    :goto_0
    iget-object p0, p0, Lcom/android/camera/ui/SeekBarControlUI$5;->this$0:Lcom/android/camera/ui/SeekBarControlUI;

    invoke-virtual {p0, v1}, Lcom/android/camera/ui/SeekBarControlUI;->setSelectorUIVisibility(Z)V

    return-void
.end method
