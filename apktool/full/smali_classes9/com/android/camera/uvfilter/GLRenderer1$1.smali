.class Lcom/android/camera/uvfilter/GLRenderer1$1;
.super Landroid/os/Handler;
.source "GLRenderer1.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/uvfilter/GLRenderer1;->init(Landroid/view/TextureView;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/camera/uvfilter/GLRenderer1;


# direct methods
.method constructor <init>(Lcom/android/camera/uvfilter/GLRenderer1;Landroid/os/Looper;)V
    .locals 0

    .line 67
    iput-object p1, p0, Lcom/android/camera/uvfilter/GLRenderer1$1;->this$0:Lcom/android/camera/uvfilter/GLRenderer1;

    invoke-direct {p0, p2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .locals 1

    .line 71
    iget p1, p1, Landroid/os/Message;->what:I

    const/4 v0, 0x1

    if-eq p1, v0, :cond_2

    const/4 v0, 0x2

    if-eq p1, v0, :cond_1

    const/4 v0, 0x3

    if-eq p1, v0, :cond_0

    return-void

    .line 84
    :cond_0
    iget-object p0, p0, Lcom/android/camera/uvfilter/GLRenderer1$1;->this$0:Lcom/android/camera/uvfilter/GLRenderer1;

    invoke-virtual {p0}, Lcom/android/camera/uvfilter/GLRenderer1;->destroyEGL()V

    return-void

    .line 81
    :cond_1
    iget-object p0, p0, Lcom/android/camera/uvfilter/GLRenderer1$1;->this$0:Lcom/android/camera/uvfilter/GLRenderer1;

    invoke-static {p0}, Lcom/android/camera/uvfilter/GLRenderer1;->access$200(Lcom/android/camera/uvfilter/GLRenderer1;)V

    return-void

    .line 76
    :cond_2
    iget-object p1, p0, Lcom/android/camera/uvfilter/GLRenderer1$1;->this$0:Lcom/android/camera/uvfilter/GLRenderer1;

    invoke-static {p1}, Lcom/android/camera/uvfilter/GLRenderer1;->access$000(Lcom/android/camera/uvfilter/GLRenderer1;)V

    .line 77
    iget-object p1, p0, Lcom/android/camera/uvfilter/GLRenderer1$1;->this$0:Lcom/android/camera/uvfilter/GLRenderer1;

    new-instance v0, Lcom/android/camera/uvfilter/GPUImageRenderer;

    invoke-direct {v0}, Lcom/android/camera/uvfilter/GPUImageRenderer;-><init>()V

    invoke-static {p1, v0}, Lcom/android/camera/uvfilter/GLRenderer1;->access$102(Lcom/android/camera/uvfilter/GLRenderer1;Lcom/android/camera/uvfilter/GPUImageRenderer;)Lcom/android/camera/uvfilter/GPUImageRenderer;

    .line 78
    iget-object p0, p0, Lcom/android/camera/uvfilter/GLRenderer1$1;->this$0:Lcom/android/camera/uvfilter/GLRenderer1;

    invoke-static {p0}, Lcom/android/camera/uvfilter/GLRenderer1;->access$100(Lcom/android/camera/uvfilter/GLRenderer1;)Lcom/android/camera/uvfilter/GPUImageRenderer;

    move-result-object p0

    const/16 p1, 0x64

    invoke-virtual {p0, p1}, Lcom/android/camera/uvfilter/GPUImageRenderer;->setFilterId(I)V

    return-void
.end method
