.class Lcom/android/camera/CameraUI$2;
.super Ljava/lang/Object;
.source "CameraUI.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/CameraUI;->fitTopBarMenu(Ljava/util/List;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/camera/CameraUI;

.field final synthetic val$icon:Landroid/view/View;

.field final synthetic val$isShowMode:Z

.field final synthetic val$position:F

.field final synthetic val$viewX:F


# direct methods
.method constructor <init>(Lcom/android/camera/CameraUI;Landroid/view/View;FFZ)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 140
    iput-object p1, p0, Lcom/android/camera/CameraUI$2;->this$0:Lcom/android/camera/CameraUI;

    iput-object p2, p0, Lcom/android/camera/CameraUI$2;->val$icon:Landroid/view/View;

    iput p3, p0, Lcom/android/camera/CameraUI$2;->val$viewX:F

    iput p4, p0, Lcom/android/camera/CameraUI$2;->val$position:F

    iput-boolean p5, p0, Lcom/android/camera/CameraUI$2;->val$isShowMode:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 143
    iget-object v0, p0, Lcom/android/camera/CameraUI$2;->this$0:Lcom/android/camera/CameraUI;

    invoke-static {v0}, Lcom/android/camera/CameraUI;->access$000(Lcom/android/camera/CameraUI;)Landroid/widget/FrameLayout;

    move-result-object v0

    iget-object v1, p0, Lcom/android/camera/CameraUI$2;->val$icon:Landroid/view/View;

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V

    .line 144
    iget-object v0, p0, Lcom/android/camera/CameraUI$2;->val$icon:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    iget-object v1, p0, Lcom/android/camera/CameraUI$2;->this$0:Lcom/android/camera/CameraUI;

    .line 145
    invoke-static {v1}, Lcom/android/camera/CameraUI;->access$100(Lcom/android/camera/CameraUI;)Lcom/android/camera/CameraActivity;

    move-result-object v1

    invoke-virtual {v1}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f070091

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v1

    iput v1, v0, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 146
    iget-object v0, p0, Lcom/android/camera/CameraUI$2;->val$icon:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    iget-object v1, p0, Lcom/android/camera/CameraUI$2;->this$0:Lcom/android/camera/CameraUI;

    .line 147
    invoke-static {v1}, Lcom/android/camera/CameraUI;->access$100(Lcom/android/camera/CameraUI;)Lcom/android/camera/CameraActivity;

    move-result-object v1

    invoke-virtual {v1}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v1

    iput v1, v0, Landroid/view/ViewGroup$LayoutParams;->width:I

    .line 148
    iget-object v0, p0, Lcom/android/camera/CameraUI$2;->val$icon:Landroid/view/View;

    iget v1, p0, Lcom/android/camera/CameraUI$2;->val$viewX:F

    invoke-virtual {v0, v1}, Landroid/view/View;->setX(F)V

    .line 149
    iget-object v0, p0, Lcom/android/camera/CameraUI$2;->val$icon:Landroid/view/View;

    instance-of v0, v0, Lcom/android/camera/ui/FlashSwitcher;

    if-eqz v0, :cond_0

    .line 150
    iget-object v0, p0, Lcom/android/camera/CameraUI$2;->this$0:Lcom/android/camera/CameraUI;

    invoke-static {v0}, Lcom/android/camera/CameraUI;->access$200(Lcom/android/camera/CameraUI;)F

    move-result v1

    iget v2, p0, Lcom/android/camera/CameraUI$2;->val$position:F

    mul-float/2addr v1, v2

    iget-object v2, p0, Lcom/android/camera/CameraUI$2;->this$0:Lcom/android/camera/CameraUI;

    invoke-static {v2}, Lcom/android/camera/CameraUI;->access$300(Lcom/android/camera/CameraUI;)F

    move-result v2

    mul-float/2addr v1, v2

    iget-object v2, p0, Lcom/android/camera/CameraUI$2;->this$0:Lcom/android/camera/CameraUI;

    invoke-static {v2}, Lcom/android/camera/CameraUI;->access$400(Lcom/android/camera/CameraUI;)F

    move-result v2

    iget-object v3, p0, Lcom/android/camera/CameraUI$2;->this$0:Lcom/android/camera/CameraUI;

    invoke-static {v3}, Lcom/android/camera/CameraUI;->access$300(Lcom/android/camera/CameraUI;)F

    move-result v3

    mul-float/2addr v2, v3

    add-float/2addr v1, v2

    invoke-static {v0, v1}, Lcom/android/camera/CameraUI;->access$502(Lcom/android/camera/CameraUI;F)F

    .line 152
    :cond_0
    iget-object v0, p0, Lcom/android/camera/CameraUI$2;->val$icon:Landroid/view/View;

    instance-of v0, v0, Lcom/android/camera/ui/HDRSwitcher;

    if-eqz v0, :cond_1

    .line 153
    iget-object v0, p0, Lcom/android/camera/CameraUI$2;->this$0:Lcom/android/camera/CameraUI;

    invoke-static {v0}, Lcom/android/camera/CameraUI;->access$200(Lcom/android/camera/CameraUI;)F

    move-result v1

    iget v2, p0, Lcom/android/camera/CameraUI$2;->val$position:F

    mul-float/2addr v1, v2

    iget-object v2, p0, Lcom/android/camera/CameraUI$2;->this$0:Lcom/android/camera/CameraUI;

    invoke-static {v2}, Lcom/android/camera/CameraUI;->access$300(Lcom/android/camera/CameraUI;)F

    move-result v2

    mul-float/2addr v1, v2

    iget-object v2, p0, Lcom/android/camera/CameraUI$2;->this$0:Lcom/android/camera/CameraUI;

    invoke-static {v2}, Lcom/android/camera/CameraUI;->access$400(Lcom/android/camera/CameraUI;)F

    move-result v2

    iget-object v3, p0, Lcom/android/camera/CameraUI$2;->this$0:Lcom/android/camera/CameraUI;

    invoke-static {v3}, Lcom/android/camera/CameraUI;->access$300(Lcom/android/camera/CameraUI;)F

    move-result v3

    mul-float/2addr v2, v3

    add-float/2addr v1, v2

    invoke-static {v0, v1}, Lcom/android/camera/CameraUI;->access$602(Lcom/android/camera/CameraUI;F)F

    .line 155
    :cond_1
    iget-object v0, p0, Lcom/android/camera/CameraUI$2;->val$icon:Landroid/view/View;

    instance-of v1, v0, Lcom/android/camera/ui/SpecialCameraPopup;

    if-eqz v1, :cond_2

    iget-boolean p0, p0, Lcom/android/camera/CameraUI$2;->val$isShowMode:Z

    if-nez p0, :cond_2

    const/4 p0, 0x4

    .line 156
    invoke-virtual {v0, p0}, Landroid/view/View;->setVisibility(I)V

    :cond_2
    return-void
.end method
