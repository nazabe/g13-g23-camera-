.class Lcom/android/camera/WideAnglePanoramaUI$4;
.super Ljava/lang/Object;
.source "WideAnglePanoramaUI.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/WideAnglePanoramaUI;->hideSwitcher()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/camera/WideAnglePanoramaUI;


# direct methods
.method constructor <init>(Lcom/android/camera/WideAnglePanoramaUI;)V
    .locals 0

    .line 320
    iput-object p1, p0, Lcom/android/camera/WideAnglePanoramaUI$4;->this$0:Lcom/android/camera/WideAnglePanoramaUI;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 323
    iget-object v0, p0, Lcom/android/camera/WideAnglePanoramaUI$4;->this$0:Lcom/android/camera/WideAnglePanoramaUI;

    invoke-static {v0}, Lcom/android/camera/WideAnglePanoramaUI;->access$100(Lcom/android/camera/WideAnglePanoramaUI;)Lcom/android/camera/CameraActivity;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/android/camera/CameraActivity;->setModeSwipeNavVisible(Z)V

    .line 324
    iget-object v0, p0, Lcom/android/camera/WideAnglePanoramaUI$4;->this$0:Lcom/android/camera/WideAnglePanoramaUI;

    invoke-static {v0}, Lcom/android/camera/WideAnglePanoramaUI;->access$000(Lcom/android/camera/WideAnglePanoramaUI;)Landroid/widget/TextView;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object p0, p0, Lcom/android/camera/WideAnglePanoramaUI$4;->this$0:Lcom/android/camera/WideAnglePanoramaUI;

    invoke-static {p0}, Lcom/android/camera/WideAnglePanoramaUI;->access$000(Lcom/android/camera/WideAnglePanoramaUI;)Landroid/widget/TextView;

    move-result-object p0

    const v0, 0x7f1202e5

    invoke-virtual {p0, v0}, Landroid/widget/TextView;->setText(I)V

    :cond_0
    return-void
.end method
