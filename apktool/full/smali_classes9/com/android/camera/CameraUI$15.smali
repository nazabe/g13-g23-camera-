.class Lcom/android/camera/CameraUI$15;
.super Ljava/lang/Object;
.source "CameraUI.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/CameraUI;->setTopBarEnableForVideo(Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/camera/CameraUI;

.field final synthetic val$currentView:Landroid/view/View;

.field final synthetic val$enable:Z


# direct methods
.method constructor <init>(Lcom/android/camera/CameraUI;Landroid/view/View;Z)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 471
    iput-object p1, p0, Lcom/android/camera/CameraUI$15;->this$0:Lcom/android/camera/CameraUI;

    iput-object p2, p0, Lcom/android/camera/CameraUI$15;->val$currentView:Landroid/view/View;

    iput-boolean p3, p0, Lcom/android/camera/CameraUI$15;->val$enable:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 474
    iget-object v0, p0, Lcom/android/camera/CameraUI$15;->val$currentView:Landroid/view/View;

    iget-boolean v1, p0, Lcom/android/camera/CameraUI$15;->val$enable:Z

    invoke-virtual {v0, v1}, Landroid/view/View;->setEnabled(Z)V

    .line 475
    iget-boolean v0, p0, Lcom/android/camera/CameraUI$15;->val$enable:Z

    if-nez v0, :cond_0

    .line 476
    iget-object p0, p0, Lcom/android/camera/CameraUI$15;->val$currentView:Landroid/view/View;

    check-cast p0, Landroid/widget/ImageView;

    const v0, -0x777778

    sget-object v1, Landroid/graphics/PorterDuff$Mode;->MULTIPLY:Landroid/graphics/PorterDuff$Mode;

    invoke-virtual {p0, v0, v1}, Landroid/widget/ImageView;->setColorFilter(ILandroid/graphics/PorterDuff$Mode;)V

    goto :goto_0

    .line 478
    :cond_0
    iget-object p0, p0, Lcom/android/camera/CameraUI$15;->val$currentView:Landroid/view/View;

    check-cast p0, Landroid/widget/ImageView;

    invoke-virtual {p0}, Landroid/widget/ImageView;->clearColorFilter()V

    :goto_0
    return-void
.end method
