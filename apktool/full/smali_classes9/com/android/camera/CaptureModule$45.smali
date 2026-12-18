.class Lcom/android/camera/CaptureModule$45;
.super Lcom/android/camera/CaptureModule$ImageAvailableListener;
.source "CaptureModule.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/CaptureModule;->createPreviewDataReader()Landroid/media/ImageReader;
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

    .line 5114
    iput-object p1, p0, Lcom/android/camera/CaptureModule$45;->this$0:Lcom/android/camera/CaptureModule;

    invoke-direct {p0}, Lcom/android/camera/CaptureModule$ImageAvailableListener;-><init>()V

    return-void
.end method


# virtual methods
.method public onImageAvailable(Landroid/media/ImageReader;)V
    .locals 2

    .line 5118
    iget-object v0, p0, Lcom/android/camera/CaptureModule$45;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {v0}, Lcom/android/camera/CaptureModule;->access$7600(Lcom/android/camera/CaptureModule;)Landroid/media/ImageReader;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    .line 5120
    :cond_0
    :try_start_0
    iget-object v0, p0, Lcom/android/camera/CaptureModule$45;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {v0}, Lcom/android/camera/CaptureModule;->access$000(Lcom/android/camera/CaptureModule;)Lcom/android/camera/CameraActivity;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result v0

    const/16 v1, 0x32

    if-ne v0, v1, :cond_2

    .line 5121
    iget-object v0, p0, Lcom/android/camera/CaptureModule$45;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {v0}, Lcom/android/camera/CaptureModule;->access$7500(Lcom/android/camera/CaptureModule;)Lcom/android/camera/CaptureModule$PreviewDataListener;

    move-result-object v0

    if-nez v0, :cond_1

    return-void

    .line 5124
    :cond_1
    iget-object p0, p0, Lcom/android/camera/CaptureModule$45;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {p0}, Lcom/android/camera/CaptureModule;->access$7500(Lcom/android/camera/CaptureModule;)Lcom/android/camera/CaptureModule$PreviewDataListener;

    move-result-object p0

    invoke-interface {p0, p1}, Lcom/android/camera/CaptureModule$PreviewDataListener;->onImageAvailable(Landroid/media/ImageReader;)V

    goto/16 :goto_3

    .line 5126
    :cond_2
    invoke-virtual {p1}, Landroid/media/ImageReader;->acquireNextImage()Landroid/media/Image;

    move-result-object p1

    .line 5127
    iget-object v0, p0, Lcom/android/camera/CaptureModule$45;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {v0}, Lcom/android/camera/CaptureModule;->access$7500(Lcom/android/camera/CaptureModule;)Lcom/android/camera/CaptureModule$PreviewDataListener;

    move-result-object v0

    if-nez v0, :cond_3

    .line 5128
    invoke-virtual {p1}, Landroid/media/Image;->close()V

    return-void

    .line 5131
    :cond_3
    invoke-virtual {p1}, Landroid/media/Image;->getFormat()I

    move-result v0

    const/16 v1, 0x23

    if-ne v0, v1, :cond_7

    .line 5133
    iget-object v0, p0, Lcom/android/camera/CaptureModule$45;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {v0}, Lcom/android/camera/CaptureModule;->access$000(Lcom/android/camera/CaptureModule;)Lcom/android/camera/CameraActivity;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result v0

    const/16 v1, 0xc

    if-ne v0, v1, :cond_4

    .line 5134
    invoke-static {p1}, Lcom/android/camera/util/ImageUtil;->getYUVBufferMTK(Landroid/media/Image;)[B

    move-result-object v0

    goto :goto_1

    .line 5135
    :cond_4
    iget-object v0, p0, Lcom/android/camera/CaptureModule$45;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {v0}, Lcom/android/camera/CaptureModule;->access$000(Lcom/android/camera/CaptureModule;)Lcom/android/camera/CameraActivity;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result v0

    if-eqz v0, :cond_6

    iget-object v0, p0, Lcom/android/camera/CaptureModule$45;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {v0}, Lcom/android/camera/CaptureModule;->access$000(Lcom/android/camera/CaptureModule;)Lcom/android/camera/CameraActivity;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result v0

    const/4 v1, 0x2

    if-ne v0, v1, :cond_5

    goto :goto_0

    :cond_5
    const/4 v0, 0x0

    goto :goto_1

    .line 5136
    :cond_6
    :goto_0
    invoke-static {p1}, Lcom/android/camera/util/ImageUtil;->getYUVBufferMTK(Landroid/media/Image;)[B

    move-result-object v0

    .line 5138
    :goto_1
    iget-object v1, p0, Lcom/android/camera/CaptureModule$45;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {v1}, Lcom/android/camera/CaptureModule;->access$7500(Lcom/android/camera/CaptureModule;)Lcom/android/camera/CaptureModule$PreviewDataListener;

    move-result-object v1

    if-eqz v1, :cond_8

    .line 5139
    iget-object v1, p0, Lcom/android/camera/CaptureModule$45;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {v1}, Lcom/android/camera/CaptureModule;->access$7500(Lcom/android/camera/CaptureModule;)Lcom/android/camera/CaptureModule$PreviewDataListener;

    move-result-object v1

    invoke-interface {v1, v0}, Lcom/android/camera/CaptureModule$PreviewDataListener;->onPreviewData([B)V

    goto :goto_2

    .line 5142
    :cond_7
    iget-object v0, p0, Lcom/android/camera/CaptureModule$45;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {v0, p1}, Lcom/android/camera/CaptureModule;->access$10000(Lcom/android/camera/CaptureModule;Landroid/media/Image;)[B

    move-result-object v0

    .line 5143
    iget-object v1, p0, Lcom/android/camera/CaptureModule$45;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {v1}, Lcom/android/camera/CaptureModule;->access$7500(Lcom/android/camera/CaptureModule;)Lcom/android/camera/CaptureModule$PreviewDataListener;

    move-result-object v1

    if-eqz v1, :cond_8

    .line 5144
    iget-object v1, p0, Lcom/android/camera/CaptureModule$45;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {v1}, Lcom/android/camera/CaptureModule;->access$7500(Lcom/android/camera/CaptureModule;)Lcom/android/camera/CaptureModule$PreviewDataListener;

    move-result-object v1

    invoke-interface {v1, v0}, Lcom/android/camera/CaptureModule$PreviewDataListener;->onPreviewData([B)V

    .line 5147
    :cond_8
    :goto_2
    invoke-virtual {p1}, Landroid/media/Image;->close()V

    .line 5149
    iget-object p0, p0, Lcom/android/camera/CaptureModule$45;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {p0}, Lcom/android/camera/CaptureModule;->access$10100(Lcom/android/camera/CaptureModule;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_3

    :catch_0
    move-exception p0

    const-string p1, "CAM_CaptureModule"

    const-string v0, "onImageAvailable error msg:"

    .line 5159
    invoke-static {p1, v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_3
    return-void
.end method
