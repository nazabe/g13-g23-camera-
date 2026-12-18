.class Lcom/android/camera/CaptureModule$95;
.super Ljava/lang/Object;
.source "CaptureModule.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/CaptureModule;->updateFaceDetection()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/camera/CaptureModule;

.field final synthetic val$value:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/android/camera/CaptureModule;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 11457
    iput-object p1, p0, Lcom/android/camera/CaptureModule$95;->this$0:Lcom/android/camera/CaptureModule;

    iput-object p2, p0, Lcom/android/camera/CaptureModule$95;->val$value:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    .line 11460
    iget-object v0, p0, Lcom/android/camera/CaptureModule$95;->val$value:Ljava/lang/String;

    if-eqz v0, :cond_1

    const-string v1, "off"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 11462
    :cond_0
    iget-object v0, p0, Lcom/android/camera/CaptureModule$95;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {v0}, Lcom/android/camera/CaptureModule;->access$1600(Lcom/android/camera/CaptureModule;)Lcom/android/camera/CaptureUI;

    move-result-object v0

    iget-object v1, p0, Lcom/android/camera/CaptureModule$95;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {v1}, Lcom/android/camera/CaptureModule;->access$14500(Lcom/android/camera/CaptureModule;)I

    move-result v1

    .line 11463
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v2

    iget-object v3, p0, Lcom/android/camera/CaptureModule$95;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {v3}, Lcom/android/camera/CaptureModule;->access$9800(Lcom/android/camera/CaptureModule;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v3

    invoke-virtual {v2, v3}, Lcom/android/camera/SettingsManager;->isFacingFront(I)Z

    move-result v2

    iget-object v3, p0, Lcom/android/camera/CaptureModule$95;->this$0:Lcom/android/camera/CaptureModule;

    .line 11464
    invoke-static {v3}, Lcom/android/camera/CaptureModule;->access$14600(Lcom/android/camera/CaptureModule;)Landroid/graphics/Rect;

    move-result-object v3

    .line 11465
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v4

    iget-object p0, p0, Lcom/android/camera/CaptureModule$95;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {p0}, Lcom/android/camera/CaptureModule;->access$9800(Lcom/android/camera/CaptureModule;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0

    invoke-virtual {v4, p0}, Lcom/android/camera/SettingsManager;->getSensorActiveArraySize(I)Landroid/graphics/Rect;

    move-result-object p0

    .line 11462
    invoke-virtual {v0, v1, v2, v3, p0}, Lcom/android/camera/CaptureUI;->onStartFaceDetection(IZLandroid/graphics/Rect;Landroid/graphics/Rect;)V

    goto :goto_1

    .line 11460
    :cond_1
    :goto_0
    iget-object p0, p0, Lcom/android/camera/CaptureModule$95;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {p0}, Lcom/android/camera/CaptureModule;->access$1600(Lcom/android/camera/CaptureModule;)Lcom/android/camera/CaptureUI;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/camera/CaptureUI;->onStopFaceDetection()V

    :goto_1
    return-void
.end method
