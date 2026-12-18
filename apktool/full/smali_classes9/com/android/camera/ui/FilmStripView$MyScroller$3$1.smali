.class Lcom/android/camera/ui/FilmStripView$MyScroller$3$1;
.super Ljava/lang/Object;
.source "FilmStripView.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/ui/FilmStripView$MyScroller$3;->onAnimationEnd(Landroid/animation/Animator;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/android/camera/ui/FilmStripView$MyScroller$3;


# direct methods
.method constructor <init>(Lcom/android/camera/ui/FilmStripView$MyScroller$3;)V
    .locals 0

    .line 2719
    iput-object p1, p0, Lcom/android/camera/ui/FilmStripView$MyScroller$3$1;->this$1:Lcom/android/camera/ui/FilmStripView$MyScroller$3;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 0

    .line 2721
    iget-object p0, p0, Lcom/android/camera/ui/FilmStripView$MyScroller$3$1;->this$1:Lcom/android/camera/ui/FilmStripView$MyScroller$3;

    iget-object p0, p0, Lcom/android/camera/ui/FilmStripView$MyScroller$3;->this$0:Lcom/android/camera/ui/FilmStripView$MyScroller;

    invoke-static {p0}, Lcom/android/camera/ui/FilmStripView$MyScroller;->access$3500(Lcom/android/camera/ui/FilmStripView$MyScroller;)Lcom/android/camera/ui/FilmStripView$MyScroller$Listener;

    move-result-object p0

    invoke-interface {p0}, Lcom/android/camera/ui/FilmStripView$MyScroller$Listener;->onScrollEnd()V

    return-void
.end method
