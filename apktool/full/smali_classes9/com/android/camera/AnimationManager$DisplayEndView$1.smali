.class Lcom/android/camera/AnimationManager$DisplayEndView$1;
.super Ljava/lang/Object;
.source "AnimationManager.java"

# interfaces
.implements Landroid/view/animation/Animation$AnimationListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/AnimationManager$DisplayEndView;->onAnimationEnd(Landroid/view/animation/Animation;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/android/camera/AnimationManager$DisplayEndView;


# direct methods
.method constructor <init>(Lcom/android/camera/AnimationManager$DisplayEndView;)V
    .locals 0

    .line 2700
    iput-object p1, p0, Lcom/android/camera/AnimationManager$DisplayEndView$1;->this$1:Lcom/android/camera/AnimationManager$DisplayEndView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationEnd(Landroid/view/animation/Animation;)V
    .locals 1

    .line 2708
    iget-object p1, p0, Lcom/android/camera/AnimationManager$DisplayEndView$1;->this$1:Lcom/android/camera/AnimationManager$DisplayEndView;

    iget-object p1, p1, Lcom/android/camera/AnimationManager$DisplayEndView;->this$0:Lcom/android/camera/AnimationManager;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lcom/android/camera/AnimationManager;->access$002(Lcom/android/camera/AnimationManager;Z)Z

    .line 2709
    iget-object p0, p0, Lcom/android/camera/AnimationManager$DisplayEndView$1;->this$1:Lcom/android/camera/AnimationManager$DisplayEndView;

    iget-object p0, p0, Lcom/android/camera/AnimationManager$DisplayEndView;->this$0:Lcom/android/camera/AnimationManager;

    invoke-static {p0, v0}, Lcom/android/camera/AnimationManager;->access$102(Lcom/android/camera/AnimationManager;Z)Z

    return-void
.end method

.method public onAnimationRepeat(Landroid/view/animation/Animation;)V
    .locals 0

    .line 0
    return-void
.end method

.method public onAnimationStart(Landroid/view/animation/Animation;)V
    .locals 0

    .line 0
    return-void
.end method
