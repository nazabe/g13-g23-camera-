.class Lcom/android/camera/ui/SeekBarControlUI$3;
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

    .line 170
    iput-object p1, p0, Lcom/android/camera/ui/SeekBarControlUI$3;->this$0:Lcom/android/camera/ui/SeekBarControlUI;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 174
    iget-object p1, p0, Lcom/android/camera/ui/SeekBarControlUI$3;->this$0:Lcom/android/camera/ui/SeekBarControlUI;

    iget-object p1, p1, Lcom/android/camera/ui/SeekBarControlUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {p1}, Lcom/android/camera/CameraActivity;->getCurrentModule()Lcom/android/camera/CaptureModule;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/camera/CaptureModule;->isTakingPicture()Z

    move-result p1

    if-nez p1, :cond_1

    iget-object p1, p0, Lcom/android/camera/ui/SeekBarControlUI$3;->this$0:Lcom/android/camera/ui/SeekBarControlUI;

    iget-object p1, p1, Lcom/android/camera/ui/SeekBarControlUI;->mActivity:Lcom/android/camera/CameraActivity;

    .line 175
    invoke-virtual {p1}, Lcom/android/camera/CameraActivity;->isSwitchingMode()Z

    move-result p1

    if-eqz p1, :cond_0

    goto :goto_0

    .line 176
    :cond_0
    iget-object p0, p0, Lcom/android/camera/ui/SeekBarControlUI$3;->this$0:Lcom/android/camera/ui/SeekBarControlUI;

    iget-object p0, p0, Lcom/android/camera/ui/SeekBarControlUI;->mActivity:Lcom/android/camera/CameraActivity;

    const/4 p1, 0x2

    invoke-virtual {p0, p1}, Lcom/android/camera/CameraActivity;->onModuleSelected(I)V

    :cond_1
    :goto_0
    return-void
.end method
