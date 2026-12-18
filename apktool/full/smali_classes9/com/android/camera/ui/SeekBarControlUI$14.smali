.class Lcom/android/camera/ui/SeekBarControlUI$14;
.super Ljava/lang/Object;
.source "SeekBarControlUI.java"

# interfaces
.implements Landroid/widget/SeekBar$OnSeekBarChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/ui/SeekBarControlUI;->initSeekBarUI()V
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

    .line 582
    iput-object p1, p0, Lcom/android/camera/ui/SeekBarControlUI$14;->this$0:Lcom/android/camera/ui/SeekBarControlUI;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onProgressChanged(Landroid/widget/SeekBar;IZ)V
    .locals 4

    .line 598
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object p1

    iget-object p3, p0, Lcom/android/camera/ui/SeekBarControlUI$14;->this$0:Lcom/android/camera/ui/SeekBarControlUI;

    iget-object p3, p3, Lcom/android/camera/ui/SeekBarControlUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {p3}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxy()Lcom/android/camera/IModuleProxy;

    move-result-object p3

    invoke-interface {p3}, Lcom/android/camera/IModuleProxy;->getCameraID()I

    move-result p3

    const-string v0, "pref_camera2_beauty_skin_key"

    invoke-virtual {p1, v0, p3}, Lcom/android/camera/SettingsManager;->getValue(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p1

    const-string p3, "4"

    if-nez p1, :cond_0

    .line 600
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v1

    iget-object v2, p0, Lcom/android/camera/ui/SeekBarControlUI$14;->this$0:Lcom/android/camera/ui/SeekBarControlUI;

    iget-object v2, v2, Lcom/android/camera/ui/SeekBarControlUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v2}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxy()Lcom/android/camera/IModuleProxy;

    move-result-object v2

    invoke-interface {v2}, Lcom/android/camera/IModuleProxy;->getCameraID()I

    move-result v2

    invoke-virtual {v1, v0, p3, v2}, Lcom/android/camera/SettingsManager;->setValue(Ljava/lang/String;Ljava/lang/String;I)Z

    :cond_0
    if-nez p1, :cond_1

    move-object p1, p3

    .line 602
    :cond_1
    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    .line 603
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object p1

    iget-object p3, p0, Lcom/android/camera/ui/SeekBarControlUI$14;->this$0:Lcom/android/camera/ui/SeekBarControlUI;

    iget-object p3, p3, Lcom/android/camera/ui/SeekBarControlUI;->key:Ljava/lang/String;

    invoke-static {p2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/android/camera/ui/SeekBarControlUI$14;->this$0:Lcom/android/camera/ui/SeekBarControlUI;

    iget-object v2, v2, Lcom/android/camera/ui/SeekBarControlUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v2}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxy()Lcom/android/camera/IModuleProxy;

    move-result-object v2

    invoke-interface {v2}, Lcom/android/camera/IModuleProxy;->getCameraID()I

    move-result v2

    invoke-virtual {p1, p3, v1, v2}, Lcom/android/camera/SettingsManager;->setValue(Ljava/lang/String;Ljava/lang/String;I)Z

    .line 604
    iget-object p1, p0, Lcom/android/camera/ui/SeekBarControlUI$14;->this$0:Lcom/android/camera/ui/SeekBarControlUI;

    iget-object p1, p1, Lcom/android/camera/ui/SeekBarControlUI;->key:Ljava/lang/String;

    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result p3

    const/4 v1, 0x1

    const/4 v2, 0x0

    const/4 v3, -0x1

    sparse-switch p3, :sswitch_data_0

    goto :goto_0

    :sswitch_0
    const-string p3, "pref_camera2_bokeh_beauty_key"

    invoke-virtual {p1, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_2

    goto :goto_0

    :cond_2
    const/4 v3, 0x2

    goto :goto_0

    :sswitch_1
    const-string p3, "pref_camera2_manual_exposure_key"

    invoke-virtual {p1, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_3

    goto :goto_0

    :cond_3
    move v3, v1

    goto :goto_0

    :sswitch_2
    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_4

    goto :goto_0

    :cond_4
    move v3, v2

    :goto_0
    packed-switch v3, :pswitch_data_0

    goto :goto_3

    .line 613
    :pswitch_0
    iget-object p0, p0, Lcom/android/camera/ui/SeekBarControlUI$14;->this$0:Lcom/android/camera/ui/SeekBarControlUI;

    if-eqz p2, :cond_5

    goto :goto_1

    :cond_5
    move v1, v2

    :goto_1
    invoke-virtual {p0, v1}, Lcom/android/camera/ui/SeekBarControlUI;->setFaceBeautyBtnBackground(Z)V

    goto :goto_3

    .line 616
    :pswitch_1
    iget-object p0, p0, Lcom/android/camera/ui/SeekBarControlUI$14;->this$0:Lcom/android/camera/ui/SeekBarControlUI;

    invoke-virtual {p0}, Lcom/android/camera/ui/SeekBarControlUI;->getLongExpBtn()Lcom/android/camera/ui/RotateButton;

    move-result-object p0

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, ""

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    goto :goto_3

    .line 606
    :pswitch_2
    iget-object p0, p0, Lcom/android/camera/ui/SeekBarControlUI$14;->this$0:Lcom/android/camera/ui/SeekBarControlUI;

    iget-object p1, p0, Lcom/android/camera/ui/SeekBarControlUI;->key:Ljava/lang/String;

    iput-object p1, p0, Lcom/android/camera/ui/SeekBarControlUI;->selectorKey:Ljava/lang/String;

    if-eqz p2, :cond_6

    goto :goto_2

    :cond_6
    move v1, v2

    .line 607
    :goto_2
    invoke-virtual {p0, v1}, Lcom/android/camera/ui/SeekBarControlUI;->setFaceBeautyBtnBackground(Z)V

    :goto_3
    return-void

    nop

    :sswitch_data_0
    .sparse-switch
        -0x68be3bae -> :sswitch_2
        0x40667552 -> :sswitch_1
        0x7b37db28 -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public onStartTrackingTouch(Landroid/widget/SeekBar;)V
    .locals 0

    .line 0
    return-void
.end method

.method public onStopTrackingTouch(Landroid/widget/SeekBar;)V
    .locals 0

    .line 0
    return-void
.end method
