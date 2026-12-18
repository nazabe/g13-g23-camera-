.class Lcom/android/camera/PreviewGestures$2;
.super Ljava/lang/Object;
.source "PreviewGestures.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/PreviewGestures;-><init>(Lcom/android/camera/CameraActivity;Lcom/android/camera/PreviewGestures$SingleTapListener;Lcom/android/camera/ui/ZoomRenderer;Lcom/android/camera/ui/PieRenderer;Lcom/android/camera/ui/TrackingFocusRenderer;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/camera/PreviewGestures;

.field final synthetic val$ctx:Lcom/android/camera/CameraActivity;


# direct methods
.method constructor <init>(Lcom/android/camera/PreviewGestures;Lcom/android/camera/CameraActivity;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 198
    iput-object p1, p0, Lcom/android/camera/PreviewGestures$2;->this$0:Lcom/android/camera/PreviewGestures;

    iput-object p2, p0, Lcom/android/camera/PreviewGestures$2;->val$ctx:Lcom/android/camera/CameraActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 200
    iget-object v0, p0, Lcom/android/camera/PreviewGestures$2;->this$0:Lcom/android/camera/PreviewGestures;

    new-instance v1, Landroid/view/ScaleGestureDetector;

    iget-object v2, p0, Lcom/android/camera/PreviewGestures$2;->val$ctx:Lcom/android/camera/CameraActivity;

    iget-object v3, p0, Lcom/android/camera/PreviewGestures$2;->this$0:Lcom/android/camera/PreviewGestures;

    invoke-direct {v1, v2, v3}, Landroid/view/ScaleGestureDetector;-><init>(Landroid/content/Context;Landroid/view/ScaleGestureDetector$OnScaleGestureListener;)V

    invoke-static {v0, v1}, Lcom/android/camera/PreviewGestures;->access$802(Lcom/android/camera/PreviewGestures;Landroid/view/ScaleGestureDetector;)Landroid/view/ScaleGestureDetector;

    .line 201
    iget-object v0, p0, Lcom/android/camera/PreviewGestures$2;->this$0:Lcom/android/camera/PreviewGestures;

    new-instance v1, Landroid/view/GestureDetector;

    iget-object p0, p0, Lcom/android/camera/PreviewGestures$2;->this$0:Lcom/android/camera/PreviewGestures;

    invoke-static {p0}, Lcom/android/camera/PreviewGestures;->access$1000(Lcom/android/camera/PreviewGestures;)Landroid/view/GestureDetector$SimpleOnGestureListener;

    move-result-object p0

    invoke-direct {v1, p0}, Landroid/view/GestureDetector;-><init>(Landroid/view/GestureDetector$OnGestureListener;)V

    invoke-static {v0, v1}, Lcom/android/camera/PreviewGestures;->access$902(Lcom/android/camera/PreviewGestures;Landroid/view/GestureDetector;)Landroid/view/GestureDetector;

    return-void
.end method
