.class Lcom/example/hisdefog/CameraV1GLRenderer$1;
.super Landroid/os/Handler;
.source "CameraV1GLRenderer.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/example/hisdefog/CameraV1GLRenderer;->init(Landroid/view/TextureView;)Landroid/graphics/SurfaceTexture;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/example/hisdefog/CameraV1GLRenderer;


# direct methods
.method constructor <init>(Lcom/example/hisdefog/CameraV1GLRenderer;Landroid/os/Looper;)V
    .locals 0

    .line 59
    iput-object p1, p0, Lcom/example/hisdefog/CameraV1GLRenderer$1;->this$0:Lcom/example/hisdefog/CameraV1GLRenderer;

    invoke-direct {p0, p2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .locals 3

    .line 62
    iget p1, p1, Landroid/os/Message;->what:I

    const/4 v0, 0x1

    if-eq p1, v0, :cond_2

    const/4 v0, 0x2

    if-eq p1, v0, :cond_1

    const/4 v0, 0x3

    if-eq p1, v0, :cond_0

    return-void

    .line 73
    :cond_0
    iget-object p0, p0, Lcom/example/hisdefog/CameraV1GLRenderer$1;->this$0:Lcom/example/hisdefog/CameraV1GLRenderer;

    invoke-virtual {p0}, Lcom/example/hisdefog/CameraV1GLRenderer;->destroyEGL()V

    return-void

    .line 70
    :cond_1
    iget-object p0, p0, Lcom/example/hisdefog/CameraV1GLRenderer$1;->this$0:Lcom/example/hisdefog/CameraV1GLRenderer;

    invoke-static {p0}, Lcom/example/hisdefog/CameraV1GLRenderer;->access$600(Lcom/example/hisdefog/CameraV1GLRenderer;)V

    return-void

    .line 64
    :cond_2
    iget-object p1, p0, Lcom/example/hisdefog/CameraV1GLRenderer$1;->this$0:Lcom/example/hisdefog/CameraV1GLRenderer;

    invoke-static {p1}, Lcom/example/hisdefog/CameraV1GLRenderer;->access$000(Lcom/example/hisdefog/CameraV1GLRenderer;)V

    .line 65
    iget-object p1, p0, Lcom/example/hisdefog/CameraV1GLRenderer$1;->this$0:Lcom/example/hisdefog/CameraV1GLRenderer;

    new-instance v0, Lcom/example/hisdefog/FilterEngine;

    iget-object v1, p0, Lcom/example/hisdefog/CameraV1GLRenderer$1;->this$0:Lcom/example/hisdefog/CameraV1GLRenderer;

    invoke-static {v1}, Lcom/example/hisdefog/CameraV1GLRenderer;->access$200(Lcom/example/hisdefog/CameraV1GLRenderer;)[I

    move-result-object v1

    const/4 v2, 0x0

    aget v1, v1, v2

    iget-object v2, p0, Lcom/example/hisdefog/CameraV1GLRenderer$1;->this$0:Lcom/example/hisdefog/CameraV1GLRenderer;

    invoke-static {v2}, Lcom/example/hisdefog/CameraV1GLRenderer;->access$300(Lcom/example/hisdefog/CameraV1GLRenderer;)Landroid/content/Context;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Lcom/example/hisdefog/FilterEngine;-><init>(ILandroid/content/Context;)V

    invoke-static {p1, v0}, Lcom/example/hisdefog/CameraV1GLRenderer;->access$102(Lcom/example/hisdefog/CameraV1GLRenderer;Lcom/example/hisdefog/FilterEngine;)Lcom/example/hisdefog/FilterEngine;

    .line 66
    iget-object p1, p0, Lcom/example/hisdefog/CameraV1GLRenderer$1;->this$0:Lcom/example/hisdefog/CameraV1GLRenderer;

    invoke-static {p1}, Lcom/example/hisdefog/CameraV1GLRenderer;->access$100(Lcom/example/hisdefog/CameraV1GLRenderer;)Lcom/example/hisdefog/FilterEngine;

    move-result-object v0

    invoke-virtual {v0}, Lcom/example/hisdefog/FilterEngine;->getBuffer()Ljava/nio/FloatBuffer;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/example/hisdefog/CameraV1GLRenderer;->access$402(Lcom/example/hisdefog/CameraV1GLRenderer;Ljava/nio/FloatBuffer;)Ljava/nio/FloatBuffer;

    .line 67
    iget-object p0, p0, Lcom/example/hisdefog/CameraV1GLRenderer$1;->this$0:Lcom/example/hisdefog/CameraV1GLRenderer;

    invoke-static {p0}, Lcom/example/hisdefog/CameraV1GLRenderer;->access$100(Lcom/example/hisdefog/CameraV1GLRenderer;)Lcom/example/hisdefog/FilterEngine;

    move-result-object p1

    invoke-virtual {p1}, Lcom/example/hisdefog/FilterEngine;->getShaderProgram()I

    move-result p1

    invoke-static {p0, p1}, Lcom/example/hisdefog/CameraV1GLRenderer;->access$502(Lcom/example/hisdefog/CameraV1GLRenderer;I)I

    return-void
.end method
