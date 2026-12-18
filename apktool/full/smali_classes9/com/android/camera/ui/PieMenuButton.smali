.class public Lcom/android/camera/ui/PieMenuButton;
.super Landroid/view/View;
.source "PieMenuButton.java"


# instance fields
.field private mPressed:Z

.field private mReadyToClick:Z


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    .line 28
    invoke-direct {p0, p1, p2}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/4 p1, 0x0

    .line 26
    iput-boolean p1, p0, Lcom/android/camera/ui/PieMenuButton;->mReadyToClick:Z

    return-void
.end method


# virtual methods
.method protected drawableStateChanged()V
    .locals 1

    .line 33
    invoke-super {p0}, Landroid/view/View;->drawableStateChanged()V

    .line 34
    invoke-virtual {p0}, Landroid/view/View;->isPressed()Z

    move-result v0

    iput-boolean v0, p0, Lcom/android/camera/ui/PieMenuButton;->mPressed:Z

    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 2

    .line 39
    invoke-super {p0, p1}, Landroid/view/View;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result v0

    .line 40
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result p1

    const/4 v1, 0x1

    if-ne v1, p1, :cond_0

    iget-boolean p1, p0, Lcom/android/camera/ui/PieMenuButton;->mPressed:Z

    if-eqz p1, :cond_0

    .line 46
    iput-boolean v1, p0, Lcom/android/camera/ui/PieMenuButton;->mReadyToClick:Z

    .line 47
    invoke-virtual {p0}, Lcom/android/camera/ui/PieMenuButton;->performClick()Z

    :cond_0
    return v0
.end method

.method public performClick()Z
    .locals 2

    .line 54
    iget-boolean v0, p0, Lcom/android/camera/ui/PieMenuButton;->mReadyToClick:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 57
    iput-boolean v1, p0, Lcom/android/camera/ui/PieMenuButton;->mReadyToClick:Z

    .line 58
    invoke-super {p0}, Landroid/view/View;->performClick()Z

    move-result p0

    return p0

    :cond_0
    return v1
.end method
