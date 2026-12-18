.class Lcom/android/camera/panorama/UvPanoNativeEngineer$EventHandler;
.super Landroid/os/Handler;
.source "UvPanoNativeEngineer.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/camera/panorama/UvPanoNativeEngineer;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "EventHandler"
.end annotation


# instance fields
.field mListener:Lcom/android/camera/panorama/IPanoEngineer$PanoListener;

.field final synthetic this$0:Lcom/android/camera/panorama/UvPanoNativeEngineer;


# direct methods
.method public constructor <init>(Lcom/android/camera/panorama/UvPanoNativeEngineer;Lcom/android/camera/panorama/IPanoEngineer$PanoListener;Landroid/os/Looper;)V
    .locals 0

    .line 191
    iput-object p1, p0, Lcom/android/camera/panorama/UvPanoNativeEngineer$EventHandler;->this$0:Lcom/android/camera/panorama/UvPanoNativeEngineer;

    .line 192
    invoke-direct {p0, p3}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 193
    iput-object p2, p0, Lcom/android/camera/panorama/UvPanoNativeEngineer$EventHandler;->mListener:Lcom/android/camera/panorama/IPanoEngineer$PanoListener;

    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .locals 2

    .line 198
    iget-object v0, p0, Lcom/android/camera/panorama/UvPanoNativeEngineer$EventHandler;->this$0:Lcom/android/camera/panorama/UvPanoNativeEngineer;

    invoke-static {v0}, Lcom/android/camera/panorama/UvPanoNativeEngineer;->access$000(Lcom/android/camera/panorama/UvPanoNativeEngineer;)Ljava/lang/Object;

    move-result-object v0

    monitor-enter v0

    .line 199
    :try_start_0
    iget-object p0, p0, Lcom/android/camera/panorama/UvPanoNativeEngineer$EventHandler;->mListener:Lcom/android/camera/panorama/IPanoEngineer$PanoListener;

    if-eqz p0, :cond_0

    .line 200
    iget v1, p1, Landroid/os/Message;->what:I

    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    invoke-interface {p0, v1, p1}, Lcom/android/camera/panorama/IPanoEngineer$PanoListener;->onPanoNotify(ILjava/lang/Object;)I

    .line 201
    :cond_0
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method
