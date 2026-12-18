.class Lcom/android/camera/ui/TextToast$1;
.super Ljava/lang/Object;
.source "TextToast.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/camera/ui/TextToast;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/camera/ui/TextToast;


# direct methods
.method constructor <init>(Lcom/android/camera/ui/TextToast;)V
    .locals 0

    .line 124
    iput-object p1, p0, Lcom/android/camera/ui/TextToast$1;->this$0:Lcom/android/camera/ui/TextToast;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 127
    iget-object v0, p0, Lcom/android/camera/ui/TextToast$1;->this$0:Lcom/android/camera/ui/TextToast;

    iget-object v0, v0, Lcom/android/camera/ui/TextToast;->mToast:Landroid/widget/FrameLayout;

    if-eqz v0, :cond_0

    .line 128
    invoke-static {v0}, Lcom/android/camera/util/CameraUtil;->fadeOut(Landroid/view/View;)V

    .line 129
    iget-object v0, p0, Lcom/android/camera/ui/TextToast$1;->this$0:Lcom/android/camera/ui/TextToast;

    invoke-static {v0}, Lcom/android/camera/ui/TextToast;->access$000(Lcom/android/camera/ui/TextToast;)Landroid/view/ViewGroup;

    move-result-object v0

    iget-object p0, p0, Lcom/android/camera/ui/TextToast$1;->this$0:Lcom/android/camera/ui/TextToast;

    iget-object p0, p0, Lcom/android/camera/ui/TextToast;->mToast:Landroid/widget/FrameLayout;

    invoke-virtual {v0, p0}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    :cond_0
    return-void
.end method
