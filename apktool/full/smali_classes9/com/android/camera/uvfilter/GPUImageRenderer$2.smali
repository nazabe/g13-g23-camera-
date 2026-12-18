.class Lcom/android/camera/uvfilter/GPUImageRenderer$2;
.super Ljava/lang/Object;
.source "GPUImageRenderer.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/uvfilter/GPUImageRenderer;->setFilterId(I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/camera/uvfilter/GPUImageRenderer;

.field final synthetic val$id:I


# direct methods
.method constructor <init>(Lcom/android/camera/uvfilter/GPUImageRenderer;I)V
    .locals 0

    .line 70
    iput-object p1, p0, Lcom/android/camera/uvfilter/GPUImageRenderer$2;->this$0:Lcom/android/camera/uvfilter/GPUImageRenderer;

    iput p2, p0, Lcom/android/camera/uvfilter/GPUImageRenderer$2;->val$id:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    .line 72
    iget v0, p0, Lcom/android/camera/uvfilter/GPUImageRenderer$2;->val$id:I

    iget-object v1, p0, Lcom/android/camera/uvfilter/GPUImageRenderer$2;->this$0:Lcom/android/camera/uvfilter/GPUImageRenderer;

    invoke-static {v1}, Lcom/android/camera/uvfilter/GPUImageRenderer;->access$300(Lcom/android/camera/uvfilter/GPUImageRenderer;)I

    move-result v1

    if-eq v0, v1, :cond_3

    .line 73
    iget-object v0, p0, Lcom/android/camera/uvfilter/GPUImageRenderer$2;->this$0:Lcom/android/camera/uvfilter/GPUImageRenderer;

    invoke-static {v0}, Lcom/android/camera/uvfilter/GPUImageRenderer;->access$000(Lcom/android/camera/uvfilter/GPUImageRenderer;)Lcom/android/camera/uvfilter/filters/GPUImageFilter;

    move-result-object v0

    .line 74
    iget v1, p0, Lcom/android/camera/uvfilter/GPUImageRenderer$2;->val$id:I

    if-ltz v1, :cond_0

    const/16 v2, 0x64

    if-ge v1, v2, :cond_0

    .line 75
    iget-object v1, p0, Lcom/android/camera/uvfilter/GPUImageRenderer$2;->this$0:Lcom/android/camera/uvfilter/GPUImageRenderer;

    invoke-static {v1}, Lcom/android/camera/uvfilter/GPUImageRenderer;->access$400(Lcom/android/camera/uvfilter/GPUImageRenderer;)Lcom/android/camera/uvfilter/filters/ShaderUtil;

    move-result-object v1

    if-eqz v1, :cond_1

    .line 76
    iget-object v1, p0, Lcom/android/camera/uvfilter/GPUImageRenderer$2;->this$0:Lcom/android/camera/uvfilter/GPUImageRenderer;

    new-instance v2, Lcom/android/camera/uvfilter/filters/GPUImageOESFilter;

    invoke-static {v1}, Lcom/android/camera/uvfilter/GPUImageRenderer;->access$400(Lcom/android/camera/uvfilter/GPUImageRenderer;)Lcom/android/camera/uvfilter/filters/ShaderUtil;

    move-result-object v3

    iget-object v3, v3, Lcom/android/camera/uvfilter/filters/ShaderUtil;->shaderList:[Ljava/lang/String;

    iget v4, p0, Lcom/android/camera/uvfilter/GPUImageRenderer$2;->val$id:I

    aget-object v3, v3, v4

    const-string v4, "attribute vec4 position;\nattribute vec4 inputTextureCoordinate;\n \nvarying vec2 textureCoordinate;\nuniform mat4 matrix;\nuniform mat4 positionMatrix;\n \nvoid main()\n{\n    gl_Position = positionMatrix*position;\n    textureCoordinate = (matrix*inputTextureCoordinate).xy;\n}"

    invoke-direct {v2, v4, v3}, Lcom/android/camera/uvfilter/filters/GPUImageOESFilter;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {v1, v2}, Lcom/android/camera/uvfilter/GPUImageRenderer;->access$002(Lcom/android/camera/uvfilter/GPUImageRenderer;Lcom/android/camera/uvfilter/filters/GPUImageFilter;)Lcom/android/camera/uvfilter/filters/GPUImageFilter;

    goto :goto_0

    .line 78
    :cond_0
    iget-object v1, p0, Lcom/android/camera/uvfilter/GPUImageRenderer$2;->this$0:Lcom/android/camera/uvfilter/GPUImageRenderer;

    new-instance v2, Lcom/android/camera/uvfilter/filters/GPUImageOESFilter;

    invoke-direct {v2}, Lcom/android/camera/uvfilter/filters/GPUImageOESFilter;-><init>()V

    invoke-static {v1, v2}, Lcom/android/camera/uvfilter/GPUImageRenderer;->access$002(Lcom/android/camera/uvfilter/GPUImageRenderer;Lcom/android/camera/uvfilter/filters/GPUImageFilter;)Lcom/android/camera/uvfilter/filters/GPUImageFilter;

    :cond_1
    :goto_0
    if-eqz v0, :cond_2

    .line 81
    invoke-virtual {v0}, Lcom/android/camera/uvfilter/filters/GPUImageFilter;->destroy()V

    .line 83
    :cond_2
    iget-object v0, p0, Lcom/android/camera/uvfilter/GPUImageRenderer$2;->this$0:Lcom/android/camera/uvfilter/GPUImageRenderer;

    invoke-static {v0}, Lcom/android/camera/uvfilter/GPUImageRenderer;->access$000(Lcom/android/camera/uvfilter/GPUImageRenderer;)Lcom/android/camera/uvfilter/filters/GPUImageFilter;

    move-result-object v0

    if-eqz v0, :cond_3

    .line 84
    iget-object v0, p0, Lcom/android/camera/uvfilter/GPUImageRenderer$2;->this$0:Lcom/android/camera/uvfilter/GPUImageRenderer;

    invoke-static {v0}, Lcom/android/camera/uvfilter/GPUImageRenderer;->access$000(Lcom/android/camera/uvfilter/GPUImageRenderer;)Lcom/android/camera/uvfilter/filters/GPUImageFilter;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/uvfilter/filters/GPUImageFilter;->init()V

    .line 85
    iget-object v0, p0, Lcom/android/camera/uvfilter/GPUImageRenderer$2;->this$0:Lcom/android/camera/uvfilter/GPUImageRenderer;

    invoke-static {v0}, Lcom/android/camera/uvfilter/GPUImageRenderer;->access$000(Lcom/android/camera/uvfilter/GPUImageRenderer;)Lcom/android/camera/uvfilter/filters/GPUImageFilter;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/uvfilter/filters/GPUImageFilter;->getProgram()I

    move-result v0

    invoke-static {v0}, Landroid/opengl/GLES20;->glUseProgram(I)V

    .line 86
    iget-object v0, p0, Lcom/android/camera/uvfilter/GPUImageRenderer$2;->this$0:Lcom/android/camera/uvfilter/GPUImageRenderer;

    invoke-static {v0}, Lcom/android/camera/uvfilter/GPUImageRenderer;->access$000(Lcom/android/camera/uvfilter/GPUImageRenderer;)Lcom/android/camera/uvfilter/filters/GPUImageFilter;

    move-result-object v0

    iget-object v1, p0, Lcom/android/camera/uvfilter/GPUImageRenderer$2;->this$0:Lcom/android/camera/uvfilter/GPUImageRenderer;

    invoke-static {v1}, Lcom/android/camera/uvfilter/GPUImageRenderer;->access$100(Lcom/android/camera/uvfilter/GPUImageRenderer;)I

    move-result v1

    iget-object v2, p0, Lcom/android/camera/uvfilter/GPUImageRenderer$2;->this$0:Lcom/android/camera/uvfilter/GPUImageRenderer;

    invoke-static {v2}, Lcom/android/camera/uvfilter/GPUImageRenderer;->access$200(Lcom/android/camera/uvfilter/GPUImageRenderer;)I

    move-result v2

    invoke-virtual {v0, v1, v2}, Lcom/android/camera/uvfilter/filters/GPUImageFilter;->onOutputSizeChanged(II)V

    .line 87
    iget-object v0, p0, Lcom/android/camera/uvfilter/GPUImageRenderer$2;->this$0:Lcom/android/camera/uvfilter/GPUImageRenderer;

    iget p0, p0, Lcom/android/camera/uvfilter/GPUImageRenderer$2;->val$id:I

    invoke-static {v0, p0}, Lcom/android/camera/uvfilter/GPUImageRenderer;->access$302(Lcom/android/camera/uvfilter/GPUImageRenderer;I)I

    :cond_3
    return-void
.end method
