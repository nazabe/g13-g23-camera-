.class Lcom/android/camera/WideAnglePanoramaModuleProxy$PreviewAttach$PostAttachRunnable;
.super Ljava/lang/Object;
.source "WideAnglePanoramaModuleProxy.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/camera/WideAnglePanoramaModuleProxy$PreviewAttach;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "PostAttachRunnable"
.end annotation


# instance fields
.field final synthetic this$1:Lcom/android/camera/WideAnglePanoramaModuleProxy$PreviewAttach;


# direct methods
.method private constructor <init>(Lcom/android/camera/WideAnglePanoramaModuleProxy$PreviewAttach;)V
    .locals 0

    .line 612
    iput-object p1, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PreviewAttach$PostAttachRunnable;->this$1:Lcom/android/camera/WideAnglePanoramaModuleProxy$PreviewAttach;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/camera/WideAnglePanoramaModuleProxy$PreviewAttach;Lcom/android/camera/WideAnglePanoramaModuleProxy$1;)V
    .locals 0

    .line 612
    invoke-direct {p0, p1}, Lcom/android/camera/WideAnglePanoramaModuleProxy$PreviewAttach$PostAttachRunnable;-><init>(Lcom/android/camera/WideAnglePanoramaModuleProxy$PreviewAttach;)V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    const-string v0, "panwei"

    .line 615
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "PostAttachRunnable, mPreviewFitBitmap = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PreviewAttach$PostAttachRunnable;->this$1:Lcom/android/camera/WideAnglePanoramaModuleProxy$PreviewAttach;

    iget-object v2, v2, Lcom/android/camera/WideAnglePanoramaModuleProxy$PreviewAttach;->this$0:Lcom/android/camera/WideAnglePanoramaModuleProxy;

    invoke-static {v2}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->access$2500(Lcom/android/camera/WideAnglePanoramaModuleProxy;)Landroid/graphics/Bitmap;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, ", mPreviewBitmap = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PreviewAttach$PostAttachRunnable;->this$1:Lcom/android/camera/WideAnglePanoramaModuleProxy$PreviewAttach;

    iget-object v2, v2, Lcom/android/camera/WideAnglePanoramaModuleProxy$PreviewAttach;->this$0:Lcom/android/camera/WideAnglePanoramaModuleProxy;

    .line 616
    invoke-static {v2}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->access$2600(Lcom/android/camera/WideAnglePanoramaModuleProxy;)Landroid/graphics/Bitmap;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 615
    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 617
    invoke-static {}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->access$2700()Ljava/lang/Object;

    move-result-object v0

    monitor-enter v0

    .line 618
    :try_start_0
    iget-object v1, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PreviewAttach$PostAttachRunnable;->this$1:Lcom/android/camera/WideAnglePanoramaModuleProxy$PreviewAttach;

    iget-object v1, v1, Lcom/android/camera/WideAnglePanoramaModuleProxy$PreviewAttach;->this$0:Lcom/android/camera/WideAnglePanoramaModuleProxy;

    invoke-static {v1}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->access$2600(Lcom/android/camera/WideAnglePanoramaModuleProxy;)Landroid/graphics/Bitmap;

    move-result-object v1

    if-nez v1, :cond_0

    .line 620
    iget-object p0, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PreviewAttach$PostAttachRunnable;->this$1:Lcom/android/camera/WideAnglePanoramaModuleProxy$PreviewAttach;

    iget-object p0, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PreviewAttach;->this$0:Lcom/android/camera/WideAnglePanoramaModuleProxy;

    invoke-static {p0}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->access$500(Lcom/android/camera/WideAnglePanoramaModuleProxy;)V

    .line 621
    monitor-exit v0

    return-void

    .line 623
    :cond_0
    iget-object v1, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PreviewAttach$PostAttachRunnable;->this$1:Lcom/android/camera/WideAnglePanoramaModuleProxy$PreviewAttach;

    iget-object v1, v1, Lcom/android/camera/WideAnglePanoramaModuleProxy$PreviewAttach;->this$0:Lcom/android/camera/WideAnglePanoramaModuleProxy;

    invoke-static {v1}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->access$2500(Lcom/android/camera/WideAnglePanoramaModuleProxy;)Landroid/graphics/Bitmap;

    move-result-object v1

    if-eqz v1, :cond_1

    .line 624
    iget-object v1, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PreviewAttach$PostAttachRunnable;->this$1:Lcom/android/camera/WideAnglePanoramaModuleProxy$PreviewAttach;

    iget-object v1, v1, Lcom/android/camera/WideAnglePanoramaModuleProxy$PreviewAttach;->this$0:Lcom/android/camera/WideAnglePanoramaModuleProxy;

    invoke-static {v1}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->access$400(Lcom/android/camera/WideAnglePanoramaModuleProxy;)Lcom/android/camera/WideAnglePanoramaUI;

    move-result-object v1

    if-eqz v1, :cond_2

    iget-object v1, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PreviewAttach$PostAttachRunnable;->this$1:Lcom/android/camera/WideAnglePanoramaModuleProxy$PreviewAttach;

    iget-object v1, v1, Lcom/android/camera/WideAnglePanoramaModuleProxy$PreviewAttach;->this$0:Lcom/android/camera/WideAnglePanoramaModuleProxy;

    invoke-static {v1}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->access$400(Lcom/android/camera/WideAnglePanoramaModuleProxy;)Lcom/android/camera/WideAnglePanoramaUI;

    move-result-object v1

    iget-object p0, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PreviewAttach$PostAttachRunnable;->this$1:Lcom/android/camera/WideAnglePanoramaModuleProxy$PreviewAttach;

    iget-object p0, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PreviewAttach;->this$0:Lcom/android/camera/WideAnglePanoramaModuleProxy;

    invoke-static {p0}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->access$2500(Lcom/android/camera/WideAnglePanoramaModuleProxy;)Landroid/graphics/Bitmap;

    move-result-object p0

    invoke-virtual {v1, p0}, Lcom/android/camera/WideAnglePanoramaUI;->setPreviewBitmap(Landroid/graphics/Bitmap;)V

    goto :goto_0

    .line 626
    :cond_1
    iget-object v1, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PreviewAttach$PostAttachRunnable;->this$1:Lcom/android/camera/WideAnglePanoramaModuleProxy$PreviewAttach;

    iget-object v1, v1, Lcom/android/camera/WideAnglePanoramaModuleProxy$PreviewAttach;->this$0:Lcom/android/camera/WideAnglePanoramaModuleProxy;

    invoke-static {v1}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->access$400(Lcom/android/camera/WideAnglePanoramaModuleProxy;)Lcom/android/camera/WideAnglePanoramaUI;

    move-result-object v1

    if-eqz v1, :cond_2

    iget-object v1, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PreviewAttach$PostAttachRunnable;->this$1:Lcom/android/camera/WideAnglePanoramaModuleProxy$PreviewAttach;

    iget-object v1, v1, Lcom/android/camera/WideAnglePanoramaModuleProxy$PreviewAttach;->this$0:Lcom/android/camera/WideAnglePanoramaModuleProxy;

    invoke-static {v1}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->access$400(Lcom/android/camera/WideAnglePanoramaModuleProxy;)Lcom/android/camera/WideAnglePanoramaUI;

    move-result-object v1

    iget-object p0, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PreviewAttach$PostAttachRunnable;->this$1:Lcom/android/camera/WideAnglePanoramaModuleProxy$PreviewAttach;

    iget-object p0, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PreviewAttach;->this$0:Lcom/android/camera/WideAnglePanoramaModuleProxy;

    invoke-static {p0}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->access$2600(Lcom/android/camera/WideAnglePanoramaModuleProxy;)Landroid/graphics/Bitmap;

    move-result-object p0

    invoke-virtual {v1, p0}, Lcom/android/camera/WideAnglePanoramaUI;->setPreviewBitmap(Landroid/graphics/Bitmap;)V

    .line 628
    :cond_2
    :goto_0
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method
