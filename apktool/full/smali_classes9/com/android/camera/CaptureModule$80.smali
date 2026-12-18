.class Lcom/android/camera/CaptureModule$80;
.super Ljava/lang/Object;
.source "CaptureModule.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/camera/CaptureModule;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/camera/CaptureModule;


# direct methods
.method constructor <init>(Lcom/android/camera/CaptureModule;)V
    .locals 0

    .line 9298
    iput-object p1, p0, Lcom/android/camera/CaptureModule$80;->this$0:Lcom/android/camera/CaptureModule;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 9301
    iget-object v0, p0, Lcom/android/camera/CaptureModule$80;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {v0}, Lcom/android/camera/CaptureModule;->access$4000(Lcom/android/camera/CaptureModule;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 9302
    iget-object v0, p0, Lcom/android/camera/CaptureModule$80;->this$0:Lcom/android/camera/CaptureModule;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/android/camera/CaptureModule;->access$13102(Lcom/android/camera/CaptureModule;Z)Z

    .line 9303
    iget-object v0, p0, Lcom/android/camera/CaptureModule$80;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {v0, v1}, Lcom/android/camera/CaptureModule;->access$1502(Lcom/android/camera/CaptureModule;Z)Z

    .line 9304
    iget-object v0, p0, Lcom/android/camera/CaptureModule$80;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {v0}, Lcom/android/camera/CaptureModule;->access$000(Lcom/android/camera/CaptureModule;)Lcom/android/camera/CameraActivity;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/Activity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    invoke-static {}, Lcom/android/camera/CaptureModule;->access$13800()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2, v1}, Landroid/provider/Settings$Global;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z

    .line 9305
    iget-object p0, p0, Lcom/android/camera/CaptureModule$80;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {p0, v1}, Lcom/android/camera/CaptureModule;->access$13902(Lcom/android/camera/CaptureModule;Z)Z

    return-void

    .line 9308
    :cond_0
    iget-object v0, p0, Lcom/android/camera/CaptureModule$80;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {v0}, Lcom/android/camera/CaptureModule;->access$14100(Lcom/android/camera/CaptureModule;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 9309
    iget-object v0, p0, Lcom/android/camera/CaptureModule$80;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {v0}, Lcom/android/camera/CaptureModule;->access$11100(Lcom/android/camera/CaptureModule;)V

    .line 9310
    iget-object p0, p0, Lcom/android/camera/CaptureModule$80;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {p0}, Lcom/android/camera/CaptureModule;->access$000(Lcom/android/camera/CaptureModule;)Lcom/android/camera/CameraActivity;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxy()Lcom/android/camera/IModuleProxy;

    move-result-object p0

    invoke-interface {p0}, Lcom/android/camera/IModuleProxy;->onVideoRecordingStop()V

    goto :goto_0

    .line 9312
    :cond_1
    iget-object p0, p0, Lcom/android/camera/CaptureModule$80;->this$0:Lcom/android/camera/CaptureModule;

    invoke-virtual {p0}, Lcom/android/camera/CaptureModule;->startMediaRecording()V

    :goto_0
    return-void
.end method
