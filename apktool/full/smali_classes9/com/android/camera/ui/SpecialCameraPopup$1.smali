.class Lcom/android/camera/ui/SpecialCameraPopup$1;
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

    .line 672
    iput-object p1, p0, Lcom/android/camera/ui/SpecialCameraPopup$1;->this$0:Lcom/android/camera/ui/SpecialCameraPopup;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 675
    iget-object p1, p0, Lcom/android/camera/ui/SpecialCameraPopup$1;->this$0:Lcom/android/camera/ui/SpecialCameraPopup;

    invoke-static {p1}, Lcom/android/camera/ui/SpecialCameraPopup;->access$000(Lcom/android/camera/ui/SpecialCameraPopup;)Landroid/content/Context;

    move-result-object p1

    check-cast p1, Lcom/android/camera/CameraActivity;

    invoke-virtual {p1}, Lcom/android/camera/CameraActivity;->getCurrentModule()Lcom/android/camera/CaptureModule;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/camera/CaptureModule;->isTakingPicture()Z

    move-result p1

    if-nez p1, :cond_1

    iget-object p1, p0, Lcom/android/camera/ui/SpecialCameraPopup$1;->this$0:Lcom/android/camera/ui/SpecialCameraPopup;

    .line 676
    invoke-static {p1}, Lcom/android/camera/ui/SpecialCameraPopup;->access$000(Lcom/android/camera/ui/SpecialCameraPopup;)Landroid/content/Context;

    move-result-object p1

    check-cast p1, Lcom/android/camera/CameraActivity;

    invoke-virtual {p1}, Lcom/android/camera/CameraActivity;->isSwitchingMode()Z

    move-result p1

    if-eqz p1, :cond_0

    goto :goto_0

    .line 677
    :cond_0
    iget-object p0, p0, Lcom/android/camera/ui/SpecialCameraPopup$1;->this$0:Lcom/android/camera/ui/SpecialCameraPopup;

    invoke-virtual {p0}, Lcom/android/camera/ui/SpecialCameraPopup;->showTabEdit()V

    :cond_1
    :goto_0
    return-void
.end method
