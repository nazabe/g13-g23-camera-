.class Lcom/android/camera/ui/RotateAnimLayout$1;
.super Ljava/lang/Object;
.source "RotateAnimLayout.java"

# interfaces
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/ui/RotateAnimLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/camera/ui/RotateAnimLayout;


# direct methods
.method constructor <init>(Lcom/android/camera/ui/RotateAnimLayout;)V
    .locals 0

    .line 32
    iput-object p1, p0, Lcom/android/camera/ui/RotateAnimLayout$1;->this$0:Lcom/android/camera/ui/RotateAnimLayout;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationUpdate(Landroid/animation/ValueAnimator;)V
    .locals 1

    .line 35
    iget-object v0, p0, Lcom/android/camera/ui/RotateAnimLayout$1;->this$0:Lcom/android/camera/ui/RotateAnimLayout;

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    invoke-static {v0, p1}, Lcom/android/camera/ui/RotateAnimLayout;->access$002(Lcom/android/camera/ui/RotateAnimLayout;I)I

    .line 36
    iget-object p1, p0, Lcom/android/camera/ui/RotateAnimLayout$1;->this$0:Lcom/android/camera/ui/RotateAnimLayout;

    invoke-static {p1}, Lcom/android/camera/ui/RotateAnimLayout;->access$000(Lcom/android/camera/ui/RotateAnimLayout;)I

    move-result v0

    add-int/lit16 v0, v0, 0x168

    rem-int/lit16 v0, v0, 0x168

    invoke-static {p1, v0}, Lcom/android/camera/ui/RotateAnimLayout;->access$002(Lcom/android/camera/ui/RotateAnimLayout;I)I

    .line 37
    iget-object p0, p0, Lcom/android/camera/ui/RotateAnimLayout$1;->this$0:Lcom/android/camera/ui/RotateAnimLayout;

    invoke-static {p0}, Lcom/android/camera/ui/RotateAnimLayout;->access$000(Lcom/android/camera/ui/RotateAnimLayout;)I

    move-result p1

    int-to-float p1, p1

    invoke-virtual {p0, p1}, Landroid/widget/FrameLayout;->setRotation(F)V

    return-void
.end method
