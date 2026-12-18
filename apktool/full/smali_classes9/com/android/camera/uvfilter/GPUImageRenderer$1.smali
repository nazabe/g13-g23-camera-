.class Lcom/android/camera/uvfilter/GPUImageRenderer$1;
.super Ljava/lang/Object;
.source "GPUImageRenderer.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/uvfilter/GPUImageRenderer;->setFilter(Lcom/android/camera/uvfilter/filters/GPUImageFilter;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/camera/uvfilter/GPUImageRenderer;

.field final synthetic val$filter:Lcom/android/camera/uvfilter/filters/GPUImageFilter;


# direct methods
.method constructor <init>(Lcom/android/camera/uvfilter/GPUImageRenderer;Lcom/android/camera/uvfilter/filters/GPUImageFilter;)V
    .locals 0

    .line 52
    iput-object p1, p0, Lcom/android/camera/uvfilter/GPUImageRenderer$1;->this$0:Lcom/android/camera/uvfilter/GPUImageRenderer;

    iput-object p2, p0, Lcom/android/camera/uvfilter/GPUImageRenderer$1;->val$filter:Lcom/android/camera/uvfilter/filters/GPUImageFilter;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 54
    iget-object v0, p0, Lcom/android/camera/uvfilter/GPUImageRenderer$1;->this$0:Lcom/android/camera/uvfilter/GPUImageRenderer;

    invoke-static {v0}, Lcom/android/camera/uvfilter/GPUImageRenderer;->access$000(Lcom/android/camera/uvfilter/GPUImageRenderer;)Lcom/android/camera/uvfilter/filters/GPUImageFilter;

    move-result-object v0

    .line 55
    iget-object v1, p0, Lcom/android/camera/uvfilter/GPUImageRenderer$1;->this$0:Lcom/android/camera/uvfilter/GPUImageRenderer;

    iget-object v2, p0, Lcom/android/camera/uvfilter/GPUImageRenderer$1;->val$filter:Lcom/android/camera/uvfilter/filters/GPUImageFilter;

    invoke-static {v1, v2}, Lcom/android/camera/uvfilter/GPUImageRenderer;->access$002(Lcom/android/camera/uvfilter/GPUImageRenderer;Lcom/android/camera/uvfilter/filters/GPUImageFilter;)Lcom/android/camera/uvfilter/filters/GPUImageFilter;

    if-eqz v0, :cond_0

    .line 57
    invoke-virtual {v0}, Lcom/android/camera/uvfilter/filters/GPUImageFilter;->destroy()V

    .line 59
    :cond_0
    iget-object v0, p0, Lcom/android/camera/uvfilter/GPUImageRenderer$1;->this$0:Lcom/android/camera/uvfilter/GPUImageRenderer;

    invoke-static {v0}, Lcom/android/camera/uvfilter/GPUImageRenderer;->access$000(Lcom/android/camera/uvfilter/GPUImageRenderer;)Lcom/android/camera/uvfilter/filters/GPUImageFilter;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/uvfilter/filters/GPUImageFilter;->init()V

    .line 60
    iget-object v0, p0, Lcom/android/camera/uvfilter/GPUImageRenderer$1;->this$0:Lcom/android/camera/uvfilter/GPUImageRenderer;

    invoke-static {v0}, Lcom/android/camera/uvfilter/GPUImageRenderer;->access$000(Lcom/android/camera/uvfilter/GPUImageRenderer;)Lcom/android/camera/uvfilter/filters/GPUImageFilter;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/uvfilter/filters/GPUImageFilter;->getProgram()I

    move-result v0

    invoke-static {v0}, Landroid/opengl/GLES20;->glUseProgram(I)V

    .line 61
    iget-object v0, p0, Lcom/android/camera/uvfilter/GPUImageRenderer$1;->this$0:Lcom/android/camera/uvfilter/GPUImageRenderer;

    invoke-static {v0}, Lcom/android/camera/uvfilter/GPUImageRenderer;->access$000(Lcom/android/camera/uvfilter/GPUImageRenderer;)Lcom/android/camera/uvfilter/filters/GPUImageFilter;

    move-result-object v0

    iget-object v1, p0, Lcom/android/camera/uvfilter/GPUImageRenderer$1;->this$0:Lcom/android/camera/uvfilter/GPUImageRenderer;

    invoke-static {v1}, Lcom/android/camera/uvfilter/GPUImageRenderer;->access$100(Lcom/android/camera/uvfilter/GPUImageRenderer;)I

    move-result v1

    iget-object p0, p0, Lcom/android/camera/uvfilter/GPUImageRenderer$1;->this$0:Lcom/android/camera/uvfilter/GPUImageRenderer;

    invoke-static {p0}, Lcom/android/camera/uvfilter/GPUImageRenderer;->access$200(Lcom/android/camera/uvfilter/GPUImageRenderer;)I

    move-result p0

    invoke-virtual {v0, v1, p0}, Lcom/android/camera/uvfilter/filters/GPUImageFilter;->onOutputSizeChanged(II)V

    return-void
.end method
