.class Lcom/android/camera/DualViewVideoUI$1;
.super Ljava/lang/Object;
.source "DualViewVideoUI.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/DualViewVideoUI;->initPrivateUI()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/camera/DualViewVideoUI;


# direct methods
.method constructor <init>(Lcom/android/camera/DualViewVideoUI;)V
    .locals 0

    .line 198
    iput-object p1, p0, Lcom/android/camera/DualViewVideoUI$1;->this$0:Lcom/android/camera/DualViewVideoUI;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 201
    iget-object v0, p0, Lcom/android/camera/DualViewVideoUI$1;->this$0:Lcom/android/camera/DualViewVideoUI;

    invoke-static {v0}, Lcom/android/camera/DualViewVideoUI;->access$000(Lcom/android/camera/DualViewVideoUI;)Lcom/android/camera/CameraActivity;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/android/camera/CameraActivity;->setModeSwipeNavVisible(Z)V

    .line 202
    iget-object v0, p0, Lcom/android/camera/DualViewVideoUI$1;->this$0:Lcom/android/camera/DualViewVideoUI;

    invoke-virtual {v0}, Lcom/android/camera/DualViewVideoUI;->initVideoShutterButton()V

    .line 203
    iget-object p0, p0, Lcom/android/camera/DualViewVideoUI$1;->this$0:Lcom/android/camera/DualViewVideoUI;

    invoke-virtual {p0}, Lcom/android/camera/DualViewVideoUI;->initNewUI()V

    return-void
.end method
