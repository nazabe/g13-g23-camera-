.class Lcom/android/camera/CaptureUI$41;
.super Ljava/lang/Object;
.source "CaptureUI.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/CaptureUI;->showCapturedImageForReview([BI)V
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

    .line 1981
    iput-object p1, p0, Lcom/android/camera/CaptureUI$41;->this$0:Lcom/android/camera/CaptureUI;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 1984
    iget-object p1, p0, Lcom/android/camera/CaptureUI$41;->this$0:Lcom/android/camera/CaptureUI;

    invoke-static {p1}, Lcom/android/camera/CaptureUI;->access$500(Lcom/android/camera/CaptureUI;)Lcom/android/camera/CaptureModule;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/camera/CaptureModule;->onCaptureRetake()V

    .line 1985
    iget-object p1, p0, Lcom/android/camera/CaptureUI$41;->this$0:Lcom/android/camera/CaptureUI;

    invoke-static {p1}, Lcom/android/camera/CaptureUI;->access$1700(Lcom/android/camera/CaptureUI;)Landroid/widget/FrameLayout;

    move-result-object p1

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/widget/FrameLayout;->setVisibility(I)V

    .line 1986
    iget-object p1, p0, Lcom/android/camera/CaptureUI$41;->this$0:Lcom/android/camera/CaptureUI;

    invoke-static {p1}, Lcom/android/camera/CaptureUI;->access$1800(Lcom/android/camera/CaptureUI;)Landroid/widget/ImageView;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 1987
    iget-object p1, p0, Lcom/android/camera/CaptureUI$41;->this$0:Lcom/android/camera/CaptureUI;

    const/4 v0, 0x1

    invoke-virtual {p1, v0, v0}, Lcom/android/camera/CaptureUI;->setControlPanelToggleButtonPosition(ZZ)V

    .line 1988
    iget-object p1, p0, Lcom/android/camera/CaptureUI$41;->this$0:Lcom/android/camera/CaptureUI;

    invoke-virtual {p1, v0}, Lcom/android/camera/CaptureUI;->showIntentIconUI(Z)V

    .line 1989
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object p1

    iget-object v1, p0, Lcom/android/camera/CaptureUI$41;->this$0:Lcom/android/camera/CaptureUI;

    invoke-static {v1}, Lcom/android/camera/CaptureUI;->access$500(Lcom/android/camera/CaptureUI;)Lcom/android/camera/CaptureModule;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/camera/CaptureModule;->getCameraId()I

    move-result v1

    invoke-virtual {p1, v1}, Lcom/android/camera/SettingsManager;->isFacingFront(I)Z

    move-result p1

    .line 1990
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/camera/SettingsManager;->isSupportZoomViewModule()Z

    move-result v1

    if-nez p1, :cond_0

    if-eqz v1, :cond_0

    .line 1991
    iget-object p0, p0, Lcom/android/camera/CaptureUI$41;->this$0:Lcom/android/camera/CaptureUI;

    invoke-virtual {p0, v0}, Lcom/android/camera/CaptureUI;->setZoomLayoutVisibility(Z)V

    :cond_0
    return-void
.end method
