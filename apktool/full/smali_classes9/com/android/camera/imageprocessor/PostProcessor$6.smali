.class Lcom/android/camera/imageprocessor/PostProcessor$6;
.super Ljava/lang/Object;
.source "PostProcessor.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/imageprocessor/PostProcessor;->addImage(Landroid/media/Image;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/camera/imageprocessor/PostProcessor;

.field final synthetic val$handler:Lcom/android/camera/imageprocessor/PostProcessor$ProcessorHandler;

.field final synthetic val$image:Landroid/media/Image;


# direct methods
.method constructor <init>(Lcom/android/camera/imageprocessor/PostProcessor;Lcom/android/camera/imageprocessor/PostProcessor$ProcessorHandler;Landroid/media/Image;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 973
    iput-object p1, p0, Lcom/android/camera/imageprocessor/PostProcessor$6;->this$0:Lcom/android/camera/imageprocessor/PostProcessor;

    iput-object p2, p0, Lcom/android/camera/imageprocessor/PostProcessor$6;->val$handler:Lcom/android/camera/imageprocessor/PostProcessor$ProcessorHandler;

    iput-object p3, p0, Lcom/android/camera/imageprocessor/PostProcessor$6;->val$image:Landroid/media/Image;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 10

    .line 975
    iget-object v0, p0, Lcom/android/camera/imageprocessor/PostProcessor$6;->this$0:Lcom/android/camera/imageprocessor/PostProcessor;

    invoke-static {v0}, Lcom/android/camera/imageprocessor/PostProcessor;->access$1600(Lcom/android/camera/imageprocessor/PostProcessor;)Ljava/lang/Object;

    move-result-object v0

    monitor-enter v0

    .line 976
    :try_start_0
    iget-object v1, p0, Lcom/android/camera/imageprocessor/PostProcessor$6;->val$handler:Lcom/android/camera/imageprocessor/PostProcessor$ProcessorHandler;

    iget-boolean v1, v1, Lcom/android/camera/imageprocessor/PostProcessor$ProcessorHandler;->isRunning:Z

    if-eqz v1, :cond_3

    iget-object v1, p0, Lcom/android/camera/imageprocessor/PostProcessor$6;->this$0:Lcom/android/camera/imageprocessor/PostProcessor;

    invoke-static {v1}, Lcom/android/camera/imageprocessor/PostProcessor;->access$2000(Lcom/android/camera/imageprocessor/PostProcessor;)Lcom/android/camera/imageprocessor/PostProcessor$STATUS;

    move-result-object v1

    sget-object v2, Lcom/android/camera/imageprocessor/PostProcessor$STATUS;->BUSY:Lcom/android/camera/imageprocessor/PostProcessor$STATUS;

    if-eq v1, v2, :cond_0

    goto :goto_1

    .line 980
    :cond_0
    iget-object v1, p0, Lcom/android/camera/imageprocessor/PostProcessor$6;->val$image:Landroid/media/Image;

    invoke-virtual {v1}, Landroid/media/Image;->getFormat()I

    move-result v1

    const/16 v2, 0x23

    if-ne v1, v2, :cond_2

    .line 981
    invoke-static {}, Lcom/android/camera/util/CameraUtil;->isQualcommPlatform()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 982
    iget-object v1, p0, Lcom/android/camera/imageprocessor/PostProcessor$6;->val$image:Landroid/media/Image;

    invoke-static {v1}, Lcom/android/camera/util/ImageUtil;->getYUVBufferQcom(Landroid/media/Image;)[B

    move-result-object v1

    goto :goto_0

    .line 983
    :cond_1
    invoke-static {}, Lcom/android/camera/util/CameraUtil;->isMediaTekPlatform()Z

    move-result v1

    if-eqz v1, :cond_2

    .line 984
    iget-object v1, p0, Lcom/android/camera/imageprocessor/PostProcessor$6;->val$image:Landroid/media/Image;

    invoke-static {v1}, Lcom/android/camera/util/ImageUtil;->getYUVBufferMTK(Landroid/media/Image;)[B

    move-result-object v1

    goto :goto_0

    :cond_2
    const/4 v1, 0x0

    :goto_0
    move-object v4, v1

    .line 987
    iget-object v1, p0, Lcom/android/camera/imageprocessor/PostProcessor$6;->this$0:Lcom/android/camera/imageprocessor/PostProcessor;

    new-instance v9, Lcom/android/camera/imageprocessor/filter/ImageFilter$ResultImage;

    const/4 v3, 0x0

    new-instance v5, Landroid/graphics/Rect;

    iget-object v2, p0, Lcom/android/camera/imageprocessor/PostProcessor$6;->this$0:Lcom/android/camera/imageprocessor/PostProcessor;

    .line 988
    invoke-static {v2}, Lcom/android/camera/imageprocessor/PostProcessor;->access$1700(Lcom/android/camera/imageprocessor/PostProcessor;)I

    move-result v2

    iget-object v6, p0, Lcom/android/camera/imageprocessor/PostProcessor$6;->this$0:Lcom/android/camera/imageprocessor/PostProcessor;

    invoke-static {v6}, Lcom/android/camera/imageprocessor/PostProcessor;->access$1800(Lcom/android/camera/imageprocessor/PostProcessor;)I

    move-result v6

    const/4 v7, 0x0

    invoke-direct {v5, v7, v7, v2, v6}, Landroid/graphics/Rect;-><init>(IIII)V

    iget-object v2, p0, Lcom/android/camera/imageprocessor/PostProcessor$6;->this$0:Lcom/android/camera/imageprocessor/PostProcessor;

    invoke-static {v2}, Lcom/android/camera/imageprocessor/PostProcessor;->access$1700(Lcom/android/camera/imageprocessor/PostProcessor;)I

    move-result v6

    iget-object v2, p0, Lcom/android/camera/imageprocessor/PostProcessor$6;->this$0:Lcom/android/camera/imageprocessor/PostProcessor;

    invoke-static {v2}, Lcom/android/camera/imageprocessor/PostProcessor;->access$1800(Lcom/android/camera/imageprocessor/PostProcessor;)I

    move-result v7

    iget-object v2, p0, Lcom/android/camera/imageprocessor/PostProcessor$6;->this$0:Lcom/android/camera/imageprocessor/PostProcessor;

    invoke-static {v2}, Lcom/android/camera/imageprocessor/PostProcessor;->access$1900(Lcom/android/camera/imageprocessor/PostProcessor;)I

    move-result v8

    move-object v2, v9

    invoke-direct/range {v2 .. v8}, Lcom/android/camera/imageprocessor/filter/ImageFilter$ResultImage;-><init>(Ljava/nio/ByteBuffer;[BLandroid/graphics/Rect;III)V

    .line 987
    invoke-static {v1, v9}, Lcom/android/camera/imageprocessor/PostProcessor;->access$2102(Lcom/android/camera/imageprocessor/PostProcessor;Lcom/android/camera/imageprocessor/filter/ImageFilter$ResultImage;)Lcom/android/camera/imageprocessor/filter/ImageFilter$ResultImage;

    .line 989
    iget-object p0, p0, Lcom/android/camera/imageprocessor/PostProcessor$6;->val$image:Landroid/media/Image;

    invoke-virtual {p0}, Landroid/media/Image;->close()V

    .line 991
    monitor-exit v0

    return-void

    .line 977
    :cond_3
    :goto_1
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p0

    .line 991
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method
