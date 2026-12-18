.class Lcom/android/camera/TimeLapsVideoModuleProxy$6;
.super Ljava/lang/Object;
.source "TimeLapsVideoModuleProxy.java"

# interfaces
.implements Lcom/android/camera/ui/BalloonSeekBar$OnSelectListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/camera/TimeLapsVideoModuleProxy;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/camera/TimeLapsVideoModuleProxy;


# direct methods
.method constructor <init>(Lcom/android/camera/TimeLapsVideoModuleProxy;)V
    .locals 0

    .line 382
    iput-object p1, p0, Lcom/android/camera/TimeLapsVideoModuleProxy$6;->this$0:Lcom/android/camera/TimeLapsVideoModuleProxy;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onSelect(I)V
    .locals 4

    .line 385
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "ballonBarListener index = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "CAM_TimeLapsVideo"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 386
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v0

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    const-string v3, "pref_camera2_timelapse_value_key"

    invoke-virtual {v0, v3, v1, v2}, Lcom/android/camera/SettingsManager;->setValue(Ljava/lang/String;Ljava/lang/String;I)Z

    if-eqz p1, :cond_3

    const/4 v0, 0x1

    if-eq p1, v0, :cond_2

    const/4 v0, 0x2

    if-eq p1, v0, :cond_1

    const/4 v0, 0x3

    if-eq p1, v0, :cond_0

    goto :goto_0

    .line 398
    :cond_0
    iget-object p0, p0, Lcom/android/camera/TimeLapsVideoModuleProxy$6;->this$0:Lcom/android/camera/TimeLapsVideoModuleProxy;

    iget-object p0, p0, Lcom/android/camera/TimeLapsVideoModuleProxy;->mTimeLapseBtn:Lcom/android/camera/ui/BackgroundRotateImageView;

    const p1, 0x7f080570

    invoke-virtual {p0, p1}, Landroidx/appcompat/widget/AppCompatImageView;->setImageResource(I)V

    goto :goto_0

    .line 395
    :cond_1
    iget-object p0, p0, Lcom/android/camera/TimeLapsVideoModuleProxy$6;->this$0:Lcom/android/camera/TimeLapsVideoModuleProxy;

    iget-object p0, p0, Lcom/android/camera/TimeLapsVideoModuleProxy;->mTimeLapseBtn:Lcom/android/camera/ui/BackgroundRotateImageView;

    const p1, 0x7f08056e

    invoke-virtual {p0, p1}, Landroidx/appcompat/widget/AppCompatImageView;->setImageResource(I)V

    goto :goto_0

    .line 392
    :cond_2
    iget-object p0, p0, Lcom/android/camera/TimeLapsVideoModuleProxy$6;->this$0:Lcom/android/camera/TimeLapsVideoModuleProxy;

    iget-object p0, p0, Lcom/android/camera/TimeLapsVideoModuleProxy;->mTimeLapseBtn:Lcom/android/camera/ui/BackgroundRotateImageView;

    const p1, 0x7f080574

    invoke-virtual {p0, p1}, Landroidx/appcompat/widget/AppCompatImageView;->setImageResource(I)V

    goto :goto_0

    .line 389
    :cond_3
    iget-object p0, p0, Lcom/android/camera/TimeLapsVideoModuleProxy$6;->this$0:Lcom/android/camera/TimeLapsVideoModuleProxy;

    iget-object p0, p0, Lcom/android/camera/TimeLapsVideoModuleProxy;->mTimeLapseBtn:Lcom/android/camera/ui/BackgroundRotateImageView;

    const p1, 0x7f080572

    invoke-virtual {p0, p1}, Landroidx/appcompat/widget/AppCompatImageView;->setImageResource(I)V

    :goto_0
    return-void
.end method
