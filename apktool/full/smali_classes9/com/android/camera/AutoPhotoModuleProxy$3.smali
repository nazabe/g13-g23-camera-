.class Lcom/android/camera/AutoPhotoModuleProxy$3;
.super Ljava/lang/Object;
.source "AutoPhotoModuleProxy.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/AutoPhotoModuleProxy;->setBeautyAttrs([I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/camera/AutoPhotoModuleProxy;

.field final synthetic val$valuefl:I


# direct methods
.method constructor <init>(Lcom/android/camera/AutoPhotoModuleProxy;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 393
    iput-object p1, p0, Lcom/android/camera/AutoPhotoModuleProxy$3;->this$0:Lcom/android/camera/AutoPhotoModuleProxy;

    iput p2, p0, Lcom/android/camera/AutoPhotoModuleProxy$3;->val$valuefl:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 395
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget v2, p0, Lcom/android/camera/AutoPhotoModuleProxy$3;->val$valuefl:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ""

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/android/camera/AutoPhotoModuleProxy$3;->this$0:Lcom/android/camera/AutoPhotoModuleProxy;

    invoke-virtual {v2}, Lcom/android/camera/PhotoModuleProxy;->getCameraID()I

    move-result v2

    const-string v3, "pref_camera2_beauty_skin_key"

    invoke-virtual {v0, v3, v1, v2}, Lcom/android/camera/SettingsManager;->setValue(Ljava/lang/String;Ljava/lang/String;I)Z

    .line 396
    iget-object v0, p0, Lcom/android/camera/AutoPhotoModuleProxy$3;->this$0:Lcom/android/camera/AutoPhotoModuleProxy;

    invoke-static {v0}, Lcom/android/camera/AutoPhotoModuleProxy;->access$000(Lcom/android/camera/AutoPhotoModuleProxy;)Lcom/android/camera/ui/SeekBarControlUI;

    move-result-object v0

    iget p0, p0, Lcom/android/camera/AutoPhotoModuleProxy$3;->val$valuefl:I

    invoke-virtual {v0, v3, p0}, Lcom/android/camera/ui/SeekBarControlUI;->onSelectorItemClicked(Ljava/lang/String;I)V

    return-void
.end method
