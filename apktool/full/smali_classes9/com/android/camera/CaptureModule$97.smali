.class Lcom/android/camera/CaptureModule$97;
.super Ljava/lang/Object;
.source "CaptureModule.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/CaptureModule;->showShutterButtonLoading()V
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

    .line 12303
    iput-object p1, p0, Lcom/android/camera/CaptureModule$97;->this$0:Lcom/android/camera/CaptureModule;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 12306
    iget-object v0, p0, Lcom/android/camera/CaptureModule$97;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {v0}, Lcom/android/camera/CaptureModule;->access$000(Lcom/android/camera/CaptureModule;)Lcom/android/camera/CameraActivity;

    move-result-object v0

    iget-object p0, p0, Lcom/android/camera/CaptureModule$97;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {p0}, Lcom/android/camera/CaptureModule;->access$7800(Lcom/android/camera/CaptureModule;)Landroid/graphics/Bitmap;

    move-result-object p0

    invoke-virtual {v0, p0}, Lcom/android/camera/CameraActivity;->updateThumbnailWithoutVisible(Landroid/graphics/Bitmap;)V

    return-void
.end method
