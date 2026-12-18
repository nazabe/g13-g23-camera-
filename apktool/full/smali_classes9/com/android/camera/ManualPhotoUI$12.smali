.class Lcom/android/camera/ManualPhotoUI$12;
.super Ljava/lang/Object;
.source "ManualPhotoUI.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/ManualPhotoUI;->setOnclickListener()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/camera/ManualPhotoUI;


# direct methods
.method constructor <init>(Lcom/android/camera/ManualPhotoUI;)V
    .locals 0

    .line 578
    iput-object p1, p0, Lcom/android/camera/ManualPhotoUI$12;->this$0:Lcom/android/camera/ManualPhotoUI;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    .line 581
    iget-object p1, p0, Lcom/android/camera/ManualPhotoUI$12;->this$0:Lcom/android/camera/ManualPhotoUI;

    invoke-static {p1}, Lcom/android/camera/ManualPhotoUI;->access$1700(Lcom/android/camera/ManualPhotoUI;)Z

    move-result p1

    const/4 v0, 0x0

    if-eqz p1, :cond_0

    .line 582
    iget-object p1, p0, Lcom/android/camera/ManualPhotoUI$12;->this$0:Lcom/android/camera/ManualPhotoUI;

    invoke-virtual {p1}, Lcom/android/camera/ManualPhotoUI;->showEV()V

    .line 583
    iget-object p1, p0, Lcom/android/camera/ManualPhotoUI$12;->this$0:Lcom/android/camera/ManualPhotoUI;

    const-string v1, "EV"

    invoke-static {p1, v1}, Lcom/android/camera/ManualPhotoUI;->access$1100(Lcom/android/camera/ManualPhotoUI;Ljava/lang/String;)V

    .line 584
    iget-object p1, p0, Lcom/android/camera/ManualPhotoUI$12;->this$0:Lcom/android/camera/ManualPhotoUI;

    invoke-static {p1}, Lcom/android/camera/ManualPhotoUI;->access$1800(Lcom/android/camera/ManualPhotoUI;)Landroid/widget/ImageButton;

    move-result-object v2

    invoke-static {p1, v1, v2}, Lcom/android/camera/ManualPhotoUI;->access$1300(Lcom/android/camera/ManualPhotoUI;Ljava/lang/String;Landroid/widget/ImageButton;)V

    .line 587
    iget-object p1, p0, Lcom/android/camera/ManualPhotoUI$12;->this$0:Lcom/android/camera/ManualPhotoUI;

    invoke-static {p1}, Lcom/android/camera/ManualPhotoUI;->access$1000(Lcom/android/camera/ManualPhotoUI;)Lcom/android/camera/CameraActivity;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object p1

    invoke-virtual {p1, v0}, Lcom/android/camera/CaptureUI;->setRulerViewVisibility(Z)V

    .line 588
    iget-object p0, p0, Lcom/android/camera/ManualPhotoUI$12;->this$0:Lcom/android/camera/ManualPhotoUI;

    invoke-static {p0}, Lcom/android/camera/ManualPhotoUI;->access$1000(Lcom/android/camera/ManualPhotoUI;)Lcom/android/camera/CameraActivity;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object p0

    invoke-virtual {p0, v0}, Lcom/android/camera/CaptureUI;->setRulerBackgroundVisible(Z)V

    goto :goto_0

    .line 591
    :cond_0
    iget-object p0, p0, Lcom/android/camera/ManualPhotoUI$12;->this$0:Lcom/android/camera/ManualPhotoUI;

    invoke-static {p0}, Lcom/android/camera/ManualPhotoUI;->access$1000(Lcom/android/camera/ManualPhotoUI;)Lcom/android/camera/CameraActivity;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getCurrentModule()Lcom/android/camera/CaptureModule;

    move-result-object p0

    const p1, 0x7f120005

    invoke-virtual {p0, p1, v0, v0}, Lcom/android/camera/CaptureModule;->showRotateToast(IIZ)V

    const-string p0, "CAM_ManualPhotoUI"

    const-string p1, "Unable_to_adjust_exposure_compensation>>>>>>>"

    .line 592
    invoke-static {p0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :goto_0
    return-void
.end method
