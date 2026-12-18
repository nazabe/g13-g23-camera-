.class Lcom/android/camera/ui/SeekBarControlUI$15;
.super Ljava/lang/Object;
.source "SeekBarControlUI.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/ui/SeekBarControlUI;->setSeekBarUIVisibility(Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/camera/ui/SeekBarControlUI;

.field final synthetic val$visible:Z


# direct methods
.method constructor <init>(Lcom/android/camera/ui/SeekBarControlUI;Z)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 704
    iput-object p1, p0, Lcom/android/camera/ui/SeekBarControlUI$15;->this$0:Lcom/android/camera/ui/SeekBarControlUI;

    iput-boolean p2, p0, Lcom/android/camera/ui/SeekBarControlUI$15;->val$visible:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 709
    iget-object v0, p0, Lcom/android/camera/ui/SeekBarControlUI$15;->this$0:Lcom/android/camera/ui/SeekBarControlUI;

    iget-object v0, v0, Lcom/android/camera/ui/SeekBarControlUI;->seekBarFrameLayout:Landroid/widget/FrameLayout;

    iget-boolean v1, p0, Lcom/android/camera/ui/SeekBarControlUI$15;->val$visible:Z

    if-eqz v1, :cond_0

    const/4 v1, 0x0

    goto :goto_0

    :cond_0
    const/16 v1, 0x8

    :goto_0
    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setVisibility(I)V

    .line 710
    iget-object v0, p0, Lcom/android/camera/ui/SeekBarControlUI$15;->this$0:Lcom/android/camera/ui/SeekBarControlUI;

    iget-boolean v1, p0, Lcom/android/camera/ui/SeekBarControlUI$15;->val$visible:Z

    iput-boolean v1, v0, Lcom/android/camera/ui/SeekBarControlUI;->showSeekBar:Z

    if-eqz v1, :cond_1

    .line 711
    iget-object v1, v0, Lcom/android/camera/ui/SeekBarControlUI;->key:Ljava/lang/String;

    const-string v2, "pref_camera2_front_boken_key"

    if-ne v1, v2, :cond_1

    .line 712
    iget-object v1, v0, Lcom/android/camera/ui/SeekBarControlUI;->seekBar:Landroid/widget/SeekBar;

    iget-object v0, v0, Lcom/android/camera/ui/SeekBarControlUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v2, 0x7f080324

    invoke-virtual {v0, v2}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/widget/SeekBar;->setThumb(Landroid/graphics/drawable/Drawable;)V

    goto :goto_1

    .line 714
    :cond_1
    iget-object v1, v0, Lcom/android/camera/ui/SeekBarControlUI;->seekBar:Landroid/widget/SeekBar;

    iget-object v0, v0, Lcom/android/camera/ui/SeekBarControlUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v2, 0x7f0801a5

    invoke-virtual {v0, v2}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/widget/SeekBar;->setThumb(Landroid/graphics/drawable/Drawable;)V

    .line 717
    :goto_1
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v0

    iget-object v1, p0, Lcom/android/camera/ui/SeekBarControlUI$15;->this$0:Lcom/android/camera/ui/SeekBarControlUI;

    iget-object v2, v1, Lcom/android/camera/ui/SeekBarControlUI;->key:Ljava/lang/String;

    iget-object v1, v1, Lcom/android/camera/ui/SeekBarControlUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v1}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyForQuick()Lcom/android/camera/IModuleProxy;

    move-result-object v1

    invoke-interface {v1}, Lcom/android/camera/IModuleProxy;->getCameraID()I

    move-result v1

    invoke-virtual {v0, v2, v1}, Lcom/android/camera/SettingsManager;->getValue(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_2

    const-string v0, "6"

    .line 719
    :cond_2
    iget-object v1, p0, Lcom/android/camera/ui/SeekBarControlUI$15;->this$0:Lcom/android/camera/ui/SeekBarControlUI;

    iget-object v1, v1, Lcom/android/camera/ui/SeekBarControlUI;->seekBar:Landroid/widget/SeekBar;

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {v1, v0}, Landroid/widget/SeekBar;->setProgress(I)V

    .line 720
    iget-object p0, p0, Lcom/android/camera/ui/SeekBarControlUI$15;->this$0:Lcom/android/camera/ui/SeekBarControlUI;

    iget-boolean p0, p0, Lcom/android/camera/ui/SeekBarControlUI;->showSelector:Z

    return-void
.end method
