.class final Lcom/android/camera/AnimationManager$DisplayNextView;
.super Ljava/lang/Object;
.source "AnimationManager.java"

# interfaces
.implements Landroid/view/animation/Animation$AnimationListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/camera/AnimationManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "DisplayNextView"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/camera/AnimationManager;


# direct methods
.method private constructor <init>(Lcom/android/camera/AnimationManager;)V
    .locals 0

    .line 2645
    iput-object p1, p0, Lcom/android/camera/AnimationManager$DisplayNextView;->this$0:Lcom/android/camera/AnimationManager;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationEnd(Landroid/view/animation/Animation;)V
    .locals 1

    .line 2652
    new-instance p1, Lcom/android/camera/AnimationManager$CompleteSwitchAnimationTask;

    iget-object p0, p0, Lcom/android/camera/AnimationManager$DisplayNextView;->this$0:Lcom/android/camera/AnimationManager;

    const/4 v0, 0x0

    invoke-direct {p1, p0, v0}, Lcom/android/camera/AnimationManager$CompleteSwitchAnimationTask;-><init>(Lcom/android/camera/AnimationManager;Lcom/android/camera/AnimationManager$1;)V

    const/4 p0, 0x0

    new-array p0, p0, [Ljava/lang/Void;

    invoke-virtual {p1, p0}, Landroid/os/AsyncTask;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;

    return-void
.end method

.method public onAnimationRepeat(Landroid/view/animation/Animation;)V
    .locals 0

    .line 0
    return-void
.end method

.method public onAnimationStart(Landroid/view/animation/Animation;)V
    .locals 0

    .line 2648
    iget-object p0, p0, Lcom/android/camera/AnimationManager$DisplayNextView;->this$0:Lcom/android/camera/AnimationManager;

    const/4 p1, 0x1

    invoke-static {p0, p1}, Lcom/android/camera/AnimationManager;->access$002(Lcom/android/camera/AnimationManager;Z)Z

    return-void
.end method
