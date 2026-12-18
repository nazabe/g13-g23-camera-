.class Lcom/android/camera/ui/SpecialCameraPopup$9;
.super Landroid/animation/AnimatorListenerAdapter;
.source "SpecialCameraPopup.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/ui/SpecialCameraPopup;->animateHidePopup()Z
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

    .line 1143
    iput-object p1, p0, Lcom/android/camera/ui/SpecialCameraPopup$9;->this$0:Lcom/android/camera/ui/SpecialCameraPopup;

    invoke-direct {p0}, Landroid/animation/AnimatorListenerAdapter;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationEnd(Landroid/animation/Animator;)V
    .locals 1

    .line 1146
    iget-object p1, p0, Lcom/android/camera/ui/SpecialCameraPopup$9;->this$0:Lcom/android/camera/ui/SpecialCameraPopup;

    invoke-virtual {p1}, Lcom/android/camera/ui/SpecialCameraPopup;->showsPopup()Z

    move-result p1

    if-nez p1, :cond_0

    iget-object p1, p0, Lcom/android/camera/ui/SpecialCameraPopup$9;->this$0:Lcom/android/camera/ui/SpecialCameraPopup;

    invoke-static {p1}, Lcom/android/camera/ui/SpecialCameraPopup;->access$400(Lcom/android/camera/ui/SpecialCameraPopup;)Landroid/view/View;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 1147
    iget-object p1, p0, Lcom/android/camera/ui/SpecialCameraPopup$9;->this$0:Lcom/android/camera/ui/SpecialCameraPopup;

    invoke-static {p1}, Lcom/android/camera/ui/SpecialCameraPopup;->access$400(Lcom/android/camera/ui/SpecialCameraPopup;)Landroid/view/View;

    move-result-object p1

    const/4 v0, 0x4

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    .line 1148
    iget-object p1, p0, Lcom/android/camera/ui/SpecialCameraPopup$9;->this$0:Lcom/android/camera/ui/SpecialCameraPopup;

    invoke-static {p1}, Lcom/android/camera/ui/SpecialCameraPopup;->access$500(Lcom/android/camera/ui/SpecialCameraPopup;)Landroid/view/ViewGroup;

    move-result-object p1

    iget-object v0, p0, Lcom/android/camera/ui/SpecialCameraPopup$9;->this$0:Lcom/android/camera/ui/SpecialCameraPopup;

    invoke-static {v0}, Lcom/android/camera/ui/SpecialCameraPopup;->access$400(Lcom/android/camera/ui/SpecialCameraPopup;)Landroid/view/View;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    .line 1149
    iget-object p1, p0, Lcom/android/camera/ui/SpecialCameraPopup$9;->this$0:Lcom/android/camera/ui/SpecialCameraPopup;

    invoke-static {p1}, Lcom/android/camera/ui/SpecialCameraPopup;->access$000(Lcom/android/camera/ui/SpecialCameraPopup;)Landroid/content/Context;

    move-result-object p1

    check-cast p1, Lcom/android/camera/CameraActivity;

    invoke-virtual {p1}, Lcom/android/camera/CameraActivity;->getPrivateLayoutContainer()Landroid/widget/FrameLayout;

    move-result-object p1

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/widget/FrameLayout;->setVisibility(I)V

    .line 1150
    iget-object p0, p0, Lcom/android/camera/ui/SpecialCameraPopup$9;->this$0:Lcom/android/camera/ui/SpecialCameraPopup;

    const/4 p1, 0x0

    invoke-static {p0, p1}, Lcom/android/camera/ui/SpecialCameraPopup;->access$402(Lcom/android/camera/ui/SpecialCameraPopup;Landroid/view/View;)Landroid/view/View;

    :cond_0
    return-void
.end method
