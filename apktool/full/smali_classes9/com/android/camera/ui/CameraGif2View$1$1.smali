.class Lcom/android/camera/ui/CameraGif2View$1$1;
.super Ljava/lang/Object;
.source "CameraGif2View.java"

# interfaces
.implements Landroid/graphics/ImageDecoder$OnHeaderDecodedListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/ui/CameraGif2View$1;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/android/camera/ui/CameraGif2View$1;


# direct methods
.method constructor <init>(Lcom/android/camera/ui/CameraGif2View$1;)V
    .locals 0

    .line 43
    iput-object p1, p0, Lcom/android/camera/ui/CameraGif2View$1$1;->this$1:Lcom/android/camera/ui/CameraGif2View$1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onHeaderDecoded(Landroid/graphics/ImageDecoder;Landroid/graphics/ImageDecoder$ImageInfo;Landroid/graphics/ImageDecoder$Source;)V
    .locals 0

    const/4 p2, 0x1

    .line 46
    invoke-virtual {p1, p2}, Landroid/graphics/ImageDecoder;->setTargetSampleSize(I)V

    .line 47
    new-instance p2, Lcom/android/camera/ui/CameraGif2View$1$1$1;

    invoke-direct {p2, p0}, Lcom/android/camera/ui/CameraGif2View$1$1$1;-><init>(Lcom/android/camera/ui/CameraGif2View$1$1;)V

    invoke-virtual {p1, p2}, Landroid/graphics/ImageDecoder;->setPostProcessor(Landroid/graphics/PostProcessor;)V

    return-void
.end method
