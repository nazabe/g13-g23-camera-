.class Lcom/android/camera/AnimationManager$RecyclerviewAdapter$1;
.super Ljava/lang/Object;
.source "AnimationManager.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/AnimationManager$RecyclerviewAdapter;->onBindViewHolder(Lcom/android/camera/AnimationManager$RecyclerviewAdapter$ViewHolder;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/android/camera/AnimationManager$RecyclerviewAdapter;


# direct methods
.method constructor <init>(Lcom/android/camera/AnimationManager$RecyclerviewAdapter;)V
    .locals 0

    .line 2038
    iput-object p1, p0, Lcom/android/camera/AnimationManager$RecyclerviewAdapter$1;->this$1:Lcom/android/camera/AnimationManager$RecyclerviewAdapter;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 6

    const-string v0, "click changeModule"

    const-string v1, "CAM_AnimationManager"

    .line 2041
    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2042
    invoke-virtual {p1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    const/4 v2, -0x1

    if-ne v0, v2, :cond_0

    const-string p0, "modetab click : position = -1"

    .line 2043
    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 2046
    :cond_0
    iget-object v0, p0, Lcom/android/camera/AnimationManager$RecyclerviewAdapter$1;->this$1:Lcom/android/camera/AnimationManager$RecyclerviewAdapter;

    iget-object v0, v0, Lcom/android/camera/AnimationManager$RecyclerviewAdapter;->this$0:Lcom/android/camera/AnimationManager;

    invoke-static {v0}, Lcom/android/camera/AnimationManager;->access$400(Lcom/android/camera/AnimationManager;)Lcom/android/camera/CameraActivity;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->isSwipeEnable()Z

    move-result v0

    if-eqz v0, :cond_9

    iget-object v0, p0, Lcom/android/camera/AnimationManager$RecyclerviewAdapter$1;->this$1:Lcom/android/camera/AnimationManager$RecyclerviewAdapter;

    iget-object v0, v0, Lcom/android/camera/AnimationManager$RecyclerviewAdapter;->this$0:Lcom/android/camera/AnimationManager;

    invoke-static {v0}, Lcom/android/camera/AnimationManager;->access$400(Lcom/android/camera/AnimationManager;)Lcom/android/camera/CameraActivity;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCurrentModule()Lcom/android/camera/CaptureModule;

    move-result-object v0

    iget-boolean v0, v0, Lcom/android/camera/CaptureModule;->mTakingPicture:Z

    if-nez v0, :cond_9

    iget-object v0, p0, Lcom/android/camera/AnimationManager$RecyclerviewAdapter$1;->this$1:Lcom/android/camera/AnimationManager$RecyclerviewAdapter;

    iget-object v0, v0, Lcom/android/camera/AnimationManager$RecyclerviewAdapter;->this$0:Lcom/android/camera/AnimationManager;

    .line 2047
    invoke-virtual {v0}, Lcom/android/camera/AnimationManager;->isPreviewBlurShown()Z

    move-result v0

    if-nez v0, :cond_9

    iget-object v0, p0, Lcom/android/camera/AnimationManager$RecyclerviewAdapter$1;->this$1:Lcom/android/camera/AnimationManager$RecyclerviewAdapter;

    iget-object v0, v0, Lcom/android/camera/AnimationManager$RecyclerviewAdapter;->this$0:Lcom/android/camera/AnimationManager;

    invoke-static {v0}, Lcom/android/camera/AnimationManager;->access$400(Lcom/android/camera/AnimationManager;)Lcom/android/camera/CameraActivity;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCurrentModule()Lcom/android/camera/CaptureModule;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/CaptureModule;->isRecordingVideo()Z

    move-result v0

    if-eqz v0, :cond_1

    goto/16 :goto_2

    .line 2048
    :cond_1
    iget-object v0, p0, Lcom/android/camera/AnimationManager$RecyclerviewAdapter$1;->this$1:Lcom/android/camera/AnimationManager$RecyclerviewAdapter;

    iget-object v0, v0, Lcom/android/camera/AnimationManager$RecyclerviewAdapter;->this$0:Lcom/android/camera/AnimationManager;

    invoke-virtual {v0}, Lcom/android/camera/AnimationManager;->getSmallTabMode()Ljava/lang/Boolean;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    const/16 v1, 0x33

    if-eqz v0, :cond_4

    .line 2049
    invoke-virtual {p1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    .line 2050
    iget-object v0, p0, Lcom/android/camera/AnimationManager$RecyclerviewAdapter$1;->this$1:Lcom/android/camera/AnimationManager$RecyclerviewAdapter;

    iget-object v0, v0, Lcom/android/camera/AnimationManager$RecyclerviewAdapter;->this$0:Lcom/android/camera/AnimationManager;

    invoke-static {v0}, Lcom/android/camera/AnimationManager;->access$1200(Lcom/android/camera/AnimationManager;)I

    move-result v0

    if-ne p1, v0, :cond_2

    return-void

    .line 2051
    :cond_2
    iget-object v0, p0, Lcom/android/camera/AnimationManager$RecyclerviewAdapter$1;->this$1:Lcom/android/camera/AnimationManager$RecyclerviewAdapter;

    iget-object v0, v0, Lcom/android/camera/AnimationManager$RecyclerviewAdapter;->this$0:Lcom/android/camera/AnimationManager;

    sget-object v2, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-virtual {v0, v2}, Lcom/android/camera/AnimationManager;->setSmallTabMode(Ljava/lang/Boolean;)V

    .line 2052
    iget-object v0, p0, Lcom/android/camera/AnimationManager$RecyclerviewAdapter$1;->this$1:Lcom/android/camera/AnimationManager$RecyclerviewAdapter;

    iget-object v0, v0, Lcom/android/camera/AnimationManager$RecyclerviewAdapter;->this$0:Lcom/android/camera/AnimationManager;

    invoke-virtual {v0}, Lcom/android/camera/AnimationManager;->reCreateModeTab()V

    .line 2053
    iget-object v0, p0, Lcom/android/camera/AnimationManager$RecyclerviewAdapter$1;->this$1:Lcom/android/camera/AnimationManager$RecyclerviewAdapter;

    iget-object v0, v0, Lcom/android/camera/AnimationManager$RecyclerviewAdapter;->this$0:Lcom/android/camera/AnimationManager;

    invoke-virtual {v0, v2}, Lcom/android/camera/AnimationManager;->setFirstLocated(Ljava/lang/Boolean;)V

    .line 2054
    iget-object v0, p0, Lcom/android/camera/AnimationManager$RecyclerviewAdapter$1;->this$1:Lcom/android/camera/AnimationManager$RecyclerviewAdapter;

    iget-object v0, v0, Lcom/android/camera/AnimationManager$RecyclerviewAdapter;->this$0:Lcom/android/camera/AnimationManager;

    invoke-virtual {v0}, Lcom/android/camera/AnimationManager;->onLayout()V

    if-ne p1, v1, :cond_3

    .line 2056
    iget-object p0, p0, Lcom/android/camera/AnimationManager$RecyclerviewAdapter$1;->this$1:Lcom/android/camera/AnimationManager$RecyclerviewAdapter;

    iget-object p0, p0, Lcom/android/camera/AnimationManager$RecyclerviewAdapter;->this$0:Lcom/android/camera/AnimationManager;

    invoke-static {p0}, Lcom/android/camera/AnimationManager;->access$400(Lcom/android/camera/AnimationManager;)Lcom/android/camera/CameraActivity;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->showMoreTabDragView()V

    goto :goto_0

    .line 2058
    :cond_3
    iget-object p0, p0, Lcom/android/camera/AnimationManager$RecyclerviewAdapter$1;->this$1:Lcom/android/camera/AnimationManager$RecyclerviewAdapter;

    iget-object p0, p0, Lcom/android/camera/AnimationManager$RecyclerviewAdapter;->this$0:Lcom/android/camera/AnimationManager;

    invoke-virtual {p0, p1}, Lcom/android/camera/AnimationManager;->moveToPositon(I)V

    :goto_0
    return-void

    .line 2062
    :cond_4
    iget-object v0, p0, Lcom/android/camera/AnimationManager$RecyclerviewAdapter$1;->this$1:Lcom/android/camera/AnimationManager$RecyclerviewAdapter;

    iget-object v0, v0, Lcom/android/camera/AnimationManager$RecyclerviewAdapter;->this$0:Lcom/android/camera/AnimationManager;

    invoke-static {v0, p1}, Lcom/android/camera/AnimationManager;->access$1500(Lcom/android/camera/AnimationManager;Landroid/view/View;)I

    move-result v0

    .line 2063
    iget-object v3, p0, Lcom/android/camera/AnimationManager$RecyclerviewAdapter$1;->this$1:Lcom/android/camera/AnimationManager$RecyclerviewAdapter;

    iget-object v3, v3, Lcom/android/camera/AnimationManager$RecyclerviewAdapter;->this$0:Lcom/android/camera/AnimationManager;

    invoke-static {v3}, Lcom/android/camera/AnimationManager;->access$1200(Lcom/android/camera/AnimationManager;)I

    move-result v3

    invoke-virtual {p1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Integer;

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    const/4 v5, 0x1

    if-ne v3, v4, :cond_5

    if-gt v0, v5, :cond_5

    if-lt v0, v2, :cond_5

    return-void

    .line 2066
    :cond_5
    iget-object v3, p0, Lcom/android/camera/AnimationManager$RecyclerviewAdapter$1;->this$1:Lcom/android/camera/AnimationManager$RecyclerviewAdapter;

    iget-object v3, v3, Lcom/android/camera/AnimationManager$RecyclerviewAdapter;->this$0:Lcom/android/camera/AnimationManager;

    invoke-static {v3}, Lcom/android/camera/AnimationManager;->access$400(Lcom/android/camera/AnimationManager;)Lcom/android/camera/CameraActivity;

    move-result-object v3

    iput-boolean v5, v3, Lcom/android/camera/CameraActivity;->mSwitchingMode:Z

    .line 2067
    iget-object v3, p0, Lcom/android/camera/AnimationManager$RecyclerviewAdapter$1;->this$1:Lcom/android/camera/AnimationManager$RecyclerviewAdapter;

    iget-object v3, v3, Lcom/android/camera/AnimationManager$RecyclerviewAdapter;->this$0:Lcom/android/camera/AnimationManager;

    invoke-static {v3}, Lcom/android/camera/AnimationManager;->access$400(Lcom/android/camera/AnimationManager;)Lcom/android/camera/CameraActivity;

    move-result-object v3

    new-instance v4, Lcom/android/camera/AnimationManager$RecyclerviewAdapter$1$1;

    invoke-direct {v4, p0, p1, v0}, Lcom/android/camera/AnimationManager$RecyclerviewAdapter$1$1;-><init>(Lcom/android/camera/AnimationManager$RecyclerviewAdapter$1;Landroid/view/View;I)V

    invoke-virtual {v3, v4}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 2076
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v0

    iget-object v3, p0, Lcom/android/camera/AnimationManager$RecyclerviewAdapter$1;->this$1:Lcom/android/camera/AnimationManager$RecyclerviewAdapter;

    iget-object v3, v3, Lcom/android/camera/AnimationManager$RecyclerviewAdapter;->this$0:Lcom/android/camera/AnimationManager;

    .line 2077
    invoke-static {v3}, Lcom/android/camera/AnimationManager;->access$400(Lcom/android/camera/AnimationManager;)Lcom/android/camera/CameraActivity;

    move-result-object v3

    invoke-virtual {v3}, Lcom/android/camera/CameraActivity;->getCurrentModule()Lcom/android/camera/CaptureModule;

    move-result-object v3

    invoke-virtual {v3}, Lcom/android/camera/CaptureModule;->getCameraId()I

    move-result v3

    const-string v4, "pref_camera2_filter_mode_key"

    .line 2076
    invoke-virtual {v0, v4, v3}, Lcom/android/camera/SettingsManager;->getValue(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_6

    .line 2078
    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    goto :goto_1

    :cond_6
    move v0, v2

    :goto_1
    if-eq v0, v2, :cond_7

    .line 2079
    invoke-virtual {p1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    if-nez v3, :cond_7

    .line 2080
    iget-object p0, p0, Lcom/android/camera/AnimationManager$RecyclerviewAdapter$1;->this$1:Lcom/android/camera/AnimationManager$RecyclerviewAdapter;

    iget-object p0, p0, Lcom/android/camera/AnimationManager$RecyclerviewAdapter;->this$0:Lcom/android/camera/AnimationManager;

    invoke-static {p0}, Lcom/android/camera/AnimationManager;->access$400(Lcom/android/camera/AnimationManager;)Lcom/android/camera/CameraActivity;

    move-result-object p0

    const/4 p1, 0x2

    invoke-virtual {p0, p1}, Lcom/android/camera/CameraActivity;->onModuleSelected(I)V

    goto :goto_2

    :cond_7
    if-eq v0, v2, :cond_8

    .line 2081
    invoke-virtual {p1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    if-ne v0, v1, :cond_8

    .line 2083
    iget-object p0, p0, Lcom/android/camera/AnimationManager$RecyclerviewAdapter$1;->this$1:Lcom/android/camera/AnimationManager$RecyclerviewAdapter;

    iget-object p0, p0, Lcom/android/camera/AnimationManager$RecyclerviewAdapter;->this$0:Lcom/android/camera/AnimationManager;

    invoke-static {p0}, Lcom/android/camera/AnimationManager;->access$400(Lcom/android/camera/AnimationManager;)Lcom/android/camera/CameraActivity;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->showMoreTabDragView()V

    goto :goto_2

    .line 2085
    :cond_8
    iget-object p0, p0, Lcom/android/camera/AnimationManager$RecyclerviewAdapter$1;->this$1:Lcom/android/camera/AnimationManager$RecyclerviewAdapter;

    iget-object p0, p0, Lcom/android/camera/AnimationManager$RecyclerviewAdapter;->this$0:Lcom/android/camera/AnimationManager;

    invoke-static {p0}, Lcom/android/camera/AnimationManager;->access$400(Lcom/android/camera/AnimationManager;)Lcom/android/camera/CameraActivity;

    move-result-object p0

    invoke-virtual {p1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/android/camera/CameraActivity;->onModuleSelected(I)V

    :cond_9
    :goto_2
    return-void
.end method
