.class Lcom/android/camera/singleblur/SingleBlurRender$1;
.super Ljava/lang/Object;
.source "SingleBlurRender.java"

# interfaces
.implements Lcom/android/camera/singleblur/FrameDataCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/camera/singleblur/SingleBlurRender;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/camera/singleblur/SingleBlurRender;


# direct methods
.method constructor <init>(Lcom/android/camera/singleblur/SingleBlurRender;)V
    .locals 0

    .line 169
    iput-object p1, p0, Lcom/android/camera/singleblur/SingleBlurRender$1;->this$0:Lcom/android/camera/singleblur/SingleBlurRender;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onPreviewFrame([B)V
    .locals 9

    .line 172
    array-length v0, p1

    iget-object v1, p0, Lcom/android/camera/singleblur/SingleBlurRender$1;->this$0:Lcom/android/camera/singleblur/SingleBlurRender;

    invoke-static {v1}, Lcom/android/camera/singleblur/SingleBlurRender;->access$000(Lcom/android/camera/singleblur/SingleBlurRender;)I

    move-result v1

    iget-object v2, p0, Lcom/android/camera/singleblur/SingleBlurRender$1;->this$0:Lcom/android/camera/singleblur/SingleBlurRender;

    invoke-static {v2}, Lcom/android/camera/singleblur/SingleBlurRender;->access$100(Lcom/android/camera/singleblur/SingleBlurRender;)I

    move-result v2

    mul-int/2addr v1, v2

    mul-int/lit8 v1, v1, 0x3

    div-int/lit8 v1, v1, 0x2

    if-eq v0, v1, :cond_0

    .line 173
    iget-object v0, p0, Lcom/android/camera/singleblur/SingleBlurRender$1;->this$0:Lcom/android/camera/singleblur/SingleBlurRender;

    invoke-static {v0}, Lcom/android/camera/singleblur/SingleBlurRender;->access$200(Lcom/android/camera/singleblur/SingleBlurRender;)Ljava/lang/Object;

    move-result-object v0

    monitor-enter v0

    .line 174
    :try_start_0
    iget-object v1, p0, Lcom/android/camera/singleblur/SingleBlurRender$1;->this$0:Lcom/android/camera/singleblur/SingleBlurRender;

    invoke-static {v1}, Lcom/android/camera/singleblur/SingleBlurRender;->access$300(Lcom/android/camera/singleblur/SingleBlurRender;)I

    move-result v2

    invoke-static {v1, v2}, Lcom/android/camera/singleblur/SingleBlurRender;->access$002(Lcom/android/camera/singleblur/SingleBlurRender;I)I

    .line 175
    iget-object v1, p0, Lcom/android/camera/singleblur/SingleBlurRender$1;->this$0:Lcom/android/camera/singleblur/SingleBlurRender;

    invoke-static {v1}, Lcom/android/camera/singleblur/SingleBlurRender;->access$400(Lcom/android/camera/singleblur/SingleBlurRender;)I

    move-result v2

    invoke-static {v1, v2}, Lcom/android/camera/singleblur/SingleBlurRender;->access$102(Lcom/android/camera/singleblur/SingleBlurRender;I)I

    .line 176
    iget-object v1, p0, Lcom/android/camera/singleblur/SingleBlurRender$1;->this$0:Lcom/android/camera/singleblur/SingleBlurRender;

    const/4 v2, 0x1

    invoke-static {v1, v2}, Lcom/android/camera/singleblur/SingleBlurRender;->access$502(Lcom/android/camera/singleblur/SingleBlurRender;Z)Z

    .line 177
    monitor-exit v0

    goto :goto_0

    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0

    .line 179
    :cond_0
    :goto_0
    iget-object v0, p0, Lcom/android/camera/singleblur/SingleBlurRender$1;->this$0:Lcom/android/camera/singleblur/SingleBlurRender;

    invoke-static {v0}, Lcom/android/camera/singleblur/SingleBlurRender;->access$800(Lcom/android/camera/singleblur/SingleBlurRender;)Lcom/android/camera/singleblur/STBlurPreview;

    move-result-object v1

    iget-object v0, p0, Lcom/android/camera/singleblur/SingleBlurRender$1;->this$0:Lcom/android/camera/singleblur/SingleBlurRender;

    invoke-static {v0}, Lcom/android/camera/singleblur/SingleBlurRender;->access$000(Lcom/android/camera/singleblur/SingleBlurRender;)I

    move-result v3

    iget-object v0, p0, Lcom/android/camera/singleblur/SingleBlurRender$1;->this$0:Lcom/android/camera/singleblur/SingleBlurRender;

    invoke-static {v0}, Lcom/android/camera/singleblur/SingleBlurRender;->access$100(Lcom/android/camera/singleblur/SingleBlurRender;)I

    move-result v4

    iget-object v0, p0, Lcom/android/camera/singleblur/SingleBlurRender$1;->this$0:Lcom/android/camera/singleblur/SingleBlurRender;

    invoke-static {v0}, Lcom/android/camera/singleblur/SingleBlurRender;->access$600(Lcom/android/camera/singleblur/SingleBlurRender;)Z

    move-result v5

    const/4 v6, 0x1

    iget-object p0, p0, Lcom/android/camera/singleblur/SingleBlurRender$1;->this$0:Lcom/android/camera/singleblur/SingleBlurRender;

    invoke-static {p0}, Lcom/android/camera/singleblur/SingleBlurRender;->access$700(Lcom/android/camera/singleblur/SingleBlurRender;)I

    move-result v7

    const/4 v8, 0x0

    move-object v2, p1

    invoke-virtual/range {v1 .. v8}, Lcom/android/camera/singleblur/STBlurPreview;->onPreviewCallback([BIIZZILcom/android/camera/singleblur/STBlurPreviewCallback;)V

    return-void
.end method
