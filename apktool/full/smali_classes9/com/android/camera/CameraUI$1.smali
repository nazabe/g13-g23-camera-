.class Lcom/android/camera/CameraUI$1;
.super Ljava/lang/Object;
.source "CameraUI.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/CameraUI;->fitTopBarMenu(Landroid/view/View;F)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/camera/CameraUI;

.field final synthetic val$icon:Landroid/view/View;

.field final synthetic val$position:F


# direct methods
.method constructor <init>(Lcom/android/camera/CameraUI;Landroid/view/View;F)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 91
    iput-object p1, p0, Lcom/android/camera/CameraUI$1;->this$0:Lcom/android/camera/CameraUI;

    iput-object p2, p0, Lcom/android/camera/CameraUI$1;->val$icon:Landroid/view/View;

    iput p3, p0, Lcom/android/camera/CameraUI$1;->val$position:F

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 94
    iget-object v0, p0, Lcom/android/camera/CameraUI$1;->this$0:Lcom/android/camera/CameraUI;

    invoke-static {v0}, Lcom/android/camera/CameraUI;->access$000(Lcom/android/camera/CameraUI;)Landroid/widget/FrameLayout;

    move-result-object v0

    iget-object v1, p0, Lcom/android/camera/CameraUI$1;->val$icon:Landroid/view/View;

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V

    .line 95
    iget-object v0, p0, Lcom/android/camera/CameraUI$1;->val$icon:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    iget-object v1, p0, Lcom/android/camera/CameraUI$1;->this$0:Lcom/android/camera/CameraUI;

    .line 96
    invoke-static {v1}, Lcom/android/camera/CameraUI;->access$100(Lcom/android/camera/CameraUI;)Lcom/android/camera/CameraActivity;

    move-result-object v1

    invoke-virtual {v1}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f070091

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v1

    iput v1, v0, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 97
    iget-object v0, p0, Lcom/android/camera/CameraUI$1;->val$icon:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    iget-object v1, p0, Lcom/android/camera/CameraUI$1;->this$0:Lcom/android/camera/CameraUI;

    .line 98
    invoke-static {v1}, Lcom/android/camera/CameraUI;->access$100(Lcom/android/camera/CameraUI;)Lcom/android/camera/CameraActivity;

    move-result-object v1

    invoke-virtual {v1}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v1

    iput v1, v0, Landroid/view/ViewGroup$LayoutParams;->width:I

    .line 99
    iget-object v0, p0, Lcom/android/camera/CameraUI$1;->val$icon:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 100
    iget-object v0, p0, Lcom/android/camera/CameraUI$1;->val$icon:Landroid/view/View;

    iget-object v1, p0, Lcom/android/camera/CameraUI$1;->this$0:Lcom/android/camera/CameraUI;

    invoke-static {v1}, Lcom/android/camera/CameraUI;->access$200(Lcom/android/camera/CameraUI;)F

    move-result v1

    iget v2, p0, Lcom/android/camera/CameraUI$1;->val$position:F

    mul-float/2addr v1, v2

    iget-object v2, p0, Lcom/android/camera/CameraUI$1;->this$0:Lcom/android/camera/CameraUI;

    invoke-static {v2}, Lcom/android/camera/CameraUI;->access$300(Lcom/android/camera/CameraUI;)F

    move-result v2

    mul-float/2addr v1, v2

    iget-object v2, p0, Lcom/android/camera/CameraUI$1;->this$0:Lcom/android/camera/CameraUI;

    invoke-static {v2}, Lcom/android/camera/CameraUI;->access$400(Lcom/android/camera/CameraUI;)F

    move-result v2

    iget-object v3, p0, Lcom/android/camera/CameraUI$1;->this$0:Lcom/android/camera/CameraUI;

    invoke-static {v3}, Lcom/android/camera/CameraUI;->access$300(Lcom/android/camera/CameraUI;)F

    move-result v3

    mul-float/2addr v2, v3

    add-float/2addr v1, v2

    invoke-virtual {v0, v1}, Landroid/view/View;->setX(F)V

    .line 101
    iget-object v0, p0, Lcom/android/camera/CameraUI$1;->val$icon:Landroid/view/View;

    instance-of v0, v0, Lcom/android/camera/ui/FlashSwitcher;

    if-eqz v0, :cond_0

    .line 102
    iget-object v0, p0, Lcom/android/camera/CameraUI$1;->this$0:Lcom/android/camera/CameraUI;

    invoke-static {v0}, Lcom/android/camera/CameraUI;->access$200(Lcom/android/camera/CameraUI;)F

    move-result v1

    iget v2, p0, Lcom/android/camera/CameraUI$1;->val$position:F

    mul-float/2addr v1, v2

    iget-object v2, p0, Lcom/android/camera/CameraUI$1;->this$0:Lcom/android/camera/CameraUI;

    invoke-static {v2}, Lcom/android/camera/CameraUI;->access$300(Lcom/android/camera/CameraUI;)F

    move-result v2

    mul-float/2addr v1, v2

    iget-object v2, p0, Lcom/android/camera/CameraUI$1;->this$0:Lcom/android/camera/CameraUI;

    invoke-static {v2}, Lcom/android/camera/CameraUI;->access$400(Lcom/android/camera/CameraUI;)F

    move-result v2

    iget-object v3, p0, Lcom/android/camera/CameraUI$1;->this$0:Lcom/android/camera/CameraUI;

    invoke-static {v3}, Lcom/android/camera/CameraUI;->access$300(Lcom/android/camera/CameraUI;)F

    move-result v3

    mul-float/2addr v2, v3

    add-float/2addr v1, v2

    invoke-static {v0, v1}, Lcom/android/camera/CameraUI;->access$502(Lcom/android/camera/CameraUI;F)F

    .line 104
    :cond_0
    iget-object v0, p0, Lcom/android/camera/CameraUI$1;->val$icon:Landroid/view/View;

    instance-of v0, v0, Lcom/android/camera/ui/HDRSwitcher;

    if-eqz v0, :cond_1

    .line 105
    iget-object v0, p0, Lcom/android/camera/CameraUI$1;->this$0:Lcom/android/camera/CameraUI;

    invoke-static {v0}, Lcom/android/camera/CameraUI;->access$200(Lcom/android/camera/CameraUI;)F

    move-result v1

    iget v2, p0, Lcom/android/camera/CameraUI$1;->val$position:F

    mul-float/2addr v1, v2

    iget-object v2, p0, Lcom/android/camera/CameraUI$1;->this$0:Lcom/android/camera/CameraUI;

    invoke-static {v2}, Lcom/android/camera/CameraUI;->access$300(Lcom/android/camera/CameraUI;)F

    move-result v2

    mul-float/2addr v1, v2

    iget-object v2, p0, Lcom/android/camera/CameraUI$1;->this$0:Lcom/android/camera/CameraUI;

    invoke-static {v2}, Lcom/android/camera/CameraUI;->access$400(Lcom/android/camera/CameraUI;)F

    move-result v2

    iget-object p0, p0, Lcom/android/camera/CameraUI$1;->this$0:Lcom/android/camera/CameraUI;

    invoke-static {p0}, Lcom/android/camera/CameraUI;->access$300(Lcom/android/camera/CameraUI;)F

    move-result p0

    mul-float/2addr v2, p0

    add-float/2addr v1, v2

    invoke-static {v0, v1}, Lcom/android/camera/CameraUI;->access$602(Lcom/android/camera/CameraUI;F)F

    :cond_1
    return-void
.end method
