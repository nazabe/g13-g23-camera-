.class Lcom/android/camera/CameraActivity$27;
.super Ljava/lang/Object;
.source "CameraActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/CameraActivity;->onActivityResult(IILandroid/content/Intent;)V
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

    .line 3564
    iput-object p1, p0, Lcom/android/camera/CameraActivity$27;->this$0:Lcom/android/camera/CameraActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 3567
    iget-object v0, p0, Lcom/android/camera/CameraActivity$27;->this$0:Lcom/android/camera/CameraActivity;

    invoke-static {v0}, Lcom/android/camera/CameraActivity;->access$4100(Lcom/android/camera/CameraActivity;)Landroid/content/Context;

    move-result-object v0

    invoke-static {}, Lcom/android/camera/photos/PhotosUtils;->getStabilizedFile()Ljava/io/File;

    move-result-object v1

    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/android/camera/photos/PhotosUtils;->getUriByPath(Landroid/content/Context;Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 3569
    iget-object p0, p0, Lcom/android/camera/CameraActivity$27;->this$0:Lcom/android/camera/CameraActivity;

    invoke-virtual {p0, v0}, Lcom/android/camera/CameraActivity;->notifyNewMedia(Landroid/net/Uri;)V

    :cond_0
    return-void
.end method
