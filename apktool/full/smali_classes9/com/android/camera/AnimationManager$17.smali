.class Lcom/android/camera/AnimationManager$17;
.super Ljava/lang/Object;
.source "AnimationManager.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/AnimationManager;->hideSettingPopupAnim(Lcom/android/camera/ui/ParallaxListView;Landroid/animation/Animator$AnimatorListener;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/camera/AnimationManager;

.field final synthetic val$hideListener:Landroid/animation/Animator$AnimatorListener;

.field final synthetic val$settingList:Lcom/android/camera/ui/ParallaxListView;


# direct methods
.method constructor <init>(Lcom/android/camera/AnimationManager;Lcom/android/camera/ui/ParallaxListView;Landroid/animation/Animator$AnimatorListener;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 2458
    iput-object p1, p0, Lcom/android/camera/AnimationManager$17;->this$0:Lcom/android/camera/AnimationManager;

    iput-object p2, p0, Lcom/android/camera/AnimationManager$17;->val$settingList:Lcom/android/camera/ui/ParallaxListView;

    iput-object p3, p0, Lcom/android/camera/AnimationManager$17;->val$hideListener:Landroid/animation/Animator$AnimatorListener;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 2461
    iget-object v0, p0, Lcom/android/camera/AnimationManager$17;->val$settingList:Lcom/android/camera/ui/ParallaxListView;

    invoke-virtual {v0}, Landroid/widget/ListView;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    iget-object v1, p0, Lcom/android/camera/AnimationManager$17;->val$settingList:Lcom/android/camera/ui/ParallaxListView;

    .line 2462
    invoke-virtual {v1}, Landroid/widget/ListView;->getMeasuredHeight()I

    move-result v1

    neg-int v1, v1

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->translationYBy(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const-wide/16 v1, 0x96

    .line 2463
    invoke-virtual {v0, v1, v2}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    iget-object p0, p0, Lcom/android/camera/AnimationManager$17;->val$hideListener:Landroid/animation/Animator$AnimatorListener;

    .line 2464
    invoke-virtual {v0, p0}, Landroid/view/ViewPropertyAnimator;->setListener(Landroid/animation/Animator$AnimatorListener;)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    .line 2465
    invoke-virtual {p0}, Landroid/view/ViewPropertyAnimator;->start()V

    return-void
.end method
