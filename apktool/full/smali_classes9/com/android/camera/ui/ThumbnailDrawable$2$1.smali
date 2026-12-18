.class Lcom/android/camera/ui/ThumbnailDrawable$2$1;
.super Ljava/lang/Object;
.source "ThumbnailDrawable.java"

# interfaces
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/ui/ThumbnailDrawable$2;->onAnimationEnd(Landroid/animation/Animator;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/android/camera/ui/ThumbnailDrawable$2;


# direct methods
.method constructor <init>(Lcom/android/camera/ui/ThumbnailDrawable$2;)V
    .locals 0

    .line 76
    iput-object p1, p0, Lcom/android/camera/ui/ThumbnailDrawable$2$1;->this$1:Lcom/android/camera/ui/ThumbnailDrawable$2;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationUpdate(Landroid/animation/ValueAnimator;)V
    .locals 2

    .line 79
    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Float;

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    .line 80
    iget-object v0, p0, Lcom/android/camera/ui/ThumbnailDrawable$2$1;->this$1:Lcom/android/camera/ui/ThumbnailDrawable$2;

    iget-object v0, v0, Lcom/android/camera/ui/ThumbnailDrawable$2;->this$0:Lcom/android/camera/ui/ThumbnailDrawable;

    const/high16 v1, 0x42c80000    # 100.0f

    div-float/2addr p1, v1

    invoke-static {v0, p1}, Lcom/android/camera/ui/ThumbnailDrawable;->access$702(Lcom/android/camera/ui/ThumbnailDrawable;F)F

    .line 81
    iget-object p1, p0, Lcom/android/camera/ui/ThumbnailDrawable$2$1;->this$1:Lcom/android/camera/ui/ThumbnailDrawable$2;

    iget-object p1, p1, Lcom/android/camera/ui/ThumbnailDrawable$2;->this$0:Lcom/android/camera/ui/ThumbnailDrawable;

    invoke-static {p1}, Lcom/android/camera/ui/ThumbnailDrawable;->access$400(Lcom/android/camera/ui/ThumbnailDrawable;)I

    move-result v0

    rsub-int v0, v0, 0xff

    int-to-float v0, v0

    iget-object v1, p0, Lcom/android/camera/ui/ThumbnailDrawable$2$1;->this$1:Lcom/android/camera/ui/ThumbnailDrawable$2;

    iget-object v1, v1, Lcom/android/camera/ui/ThumbnailDrawable$2;->this$0:Lcom/android/camera/ui/ThumbnailDrawable;

    invoke-static {v1}, Lcom/android/camera/ui/ThumbnailDrawable;->access$700(Lcom/android/camera/ui/ThumbnailDrawable;)F

    move-result v1

    mul-float/2addr v0, v1

    float-to-int v0, v0

    iget-object v1, p0, Lcom/android/camera/ui/ThumbnailDrawable$2$1;->this$1:Lcom/android/camera/ui/ThumbnailDrawable$2;

    iget-object v1, v1, Lcom/android/camera/ui/ThumbnailDrawable$2;->this$0:Lcom/android/camera/ui/ThumbnailDrawable;

    invoke-static {v1}, Lcom/android/camera/ui/ThumbnailDrawable;->access$400(Lcom/android/camera/ui/ThumbnailDrawable;)I

    move-result v1

    add-int/2addr v0, v1

    invoke-static {p1, v0}, Lcom/android/camera/ui/ThumbnailDrawable;->access$302(Lcom/android/camera/ui/ThumbnailDrawable;I)I

    .line 82
    iget-object p0, p0, Lcom/android/camera/ui/ThumbnailDrawable$2$1;->this$1:Lcom/android/camera/ui/ThumbnailDrawable$2;

    iget-object p0, p0, Lcom/android/camera/ui/ThumbnailDrawable$2;->this$0:Lcom/android/camera/ui/ThumbnailDrawable;

    invoke-virtual {p0}, Landroid/graphics/drawable/BitmapDrawable;->invalidateSelf()V

    return-void
.end method
