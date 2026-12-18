.class Lcom/android/camera/WideAnglePanoramaModuleProxy$MainHandler;
.super Landroid/os/Handler;
.source "WideAnglePanoramaModuleProxy.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/camera/WideAnglePanoramaModuleProxy;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "MainHandler"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/camera/WideAnglePanoramaModuleProxy;


# direct methods
.method public constructor <init>(Lcom/android/camera/WideAnglePanoramaModuleProxy;)V
    .locals 0

    .line 319
    iput-object p1, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy$MainHandler;->this$0:Lcom/android/camera/WideAnglePanoramaModuleProxy;

    .line 320
    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object p1

    invoke-direct {p0, p1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .locals 5

    .line 324
    iget v0, p1, Landroid/os/Message;->what:I

    const/4 v1, 0x7

    const/4 v2, 0x0

    if-eq v0, v1, :cond_0

    const/4 v1, 0x2

    const/4 v3, 0x3

    packed-switch v0, :pswitch_data_0

    const/4 v4, 0x1

    packed-switch v0, :pswitch_data_1

    packed-switch v0, :pswitch_data_2

    goto/16 :goto_0

    .line 401
    :pswitch_0
    iget-object p1, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy$MainHandler;->this$0:Lcom/android/camera/WideAnglePanoramaModuleProxy;

    invoke-static {p1}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->access$400(Lcom/android/camera/WideAnglePanoramaModuleProxy;)Lcom/android/camera/WideAnglePanoramaUI;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 402
    iget-object p0, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy$MainHandler;->this$0:Lcom/android/camera/WideAnglePanoramaModuleProxy;

    invoke-static {p0}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->access$400(Lcom/android/camera/WideAnglePanoramaModuleProxy;)Lcom/android/camera/WideAnglePanoramaUI;

    move-result-object p0

    invoke-virtual {p0, v4, v2}, Lcom/android/camera/WideAnglePanoramaUI;->setGuideViewVisiable(IZ)V

    goto/16 :goto_0

    .line 397
    :pswitch_1
    iget-object p1, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy$MainHandler;->this$0:Lcom/android/camera/WideAnglePanoramaModuleProxy;

    invoke-static {p1}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->access$400(Lcom/android/camera/WideAnglePanoramaModuleProxy;)Lcom/android/camera/WideAnglePanoramaUI;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 398
    iget-object p0, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy$MainHandler;->this$0:Lcom/android/camera/WideAnglePanoramaModuleProxy;

    invoke-static {p0}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->access$400(Lcom/android/camera/WideAnglePanoramaModuleProxy;)Lcom/android/camera/WideAnglePanoramaUI;

    move-result-object p0

    invoke-virtual {p0, v2, v2}, Lcom/android/camera/WideAnglePanoramaUI;->setGuideViewVisiable(IZ)V

    goto/16 :goto_0

    .line 377
    :pswitch_2
    iget-object p1, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy$MainHandler;->this$0:Lcom/android/camera/WideAnglePanoramaModuleProxy;

    invoke-static {p1}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->access$400(Lcom/android/camera/WideAnglePanoramaModuleProxy;)Lcom/android/camera/WideAnglePanoramaUI;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 378
    iget-object p0, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy$MainHandler;->this$0:Lcom/android/camera/WideAnglePanoramaModuleProxy;

    invoke-static {p0}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->access$400(Lcom/android/camera/WideAnglePanoramaModuleProxy;)Lcom/android/camera/WideAnglePanoramaUI;

    move-result-object p0

    invoke-virtual {p0, v4, v4}, Lcom/android/camera/WideAnglePanoramaUI;->setGuideViewVisiable(IZ)V

    goto/16 :goto_0

    .line 373
    :pswitch_3
    iget-object p1, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy$MainHandler;->this$0:Lcom/android/camera/WideAnglePanoramaModuleProxy;

    invoke-static {p1}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->access$400(Lcom/android/camera/WideAnglePanoramaModuleProxy;)Lcom/android/camera/WideAnglePanoramaUI;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 374
    iget-object p0, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy$MainHandler;->this$0:Lcom/android/camera/WideAnglePanoramaModuleProxy;

    invoke-static {p0}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->access$400(Lcom/android/camera/WideAnglePanoramaModuleProxy;)Lcom/android/camera/WideAnglePanoramaUI;

    move-result-object p0

    invoke-virtual {p0, v2, v4}, Lcom/android/camera/WideAnglePanoramaUI;->setGuideViewVisiable(IZ)V

    goto/16 :goto_0

    .line 393
    :pswitch_4
    iget-object p1, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy$MainHandler;->this$0:Lcom/android/camera/WideAnglePanoramaModuleProxy;

    invoke-static {p1}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->access$400(Lcom/android/camera/WideAnglePanoramaModuleProxy;)Lcom/android/camera/WideAnglePanoramaUI;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 394
    iget-object p0, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy$MainHandler;->this$0:Lcom/android/camera/WideAnglePanoramaModuleProxy;

    invoke-static {p0}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->access$400(Lcom/android/camera/WideAnglePanoramaModuleProxy;)Lcom/android/camera/WideAnglePanoramaUI;

    move-result-object p0

    invoke-virtual {p0, v3, v2}, Lcom/android/camera/WideAnglePanoramaUI;->setGuideViewVisiable(IZ)V

    goto/16 :goto_0

    .line 389
    :pswitch_5
    iget-object p1, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy$MainHandler;->this$0:Lcom/android/camera/WideAnglePanoramaModuleProxy;

    invoke-static {p1}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->access$400(Lcom/android/camera/WideAnglePanoramaModuleProxy;)Lcom/android/camera/WideAnglePanoramaUI;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 390
    iget-object p0, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy$MainHandler;->this$0:Lcom/android/camera/WideAnglePanoramaModuleProxy;

    invoke-static {p0}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->access$400(Lcom/android/camera/WideAnglePanoramaModuleProxy;)Lcom/android/camera/WideAnglePanoramaUI;

    move-result-object p0

    invoke-virtual {p0, v1, v2}, Lcom/android/camera/WideAnglePanoramaUI;->setGuideViewVisiable(IZ)V

    goto/16 :goto_0

    .line 385
    :pswitch_6
    iget-object p1, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy$MainHandler;->this$0:Lcom/android/camera/WideAnglePanoramaModuleProxy;

    invoke-static {p1}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->access$400(Lcom/android/camera/WideAnglePanoramaModuleProxy;)Lcom/android/camera/WideAnglePanoramaUI;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 386
    iget-object p0, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy$MainHandler;->this$0:Lcom/android/camera/WideAnglePanoramaModuleProxy;

    invoke-static {p0}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->access$400(Lcom/android/camera/WideAnglePanoramaModuleProxy;)Lcom/android/camera/WideAnglePanoramaUI;

    move-result-object p0

    invoke-virtual {p0, v3, v4}, Lcom/android/camera/WideAnglePanoramaUI;->setGuideViewVisiable(IZ)V

    goto/16 :goto_0

    .line 381
    :pswitch_7
    iget-object p1, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy$MainHandler;->this$0:Lcom/android/camera/WideAnglePanoramaModuleProxy;

    invoke-static {p1}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->access$400(Lcom/android/camera/WideAnglePanoramaModuleProxy;)Lcom/android/camera/WideAnglePanoramaUI;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 382
    iget-object p0, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy$MainHandler;->this$0:Lcom/android/camera/WideAnglePanoramaModuleProxy;

    invoke-static {p0}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->access$400(Lcom/android/camera/WideAnglePanoramaModuleProxy;)Lcom/android/camera/WideAnglePanoramaUI;

    move-result-object p0

    invoke-virtual {p0, v1, v4}, Lcom/android/camera/WideAnglePanoramaUI;->setGuideViewVisiable(IZ)V

    goto/16 :goto_0

    .line 369
    :pswitch_8
    iget-object p1, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy$MainHandler;->this$0:Lcom/android/camera/WideAnglePanoramaModuleProxy;

    invoke-static {p1}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->access$400(Lcom/android/camera/WideAnglePanoramaModuleProxy;)Lcom/android/camera/WideAnglePanoramaUI;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 370
    iget-object p0, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy$MainHandler;->this$0:Lcom/android/camera/WideAnglePanoramaModuleProxy;

    invoke-static {p0}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->access$400(Lcom/android/camera/WideAnglePanoramaModuleProxy;)Lcom/android/camera/WideAnglePanoramaUI;

    move-result-object p0

    invoke-virtual {p0, v4}, Lcom/android/camera/WideAnglePanoramaUI;->resetGuideView(I)V

    goto/16 :goto_0

    .line 365
    :pswitch_9
    iget-object p1, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy$MainHandler;->this$0:Lcom/android/camera/WideAnglePanoramaModuleProxy;

    invoke-static {p1}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->access$400(Lcom/android/camera/WideAnglePanoramaModuleProxy;)Lcom/android/camera/WideAnglePanoramaUI;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 366
    iget-object p0, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy$MainHandler;->this$0:Lcom/android/camera/WideAnglePanoramaModuleProxy;

    invoke-static {p0}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->access$400(Lcom/android/camera/WideAnglePanoramaModuleProxy;)Lcom/android/camera/WideAnglePanoramaUI;

    move-result-object p0

    invoke-virtual {p0, v2}, Lcom/android/camera/WideAnglePanoramaUI;->resetGuideView(I)V

    goto/16 :goto_0

    .line 353
    :pswitch_a
    iget-object v0, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy$MainHandler;->this$0:Lcom/android/camera/WideAnglePanoramaModuleProxy;

    invoke-static {v0}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->access$400(Lcom/android/camera/WideAnglePanoramaModuleProxy;)Lcom/android/camera/WideAnglePanoramaUI;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 354
    iget-object p0, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy$MainHandler;->this$0:Lcom/android/camera/WideAnglePanoramaModuleProxy;

    invoke-static {p0}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->access$400(Lcom/android/camera/WideAnglePanoramaModuleProxy;)Lcom/android/camera/WideAnglePanoramaUI;

    move-result-object p0

    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    iget p1, p1, Landroid/os/Message;->arg2:I

    invoke-virtual {p0, v4, v0, p1}, Lcom/android/camera/WideAnglePanoramaUI;->updateGuideView(ILjava/lang/Object;I)V

    goto :goto_0

    .line 349
    :pswitch_b
    iget-object v0, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy$MainHandler;->this$0:Lcom/android/camera/WideAnglePanoramaModuleProxy;

    invoke-static {v0}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->access$400(Lcom/android/camera/WideAnglePanoramaModuleProxy;)Lcom/android/camera/WideAnglePanoramaUI;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 350
    iget-object p0, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy$MainHandler;->this$0:Lcom/android/camera/WideAnglePanoramaModuleProxy;

    invoke-static {p0}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->access$400(Lcom/android/camera/WideAnglePanoramaModuleProxy;)Lcom/android/camera/WideAnglePanoramaUI;

    move-result-object p0

    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    iget p1, p1, Landroid/os/Message;->arg2:I

    invoke-virtual {p0, v2, v0, p1}, Lcom/android/camera/WideAnglePanoramaUI;->updateGuideView(ILjava/lang/Object;I)V

    goto :goto_0

    .line 361
    :pswitch_c
    iget-object p1, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy$MainHandler;->this$0:Lcom/android/camera/WideAnglePanoramaModuleProxy;

    invoke-static {p1}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->access$400(Lcom/android/camera/WideAnglePanoramaModuleProxy;)Lcom/android/camera/WideAnglePanoramaUI;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 362
    iget-object p0, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy$MainHandler;->this$0:Lcom/android/camera/WideAnglePanoramaModuleProxy;

    invoke-static {p0}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->access$400(Lcom/android/camera/WideAnglePanoramaModuleProxy;)Lcom/android/camera/WideAnglePanoramaUI;

    move-result-object p0

    invoke-virtual {p0, v1}, Lcom/android/camera/WideAnglePanoramaUI;->resetGuideView(I)V

    goto :goto_0

    .line 357
    :pswitch_d
    iget-object p1, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy$MainHandler;->this$0:Lcom/android/camera/WideAnglePanoramaModuleProxy;

    invoke-static {p1}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->access$400(Lcom/android/camera/WideAnglePanoramaModuleProxy;)Lcom/android/camera/WideAnglePanoramaUI;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 358
    iget-object p0, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy$MainHandler;->this$0:Lcom/android/camera/WideAnglePanoramaModuleProxy;

    invoke-static {p0}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->access$400(Lcom/android/camera/WideAnglePanoramaModuleProxy;)Lcom/android/camera/WideAnglePanoramaUI;

    move-result-object p0

    invoke-virtual {p0, v3}, Lcom/android/camera/WideAnglePanoramaUI;->resetGuideView(I)V

    goto :goto_0

    .line 345
    :pswitch_e
    iget-object v0, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy$MainHandler;->this$0:Lcom/android/camera/WideAnglePanoramaModuleProxy;

    invoke-static {v0}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->access$400(Lcom/android/camera/WideAnglePanoramaModuleProxy;)Lcom/android/camera/WideAnglePanoramaUI;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 346
    iget-object p0, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy$MainHandler;->this$0:Lcom/android/camera/WideAnglePanoramaModuleProxy;

    invoke-static {p0}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->access$400(Lcom/android/camera/WideAnglePanoramaModuleProxy;)Lcom/android/camera/WideAnglePanoramaUI;

    move-result-object p0

    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    iget p1, p1, Landroid/os/Message;->arg2:I

    invoke-virtual {p0, v1, v0, p1}, Lcom/android/camera/WideAnglePanoramaUI;->updateGuideView(ILjava/lang/Object;I)V

    goto :goto_0

    .line 341
    :pswitch_f
    iget-object v0, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy$MainHandler;->this$0:Lcom/android/camera/WideAnglePanoramaModuleProxy;

    invoke-static {v0}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->access$400(Lcom/android/camera/WideAnglePanoramaModuleProxy;)Lcom/android/camera/WideAnglePanoramaUI;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 342
    iget-object p0, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy$MainHandler;->this$0:Lcom/android/camera/WideAnglePanoramaModuleProxy;

    invoke-static {p0}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->access$400(Lcom/android/camera/WideAnglePanoramaModuleProxy;)Lcom/android/camera/WideAnglePanoramaUI;

    move-result-object p0

    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    iget p1, p1, Landroid/os/Message;->arg2:I

    invoke-virtual {p0, v3, v0, p1}, Lcom/android/camera/WideAnglePanoramaUI;->updateGuideView(ILjava/lang/Object;I)V

    goto :goto_0

    .line 338
    :cond_0
    iget-object p0, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy$MainHandler;->this$0:Lcom/android/camera/WideAnglePanoramaModuleProxy;

    invoke-static {p0, v2}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->access$302(Lcom/android/camera/WideAnglePanoramaModuleProxy;Z)Z

    :cond_1
    :goto_0
    return-void

    :pswitch_data_0
    .packed-switch 0x3e9
        :pswitch_f
        :pswitch_e
        :pswitch_d
        :pswitch_c
    .end packed-switch

    :pswitch_data_1
    .packed-switch 0x3f1
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
    .end packed-switch

    :pswitch_data_2
    .packed-switch 0x451
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
