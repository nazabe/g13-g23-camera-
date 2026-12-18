.class Lcom/android/camera/AutoPhotoModuleProxy$6;
.super Ljava/lang/Object;
.source "AutoPhotoModuleProxy.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/AutoPhotoModuleProxy;->setGoogleLensBtnVisible(Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/camera/AutoPhotoModuleProxy;

.field final synthetic val$visible:Z


# direct methods
.method constructor <init>(Lcom/android/camera/AutoPhotoModuleProxy;Z)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 431
    iput-object p1, p0, Lcom/android/camera/AutoPhotoModuleProxy$6;->this$0:Lcom/android/camera/AutoPhotoModuleProxy;

    iput-boolean p2, p0, Lcom/android/camera/AutoPhotoModuleProxy$6;->val$visible:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 434
    iget-object v0, p0, Lcom/android/camera/AutoPhotoModuleProxy$6;->this$0:Lcom/android/camera/AutoPhotoModuleProxy;

    invoke-static {v0}, Lcom/android/camera/AutoPhotoModuleProxy;->access$000(Lcom/android/camera/AutoPhotoModuleProxy;)Lcom/android/camera/ui/SeekBarControlUI;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v0

    iget-object v1, p0, Lcom/android/camera/AutoPhotoModuleProxy$6;->this$0:Lcom/android/camera/AutoPhotoModuleProxy;

    invoke-virtual {v1}, Lcom/android/camera/PhotoModuleProxy;->getCameraID()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/camera/SettingsManager;->isFacingFront(I)Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/android/camera/AutoPhotoModuleProxy$6;->this$0:Lcom/android/camera/AutoPhotoModuleProxy;

    invoke-static {v0}, Lcom/android/camera/AutoPhotoModuleProxy;->access$000(Lcom/android/camera/AutoPhotoModuleProxy;)Lcom/android/camera/ui/SeekBarControlUI;

    move-result-object v0

    iget-boolean p0, p0, Lcom/android/camera/AutoPhotoModuleProxy$6;->val$visible:Z

    invoke-virtual {v0, p0}, Lcom/android/camera/ui/SeekBarControlUI;->setGoogleLensBtnVisibility(Z)V

    :cond_0
    return-void
.end method
