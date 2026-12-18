.class public Lcom/android/camera/PauseButton;
.super Lcom/android/camera/ui/RotateImageView;
.source "PauseButton.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/camera/PauseButton$OnPauseButtonListener;
    }
.end annotation


# instance fields
.field private mListener:Lcom/android/camera/PauseButton$OnPauseButtonListener;


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    .line 53
    invoke-direct {p0, p1, p2}, Lcom/android/camera/ui/RotateImageView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/4 p1, 0x1

    .line 54
    invoke-virtual {p0, p1}, Landroid/widget/ImageView;->setClickable(Z)V

    const/4 p1, 0x0

    .line 55
    invoke-virtual {p0, p1}, Landroid/widget/ImageView;->setSelected(Z)V

    return-void
.end method


# virtual methods
.method public performClick()Z
    .locals 2

    .line 64
    invoke-super {p0}, Landroid/widget/ImageView;->performClick()Z

    move-result v0

    .line 65
    invoke-virtual {p0}, Landroid/widget/ImageView;->isSelected()Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v1, 0x0

    .line 66
    invoke-virtual {p0, v1}, Landroid/widget/ImageView;->setSelected(Z)V

    .line 67
    iget-object v1, p0, Lcom/android/camera/PauseButton;->mListener:Lcom/android/camera/PauseButton$OnPauseButtonListener;

    if-eqz v1, :cond_1

    invoke-virtual {p0}, Landroid/widget/ImageView;->getVisibility()I

    move-result v1

    if-nez v1, :cond_1

    .line 68
    iget-object p0, p0, Lcom/android/camera/PauseButton;->mListener:Lcom/android/camera/PauseButton$OnPauseButtonListener;

    invoke-interface {p0}, Lcom/android/camera/PauseButton$OnPauseButtonListener;->onButtonContinue()V

    goto :goto_0

    :cond_0
    const/4 v1, 0x1

    .line 71
    invoke-virtual {p0, v1}, Landroid/widget/ImageView;->setSelected(Z)V

    .line 72
    iget-object v1, p0, Lcom/android/camera/PauseButton;->mListener:Lcom/android/camera/PauseButton$OnPauseButtonListener;

    if-eqz v1, :cond_1

    invoke-virtual {p0}, Landroid/widget/ImageView;->getVisibility()I

    move-result v1

    if-nez v1, :cond_1

    .line 73
    iget-object p0, p0, Lcom/android/camera/PauseButton;->mListener:Lcom/android/camera/PauseButton$OnPauseButtonListener;

    invoke-interface {p0}, Lcom/android/camera/PauseButton$OnPauseButtonListener;->onButtonPause()V

    :cond_1
    :goto_0
    return v0
.end method

.method public setOnPauseButtonListener(Lcom/android/camera/PauseButton$OnPauseButtonListener;)V
    .locals 0

    .line 80
    iput-object p1, p0, Lcom/android/camera/PauseButton;->mListener:Lcom/android/camera/PauseButton$OnPauseButtonListener;

    return-void
.end method

.method public setPaused(Z)V
    .locals 0

    .line 59
    invoke-virtual {p0, p1}, Landroid/widget/ImageView;->setSelected(Z)V

    return-void
.end method
