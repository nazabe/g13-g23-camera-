.class Lcom/android/camera/CaptureUI$57;
.super Ljava/lang/Object;
.source "CaptureUI.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/CaptureUI;->hideCameraControls(Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/camera/CaptureUI;

.field final synthetic val$hide:Z


# direct methods
.method constructor <init>(Lcom/android/camera/CaptureUI;Z)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 3270
    iput-object p1, p0, Lcom/android/camera/CaptureUI$57;->this$0:Lcom/android/camera/CaptureUI;

    iput-boolean p2, p0, Lcom/android/camera/CaptureUI$57;->val$hide:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 8

    .line 3273
    iget-object v0, p0, Lcom/android/camera/CaptureUI$57;->this$0:Lcom/android/camera/CaptureUI;

    invoke-static {v0}, Lcom/android/camera/CaptureUI;->access$3100(Lcom/android/camera/CaptureUI;)Ljava/util/List;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/android/camera/CaptureUI$57;->this$0:Lcom/android/camera/CaptureUI;

    invoke-static {v0}, Lcom/android/camera/CaptureUI;->access$3100(Lcom/android/camera/CaptureUI;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 3274
    :cond_0
    iget-object v0, p0, Lcom/android/camera/CaptureUI$57;->this$0:Lcom/android/camera/CaptureUI;

    invoke-static {v0}, Lcom/android/camera/CaptureUI;->access$300(Lcom/android/camera/CaptureUI;)Lcom/android/camera/CameraActivity;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/camera/CameraActivity;->getAnimationManager()Lcom/android/camera/AnimationManager;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/camera/AnimationManager;->getFirstLines()Ljava/util/List;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/android/camera/CaptureUI;->access$3102(Lcom/android/camera/CaptureUI;Ljava/util/List;)Ljava/util/List;

    .line 3275
    iget-boolean v0, p0, Lcom/android/camera/CaptureUI$57;->val$hide:Z

    const/16 v1, 0x8

    const/4 v2, 0x0

    if-eqz v0, :cond_1

    move v0, v1

    goto :goto_0

    :cond_1
    move v0, v2

    .line 3276
    :goto_0
    iget-object v3, p0, Lcom/android/camera/CaptureUI$57;->this$0:Lcom/android/camera/CaptureUI;

    invoke-static {v3}, Lcom/android/camera/CaptureUI;->access$300(Lcom/android/camera/CaptureUI;)Lcom/android/camera/CameraActivity;

    move-result-object v3

    invoke-virtual {v3}, Lcom/android/camera/CameraActivity;->getCameraUI()Lcom/android/camera/CameraUI;

    move-result-object v3

    iget-boolean v4, p0, Lcom/android/camera/CaptureUI$57;->val$hide:Z

    xor-int/lit8 v4, v4, 0x1

    invoke-virtual {v3, v4}, Lcom/android/camera/CameraUI;->setTopBarVisible(Z)V

    .line 3277
    iget-object v3, p0, Lcom/android/camera/CaptureUI$57;->this$0:Lcom/android/camera/CaptureUI;

    invoke-static {v3}, Lcom/android/camera/CaptureUI;->access$300(Lcom/android/camera/CaptureUI;)Lcom/android/camera/CameraActivity;

    move-result-object v3

    invoke-virtual {v3}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result v3

    const/16 v4, 0xb

    if-eq v3, v4, :cond_3

    iget-object v3, p0, Lcom/android/camera/CaptureUI$57;->this$0:Lcom/android/camera/CaptureUI;

    .line 3278
    invoke-static {v3}, Lcom/android/camera/CaptureUI;->access$300(Lcom/android/camera/CaptureUI;)Lcom/android/camera/CameraActivity;

    move-result-object v3

    invoke-virtual {v3}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result v3

    if-eq v3, v1, :cond_3

    .line 3279
    iget-boolean v3, p0, Lcom/android/camera/CaptureUI$57;->val$hide:Z

    if-eqz v3, :cond_2

    .line 3280
    iget-object v3, p0, Lcom/android/camera/CaptureUI$57;->this$0:Lcom/android/camera/CaptureUI;

    invoke-static {v3}, Lcom/android/camera/CaptureUI;->access$2300(Lcom/android/camera/CaptureUI;)Lcom/android/camera/ShutterButton;

    move-result-object v3

    const v5, 0x7f0800c3

    invoke-virtual {v3, v5}, Landroidx/appcompat/widget/AppCompatImageView;->setImageResource(I)V

    goto :goto_1

    .line 3282
    :cond_2
    iget-object v3, p0, Lcom/android/camera/CaptureUI$57;->this$0:Lcom/android/camera/CaptureUI;

    invoke-static {v3}, Lcom/android/camera/CaptureUI;->access$2300(Lcom/android/camera/CaptureUI;)Lcom/android/camera/ShutterButton;

    move-result-object v3

    sget v5, Lcom/android/camera/CaptureUI;->mDrawableBtnNewShutter:I

    invoke-virtual {v3, v5}, Landroidx/appcompat/widget/AppCompatImageView;->setImageResource(I)V

    .line 3284
    :goto_1
    iget-object v3, p0, Lcom/android/camera/CaptureUI$57;->this$0:Lcom/android/camera/CaptureUI;

    invoke-static {v3}, Lcom/android/camera/CaptureUI;->access$300(Lcom/android/camera/CaptureUI;)Lcom/android/camera/CameraActivity;

    move-result-object v3

    invoke-virtual {v3}, Lcom/android/camera/CameraActivity;->getPrivateLayoutContainer()Landroid/widget/FrameLayout;

    move-result-object v3

    invoke-virtual {v3, v0}, Landroid/widget/FrameLayout;->setVisibility(I)V

    .line 3286
    :cond_3
    iget-object v3, p0, Lcom/android/camera/CaptureUI$57;->this$0:Lcom/android/camera/CaptureUI;

    invoke-static {v3}, Lcom/android/camera/CaptureUI;->access$300(Lcom/android/camera/CaptureUI;)Lcom/android/camera/CameraActivity;

    move-result-object v3

    invoke-virtual {v3}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result v3

    const/16 v5, 0xc

    if-ne v3, v5, :cond_4

    .line 3287
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v3

    iget-object v6, p0, Lcom/android/camera/CaptureUI$57;->this$0:Lcom/android/camera/CaptureUI;

    invoke-static {v6}, Lcom/android/camera/CaptureUI;->access$500(Lcom/android/camera/CaptureUI;)Lcom/android/camera/CaptureModule;

    move-result-object v6

    invoke-virtual {v6}, Lcom/android/camera/CaptureModule;->getCameraId()I

    move-result v6

    invoke-virtual {v3, v6}, Lcom/android/camera/SettingsManager;->isFacingFront(I)Z

    move-result v3

    if-eqz v3, :cond_4

    .line 3288
    iget-object v3, p0, Lcom/android/camera/CaptureUI$57;->this$0:Lcom/android/camera/CaptureUI;

    invoke-static {v3}, Lcom/android/camera/CaptureUI;->access$3200(Lcom/android/camera/CaptureUI;)Landroid/view/View;

    move-result-object v3

    invoke-virtual {v3, v2}, Landroid/view/View;->setVisibility(I)V

    .line 3289
    iget-object v3, p0, Lcom/android/camera/CaptureUI$57;->this$0:Lcom/android/camera/CaptureUI;

    invoke-static {v3}, Lcom/android/camera/CaptureUI;->access$3300(Lcom/android/camera/CaptureUI;)Landroid/view/View;

    move-result-object v3

    invoke-virtual {v3, v2}, Landroid/view/View;->setVisibility(I)V

    goto :goto_2

    .line 3291
    :cond_4
    iget-object v3, p0, Lcom/android/camera/CaptureUI$57;->this$0:Lcom/android/camera/CaptureUI;

    invoke-static {v3}, Lcom/android/camera/CaptureUI;->access$3200(Lcom/android/camera/CaptureUI;)Landroid/view/View;

    move-result-object v3

    invoke-virtual {v3, v0}, Landroid/view/View;->setVisibility(I)V

    .line 3292
    iget-object v3, p0, Lcom/android/camera/CaptureUI$57;->this$0:Lcom/android/camera/CaptureUI;

    invoke-static {v3}, Lcom/android/camera/CaptureUI;->access$3300(Lcom/android/camera/CaptureUI;)Landroid/view/View;

    move-result-object v3

    invoke-virtual {v3, v0}, Landroid/view/View;->setVisibility(I)V

    .line 3294
    :goto_2
    iget-object v3, p0, Lcom/android/camera/CaptureUI$57;->this$0:Lcom/android/camera/CaptureUI;

    invoke-static {v3}, Lcom/android/camera/CaptureUI;->access$1600(Lcom/android/camera/CaptureUI;)Lcom/android/camera/ui/ThumbnailImageView;

    move-result-object v3

    invoke-virtual {v3, v0}, Lcom/android/camera/ui/ThumbnailImageView;->setVisibility(I)V

    .line 3295
    iget-object v3, p0, Lcom/android/camera/CaptureUI$57;->this$0:Lcom/android/camera/CaptureUI;

    invoke-static {v3}, Lcom/android/camera/CaptureUI;->access$300(Lcom/android/camera/CaptureUI;)Lcom/android/camera/CameraActivity;

    move-result-object v3

    invoke-virtual {v3}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result v3

    const/16 v6, 0x9

    if-ne v3, v6, :cond_5

    .line 3296
    iget-object v3, p0, Lcom/android/camera/CaptureUI$57;->this$0:Lcom/android/camera/CaptureUI;

    invoke-virtual {v3, v2}, Lcom/android/camera/CaptureUI;->setThumbnailImageVisible(Z)V

    .line 3297
    iget-object v3, p0, Lcom/android/camera/CaptureUI$57;->this$0:Lcom/android/camera/CaptureUI;

    iget-boolean v6, p0, Lcom/android/camera/CaptureUI$57;->val$hide:Z

    xor-int/lit8 v6, v6, 0x1

    invoke-virtual {v3, v6}, Lcom/android/camera/CaptureUI;->setZoomLayoutVisibility(Z)V

    .line 3298
    iget-object v3, p0, Lcom/android/camera/CaptureUI$57;->this$0:Lcom/android/camera/CaptureUI;

    invoke-static {v3}, Lcom/android/camera/CaptureUI;->access$300(Lcom/android/camera/CaptureUI;)Lcom/android/camera/CameraActivity;

    move-result-object v3

    iget-boolean v6, p0, Lcom/android/camera/CaptureUI$57;->val$hide:Z

    xor-int/lit8 v6, v6, 0x1

    invoke-virtual {v3, v6}, Lcom/android/camera/CameraActivity;->setModeSwipeNavVisible(Z)V

    .line 3300
    :cond_5
    iget-object v3, p0, Lcom/android/camera/CaptureUI$57;->this$0:Lcom/android/camera/CaptureUI;

    invoke-static {v3}, Lcom/android/camera/CaptureUI;->access$1400(Lcom/android/camera/CaptureUI;)Landroid/widget/ToggleButton;

    move-result-object v3

    invoke-virtual {v3, v0}, Landroid/widget/ToggleButton;->setVisibility(I)V

    .line 3301
    iget-object v3, p0, Lcom/android/camera/CaptureUI$57;->this$0:Lcom/android/camera/CaptureUI;

    invoke-static {v3}, Lcom/android/camera/CaptureUI;->access$300(Lcom/android/camera/CaptureUI;)Lcom/android/camera/CameraActivity;

    move-result-object v3

    invoke-virtual {v3}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result v3

    const/16 v6, 0x13

    if-eq v3, v4, :cond_7

    iget-object v3, p0, Lcom/android/camera/CaptureUI$57;->this$0:Lcom/android/camera/CaptureUI;

    .line 3302
    invoke-static {v3}, Lcom/android/camera/CaptureUI;->access$300(Lcom/android/camera/CaptureUI;)Lcom/android/camera/CameraActivity;

    move-result-object v3

    invoke-virtual {v3}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result v3

    if-ne v3, v6, :cond_6

    goto :goto_3

    .line 3305
    :cond_6
    iget-object v2, p0, Lcom/android/camera/CaptureUI$57;->this$0:Lcom/android/camera/CaptureUI;

    invoke-static {v2}, Lcom/android/camera/CaptureUI;->access$1300(Lcom/android/camera/CaptureUI;)Lcom/android/camera/ui/RotateImageView;

    move-result-object v2

    invoke-virtual {v2, v0}, Landroid/widget/ImageView;->setVisibility(I)V

    goto :goto_4

    .line 3303
    :cond_7
    :goto_3
    iget-object v3, p0, Lcom/android/camera/CaptureUI$57;->this$0:Lcom/android/camera/CaptureUI;

    invoke-virtual {v3, v2}, Lcom/android/camera/CaptureUI;->setSwitcherImageVisible(Z)V

    .line 3307
    :goto_4
    iget-object v2, p0, Lcom/android/camera/CaptureUI$57;->this$0:Lcom/android/camera/CaptureUI;

    invoke-static {v2}, Lcom/android/camera/CaptureUI;->access$300(Lcom/android/camera/CaptureUI;)Lcom/android/camera/CameraActivity;

    move-result-object v2

    invoke-virtual {v2}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result v2

    if-nez v2, :cond_8

    .line 3308
    iget-object v2, p0, Lcom/android/camera/CaptureUI$57;->this$0:Lcom/android/camera/CaptureUI;

    invoke-static {v2}, Lcom/android/camera/CaptureUI;->access$300(Lcom/android/camera/CaptureUI;)Lcom/android/camera/CameraActivity;

    move-result-object v2

    iget-boolean v3, p0, Lcom/android/camera/CaptureUI$57;->val$hide:Z

    xor-int/lit8 v3, v3, 0x1

    invoke-virtual {v2, v3}, Lcom/android/camera/CameraActivity;->setModeSwipeNavVisible(Z)V

    .line 3310
    :cond_8
    iget-object v2, p0, Lcom/android/camera/CaptureUI$57;->this$0:Lcom/android/camera/CaptureUI;

    invoke-static {v2}, Lcom/android/camera/CaptureUI;->access$300(Lcom/android/camera/CaptureUI;)Lcom/android/camera/CameraActivity;

    move-result-object v2

    invoke-virtual {v2}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result v2

    const/16 v3, 0xe

    if-ne v2, v3, :cond_9

    .line 3311
    iget-object v2, p0, Lcom/android/camera/CaptureUI$57;->this$0:Lcom/android/camera/CaptureUI;

    invoke-static {v2}, Lcom/android/camera/CaptureUI;->access$300(Lcom/android/camera/CaptureUI;)Lcom/android/camera/CameraActivity;

    move-result-object v2

    iget-boolean v7, p0, Lcom/android/camera/CaptureUI$57;->val$hide:Z

    xor-int/lit8 v7, v7, 0x1

    invoke-virtual {v2, v7}, Lcom/android/camera/CameraActivity;->setModeSwipeNavVisible(Z)V

    .line 3313
    :cond_9
    iget-object v2, p0, Lcom/android/camera/CaptureUI$57;->this$0:Lcom/android/camera/CaptureUI;

    invoke-static {v2}, Lcom/android/camera/CaptureUI;->access$300(Lcom/android/camera/CaptureUI;)Lcom/android/camera/CameraActivity;

    move-result-object v2

    invoke-virtual {v2}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result v2

    if-ne v2, v6, :cond_a

    .line 3314
    iget-object v2, p0, Lcom/android/camera/CaptureUI$57;->this$0:Lcom/android/camera/CaptureUI;

    invoke-static {v2}, Lcom/android/camera/CaptureUI;->access$3100(Lcom/android/camera/CaptureUI;)Ljava/util/List;

    move-result-object v2

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-interface {v2, v6}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_a

    .line 3315
    iget-object v2, p0, Lcom/android/camera/CaptureUI$57;->this$0:Lcom/android/camera/CaptureUI;

    invoke-static {v2}, Lcom/android/camera/CaptureUI;->access$300(Lcom/android/camera/CaptureUI;)Lcom/android/camera/CameraActivity;

    move-result-object v2

    iget-boolean v6, p0, Lcom/android/camera/CaptureUI$57;->val$hide:Z

    xor-int/lit8 v6, v6, 0x1

    invoke-virtual {v2, v6}, Lcom/android/camera/CameraActivity;->setModeSwipeNavVisible(Z)V

    .line 3318
    :cond_a
    iget-object v2, p0, Lcom/android/camera/CaptureUI$57;->this$0:Lcom/android/camera/CaptureUI;

    invoke-static {v2}, Lcom/android/camera/CaptureUI;->access$300(Lcom/android/camera/CaptureUI;)Lcom/android/camera/CameraActivity;

    move-result-object v2

    invoke-virtual {v2}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result v2

    if-ne v2, v1, :cond_b

    .line 3319
    iget-object v2, p0, Lcom/android/camera/CaptureUI$57;->this$0:Lcom/android/camera/CaptureUI;

    invoke-static {v2}, Lcom/android/camera/CaptureUI;->access$3100(Lcom/android/camera/CaptureUI;)Ljava/util/List;

    move-result-object v2

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-interface {v2, v6}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_b

    .line 3320
    iget-object v2, p0, Lcom/android/camera/CaptureUI$57;->this$0:Lcom/android/camera/CaptureUI;

    invoke-static {v2}, Lcom/android/camera/CaptureUI;->access$300(Lcom/android/camera/CaptureUI;)Lcom/android/camera/CameraActivity;

    move-result-object v2

    iget-boolean v6, p0, Lcom/android/camera/CaptureUI$57;->val$hide:Z

    xor-int/lit8 v6, v6, 0x1

    invoke-virtual {v2, v6}, Lcom/android/camera/CameraActivity;->setModeSwipeNavVisible(Z)V

    .line 3323
    :cond_b
    iget-object v2, p0, Lcom/android/camera/CaptureUI$57;->this$0:Lcom/android/camera/CaptureUI;

    invoke-static {v2}, Lcom/android/camera/CaptureUI;->access$300(Lcom/android/camera/CaptureUI;)Lcom/android/camera/CameraActivity;

    move-result-object v2

    invoke-virtual {v2}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result v2

    if-ne v2, v5, :cond_c

    .line 3324
    iget-object v2, p0, Lcom/android/camera/CaptureUI$57;->this$0:Lcom/android/camera/CaptureUI;

    invoke-static {v2}, Lcom/android/camera/CaptureUI;->access$3100(Lcom/android/camera/CaptureUI;)Ljava/util/List;

    move-result-object v2

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {v2, v5}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_c

    .line 3325
    iget-object v2, p0, Lcom/android/camera/CaptureUI$57;->this$0:Lcom/android/camera/CaptureUI;

    invoke-static {v2}, Lcom/android/camera/CaptureUI;->access$300(Lcom/android/camera/CaptureUI;)Lcom/android/camera/CameraActivity;

    move-result-object v2

    iget-boolean v5, p0, Lcom/android/camera/CaptureUI$57;->val$hide:Z

    xor-int/lit8 v5, v5, 0x1

    invoke-virtual {v2, v5}, Lcom/android/camera/CameraActivity;->setModeSwipeNavVisible(Z)V

    .line 3328
    :cond_c
    iget-object v2, p0, Lcom/android/camera/CaptureUI$57;->this$0:Lcom/android/camera/CaptureUI;

    invoke-static {v2}, Lcom/android/camera/CaptureUI;->access$300(Lcom/android/camera/CaptureUI;)Lcom/android/camera/CameraActivity;

    move-result-object v2

    invoke-virtual {v2}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result v2

    if-ne v2, v4, :cond_d

    .line 3329
    iget-object v2, p0, Lcom/android/camera/CaptureUI$57;->this$0:Lcom/android/camera/CaptureUI;

    invoke-static {v2}, Lcom/android/camera/CaptureUI;->access$3100(Lcom/android/camera/CaptureUI;)Ljava/util/List;

    move-result-object v2

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {v2, v5}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_d

    .line 3330
    iget-object v2, p0, Lcom/android/camera/CaptureUI$57;->this$0:Lcom/android/camera/CaptureUI;

    invoke-static {v2}, Lcom/android/camera/CaptureUI;->access$300(Lcom/android/camera/CaptureUI;)Lcom/android/camera/CameraActivity;

    move-result-object v2

    iget-boolean v5, p0, Lcom/android/camera/CaptureUI$57;->val$hide:Z

    xor-int/lit8 v5, v5, 0x1

    invoke-virtual {v2, v5}, Lcom/android/camera/CameraActivity;->setModeSwipeNavVisible(Z)V

    .line 3333
    :cond_d
    iget-object v2, p0, Lcom/android/camera/CaptureUI$57;->this$0:Lcom/android/camera/CaptureUI;

    invoke-static {v2}, Lcom/android/camera/CaptureUI;->access$300(Lcom/android/camera/CaptureUI;)Lcom/android/camera/CameraActivity;

    move-result-object v2

    invoke-virtual {v2}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result v2

    if-eq v2, v3, :cond_e

    iget-object v2, p0, Lcom/android/camera/CaptureUI$57;->this$0:Lcom/android/camera/CaptureUI;

    .line 3334
    invoke-static {v2}, Lcom/android/camera/CaptureUI;->access$300(Lcom/android/camera/CaptureUI;)Lcom/android/camera/CameraActivity;

    move-result-object v2

    invoke-virtual {v2}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result v2

    if-ne v2, v4, :cond_10

    .line 3335
    :cond_e
    iget-object v2, p0, Lcom/android/camera/CaptureUI$57;->this$0:Lcom/android/camera/CaptureUI;

    invoke-static {v2}, Lcom/android/camera/CaptureUI;->access$300(Lcom/android/camera/CaptureUI;)Lcom/android/camera/CameraActivity;

    move-result-object v2

    invoke-virtual {v2}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxy()Lcom/android/camera/IModuleProxy;

    move-result-object v2

    check-cast v2, Lcom/android/camera/PhotoModuleProxy;

    invoke-virtual {v2}, Lcom/android/camera/PhotoModuleProxy;->getCloseButtonView()Landroid/widget/TextView;

    move-result-object v2

    if-eqz v2, :cond_f

    .line 3336
    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setVisibility(I)V

    .line 3337
    :cond_f
    iget-object p0, p0, Lcom/android/camera/CaptureUI$57;->this$0:Lcom/android/camera/CaptureUI;

    invoke-static {p0}, Lcom/android/camera/CaptureUI;->access$1300(Lcom/android/camera/CaptureUI;)Lcom/android/camera/ui/RotateImageView;

    move-result-object p0

    invoke-virtual {p0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    :cond_10
    return-void
.end method
