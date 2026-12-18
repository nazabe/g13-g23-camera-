.class public Lcom/android/camera/ui/FilmStripGestureRecognizer;
.super Ljava/lang/Object;
.source "FilmStripGestureRecognizer.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/camera/ui/FilmStripGestureRecognizer$Listener;,
        Lcom/android/camera/ui/FilmStripGestureRecognizer$MyGestureListener;,
        Lcom/android/camera/ui/FilmStripGestureRecognizer$MyDoubleTapListener;,
        Lcom/android/camera/ui/FilmStripGestureRecognizer$MyScaleListener;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "FilmStripGestureRecognizer"


# instance fields
.field private final mGestureDetector:Landroid/view/GestureDetector;

.field private final mListener:Lcom/android/camera/ui/FilmStripGestureRecognizer$Listener;

.field private final mScaleDetector:Landroid/view/ScaleGestureDetector;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/android/camera/ui/FilmStripGestureRecognizer$Listener;)V
    .locals 3

    .line 48
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 49
    iput-object p2, p0, Lcom/android/camera/ui/FilmStripGestureRecognizer;->mListener:Lcom/android/camera/ui/FilmStripGestureRecognizer$Listener;

    .line 50
    new-instance p2, Landroid/view/GestureDetector;

    new-instance v0, Lcom/android/camera/ui/FilmStripGestureRecognizer$MyGestureListener;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/android/camera/ui/FilmStripGestureRecognizer$MyGestureListener;-><init>(Lcom/android/camera/ui/FilmStripGestureRecognizer;Lcom/android/camera/ui/FilmStripGestureRecognizer$1;)V

    const/4 v2, 0x1

    invoke-direct {p2, p1, v0, v1, v2}, Landroid/view/GestureDetector;-><init>(Landroid/content/Context;Landroid/view/GestureDetector$OnGestureListener;Landroid/os/Handler;Z)V

    iput-object p2, p0, Lcom/android/camera/ui/FilmStripGestureRecognizer;->mGestureDetector:Landroid/view/GestureDetector;

    .line 52
    new-instance v0, Lcom/android/camera/ui/FilmStripGestureRecognizer$MyDoubleTapListener;

    invoke-direct {v0, p0, v1}, Lcom/android/camera/ui/FilmStripGestureRecognizer$MyDoubleTapListener;-><init>(Lcom/android/camera/ui/FilmStripGestureRecognizer;Lcom/android/camera/ui/FilmStripGestureRecognizer$1;)V

    invoke-virtual {p2, v0}, Landroid/view/GestureDetector;->setOnDoubleTapListener(Landroid/view/GestureDetector$OnDoubleTapListener;)V

    .line 53
    new-instance p2, Landroid/view/ScaleGestureDetector;

    new-instance v0, Lcom/android/camera/ui/FilmStripGestureRecognizer$MyScaleListener;

    invoke-direct {v0, p0, v1}, Lcom/android/camera/ui/FilmStripGestureRecognizer$MyScaleListener;-><init>(Lcom/android/camera/ui/FilmStripGestureRecognizer;Lcom/android/camera/ui/FilmStripGestureRecognizer$1;)V

    invoke-direct {p2, p1, v0}, Landroid/view/ScaleGestureDetector;-><init>(Landroid/content/Context;Landroid/view/ScaleGestureDetector$OnScaleGestureListener;)V

    iput-object p2, p0, Lcom/android/camera/ui/FilmStripGestureRecognizer;->mScaleDetector:Landroid/view/ScaleGestureDetector;

    return-void
.end method

.method static synthetic access$300(Lcom/android/camera/ui/FilmStripGestureRecognizer;)Lcom/android/camera/ui/FilmStripGestureRecognizer$Listener;
    .locals 0

    .line 28
    iget-object p0, p0, Lcom/android/camera/ui/FilmStripGestureRecognizer;->mListener:Lcom/android/camera/ui/FilmStripGestureRecognizer$Listener;

    return-object p0
.end method


# virtual methods
.method public onTouchEvent(Landroid/view/MotionEvent;)V
    .locals 2

    .line 58
    iget-object v0, p0, Lcom/android/camera/ui/FilmStripGestureRecognizer;->mGestureDetector:Landroid/view/GestureDetector;

    invoke-virtual {v0, p1}, Landroid/view/GestureDetector;->onTouchEvent(Landroid/view/MotionEvent;)Z

    .line 59
    iget-object v0, p0, Lcom/android/camera/ui/FilmStripGestureRecognizer;->mScaleDetector:Landroid/view/ScaleGestureDetector;

    invoke-virtual {v0, p1}, Landroid/view/ScaleGestureDetector;->onTouchEvent(Landroid/view/MotionEvent;)Z

    .line 60
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    .line 61
    iget-object p0, p0, Lcom/android/camera/ui/FilmStripGestureRecognizer;->mListener:Lcom/android/camera/ui/FilmStripGestureRecognizer$Listener;

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    invoke-interface {p0, v0, p1}, Lcom/android/camera/ui/FilmStripGestureRecognizer$Listener;->onUp(FF)Z

    :cond_0
    return-void
.end method
