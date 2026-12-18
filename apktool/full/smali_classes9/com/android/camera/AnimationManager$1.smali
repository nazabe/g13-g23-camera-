.class Lcom/android/camera/AnimationManager$1;
.super Landroid/animation/AnimatorListenerAdapter;
.source "AnimationManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/AnimationManager;->initModuleSwitchAnimListener()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/camera/AnimationManager;


# direct methods
.method constructor <init>(Lcom/android/camera/AnimationManager;)V
    .locals 0

    .line 267
    iput-object p1, p0, Lcom/android/camera/AnimationManager$1;->this$0:Lcom/android/camera/AnimationManager;

    invoke-direct {p0}, Landroid/animation/AnimatorListenerAdapter;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationEnd(Landroid/animation/Animator;)V
    .locals 1

    const-string p1, "CAM_AnimationManager"

    const-string v0, "onAnimationEnd():"

    .line 275
    invoke-static {p1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 276
    iget-object p1, p0, Lcom/android/camera/AnimationManager$1;->this$0:Lcom/android/camera/AnimationManager;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lcom/android/camera/AnimationManager;->access$002(Lcom/android/camera/AnimationManager;Z)Z

    .line 277
    iget-object p1, p0, Lcom/android/camera/AnimationManager$1;->this$0:Lcom/android/camera/AnimationManager;

    invoke-static {p1, v0}, Lcom/android/camera/AnimationManager;->access$102(Lcom/android/camera/AnimationManager;Z)Z

    .line 278
    iget-object p1, p0, Lcom/android/camera/AnimationManager$1;->this$0:Lcom/android/camera/AnimationManager;

    invoke-static {p1}, Lcom/android/camera/AnimationManager;->access$200(Lcom/android/camera/AnimationManager;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 279
    iget-object p1, p0, Lcom/android/camera/AnimationManager$1;->this$0:Lcom/android/camera/AnimationManager;

    invoke-static {p1, v0}, Lcom/android/camera/AnimationManager;->access$202(Lcom/android/camera/AnimationManager;Z)Z

    .line 280
    iget-object p0, p0, Lcom/android/camera/AnimationManager$1;->this$0:Lcom/android/camera/AnimationManager;

    invoke-virtual {p0}, Lcom/android/camera/AnimationManager;->hidePreviewBlurWidthAnim()V

    :cond_0
    return-void
.end method

.method public onAnimationStart(Landroid/animation/Animator;)V
    .locals 1

    const-string p1, "CAM_AnimationManager"

    const-string v0, "mModuleSwitchAnimListener onAnimationStart"

    .line 270
    invoke-static {p1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 271
    iget-object p0, p0, Lcom/android/camera/AnimationManager$1;->this$0:Lcom/android/camera/AnimationManager;

    const/4 p1, 0x1

    invoke-static {p0, p1}, Lcom/android/camera/AnimationManager;->access$002(Lcom/android/camera/AnimationManager;Z)Z

    return-void
.end method
