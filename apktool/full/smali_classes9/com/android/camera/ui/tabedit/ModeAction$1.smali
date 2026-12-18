.class Lcom/android/camera/ui/tabedit/ModeAction$1;
.super Ljava/lang/Object;
.source "ModeAction.java"

# interfaces
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/ui/tabedit/ModeAction;->translateAnimatorDraws(Z[I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/camera/ui/tabedit/ModeAction;

.field final synthetic val$animatorDrawsIndexs:[I

.field final synthetic val$isFrontToBack:Z


# direct methods
.method constructor <init>(Lcom/android/camera/ui/tabedit/ModeAction;Z[I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 139
    iput-object p1, p0, Lcom/android/camera/ui/tabedit/ModeAction$1;->this$0:Lcom/android/camera/ui/tabedit/ModeAction;

    iput-boolean p2, p0, Lcom/android/camera/ui/tabedit/ModeAction$1;->val$isFrontToBack:Z

    iput-object p3, p0, Lcom/android/camera/ui/tabedit/ModeAction$1;->val$animatorDrawsIndexs:[I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationUpdate(Landroid/animation/ValueAnimator;)V
    .locals 7

    .line 142
    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedFraction()F

    move-result v5

    .line 143
    iget-object p1, p0, Lcom/android/camera/ui/tabedit/ModeAction$1;->this$0:Lcom/android/camera/ui/tabedit/ModeAction;

    invoke-static {p1}, Lcom/android/camera/ui/tabedit/ModeAction;->access$000(Lcom/android/camera/ui/tabedit/ModeAction;)Z

    move-result p1

    if-nez p1, :cond_0

    return-void

    .line 144
    :cond_0
    iget-object p1, p0, Lcom/android/camera/ui/tabedit/ModeAction$1;->this$0:Lcom/android/camera/ui/tabedit/ModeAction;

    invoke-static {p1}, Lcom/android/camera/ui/tabedit/ModeAction;->access$100(Lcom/android/camera/ui/tabedit/ModeAction;)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 145
    iget-object p1, p0, Lcom/android/camera/ui/tabedit/ModeAction$1;->this$0:Lcom/android/camera/ui/tabedit/ModeAction;

    invoke-static {p1}, Lcom/android/camera/ui/tabedit/ModeAction;->access$200(Lcom/android/camera/ui/tabedit/ModeAction;)Ljava/util/List;

    move-result-object v0

    iget-object v1, p0, Lcom/android/camera/ui/tabedit/ModeAction$1;->this$0:Lcom/android/camera/ui/tabedit/ModeAction;

    invoke-static {v1}, Lcom/android/camera/ui/tabedit/ModeAction;->access$300(Lcom/android/camera/ui/tabedit/ModeAction;)Ljava/util/HashMap;

    move-result-object v1

    invoke-static {p1, v0, v1, v5}, Lcom/android/camera/ui/tabedit/ModeAction;->access$400(Lcom/android/camera/ui/tabedit/ModeAction;Ljava/util/List;Ljava/util/HashMap;F)V

    .line 146
    :cond_1
    iget-object v0, p0, Lcom/android/camera/ui/tabedit/ModeAction$1;->this$0:Lcom/android/camera/ui/tabedit/ModeAction;

    invoke-static {v0}, Lcom/android/camera/ui/tabedit/ModeAction;->access$500(Lcom/android/camera/ui/tabedit/ModeAction;)Ljava/util/List;

    move-result-object v1

    iget-object p1, p0, Lcom/android/camera/ui/tabedit/ModeAction$1;->this$0:Lcom/android/camera/ui/tabedit/ModeAction;

    invoke-static {p1}, Lcom/android/camera/ui/tabedit/ModeAction;->access$600(Lcom/android/camera/ui/tabedit/ModeAction;)Ljava/util/HashMap;

    move-result-object v2

    iget-object p1, p0, Lcom/android/camera/ui/tabedit/ModeAction$1;->this$0:Lcom/android/camera/ui/tabedit/ModeAction;

    invoke-static {p1}, Lcom/android/camera/ui/tabedit/ModeAction;->access$700(Lcom/android/camera/ui/tabedit/ModeAction;)Ljava/util/HashMap;

    move-result-object v3

    iget-boolean v4, p0, Lcom/android/camera/ui/tabedit/ModeAction$1;->val$isFrontToBack:Z

    iget-object v6, p0, Lcom/android/camera/ui/tabedit/ModeAction$1;->val$animatorDrawsIndexs:[I

    invoke-static/range {v0 .. v6}, Lcom/android/camera/ui/tabedit/ModeAction;->access$800(Lcom/android/camera/ui/tabedit/ModeAction;Ljava/util/List;Ljava/util/HashMap;Ljava/util/HashMap;ZF[I)V

    return-void
.end method
