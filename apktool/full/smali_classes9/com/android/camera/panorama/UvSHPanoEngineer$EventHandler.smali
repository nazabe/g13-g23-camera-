.class Lcom/android/camera/panorama/UvSHPanoEngineer$EventHandler;
.super Landroid/os/Handler;
.source "UvSHPanoEngineer.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/camera/panorama/UvSHPanoEngineer;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "EventHandler"
.end annotation


# instance fields
.field mListener:Lcom/android/camera/panorama/IPanoEngineer$PanoListener;

.field final synthetic this$0:Lcom/android/camera/panorama/UvSHPanoEngineer;


# direct methods
.method public constructor <init>(Lcom/android/camera/panorama/UvSHPanoEngineer;Lcom/android/camera/panorama/IPanoEngineer$PanoListener;Landroid/os/Looper;)V
    .locals 0

    .line 498
    iput-object p1, p0, Lcom/android/camera/panorama/UvSHPanoEngineer$EventHandler;->this$0:Lcom/android/camera/panorama/UvSHPanoEngineer;

    .line 499
    invoke-direct {p0, p3}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 500
    iput-object p2, p0, Lcom/android/camera/panorama/UvSHPanoEngineer$EventHandler;->mListener:Lcom/android/camera/panorama/IPanoEngineer$PanoListener;

    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .locals 1

    .line 504
    iget-object p0, p0, Lcom/android/camera/panorama/UvSHPanoEngineer$EventHandler;->mListener:Lcom/android/camera/panorama/IPanoEngineer$PanoListener;

    if-eqz p0, :cond_0

    .line 505
    iget v0, p1, Landroid/os/Message;->what:I

    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    invoke-interface {p0, v0, p1}, Lcom/android/camera/panorama/IPanoEngineer$PanoListener;->onPanoNotify(ILjava/lang/Object;)I

    :cond_0
    return-void
.end method
