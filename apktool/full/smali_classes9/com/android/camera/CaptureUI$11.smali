.class Lcom/android/camera/CaptureUI$11;
.super Ljava/lang/Object;
.source "CaptureUI.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/CaptureUI;->initZoomView()V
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

    .line 852
    iput-object p1, p0, Lcom/android/camera/CaptureUI$11;->this$0:Lcom/android/camera/CaptureUI;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 855
    iget-object p1, p0, Lcom/android/camera/CaptureUI$11;->this$0:Lcom/android/camera/CaptureUI;

    invoke-static {p1}, Lcom/android/camera/CaptureUI;->access$500(Lcom/android/camera/CaptureUI;)Lcom/android/camera/CaptureModule;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/camera/CaptureModule;->isTakingPicture()Z

    move-result p1

    if-eqz p1, :cond_0

    const-string p0, "CAM_CaptureUI"

    const-string p1, "mMacroView click return for capturing"

    .line 856
    invoke-static {p0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 860
    :cond_0
    iget-object p1, p0, Lcom/android/camera/CaptureUI$11;->this$0:Lcom/android/camera/CaptureUI;

    invoke-static {p1}, Lcom/android/camera/CaptureUI;->access$300(Lcom/android/camera/CaptureUI;)Lcom/android/camera/CameraActivity;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndexForQuick()I

    move-result p1

    const/16 v0, 0x8

    if-ne p1, v0, :cond_1

    .line 861
    iget-object p1, p0, Lcom/android/camera/CaptureUI$11;->this$0:Lcom/android/camera/CaptureUI;

    invoke-static {p1}, Lcom/android/camera/CaptureUI;->access$300(Lcom/android/camera/CaptureUI;)Lcom/android/camera/CameraActivity;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f1207c6

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/android/camera/CaptureUI;->showProToast(Ljava/lang/String;)V

    .line 863
    :cond_1
    iget-object p1, p0, Lcom/android/camera/CaptureUI$11;->this$0:Lcom/android/camera/CaptureUI;

    const-string v0, "macro"

    invoke-virtual {p1, v0}, Lcom/android/camera/CaptureUI;->updateZoomState(Ljava/lang/String;)V

    .line 864
    iget-object p0, p0, Lcom/android/camera/CaptureUI$11;->this$0:Lcom/android/camera/CaptureUI;

    const/high16 p1, 0x3f800000    # 1.0f

    invoke-virtual {p0, p1}, Lcom/android/camera/CaptureUI;->resetZoomRender(F)V

    return-void
.end method
