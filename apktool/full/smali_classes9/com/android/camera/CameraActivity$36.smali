.class Lcom/android/camera/CameraActivity$36;
.super Ljava/lang/Object;
.source "CameraActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/CameraActivity;->restoreSettings()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/camera/CameraActivity;


# direct methods
.method constructor <init>(Lcom/android/camera/CameraActivity;)V
    .locals 0

    .line 4585
    iput-object p1, p0, Lcom/android/camera/CameraActivity$36;->this$0:Lcom/android/camera/CameraActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 4588
    iget-object v0, p0, Lcom/android/camera/CameraActivity$36;->this$0:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndexForQuick()I

    move-result v0

    if-nez v0, :cond_0

    .line 4589
    iget-object p0, p0, Lcom/android/camera/CameraActivity$36;->this$0:Lcom/android/camera/CameraActivity;

    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyForQuick()Lcom/android/camera/IModuleProxy;

    move-result-object p0

    check-cast p0, Lcom/android/camera/AutoPhotoModuleProxy;

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/android/camera/AutoPhotoModuleProxy;->setSeekBarControlUIVisible(Z)V

    :cond_0
    return-void
.end method
