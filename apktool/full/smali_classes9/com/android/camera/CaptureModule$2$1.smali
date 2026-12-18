.class Lcom/android/camera/CaptureModule$2$1;
.super Ljava/lang/Object;
.source "CaptureModule.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/CaptureModule$2;->onMediaSaved(Landroid/net/Uri;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/android/camera/CaptureModule$2;

.field final synthetic val$jpe:[B


# direct methods
.method constructor <init>(Lcom/android/camera/CaptureModule$2;[B)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1200
    iput-object p1, p0, Lcom/android/camera/CaptureModule$2$1;->this$1:Lcom/android/camera/CaptureModule$2;

    iput-object p2, p0, Lcom/android/camera/CaptureModule$2$1;->val$jpe:[B

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 1203
    iget-object v0, p0, Lcom/android/camera/CaptureModule$2$1;->this$1:Lcom/android/camera/CaptureModule$2;

    iget-object v0, v0, Lcom/android/camera/CaptureModule$2;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {v0}, Lcom/android/camera/CaptureModule;->access$000(Lcom/android/camera/CaptureModule;)Lcom/android/camera/CameraActivity;

    move-result-object v0

    iget-object v1, p0, Lcom/android/camera/CaptureModule$2$1;->val$jpe:[B

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lcom/android/camera/CameraActivity;->updateThumbnail([BZ)V

    .line 1204
    iget-object p0, p0, Lcom/android/camera/CaptureModule$2$1;->this$1:Lcom/android/camera/CaptureModule$2;

    iget-object p0, p0, Lcom/android/camera/CaptureModule$2;->this$0:Lcom/android/camera/CaptureModule;

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/android/camera/CaptureModule;->setIsupdateThumbnailFromPreview(Z)V

    return-void
.end method
