.class Lcom/android/camera/CaptureModule$93;
.super Ljava/lang/Object;
.source "CaptureModule.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/CaptureModule;->updateFocusStateChange(Landroid/hardware/camera2/CaptureResult;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/camera/CaptureModule;

.field final synthetic val$resultAFState:Ljava/lang/Integer;


# direct methods
.method constructor <init>(Lcom/android/camera/CaptureModule;Ljava/lang/Integer;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 11113
    iput-object p1, p0, Lcom/android/camera/CaptureModule$93;->this$0:Lcom/android/camera/CaptureModule;

    iput-object p2, p0, Lcom/android/camera/CaptureModule$93;->val$resultAFState:Ljava/lang/Integer;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 11116
    iget-object v0, p0, Lcom/android/camera/CaptureModule$93;->this$0:Lcom/android/camera/CaptureModule;

    invoke-virtual {v0}, Lcom/android/camera/CaptureModule;->isRecordingVideo()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/android/camera/CaptureModule$93;->this$0:Lcom/android/camera/CaptureModule;

    .line 11117
    invoke-static {v0}, Lcom/android/camera/CaptureModule;->access$14300(Lcom/android/camera/CaptureModule;)I

    move-result v0

    const/4 v1, 0x4

    if-ne v0, v1, :cond_0

    iget-object v0, p0, Lcom/android/camera/CaptureModule$93;->val$resultAFState:Ljava/lang/Integer;

    .line 11118
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 11120
    :cond_0
    iget-object v0, p0, Lcom/android/camera/CaptureModule$93;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {v0}, Lcom/android/camera/CaptureModule;->access$1600(Lcom/android/camera/CaptureModule;)Lcom/android/camera/CaptureUI;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/CaptureUI;->isFocusValueTextVisible()Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/android/camera/CaptureModule$93;->this$0:Lcom/android/camera/CaptureModule;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/android/camera/CaptureModule;->setExposValue(I)V

    .line 11121
    :cond_1
    iget-object v0, p0, Lcom/android/camera/CaptureModule$93;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {v0}, Lcom/android/camera/CaptureModule;->access$14400(Lcom/android/camera/CaptureModule;)Lcom/android/camera/FocusStateListener;

    move-result-object v0

    iget-object p0, p0, Lcom/android/camera/CaptureModule$93;->val$resultAFState:Ljava/lang/Integer;

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    invoke-virtual {v0, p0}, Lcom/android/camera/FocusStateListener;->onFocusStatusUpdate(I)V

    return-void
.end method
