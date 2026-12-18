.class Lcom/android/camera/ui/SpecialCameraPopup$8;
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

.field final synthetic val$Image_content:Landroid/widget/FrameLayout;

.field final synthetic val$item:Lcom/android/camera/ui/RotateImageView;

.field final synthetic val$tv:Lcom/android/camera/ui/RotateImageView;


# direct methods
.method constructor <init>(Lcom/android/camera/ui/SpecialCameraPopup;Lcom/android/camera/ui/RotateImageView;Lcom/android/camera/ui/RotateImageView;Landroid/widget/FrameLayout;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 807
    iput-object p1, p0, Lcom/android/camera/ui/SpecialCameraPopup$8;->this$0:Lcom/android/camera/ui/SpecialCameraPopup;

    iput-object p2, p0, Lcom/android/camera/ui/SpecialCameraPopup$8;->val$item:Lcom/android/camera/ui/RotateImageView;

    iput-object p3, p0, Lcom/android/camera/ui/SpecialCameraPopup$8;->val$tv:Lcom/android/camera/ui/RotateImageView;

    iput-object p4, p0, Lcom/android/camera/ui/SpecialCameraPopup$8;->val$Image_content:Landroid/widget/FrameLayout;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 4

    .line 810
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

    .line 832
    :cond_0
    iget-object p1, p0, Lcom/android/camera/ui/SpecialCameraPopup$8;->val$item:Lcom/android/camera/ui/RotateImageView;

    invoke-virtual {p1, v1}, Landroid/widget/ImageView;->setPressed(Z)V

    .line 833
    iget-object p0, p0, Lcom/android/camera/ui/SpecialCameraPopup$8;->val$tv:Lcom/android/camera/ui/RotateImageView;

    invoke-virtual {p0, v1}, Landroid/widget/ImageView;->setPressed(Z)V

    goto :goto_0

    .line 816
    :cond_1
    new-instance p1, Landroid/graphics/Rect;

    iget-object v2, p0, Lcom/android/camera/ui/SpecialCameraPopup$8;->val$Image_content:Landroid/widget/FrameLayout;

    .line 819
    invoke-virtual {v2}, Landroid/widget/FrameLayout;->getWidth()I

    move-result v2

    iget-object v3, p0, Lcom/android/camera/ui/SpecialCameraPopup$8;->val$Image_content:Landroid/widget/FrameLayout;

    .line 820
    invoke-virtual {v3}, Landroid/widget/FrameLayout;->getHeight()I

    move-result v3

    invoke-direct {p1, v1, v1, v2, v3}, Landroid/graphics/Rect;-><init>(IIII)V

    .line 821
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getX()F

    move-result v2

    float-to-int v2, v2

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getY()F

    move-result p2

    float-to-int p2, p2

    invoke-virtual {p1, v2, p2}, Landroid/graphics/Rect;->contains(II)Z

    move-result p1

    if-nez p1, :cond_4

    .line 822
    iget-object p1, p0, Lcom/android/camera/ui/SpecialCameraPopup$8;->val$item:Lcom/android/camera/ui/RotateImageView;

    invoke-virtual {p1, v1}, Landroid/widget/ImageView;->setPressed(Z)V

    .line 823
    iget-object p0, p0, Lcom/android/camera/ui/SpecialCameraPopup$8;->val$tv:Lcom/android/camera/ui/RotateImageView;

    invoke-virtual {p0, v1}, Landroid/widget/ImageView;->setPressed(Z)V

    goto :goto_0

    .line 827
    :cond_2
    iget-object p1, p0, Lcom/android/camera/ui/SpecialCameraPopup$8;->val$item:Lcom/android/camera/ui/RotateImageView;

    invoke-virtual {p1, v1}, Landroid/widget/ImageView;->setPressed(Z)V

    .line 828
    iget-object p1, p0, Lcom/android/camera/ui/SpecialCameraPopup$8;->val$tv:Lcom/android/camera/ui/RotateImageView;

    invoke-virtual {p1, v1}, Landroid/widget/ImageView;->setPressed(Z)V

    .line 829
    iget-object p0, p0, Lcom/android/camera/ui/SpecialCameraPopup$8;->val$item:Lcom/android/camera/ui/RotateImageView;

    invoke-virtual {p0}, Landroid/widget/ImageView;->performClick()Z

    goto :goto_0

    .line 812
    :cond_3
    iget-object p1, p0, Lcom/android/camera/ui/SpecialCameraPopup$8;->val$item:Lcom/android/camera/ui/RotateImageView;

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setPressed(Z)V

    .line 813
    iget-object p0, p0, Lcom/android/camera/ui/SpecialCameraPopup$8;->val$tv:Lcom/android/camera/ui/RotateImageView;

    invoke-virtual {p0, v0}, Landroid/widget/ImageView;->setPressed(Z)V

    :cond_4
    :goto_0
    return v0
.end method
