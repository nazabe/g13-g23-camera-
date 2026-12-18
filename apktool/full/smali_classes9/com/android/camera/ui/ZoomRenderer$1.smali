.class Lcom/android/camera/ui/ZoomRenderer$1;
.super Ljava/lang/Object;
.source "ZoomRenderer.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/ui/ZoomRenderer;-><init>(Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/camera/ui/ZoomRenderer;


# direct methods
.method constructor <init>(Lcom/android/camera/ui/ZoomRenderer;)V
    .locals 0

    .line 83
    iput-object p1, p0, Lcom/android/camera/ui/ZoomRenderer$1;->this$0:Lcom/android/camera/ui/ZoomRenderer;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 85
    iget-object v0, p0, Lcom/android/camera/ui/ZoomRenderer$1;->this$0:Lcom/android/camera/ui/ZoomRenderer;

    new-instance v1, Landroid/view/ScaleGestureDetector;

    iget-object v2, p0, Lcom/android/camera/ui/ZoomRenderer$1;->this$0:Lcom/android/camera/ui/ZoomRenderer;

    invoke-static {v2}, Lcom/android/camera/ui/ZoomRenderer;->access$100(Lcom/android/camera/ui/ZoomRenderer;)Landroid/content/Context;

    move-result-object v2

    iget-object p0, p0, Lcom/android/camera/ui/ZoomRenderer$1;->this$0:Lcom/android/camera/ui/ZoomRenderer;

    invoke-direct {v1, v2, p0}, Landroid/view/ScaleGestureDetector;-><init>(Landroid/content/Context;Landroid/view/ScaleGestureDetector$OnScaleGestureListener;)V

    invoke-static {v0, v1}, Lcom/android/camera/ui/ZoomRenderer;->access$002(Lcom/android/camera/ui/ZoomRenderer;Landroid/view/ScaleGestureDetector;)Landroid/view/ScaleGestureDetector;

    return-void
.end method
