.class Lcom/android/camera/WideAnglePanoramaModuleProxy$MorphoPanoramaResultCallback;
.super Ljava/lang/Object;
.source "WideAnglePanoramaModuleProxy.java"

# interfaces
.implements Lcom/morphoinc/app/sdk/MorphoPanoramaGP3$OnResultCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/camera/WideAnglePanoramaModuleProxy;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "MorphoPanoramaResultCallback"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/camera/WideAnglePanoramaModuleProxy;


# direct methods
.method private constructor <init>(Lcom/android/camera/WideAnglePanoramaModuleProxy;)V
    .locals 0

    .line 1484
    iput-object p1, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy$MorphoPanoramaResultCallback;->this$0:Lcom/android/camera/WideAnglePanoramaModuleProxy;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/camera/WideAnglePanoramaModuleProxy;Lcom/android/camera/WideAnglePanoramaModuleProxy$1;)V
    .locals 0

    .line 1484
    invoke-direct {p0, p1}, Lcom/android/camera/WideAnglePanoramaModuleProxy$MorphoPanoramaResultCallback;-><init>(Lcom/android/camera/WideAnglePanoramaModuleProxy;)V

    return-void
.end method


# virtual methods
.method public onDataAvailable([BLcom/morphoinc/app/sdk/MorphoPanoramaImageFormat$ImageType;II)V
    .locals 2

    .line 1487
    sget-object v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$3;->$SwitchMap$com$morphoinc$app$sdk$MorphoPanoramaImageFormat$ImageType:[I

    invoke-virtual {p2}, Ljava/lang/Enum;->ordinal()I

    move-result p2

    aget p2, v0, p2

    const/4 v0, 0x1

    if-eq p2, v0, :cond_0

    goto :goto_1

    :cond_0
    const-string p2, "CAM_WidePanoModule"

    const-string v0, "onDataAvailable: save panorama"

    .line 1489
    invoke-static {p2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1491
    iget-object p2, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy$MorphoPanoramaResultCallback;->this$0:Lcom/android/camera/WideAnglePanoramaModuleProxy;

    invoke-static {p2}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->access$4100(Lcom/android/camera/WideAnglePanoramaModuleProxy;)I

    move-result p2

    const/16 v0, 0xb4

    const/16 v1, 0x5a

    if-ne p2, v0, :cond_1

    const/16 p2, 0x10e

    goto :goto_0

    :cond_1
    move p2, v1

    .line 1494
    :goto_0
    iget-object v0, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy$MorphoPanoramaResultCallback;->this$0:Lcom/android/camera/WideAnglePanoramaModuleProxy;

    invoke-static {v0, p1, p3, p4, v1}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->access$4200(Lcom/android/camera/WideAnglePanoramaModuleProxy;[BIII)[B

    move-result-object p1

    invoke-static {v0, p1, p3, p4, p2}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->access$4300(Lcom/android/camera/WideAnglePanoramaModuleProxy;[BIII)Landroid/net/Uri;

    move-result-object p1

    if-eqz p1, :cond_2

    .line 1498
    iget-object p2, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy$MorphoPanoramaResultCallback;->this$0:Lcom/android/camera/WideAnglePanoramaModuleProxy;

    iget-object p2, p2, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    new-instance p3, Lcom/android/camera/WideAnglePanoramaModuleProxy$MorphoPanoramaResultCallback$1;

    invoke-direct {p3, p0, p1}, Lcom/android/camera/WideAnglePanoramaModuleProxy$MorphoPanoramaResultCallback$1;-><init>(Lcom/android/camera/WideAnglePanoramaModuleProxy$MorphoPanoramaResultCallback;Landroid/net/Uri;)V

    invoke-virtual {p2, p3}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    :cond_2
    :goto_1
    return-void
.end method
