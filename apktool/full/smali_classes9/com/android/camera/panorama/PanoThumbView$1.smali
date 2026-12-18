.class Lcom/android/camera/panorama/PanoThumbView$1;
.super Ljava/lang/Object;
.source "PanoThumbView.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/camera/panorama/PanoThumbView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/camera/panorama/PanoThumbView;


# direct methods
.method constructor <init>(Lcom/android/camera/panorama/PanoThumbView;)V
    .locals 0

    .line 89
    iput-object p1, p0, Lcom/android/camera/panorama/PanoThumbView$1;->this$0:Lcom/android/camera/panorama/PanoThumbView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 93
    :catch_0
    :goto_0
    iget-object v0, p0, Lcom/android/camera/panorama/PanoThumbView$1;->this$0:Lcom/android/camera/panorama/PanoThumbView;

    invoke-static {v0}, Lcom/android/camera/panorama/PanoThumbView;->access$000(Lcom/android/camera/panorama/PanoThumbView;)Z

    move-result v0

    if-nez v0, :cond_2

    .line 94
    iget-object v0, p0, Lcom/android/camera/panorama/PanoThumbView$1;->this$0:Lcom/android/camera/panorama/PanoThumbView;

    invoke-static {v0}, Lcom/android/camera/panorama/PanoThumbView;->access$100(Lcom/android/camera/panorama/PanoThumbView;)Landroid/graphics/Bitmap;

    move-result-object v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/android/camera/panorama/PanoThumbView$1;->this$0:Lcom/android/camera/panorama/PanoThumbView;

    invoke-static {v0}, Lcom/android/camera/panorama/PanoThumbView;->access$200(Lcom/android/camera/panorama/PanoThumbView;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 95
    iget-object v0, p0, Lcom/android/camera/panorama/PanoThumbView$1;->this$0:Lcom/android/camera/panorama/PanoThumbView;

    invoke-static {v0}, Lcom/android/camera/panorama/PanoThumbView;->access$300(Lcom/android/camera/panorama/PanoThumbView;)Ljava/lang/Object;

    move-result-object v0

    monitor-enter v0

    .line 96
    :try_start_0
    iget-object v1, p0, Lcom/android/camera/panorama/PanoThumbView$1;->this$0:Lcom/android/camera/panorama/PanoThumbView;

    invoke-static {v1}, Lcom/android/camera/panorama/PanoThumbView;->access$100(Lcom/android/camera/panorama/PanoThumbView;)Landroid/graphics/Bitmap;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/android/camera/panorama/PanoThumbView;->access$402(Lcom/android/camera/panorama/PanoThumbView;Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;

    .line 97
    iget-object v1, p0, Lcom/android/camera/panorama/PanoThumbView$1;->this$0:Lcom/android/camera/panorama/PanoThumbView;

    const/4 v2, 0x0

    invoke-static {v1, v2}, Lcom/android/camera/panorama/PanoThumbView;->access$102(Lcom/android/camera/panorama/PanoThumbView;Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;

    .line 98
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 100
    iget-object v0, p0, Lcom/android/camera/panorama/PanoThumbView$1;->this$0:Lcom/android/camera/panorama/PanoThumbView;

    invoke-static {v0}, Lcom/android/camera/panorama/PanoThumbView;->access$400(Lcom/android/camera/panorama/PanoThumbView;)Landroid/graphics/Bitmap;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/android/camera/panorama/PanoThumbView;->access$500(Lcom/android/camera/panorama/PanoThumbView;Landroid/graphics/Bitmap;)V

    .line 101
    iget-object v0, p0, Lcom/android/camera/panorama/PanoThumbView$1;->this$0:Lcom/android/camera/panorama/PanoThumbView;

    invoke-virtual {v0}, Lcom/android/camera/panorama/PanoThumbView;->refreshArrowPosition()V

    .line 102
    iget-object v0, p0, Lcom/android/camera/panorama/PanoThumbView$1;->this$0:Lcom/android/camera/panorama/PanoThumbView;

    invoke-static {v0}, Lcom/android/camera/panorama/PanoThumbView;->access$600(Lcom/android/camera/panorama/PanoThumbView;)I

    move-result v0

    const/16 v1, -0x2f0

    if-le v0, v1, :cond_1

    iget-object v0, p0, Lcom/android/camera/panorama/PanoThumbView$1;->this$0:Lcom/android/camera/panorama/PanoThumbView;

    invoke-static {v0}, Lcom/android/camera/panorama/PanoThumbView;->access$600(Lcom/android/camera/panorama/PanoThumbView;)I

    move-result v0

    const/16 v1, 0x2f0

    if-ge v0, v1, :cond_1

    .line 103
    iget-object v0, p0, Lcom/android/camera/panorama/PanoThumbView$1;->this$0:Lcom/android/camera/panorama/PanoThumbView;

    invoke-virtual {v0}, Landroid/view/TextureView;->lockCanvas()Landroid/graphics/Canvas;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/android/camera/panorama/PanoThumbView;->access$702(Lcom/android/camera/panorama/PanoThumbView;Landroid/graphics/Canvas;)Landroid/graphics/Canvas;

    .line 104
    iget-object v0, p0, Lcom/android/camera/panorama/PanoThumbView$1;->this$0:Lcom/android/camera/panorama/PanoThumbView;

    invoke-static {v0}, Lcom/android/camera/panorama/PanoThumbView;->access$700(Lcom/android/camera/panorama/PanoThumbView;)Landroid/graphics/Canvas;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 105
    iget-object v0, p0, Lcom/android/camera/panorama/PanoThumbView$1;->this$0:Lcom/android/camera/panorama/PanoThumbView;

    invoke-static {v0}, Lcom/android/camera/panorama/PanoThumbView;->access$800(Lcom/android/camera/panorama/PanoThumbView;)V

    .line 107
    iget-object v0, p0, Lcom/android/camera/panorama/PanoThumbView$1;->this$0:Lcom/android/camera/panorama/PanoThumbView;

    invoke-static {v0}, Lcom/android/camera/panorama/PanoThumbView;->access$700(Lcom/android/camera/panorama/PanoThumbView;)Landroid/graphics/Canvas;

    move-result-object v0

    const/4 v1, 0x0

    sget-object v2, Landroid/graphics/PorterDuff$Mode;->CLEAR:Landroid/graphics/PorterDuff$Mode;

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Canvas;->drawColor(ILandroid/graphics/PorterDuff$Mode;)V

    .line 108
    iget-object v0, p0, Lcom/android/camera/panorama/PanoThumbView$1;->this$0:Lcom/android/camera/panorama/PanoThumbView;

    invoke-static {v0}, Lcom/android/camera/panorama/PanoThumbView;->access$900(Lcom/android/camera/panorama/PanoThumbView;)V

    .line 109
    iget-object v0, p0, Lcom/android/camera/panorama/PanoThumbView$1;->this$0:Lcom/android/camera/panorama/PanoThumbView;

    invoke-static {v0}, Lcom/android/camera/panorama/PanoThumbView;->access$1000(Lcom/android/camera/panorama/PanoThumbView;)V

    .line 112
    :cond_0
    iget-object v0, p0, Lcom/android/camera/panorama/PanoThumbView$1;->this$0:Lcom/android/camera/panorama/PanoThumbView;

    invoke-static {v0}, Lcom/android/camera/panorama/PanoThumbView;->access$700(Lcom/android/camera/panorama/PanoThumbView;)Landroid/graphics/Canvas;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 113
    iget-object v0, p0, Lcom/android/camera/panorama/PanoThumbView$1;->this$0:Lcom/android/camera/panorama/PanoThumbView;

    invoke-static {v0}, Lcom/android/camera/panorama/PanoThumbView;->access$700(Lcom/android/camera/panorama/PanoThumbView;)Landroid/graphics/Canvas;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/view/TextureView;->unlockCanvasAndPost(Landroid/graphics/Canvas;)V

    goto :goto_1

    :catchall_0
    move-exception p0

    .line 98
    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0

    :cond_1
    :goto_1
    const-wide/16 v0, 0x14

    .line 118
    :try_start_2
    invoke-static {v0, v1}, Ljava/lang/Thread;->sleep(J)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    goto/16 :goto_0

    .line 124
    :cond_2
    invoke-static {}, Ljava/lang/System;->gc()V

    return-void
.end method
