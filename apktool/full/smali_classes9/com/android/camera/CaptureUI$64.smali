.class Lcom/android/camera/CaptureUI$64;
.super Ljava/lang/Object;
.source "CaptureUI.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/CaptureUI;->onSettingsChanged(Ljava/lang/String;)V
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

    .line 4207
    iput-object p1, p0, Lcom/android/camera/CaptureUI$64;->this$0:Lcom/android/camera/CaptureUI;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 4210
    iget-object v0, p0, Lcom/android/camera/CaptureUI$64;->this$0:Lcom/android/camera/CaptureUI;

    invoke-static {v0}, Lcom/android/camera/CaptureUI;->access$300(Lcom/android/camera/CaptureUI;)Lcom/android/camera/CameraActivity;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result v0

    const/16 v1, 0x1e

    if-lt v0, v1, :cond_0

    iget-object v0, p0, Lcom/android/camera/CaptureUI$64;->this$0:Lcom/android/camera/CaptureUI;

    .line 4211
    invoke-static {v0}, Lcom/android/camera/CaptureUI;->access$300(Lcom/android/camera/CaptureUI;)Lcom/android/camera/CameraActivity;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result v0

    const/16 v1, 0x26

    if-ge v0, v1, :cond_0

    return-void

    .line 4214
    :cond_0
    iget-object p0, p0, Lcom/android/camera/CaptureUI$64;->this$0:Lcom/android/camera/CaptureUI;

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/android/camera/CaptureUI;->setDrawableIconToReverseColor(Z)V

    return-void
.end method
