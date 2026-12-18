.class Lcom/android/camera/CameraActivity$45;
.super Ljava/lang/Object;
.source "CameraActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/CameraActivity;->openModule(Lcom/android/camera/IModuleProxy;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/camera/CameraActivity;

.field final synthetic val$moduleProxy:Lcom/android/camera/IModuleProxy;


# direct methods
.method constructor <init>(Lcom/android/camera/CameraActivity;Lcom/android/camera/IModuleProxy;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 5449
    iput-object p1, p0, Lcom/android/camera/CameraActivity$45;->this$0:Lcom/android/camera/CameraActivity;

    iput-object p2, p0, Lcom/android/camera/CameraActivity$45;->val$moduleProxy:Lcom/android/camera/IModuleProxy;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 5452
    iget-object v0, p0, Lcom/android/camera/CameraActivity$45;->val$moduleProxy:Lcom/android/camera/IModuleProxy;

    invoke-interface {v0}, Lcom/android/camera/IModuleProxy;->init()V

    .line 5453
    iget-object v0, p0, Lcom/android/camera/CameraActivity$45;->this$0:Lcom/android/camera/CameraActivity;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/android/camera/CameraActivity;->access$8502(Lcom/android/camera/CameraActivity;Z)Z

    .line 5454
    iget-object p0, p0, Lcom/android/camera/CameraActivity$45;->this$0:Lcom/android/camera/CameraActivity;

    invoke-static {p0}, Lcom/android/camera/CameraActivity;->access$1800(Lcom/android/camera/CameraActivity;)Lcom/android/camera/IModuleProxy;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/android/camera/CameraActivity;->access$8602(Lcom/android/camera/CameraActivity;Lcom/android/camera/IModuleProxy;)Lcom/android/camera/IModuleProxy;

    const-string p0, "CAM_Activity"

    const-string v0, "moduleProxy.init end"

    .line 5455
    invoke-static {p0, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method
