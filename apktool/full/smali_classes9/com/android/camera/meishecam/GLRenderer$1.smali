.class Lcom/android/camera/meishecam/GLRenderer$1;
.super Ljava/lang/Object;
.source "GLRenderer.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/meishecam/GLRenderer;->uninitGLPreview(I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/camera/meishecam/GLRenderer;

.field final synthetic val$currentEffectIndex:I


# direct methods
.method constructor <init>(Lcom/android/camera/meishecam/GLRenderer;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 500
    iput-object p1, p0, Lcom/android/camera/meishecam/GLRenderer$1;->this$0:Lcom/android/camera/meishecam/GLRenderer;

    iput p2, p0, Lcom/android/camera/meishecam/GLRenderer$1;->val$currentEffectIndex:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 503
    iget-object v0, p0, Lcom/android/camera/meishecam/GLRenderer$1;->this$0:Lcom/android/camera/meishecam/GLRenderer;

    invoke-static {v0}, Lcom/android/camera/meishecam/GLRenderer;->access$000(Lcom/android/camera/meishecam/GLRenderer;)Lcom/android/camera/meishecam/EffectRenderCoreWrapper;

    move-result-object v0

    iget p0, p0, Lcom/android/camera/meishecam/GLRenderer$1;->val$currentEffectIndex:I

    invoke-virtual {v0, p0}, Lcom/android/camera/meishecam/EffectRenderCoreWrapper;->uninitPreview(I)V

    return-void
.end method
