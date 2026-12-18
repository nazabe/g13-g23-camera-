.class Lcom/android/camera/ui/SeekBarControlUI$4;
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

    .line 180
    iput-object p1, p0, Lcom/android/camera/ui/SeekBarControlUI$4;->this$0:Lcom/android/camera/ui/SeekBarControlUI;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 4

    .line 184
    iget-object p1, p0, Lcom/android/camera/ui/SeekBarControlUI$4;->this$0:Lcom/android/camera/ui/SeekBarControlUI;

    iget-object p1, p1, Lcom/android/camera/ui/SeekBarControlUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {p1}, Lcom/android/camera/CameraActivity;->getCurrentModule()Lcom/android/camera/CaptureModule;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/camera/CaptureModule;->isTakingPicture()Z

    move-result p1

    if-nez p1, :cond_7

    iget-object p1, p0, Lcom/android/camera/ui/SeekBarControlUI$4;->this$0:Lcom/android/camera/ui/SeekBarControlUI;

    iget-object p1, p1, Lcom/android/camera/ui/SeekBarControlUI;->mActivity:Lcom/android/camera/CameraActivity;

    .line 185
    invoke-virtual {p1}, Lcom/android/camera/CameraActivity;->isSwitchingMode()Z

    move-result p1

    if-eqz p1, :cond_0

    goto/16 :goto_2

    .line 186
    :cond_0
    iget-object p1, p0, Lcom/android/camera/ui/SeekBarControlUI$4;->this$0:Lcom/android/camera/ui/SeekBarControlUI;

    iget-object v0, p1, Lcom/android/camera/ui/SeekBarControlUI;->selectorKey:Ljava/lang/String;

    iput-object v0, p1, Lcom/android/camera/ui/SeekBarControlUI;->key:Ljava/lang/String;

    .line 188
    iget-object p1, p1, Lcom/android/camera/ui/SeekBarControlUI;->listKey:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    const/4 v0, 0x1

    if-gt p1, v0, :cond_4

    .line 189
    iget-object p1, p0, Lcom/android/camera/ui/SeekBarControlUI$4;->this$0:Lcom/android/camera/ui/SeekBarControlUI;

    iget-boolean v1, p1, Lcom/android/camera/ui/SeekBarControlUI;->showSeekBar:Z

    const/16 v2, 0xc

    const/4 v3, 0x0

    if-eqz v1, :cond_2

    .line 190
    iget-object p1, p1, Lcom/android/camera/ui/SeekBarControlUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {p1}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result p1

    if-ne p1, v2, :cond_1

    .line 191
    iget-object p1, p0, Lcom/android/camera/ui/SeekBarControlUI$4;->this$0:Lcom/android/camera/ui/SeekBarControlUI;

    invoke-virtual {p1, v3}, Lcom/android/camera/ui/SeekBarControlUI;->setSeekBarUIVisibility(Z)V

    goto :goto_0

    .line 193
    :cond_1
    iget-object p1, p0, Lcom/android/camera/ui/SeekBarControlUI$4;->this$0:Lcom/android/camera/ui/SeekBarControlUI;

    invoke-virtual {p1, v3}, Lcom/android/camera/ui/SeekBarControlUI;->setBeautySeekBarUIVisibility(Z)V

    .line 195
    :goto_0
    iget-object p0, p0, Lcom/android/camera/ui/SeekBarControlUI$4;->this$0:Lcom/android/camera/ui/SeekBarControlUI;

    iget-object p0, p0, Lcom/android/camera/ui/SeekBarControlUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/camera/CaptureUI;->initRulerViewPosition()V

    goto :goto_2

    .line 197
    :cond_2
    invoke-virtual {p1, v3}, Lcom/android/camera/ui/SeekBarControlUI;->setSelectorUIVisibility(Z)V

    .line 198
    iget-object p1, p0, Lcom/android/camera/ui/SeekBarControlUI$4;->this$0:Lcom/android/camera/ui/SeekBarControlUI;

    iget-object p1, p1, Lcom/android/camera/ui/SeekBarControlUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {p1}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result p1

    if-ne p1, v2, :cond_3

    .line 199
    iget-object p1, p0, Lcom/android/camera/ui/SeekBarControlUI$4;->this$0:Lcom/android/camera/ui/SeekBarControlUI;

    invoke-virtual {p1, v0}, Lcom/android/camera/ui/SeekBarControlUI;->setSeekBarUIVisibility(Z)V

    .line 200
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object p1

    iget-object v0, p0, Lcom/android/camera/ui/SeekBarControlUI$4;->this$0:Lcom/android/camera/ui/SeekBarControlUI;

    iget-object v0, v0, Lcom/android/camera/ui/SeekBarControlUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxy()Lcom/android/camera/IModuleProxy;

    move-result-object v0

    invoke-interface {v0}, Lcom/android/camera/IModuleProxy;->getCameraID()I

    move-result v0

    const-string v1, "pref_camera2_bokeh_beauty_key"

    invoke-virtual {p1, v1, v0}, Lcom/android/camera/SettingsManager;->getValue(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p1

    .line 201
    iget-object v0, p0, Lcom/android/camera/ui/SeekBarControlUI$4;->this$0:Lcom/android/camera/ui/SeekBarControlUI;

    iget-object v0, v0, Lcom/android/camera/ui/SeekBarControlUI;->seekBar:Landroid/widget/SeekBar;

    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1

    invoke-virtual {v0, p1}, Landroid/widget/SeekBar;->setProgress(I)V

    goto :goto_1

    .line 203
    :cond_3
    iget-object p1, p0, Lcom/android/camera/ui/SeekBarControlUI$4;->this$0:Lcom/android/camera/ui/SeekBarControlUI;

    invoke-virtual {p1, v0}, Lcom/android/camera/ui/SeekBarControlUI;->setBeautySeekBarUIVisibility(Z)V

    .line 205
    :goto_1
    iget-object p0, p0, Lcom/android/camera/ui/SeekBarControlUI$4;->this$0:Lcom/android/camera/ui/SeekBarControlUI;

    iget-object p0, p0, Lcom/android/camera/ui/SeekBarControlUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->closeSettingPopupList()Z

    goto :goto_2

    .line 208
    :cond_4
    iget-object p1, p0, Lcom/android/camera/ui/SeekBarControlUI$4;->this$0:Lcom/android/camera/ui/SeekBarControlUI;

    iget-boolean v1, p1, Lcom/android/camera/ui/SeekBarControlUI;->showSeekBar:Z

    if-eqz v1, :cond_5

    iget-boolean v2, p1, Lcom/android/camera/ui/SeekBarControlUI;->showSelector:Z

    if-eqz v2, :cond_5

    .line 209
    invoke-virtual {p1, v0}, Lcom/android/camera/ui/SeekBarControlUI;->hideWithAnim(I)V

    goto :goto_2

    :cond_5
    if-nez v1, :cond_6

    .line 211
    iget-boolean v1, p1, Lcom/android/camera/ui/SeekBarControlUI;->showSelector:Z

    if-eqz v1, :cond_6

    .line 212
    invoke-virtual {p1, v0}, Lcom/android/camera/ui/SeekBarControlUI;->showWithAnim(I)V

    goto :goto_2

    .line 214
    :cond_6
    invoke-virtual {p1, v0}, Lcom/android/camera/ui/SeekBarControlUI;->showWithAnim(I)V

    .line 216
    iget-object p0, p0, Lcom/android/camera/ui/SeekBarControlUI$4;->this$0:Lcom/android/camera/ui/SeekBarControlUI;

    iget-object p0, p0, Lcom/android/camera/ui/SeekBarControlUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->closeSettingPopupList()Z

    :cond_7
    :goto_2
    return-void
.end method
