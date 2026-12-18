.class Lcom/android/camera/ui/SpecialCameraPopup$7;
.super Ljava/lang/Object;
.source "SpecialCameraPopup.java"

# interfaces
.implements Landroid/view/View$OnTouchListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/ui/SpecialCameraPopup;->addModeIcon()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/camera/ui/SpecialCameraPopup;

.field final synthetic val$item:Lcom/android/camera/ui/RotateImageView;

.field final synthetic val$tv:Lcom/android/camera/ui/RotateImageView;


# direct methods
.method constructor <init>(Lcom/android/camera/ui/SpecialCameraPopup;Lcom/android/camera/ui/RotateImageView;Lcom/android/camera/ui/RotateImageView;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 774
    iput-object p1, p0, Lcom/android/camera/ui/SpecialCameraPopup$7;->this$0:Lcom/android/camera/ui/SpecialCameraPopup;

    iput-object p2, p0, Lcom/android/camera/ui/SpecialCameraPopup$7;->val$item:Lcom/android/camera/ui/RotateImageView;

    iput-object p3, p0, Lcom/android/camera/ui/SpecialCameraPopup$7;->val$tv:Lcom/android/camera/ui/RotateImageView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 6

    .line 777
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getAction()I

    move-result p1

    const/4 v0, 0x1

    if-eqz p1, :cond_3

    const/4 v1, 0x0

    if-eq p1, v0, :cond_2

    const/4 v2, 0x2

    if-eq p1, v2, :cond_1

    const/4 p2, 0x3

    if-eq p1, p2, :cond_0

    goto :goto_0

    .line 800
    :cond_0
    iget-object p1, p0, Lcom/android/camera/ui/SpecialCameraPopup$7;->val$item:Lcom/android/camera/ui/RotateImageView;

    invoke-virtual {p1, v1}, Landroid/widget/ImageView;->setPressed(Z)V

    .line 801
    iget-object p0, p0, Lcom/android/camera/ui/SpecialCameraPopup$7;->val$tv:Lcom/android/camera/ui/RotateImageView;

    invoke-virtual {p0, v1}, Landroid/widget/ImageView;->setPressed(Z)V

    goto :goto_0

    .line 784
    :cond_1
    new-instance p1, Landroid/graphics/Rect;

    iget-object v2, p0, Lcom/android/camera/ui/SpecialCameraPopup$7;->val$item:Lcom/android/camera/ui/RotateImageView;

    .line 787
    invoke-virtual {v2}, Landroid/widget/ImageView;->getWidth()I

    move-result v2

    const/16 v3, 0x18

    add-int/2addr v2, v3

    iget-object v4, p0, Lcom/android/camera/ui/SpecialCameraPopup$7;->val$item:Lcom/android/camera/ui/RotateImageView;

    .line 788
    invoke-virtual {v4}, Landroid/widget/ImageView;->getHeight()I

    move-result v4

    add-int/2addr v4, v3

    const/16 v5, 0x19

    invoke-direct {p1, v3, v5, v2, v4}, Landroid/graphics/Rect;-><init>(IIII)V

    .line 789
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getX()F

    move-result v2

    float-to-int v2, v2

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getY()F

    move-result p2

    float-to-int p2, p2

    invoke-virtual {p1, v2, p2}, Landroid/graphics/Rect;->contains(II)Z

    move-result p1

    if-nez p1, :cond_4

    .line 790
    iget-object p1, p0, Lcom/android/camera/ui/SpecialCameraPopup$7;->val$item:Lcom/android/camera/ui/RotateImageView;

    invoke-virtual {p1, v1}, Landroid/widget/ImageView;->setPressed(Z)V

    .line 791
    iget-object p0, p0, Lcom/android/camera/ui/SpecialCameraPopup$7;->val$tv:Lcom/android/camera/ui/RotateImageView;

    invoke-virtual {p0, v1}, Landroid/widget/ImageView;->setPressed(Z)V

    goto :goto_0

    .line 795
    :cond_2
    iget-object p1, p0, Lcom/android/camera/ui/SpecialCameraPopup$7;->val$item:Lcom/android/camera/ui/RotateImageView;

    invoke-virtual {p1, v1}, Landroid/widget/ImageView;->setPressed(Z)V

    .line 796
    iget-object p1, p0, Lcom/android/camera/ui/SpecialCameraPopup$7;->val$tv:Lcom/android/camera/ui/RotateImageView;

    invoke-virtual {p1, v1}, Landroid/widget/ImageView;->setPressed(Z)V

    .line 797
    iget-object p0, p0, Lcom/android/camera/ui/SpecialCameraPopup$7;->val$item:Lcom/android/camera/ui/RotateImageView;

    invoke-virtual {p0}, Landroid/widget/ImageView;->performClick()Z

    goto :goto_0

    .line 779
    :cond_3
    iget-object p1, p0, Lcom/android/camera/ui/SpecialCameraPopup$7;->val$item:Lcom/android/camera/ui/RotateImageView;

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setPressed(Z)V

    .line 780
    iget-object p0, p0, Lcom/android/camera/ui/SpecialCameraPopup$7;->val$tv:Lcom/android/camera/ui/RotateImageView;

    invoke-virtual {p0, v0}, Landroid/widget/ImageView;->setPressed(Z)V

    :cond_4
    :goto_0
    return v0
.end method
