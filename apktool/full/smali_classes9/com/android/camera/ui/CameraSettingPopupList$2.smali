.class Lcom/android/camera/ui/CameraSettingPopupList$2;
.super Landroid/animation/AnimatorListenerAdapter;
.source "CameraSettingPopupList.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/ui/CameraSettingPopupList;->initHideAnimatorListener()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/camera/ui/CameraSettingPopupList;


# direct methods
.method constructor <init>(Lcom/android/camera/ui/CameraSettingPopupList;)V
    .locals 0

    .line 494
    iput-object p1, p0, Lcom/android/camera/ui/CameraSettingPopupList$2;->this$0:Lcom/android/camera/ui/CameraSettingPopupList;

    invoke-direct {p0}, Landroid/animation/AnimatorListenerAdapter;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationEnd(Landroid/animation/Animator;)V
    .locals 1

    .line 501
    iget-object p1, p0, Lcom/android/camera/ui/CameraSettingPopupList$2;->this$0:Lcom/android/camera/ui/CameraSettingPopupList;

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setClickable(Z)V

    .line 502
    iget-object p1, p0, Lcom/android/camera/ui/CameraSettingPopupList$2;->this$0:Lcom/android/camera/ui/CameraSettingPopupList;

    invoke-virtual {p1}, Landroid/widget/ImageView;->getContext()Landroid/content/Context;

    move-result-object p1

    check-cast p1, Lcom/android/camera/CameraActivity;

    invoke-virtual {p1}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/camera/CaptureUI;->isCountingDown()Z

    move-result p1

    if-nez p1, :cond_0

    .line 503
    iget-object p1, p0, Lcom/android/camera/ui/CameraSettingPopupList$2;->this$0:Lcom/android/camera/ui/CameraSettingPopupList;

    invoke-virtual {p1}, Landroid/widget/ImageView;->getContext()Landroid/content/Context;

    move-result-object p1

    check-cast p1, Lcom/android/camera/CameraActivity;

    invoke-virtual {p1}, Lcom/android/camera/CameraActivity;->getSettingLayoutContainer()Landroid/widget/FrameLayout;

    move-result-object p1

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/widget/FrameLayout;->setVisibility(I)V

    .line 505
    :cond_0
    iget-object p1, p0, Lcom/android/camera/ui/CameraSettingPopupList$2;->this$0:Lcom/android/camera/ui/CameraSettingPopupList;

    invoke-virtual {p1}, Lcom/android/camera/ui/CameraSettingPopupList;->showsPopup()Z

    move-result p1

    if-nez p1, :cond_1

    iget-object p1, p0, Lcom/android/camera/ui/CameraSettingPopupList$2;->this$0:Lcom/android/camera/ui/CameraSettingPopupList;

    invoke-static {p1}, Lcom/android/camera/ui/CameraSettingPopupList;->access$000(Lcom/android/camera/ui/CameraSettingPopupList;)Landroid/view/View;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 506
    iget-object p1, p0, Lcom/android/camera/ui/CameraSettingPopupList$2;->this$0:Lcom/android/camera/ui/CameraSettingPopupList;

    invoke-static {p1}, Lcom/android/camera/ui/CameraSettingPopupList;->access$200(Lcom/android/camera/ui/CameraSettingPopupList;)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/view/ViewGroup;

    iget-object v0, p0, Lcom/android/camera/ui/CameraSettingPopupList$2;->this$0:Lcom/android/camera/ui/CameraSettingPopupList;

    invoke-static {v0}, Lcom/android/camera/ui/CameraSettingPopupList;->access$100(Lcom/android/camera/ui/CameraSettingPopupList;)Landroid/widget/LinearLayout;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    .line 507
    iget-object p1, p0, Lcom/android/camera/ui/CameraSettingPopupList$2;->this$0:Lcom/android/camera/ui/CameraSettingPopupList;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lcom/android/camera/ui/CameraSettingPopupList;->access$002(Lcom/android/camera/ui/CameraSettingPopupList;Landroid/view/View;)Landroid/view/View;

    .line 508
    iget-object p0, p0, Lcom/android/camera/ui/CameraSettingPopupList$2;->this$0:Lcom/android/camera/ui/CameraSettingPopupList;

    invoke-static {p0, v0}, Lcom/android/camera/ui/CameraSettingPopupList;->access$102(Lcom/android/camera/ui/CameraSettingPopupList;Landroid/widget/LinearLayout;)Landroid/widget/LinearLayout;

    :cond_1
    return-void
.end method

.method public onAnimationStart(Landroid/animation/Animator;)V
    .locals 0

    .line 497
    iget-object p0, p0, Lcom/android/camera/ui/CameraSettingPopupList$2;->this$0:Lcom/android/camera/ui/CameraSettingPopupList;

    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Landroid/widget/ImageView;->setClickable(Z)V

    return-void
.end method
