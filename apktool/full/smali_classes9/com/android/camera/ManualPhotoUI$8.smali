.class Lcom/android/camera/ManualPhotoUI$8;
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

    .line 525
    iput-object p1, p0, Lcom/android/camera/ManualPhotoUI$8;->this$0:Lcom/android/camera/ManualPhotoUI;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    const-string p1, "CAM_ManualPhotoUI"

    const-string v0, "mFocusButton onClicked>>>>>>>"

    .line 528
    invoke-static {p1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 529
    iget-object p1, p0, Lcom/android/camera/ManualPhotoUI$8;->this$0:Lcom/android/camera/ManualPhotoUI;

    invoke-virtual {p1}, Lcom/android/camera/ManualPhotoUI;->showFocus()V

    .line 530
    iget-object p1, p0, Lcom/android/camera/ManualPhotoUI$8;->this$0:Lcom/android/camera/ManualPhotoUI;

    const-string v0, "AF"

    invoke-static {p1, v0}, Lcom/android/camera/ManualPhotoUI;->access$1100(Lcom/android/camera/ManualPhotoUI;Ljava/lang/String;)V

    .line 531
    iget-object p1, p0, Lcom/android/camera/ManualPhotoUI$8;->this$0:Lcom/android/camera/ManualPhotoUI;

    invoke-static {p1}, Lcom/android/camera/ManualPhotoUI;->access$1200(Lcom/android/camera/ManualPhotoUI;)Landroid/widget/ImageButton;

    move-result-object v1

    invoke-static {p1, v0, v1}, Lcom/android/camera/ManualPhotoUI;->access$1300(Lcom/android/camera/ManualPhotoUI;Ljava/lang/String;Landroid/widget/ImageButton;)V

    .line 534
    iget-object p1, p0, Lcom/android/camera/ManualPhotoUI$8;->this$0:Lcom/android/camera/ManualPhotoUI;

    invoke-static {p1}, Lcom/android/camera/ManualPhotoUI;->access$1000(Lcom/android/camera/ManualPhotoUI;)Lcom/android/camera/CameraActivity;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object p1

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Lcom/android/camera/CaptureUI;->setRulerViewVisibility(Z)V

    .line 535
    iget-object p0, p0, Lcom/android/camera/ManualPhotoUI$8;->this$0:Lcom/android/camera/ManualPhotoUI;

    invoke-static {p0}, Lcom/android/camera/ManualPhotoUI;->access$1000(Lcom/android/camera/ManualPhotoUI;)Lcom/android/camera/CameraActivity;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object p0

    invoke-virtual {p0, v0}, Lcom/android/camera/CaptureUI;->setRulerBackgroundVisible(Z)V

    return-void
.end method
