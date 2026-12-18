.class Lcom/android/camera/CameraUI$16;
.super Ljava/lang/Object;
.source "CameraUI.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/CameraUI;->createPreviewLine(ILjava/lang/String;FF)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/camera/CameraUI;

.field final synthetic val$displayOrientation:I

.field final synthetic val$graphHeight:F

.field final synthetic val$graphWidth:F

.field final synthetic val$value:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/android/camera/CameraUI;Ljava/lang/String;FFI)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 511
    iput-object p1, p0, Lcom/android/camera/CameraUI$16;->this$0:Lcom/android/camera/CameraUI;

    iput-object p2, p0, Lcom/android/camera/CameraUI$16;->val$value:Ljava/lang/String;

    iput p3, p0, Lcom/android/camera/CameraUI$16;->val$graphHeight:F

    iput p4, p0, Lcom/android/camera/CameraUI$16;->val$graphWidth:F

    iput p5, p0, Lcom/android/camera/CameraUI$16;->val$displayOrientation:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    .line 514
    iget-object v0, p0, Lcom/android/camera/CameraUI$16;->this$0:Lcom/android/camera/CameraUI;

    invoke-static {v0}, Lcom/android/camera/CameraUI;->access$100(Lcom/android/camera/CameraUI;)Lcom/android/camera/CameraActivity;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/camera/CameraActivity;->getRootView()Landroid/widget/FrameLayout;

    move-result-object v1

    const v2, 0x7f09029c

    invoke-virtual {v1, v2}, Landroid/widget/FrameLayout;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lcom/android/camera/ui/PreviewLineView;

    invoke-static {v0, v1}, Lcom/android/camera/CameraUI;->access$702(Lcom/android/camera/CameraUI;Lcom/android/camera/ui/PreviewLineView;)Lcom/android/camera/ui/PreviewLineView;

    .line 516
    iget-object v0, p0, Lcom/android/camera/CameraUI$16;->this$0:Lcom/android/camera/CameraUI;

    invoke-static {v0}, Lcom/android/camera/CameraUI;->access$700(Lcom/android/camera/CameraUI;)Lcom/android/camera/ui/PreviewLineView;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    .line 517
    :cond_0
    iget-object v0, p0, Lcom/android/camera/CameraUI$16;->this$0:Lcom/android/camera/CameraUI;

    invoke-static {v0}, Lcom/android/camera/CameraUI;->access$100(Lcom/android/camera/CameraUI;)Lcom/android/camera/CameraActivity;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result v0

    const/16 v1, 0x32

    if-ge v0, v1, :cond_1

    iget-object v0, p0, Lcom/android/camera/CameraUI$16;->this$0:Lcom/android/camera/CameraUI;

    .line 519
    invoke-static {v0}, Lcom/android/camera/CameraUI;->access$100(Lcom/android/camera/CameraUI;)Lcom/android/camera/CameraActivity;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxy()Lcom/android/camera/IModuleProxy;

    move-result-object v0

    invoke-interface {v0}, Lcom/android/camera/IModuleProxy;->isModePopupShow()Z

    move-result v0

    if-nez v0, :cond_1

    .line 520
    iget-object v0, p0, Lcom/android/camera/CameraUI$16;->this$0:Lcom/android/camera/CameraUI;

    invoke-static {v0}, Lcom/android/camera/CameraUI;->access$700(Lcom/android/camera/CameraUI;)Lcom/android/camera/ui/PreviewLineView;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 521
    iget-object v0, p0, Lcom/android/camera/CameraUI$16;->this$0:Lcom/android/camera/CameraUI;

    invoke-static {v0}, Lcom/android/camera/CameraUI;->access$700(Lcom/android/camera/CameraUI;)Lcom/android/camera/ui/PreviewLineView;

    move-result-object v0

    iget-object v1, p0, Lcom/android/camera/CameraUI$16;->val$value:Ljava/lang/String;

    iget v2, p0, Lcom/android/camera/CameraUI$16;->val$graphHeight:F

    iget v3, p0, Lcom/android/camera/CameraUI$16;->val$graphWidth:F

    const/high16 v4, 0x3f000000    # 0.5f

    invoke-virtual {v0, v4, v1, v2, v3}, Lcom/android/camera/ui/PreviewLineView;->setPhotoModuleObject(FLjava/lang/String;FF)V

    .line 522
    iget-object v0, p0, Lcom/android/camera/CameraUI$16;->this$0:Lcom/android/camera/CameraUI;

    invoke-static {v0}, Lcom/android/camera/CameraUI;->access$700(Lcom/android/camera/CameraUI;)Lcom/android/camera/ui/PreviewLineView;

    move-result-object v0

    iget p0, p0, Lcom/android/camera/CameraUI$16;->val$displayOrientation:I

    invoke-virtual {v0, p0}, Lcom/android/camera/ui/PreviewLineView;->PreviewChanged(I)V

    goto :goto_0

    .line 524
    :cond_1
    iget-object p0, p0, Lcom/android/camera/CameraUI$16;->this$0:Lcom/android/camera/CameraUI;

    invoke-static {p0}, Lcom/android/camera/CameraUI;->access$700(Lcom/android/camera/CameraUI;)Lcom/android/camera/ui/PreviewLineView;

    move-result-object p0

    const/4 v0, 0x4

    invoke-virtual {p0, v0}, Landroid/view/View;->setVisibility(I)V

    :goto_0
    return-void
.end method
