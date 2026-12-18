.class Lcom/android/camera/AnimationManager$CompleteSwitchAnimationTask;
.super Landroid/os/AsyncTask;
.source "AnimationManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/camera/AnimationManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "CompleteSwitchAnimationTask"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/os/AsyncTask<",
        "Ljava/lang/Void;",
        "Ljava/lang/Void;",
        "Ljava/lang/Void;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/camera/AnimationManager;


# direct methods
.method private constructor <init>(Lcom/android/camera/AnimationManager;)V
    .locals 0

    .line 2659
    iput-object p1, p0, Lcom/android/camera/AnimationManager$CompleteSwitchAnimationTask;->this$0:Lcom/android/camera/AnimationManager;

    invoke-direct {p0}, Landroid/os/AsyncTask;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/camera/AnimationManager;Lcom/android/camera/AnimationManager$1;)V
    .locals 0

    .line 2659
    invoke-direct {p0, p1}, Lcom/android/camera/AnimationManager$CompleteSwitchAnimationTask;-><init>(Lcom/android/camera/AnimationManager;)V

    return-void
.end method


# virtual methods
.method protected bridge synthetic doInBackground([Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 2659
    check-cast p1, [Ljava/lang/Void;

    invoke-virtual {p0, p1}, Lcom/android/camera/AnimationManager$CompleteSwitchAnimationTask;->doInBackground([Ljava/lang/Void;)Ljava/lang/Void;

    move-result-object p0

    return-object p0
.end method

.method protected varargs doInBackground([Ljava/lang/Void;)Ljava/lang/Void;
    .locals 0

    .line 0
    const/4 p0, 0x0

    return-object p0
.end method

.method protected bridge synthetic onPostExecute(Ljava/lang/Object;)V
    .locals 0

    .line 2659
    check-cast p1, Ljava/lang/Void;

    invoke-virtual {p0, p1}, Lcom/android/camera/AnimationManager$CompleteSwitchAnimationTask;->onPostExecute(Ljava/lang/Void;)V

    return-void
.end method

.method protected onPostExecute(Ljava/lang/Void;)V
    .locals 9

    .line 2667
    iget-object p1, p0, Lcom/android/camera/AnimationManager$CompleteSwitchAnimationTask;->this$0:Lcom/android/camera/AnimationManager;

    invoke-static {p1}, Lcom/android/camera/AnimationManager;->access$400(Lcom/android/camera/AnimationManager;)Lcom/android/camera/CameraActivity;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/camera/CameraActivity;->getPreviewCover()Landroid/widget/ImageView;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/ImageView;->getWidth()I

    move-result p1

    int-to-float p1, p1

    const/high16 v0, 0x40000000    # 2.0f

    div-float v4, p1, v0

    .line 2668
    iget-object p1, p0, Lcom/android/camera/AnimationManager$CompleteSwitchAnimationTask;->this$0:Lcom/android/camera/AnimationManager;

    invoke-static {p1}, Lcom/android/camera/AnimationManager;->access$400(Lcom/android/camera/AnimationManager;)Lcom/android/camera/CameraActivity;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/camera/CameraActivity;->getPreviewCover()Landroid/widget/ImageView;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/ImageView;->getHeight()I

    move-result p1

    int-to-float p1, p1

    div-float v5, p1, v0

    .line 2672
    iget-object p1, p0, Lcom/android/camera/AnimationManager$CompleteSwitchAnimationTask;->this$0:Lcom/android/camera/AnimationManager;

    invoke-static {p1}, Lcom/android/camera/AnimationManager;->access$500(Lcom/android/camera/AnimationManager;)I

    move-result p1

    const/4 v0, 0x1

    if-ne p1, v0, :cond_0

    const/16 p1, 0x5a

    const/16 v0, 0xb4

    goto :goto_0

    :cond_0
    const/16 p1, -0x5a

    const/16 v0, -0xb4

    .line 2680
    :goto_0
    new-instance v8, Lcom/android/camera/ui/Rotate3dAnimation;

    int-to-float v2, p1

    int-to-float v3, v0

    const/high16 v6, 0x43c80000    # 400.0f

    const/4 v7, 0x0

    move-object v1, v8

    invoke-direct/range {v1 .. v7}, Lcom/android/camera/ui/Rotate3dAnimation;-><init>(FFFFFZ)V

    .line 2681
    iget-object p1, p0, Lcom/android/camera/AnimationManager$CompleteSwitchAnimationTask;->this$0:Lcom/android/camera/AnimationManager;

    invoke-static {p1}, Lcom/android/camera/AnimationManager;->access$800(Lcom/android/camera/AnimationManager;)I

    move-result p1

    div-int/lit8 p1, p1, 0x2

    int-to-long v0, p1

    invoke-virtual {v8, v0, v1}, Landroid/view/animation/Animation;->setDuration(J)V

    const/4 p1, 0x0

    .line 2682
    invoke-virtual {v8, p1}, Landroid/view/animation/Animation;->setFillAfter(Z)V

    .line 2683
    new-instance p1, Landroid/view/animation/AccelerateInterpolator;

    invoke-direct {p1}, Landroid/view/animation/AccelerateInterpolator;-><init>()V

    invoke-virtual {v8, p1}, Landroid/view/animation/Animation;->setInterpolator(Landroid/view/animation/Interpolator;)V

    .line 2684
    new-instance p1, Lcom/android/camera/AnimationManager$DisplayEndView;

    iget-object v0, p0, Lcom/android/camera/AnimationManager$CompleteSwitchAnimationTask;->this$0:Lcom/android/camera/AnimationManager;

    const/4 v1, 0x0

    invoke-direct {p1, v0, v1}, Lcom/android/camera/AnimationManager$DisplayEndView;-><init>(Lcom/android/camera/AnimationManager;Lcom/android/camera/AnimationManager$1;)V

    invoke-virtual {v8, p1}, Landroid/view/animation/Animation;->setAnimationListener(Landroid/view/animation/Animation$AnimationListener;)V

    .line 2685
    iget-object p0, p0, Lcom/android/camera/AnimationManager$CompleteSwitchAnimationTask;->this$0:Lcom/android/camera/AnimationManager;

    invoke-static {p0}, Lcom/android/camera/AnimationManager;->access$400(Lcom/android/camera/AnimationManager;)Lcom/android/camera/CameraActivity;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getPreviewCover()Landroid/widget/ImageView;

    move-result-object p0

    invoke-virtual {p0, v8}, Landroid/widget/ImageView;->startAnimation(Landroid/view/animation/Animation;)V

    return-void
.end method
