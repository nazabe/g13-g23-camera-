.class Lcom/android/camera/CameraActivity$19;
.super Ljava/lang/Object;
.source "CameraActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/camera/CameraActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/camera/CameraActivity;


# direct methods
.method constructor <init>(Lcom/android/camera/CameraActivity;)V
    .locals 0

    .line 2597
    iput-object p1, p0, Lcom/android/camera/CameraActivity$19;->this$0:Lcom/android/camera/CameraActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    const-string v0, "mOnCreateOtherTaskProcess +"

    const-string v1, "CAM_Activity"

    .line 2600
    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2601
    invoke-static {}, Lcom/android/camera/util/PersistUtil;->getCamera2Mode()Z

    move-result v0

    .line 2602
    iget-object v2, p0, Lcom/android/camera/CameraActivity$19;->this$0:Lcom/android/camera/CameraActivity;

    invoke-static {v2, v0}, Lcom/android/camera/CameraHolder;->setCamera2Mode(Landroid/content/Context;Z)V

    .line 2603
    iget-object v0, p0, Lcom/android/camera/CameraActivity$19;->this$0:Lcom/android/camera/CameraActivity;

    invoke-static {v0}, Lcom/android/camera/CameraActivity;->access$4700(Lcom/android/camera/CameraActivity;)V

    .line 2604
    iget-object v0, p0, Lcom/android/camera/CameraActivity$19;->this$0:Lcom/android/camera/CameraActivity;

    invoke-static {v0}, Lcom/android/camera/CameraActivity;->access$4600(Lcom/android/camera/CameraActivity;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 2605
    iget-object v0, p0, Lcom/android/camera/CameraActivity$19;->this$0:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Landroid/app/Activity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    sget-object v2, Landroid/provider/MediaStore$Images$Media;->EXTERNAL_CONTENT_URI:Landroid/net/Uri;

    invoke-virtual {v0, v2}, Landroid/content/ContentResolver;->getType(Landroid/net/Uri;)Ljava/lang/String;

    .line 2607
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "secret check:"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/android/camera/CameraActivity$19;->this$0:Lcom/android/camera/CameraActivity;

    invoke-virtual {v2}, Lcom/android/camera/CameraActivity;->isSecretCamera()Z

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2608
    iget-object v0, p0, Lcom/android/camera/CameraActivity$19;->this$0:Lcom/android/camera/CameraActivity;

    invoke-static {v0}, Lcom/android/camera/CameraActivity;->access$4800(Lcom/android/camera/CameraActivity;)Lcom/android/camera/util/Counter;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/util/Counter;->count()V

    const-string v0, "mOnCreateOtherTaskProcess -"

    .line 2609
    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const-string v0, "mOnCreateDataAdapterInit +"

    .line 2611
    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2612
    iget-object v0, p0, Lcom/android/camera/CameraActivity$19;->this$0:Lcom/android/camera/CameraActivity;

    invoke-static {v0}, Lcom/android/camera/CameraActivity;->access$4900(Lcom/android/camera/CameraActivity;)V

    .line 2613
    iget-object v0, p0, Lcom/android/camera/CameraActivity$19;->this$0:Lcom/android/camera/CameraActivity;

    const/4 v2, 0x1

    invoke-virtual {v0, v2}, Lcom/android/camera/CameraActivity;->setSwipingEnabled(Z)V

    .line 2614
    iget-object p0, p0, Lcom/android/camera/CameraActivity$19;->this$0:Lcom/android/camera/CameraActivity;

    invoke-static {p0}, Lcom/android/camera/CameraActivity;->access$5000(Lcom/android/camera/CameraActivity;)Lcom/android/camera/util/Counter;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/camera/util/Counter;->count()V

    const-string p0, "mOnCreateDataAdapterInit -"

    .line 2615
    invoke-static {v1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method
