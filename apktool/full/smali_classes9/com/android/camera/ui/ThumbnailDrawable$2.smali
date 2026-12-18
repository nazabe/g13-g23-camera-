.class Lcom/android/camera/ui/ThumbnailDrawable$2;
.super Ljava/lang/Object;
.source "ThumbnailDrawable.java"

# interfaces
.implements Landroid/animation/Animator$AnimatorListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/ui/ThumbnailDrawable;->onBoundsChange(Landroid/graphics/Rect;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/camera/ui/ThumbnailDrawable;


# direct methods
.method constructor <init>(Lcom/android/camera/ui/ThumbnailDrawable;)V
    .locals 0

    .line 67
    iput-object p1, p0, Lcom/android/camera/ui/ThumbnailDrawable$2;->this$0:Lcom/android/camera/ui/ThumbnailDrawable;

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

    .line 75
    iget-object p1, p0, Lcom/android/camera/ui/ThumbnailDrawable$2;->this$0:Lcom/android/camera/ui/ThumbnailDrawable;

    const/4 v0, 0x2

    new-array v0, v0, [F

    fill-array-data v0, :array_0

    invoke-static {v0}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/android/camera/ui/ThumbnailDrawable;->access$602(Lcom/android/camera/ui/ThumbnailDrawable;Landroid/animation/ValueAnimator;)Landroid/animation/ValueAnimator;

    .line 76
    iget-object p1, p0, Lcom/android/camera/ui/ThumbnailDrawable$2;->this$0:Lcom/android/camera/ui/ThumbnailDrawable;

    invoke-static {p1}, Lcom/android/camera/ui/ThumbnailDrawable;->access$600(Lcom/android/camera/ui/ThumbnailDrawable;)Landroid/animation/ValueAnimator;

    move-result-object p1

    new-instance v0, Lcom/android/camera/ui/ThumbnailDrawable$2$1;

    invoke-direct {v0, p0}, Lcom/android/camera/ui/ThumbnailDrawable$2$1;-><init>(Lcom/android/camera/ui/ThumbnailDrawable$2;)V

    invoke-virtual {p1, v0}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 85
    iget-object p1, p0, Lcom/android/camera/ui/ThumbnailDrawable$2;->this$0:Lcom/android/camera/ui/ThumbnailDrawable;

    invoke-static {p1}, Lcom/android/camera/ui/ThumbnailDrawable;->access$600(Lcom/android/camera/ui/ThumbnailDrawable;)Landroid/animation/ValueAnimator;

    move-result-object p1

    const-wide/16 v0, 0x28

    invoke-virtual {p1, v0, v1}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 86
    iget-object p1, p0, Lcom/android/camera/ui/ThumbnailDrawable$2;->this$0:Lcom/android/camera/ui/ThumbnailDrawable;

    invoke-static {p1}, Lcom/android/camera/ui/ThumbnailDrawable;->access$600(Lcom/android/camera/ui/ThumbnailDrawable;)Landroid/animation/ValueAnimator;

    move-result-object p1

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/animation/ValueAnimator;->setRepeatCount(I)V

    .line 87
    iget-object p0, p0, Lcom/android/camera/ui/ThumbnailDrawable$2;->this$0:Lcom/android/camera/ui/ThumbnailDrawable;

    invoke-static {p0}, Lcom/android/camera/ui/ThumbnailDrawable;->access$600(Lcom/android/camera/ui/ThumbnailDrawable;)Landroid/animation/ValueAnimator;

    move-result-object p0

    invoke-virtual {p0}, Landroid/animation/ValueAnimator;->start()V

    return-void

    :array_0
    .array-data 4
        0x3f800000    # 1.0f
        0x42c80000    # 100.0f
    .end array-data
.end method

.method public onAnimationRepeat(Landroid/animation/Animator;)V
    .locals 0

    .line 0
    return-void
.end method

.method public onAnimationStart(Landroid/animation/Animator;)V
    .locals 0

    .line 70
    iget-object p0, p0, Lcom/android/camera/ui/ThumbnailDrawable$2;->this$0:Lcom/android/camera/ui/ThumbnailDrawable;

    const/4 p1, 0x1

    invoke-static {p0, p1}, Lcom/android/camera/ui/ThumbnailDrawable;->access$502(Lcom/android/camera/ui/ThumbnailDrawable;Z)Z

    return-void
.end method
