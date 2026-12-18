.class Lcom/android/camera/AutoPhotoModuleProxy$2$1;
.super Ljava/lang/Object;
.source "AutoPhotoModuleProxy.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/AutoPhotoModuleProxy$2;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/android/camera/AutoPhotoModuleProxy$2;


# direct methods
.method constructor <init>(Lcom/android/camera/AutoPhotoModuleProxy$2;)V
    .locals 0

    .line 305
    iput-object p1, p0, Lcom/android/camera/AutoPhotoModuleProxy$2$1;->this$1:Lcom/android/camera/AutoPhotoModuleProxy$2;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 308
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v0

    iget-object v1, p0, Lcom/android/camera/AutoPhotoModuleProxy$2$1;->this$1:Lcom/android/camera/AutoPhotoModuleProxy$2;

    iget-object v1, v1, Lcom/android/camera/AutoPhotoModuleProxy$2;->this$0:Lcom/android/camera/AutoPhotoModuleProxy;

    iget v1, v1, Lcom/android/camera/PhotoModuleProxy;->mCameraId:I

    const-string v2, "pref_camera2_beauty_skin_key"

    invoke-virtual {v0, v2, v1}, Lcom/android/camera/SettingsManager;->getValue(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v0

    .line 309
    iget-object v1, p0, Lcom/android/camera/AutoPhotoModuleProxy$2$1;->this$1:Lcom/android/camera/AutoPhotoModuleProxy$2;

    iget-object v1, v1, Lcom/android/camera/AutoPhotoModuleProxy$2;->this$0:Lcom/android/camera/AutoPhotoModuleProxy;

    invoke-static {v1}, Lcom/android/camera/AutoPhotoModuleProxy;->access$000(Lcom/android/camera/AutoPhotoModuleProxy;)Lcom/android/camera/ui/SeekBarControlUI;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/camera/ui/SeekBarControlUI;->getBeautySeekBar()Landroid/widget/SeekBar;

    move-result-object v1

    invoke-virtual {v1}, Landroid/widget/SeekBar;->getProgress()I

    move-result v1

    if-eqz v0, :cond_0

    .line 310
    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2

    if-eq v1, v2, :cond_0

    .line 312
    iget-object p0, p0, Lcom/android/camera/AutoPhotoModuleProxy$2$1;->this$1:Lcom/android/camera/AutoPhotoModuleProxy$2;

    iget-object p0, p0, Lcom/android/camera/AutoPhotoModuleProxy$2;->this$0:Lcom/android/camera/AutoPhotoModuleProxy;

    invoke-static {p0}, Lcom/android/camera/AutoPhotoModuleProxy;->access$000(Lcom/android/camera/AutoPhotoModuleProxy;)Lcom/android/camera/ui/SeekBarControlUI;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/camera/ui/SeekBarControlUI;->getBeautySeekBar()Landroid/widget/SeekBar;

    move-result-object p0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Landroid/widget/SeekBar;->setProgress(I)V

    :cond_0
    return-void
.end method
