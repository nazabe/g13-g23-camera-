.class Lcom/android/camera/NightPhotoModuleProxy$1;
.super Ljava/lang/Object;
.source "NightPhotoModuleProxy.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/NightPhotoModuleProxy;->initPrivateUI()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/camera/NightPhotoModuleProxy;


# direct methods
.method constructor <init>(Lcom/android/camera/NightPhotoModuleProxy;)V
    .locals 0

    .line 106
    iput-object p1, p0, Lcom/android/camera/NightPhotoModuleProxy$1;->this$0:Lcom/android/camera/NightPhotoModuleProxy;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 109
    iget-object v0, p0, Lcom/android/camera/NightPhotoModuleProxy$1;->this$0:Lcom/android/camera/NightPhotoModuleProxy;

    iget-object v0, v0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/android/camera/CameraActivity;->setModeSwipeNavVisible(Z)V

    .line 110
    iget-object p0, p0, Lcom/android/camera/NightPhotoModuleProxy$1;->this$0:Lcom/android/camera/NightPhotoModuleProxy;

    invoke-virtual {p0}, Lcom/android/camera/NightPhotoModuleProxy;->initNewUI()V

    return-void
.end method
