.class Lcom/android/camera/DualViewCaptureUI$4;
.super Ljava/lang/Object;
.source "DualViewCaptureUI.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/DualViewCaptureUI;->initCloseModuleButton()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/camera/DualViewCaptureUI;


# direct methods
.method constructor <init>(Lcom/android/camera/DualViewCaptureUI;)V
    .locals 0

    .line 393
    iput-object p1, p0, Lcom/android/camera/DualViewCaptureUI$4;->this$0:Lcom/android/camera/DualViewCaptureUI;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 397
    iget-object p0, p0, Lcom/android/camera/DualViewCaptureUI$4;->this$0:Lcom/android/camera/DualViewCaptureUI;

    invoke-static {p0}, Lcom/android/camera/DualViewCaptureUI;->access$000(Lcom/android/camera/DualViewCaptureUI;)Lcom/android/camera/CameraActivity;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getAnimationManager()Lcom/android/camera/AnimationManager;

    move-result-object p0

    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Lcom/android/camera/AnimationManager;->moveToPositon(I)V

    return-void
.end method
