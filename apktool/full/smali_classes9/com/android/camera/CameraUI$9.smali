.class Lcom/android/camera/CameraUI$9;
.super Ljava/lang/Object;
.source "CameraUI.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/CameraUI;->showAllTopBarIcon()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/camera/CameraUI;

.field final synthetic val$currentView:Landroid/view/View;

.field final synthetic val$position:F


# direct methods
.method constructor <init>(Lcom/android/camera/CameraUI;Landroid/view/View;F)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 300
    iput-object p1, p0, Lcom/android/camera/CameraUI$9;->this$0:Lcom/android/camera/CameraUI;

    iput-object p2, p0, Lcom/android/camera/CameraUI$9;->val$currentView:Landroid/view/View;

    iput p3, p0, Lcom/android/camera/CameraUI$9;->val$position:F

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 303
    iget-object v0, p0, Lcom/android/camera/CameraUI$9;->val$currentView:Landroid/view/View;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 304
    iget-object v0, p0, Lcom/android/camera/CameraUI$9;->val$currentView:Landroid/view/View;

    iget-object v1, p0, Lcom/android/camera/CameraUI$9;->this$0:Lcom/android/camera/CameraUI;

    invoke-static {v1}, Lcom/android/camera/CameraUI;->access$200(Lcom/android/camera/CameraUI;)F

    move-result v1

    iget v2, p0, Lcom/android/camera/CameraUI$9;->val$position:F

    mul-float/2addr v1, v2

    iget-object v2, p0, Lcom/android/camera/CameraUI$9;->this$0:Lcom/android/camera/CameraUI;

    invoke-static {v2}, Lcom/android/camera/CameraUI;->access$300(Lcom/android/camera/CameraUI;)F

    move-result v2

    neg-float v2, v2

    mul-float/2addr v1, v2

    iget-object v2, p0, Lcom/android/camera/CameraUI$9;->this$0:Lcom/android/camera/CameraUI;

    invoke-static {v2}, Lcom/android/camera/CameraUI;->access$400(Lcom/android/camera/CameraUI;)F

    move-result v2

    iget-object p0, p0, Lcom/android/camera/CameraUI$9;->this$0:Lcom/android/camera/CameraUI;

    invoke-static {p0}, Lcom/android/camera/CameraUI;->access$300(Lcom/android/camera/CameraUI;)F

    move-result p0

    neg-float p0, p0

    mul-float/2addr v2, p0

    add-float/2addr v1, v2

    invoke-virtual {v0, v1}, Landroid/view/View;->setX(F)V

    return-void
.end method
