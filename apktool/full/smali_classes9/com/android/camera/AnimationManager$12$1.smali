.class Lcom/android/camera/AnimationManager$12$1;
.super Ljava/lang/Object;
.source "AnimationManager.java"

# interfaces
.implements Landroid/animation/Animator$AnimatorListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/AnimationManager$12;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/android/camera/AnimationManager$12;


# direct methods
.method constructor <init>(Lcom/android/camera/AnimationManager$12;)V
    .locals 0

    .line 1319
    iput-object p1, p0, Lcom/android/camera/AnimationManager$12$1;->this$1:Lcom/android/camera/AnimationManager$12;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationCancel(Landroid/animation/Animator;)V
    .locals 0

    .line 0
    return-void
.end method

.method public onAnimationEnd(Landroid/animation/Animator;)V
    .locals 2

    .line 1328
    iget-object p1, p0, Lcom/android/camera/AnimationManager$12$1;->this$1:Lcom/android/camera/AnimationManager$12;

    iget-object p1, p1, Lcom/android/camera/AnimationManager$12;->this$0:Lcom/android/camera/AnimationManager;

    iget-object p1, p1, Lcom/android/camera/AnimationManager;->mPreviewCoverThumbnail:Landroid/widget/ImageView;

    const/high16 v0, 0x3f800000    # 1.0f

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setAlpha(F)V

    .line 1329
    iget-object p1, p0, Lcom/android/camera/AnimationManager$12$1;->this$1:Lcom/android/camera/AnimationManager$12;

    iget-object p1, p1, Lcom/android/camera/AnimationManager$12;->this$0:Lcom/android/camera/AnimationManager;

    iget-object p1, p1, Lcom/android/camera/AnimationManager;->mPreviewCoverThumbnail:Landroid/widget/ImageView;

    const/4 v1, 0x0

    invoke-virtual {p1, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 1330
    iget-object p1, p0, Lcom/android/camera/AnimationManager$12$1;->this$1:Lcom/android/camera/AnimationManager$12;

    iget-object p1, p1, Lcom/android/camera/AnimationManager$12;->this$0:Lcom/android/camera/AnimationManager;

    iget-object p1, p1, Lcom/android/camera/AnimationManager;->mPreviewBackgroundThumbnail:Landroid/widget/ImageView;

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setAlpha(F)V

    .line 1331
    iget-object p1, p0, Lcom/android/camera/AnimationManager$12$1;->this$1:Lcom/android/camera/AnimationManager$12;

    iget-object p1, p1, Lcom/android/camera/AnimationManager$12;->this$0:Lcom/android/camera/AnimationManager;

    iget-object p1, p1, Lcom/android/camera/AnimationManager;->mPreviewBackgroundThumbnail:Landroid/widget/ImageView;

    invoke-virtual {p1, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 1332
    iget-object p0, p0, Lcom/android/camera/AnimationManager$12$1;->this$1:Lcom/android/camera/AnimationManager$12;

    iget-object p0, p0, Lcom/android/camera/AnimationManager$12;->this$0:Lcom/android/camera/AnimationManager;

    iget-object p0, p0, Lcom/android/camera/AnimationManager;->mPreviewCoverThumbnailTips:Landroid/widget/TextView;

    invoke-virtual {p0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    return-void
.end method

.method public onAnimationRepeat(Landroid/animation/Animator;)V
    .locals 0

    .line 0
    return-void
.end method

.method public onAnimationStart(Landroid/animation/Animator;)V
    .locals 1

    .line 1322
    iget-object p1, p0, Lcom/android/camera/AnimationManager$12$1;->this$1:Lcom/android/camera/AnimationManager$12;

    iget-object p1, p1, Lcom/android/camera/AnimationManager$12;->this$0:Lcom/android/camera/AnimationManager;

    iget-object p1, p1, Lcom/android/camera/AnimationManager;->mPreviewCoverThumbnail:Landroid/widget/ImageView;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 1323
    iget-object p0, p0, Lcom/android/camera/AnimationManager$12$1;->this$1:Lcom/android/camera/AnimationManager$12;

    iget-object p0, p0, Lcom/android/camera/AnimationManager$12;->this$0:Lcom/android/camera/AnimationManager;

    iget-object p0, p0, Lcom/android/camera/AnimationManager;->mPreviewBackgroundThumbnail:Landroid/widget/ImageView;

    invoke-virtual {p0, v0}, Landroid/widget/ImageView;->setVisibility(I)V

    return-void
.end method
