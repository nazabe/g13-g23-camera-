.class public Lcom/android/camera/ui/frontsoftlight/FrontSoftLightView;
.super Lcom/android/camera/ui/frontsoftlight/FrontSoftLightDrawView;
.source "FrontSoftLightView.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/camera/ui/frontsoftlight/FrontSoftLightView$OnFrontSoftLightListener;
    }
.end annotation


# instance fields
.field private isFrontSoftLightShow:Z

.field private listener:Lcom/android/camera/ui/frontsoftlight/FrontSoftLightView$OnFrontSoftLightListener;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    const/4 v0, 0x0

    .line 10
    invoke-direct {p0, p1, v0}, Lcom/android/camera/ui/frontsoftlight/FrontSoftLightView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    const/4 v0, 0x0

    .line 14
    invoke-direct {p0, p1, p2, v0}, Lcom/android/camera/ui/frontsoftlight/FrontSoftLightView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    .line 18
    invoke-direct {p0, p1, p2, p3}, Lcom/android/camera/ui/frontsoftlight/FrontSoftLightDrawView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const/4 p1, 0x1

    .line 8
    iput-boolean p1, p0, Lcom/android/camera/ui/frontsoftlight/FrontSoftLightView;->isFrontSoftLightShow:Z

    .line 19
    invoke-virtual {p0}, Lcom/android/camera/ui/frontsoftlight/FrontSoftLightView;->dismissFrontSoftLight()V

    return-void
.end method


# virtual methods
.method public dismissFrontSoftLight()V
    .locals 1

    .line 33
    iget-boolean v0, p0, Lcom/android/camera/ui/frontsoftlight/FrontSoftLightView;->isFrontSoftLightShow:Z

    if-nez v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x0

    .line 34
    iput-boolean v0, p0, Lcom/android/camera/ui/frontsoftlight/FrontSoftLightView;->isFrontSoftLightShow:Z

    const/16 v0, 0x8

    .line 35
    invoke-virtual {p0, v0}, Landroid/view/View;->setVisibility(I)V

    .line 36
    iget-object p0, p0, Lcom/android/camera/ui/frontsoftlight/FrontSoftLightView;->listener:Lcom/android/camera/ui/frontsoftlight/FrontSoftLightView$OnFrontSoftLightListener;

    if-eqz p0, :cond_1

    .line 37
    invoke-interface {p0}, Lcom/android/camera/ui/frontsoftlight/FrontSoftLightView$OnFrontSoftLightListener;->dismiss()V

    :cond_1
    return-void
.end method

.method public isFrontSoftLightShow()Z
    .locals 0

    .line 42
    iget-boolean p0, p0, Lcom/android/camera/ui/frontsoftlight/FrontSoftLightView;->isFrontSoftLightShow:Z

    return p0
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 1

    .line 62
    invoke-virtual {p0}, Lcom/android/camera/ui/frontsoftlight/FrontSoftLightDrawView;->isFullWhiteSoftLight()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p0, 0x1

    return p0

    .line 63
    :cond_0
    invoke-super {p0, p1}, Landroid/view/View;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p0

    return p0
.end method

.method public setFrontSoftLightListener(Lcom/android/camera/ui/frontsoftlight/FrontSoftLightView$OnFrontSoftLightListener;)V
    .locals 0

    .line 52
    iput-object p1, p0, Lcom/android/camera/ui/frontsoftlight/FrontSoftLightView;->listener:Lcom/android/camera/ui/frontsoftlight/FrontSoftLightView$OnFrontSoftLightListener;

    return-void
.end method

.method public setFrontSoftLightShow(Z)V
    .locals 0

    .line 46
    iput-boolean p1, p0, Lcom/android/camera/ui/frontsoftlight/FrontSoftLightView;->isFrontSoftLightShow:Z

    return-void
.end method

.method public showFrontSoftLight()V
    .locals 1

    .line 23
    iget-boolean v0, p0, Lcom/android/camera/ui/frontsoftlight/FrontSoftLightView;->isFrontSoftLightShow:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x1

    .line 24
    iput-boolean v0, p0, Lcom/android/camera/ui/frontsoftlight/FrontSoftLightView;->isFrontSoftLightShow:Z

    const/4 v0, 0x0

    .line 25
    invoke-virtual {p0, v0}, Landroid/view/View;->setVisibility(I)V

    .line 26
    invoke-virtual {p0}, Lcom/android/camera/ui/frontsoftlight/FrontSoftLightDrawView;->isFullWhiteSoftLight()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Landroid/view/View;->bringToFront()V

    .line 27
    :cond_1
    iget-object p0, p0, Lcom/android/camera/ui/frontsoftlight/FrontSoftLightView;->listener:Lcom/android/camera/ui/frontsoftlight/FrontSoftLightView$OnFrontSoftLightListener;

    if-eqz p0, :cond_2

    .line 28
    invoke-interface {p0}, Lcom/android/camera/ui/frontsoftlight/FrontSoftLightView$OnFrontSoftLightListener;->show()V

    :cond_2
    return-void
.end method
