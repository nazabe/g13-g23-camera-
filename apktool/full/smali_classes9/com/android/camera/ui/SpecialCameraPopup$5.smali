.class Lcom/android/camera/ui/SpecialCameraPopup$5;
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

    .line 709
    iput-object p1, p0, Lcom/android/camera/ui/SpecialCameraPopup$5;->this$0:Lcom/android/camera/ui/SpecialCameraPopup;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 713
    iget-object p1, p0, Lcom/android/camera/ui/SpecialCameraPopup$5;->this$0:Lcom/android/camera/ui/SpecialCameraPopup;

    iget-boolean v0, p1, Lcom/android/camera/ui/SpecialCameraPopup;->mShowingModeInformation:Z

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    .line 714
    invoke-virtual {p1}, Lcom/android/camera/ui/SpecialCameraPopup;->hideInformationList()V

    goto :goto_0

    .line 716
    :cond_0
    invoke-static {p1}, Lcom/android/camera/ui/SpecialCameraPopup;->access$000(Lcom/android/camera/ui/SpecialCameraPopup;)Landroid/content/Context;

    move-result-object p1

    check-cast p1, Lcom/android/camera/CameraActivity;

    invoke-virtual {p1}, Lcom/android/camera/CameraActivity;->getAnimationManager()Lcom/android/camera/AnimationManager;

    move-result-object p1

    iget-object p0, p0, Lcom/android/camera/ui/SpecialCameraPopup$5;->this$0:Lcom/android/camera/ui/SpecialCameraPopup;

    invoke-static {p0}, Lcom/android/camera/ui/SpecialCameraPopup;->access$200(Lcom/android/camera/ui/SpecialCameraPopup;)I

    move-result p0

    invoke-virtual {p1, p0}, Lcom/android/camera/AnimationManager;->moveToPositon(I)V

    :goto_0
    return-void
.end method
