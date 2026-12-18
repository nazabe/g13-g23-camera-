.class Lcom/android/camera/panorama/PanoThumbLandView$1;
.super Ljava/lang/Object;
.source "PanoThumbLandView.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/camera/panorama/PanoThumbLandView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/camera/panorama/PanoThumbLandView;


# direct methods
.method constructor <init>(Lcom/android/camera/panorama/PanoThumbLandView;)V
    .locals 0

    .line 92
    iput-object p1, p0, Lcom/android/camera/panorama/PanoThumbLandView$1;->this$0:Lcom/android/camera/panorama/PanoThumbLandView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 96
    :catch_0
    :goto_0
    iget-object v0, p0, Lcom/android/camera/panorama/PanoThumbLandView$1;->this$0:Lcom/android/camera/panorama/PanoThumbLandView;

    invoke-static {v0}, Lcom/android/camera/panorama/PanoThumbLandView;->access$000(Lcom/android/camera/panorama/PanoThumbLandView;)Z

    move-result v0

    if-nez v0, :cond_2

    .line 97
    iget-object v0, p0, Lcom/android/camera/panorama/PanoThumbLandView$1;->this$0:Lcom/android/camera/panorama/PanoThumbLandView;

    invoke-static {v0}, Lcom/android/camera/panorama/PanoThumbLandView;->access$100(Lcom/android/camera/panorama/PanoThumbLandView;)Landroid/graphics/Bitmap;

    move-result-object v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/android/camera/panorama/PanoThumbLandView$1;->this$0:Lcom/android/camera/panorama/PanoThumbLandView;

    invoke-static {v0}, Lcom/android/camera/panorama/PanoThumbLandView;->access$200(Lcom/android/camera/panorama/PanoThumbLandView;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 98
    iget-object v0, p0, Lcom/android/camera/panorama/PanoThumbLandView$1;->this$0:Lcom/android/camera/panorama/PanoThumbLandView;

    invoke-static {v0}, Lcom/android/camera/panorama/PanoThumbLandView;->access$300(Lcom/android/camera/panorama/PanoThumbLandView;)Ljava/lang/Object;

    move-result-object v0

    monitor-enter v0

    .line 99
    :try_start_0
    iget-object v1, p0, Lcom/android/camera/panorama/PanoThumbLandView$1;->this$0:Lcom/android/camera/panorama/PanoThumbLandView;

    invoke-static {v1}, Lcom/android/camera/panorama/PanoThumbLandView;->access$100(Lcom/android/camera/panorama/PanoThumbLandView;)Landroid/graphics/Bitmap;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/android/camera/panorama/PanoThumbLandView;->access$402(Lcom/android/camera/panorama/PanoThumbLandView;Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;

    .line 100
    iget-object v1, p0, Lcom/android/camera/panorama/PanoThumbLandView$1;->this$0:Lcom/android/camera/panorama/PanoThumbLandView;

    const/4 v2, 0x0

    invoke-static {v1, v2}, Lcom/android/camera/panorama/PanoThumbLandView;->access$102(Lcom/android/camera/panorama/PanoThumbLandView;Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;

    .line 101
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 103
    iget-object v0, p0, Lcom/android/camera/panorama/PanoThumbLandView$1;->this$0:Lcom/android/camera/panorama/PanoThumbLandView;

    invoke-static {v0}, Lcom/android/camera/panorama/PanoThumbLandView;->access$400(Lcom/android/camera/panorama/PanoThumbLandView;)Landroid/graphics/Bitmap;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/android/camera/panorama/PanoThumbLandView;->access$500(Lcom/android/camera/panorama/PanoThumbLandView;Landroid/graphics/Bitmap;)V

    .line 104
    iget-object v0, p0, Lcom/android/camera/panorama/PanoThumbLandView$1;->this$0:Lcom/android/camera/panorama/PanoThumbLandView;

    invoke-virtual {v0}, Lcom/android/camera/panorama/PanoThumbLandView;->refreshArrowLandPosition()V

    .line 106
    iget-object v0, p0, Lcom/android/camera/panorama/PanoThumbLandView$1;->this$0:Lcom/android/camera/panorama/PanoThumbLandView;

    invoke-static {v0}, Lcom/android/camera/panorama/PanoThumbLandView;->access$600(Lcom/android/camera/panorama/PanoThumbLandView;)I

    move-result v0

    const/16 v1, -0x148

    if-le v0, v1, :cond_1

    iget-object v0, p0, Lcom/android/camera/panorama/PanoThumbLandView$1;->this$0:Lcom/android/camera/panorama/PanoThumbLandView;

    invoke-static {v0}, Lcom/android/camera/panorama/PanoThumbLandView;->access$600(Lcom/android/camera/panorama/PanoThumbLandView;)I

    move-result v0

    const/16 v1, 0x148

    if-ge v0, v1, :cond_1

    .line 107
    iget-object v0, p0, Lcom/android/camera/panorama/PanoThumbLandView$1;->this$0:Lcom/android/camera/panorama/PanoThumbLandView;

    invoke-virtual {v0}, Landroid/view/TextureView;->lockCanvas()Landroid/graphics/Canvas;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/android/camera/panorama/PanoThumbLandView;->access$702(Lcom/android/camera/panorama/PanoThumbLandView;Landroid/graphics/Canvas;)Landroid/graphics/Canvas;

    .line 108
    iget-object v0, p0, Lcom/android/camera/panorama/PanoThumbLandView$1;->this$0:Lcom/android/camera/panorama/PanoThumbLandView;

    invoke-static {v0}, Lcom/android/camera/panorama/PanoThumbLandView;->access$700(Lcom/android/camera/panorama/PanoThumbLandView;)Landroid/graphics/Canvas;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 110
    iget-object v0, p0, Lcom/android/camera/panorama/PanoThumbLandView$1;->this$0:Lcom/android/camera/panorama/PanoThumbLandView;

    invoke-static {v0}, Lcom/android/camera/panorama/PanoThumbLandView;->access$700(Lcom/android/camera/panorama/PanoThumbLandView;)Landroid/graphics/Canvas;

    move-result-object v0

    const/4 v1, 0x0

    sget-object v2, Landroid/graphics/PorterDuff$Mode;->CLEAR:Landroid/graphics/PorterDuff$Mode;

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Canvas;->drawColor(ILandroid/graphics/PorterDuff$Mode;)V

    .line 111
    iget-object v0, p0, Lcom/android/camera/panorama/PanoThumbLandView$1;->this$0:Lcom/android/camera/panorama/PanoThumbLandView;

    invoke-static {v0}, Lcom/android/camera/panorama/PanoThumbLandView;->access$800(Lcom/android/camera/panorama/PanoThumbLandView;)V

    .line 112
    iget-object v0, p0, Lcom/android/camera/panorama/PanoThumbLandView$1;->this$0:Lcom/android/camera/panorama/PanoThumbLandView;

    invoke-static {v0}, Lcom/android/camera/panorama/PanoThumbLandView;->access$900(Lcom/android/camera/panorama/PanoThumbLandView;)V

    .line 115
    :cond_0
    iget-object v0, p0, Lcom/android/camera/panorama/PanoThumbLandView$1;->this$0:Lcom/android/camera/panorama/PanoThumbLandView;

    invoke-static {v0}, Lcom/android/camera/panorama/PanoThumbLandView;->access$700(Lcom/android/camera/panorama/PanoThumbLandView;)Landroid/graphics/Canvas;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 116
    iget-object v0, p0, Lcom/android/camera/panorama/PanoThumbLandView$1;->this$0:Lcom/android/camera/panorama/PanoThumbLandView;

    invoke-static {v0}, Lcom/android/camera/panorama/PanoThumbLandView;->access$700(Lcom/android/camera/panorama/PanoThumbLandView;)Landroid/graphics/Canvas;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/view/TextureView;->unlockCanvasAndPost(Landroid/graphics/Canvas;)V

    goto :goto_1

    :catchall_0
    move-exception p0

    .line 101
    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0

    :cond_1
    :goto_1
    const-wide/16 v0, 0x14

    .line 121
    :try_start_2
    invoke-static {v0, v1}, Ljava/lang/Thread;->sleep(J)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    goto/16 :goto_0

    .line 127
    :cond_2
    invoke-static {}, Ljava/lang/System;->gc()V

    return-void
.end method
