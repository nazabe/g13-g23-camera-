.class Lcom/android/camera/FilterPhotoMeisheModuleProxy$PreviewDataListener;
.super Ljava/lang/Object;
.source "FilterPhotoMeisheModuleProxy.java"

# interfaces
.implements Lcom/android/camera/CaptureModule$PreviewDataListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/camera/FilterPhotoMeisheModuleProxy;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "PreviewDataListener"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/camera/FilterPhotoMeisheModuleProxy;


# direct methods
.method private constructor <init>(Lcom/android/camera/FilterPhotoMeisheModuleProxy;)V
    .locals 0

    .line 371
    iput-object p1, p0, Lcom/android/camera/FilterPhotoMeisheModuleProxy$PreviewDataListener;->this$0:Lcom/android/camera/FilterPhotoMeisheModuleProxy;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/camera/FilterPhotoMeisheModuleProxy;Lcom/android/camera/FilterPhotoMeisheModuleProxy$1;)V
    .locals 0

    .line 371
    invoke-direct {p0, p1}, Lcom/android/camera/FilterPhotoMeisheModuleProxy$PreviewDataListener;-><init>(Lcom/android/camera/FilterPhotoMeisheModuleProxy;)V

    return-void
.end method


# virtual methods
.method public onImageAvailable(Landroid/media/ImageReader;)V
    .locals 0

    .line 0
    return-void
.end method

.method public onPreviewData([B)V
    .locals 3

    .line 375
    iget-object v0, p0, Lcom/android/camera/FilterPhotoMeisheModuleProxy$PreviewDataListener;->this$0:Lcom/android/camera/FilterPhotoMeisheModuleProxy;

    invoke-static {v0}, Lcom/android/camera/FilterPhotoMeisheModuleProxy;->access$800(Lcom/android/camera/FilterPhotoMeisheModuleProxy;)I

    move-result v0

    const/4 v1, 0x3

    rem-int/2addr v0, v1

    if-eqz v0, :cond_0

    .line 376
    iget-object p0, p0, Lcom/android/camera/FilterPhotoMeisheModuleProxy$PreviewDataListener;->this$0:Lcom/android/camera/FilterPhotoMeisheModuleProxy;

    invoke-static {p0}, Lcom/android/camera/FilterPhotoMeisheModuleProxy;->access$808(Lcom/android/camera/FilterPhotoMeisheModuleProxy;)I

    return-void

    .line 379
    :cond_0
    iget-object v0, p0, Lcom/android/camera/FilterPhotoMeisheModuleProxy$PreviewDataListener;->this$0:Lcom/android/camera/FilterPhotoMeisheModuleProxy;

    invoke-static {v0}, Lcom/android/camera/FilterPhotoMeisheModuleProxy;->access$808(Lcom/android/camera/FilterPhotoMeisheModuleProxy;)I

    .line 380
    iget-object v0, p0, Lcom/android/camera/FilterPhotoMeisheModuleProxy$PreviewDataListener;->this$0:Lcom/android/camera/FilterPhotoMeisheModuleProxy;

    invoke-static {v0}, Lcom/android/camera/FilterPhotoMeisheModuleProxy;->access$800(Lcom/android/camera/FilterPhotoMeisheModuleProxy;)I

    move-result v0

    const/4 v2, 0x1

    if-lt v0, v1, :cond_1

    .line 381
    iget-object v0, p0, Lcom/android/camera/FilterPhotoMeisheModuleProxy$PreviewDataListener;->this$0:Lcom/android/camera/FilterPhotoMeisheModuleProxy;

    invoke-static {v0, v2}, Lcom/android/camera/FilterPhotoMeisheModuleProxy;->access$802(Lcom/android/camera/FilterPhotoMeisheModuleProxy;I)I

    .line 383
    :cond_1
    iget-object v0, p0, Lcom/android/camera/FilterPhotoMeisheModuleProxy$PreviewDataListener;->this$0:Lcom/android/camera/FilterPhotoMeisheModuleProxy;

    invoke-static {v0}, Lcom/android/camera/FilterPhotoMeisheModuleProxy;->access$900(Lcom/android/camera/FilterPhotoMeisheModuleProxy;)I

    move-result v0

    const/16 v1, 0xa

    if-le v0, v1, :cond_2

    .line 384
    iget-object v0, p0, Lcom/android/camera/FilterPhotoMeisheModuleProxy$PreviewDataListener;->this$0:Lcom/android/camera/FilterPhotoMeisheModuleProxy;

    invoke-static {v0}, Lcom/android/camera/FilterPhotoMeisheModuleProxy;->access$600(Lcom/android/camera/FilterPhotoMeisheModuleProxy;)Lcom/android/camera/CameraActivity;

    move-result-object v0

    invoke-virtual {v0, v2}, Lcom/android/camera/CameraActivity;->enableCameraSwitch(Z)V

    .line 386
    :cond_2
    iget-object v0, p0, Lcom/android/camera/FilterPhotoMeisheModuleProxy$PreviewDataListener;->this$0:Lcom/android/camera/FilterPhotoMeisheModuleProxy;

    invoke-static {v0}, Lcom/android/camera/FilterPhotoMeisheModuleProxy;->access$900(Lcom/android/camera/FilterPhotoMeisheModuleProxy;)I

    move-result v0

    if-gt v0, v1, :cond_3

    .line 387
    iget-object v0, p0, Lcom/android/camera/FilterPhotoMeisheModuleProxy$PreviewDataListener;->this$0:Lcom/android/camera/FilterPhotoMeisheModuleProxy;

    invoke-static {v0}, Lcom/android/camera/FilterPhotoMeisheModuleProxy;->access$908(Lcom/android/camera/FilterPhotoMeisheModuleProxy;)I

    .line 389
    :cond_3
    iget-object v0, p0, Lcom/android/camera/FilterPhotoMeisheModuleProxy$PreviewDataListener;->this$0:Lcom/android/camera/FilterPhotoMeisheModuleProxy;

    invoke-static {v0}, Lcom/android/camera/FilterPhotoMeisheModuleProxy;->access$1000(Lcom/android/camera/FilterPhotoMeisheModuleProxy;)Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lcom/android/camera/FilterPhotoMeisheModuleProxy$PreviewDataListener$1;

    invoke-direct {v1, p0, p1}, Lcom/android/camera/FilterPhotoMeisheModuleProxy$PreviewDataListener$1;-><init>(Lcom/android/camera/FilterPhotoMeisheModuleProxy$PreviewDataListener;[B)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
