.class Lcom/android/camera/ui/FilmStripGestureRecognizer$MyGestureListener;
.super Landroid/view/GestureDetector$SimpleOnGestureListener;
.source "FilmStripGestureRecognizer.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/camera/ui/FilmStripGestureRecognizer;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "MyGestureListener"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/camera/ui/FilmStripGestureRecognizer;


# direct methods
.method private constructor <init>(Lcom/android/camera/ui/FilmStripGestureRecognizer;)V
    .locals 0

    .line 65
    iput-object p1, p0, Lcom/android/camera/ui/FilmStripGestureRecognizer$MyGestureListener;->this$0:Lcom/android/camera/ui/FilmStripGestureRecognizer;

    invoke-direct {p0}, Landroid/view/GestureDetector$SimpleOnGestureListener;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/camera/ui/FilmStripGestureRecognizer;Lcom/android/camera/ui/FilmStripGestureRecognizer$1;)V
    .locals 0

    .line 65
    invoke-direct {p0, p1}, Lcom/android/camera/ui/FilmStripGestureRecognizer$MyGestureListener;-><init>(Lcom/android/camera/ui/FilmStripGestureRecognizer;)V

    return-void
.end method


# virtual methods
.method public onDown(Landroid/view/MotionEvent;)Z
    .locals 3

    .line 87
    iget-object v0, p0, Lcom/android/camera/ui/FilmStripGestureRecognizer$MyGestureListener;->this$0:Lcom/android/camera/ui/FilmStripGestureRecognizer;

    invoke-static {v0}, Lcom/android/camera/ui/FilmStripGestureRecognizer;->access$300(Lcom/android/camera/ui/FilmStripGestureRecognizer;)Lcom/android/camera/ui/FilmStripGestureRecognizer$Listener;

    move-result-object v0

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v1

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v2

    invoke-interface {v0, v1, v2}, Lcom/android/camera/ui/FilmStripGestureRecognizer$Listener;->onDown(FF)Z

    .line 88
    invoke-super {p0, p1}, Landroid/view/GestureDetector$SimpleOnGestureListener;->onDown(Landroid/view/MotionEvent;)Z

    move-result p0

    return p0
.end method

.method public onFling(Landroid/view/MotionEvent;Landroid/view/MotionEvent;FF)Z
    .locals 0

    .line 82
    iget-object p0, p0, Lcom/android/camera/ui/FilmStripGestureRecognizer$MyGestureListener;->this$0:Lcom/android/camera/ui/FilmStripGestureRecognizer;

    invoke-static {p0}, Lcom/android/camera/ui/FilmStripGestureRecognizer;->access$300(Lcom/android/camera/ui/FilmStripGestureRecognizer;)Lcom/android/camera/ui/FilmStripGestureRecognizer$Listener;

    move-result-object p0

    invoke-interface {p0, p3, p4}, Lcom/android/camera/ui/FilmStripGestureRecognizer$Listener;->onFling(FF)Z

    move-result p0

    return p0
.end method

.method public onScroll(Landroid/view/MotionEvent;Landroid/view/MotionEvent;FF)Z
    .locals 7

    .line 72
    :try_start_0
    iget-object p0, p0, Lcom/android/camera/ui/FilmStripGestureRecognizer$MyGestureListener;->this$0:Lcom/android/camera/ui/FilmStripGestureRecognizer;

    invoke-static {p0}, Lcom/android/camera/ui/FilmStripGestureRecognizer;->access$300(Lcom/android/camera/ui/FilmStripGestureRecognizer;)Lcom/android/camera/ui/FilmStripGestureRecognizer$Listener;

    move-result-object v0

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v1

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v2

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getX()F

    move-result v3

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getY()F

    move-result v4

    move v5, p3

    move v6, p4

    invoke-interface/range {v0 .. v6}, Lcom/android/camera/ui/FilmStripGestureRecognizer$Listener;->onScroll(FFFFFF)Z

    move-result p0
    :try_end_0
    .catch Ljava/lang/NullPointerException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    .line 74
    invoke-virtual {p0}, Ljava/lang/NullPointerException;->printStackTrace()V

    const/4 p0, 0x0

    :goto_0
    return p0
.end method
