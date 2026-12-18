.class Lcom/android/camera/GLUtils/GLRenderer$2;
.super Ljava/lang/Object;
.source "GLRenderer.java"

# interfaces
.implements Landroid/graphics/SurfaceTexture$OnFrameAvailableListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/GLUtils/GLRenderer;->initOESTexture_2()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/camera/GLUtils/GLRenderer;


# direct methods
.method constructor <init>(Lcom/android/camera/GLUtils/GLRenderer;)V
    .locals 0

    .line 164
    iput-object p1, p0, Lcom/android/camera/GLUtils/GLRenderer$2;->this$0:Lcom/android/camera/GLUtils/GLRenderer;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onFrameAvailable(Landroid/graphics/SurfaceTexture;)V
    .locals 0

    .line 169
    iget-object p1, p0, Lcom/android/camera/GLUtils/GLRenderer$2;->this$0:Lcom/android/camera/GLUtils/GLRenderer;

    invoke-static {p1}, Lcom/android/camera/GLUtils/GLRenderer;->access$000(Lcom/android/camera/GLUtils/GLRenderer;)Lcom/android/camera/GLUtils/GLRenderer$RenderHandler;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 170
    iget-object p0, p0, Lcom/android/camera/GLUtils/GLRenderer$2;->this$0:Lcom/android/camera/GLUtils/GLRenderer;

    invoke-static {p0}, Lcom/android/camera/GLUtils/GLRenderer;->access$000(Lcom/android/camera/GLUtils/GLRenderer;)Lcom/android/camera/GLUtils/GLRenderer$RenderHandler;

    move-result-object p0

    const/4 p1, 0x2

    invoke-virtual {p0, p1}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    :cond_0
    return-void
.end method
