.class Lcom/android/camera/CaptureUI$60;
.super Ljava/lang/Object;
.source "CaptureUI.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/CaptureUI;->enableShutter(Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/camera/CaptureUI;

.field final synthetic val$enabled:Z


# direct methods
.method constructor <init>(Lcom/android/camera/CaptureUI;Z)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 3522
    iput-object p1, p0, Lcom/android/camera/CaptureUI$60;->this$0:Lcom/android/camera/CaptureUI;

    iput-boolean p2, p0, Lcom/android/camera/CaptureUI$60;->val$enabled:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 3525
    iget-object v0, p0, Lcom/android/camera/CaptureUI$60;->this$0:Lcom/android/camera/CaptureUI;

    invoke-static {v0}, Lcom/android/camera/CaptureUI;->access$2300(Lcom/android/camera/CaptureUI;)Lcom/android/camera/ShutterButton;

    move-result-object v0

    iget-boolean p0, p0, Lcom/android/camera/CaptureUI$60;->val$enabled:Z

    invoke-virtual {v0, p0}, Lcom/android/camera/ui/TwoStateImageView;->setEnabled(Z)V

    return-void
.end method
