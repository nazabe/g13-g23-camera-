.class Lcom/android/camera/ui/FilmStripGestureRecognizer$MyScaleListener;
.super Landroid/view/ScaleGestureDetector$SimpleOnScaleGestureListener;
.source "FilmStripGestureRecognizer.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/camera/ui/FilmStripGestureRecognizer;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "MyScaleListener"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/camera/ui/FilmStripGestureRecognizer;


# direct methods
.method private constructor <init>(Lcom/android/camera/ui/FilmStripGestureRecognizer;)V
    .locals 0

    .line 114
    iput-object p1, p0, Lcom/android/camera/ui/FilmStripGestureRecognizer$MyScaleListener;->this$0:Lcom/android/camera/ui/FilmStripGestureRecognizer;

    invoke-direct {p0}, Landroid/view/ScaleGestureDetector$SimpleOnScaleGestureListener;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/camera/ui/FilmStripGestureRecognizer;Lcom/android/camera/ui/FilmStripGestureRecognizer$1;)V
    .locals 0

    .line 114
    invoke-direct {p0, p1}, Lcom/android/camera/ui/FilmStripGestureRecognizer$MyScaleListener;-><init>(Lcom/android/camera/ui/FilmStripGestureRecognizer;)V

    return-void
.end method


# virtual methods
.method public onScale(Landroid/view/ScaleGestureDetector;)Z
    .locals 2

    .line 124
    iget-object p0, p0, Lcom/android/camera/ui/FilmStripGestureRecognizer$MyScaleListener;->this$0:Lcom/android/camera/ui/FilmStripGestureRecognizer;

    invoke-static {p0}, Lcom/android/camera/ui/FilmStripGestureRecognizer;->access$300(Lcom/android/camera/ui/FilmStripGestureRecognizer;)Lcom/android/camera/ui/FilmStripGestureRecognizer$Listener;

    move-result-object p0

    invoke-virtual {p1}, Landroid/view/ScaleGestureDetector;->getFocusX()F

    move-result v0

    .line 125
    invoke-virtual {p1}, Landroid/view/ScaleGestureDetector;->getFocusY()F

    move-result v1

    invoke-virtual {p1}, Landroid/view/ScaleGestureDetector;->getScaleFactor()F

    move-result p1

    .line 124
    invoke-interface {p0, v0, v1, p1}, Lcom/android/camera/ui/FilmStripGestureRecognizer$Listener;->onScale(FFF)Z

    move-result p0

    return p0
.end method

.method public onScaleBegin(Landroid/view/ScaleGestureDetector;)Z
    .locals 1

    .line 118
    iget-object p0, p0, Lcom/android/camera/ui/FilmStripGestureRecognizer$MyScaleListener;->this$0:Lcom/android/camera/ui/FilmStripGestureRecognizer;

    invoke-static {p0}, Lcom/android/camera/ui/FilmStripGestureRecognizer;->access$300(Lcom/android/camera/ui/FilmStripGestureRecognizer;)Lcom/android/camera/ui/FilmStripGestureRecognizer$Listener;

    move-result-object p0

    .line 119
    invoke-virtual {p1}, Landroid/view/ScaleGestureDetector;->getFocusX()F

    move-result v0

    invoke-virtual {p1}, Landroid/view/ScaleGestureDetector;->getFocusY()F

    move-result p1

    .line 118
    invoke-interface {p0, v0, p1}, Lcom/android/camera/ui/FilmStripGestureRecognizer$Listener;->onScaleBegin(FF)Z

    move-result p0

    return p0
.end method

.method public onScaleEnd(Landroid/view/ScaleGestureDetector;)V
    .locals 0

    .line 130
    iget-object p0, p0, Lcom/android/camera/ui/FilmStripGestureRecognizer$MyScaleListener;->this$0:Lcom/android/camera/ui/FilmStripGestureRecognizer;

    invoke-static {p0}, Lcom/android/camera/ui/FilmStripGestureRecognizer;->access$300(Lcom/android/camera/ui/FilmStripGestureRecognizer;)Lcom/android/camera/ui/FilmStripGestureRecognizer$Listener;

    move-result-object p0

    invoke-interface {p0}, Lcom/android/camera/ui/FilmStripGestureRecognizer$Listener;->onScaleEnd()V

    return-void
.end method
