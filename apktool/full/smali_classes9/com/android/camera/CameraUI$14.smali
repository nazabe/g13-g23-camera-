.class Lcom/android/camera/CameraUI$14;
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

    .line 464
    iput-object p1, p0, Lcom/android/camera/CameraUI$14;->this$0:Lcom/android/camera/CameraUI;

    iput-object p2, p0, Lcom/android/camera/CameraUI$14;->val$currentView:Landroid/view/View;

    iput-boolean p3, p0, Lcom/android/camera/CameraUI$14;->val$enable:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 467
    iget-object v0, p0, Lcom/android/camera/CameraUI$14;->val$currentView:Landroid/view/View;

    iget-boolean p0, p0, Lcom/android/camera/CameraUI$14;->val$enable:Z

    if-eqz p0, :cond_0

    const/4 p0, 0x0

    goto :goto_0

    :cond_0
    const/16 p0, 0x8

    :goto_0
    invoke-virtual {v0, p0}, Landroid/view/View;->setVisibility(I)V

    return-void
.end method
