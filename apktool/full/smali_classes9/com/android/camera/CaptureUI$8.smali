.class Lcom/android/camera/CaptureUI$8;
.super Ljava/lang/Object;
.source "CaptureUI.java"

# interfaces
.implements Lcom/android/camera/ui/frontsoftlight/FrontSoftLightView$OnFrontSoftLightListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/CaptureUI;->findView()V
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

    .line 697
    iput-object p1, p0, Lcom/android/camera/CaptureUI$8;->this$0:Lcom/android/camera/CaptureUI;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public dismiss()V
    .locals 2

    .line 713
    iget-object v0, p0, Lcom/android/camera/CaptureUI$8;->this$0:Lcom/android/camera/CaptureUI;

    invoke-static {v0}, Lcom/android/camera/CaptureUI;->access$700(Lcom/android/camera/CaptureUI;)Lcom/android/camera/ui/RoundTextureView;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 714
    iget-object v0, p0, Lcom/android/camera/CaptureUI$8;->this$0:Lcom/android/camera/CaptureUI;

    invoke-static {v0}, Lcom/android/camera/CaptureUI;->access$700(Lcom/android/camera/CaptureUI;)Lcom/android/camera/ui/RoundTextureView;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/TextureView;->setOpaque(Z)V

    .line 716
    :cond_0
    iget-object p0, p0, Lcom/android/camera/CaptureUI$8;->this$0:Lcom/android/camera/CaptureUI;

    invoke-static {p0}, Lcom/android/camera/CaptureUI;->access$300(Lcom/android/camera/CaptureUI;)Lcom/android/camera/CameraActivity;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->makeFrontSoftUIBack()V

    return-void
.end method

.method public show()V
    .locals 2

    .line 700
    iget-object v0, p0, Lcom/android/camera/CaptureUI$8;->this$0:Lcom/android/camera/CaptureUI;

    invoke-static {v0}, Lcom/android/camera/CaptureUI;->access$300(Lcom/android/camera/CaptureUI;)Lcom/android/camera/CameraActivity;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getRootView()Landroid/widget/FrameLayout;

    move-result-object v0

    const v1, 0x7f0900a3

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/FrameLayout;

    if-eqz v0, :cond_2

    .line 701
    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getChildCount()I

    move-result v0

    if-gtz v0, :cond_0

    goto :goto_0

    .line 705
    :cond_0
    iget-object v0, p0, Lcom/android/camera/CaptureUI$8;->this$0:Lcom/android/camera/CaptureUI;

    invoke-static {v0}, Lcom/android/camera/CaptureUI;->access$700(Lcom/android/camera/CaptureUI;)Lcom/android/camera/ui/RoundTextureView;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 706
    iget-object v0, p0, Lcom/android/camera/CaptureUI$8;->this$0:Lcom/android/camera/CaptureUI;

    invoke-static {v0}, Lcom/android/camera/CaptureUI;->access$700(Lcom/android/camera/CaptureUI;)Lcom/android/camera/ui/RoundTextureView;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/view/TextureView;->setOpaque(Z)V

    .line 708
    :cond_1
    iget-object p0, p0, Lcom/android/camera/CaptureUI$8;->this$0:Lcom/android/camera/CaptureUI;

    invoke-static {p0}, Lcom/android/camera/CaptureUI;->access$300(Lcom/android/camera/CaptureUI;)Lcom/android/camera/CameraActivity;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->makeFrontSoftUI()V

    return-void

    .line 702
    :cond_2
    :goto_0
    iget-object p0, p0, Lcom/android/camera/CaptureUI$8;->this$0:Lcom/android/camera/CaptureUI;

    invoke-static {p0}, Lcom/android/camera/CaptureUI;->access$600(Lcom/android/camera/CaptureUI;)Lcom/android/camera/ui/frontsoftlight/FrontSoftLightView;

    move-result-object p0

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/android/camera/ui/frontsoftlight/FrontSoftLightView;->setFrontSoftLightShow(Z)V

    return-void
.end method
