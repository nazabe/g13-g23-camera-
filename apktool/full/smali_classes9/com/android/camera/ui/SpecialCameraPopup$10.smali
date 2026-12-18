.class Lcom/android/camera/ui/SpecialCameraPopup$10;
.super Landroid/animation/AnimatorListenerAdapter;
.source "SpecialCameraPopup.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/ui/SpecialCameraPopup;->animateShowPopup()Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/camera/ui/SpecialCameraPopup;


# direct methods
.method constructor <init>(Lcom/android/camera/ui/SpecialCameraPopup;)V
    .locals 0

    .line 1172
    iput-object p1, p0, Lcom/android/camera/ui/SpecialCameraPopup$10;->this$0:Lcom/android/camera/ui/SpecialCameraPopup;

    invoke-direct {p0}, Landroid/animation/AnimatorListenerAdapter;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationEnd(Landroid/animation/Animator;)V
    .locals 1

    .line 1175
    iget-object p1, p0, Lcom/android/camera/ui/SpecialCameraPopup$10;->this$0:Lcom/android/camera/ui/SpecialCameraPopup;

    invoke-virtual {p1}, Lcom/android/camera/ui/SpecialCameraPopup;->showsPopup()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 1176
    iget-object p1, p0, Lcom/android/camera/ui/SpecialCameraPopup$10;->this$0:Lcom/android/camera/ui/SpecialCameraPopup;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lcom/android/camera/ui/SpecialCameraPopup;->access$602(Lcom/android/camera/ui/SpecialCameraPopup;Z)Z

    .line 1177
    iget-object p0, p0, Lcom/android/camera/ui/SpecialCameraPopup$10;->this$0:Lcom/android/camera/ui/SpecialCameraPopup;

    invoke-static {p0}, Lcom/android/camera/ui/SpecialCameraPopup;->access$400(Lcom/android/camera/ui/SpecialCameraPopup;)Landroid/view/View;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/View;->requestLayout()V

    :cond_0
    return-void
.end method
