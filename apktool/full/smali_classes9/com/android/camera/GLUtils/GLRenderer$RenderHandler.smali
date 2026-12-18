.class Lcom/android/camera/GLUtils/GLRenderer$RenderHandler;
.super Landroid/os/Handler;
.source "GLRenderer.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/camera/GLUtils/GLRenderer;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "RenderHandler"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/camera/GLUtils/GLRenderer;


# direct methods
.method public constructor <init>(Lcom/android/camera/GLUtils/GLRenderer;Landroid/os/Looper;)V
    .locals 0

    .line 84
    iput-object p1, p0, Lcom/android/camera/GLUtils/GLRenderer$RenderHandler;->this$0:Lcom/android/camera/GLUtils/GLRenderer;

    .line 85
    invoke-direct {p0, p2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .locals 1

    .line 89
    iget v0, p1, Landroid/os/Message;->arg1:I

    .line 90
    iget p1, p1, Landroid/os/Message;->what:I

    const/4 v0, 0x1

    if-eq p1, v0, :cond_2

    const/4 v0, 0x2

    if-eq p1, v0, :cond_1

    const/4 v0, 0x3

    if-eq p1, v0, :cond_0

    return-void

    .line 100
    :cond_0
    iget-object p0, p0, Lcom/android/camera/GLUtils/GLRenderer$RenderHandler;->this$0:Lcom/android/camera/GLUtils/GLRenderer;

    invoke-virtual {p0}, Lcom/android/camera/GLUtils/GLRenderer;->destroyEGL()V

    goto :goto_0

    .line 97
    :cond_1
    iget-object p0, p0, Lcom/android/camera/GLUtils/GLRenderer$RenderHandler;->this$0:Lcom/android/camera/GLUtils/GLRenderer;

    invoke-virtual {p0}, Lcom/android/camera/GLUtils/GLRenderer;->drawFrame()V

    goto :goto_0

    .line 92
    :cond_2
    iget-object p1, p0, Lcom/android/camera/GLUtils/GLRenderer$RenderHandler;->this$0:Lcom/android/camera/GLUtils/GLRenderer;

    invoke-virtual {p1}, Lcom/android/camera/GLUtils/GLRenderer;->initEGL()V

    .line 93
    iget-object p1, p0, Lcom/android/camera/GLUtils/GLRenderer$RenderHandler;->this$0:Lcom/android/camera/GLUtils/GLRenderer;

    invoke-virtual {p1}, Lcom/android/camera/GLUtils/GLRenderer;->initOESTextures()V

    .line 94
    iget-object p0, p0, Lcom/android/camera/GLUtils/GLRenderer$RenderHandler;->this$0:Lcom/android/camera/GLUtils/GLRenderer;

    invoke-virtual {p0}, Lcom/android/camera/GLUtils/GLRenderer;->initFilter()V

    :goto_0
    return-void
.end method
