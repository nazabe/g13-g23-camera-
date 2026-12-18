.class Lcom/android/camera/WideAnglePanoramaModuleProxy$MorphoPanoramaEngineCallback;
.super Ljava/lang/Object;
.source "WideAnglePanoramaModuleProxy.java"

# interfaces
.implements Lcom/morphoinc/app/sdk/MorphoPanoramaGP3$OnFrameCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/camera/WideAnglePanoramaModuleProxy;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "MorphoPanoramaEngineCallback"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/camera/WideAnglePanoramaModuleProxy;


# direct methods
.method private constructor <init>(Lcom/android/camera/WideAnglePanoramaModuleProxy;)V
    .locals 0

    .line 1510
    iput-object p1, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy$MorphoPanoramaEngineCallback;->this$0:Lcom/android/camera/WideAnglePanoramaModuleProxy;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/camera/WideAnglePanoramaModuleProxy;Lcom/android/camera/WideAnglePanoramaModuleProxy$1;)V
    .locals 0

    .line 1510
    invoke-direct {p0, p1}, Lcom/android/camera/WideAnglePanoramaModuleProxy$MorphoPanoramaEngineCallback;-><init>(Lcom/android/camera/WideAnglePanoramaModuleProxy;)V

    return-void
.end method


# virtual methods
.method public onDirectionUpdate(I)V
    .locals 0

    .line 1520
    iget-object p0, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy$MorphoPanoramaEngineCallback;->this$0:Lcom/android/camera/WideAnglePanoramaModuleProxy;

    invoke-static {p0, p1}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->access$1402(Lcom/android/camera/WideAnglePanoramaModuleProxy;I)I

    return-void
.end method

.method public onPreviewUpdate(Landroid/graphics/Bitmap;II)V
    .locals 0

    .line 1515
    iget-object p0, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy$MorphoPanoramaEngineCallback;->this$0:Lcom/android/camera/WideAnglePanoramaModuleProxy;

    invoke-static {p0, p1}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->access$2602(Lcom/android/camera/WideAnglePanoramaModuleProxy;Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;

    return-void
.end method
