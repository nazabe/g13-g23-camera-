.class Lcom/android/camera/CaptureModule$MediaSaveNotifyThread;
.super Ljava/lang/Thread;
.source "CaptureModule.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/camera/CaptureModule;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "MediaSaveNotifyThread"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/camera/CaptureModule;

.field private uri:Landroid/net/Uri;


# direct methods
.method public constructor <init>(Lcom/android/camera/CaptureModule;Landroid/net/Uri;)V
    .locals 0

    .line 1086
    iput-object p1, p0, Lcom/android/camera/CaptureModule$MediaSaveNotifyThread;->this$0:Lcom/android/camera/CaptureModule;

    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    .line 1087
    iput-object p2, p0, Lcom/android/camera/CaptureModule$MediaSaveNotifyThread;->uri:Landroid/net/Uri;

    return-void
.end method

.method static synthetic access$200(Lcom/android/camera/CaptureModule$MediaSaveNotifyThread;)Landroid/net/Uri;
    .locals 0

    .line 1083
    iget-object p0, p0, Lcom/android/camera/CaptureModule$MediaSaveNotifyThread;->uri:Landroid/net/Uri;

    return-object p0
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 1095
    iget-object v0, p0, Lcom/android/camera/CaptureModule$MediaSaveNotifyThread;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {v0}, Lcom/android/camera/CaptureModule;->access$000(Lcom/android/camera/CaptureModule;)Lcom/android/camera/CameraActivity;

    move-result-object v0

    new-instance v1, Lcom/android/camera/CaptureModule$MediaSaveNotifyThread$1;

    invoke-direct {v1, p0}, Lcom/android/camera/CaptureModule$MediaSaveNotifyThread$1;-><init>(Lcom/android/camera/CaptureModule$MediaSaveNotifyThread;)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 1108
    iget-object p0, p0, Lcom/android/camera/CaptureModule$MediaSaveNotifyThread;->this$0:Lcom/android/camera/CaptureModule;

    const/4 v0, 0x0

    invoke-static {p0, v0}, Lcom/android/camera/CaptureModule;->access$402(Lcom/android/camera/CaptureModule;Lcom/android/camera/CaptureModule$MediaSaveNotifyThread;)Lcom/android/camera/CaptureModule$MediaSaveNotifyThread;

    return-void
.end method

.method public setUri(Landroid/net/Uri;)V
    .locals 0

    .line 1091
    iput-object p1, p0, Lcom/android/camera/CaptureModule$MediaSaveNotifyThread;->uri:Landroid/net/Uri;

    return-void
.end method
