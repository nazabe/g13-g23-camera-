.class Lcom/android/camera/CaptureModule$MainHandler;
.super Landroid/os/Handler;
.source "CaptureModule.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/camera/CaptureModule;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "MainHandler"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/camera/CaptureModule;


# direct methods
.method public constructor <init>(Lcom/android/camera/CaptureModule;)V
    .locals 0

    .line 11675
    iput-object p1, p0, Lcom/android/camera/CaptureModule$MainHandler;->this$0:Lcom/android/camera/CaptureModule;

    .line 11676
    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object p1

    invoke-direct {p0, p1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .locals 11

    .line 11680
    iget p1, p1, Landroid/os/Message;->what:I

    const/4 v0, 0x1

    packed-switch p1, :pswitch_data_0

    goto/16 :goto_0

    .line 11708
    :pswitch_0
    iget-object p1, p0, Lcom/android/camera/CaptureModule$MainHandler;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {p1}, Lcom/android/camera/CaptureModule;->access$15200(Lcom/android/camera/CaptureModule;)Lcom/android/camera/motosetting/AniDialog/AniDialog;

    move-result-object p1

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/android/camera/CaptureModule$MainHandler;->this$0:Lcom/android/camera/CaptureModule;

    .line 11709
    invoke-static {p1}, Lcom/android/camera/CaptureModule;->access$15200(Lcom/android/camera/CaptureModule;)Lcom/android/camera/motosetting/AniDialog/AniDialog;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/camera/motosetting/AniDialog/AniDialog;->isStepDialogShowing()Z

    move-result p1

    if-eqz p1, :cond_0

    return-void

    .line 11710
    :cond_0
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object p1

    if-eqz p1, :cond_5

    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object p1

    const-string v1, "pref_camera2_playtutorial_key"

    invoke-virtual {p1, v1}, Lcom/android/camera/SettingsManager;->getValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string v1, "on"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_5

    .line 11711
    iget-object p1, p0, Lcom/android/camera/CaptureModule$MainHandler;->this$0:Lcom/android/camera/CaptureModule;

    new-instance v10, Lcom/android/camera/motosetting/AniDialog/AniDialog;

    iget-object v1, p0, Lcom/android/camera/CaptureModule$MainHandler;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {v1}, Lcom/android/camera/CaptureModule;->access$000(Lcom/android/camera/CaptureModule;)Lcom/android/camera/CameraActivity;

    move-result-object v2

    const v3, 0x7f130120

    const v4, 0x7f08055c

    const-string v5, ""

    iget-object v1, p0, Lcom/android/camera/CaptureModule$MainHandler;->this$0:Lcom/android/camera/CaptureModule;

    .line 11712
    invoke-static {v1}, Lcom/android/camera/CaptureModule;->access$000(Lcom/android/camera/CaptureModule;)Lcom/android/camera/CameraActivity;

    move-result-object v1

    invoke-virtual {v1}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v6, 0x7f120973

    invoke-virtual {v1, v6}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v6

    iget-object v1, p0, Lcom/android/camera/CaptureModule$MainHandler;->this$0:Lcom/android/camera/CaptureModule;

    .line 11713
    invoke-static {v1}, Lcom/android/camera/CaptureModule;->access$000(Lcom/android/camera/CaptureModule;)Lcom/android/camera/CameraActivity;

    move-result-object v1

    invoke-virtual {v1}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v7, 0x7f120974

    invoke-virtual {v1, v7}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v7

    iget-object v1, p0, Lcom/android/camera/CaptureModule$MainHandler;->this$0:Lcom/android/camera/CaptureModule;

    .line 11714
    invoke-static {v1}, Lcom/android/camera/CaptureModule;->access$000(Lcom/android/camera/CaptureModule;)Lcom/android/camera/CameraActivity;

    move-result-object v1

    invoke-virtual {v1}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v8, 0x7f120972

    invoke-virtual {v1, v8}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v8

    iget-object v1, p0, Lcom/android/camera/CaptureModule$MainHandler;->this$0:Lcom/android/camera/CaptureModule;

    .line 11715
    invoke-static {v1}, Lcom/android/camera/CaptureModule;->access$000(Lcom/android/camera/CaptureModule;)Lcom/android/camera/CameraActivity;

    move-result-object v1

    invoke-virtual {v1}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v9, 0x7f12096d

    invoke-virtual {v1, v9}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v9

    move-object v1, v10

    invoke-direct/range {v1 .. v9}, Lcom/android/camera/motosetting/AniDialog/AniDialog;-><init>(Landroid/content/Context;IILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 11711
    invoke-static {p1, v10}, Lcom/android/camera/CaptureModule;->access$15202(Lcom/android/camera/CaptureModule;Lcom/android/camera/motosetting/AniDialog/AniDialog;)Lcom/android/camera/motosetting/AniDialog/AniDialog;

    .line 11716
    iget-object p1, p0, Lcom/android/camera/CaptureModule$MainHandler;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {p1}, Lcom/android/camera/CaptureModule;->access$000(Lcom/android/camera/CaptureModule;)Lcom/android/camera/CameraActivity;

    move-result-object p1

    if-eqz p1, :cond_4

    .line 11718
    iget-object p1, p0, Lcom/android/camera/CaptureModule$MainHandler;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {p1}, Lcom/android/camera/CaptureModule;->access$000(Lcom/android/camera/CaptureModule;)Lcom/android/camera/CameraActivity;

    move-result-object p1

    const v1, 0x7f09016a

    invoke-virtual {p1, v1}, Landroidx/appcompat/app/AppCompatActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    const/4 v1, 0x4

    if-eqz p1, :cond_1

    .line 11720
    invoke-virtual {p1, v1}, Landroid/view/View;->setVisibility(I)V

    .line 11723
    :cond_1
    iget-object p1, p0, Lcom/android/camera/CaptureModule$MainHandler;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {p1}, Lcom/android/camera/CaptureModule;->access$000(Lcom/android/camera/CaptureModule;)Lcom/android/camera/CameraActivity;

    move-result-object p1

    const v2, 0x7f090144

    invoke-virtual {p1, v2}, Landroidx/appcompat/app/AppCompatActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    if-eqz p1, :cond_2

    .line 11725
    invoke-virtual {p1, v1}, Landroid/view/View;->setVisibility(I)V

    .line 11728
    :cond_2
    iget-object p1, p0, Lcom/android/camera/CaptureModule$MainHandler;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {p1}, Lcom/android/camera/CaptureModule;->access$000(Lcom/android/camera/CaptureModule;)Lcom/android/camera/CameraActivity;

    move-result-object p1

    const v2, 0x7f0903d3

    invoke-virtual {p1, v2}, Landroidx/appcompat/app/AppCompatActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    if-eqz p1, :cond_3

    .line 11730
    invoke-virtual {p1, v1}, Landroid/view/View;->setVisibility(I)V

    .line 11733
    :cond_3
    iget-object p1, p0, Lcom/android/camera/CaptureModule$MainHandler;->this$0:Lcom/android/camera/CaptureModule;

    invoke-virtual {p1, v0}, Lcom/android/camera/CaptureModule;->setIsOpenDialog(Z)V

    .line 11735
    :cond_4
    iget-object p0, p0, Lcom/android/camera/CaptureModule$MainHandler;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {p0}, Lcom/android/camera/CaptureModule;->access$15200(Lcom/android/camera/CaptureModule;)Lcom/android/camera/motosetting/AniDialog/AniDialog;

    move-result-object p0

    invoke-virtual {p0}, Landroid/app/Dialog;->show()V

    goto :goto_0

    .line 11701
    :pswitch_1
    iget-object p1, p0, Lcom/android/camera/CaptureModule$MainHandler;->this$0:Lcom/android/camera/CaptureModule;

    const/4 v1, 0x0

    invoke-virtual {p1, v1}, Lcom/android/camera/CaptureModule;->restartSession(Z)V

    .line 11702
    iget-object p1, p0, Lcom/android/camera/CaptureModule$MainHandler;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {p1}, Lcom/android/camera/CaptureModule;->access$8500(Lcom/android/camera/CaptureModule;)V

    .line 11703
    iget-object p0, p0, Lcom/android/camera/CaptureModule$MainHandler;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {p0}, Lcom/android/camera/CaptureModule;->access$000(Lcom/android/camera/CaptureModule;)Lcom/android/camera/CameraActivity;

    move-result-object p0

    invoke-virtual {p0, v0}, Lcom/android/camera/CameraActivity;->enableSwipe(Z)V

    const-string p0, "CAM_CaptureModule"

    const-string p1, "can not recevie jpeg restartSession"

    .line 11704
    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    .line 11692
    :pswitch_2
    :try_start_0
    iget-object p1, p0, Lcom/android/camera/CaptureModule$MainHandler;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {p1}, Lcom/android/camera/CaptureModule;->access$000(Lcom/android/camera/CaptureModule;)Lcom/android/camera/CameraActivity;

    move-result-object p1

    iget-object v1, p0, Lcom/android/camera/CaptureModule$MainHandler;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {v1}, Lcom/android/camera/CaptureModule;->access$1100(Lcom/android/camera/CaptureModule;)Landroid/net/Uri;

    move-result-object v1

    invoke-virtual {p1, v1}, Lcom/android/camera/CameraActivity;->notifyNewMedia(Landroid/net/Uri;)V

    .line 11693
    iget-object p1, p0, Lcom/android/camera/CaptureModule$MainHandler;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {p1}, Lcom/android/camera/CaptureModule;->access$000(Lcom/android/camera/CaptureModule;)Lcom/android/camera/CameraActivity;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxy()Lcom/android/camera/IModuleProxy;

    move-result-object p1

    iget-object v1, p0, Lcom/android/camera/CaptureModule$MainHandler;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {v1}, Lcom/android/camera/CaptureModule;->access$1100(Lcom/android/camera/CaptureModule;)Landroid/net/Uri;

    move-result-object v1

    invoke-interface {p1, v1}, Lcom/android/camera/IModuleProxy;->onMediaSaved(Landroid/net/Uri;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 11697
    :catch_0
    iget-object p0, p0, Lcom/android/camera/CaptureModule$MainHandler;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {p0}, Lcom/android/camera/CaptureModule;->access$1600(Lcom/android/camera/CaptureModule;)Lcom/android/camera/CaptureUI;

    move-result-object p0

    invoke-virtual {p0, v0}, Lcom/android/camera/CaptureUI;->setUriUpdateStatus(Z)V

    goto :goto_0

    .line 11687
    :pswitch_3
    iget-object p0, p0, Lcom/android/camera/CaptureModule$MainHandler;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {p0}, Lcom/android/camera/CaptureModule;->access$12700(Lcom/android/camera/CaptureModule;)V

    goto :goto_0

    .line 11682
    :pswitch_4
    iget-object p0, p0, Lcom/android/camera/CaptureModule$MainHandler;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {p0}, Lcom/android/camera/CaptureModule;->access$000(Lcom/android/camera/CaptureModule;)Lcom/android/camera/CameraActivity;

    move-result-object p0

    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object p0

    const/16 p1, 0x80

    invoke-virtual {p0, p1}, Landroid/view/Window;->clearFlags(I)V

    :cond_5
    :goto_0
    return-void

    :pswitch_data_0
    .packed-switch 0x4
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
