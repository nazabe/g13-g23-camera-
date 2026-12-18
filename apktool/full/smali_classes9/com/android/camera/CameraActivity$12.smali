.class Lcom/android/camera/CameraActivity$12;
.super Ljava/lang/Object;
.source "CameraActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/CameraActivity;->updateThumbnail(Landroid/graphics/Bitmap;ZZ)V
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

    .line 1643
    iput-object p1, p0, Lcom/android/camera/CameraActivity$12;->this$0:Lcom/android/camera/CameraActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 1646
    iget-object v0, p0, Lcom/android/camera/CameraActivity$12;->this$0:Lcom/android/camera/CameraActivity;

    invoke-static {v0}, Lcom/android/camera/CameraActivity;->access$3600(Lcom/android/camera/CameraActivity;)Lcom/android/camera/ui/ThumbnailImageView;

    move-result-object v0

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Lcom/android/camera/ui/ThumbnailImageView;->setVisibility(I)V

    .line 1647
    iget-object p0, p0, Lcom/android/camera/CameraActivity$12;->this$0:Lcom/android/camera/CameraActivity;

    invoke-static {p0}, Lcom/android/camera/CameraActivity;->access$3600(Lcom/android/camera/CameraActivity;)Lcom/android/camera/ui/ThumbnailImageView;

    move-result-object p0

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/android/camera/ui/ThumbnailImageView;->setVideoThumbnail(Z)V

    return-void
.end method
