.class Lcom/android/camera/ui/ToastText$1;
.super Ljava/lang/Object;
.source "ToastText.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/camera/ui/ToastText;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/camera/ui/ToastText;


# direct methods
.method constructor <init>(Lcom/android/camera/ui/ToastText;)V
    .locals 0

    .line 91
    iput-object p1, p0, Lcom/android/camera/ui/ToastText$1;->this$0:Lcom/android/camera/ui/ToastText;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 94
    iget-object v0, p0, Lcom/android/camera/ui/ToastText$1;->this$0:Lcom/android/camera/ui/ToastText;

    iget-object v0, v0, Lcom/android/camera/ui/ToastText;->mToast:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_0

    .line 95
    invoke-static {v0}, Lcom/android/camera/util/CameraUtil;->fadeOut(Landroid/view/View;)V

    .line 96
    iget-object v0, p0, Lcom/android/camera/ui/ToastText$1;->this$0:Lcom/android/camera/ui/ToastText;

    invoke-static {v0}, Lcom/android/camera/ui/ToastText;->access$000(Lcom/android/camera/ui/ToastText;)Landroid/view/ViewGroup;

    move-result-object v0

    iget-object p0, p0, Lcom/android/camera/ui/ToastText$1;->this$0:Lcom/android/camera/ui/ToastText;

    iget-object p0, p0, Lcom/android/camera/ui/ToastText;->mToast:Landroid/widget/LinearLayout;

    invoke-virtual {v0, p0}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    :cond_0
    return-void
.end method
