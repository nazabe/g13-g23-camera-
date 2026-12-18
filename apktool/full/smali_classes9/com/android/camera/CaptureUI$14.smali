.class Lcom/android/camera/CaptureUI$14;
.super Ljava/lang/Object;
.source "CaptureUI.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/CaptureUI;->initZoomView()V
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

    .line 917
    iput-object p1, p0, Lcom/android/camera/CaptureUI$14;->this$0:Lcom/android/camera/CaptureUI;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 5

    const-string p1, "zoom main onClick"

    const-string v0, "CAM_CaptureUI"

    .line 920
    invoke-static {v0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 921
    iget-object p1, p0, Lcom/android/camera/CaptureUI$14;->this$0:Lcom/android/camera/CaptureUI;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    invoke-static {p1, v1, v2}, Lcom/android/camera/CaptureUI;->access$1102(Lcom/android/camera/CaptureUI;J)J

    .line 922
    iget-object p1, p0, Lcom/android/camera/CaptureUI$14;->this$0:Lcom/android/camera/CaptureUI;

    invoke-static {p1}, Lcom/android/camera/CaptureUI;->access$1100(Lcom/android/camera/CaptureUI;)J

    move-result-wide v1

    iget-object p1, p0, Lcom/android/camera/CaptureUI$14;->this$0:Lcom/android/camera/CaptureUI;

    invoke-static {p1}, Lcom/android/camera/CaptureUI;->access$1200(Lcom/android/camera/CaptureUI;)J

    move-result-wide v3

    sub-long/2addr v1, v3

    const-wide/16 v3, 0x12c

    cmp-long p1, v1, v3

    if-gez p1, :cond_0

    const-string p0, "zoom main onClick return."

    .line 923
    invoke-static {v0, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 926
    :cond_0
    iget-object p1, p0, Lcom/android/camera/CaptureUI$14;->this$0:Lcom/android/camera/CaptureUI;

    invoke-static {p1}, Lcom/android/camera/CaptureUI;->access$1100(Lcom/android/camera/CaptureUI;)J

    move-result-wide v1

    invoke-static {p1, v1, v2}, Lcom/android/camera/CaptureUI;->access$1202(Lcom/android/camera/CaptureUI;J)J

    .line 927
    iget-object p1, p0, Lcom/android/camera/CaptureUI$14;->this$0:Lcom/android/camera/CaptureUI;

    invoke-static {p1}, Lcom/android/camera/CaptureUI;->access$500(Lcom/android/camera/CaptureUI;)Lcom/android/camera/CaptureModule;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/camera/CaptureModule;->isTakingPicture()Z

    move-result p1

    if-eqz p1, :cond_1

    const-string p0, "mQuickZoomView click return for capturing"

    .line 928
    invoke-static {v0, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 932
    :cond_1
    iget-object p1, p0, Lcom/android/camera/CaptureUI$14;->this$0:Lcom/android/camera/CaptureUI;

    invoke-static {p1}, Lcom/android/camera/CaptureUI;->access$300(Lcom/android/camera/CaptureUI;)Lcom/android/camera/CameraActivity;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndexForQuick()I

    move-result p1

    const/16 v0, 0x8

    if-ne p1, v0, :cond_2

    .line 933
    iget-object p1, p0, Lcom/android/camera/CaptureUI$14;->this$0:Lcom/android/camera/CaptureUI;

    invoke-static {p1}, Lcom/android/camera/CaptureUI;->access$300(Lcom/android/camera/CaptureUI;)Lcom/android/camera/CameraActivity;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f1207c7

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/android/camera/CaptureUI;->showProToast(Ljava/lang/String;)V

    .line 935
    :cond_2
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object p1

    const-string v0, "pref_camera2_moto_zoom_state_key"

    invoke-virtual {p1, v0}, Lcom/android/camera/SettingsManager;->getValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 936
    iget-object v0, p0, Lcom/android/camera/CaptureUI$14;->this$0:Lcom/android/camera/CaptureUI;

    invoke-static {v0}, Lcom/android/camera/CaptureUI;->access$300(Lcom/android/camera/CaptureUI;)Lcom/android/camera/CameraActivity;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCurrentModule()Lcom/android/camera/CaptureModule;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/CaptureModule;->getZoomValue()F

    move-result v0

    const-string v1, "zoom"

    .line 937
    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    const/high16 v2, 0x3f800000    # 1.0f

    if-eqz p1, :cond_3

    cmpl-float p1, v0, v2

    if-nez p1, :cond_3

    .line 938
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object p1

    const-string v0, "pref_camera2_ruler_view_key"

    const-string v1, "on"

    invoke-virtual {p1, v0, v1}, Lcom/android/camera/SettingsManager;->setValue(Ljava/lang/String;Ljava/lang/String;)Z

    .line 939
    iget-object p0, p0, Lcom/android/camera/CaptureUI$14;->this$0:Lcom/android/camera/CaptureUI;

    invoke-static {p0}, Lcom/android/camera/CaptureUI;->access$300(Lcom/android/camera/CaptureUI;)Lcom/android/camera/CameraActivity;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getMainHandler()Landroid/os/Handler;

    move-result-object p0

    const/16 p1, 0xcc

    invoke-virtual {p0, p1, v3, v4}, Landroid/os/Handler;->sendEmptyMessageDelayed(IJ)Z

    goto :goto_0

    .line 941
    :cond_3
    iget-object p1, p0, Lcom/android/camera/CaptureUI$14;->this$0:Lcom/android/camera/CaptureUI;

    invoke-virtual {p1, v1}, Lcom/android/camera/CaptureUI;->updateZoomState(Ljava/lang/String;)V

    .line 942
    iget-object p1, p0, Lcom/android/camera/CaptureUI$14;->this$0:Lcom/android/camera/CaptureUI;

    iget-object p1, p1, Lcom/android/camera/CaptureUI;->mQuickZoomView:Lcom/android/camera/ui/RotateTextView;

    const-string v0, "1x"

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 943
    invoke-static {}, Lcom/android/camera/util/CameraUtil;->isHighConfigDevice()Z

    move-result p1

    if-eqz p1, :cond_4

    iget-object p1, p0, Lcom/android/camera/CaptureUI$14;->this$0:Lcom/android/camera/CaptureUI;

    iget-object p1, p1, Lcom/android/camera/CaptureUI;->mWideZoomView:Lcom/android/camera/ui/RotateTextView;

    const-string v0, "0.5"

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 944
    :cond_4
    iget-object p1, p0, Lcom/android/camera/CaptureUI$14;->this$0:Lcom/android/camera/CaptureUI;

    invoke-virtual {p1, v2}, Lcom/android/camera/CaptureUI;->resetZoomRender(F)V

    .line 945
    iget-object p0, p0, Lcom/android/camera/CaptureUI$14;->this$0:Lcom/android/camera/CaptureUI;

    invoke-virtual {p0}, Lcom/android/camera/CaptureUI;->setRulerValue()V

    :goto_0
    return-void
.end method
