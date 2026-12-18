.class Lcom/android/camera/ManualPhotoUI$3;
.super Ljava/lang/Object;
.source "ManualPhotoUI.java"

# interfaces
.implements Landroid/widget/SeekBar$OnSeekBarChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/camera/ManualPhotoUI;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/camera/ManualPhotoUI;


# direct methods
.method constructor <init>(Lcom/android/camera/ManualPhotoUI;)V
    .locals 0

    .line 192
    iput-object p1, p0, Lcom/android/camera/ManualPhotoUI$3;->this$0:Lcom/android/camera/ManualPhotoUI;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onProgressChanged(Landroid/widget/SeekBar;IZ)V
    .locals 7

    .line 199
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, " exptime progressbar newProgress = "

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p3, "CAM_ManualPhotoUI"

    invoke-static {p3, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 200
    iget-object p1, p0, Lcom/android/camera/ManualPhotoUI$3;->this$0:Lcom/android/camera/ManualPhotoUI;

    invoke-static {p1}, Lcom/android/camera/ManualPhotoUI;->access$000(Lcom/android/camera/ManualPhotoUI;)Lcom/android/camera/ManualPhotoModuleProxy;

    move-result-object p1

    const-string p3, "pref_camera2_app_exptime_key"

    invoke-virtual {p1, p3, p2}, Lcom/android/camera/ManualPhotoModuleProxy;->onProgressValueChanged(Ljava/lang/String;I)V

    .line 201
    iget-object p1, p0, Lcom/android/camera/ManualPhotoUI$3;->this$0:Lcom/android/camera/ManualPhotoUI;

    invoke-static {p1}, Lcom/android/camera/ManualPhotoUI;->access$600(Lcom/android/camera/ManualPhotoUI;)Lcom/android/camera/ui/ExtendsSeekBar;

    move-result-object p3

    invoke-static {p1, p3}, Lcom/android/camera/ManualPhotoUI;->access$200(Lcom/android/camera/ManualPhotoUI;Lcom/android/camera/ui/ExtendsSeekBar;)Z

    move-result p1

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/android/camera/ManualPhotoUI$3;->this$0:Lcom/android/camera/ManualPhotoUI;

    invoke-static {p1}, Lcom/android/camera/ManualPhotoUI;->access$400(Lcom/android/camera/ManualPhotoUI;)Landroid/media/SoundPool;

    move-result-object v0

    iget-object p1, p0, Lcom/android/camera/ManualPhotoUI$3;->this$0:Lcom/android/camera/ManualPhotoUI;

    invoke-static {p1}, Lcom/android/camera/ManualPhotoUI;->access$300(Lcom/android/camera/ManualPhotoUI;)I

    move-result v1

    const/high16 v2, 0x3f800000    # 1.0f

    const/high16 v3, 0x3f800000    # 1.0f

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/high16 v6, 0x3f800000    # 1.0f

    invoke-virtual/range {v0 .. v6}, Landroid/media/SoundPool;->play(IFFIIF)I

    .line 202
    :cond_0
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object p1

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, ""

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    iget-object p0, p0, Lcom/android/camera/ManualPhotoUI$3;->this$0:Lcom/android/camera/ManualPhotoUI;

    invoke-virtual {p0}, Lcom/android/camera/ManualPhotoUI;->getCameraID()I

    move-result p0

    const-string p3, "pref_camera2_app_exptime_progress_key"

    invoke-virtual {p1, p3, p2, p0}, Lcom/android/camera/SettingsManager;->setValue(Ljava/lang/String;Ljava/lang/String;I)Z

    return-void
.end method

.method public onStartTrackingTouch(Landroid/widget/SeekBar;)V
    .locals 0

    .line 0
    return-void
.end method

.method public onStopTrackingTouch(Landroid/widget/SeekBar;)V
    .locals 0

    .line 0
    return-void
.end method
