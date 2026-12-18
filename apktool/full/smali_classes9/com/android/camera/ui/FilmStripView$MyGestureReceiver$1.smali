.class Lcom/android/camera/ui/FilmStripView$MyGestureReceiver$1;
.super Ljava/lang/Object;
.source "FilmStripView.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/ui/FilmStripView$MyGestureReceiver;->onScroll(FFFFFF)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/android/camera/ui/FilmStripView$MyGestureReceiver;


# direct methods
.method constructor <init>(Lcom/android/camera/ui/FilmStripView$MyGestureReceiver;)V
    .locals 0

    .line 2944
    iput-object p1, p0, Lcom/android/camera/ui/FilmStripView$MyGestureReceiver$1;->this$1:Lcom/android/camera/ui/FilmStripView$MyGestureReceiver;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 0

    .line 2947
    iget-object p0, p0, Lcom/android/camera/ui/FilmStripView$MyGestureReceiver$1;->this$1:Lcom/android/camera/ui/FilmStripView$MyGestureReceiver;

    iget-object p0, p0, Lcom/android/camera/ui/FilmStripView$MyGestureReceiver;->this$0:Lcom/android/camera/ui/FilmStripView;

    invoke-static {p0}, Lcom/android/camera/ui/FilmStripView;->access$700(Lcom/android/camera/ui/FilmStripView;)Lcom/android/camera/CameraActivity;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->switchCamera()V

    return-void
.end method
