.class Lcom/android/camera/CameraActivity$46;
.super Ljava/lang/Object;
.source "CameraActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/CameraActivity;->closeModule(Lcom/android/camera/IModuleProxy;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/camera/CameraActivity;

.field final synthetic val$moduleProxy:Lcom/android/camera/IModuleProxy;


# direct methods
.method constructor <init>(Lcom/android/camera/CameraActivity;Lcom/android/camera/IModuleProxy;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 5463
    iput-object p1, p0, Lcom/android/camera/CameraActivity$46;->this$0:Lcom/android/camera/CameraActivity;

    iput-object p2, p0, Lcom/android/camera/CameraActivity$46;->val$moduleProxy:Lcom/android/camera/IModuleProxy;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 0

    .line 5466
    iget-object p0, p0, Lcom/android/camera/CameraActivity$46;->val$moduleProxy:Lcom/android/camera/IModuleProxy;

    invoke-interface {p0}, Lcom/android/camera/IModuleProxy;->unInit()V

    return-void
.end method
