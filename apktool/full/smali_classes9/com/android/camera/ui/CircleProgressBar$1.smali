.class Lcom/android/camera/ui/CircleProgressBar$1;
.super Ljava/lang/Object;
.source "CircleProgressBar.java"

# interfaces
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/ui/CircleProgressBar;->setAnimProgress(I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/camera/ui/CircleProgressBar;


# direct methods
.method constructor <init>(Lcom/android/camera/ui/CircleProgressBar;)V
    .locals 0

    .line 213
    iput-object p1, p0, Lcom/android/camera/ui/CircleProgressBar$1;->this$0:Lcom/android/camera/ui/CircleProgressBar;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationUpdate(Landroid/animation/ValueAnimator;)V
    .locals 3

    .line 216
    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    .line 217
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "current"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "fwc"

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 218
    iget-object v0, p0, Lcom/android/camera/ui/CircleProgressBar$1;->this$0:Lcom/android/camera/ui/CircleProgressBar;

    mul-int/lit16 v1, p1, 0x168

    invoke-static {}, Lcom/android/camera/ui/CircleProgressBar;->access$100()I

    move-result v2

    div-int/2addr v1, v2

    invoke-static {v0, v1}, Lcom/android/camera/ui/CircleProgressBar;->access$002(Lcom/android/camera/ui/CircleProgressBar;I)I

    .line 219
    iget-object v0, p0, Lcom/android/camera/ui/CircleProgressBar$1;->this$0:Lcom/android/camera/ui/CircleProgressBar;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, "%"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/android/camera/ui/CircleProgressBar;->access$202(Lcom/android/camera/ui/CircleProgressBar;Ljava/lang/String;)Ljava/lang/String;

    .line 220
    iget-object p0, p0, Lcom/android/camera/ui/CircleProgressBar$1;->this$0:Lcom/android/camera/ui/CircleProgressBar;

    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    return-void
.end method
