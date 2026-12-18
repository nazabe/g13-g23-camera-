.class Lcom/android/camera/CaptureUI$47;
.super Ljava/lang/Object;
.source "CaptureUI.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/CaptureUI;->reInitNavigation()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/camera/CaptureUI;

.field final synthetic val$shutterButtonSize:I

.field final synthetic val$thumbnailSize:I


# direct methods
.method constructor <init>(Lcom/android/camera/CaptureUI;II)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 2804
    iput-object p1, p0, Lcom/android/camera/CaptureUI$47;->this$0:Lcom/android/camera/CaptureUI;

    iput p2, p0, Lcom/android/camera/CaptureUI$47;->val$shutterButtonSize:I

    iput p3, p0, Lcom/android/camera/CaptureUI$47;->val$thumbnailSize:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 2807
    iget-object v0, p0, Lcom/android/camera/CaptureUI$47;->this$0:Lcom/android/camera/CaptureUI;

    invoke-static {v0}, Lcom/android/camera/CaptureUI;->access$2300(Lcom/android/camera/CaptureUI;)Lcom/android/camera/ShutterButton;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 2808
    iget-object v0, p0, Lcom/android/camera/CaptureUI$47;->this$0:Lcom/android/camera/CaptureUI;

    invoke-static {v0}, Lcom/android/camera/CaptureUI;->access$2300(Lcom/android/camera/CaptureUI;)Lcom/android/camera/ShutterButton;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/ImageView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/widget/FrameLayout$LayoutParams;

    .line 2809
    iget v1, p0, Lcom/android/camera/CaptureUI$47;->val$shutterButtonSize:I

    iput v1, v0, Landroid/widget/FrameLayout$LayoutParams;->bottomMargin:I

    .line 2810
    iget-object v1, p0, Lcom/android/camera/CaptureUI$47;->this$0:Lcom/android/camera/CaptureUI;

    invoke-static {v1}, Lcom/android/camera/CaptureUI;->access$2300(Lcom/android/camera/CaptureUI;)Lcom/android/camera/ShutterButton;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/widget/ImageView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 2812
    :cond_0
    iget-object v0, p0, Lcom/android/camera/CaptureUI$47;->this$0:Lcom/android/camera/CaptureUI;

    invoke-static {v0}, Lcom/android/camera/CaptureUI;->access$1300(Lcom/android/camera/CaptureUI;)Lcom/android/camera/ui/RotateImageView;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 2813
    iget-object v0, p0, Lcom/android/camera/CaptureUI$47;->this$0:Lcom/android/camera/CaptureUI;

    invoke-static {v0}, Lcom/android/camera/CaptureUI;->access$1300(Lcom/android/camera/CaptureUI;)Lcom/android/camera/ui/RotateImageView;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/ImageView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/widget/FrameLayout$LayoutParams;

    .line 2814
    iget v1, p0, Lcom/android/camera/CaptureUI$47;->val$thumbnailSize:I

    iput v1, v0, Landroid/widget/FrameLayout$LayoutParams;->bottomMargin:I

    .line 2815
    iget-object v1, p0, Lcom/android/camera/CaptureUI$47;->this$0:Lcom/android/camera/CaptureUI;

    invoke-static {v1}, Lcom/android/camera/CaptureUI;->access$1300(Lcom/android/camera/CaptureUI;)Lcom/android/camera/ui/RotateImageView;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/widget/ImageView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 2817
    :cond_1
    iget-object v0, p0, Lcom/android/camera/CaptureUI$47;->this$0:Lcom/android/camera/CaptureUI;

    invoke-static {v0}, Lcom/android/camera/CaptureUI;->access$1600(Lcom/android/camera/CaptureUI;)Lcom/android/camera/ui/ThumbnailImageView;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 2818
    iget-object v0, p0, Lcom/android/camera/CaptureUI$47;->this$0:Lcom/android/camera/CaptureUI;

    invoke-static {v0}, Lcom/android/camera/CaptureUI;->access$1600(Lcom/android/camera/CaptureUI;)Lcom/android/camera/ui/ThumbnailImageView;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/ImageView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/widget/FrameLayout$LayoutParams;

    .line 2819
    iget v1, p0, Lcom/android/camera/CaptureUI$47;->val$thumbnailSize:I

    iput v1, v0, Landroid/widget/FrameLayout$LayoutParams;->bottomMargin:I

    .line 2820
    iget-object v1, p0, Lcom/android/camera/CaptureUI$47;->this$0:Lcom/android/camera/CaptureUI;

    invoke-static {v1}, Lcom/android/camera/CaptureUI;->access$1600(Lcom/android/camera/CaptureUI;)Lcom/android/camera/ui/ThumbnailImageView;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/widget/ImageView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 2822
    :cond_2
    iget-object v0, p0, Lcom/android/camera/CaptureUI$47;->this$0:Lcom/android/camera/CaptureUI;

    invoke-static {v0}, Lcom/android/camera/CaptureUI;->access$2500(Lcom/android/camera/CaptureUI;)Landroid/widget/ImageView;

    move-result-object v0

    if-eqz v0, :cond_3

    .line 2823
    iget-object v0, p0, Lcom/android/camera/CaptureUI$47;->this$0:Lcom/android/camera/CaptureUI;

    invoke-static {v0}, Lcom/android/camera/CaptureUI;->access$2500(Lcom/android/camera/CaptureUI;)Landroid/widget/ImageView;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/ImageView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/widget/FrameLayout$LayoutParams;

    .line 2824
    iget v1, p0, Lcom/android/camera/CaptureUI$47;->val$shutterButtonSize:I

    iput v1, v0, Landroid/widget/FrameLayout$LayoutParams;->bottomMargin:I

    .line 2825
    iget-object v1, p0, Lcom/android/camera/CaptureUI$47;->this$0:Lcom/android/camera/CaptureUI;

    invoke-static {v1}, Lcom/android/camera/CaptureUI;->access$2500(Lcom/android/camera/CaptureUI;)Landroid/widget/ImageView;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/widget/ImageView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 2827
    :cond_3
    iget-object v0, p0, Lcom/android/camera/CaptureUI$47;->this$0:Lcom/android/camera/CaptureUI;

    invoke-static {v0}, Lcom/android/camera/CaptureUI;->access$2600(Lcom/android/camera/CaptureUI;)Landroid/view/View;

    move-result-object v0

    const v1, 0x7f0903ad

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/FrameLayout;

    if-eqz v0, :cond_4

    .line 2829
    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    check-cast v1, Landroid/widget/FrameLayout$LayoutParams;

    .line 2830
    iget p0, p0, Lcom/android/camera/CaptureUI$47;->val$shutterButtonSize:I

    iput p0, v1, Landroid/widget/FrameLayout$LayoutParams;->bottomMargin:I

    .line 2831
    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    :cond_4
    return-void
.end method
