.class Lcom/android/camera/AnimationManager$2$2;
.super Ljava/lang/Object;
.source "AnimationManager.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/AnimationManager$2;->onAnimationCancel(Landroid/animation/Animator;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/android/camera/AnimationManager$2;


# direct methods
.method constructor <init>(Lcom/android/camera/AnimationManager$2;)V
    .locals 0

    .line 436
    iput-object p1, p0, Lcom/android/camera/AnimationManager$2$2;->this$1:Lcom/android/camera/AnimationManager$2;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 439
    iget-object v0, p0, Lcom/android/camera/AnimationManager$2$2;->this$1:Lcom/android/camera/AnimationManager$2;

    iget-object v0, v0, Lcom/android/camera/AnimationManager$2;->this$0:Lcom/android/camera/AnimationManager;

    invoke-static {v0}, Lcom/android/camera/AnimationManager;->access$300(Lcom/android/camera/AnimationManager;)Landroid/widget/ImageView;

    move-result-object v0

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 440
    iget-object p0, p0, Lcom/android/camera/AnimationManager$2$2;->this$1:Lcom/android/camera/AnimationManager$2;

    iget-object p0, p0, Lcom/android/camera/AnimationManager$2;->this$0:Lcom/android/camera/AnimationManager;

    invoke-static {p0}, Lcom/android/camera/AnimationManager;->access$300(Lcom/android/camera/AnimationManager;)Landroid/widget/ImageView;

    move-result-object p0

    const/high16 v0, 0x3f800000    # 1.0f

    invoke-virtual {p0, v0}, Landroid/widget/ImageView;->setAlpha(F)V

    return-void
.end method
