.class Lcom/android/camera/CaptureModule$36;
.super Ljava/lang/Thread;
.source "CaptureModule.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/CaptureModule;->updateThumbnailAndPlayShutterSound()V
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

    .line 3862
    iput-object p1, p0, Lcom/android/camera/CaptureModule$36;->this$0:Lcom/android/camera/CaptureModule;

    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 7

    .line 3865
    iget-object v0, p0, Lcom/android/camera/CaptureModule$36;->this$0:Lcom/android/camera/CaptureModule;

    invoke-virtual {v0}, Lcom/android/camera/CaptureModule;->getTextureViewContentForThumbnail()Landroid/graphics/Bitmap;

    move-result-object v2

    .line 3866
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    .line 3867
    invoke-static {v4, v5}, Lcom/android/camera/util/CameraUtil;->createProcessingName(J)Ljava/lang/String;

    move-result-object v3

    .line 3868
    iget-object v0, p0, Lcom/android/camera/CaptureModule$36;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {v0}, Lcom/android/camera/CaptureModule;->access$000(Lcom/android/camera/CaptureModule;)Lcom/android/camera/CameraActivity;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result v0

    .line 3869
    invoke-static {v0}, Lcom/android/camera/photos/PhotosUtils;->getModeSpecialType(I)I

    move-result v6

    .line 3870
    iget-object p0, p0, Lcom/android/camera/CaptureModule$36;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {p0}, Lcom/android/camera/CaptureModule;->access$000(Lcom/android/camera/CaptureModule;)Lcom/android/camera/CameraActivity;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getMediaSaveService()Lcom/android/camera/MediaSaveService;

    move-result-object v1

    invoke-virtual/range {v1 .. v6}, Lcom/android/camera/MediaSaveService;->addImageHidden(Landroid/graphics/Bitmap;Ljava/lang/String;JI)V

    return-void
.end method
