.class Lcom/android/camera/ui/PieRenderer$MainHandler;
.super Landroid/os/Handler;
.source "PieRenderer.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/camera/ui/PieRenderer;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "MainHandler"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/camera/ui/PieRenderer;


# direct methods
.method public constructor <init>(Lcom/android/camera/ui/PieRenderer;)V
    .locals 0

    .line 102
    iput-object p1, p0, Lcom/android/camera/ui/PieRenderer$MainHandler;->this$0:Lcom/android/camera/ui/PieRenderer;

    .line 103
    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object p1

    invoke-direct {p0, p1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .locals 1

    .line 107
    iget p1, p1, Landroid/os/Message;->what:I

    const/4 v0, 0x3

    if-eq p1, v0, :cond_0

    goto :goto_0

    .line 109
    :cond_0
    iget-object p1, p0, Lcom/android/camera/ui/PieRenderer$MainHandler;->this$0:Lcom/android/camera/ui/PieRenderer;

    const/4 v0, 0x1

    invoke-static {p1, v0}, Lcom/android/camera/ui/PieRenderer;->access$102(Lcom/android/camera/ui/PieRenderer;Z)Z

    .line 110
    iget-object p1, p0, Lcom/android/camera/ui/PieRenderer$MainHandler;->this$0:Lcom/android/camera/ui/PieRenderer;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lcom/android/camera/ui/PieRenderer;->access$202(Lcom/android/camera/ui/PieRenderer;I)I

    .line 111
    iget-object p1, p0, Lcom/android/camera/ui/PieRenderer$MainHandler;->this$0:Lcom/android/camera/ui/PieRenderer;

    invoke-static {p1}, Lcom/android/camera/ui/PieRenderer;->access$400(Lcom/android/camera/ui/PieRenderer;)Z

    move-result v0

    invoke-static {p1, v0}, Lcom/android/camera/ui/PieRenderer;->access$302(Lcom/android/camera/ui/PieRenderer;Z)Z

    .line 112
    iget-object p0, p0, Lcom/android/camera/ui/PieRenderer$MainHandler;->this$0:Lcom/android/camera/ui/PieRenderer;

    invoke-virtual {p0}, Lcom/android/camera/ui/OverlayRenderer;->update()V

    :goto_0
    return-void
.end method
