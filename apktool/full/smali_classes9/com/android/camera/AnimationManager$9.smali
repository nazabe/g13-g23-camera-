.class Lcom/android/camera/AnimationManager$9;
.super Ljava/lang/Object;
.source "AnimationManager.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/AnimationManager;->startCameraSwitchAnimInFloatWindow(Landroid/widget/ImageView;Landroid/graphics/Bitmap;IIILandroid/graphics/Point;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/camera/AnimationManager;

.field final synthetic val$imageView:Landroid/widget/ImageView;

.field final synthetic val$previewBlur:Landroid/graphics/Bitmap;

.field final synthetic val$previewMarginLeft:I

.field final synthetic val$previewMarginTop:I

.field final synthetic val$previewSize:Landroid/graphics/Point;


# direct methods
.method constructor <init>(Lcom/android/camera/AnimationManager;Landroid/widget/ImageView;Landroid/graphics/Bitmap;Landroid/graphics/Point;II)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 842
    iput-object p1, p0, Lcom/android/camera/AnimationManager$9;->this$0:Lcom/android/camera/AnimationManager;

    iput-object p2, p0, Lcom/android/camera/AnimationManager$9;->val$imageView:Landroid/widget/ImageView;

    iput-object p3, p0, Lcom/android/camera/AnimationManager$9;->val$previewBlur:Landroid/graphics/Bitmap;

    iput-object p4, p0, Lcom/android/camera/AnimationManager$9;->val$previewSize:Landroid/graphics/Point;

    iput p5, p0, Lcom/android/camera/AnimationManager$9;->val$previewMarginTop:I

    iput p6, p0, Lcom/android/camera/AnimationManager$9;->val$previewMarginLeft:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 845
    iget-object v0, p0, Lcom/android/camera/AnimationManager$9;->val$imageView:Landroid/widget/ImageView;

    iget-object v1, p0, Lcom/android/camera/AnimationManager$9;->val$previewBlur:Landroid/graphics/Bitmap;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 846
    iget-object v0, p0, Lcom/android/camera/AnimationManager$9;->this$0:Lcom/android/camera/AnimationManager;

    iget-object v1, p0, Lcom/android/camera/AnimationManager$9;->val$imageView:Landroid/widget/ImageView;

    invoke-virtual {v1}, Landroid/widget/ImageView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    check-cast v1, Landroid/widget/FrameLayout$LayoutParams;

    invoke-static {v0, v1}, Lcom/android/camera/AnimationManager;->access$702(Lcom/android/camera/AnimationManager;Landroid/widget/FrameLayout$LayoutParams;)Landroid/widget/FrameLayout$LayoutParams;

    .line 847
    iget-object v0, p0, Lcom/android/camera/AnimationManager$9;->this$0:Lcom/android/camera/AnimationManager;

    invoke-static {v0}, Lcom/android/camera/AnimationManager;->access$400(Lcom/android/camera/AnimationManager;)Lcom/android/camera/CameraActivity;

    move-result-object v0

    invoke-static {v0}, Lcom/android/camera/util/CameraUtil;->getDisplayRotationFromId0(Landroid/content/Context;)I

    move-result v0

    const/16 v1, 0x5a

    if-eq v0, v1, :cond_1

    const/16 v1, 0x10e

    if-ne v0, v1, :cond_0

    goto :goto_0

    .line 852
    :cond_0
    iget-object v0, p0, Lcom/android/camera/AnimationManager$9;->this$0:Lcom/android/camera/AnimationManager;

    invoke-static {v0}, Lcom/android/camera/AnimationManager;->access$700(Lcom/android/camera/AnimationManager;)Landroid/widget/FrameLayout$LayoutParams;

    move-result-object v0

    iget-object v1, p0, Lcom/android/camera/AnimationManager$9;->val$previewSize:Landroid/graphics/Point;

    iget v1, v1, Landroid/graphics/Point;->y:I

    iput v1, v0, Landroid/widget/FrameLayout$LayoutParams;->height:I

    .line 853
    iget-object v0, p0, Lcom/android/camera/AnimationManager$9;->this$0:Lcom/android/camera/AnimationManager;

    invoke-static {v0}, Lcom/android/camera/AnimationManager;->access$700(Lcom/android/camera/AnimationManager;)Landroid/widget/FrameLayout$LayoutParams;

    move-result-object v0

    iget-object v1, p0, Lcom/android/camera/AnimationManager$9;->val$previewSize:Landroid/graphics/Point;

    iget v1, v1, Landroid/graphics/Point;->x:I

    iput v1, v0, Landroid/widget/FrameLayout$LayoutParams;->width:I

    goto :goto_1

    .line 849
    :cond_1
    :goto_0
    iget-object v0, p0, Lcom/android/camera/AnimationManager$9;->this$0:Lcom/android/camera/AnimationManager;

    invoke-static {v0}, Lcom/android/camera/AnimationManager;->access$700(Lcom/android/camera/AnimationManager;)Landroid/widget/FrameLayout$LayoutParams;

    move-result-object v0

    iget-object v1, p0, Lcom/android/camera/AnimationManager$9;->val$previewSize:Landroid/graphics/Point;

    iget v1, v1, Landroid/graphics/Point;->x:I

    iput v1, v0, Landroid/widget/FrameLayout$LayoutParams;->height:I

    .line 850
    iget-object v0, p0, Lcom/android/camera/AnimationManager$9;->this$0:Lcom/android/camera/AnimationManager;

    invoke-static {v0}, Lcom/android/camera/AnimationManager;->access$700(Lcom/android/camera/AnimationManager;)Landroid/widget/FrameLayout$LayoutParams;

    move-result-object v0

    iget-object v1, p0, Lcom/android/camera/AnimationManager$9;->val$previewSize:Landroid/graphics/Point;

    iget v1, v1, Landroid/graphics/Point;->y:I

    iput v1, v0, Landroid/widget/FrameLayout$LayoutParams;->width:I

    .line 855
    :goto_1
    iget-object v0, p0, Lcom/android/camera/AnimationManager$9;->this$0:Lcom/android/camera/AnimationManager;

    invoke-static {v0}, Lcom/android/camera/AnimationManager;->access$700(Lcom/android/camera/AnimationManager;)Landroid/widget/FrameLayout$LayoutParams;

    move-result-object v0

    iget v1, p0, Lcom/android/camera/AnimationManager$9;->val$previewMarginTop:I

    iput v1, v0, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    .line 856
    iget-object v0, p0, Lcom/android/camera/AnimationManager$9;->this$0:Lcom/android/camera/AnimationManager;

    invoke-static {v0}, Lcom/android/camera/AnimationManager;->access$700(Lcom/android/camera/AnimationManager;)Landroid/widget/FrameLayout$LayoutParams;

    move-result-object v0

    iget v1, p0, Lcom/android/camera/AnimationManager$9;->val$previewMarginLeft:I

    iput v1, v0, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    .line 857
    iget-object v0, p0, Lcom/android/camera/AnimationManager$9;->val$imageView:Landroid/widget/ImageView;

    iget-object v1, p0, Lcom/android/camera/AnimationManager$9;->this$0:Lcom/android/camera/AnimationManager;

    invoke-static {v1}, Lcom/android/camera/AnimationManager;->access$700(Lcom/android/camera/AnimationManager;)Landroid/widget/FrameLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 858
    iget-object p0, p0, Lcom/android/camera/AnimationManager$9;->val$imageView:Landroid/widget/ImageView;

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Landroid/widget/ImageView;->setVisibility(I)V

    return-void
.end method
