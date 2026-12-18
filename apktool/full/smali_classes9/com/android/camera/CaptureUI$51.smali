.class Lcom/android/camera/CaptureUI$51;
.super Ljava/lang/Object;
.source "CaptureUI.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/CaptureUI;->setControlPanelToggleButtonPosition(ZZ)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/camera/CaptureUI;

.field final synthetic val$isTop:Z

.field final synthetic val$visible:Z


# direct methods
.method constructor <init>(Lcom/android/camera/CaptureUI;ZZ)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 2988
    iput-object p1, p0, Lcom/android/camera/CaptureUI$51;->this$0:Lcom/android/camera/CaptureUI;

    iput-boolean p2, p0, Lcom/android/camera/CaptureUI$51;->val$visible:Z

    iput-boolean p3, p0, Lcom/android/camera/CaptureUI$51;->val$isTop:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 2991
    iget-boolean v0, p0, Lcom/android/camera/CaptureUI$51;->val$visible:Z

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/android/camera/CaptureUI$51;->this$0:Lcom/android/camera/CaptureUI;

    invoke-static {v0}, Lcom/android/camera/CaptureUI;->access$1400(Lcom/android/camera/CaptureUI;)Landroid/widget/ToggleButton;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 2992
    iget-object v0, p0, Lcom/android/camera/CaptureUI$51;->this$0:Lcom/android/camera/CaptureUI;

    invoke-static {v0}, Lcom/android/camera/CaptureUI;->access$1400(Lcom/android/camera/CaptureUI;)Landroid/widget/ToggleButton;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/ToggleButton;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/widget/FrameLayout$LayoutParams;

    .line 2993
    iget-boolean v1, p0, Lcom/android/camera/CaptureUI$51;->val$isTop:Z

    if-eqz v1, :cond_0

    .line 2994
    iget-object v1, p0, Lcom/android/camera/CaptureUI$51;->this$0:Lcom/android/camera/CaptureUI;

    invoke-static {v1}, Lcom/android/camera/CaptureUI;->access$1400(Lcom/android/camera/CaptureUI;)Landroid/widget/ToggleButton;

    move-result-object v1

    const v2, 0x7f08009e

    invoke-virtual {v1, v2}, Landroid/widget/ToggleButton;->setBackgroundResource(I)V

    const/16 v1, 0x31

    .line 2995
    iput v1, v0, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    .line 2996
    iget-object v1, p0, Lcom/android/camera/CaptureUI$51;->this$0:Lcom/android/camera/CaptureUI;

    invoke-static {v1}, Lcom/android/camera/CaptureUI;->access$300(Lcom/android/camera/CaptureUI;)Lcom/android/camera/CameraActivity;

    move-result-object v1

    invoke-virtual {v1}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f0700c7

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v1

    iput v1, v0, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    goto :goto_0

    .line 2998
    :cond_0
    iget-object v1, p0, Lcom/android/camera/CaptureUI$51;->this$0:Lcom/android/camera/CaptureUI;

    invoke-static {v1}, Lcom/android/camera/CaptureUI;->access$1400(Lcom/android/camera/CaptureUI;)Landroid/widget/ToggleButton;

    move-result-object v1

    const v2, 0x7f08009f

    invoke-virtual {v1, v2}, Landroid/widget/ToggleButton;->setBackgroundResource(I)V

    const/16 v1, 0x51

    .line 2999
    iput v1, v0, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    .line 3000
    iget-object v1, p0, Lcom/android/camera/CaptureUI$51;->this$0:Lcom/android/camera/CaptureUI;

    invoke-static {v1}, Lcom/android/camera/CaptureUI;->access$300(Lcom/android/camera/CaptureUI;)Lcom/android/camera/CameraActivity;

    move-result-object v1

    invoke-virtual {v1}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f0700c5

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v1

    iput v1, v0, Landroid/widget/FrameLayout$LayoutParams;->bottomMargin:I

    .line 3002
    :goto_0
    iget-object v1, p0, Lcom/android/camera/CaptureUI$51;->this$0:Lcom/android/camera/CaptureUI;

    invoke-static {v1}, Lcom/android/camera/CaptureUI;->access$1400(Lcom/android/camera/CaptureUI;)Landroid/widget/ToggleButton;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/widget/ToggleButton;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 3003
    iget-object p0, p0, Lcom/android/camera/CaptureUI$51;->this$0:Lcom/android/camera/CaptureUI;

    invoke-static {p0}, Lcom/android/camera/CaptureUI;->access$1400(Lcom/android/camera/CaptureUI;)Landroid/widget/ToggleButton;

    move-result-object p0

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Landroid/widget/ToggleButton;->setVisibility(I)V

    goto :goto_1

    .line 3005
    :cond_1
    iget-object v0, p0, Lcom/android/camera/CaptureUI$51;->this$0:Lcom/android/camera/CaptureUI;

    invoke-static {v0}, Lcom/android/camera/CaptureUI;->access$1400(Lcom/android/camera/CaptureUI;)Landroid/widget/ToggleButton;

    move-result-object v0

    if-eqz v0, :cond_2

    iget-object p0, p0, Lcom/android/camera/CaptureUI$51;->this$0:Lcom/android/camera/CaptureUI;

    invoke-static {p0}, Lcom/android/camera/CaptureUI;->access$1400(Lcom/android/camera/CaptureUI;)Landroid/widget/ToggleButton;

    move-result-object p0

    const/4 v0, 0x4

    invoke-virtual {p0, v0}, Landroid/widget/ToggleButton;->setVisibility(I)V

    :cond_2
    :goto_1
    return-void
.end method
