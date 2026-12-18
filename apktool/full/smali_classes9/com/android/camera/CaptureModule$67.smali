.class Lcom/android/camera/CaptureModule$67;
.super Ljava/lang/Thread;
.source "CaptureModule.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/CaptureModule;->onPreviewDataReady()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/camera/CaptureModule;


# direct methods
.method constructor <init>(Lcom/android/camera/CaptureModule;)V
    .locals 0

    .line 7467
    iput-object p1, p0, Lcom/android/camera/CaptureModule$67;->this$0:Lcom/android/camera/CaptureModule;

    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    .line 7469
    iget-object v0, p0, Lcom/android/camera/CaptureModule$67;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {v0}, Lcom/android/camera/CaptureModule;->access$8700(Lcom/android/camera/CaptureModule;)Landroid/media/SoundPool;

    move-result-object v0

    const/4 v1, 0x1

    if-nez v0, :cond_0

    .line 7470
    iget-object v0, p0, Lcom/android/camera/CaptureModule$67;->this$0:Lcom/android/camera/CaptureModule;

    new-instance v2, Landroid/media/SoundPool;

    const/4 v3, 0x7

    const/4 v4, 0x0

    invoke-direct {v2, v1, v3, v4}, Landroid/media/SoundPool;-><init>(III)V

    invoke-static {v0, v2}, Lcom/android/camera/CaptureModule;->access$8702(Lcom/android/camera/CaptureModule;Landroid/media/SoundPool;)Landroid/media/SoundPool;

    .line 7472
    :cond_0
    iget-object v0, p0, Lcom/android/camera/CaptureModule$67;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {v0}, Lcom/android/camera/CaptureModule;->access$8700(Lcom/android/camera/CaptureModule;)Landroid/media/SoundPool;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 7473
    iget-object v0, p0, Lcom/android/camera/CaptureModule$67;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {v0}, Lcom/android/camera/CaptureModule;->access$8700(Lcom/android/camera/CaptureModule;)Landroid/media/SoundPool;

    move-result-object v2

    iget-object v3, p0, Lcom/android/camera/CaptureModule$67;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {v3}, Lcom/android/camera/CaptureModule;->access$000(Lcom/android/camera/CaptureModule;)Lcom/android/camera/CameraActivity;

    move-result-object v3

    const v4, 0x7f110009

    invoke-virtual {v2, v3, v4, v1}, Landroid/media/SoundPool;->load(Landroid/content/Context;II)I

    move-result v2

    invoke-static {v0, v2}, Lcom/android/camera/CaptureModule;->access$12002(Lcom/android/camera/CaptureModule;I)I

    .line 7474
    iget-object v0, p0, Lcom/android/camera/CaptureModule$67;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {v0}, Lcom/android/camera/CaptureModule;->access$8700(Lcom/android/camera/CaptureModule;)Landroid/media/SoundPool;

    move-result-object v2

    iget-object v3, p0, Lcom/android/camera/CaptureModule$67;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {v3}, Lcom/android/camera/CaptureModule;->access$000(Lcom/android/camera/CaptureModule;)Lcom/android/camera/CameraActivity;

    move-result-object v3

    const v4, 0x7f110004

    invoke-virtual {v2, v3, v4, v1}, Landroid/media/SoundPool;->load(Landroid/content/Context;II)I

    move-result v2

    invoke-static {v0, v2}, Lcom/android/camera/CaptureModule;->access$9002(Lcom/android/camera/CaptureModule;I)I

    .line 7475
    iget-object v0, p0, Lcom/android/camera/CaptureModule$67;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {v0}, Lcom/android/camera/CaptureModule;->access$8700(Lcom/android/camera/CaptureModule;)Landroid/media/SoundPool;

    move-result-object v2

    iget-object p0, p0, Lcom/android/camera/CaptureModule$67;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {p0}, Lcom/android/camera/CaptureModule;->access$000(Lcom/android/camera/CaptureModule;)Lcom/android/camera/CameraActivity;

    move-result-object p0

    const v3, 0x7f110016

    invoke-virtual {v2, p0, v3, v1}, Landroid/media/SoundPool;->load(Landroid/content/Context;II)I

    move-result p0

    invoke-static {v0, p0}, Lcom/android/camera/CaptureModule;->access$12102(Lcom/android/camera/CaptureModule;I)I

    :cond_1
    return-void
.end method
