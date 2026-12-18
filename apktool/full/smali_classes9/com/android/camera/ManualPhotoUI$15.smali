.class Lcom/android/camera/ManualPhotoUI$15;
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

    .line 622
    iput-object p1, p0, Lcom/android/camera/ManualPhotoUI$15;->this$0:Lcom/android/camera/ManualPhotoUI;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 625
    iget-object p1, p0, Lcom/android/camera/ManualPhotoUI$15;->this$0:Lcom/android/camera/ManualPhotoUI;

    invoke-static {p1}, Lcom/android/camera/ManualPhotoUI;->access$2200(Lcom/android/camera/ManualPhotoUI;)Landroid/widget/RelativeLayout;

    move-result-object p1

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/widget/RelativeLayout;->setVisibility(I)V

    .line 626
    iget-object p1, p0, Lcom/android/camera/ManualPhotoUI$15;->this$0:Lcom/android/camera/ManualPhotoUI;

    const-string v0, "ISO"

    invoke-static {p1}, Lcom/android/camera/ManualPhotoUI;->access$1600(Lcom/android/camera/ManualPhotoUI;)Landroid/widget/ImageButton;

    move-result-object v1

    invoke-static {p1, v0, v1}, Lcom/android/camera/ManualPhotoUI;->access$1300(Lcom/android/camera/ManualPhotoUI;Ljava/lang/String;Landroid/widget/ImageButton;)V

    .line 627
    iget-object p1, p0, Lcom/android/camera/ManualPhotoUI$15;->this$0:Lcom/android/camera/ManualPhotoUI;

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Lcom/android/camera/ManualPhotoUI;->setResetLayoutVisibility(Z)V

    .line 629
    iget-object p1, p0, Lcom/android/camera/ManualPhotoUI$15;->this$0:Lcom/android/camera/ManualPhotoUI;

    invoke-static {p1}, Lcom/android/camera/ManualPhotoUI;->access$2000(Lcom/android/camera/ManualPhotoUI;)Landroid/widget/LinearLayout;

    move-result-object p1

    const/4 v1, 0x0

    invoke-virtual {p1, v1}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 630
    iget-object p0, p0, Lcom/android/camera/ManualPhotoUI$15;->this$0:Lcom/android/camera/ManualPhotoUI;

    invoke-static {p0}, Lcom/android/camera/ManualPhotoUI;->access$1000(Lcom/android/camera/ManualPhotoUI;)Lcom/android/camera/CameraActivity;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object p0

    invoke-virtual {p0, v0}, Lcom/android/camera/CaptureUI;->setZoomLayoutVisibility(Z)V

    return-void
.end method
