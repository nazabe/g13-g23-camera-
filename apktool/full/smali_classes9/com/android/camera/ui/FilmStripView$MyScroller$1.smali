.class Lcom/android/camera/ui/FilmStripView$MyScroller$1;
.super Ljava/lang/Object;
.source "FilmStripView.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/camera/ui/FilmStripView$MyScroller;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/camera/ui/FilmStripView$MyScroller;


# direct methods
.method constructor <init>(Lcom/android/camera/ui/FilmStripView$MyScroller;)V
    .locals 0

    .line 2685
    iput-object p1, p0, Lcom/android/camera/ui/FilmStripView$MyScroller$1;->this$0:Lcom/android/camera/ui/FilmStripView$MyScroller;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 2688
    iget-object v0, p0, Lcom/android/camera/ui/FilmStripView$MyScroller$1;->this$0:Lcom/android/camera/ui/FilmStripView$MyScroller;

    invoke-static {v0}, Lcom/android/camera/ui/FilmStripView$MyScroller;->access$3400(Lcom/android/camera/ui/FilmStripView$MyScroller;)Landroid/widget/Scroller;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Scroller;->computeScrollOffset()Z

    move-result v0

    if-nez v0, :cond_0

    .line 2690
    iget-object p0, p0, Lcom/android/camera/ui/FilmStripView$MyScroller$1;->this$0:Lcom/android/camera/ui/FilmStripView$MyScroller;

    invoke-static {p0}, Lcom/android/camera/ui/FilmStripView$MyScroller;->access$3500(Lcom/android/camera/ui/FilmStripView$MyScroller;)Lcom/android/camera/ui/FilmStripView$MyScroller$Listener;

    move-result-object p0

    invoke-interface {p0}, Lcom/android/camera/ui/FilmStripView$MyScroller$Listener;->onScrollEnd()V

    return-void

    .line 2693
    :cond_0
    iget-object v0, p0, Lcom/android/camera/ui/FilmStripView$MyScroller$1;->this$0:Lcom/android/camera/ui/FilmStripView$MyScroller;

    invoke-static {v0}, Lcom/android/camera/ui/FilmStripView$MyScroller;->access$3500(Lcom/android/camera/ui/FilmStripView$MyScroller;)Lcom/android/camera/ui/FilmStripView$MyScroller$Listener;

    move-result-object v0

    iget-object v1, p0, Lcom/android/camera/ui/FilmStripView$MyScroller$1;->this$0:Lcom/android/camera/ui/FilmStripView$MyScroller;

    invoke-static {v1}, Lcom/android/camera/ui/FilmStripView$MyScroller;->access$3400(Lcom/android/camera/ui/FilmStripView$MyScroller;)Landroid/widget/Scroller;

    move-result-object v1

    invoke-virtual {v1}, Landroid/widget/Scroller;->getCurrX()I

    move-result v1

    iget-object v2, p0, Lcom/android/camera/ui/FilmStripView$MyScroller$1;->this$0:Lcom/android/camera/ui/FilmStripView$MyScroller;

    invoke-static {v2}, Lcom/android/camera/ui/FilmStripView$MyScroller;->access$3400(Lcom/android/camera/ui/FilmStripView$MyScroller;)Landroid/widget/Scroller;

    move-result-object v2

    invoke-virtual {v2}, Landroid/widget/Scroller;->getCurrY()I

    move-result v2

    invoke-interface {v0, v1, v2}, Lcom/android/camera/ui/FilmStripView$MyScroller$Listener;->onScrollUpdate(II)V

    .line 2694
    iget-object v0, p0, Lcom/android/camera/ui/FilmStripView$MyScroller$1;->this$0:Lcom/android/camera/ui/FilmStripView$MyScroller;

    invoke-static {v0}, Lcom/android/camera/ui/FilmStripView$MyScroller;->access$3600(Lcom/android/camera/ui/FilmStripView$MyScroller;)Landroid/os/Handler;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 2695
    iget-object v0, p0, Lcom/android/camera/ui/FilmStripView$MyScroller$1;->this$0:Lcom/android/camera/ui/FilmStripView$MyScroller;

    invoke-static {v0}, Lcom/android/camera/ui/FilmStripView$MyScroller;->access$3600(Lcom/android/camera/ui/FilmStripView$MyScroller;)Landroid/os/Handler;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
