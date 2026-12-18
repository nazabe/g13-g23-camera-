.class Lcom/android/camera/ui/ThumbnailDrawable$1;
.super Ljava/lang/Object;
.source "ThumbnailDrawable.java"

# interfaces
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;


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

.field final synthetic val$mBitmapHeight:I

.field final synthetic val$mBitmapWidth:I


# direct methods
.method constructor <init>(Lcom/android/camera/ui/ThumbnailDrawable;II)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 52
    iput-object p1, p0, Lcom/android/camera/ui/ThumbnailDrawable$1;->this$0:Lcom/android/camera/ui/ThumbnailDrawable;

    iput p2, p0, Lcom/android/camera/ui/ThumbnailDrawable$1;->val$mBitmapWidth:I

    iput p3, p0, Lcom/android/camera/ui/ThumbnailDrawable$1;->val$mBitmapHeight:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationUpdate(Landroid/animation/ValueAnimator;)V
    .locals 2

    .line 55
    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Float;

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    .line 56
    iget-object v0, p0, Lcom/android/camera/ui/ThumbnailDrawable$1;->this$0:Lcom/android/camera/ui/ThumbnailDrawable;

    const/high16 v1, 0x42c80000    # 100.0f

    div-float/2addr p1, v1

    invoke-static {v0, p1}, Lcom/android/camera/ui/ThumbnailDrawable;->access$002(Lcom/android/camera/ui/ThumbnailDrawable;F)F

    .line 57
    iget-object p1, p0, Lcom/android/camera/ui/ThumbnailDrawable$1;->this$0:Lcom/android/camera/ui/ThumbnailDrawable;

    iget v0, p0, Lcom/android/camera/ui/ThumbnailDrawable$1;->val$mBitmapWidth:I

    int-to-float v0, v0

    invoke-static {p1}, Lcom/android/camera/ui/ThumbnailDrawable;->access$000(Lcom/android/camera/ui/ThumbnailDrawable;)F

    move-result v1

    mul-float/2addr v0, v1

    invoke-static {p1, v0}, Lcom/android/camera/ui/ThumbnailDrawable;->access$102(Lcom/android/camera/ui/ThumbnailDrawable;F)F

    .line 58
    iget-object p1, p0, Lcom/android/camera/ui/ThumbnailDrawable$1;->this$0:Lcom/android/camera/ui/ThumbnailDrawable;

    iget v0, p0, Lcom/android/camera/ui/ThumbnailDrawable$1;->val$mBitmapHeight:I

    int-to-float v0, v0

    invoke-static {p1}, Lcom/android/camera/ui/ThumbnailDrawable;->access$000(Lcom/android/camera/ui/ThumbnailDrawable;)F

    move-result v1

    mul-float/2addr v0, v1

    invoke-static {p1, v0}, Lcom/android/camera/ui/ThumbnailDrawable;->access$202(Lcom/android/camera/ui/ThumbnailDrawable;F)F

    .line 59
    iget-object p1, p0, Lcom/android/camera/ui/ThumbnailDrawable$1;->this$0:Lcom/android/camera/ui/ThumbnailDrawable;

    invoke-static {p1}, Lcom/android/camera/ui/ThumbnailDrawable;->access$400(Lcom/android/camera/ui/ThumbnailDrawable;)I

    move-result v0

    invoke-static {p1, v0}, Lcom/android/camera/ui/ThumbnailDrawable;->access$302(Lcom/android/camera/ui/ThumbnailDrawable;I)I

    .line 60
    iget-object p0, p0, Lcom/android/camera/ui/ThumbnailDrawable$1;->this$0:Lcom/android/camera/ui/ThumbnailDrawable;

    invoke-virtual {p0}, Landroid/graphics/drawable/BitmapDrawable;->invalidateSelf()V

    return-void
.end method
