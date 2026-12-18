.class Lcom/android/camera/CameraUI$12;
.super Ljava/lang/Object;
.source "CameraUI.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/CameraUI;->setTopBarVisible(Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/camera/CameraUI;

.field final synthetic val$visible:Z


# direct methods
.method constructor <init>(Lcom/android/camera/CameraUI;Z)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 439
    iput-object p1, p0, Lcom/android/camera/CameraUI$12;->this$0:Lcom/android/camera/CameraUI;

    iput-boolean p2, p0, Lcom/android/camera/CameraUI$12;->val$visible:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 442
    iget-boolean v0, p0, Lcom/android/camera/CameraUI$12;->val$visible:Z

    if-eqz v0, :cond_0

    .line 443
    iget-object p0, p0, Lcom/android/camera/CameraUI$12;->this$0:Lcom/android/camera/CameraUI;

    invoke-static {p0}, Lcom/android/camera/CameraUI;->access$000(Lcom/android/camera/CameraUI;)Landroid/widget/FrameLayout;

    move-result-object p0

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Landroid/widget/FrameLayout;->setVisibility(I)V

    goto :goto_0

    .line 445
    :cond_0
    iget-object p0, p0, Lcom/android/camera/CameraUI$12;->this$0:Lcom/android/camera/CameraUI;

    invoke-static {p0}, Lcom/android/camera/CameraUI;->access$000(Lcom/android/camera/CameraUI;)Landroid/widget/FrameLayout;

    move-result-object p0

    const/16 v0, 0x8

    invoke-virtual {p0, v0}, Landroid/widget/FrameLayout;->setVisibility(I)V

    :goto_0
    return-void
.end method
