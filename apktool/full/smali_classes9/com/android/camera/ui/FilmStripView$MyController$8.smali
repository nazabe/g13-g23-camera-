.class Lcom/android/camera/ui/FilmStripView$MyController$8;
.super Ljava/lang/Object;
.source "FilmStripView.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/ui/FilmStripView$MyController;->stopScale()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/android/camera/ui/FilmStripView$MyController;


# direct methods
.method constructor <init>(Lcom/android/camera/ui/FilmStripView$MyController;)V
    .locals 0

    .line 2481
    iput-object p1, p0, Lcom/android/camera/ui/FilmStripView$MyController$8;->this$1:Lcom/android/camera/ui/FilmStripView$MyController;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 0

    .line 2484
    iget-object p0, p0, Lcom/android/camera/ui/FilmStripView$MyController$8;->this$1:Lcom/android/camera/ui/FilmStripView$MyController;

    invoke-static {p0}, Lcom/android/camera/ui/FilmStripView$MyController;->access$3100(Lcom/android/camera/ui/FilmStripView$MyController;)Landroid/animation/ValueAnimator;

    move-result-object p0

    invoke-virtual {p0}, Landroid/animation/ValueAnimator;->cancel()V

    return-void
.end method
