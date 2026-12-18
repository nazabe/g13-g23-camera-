.class Lcom/android/camera/AnimationManager$MyHandler;
.super Landroid/os/Handler;
.source "AnimationManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/camera/AnimationManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "MyHandler"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/camera/AnimationManager;


# direct methods
.method public constructor <init>(Lcom/android/camera/AnimationManager;)V
    .locals 0

    .line 239
    iput-object p1, p0, Lcom/android/camera/AnimationManager$MyHandler;->this$0:Lcom/android/camera/AnimationManager;

    .line 240
    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object p1

    invoke-direct {p0, p1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .locals 3

    .line 245
    iget p1, p1, Landroid/os/Message;->what:I

    const/4 v0, 0x1

    const-string v1, "MyHandler case : HIDE_PREVIEW_COVER"

    const-string v2, "CAM_AnimationManager"

    if-eq p1, v0, :cond_3

    const/4 v0, 0x2

    if-eq p1, v0, :cond_2

    const/16 v0, 0xcb

    if-eq p1, v0, :cond_1

    const/16 v0, 0xcd

    if-eq p1, v0, :cond_0

    goto :goto_0

    :cond_0
    const-string p1, "MyHandler case : HIDE_THUMBNAIL_PREVIEW_COVER"

    .line 259
    invoke-static {v2, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 260
    iget-object p0, p0, Lcom/android/camera/AnimationManager$MyHandler;->this$0:Lcom/android/camera/AnimationManager;

    invoke-virtual {p0}, Lcom/android/camera/AnimationManager;->hideThumbnailPreviewAnimation()V

    goto :goto_0

    .line 247
    :cond_1
    invoke-static {v2, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 248
    iget-object p0, p0, Lcom/android/camera/AnimationManager$MyHandler;->this$0:Lcom/android/camera/AnimationManager;

    invoke-virtual {p0}, Lcom/android/camera/AnimationManager;->hidePreviewBlurWidthAnim()V

    goto :goto_0

    :cond_2
    const-string p1, "MyHandler case : MSG_DO_ONLAYOUT"

    .line 255
    invoke-static {v2, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 256
    iget-object p0, p0, Lcom/android/camera/AnimationManager$MyHandler;->this$0:Lcom/android/camera/AnimationManager;

    invoke-virtual {p0}, Lcom/android/camera/AnimationManager;->onLayout()V

    goto :goto_0

    .line 251
    :cond_3
    invoke-static {v2, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 252
    iget-object p0, p0, Lcom/android/camera/AnimationManager$MyHandler;->this$0:Lcom/android/camera/AnimationManager;

    invoke-virtual {p0}, Lcom/android/camera/AnimationManager;->hidePreviewBlur()V

    :goto_0
    return-void
.end method
