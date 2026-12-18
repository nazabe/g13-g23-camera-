.class Lcom/android/camera/AutoPhotoModuleProxy$PreviewDataListener;
.super Ljava/lang/Object;
.source "AutoPhotoModuleProxy.java"

# interfaces
.implements Lcom/android/camera/CaptureModule$PreviewDataListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/camera/AutoPhotoModuleProxy;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "PreviewDataListener"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/camera/AutoPhotoModuleProxy;


# direct methods
.method private constructor <init>(Lcom/android/camera/AutoPhotoModuleProxy;)V
    .locals 0

    .line 488
    iput-object p1, p0, Lcom/android/camera/AutoPhotoModuleProxy$PreviewDataListener;->this$0:Lcom/android/camera/AutoPhotoModuleProxy;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/camera/AutoPhotoModuleProxy;Lcom/android/camera/AutoPhotoModuleProxy$1;)V
    .locals 0

    .line 488
    invoke-direct {p0, p1}, Lcom/android/camera/AutoPhotoModuleProxy$PreviewDataListener;-><init>(Lcom/android/camera/AutoPhotoModuleProxy;)V

    return-void
.end method


# virtual methods
.method public onImageAvailable(Landroid/media/ImageReader;)V
    .locals 0

    .line 0
    return-void
.end method

.method public onPreviewData([B)V
    .locals 0

    .line 491
    iget-object p0, p0, Lcom/android/camera/AutoPhotoModuleProxy$PreviewDataListener;->this$0:Lcom/android/camera/AutoPhotoModuleProxy;

    invoke-virtual {p0, p1}, Lcom/android/camera/AutoPhotoModuleProxy;->startQrDecode([B)V

    return-void
.end method
