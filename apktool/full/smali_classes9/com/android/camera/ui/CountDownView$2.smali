.class Lcom/android/camera/ui/CountDownView$2;
.super Ljava/lang/Object;
.source "CountDownView.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/ui/CountDownView;->cancelCountDown()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/camera/ui/CountDownView;


# direct methods
.method constructor <init>(Lcom/android/camera/ui/CountDownView;)V
    .locals 0

    .line 180
    iput-object p1, p0, Lcom/android/camera/ui/CountDownView$2;->this$0:Lcom/android/camera/ui/CountDownView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 183
    iget-object v0, p0, Lcom/android/camera/ui/CountDownView$2;->this$0:Lcom/android/camera/ui/CountDownView;

    invoke-static {v0}, Lcom/android/camera/ui/CountDownView;->access$300(Lcom/android/camera/ui/CountDownView;)I

    move-result v0

    if-lez v0, :cond_0

    .line 184
    iget-object v0, p0, Lcom/android/camera/ui/CountDownView$2;->this$0:Lcom/android/camera/ui/CountDownView;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/android/camera/ui/CountDownView;->access$302(Lcom/android/camera/ui/CountDownView;I)I

    .line 185
    iget-object v0, p0, Lcom/android/camera/ui/CountDownView$2;->this$0:Lcom/android/camera/ui/CountDownView;

    invoke-static {v0}, Lcom/android/camera/ui/CountDownView;->access$400(Lcom/android/camera/ui/CountDownView;)Landroid/os/Handler;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeMessages(I)V

    .line 186
    iget-object p0, p0, Lcom/android/camera/ui/CountDownView$2;->this$0:Lcom/android/camera/ui/CountDownView;

    const/4 v0, 0x4

    invoke-virtual {p0, v0}, Landroid/widget/FrameLayout;->setVisibility(I)V

    :cond_0
    return-void
.end method
