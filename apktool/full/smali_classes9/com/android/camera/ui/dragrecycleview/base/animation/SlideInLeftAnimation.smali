.class public Lcom/android/camera/ui/dragrecycleview/base/animation/SlideInLeftAnimation;
.super Ljava/lang/Object;
.source "SlideInLeftAnimation.java"

# interfaces
.implements Lcom/android/camera/ui/dragrecycleview/base/animation/BaseAnimation;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 7
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getAnimators(Landroid/view/View;)[Landroid/animation/Animator;
    .locals 2

    const/4 p0, 0x2

    new-array p0, p0, [F

    .line 12
    invoke-virtual {p1}, Landroid/view/View;->getRootView()Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/View;->getWidth()I

    move-result v0

    neg-int v0, v0

    int-to-float v0, v0

    const/4 v1, 0x0

    aput v0, p0, v1

    const/4 v0, 0x1

    const/4 v1, 0x0

    aput v1, p0, v0

    const-string v0, "translationX"

    invoke-static {p1, v0, p0}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object p0

    filled-new-array {p0}, [Landroid/animation/Animator;

    move-result-object p0

    return-object p0
.end method
