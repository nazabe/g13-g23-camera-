.class Lcom/android/camera/ui/SpecialCameraPopup$2;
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

    .line 680
    iput-object p1, p0, Lcom/android/camera/ui/SpecialCameraPopup$2;->this$0:Lcom/android/camera/ui/SpecialCameraPopup;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 683
    iget-object p1, p0, Lcom/android/camera/ui/SpecialCameraPopup$2;->this$0:Lcom/android/camera/ui/SpecialCameraPopup;

    invoke-static {p1}, Lcom/android/camera/ui/SpecialCameraPopup;->access$100(Lcom/android/camera/ui/SpecialCameraPopup;)Lcom/android/camera/ui/tabedit/CameraTabEditView;

    sget-boolean p1, Lcom/android/camera/ui/tabedit/CameraTabEditView;->isLongClickModule:Z

    if-eqz p1, :cond_0

    return-void

    .line 684
    :cond_0
    iget-object p1, p0, Lcom/android/camera/ui/SpecialCameraPopup$2;->this$0:Lcom/android/camera/ui/SpecialCameraPopup;

    invoke-static {p1}, Lcom/android/camera/ui/SpecialCameraPopup;->access$100(Lcom/android/camera/ui/SpecialCameraPopup;)Lcom/android/camera/ui/tabedit/CameraTabEditView;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/camera/ui/tabedit/CameraTabEditView;->initData()V

    .line 685
    iget-object p1, p0, Lcom/android/camera/ui/SpecialCameraPopup$2;->this$0:Lcom/android/camera/ui/SpecialCameraPopup;

    invoke-static {p1}, Lcom/android/camera/ui/SpecialCameraPopup;->access$100(Lcom/android/camera/ui/SpecialCameraPopup;)Lcom/android/camera/ui/tabedit/CameraTabEditView;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/camera/ui/tabedit/CameraTabEditView;->initTabEdit()V

    .line 686
    iget-object p0, p0, Lcom/android/camera/ui/SpecialCameraPopup$2;->this$0:Lcom/android/camera/ui/SpecialCameraPopup;

    invoke-virtual {p0}, Lcom/android/camera/ui/SpecialCameraPopup;->hideTabEdit()V

    return-void
.end method
