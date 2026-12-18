.class Lcom/android/camera/ui/FilmStripView$MyGestureReceiver;
.super Ljava/lang/Object;
.source "FilmStripView.java"

# interfaces
.implements Lcom/android/camera/ui/FilmStripGestureRecognizer$Listener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/camera/ui/FilmStripView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "MyGestureReceiver"
.end annotation


# instance fields
.field private mMaxScale:F

.field private mScaleTrend:F

.field final synthetic this$0:Lcom/android/camera/ui/FilmStripView;


# direct methods
.method private constructor <init>(Lcom/android/camera/ui/FilmStripView;)V
    .locals 0

    .line 2795
    iput-object p1, p0, Lcom/android/camera/ui/FilmStripView$MyGestureReceiver;->this$0:Lcom/android/camera/ui/FilmStripView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/camera/ui/FilmStripView;Lcom/android/camera/ui/FilmStripView$1;)V
    .locals 0

    .line 2795
    invoke-direct {p0, p1}, Lcom/android/camera/ui/FilmStripView$MyGestureReceiver;-><init>(Lcom/android/camera/ui/FilmStripView;)V

    return-void
.end method


# virtual methods
.method public onDoubleTap(FF)Z
    .locals 4

    .line 2835
    iget-object v0, p0, Lcom/android/camera/ui/FilmStripView$MyGestureReceiver;->this$0:Lcom/android/camera/ui/FilmStripView;

    invoke-static {v0}, Lcom/android/camera/ui/FilmStripView;->access$1100(Lcom/android/camera/ui/FilmStripView;)[Lcom/android/camera/ui/FilmStripView$ViewItem;

    move-result-object v0

    const/4 v1, 0x2

    aget-object v0, v0, v1

    .line 2836
    iget-object v1, p0, Lcom/android/camera/ui/FilmStripView$MyGestureReceiver;->this$0:Lcom/android/camera/ui/FilmStripView;

    invoke-virtual {v1}, Lcom/android/camera/ui/FilmStripView;->inFilmStrip()Z

    move-result v1

    const/4 v2, 0x1

    if-eqz v1, :cond_0

    if-eqz v0, :cond_0

    .line 2837
    iget-object p0, p0, Lcom/android/camera/ui/FilmStripView$MyGestureReceiver;->this$0:Lcom/android/camera/ui/FilmStripView;

    invoke-static {p0}, Lcom/android/camera/ui/FilmStripView;->access$1800(Lcom/android/camera/ui/FilmStripView;)Lcom/android/camera/ui/FilmStripView$MyController;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/camera/ui/FilmStripView$MyController;->goToFullScreen()V

    return v2

    .line 2839
    :cond_0
    iget-object v1, p0, Lcom/android/camera/ui/FilmStripView$MyGestureReceiver;->this$0:Lcom/android/camera/ui/FilmStripView;

    invoke-static {v1}, Lcom/android/camera/ui/FilmStripView;->access$2200(Lcom/android/camera/ui/FilmStripView;)F

    move-result v1

    const/high16 v3, 0x3f800000    # 1.0f

    cmpg-float v1, v1, v3

    const/4 v3, 0x0

    if-ltz v1, :cond_4

    iget-object v1, p0, Lcom/android/camera/ui/FilmStripView$MyGestureReceiver;->this$0:Lcom/android/camera/ui/FilmStripView;

    invoke-virtual {v1}, Lcom/android/camera/ui/FilmStripView;->inCameraFullscreen()Z

    move-result v1

    if-eqz v1, :cond_1

    goto :goto_0

    :cond_1
    if-nez v0, :cond_2

    return v3

    .line 2845
    :cond_2
    iget-object v1, p0, Lcom/android/camera/ui/FilmStripView$MyGestureReceiver;->this$0:Lcom/android/camera/ui/FilmStripView;

    invoke-static {v1}, Lcom/android/camera/ui/FilmStripView;->access$1800(Lcom/android/camera/ui/FilmStripView;)Lcom/android/camera/ui/FilmStripView$MyController;

    move-result-object v1

    invoke-virtual {v1, v3}, Lcom/android/camera/ui/FilmStripView$MyController;->stopScrolling(Z)Z

    move-result v1

    if-nez v1, :cond_3

    return v3

    .line 2848
    :cond_3
    iget-object v1, p0, Lcom/android/camera/ui/FilmStripView$MyGestureReceiver;->this$0:Lcom/android/camera/ui/FilmStripView;

    invoke-static {v1}, Lcom/android/camera/ui/FilmStripView;->access$100(Lcom/android/camera/ui/FilmStripView;)Lcom/android/camera/ui/FilmStripView$Listener;

    move-result-object v1

    invoke-interface {v1, v3}, Lcom/android/camera/ui/FilmStripView$Listener;->setSystemDecorsVisibility(Z)V

    .line 2849
    iget-object p0, p0, Lcom/android/camera/ui/FilmStripView$MyGestureReceiver;->this$0:Lcom/android/camera/ui/FilmStripView;

    invoke-static {p0}, Lcom/android/camera/ui/FilmStripView;->access$1800(Lcom/android/camera/ui/FilmStripView;)Lcom/android/camera/ui/FilmStripView$MyController;

    move-result-object p0

    invoke-static {p0, v0, p1, p2}, Lcom/android/camera/ui/FilmStripView$MyController;->access$3900(Lcom/android/camera/ui/FilmStripView$MyController;Lcom/android/camera/ui/FilmStripView$ViewItem;FF)V

    return v2

    :cond_4
    :goto_0
    return v3
.end method

.method public onDown(FF)Z
    .locals 0

    .line 2855
    iget-object p1, p0, Lcom/android/camera/ui/FilmStripView$MyGestureReceiver;->this$0:Lcom/android/camera/ui/FilmStripView;

    invoke-static {p1}, Lcom/android/camera/ui/FilmStripView;->access$1800(Lcom/android/camera/ui/FilmStripView;)Lcom/android/camera/ui/FilmStripView$MyController;

    move-result-object p1

    invoke-static {p1}, Lcom/android/camera/ui/FilmStripView$MyController;->access$300(Lcom/android/camera/ui/FilmStripView$MyController;)V

    .line 2856
    iget-object p0, p0, Lcom/android/camera/ui/FilmStripView$MyGestureReceiver;->this$0:Lcom/android/camera/ui/FilmStripView;

    invoke-static {p0}, Lcom/android/camera/ui/FilmStripView;->access$1800(Lcom/android/camera/ui/FilmStripView;)Lcom/android/camera/ui/FilmStripView$MyController;

    move-result-object p0

    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Lcom/android/camera/ui/FilmStripView$MyController;->stopScrolling(Z)Z

    move-result p0

    if-nez p0, :cond_0

    return p1

    :cond_0
    const/4 p0, 0x1

    return p0
.end method

.method public onFling(FF)Z
    .locals 4

    .line 3023
    iget-object v0, p0, Lcom/android/camera/ui/FilmStripView$MyGestureReceiver;->this$0:Lcom/android/camera/ui/FilmStripView;

    invoke-static {v0}, Lcom/android/camera/ui/FilmStripView;->access$4900(Lcom/android/camera/ui/FilmStripView;)Lcom/android/camera/PreviewGestures;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/android/camera/ui/FilmStripView$MyGestureReceiver;->this$0:Lcom/android/camera/ui/FilmStripView;

    invoke-static {v0}, Lcom/android/camera/ui/FilmStripView;->access$4900(Lcom/android/camera/ui/FilmStripView;)Lcom/android/camera/PreviewGestures;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/PreviewGestures;->waitUntilNextDown()Z

    move-result v0

    if-eqz v0, :cond_0

    return v1

    .line 3025
    :cond_0
    iget-object v0, p0, Lcom/android/camera/ui/FilmStripView$MyGestureReceiver;->this$0:Lcom/android/camera/ui/FilmStripView;

    invoke-static {v0}, Lcom/android/camera/ui/FilmStripView;->access$1100(Lcom/android/camera/ui/FilmStripView;)[Lcom/android/camera/ui/FilmStripView$ViewItem;

    move-result-object v0

    const/4 v2, 0x2

    aget-object v0, v0, v2

    if-nez v0, :cond_1

    return v1

    .line 3029
    :cond_1
    iget-object v2, p0, Lcom/android/camera/ui/FilmStripView$MyGestureReceiver;->this$0:Lcom/android/camera/ui/FilmStripView;

    invoke-static {v2}, Lcom/android/camera/ui/FilmStripView;->access$2400(Lcom/android/camera/ui/FilmStripView;)Lcom/android/camera/ui/FilmStripView$DataAdapter;

    move-result-object v2

    invoke-virtual {v0}, Lcom/android/camera/ui/FilmStripView$ViewItem;->getId()I

    move-result v3

    invoke-interface {v2, v3}, Lcom/android/camera/ui/FilmStripView$DataAdapter;->canSwipeInFullScreen(I)Z

    move-result v2

    if-nez v2, :cond_2

    return v1

    .line 3032
    :cond_2
    iget-object v2, p0, Lcom/android/camera/ui/FilmStripView$MyGestureReceiver;->this$0:Lcom/android/camera/ui/FilmStripView;

    invoke-static {v2}, Lcom/android/camera/ui/FilmStripView;->access$1800(Lcom/android/camera/ui/FilmStripView;)Lcom/android/camera/ui/FilmStripView$MyController;

    move-result-object v2

    invoke-virtual {v2}, Lcom/android/camera/ui/FilmStripView$MyController;->isZoomStarted()Z

    move-result v2

    const/4 v3, 0x1

    if-eqz v2, :cond_3

    .line 3034
    iget-object p0, p0, Lcom/android/camera/ui/FilmStripView$MyGestureReceiver;->this$0:Lcom/android/camera/ui/FilmStripView;

    invoke-static {p0}, Lcom/android/camera/ui/FilmStripView;->access$1800(Lcom/android/camera/ui/FilmStripView;)Lcom/android/camera/ui/FilmStripView$MyController;

    move-result-object p0

    invoke-virtual {p0, p1, p2}, Lcom/android/camera/ui/FilmStripView$MyController;->flingInsideZoomView(FF)V

    return v3

    .line 3037
    :cond_3
    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result v2

    invoke-static {p2}, Ljava/lang/Math;->abs(F)F

    move-result p2

    cmpg-float p2, v2, p2

    if-gez p2, :cond_4

    return v3

    .line 3044
    :cond_4
    iget-object p2, p0, Lcom/android/camera/ui/FilmStripView$MyGestureReceiver;->this$0:Lcom/android/camera/ui/FilmStripView;

    invoke-virtual {p2}, Lcom/android/camera/ui/FilmStripView;->inFilmStrip()Z

    move-result p2

    if-eqz p2, :cond_a

    .line 3045
    invoke-virtual {v0}, Lcom/android/camera/ui/FilmStripView$ViewItem;->getCenterX()I

    move-result p2

    const/4 v0, 0x0

    cmpl-float v0, p1, v0

    const/16 v2, 0x190

    if-lez v0, :cond_7

    .line 3048
    iget-object v0, p0, Lcom/android/camera/ui/FilmStripView$MyGestureReceiver;->this$0:Lcom/android/camera/ui/FilmStripView;

    invoke-static {v0}, Lcom/android/camera/ui/FilmStripView;->access$1500(Lcom/android/camera/ui/FilmStripView;)I

    move-result v0

    if-le v0, p2, :cond_5

    .line 3050
    iget-object p0, p0, Lcom/android/camera/ui/FilmStripView$MyGestureReceiver;->this$0:Lcom/android/camera/ui/FilmStripView;

    invoke-static {p0}, Lcom/android/camera/ui/FilmStripView;->access$1800(Lcom/android/camera/ui/FilmStripView;)Lcom/android/camera/ui/FilmStripView$MyController;

    move-result-object p0

    invoke-virtual {p0, p2, v2, v3}, Lcom/android/camera/ui/FilmStripView$MyController;->scrollToPosition(IIZ)V

    return v3

    .line 3054
    :cond_5
    iget-object p2, p0, Lcom/android/camera/ui/FilmStripView$MyGestureReceiver;->this$0:Lcom/android/camera/ui/FilmStripView;

    invoke-static {p2}, Lcom/android/camera/ui/FilmStripView;->access$1100(Lcom/android/camera/ui/FilmStripView;)[Lcom/android/camera/ui/FilmStripView$ViewItem;

    move-result-object p2

    aget-object p2, p2, v3

    if-nez p2, :cond_6

    return v1

    .line 3058
    :cond_6
    iget-object v0, p0, Lcom/android/camera/ui/FilmStripView$MyGestureReceiver;->this$0:Lcom/android/camera/ui/FilmStripView;

    invoke-static {v0}, Lcom/android/camera/ui/FilmStripView;->access$1800(Lcom/android/camera/ui/FilmStripView;)Lcom/android/camera/ui/FilmStripView$MyController;

    move-result-object v0

    .line 3059
    invoke-virtual {p2}, Lcom/android/camera/ui/FilmStripView$ViewItem;->getCenterX()I

    move-result p2

    .line 3058
    invoke-virtual {v0, p2, v2, v3}, Lcom/android/camera/ui/FilmStripView$MyController;->scrollToPosition(IIZ)V

    goto :goto_0

    .line 3061
    :cond_7
    iget-object v0, p0, Lcom/android/camera/ui/FilmStripView$MyGestureReceiver;->this$0:Lcom/android/camera/ui/FilmStripView;

    invoke-static {v0}, Lcom/android/camera/ui/FilmStripView;->access$1800(Lcom/android/camera/ui/FilmStripView;)Lcom/android/camera/ui/FilmStripView$MyController;

    move-result-object v0

    invoke-virtual {v0, v1}, Lcom/android/camera/ui/FilmStripView$MyController;->stopScrolling(Z)Z

    move-result v0

    if-eqz v0, :cond_a

    .line 3062
    iget-object v0, p0, Lcom/android/camera/ui/FilmStripView$MyGestureReceiver;->this$0:Lcom/android/camera/ui/FilmStripView;

    invoke-static {v0}, Lcom/android/camera/ui/FilmStripView;->access$1500(Lcom/android/camera/ui/FilmStripView;)I

    move-result v0

    if-ge v0, p2, :cond_8

    .line 3064
    iget-object p0, p0, Lcom/android/camera/ui/FilmStripView$MyGestureReceiver;->this$0:Lcom/android/camera/ui/FilmStripView;

    invoke-static {p0}, Lcom/android/camera/ui/FilmStripView;->access$1800(Lcom/android/camera/ui/FilmStripView;)Lcom/android/camera/ui/FilmStripView$MyController;

    move-result-object p0

    invoke-virtual {p0, p2, v2, v3}, Lcom/android/camera/ui/FilmStripView$MyController;->scrollToPosition(IIZ)V

    return v3

    .line 3068
    :cond_8
    iget-object p2, p0, Lcom/android/camera/ui/FilmStripView$MyGestureReceiver;->this$0:Lcom/android/camera/ui/FilmStripView;

    invoke-static {p2}, Lcom/android/camera/ui/FilmStripView;->access$1100(Lcom/android/camera/ui/FilmStripView;)[Lcom/android/camera/ui/FilmStripView$ViewItem;

    move-result-object p2

    const/4 v0, 0x3

    aget-object p2, p2, v0

    if-nez p2, :cond_9

    return v1

    .line 3072
    :cond_9
    iget-object v0, p0, Lcom/android/camera/ui/FilmStripView$MyGestureReceiver;->this$0:Lcom/android/camera/ui/FilmStripView;

    invoke-static {v0}, Lcom/android/camera/ui/FilmStripView;->access$1800(Lcom/android/camera/ui/FilmStripView;)Lcom/android/camera/ui/FilmStripView$MyController;

    move-result-object v0

    .line 3073
    invoke-virtual {p2}, Lcom/android/camera/ui/FilmStripView$ViewItem;->getCenterX()I

    move-result p2

    .line 3072
    invoke-virtual {v0, p2, v2, v3}, Lcom/android/camera/ui/FilmStripView$MyController;->scrollToPosition(IIZ)V

    .line 3074
    iget-object p2, p0, Lcom/android/camera/ui/FilmStripView$MyGestureReceiver;->this$0:Lcom/android/camera/ui/FilmStripView;

    invoke-static {p2}, Lcom/android/camera/ui/FilmStripView;->access$2100(Lcom/android/camera/ui/FilmStripView;)I

    move-result p2

    if-ne p2, v3, :cond_a

    .line 3075
    iget-object p2, p0, Lcom/android/camera/ui/FilmStripView$MyGestureReceiver;->this$0:Lcom/android/camera/ui/FilmStripView;

    invoke-static {p2}, Lcom/android/camera/ui/FilmStripView;->access$1800(Lcom/android/camera/ui/FilmStripView;)Lcom/android/camera/ui/FilmStripView$MyController;

    move-result-object p2

    invoke-virtual {p2}, Lcom/android/camera/ui/FilmStripView$MyController;->goToFilmStrip()V

    .line 3081
    :cond_a
    :goto_0
    iget-object p2, p0, Lcom/android/camera/ui/FilmStripView$MyGestureReceiver;->this$0:Lcom/android/camera/ui/FilmStripView;

    invoke-static {p2}, Lcom/android/camera/ui/FilmStripView;->access$2200(Lcom/android/camera/ui/FilmStripView;)F

    move-result p2

    const/high16 v0, 0x3f000000    # 0.5f

    cmpl-float p2, p2, v0

    if-nez p2, :cond_b

    .line 3082
    iget-object p0, p0, Lcom/android/camera/ui/FilmStripView$MyGestureReceiver;->this$0:Lcom/android/camera/ui/FilmStripView;

    invoke-static {p0}, Lcom/android/camera/ui/FilmStripView;->access$1800(Lcom/android/camera/ui/FilmStripView;)Lcom/android/camera/ui/FilmStripView$MyController;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/android/camera/ui/FilmStripView$MyController;->fling(F)V

    :cond_b
    return v3
.end method

.method public onScale(FFF)Z
    .locals 10

    .line 3103
    iget-object v0, p0, Lcom/android/camera/ui/FilmStripView$MyGestureReceiver;->this$0:Lcom/android/camera/ui/FilmStripView;

    invoke-virtual {v0}, Lcom/android/camera/ui/FilmStripView;->inCameraFullscreen()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    return v1

    .line 3107
    :cond_0
    iget v0, p0, Lcom/android/camera/ui/FilmStripView$MyGestureReceiver;->mScaleTrend:F

    const v2, 0x3e99999a    # 0.3f

    mul-float/2addr v0, v2

    const v2, 0x3f333333    # 0.7f

    mul-float/2addr v2, p3

    add-float/2addr v0, v2

    iput v0, p0, Lcom/android/camera/ui/FilmStripView$MyGestureReceiver;->mScaleTrend:F

    .line 3108
    iget-object v0, p0, Lcom/android/camera/ui/FilmStripView$MyGestureReceiver;->this$0:Lcom/android/camera/ui/FilmStripView;

    invoke-static {v0}, Lcom/android/camera/ui/FilmStripView;->access$2200(Lcom/android/camera/ui/FilmStripView;)F

    move-result v0

    mul-float/2addr v0, p3

    .line 3109
    iget-object p3, p0, Lcom/android/camera/ui/FilmStripView$MyGestureReceiver;->this$0:Lcom/android/camera/ui/FilmStripView;

    invoke-static {p3}, Lcom/android/camera/ui/FilmStripView;->access$2200(Lcom/android/camera/ui/FilmStripView;)F

    move-result p3

    const/high16 v2, 0x3f800000    # 1.0f

    cmpg-float p3, p3, v2

    const/4 v3, 0x1

    if-gez p3, :cond_2

    cmpg-float p3, v0, v2

    if-gez p3, :cond_2

    .line 3112
    iget-object p1, p0, Lcom/android/camera/ui/FilmStripView$MyGestureReceiver;->this$0:Lcom/android/camera/ui/FilmStripView;

    invoke-static {p1, v0}, Lcom/android/camera/ui/FilmStripView;->access$2202(Lcom/android/camera/ui/FilmStripView;F)F

    .line 3113
    iget-object p1, p0, Lcom/android/camera/ui/FilmStripView$MyGestureReceiver;->this$0:Lcom/android/camera/ui/FilmStripView;

    invoke-static {p1}, Lcom/android/camera/ui/FilmStripView;->access$2200(Lcom/android/camera/ui/FilmStripView;)F

    move-result p1

    const/high16 p2, 0x3f000000    # 0.5f

    cmpg-float p1, p1, p2

    if-gtz p1, :cond_1

    .line 3114
    iget-object p1, p0, Lcom/android/camera/ui/FilmStripView$MyGestureReceiver;->this$0:Lcom/android/camera/ui/FilmStripView;

    invoke-static {p1, p2}, Lcom/android/camera/ui/FilmStripView;->access$2202(Lcom/android/camera/ui/FilmStripView;F)F

    .line 3116
    :cond_1
    iget-object p0, p0, Lcom/android/camera/ui/FilmStripView$MyGestureReceiver;->this$0:Lcom/android/camera/ui/FilmStripView;

    invoke-virtual {p0}, Landroid/view/ViewGroup;->invalidate()V

    goto/16 :goto_0

    .line 3117
    :cond_2
    iget-object p3, p0, Lcom/android/camera/ui/FilmStripView$MyGestureReceiver;->this$0:Lcom/android/camera/ui/FilmStripView;

    invoke-static {p3}, Lcom/android/camera/ui/FilmStripView;->access$2200(Lcom/android/camera/ui/FilmStripView;)F

    move-result p3

    cmpg-float p3, p3, v2

    if-gez p3, :cond_3

    cmpl-float p3, v0, v2

    if-ltz p3, :cond_3

    .line 3119
    iget-object p1, p0, Lcom/android/camera/ui/FilmStripView$MyGestureReceiver;->this$0:Lcom/android/camera/ui/FilmStripView;

    invoke-static {p1, v2}, Lcom/android/camera/ui/FilmStripView;->access$2202(Lcom/android/camera/ui/FilmStripView;F)F

    .line 3120
    iget-object p1, p0, Lcom/android/camera/ui/FilmStripView$MyGestureReceiver;->this$0:Lcom/android/camera/ui/FilmStripView;

    invoke-static {p1}, Lcom/android/camera/ui/FilmStripView;->access$1800(Lcom/android/camera/ui/FilmStripView;)Lcom/android/camera/ui/FilmStripView$MyController;

    move-result-object p1

    invoke-static {p1}, Lcom/android/camera/ui/FilmStripView$MyController;->access$2500(Lcom/android/camera/ui/FilmStripView$MyController;)V

    .line 3121
    iget-object p1, p0, Lcom/android/camera/ui/FilmStripView$MyGestureReceiver;->this$0:Lcom/android/camera/ui/FilmStripView;

    invoke-virtual {p1}, Landroid/view/ViewGroup;->invalidate()V

    .line 3122
    iget-object p0, p0, Lcom/android/camera/ui/FilmStripView$MyGestureReceiver;->this$0:Lcom/android/camera/ui/FilmStripView;

    invoke-static {p0}, Lcom/android/camera/ui/FilmStripView;->access$1800(Lcom/android/camera/ui/FilmStripView;)Lcom/android/camera/ui/FilmStripView$MyController;

    move-result-object p0

    invoke-static {p0, v1}, Lcom/android/camera/ui/FilmStripView$MyController;->access$500(Lcom/android/camera/ui/FilmStripView$MyController;Z)V

    goto/16 :goto_0

    .line 3123
    :cond_3
    iget-object p3, p0, Lcom/android/camera/ui/FilmStripView$MyGestureReceiver;->this$0:Lcom/android/camera/ui/FilmStripView;

    invoke-static {p3}, Lcom/android/camera/ui/FilmStripView;->access$2200(Lcom/android/camera/ui/FilmStripView;)F

    move-result p3

    cmpl-float p3, p3, v2

    if-ltz p3, :cond_4

    cmpg-float p3, v0, v2

    if-gez p3, :cond_4

    .line 3125
    iget-object p1, p0, Lcom/android/camera/ui/FilmStripView$MyGestureReceiver;->this$0:Lcom/android/camera/ui/FilmStripView;

    invoke-static {p1, v0}, Lcom/android/camera/ui/FilmStripView;->access$2202(Lcom/android/camera/ui/FilmStripView;F)F

    .line 3126
    iget-object p1, p0, Lcom/android/camera/ui/FilmStripView$MyGestureReceiver;->this$0:Lcom/android/camera/ui/FilmStripView;

    invoke-static {p1}, Lcom/android/camera/ui/FilmStripView;->access$1800(Lcom/android/camera/ui/FilmStripView;)Lcom/android/camera/ui/FilmStripView$MyController;

    move-result-object p1

    invoke-static {p1}, Lcom/android/camera/ui/FilmStripView$MyController;->access$5200(Lcom/android/camera/ui/FilmStripView$MyController;)V

    .line 3127
    iget-object p1, p0, Lcom/android/camera/ui/FilmStripView$MyGestureReceiver;->this$0:Lcom/android/camera/ui/FilmStripView;

    invoke-virtual {p1}, Landroid/view/ViewGroup;->invalidate()V

    .line 3128
    iget-object p0, p0, Lcom/android/camera/ui/FilmStripView$MyGestureReceiver;->this$0:Lcom/android/camera/ui/FilmStripView;

    invoke-static {p0}, Lcom/android/camera/ui/FilmStripView;->access$1800(Lcom/android/camera/ui/FilmStripView;)Lcom/android/camera/ui/FilmStripView$MyController;

    move-result-object p0

    invoke-static {p0, v3}, Lcom/android/camera/ui/FilmStripView$MyController;->access$500(Lcom/android/camera/ui/FilmStripView$MyController;Z)V

    goto :goto_0

    .line 3132
    :cond_4
    iget-object p3, p0, Lcom/android/camera/ui/FilmStripView$MyGestureReceiver;->this$0:Lcom/android/camera/ui/FilmStripView;

    invoke-static {p3}, Lcom/android/camera/ui/FilmStripView;->access$1800(Lcom/android/camera/ui/FilmStripView;)Lcom/android/camera/ui/FilmStripView$MyController;

    move-result-object p3

    invoke-virtual {p3}, Lcom/android/camera/ui/FilmStripView$MyController;->isZoomStarted()Z

    move-result p3

    if-nez p3, :cond_5

    .line 3133
    iget-object p3, p0, Lcom/android/camera/ui/FilmStripView$MyGestureReceiver;->this$0:Lcom/android/camera/ui/FilmStripView;

    invoke-static {p3}, Lcom/android/camera/ui/FilmStripView;->access$1800(Lcom/android/camera/ui/FilmStripView;)Lcom/android/camera/ui/FilmStripView$MyController;

    move-result-object p3

    invoke-static {p3, v1}, Lcom/android/camera/ui/FilmStripView$MyController;->access$500(Lcom/android/camera/ui/FilmStripView$MyController;Z)V

    .line 3135
    :cond_5
    iget-object p3, p0, Lcom/android/camera/ui/FilmStripView$MyGestureReceiver;->this$0:Lcom/android/camera/ui/FilmStripView;

    invoke-static {p3}, Lcom/android/camera/ui/FilmStripView;->access$1100(Lcom/android/camera/ui/FilmStripView;)[Lcom/android/camera/ui/FilmStripView$ViewItem;

    move-result-object p3

    const/4 v1, 0x2

    aget-object v4, p3, v1

    .line 3137
    iget p3, p0, Lcom/android/camera/ui/FilmStripView$MyGestureReceiver;->mMaxScale:F

    invoke-static {v0, p3}, Ljava/lang/Math;->min(FF)F

    move-result p3

    .line 3138
    iget-object v0, p0, Lcom/android/camera/ui/FilmStripView$MyGestureReceiver;->this$0:Lcom/android/camera/ui/FilmStripView;

    invoke-static {v0}, Lcom/android/camera/ui/FilmStripView;->access$2200(Lcom/android/camera/ui/FilmStripView;)F

    move-result v0

    cmpl-float v0, p3, v0

    if-nez v0, :cond_6

    return v3

    .line 3141
    :cond_6
    iget-object v0, p0, Lcom/android/camera/ui/FilmStripView$MyGestureReceiver;->this$0:Lcom/android/camera/ui/FilmStripView;

    invoke-static {v0}, Lcom/android/camera/ui/FilmStripView;->access$2200(Lcom/android/camera/ui/FilmStripView;)F

    move-result v0

    div-float v7, p3, v0

    .line 3142
    iget-object v0, p0, Lcom/android/camera/ui/FilmStripView$MyGestureReceiver;->this$0:Lcom/android/camera/ui/FilmStripView;

    invoke-static {v0}, Lcom/android/camera/ui/FilmStripView;->access$2600(Lcom/android/camera/ui/FilmStripView;)Landroid/graphics/Rect;

    move-result-object v0

    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v8

    iget-object v0, p0, Lcom/android/camera/ui/FilmStripView$MyGestureReceiver;->this$0:Lcom/android/camera/ui/FilmStripView;

    invoke-static {v0}, Lcom/android/camera/ui/FilmStripView;->access$2600(Lcom/android/camera/ui/FilmStripView;)Landroid/graphics/Rect;

    move-result-object v0

    invoke-virtual {v0}, Landroid/graphics/Rect;->height()I

    move-result v9

    move v5, p1

    move v6, p2

    invoke-virtual/range {v4 .. v9}, Lcom/android/camera/ui/FilmStripView$ViewItem;->postScale(FFFII)V

    .line 3143
    iget-object p0, p0, Lcom/android/camera/ui/FilmStripView$MyGestureReceiver;->this$0:Lcom/android/camera/ui/FilmStripView;

    invoke-static {p0, p3}, Lcom/android/camera/ui/FilmStripView;->access$2202(Lcom/android/camera/ui/FilmStripView;F)F

    :goto_0
    return v3
.end method

.method public onScaleBegin(FF)Z
    .locals 1

    .line 3089
    iget-object p1, p0, Lcom/android/camera/ui/FilmStripView$MyGestureReceiver;->this$0:Lcom/android/camera/ui/FilmStripView;

    invoke-virtual {p1}, Lcom/android/camera/ui/FilmStripView;->inCameraFullscreen()Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p0, 0x0

    return p0

    .line 3093
    :cond_0
    iget-object p1, p0, Lcom/android/camera/ui/FilmStripView$MyGestureReceiver;->this$0:Lcom/android/camera/ui/FilmStripView;

    invoke-static {p1}, Lcom/android/camera/ui/FilmStripView;->access$5000(Lcom/android/camera/ui/FilmStripView;)V

    const/high16 p1, 0x3f800000    # 1.0f

    .line 3094
    iput p1, p0, Lcom/android/camera/ui/FilmStripView$MyGestureReceiver;->mScaleTrend:F

    .line 3097
    iget-object p2, p0, Lcom/android/camera/ui/FilmStripView$MyGestureReceiver;->this$0:Lcom/android/camera/ui/FilmStripView;

    invoke-static {p2}, Lcom/android/camera/ui/FilmStripView;->access$1800(Lcom/android/camera/ui/FilmStripView;)Lcom/android/camera/ui/FilmStripView$MyController;

    move-result-object p2

    const/4 v0, 0x1

    invoke-static {p2, v0}, Lcom/android/camera/ui/FilmStripView$MyController;->access$5100(Lcom/android/camera/ui/FilmStripView$MyController;Z)F

    move-result p2

    invoke-static {p2, p1}, Ljava/lang/Math;->max(FF)F

    move-result p1

    iput p1, p0, Lcom/android/camera/ui/FilmStripView$MyGestureReceiver;->mMaxScale:F

    return v0
.end method

.method public onScaleEnd()V
    .locals 3

    .line 3150
    iget-object v0, p0, Lcom/android/camera/ui/FilmStripView$MyGestureReceiver;->this$0:Lcom/android/camera/ui/FilmStripView;

    invoke-static {v0}, Lcom/android/camera/ui/FilmStripView;->access$2200(Lcom/android/camera/ui/FilmStripView;)F

    move-result v0

    const v1, 0x3f8ccccd    # 1.1f

    cmpl-float v0, v0, v1

    if-lez v0, :cond_0

    return-void

    .line 3153
    :cond_0
    iget-object v0, p0, Lcom/android/camera/ui/FilmStripView$MyGestureReceiver;->this$0:Lcom/android/camera/ui/FilmStripView;

    invoke-static {v0}, Lcom/android/camera/ui/FilmStripView;->access$1800(Lcom/android/camera/ui/FilmStripView;)Lcom/android/camera/ui/FilmStripView$MyController;

    move-result-object v0

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/android/camera/ui/FilmStripView$MyController;->access$500(Lcom/android/camera/ui/FilmStripView$MyController;Z)V

    .line 3154
    iget-object v0, p0, Lcom/android/camera/ui/FilmStripView$MyGestureReceiver;->this$0:Lcom/android/camera/ui/FilmStripView;

    invoke-static {v0}, Lcom/android/camera/ui/FilmStripView;->access$2200(Lcom/android/camera/ui/FilmStripView;)F

    move-result v0

    const v1, 0x3f19999a    # 0.6f

    cmpg-float v0, v0, v1

    const/high16 v1, 0x3f800000    # 1.0f

    if-gtz v0, :cond_1

    .line 3155
    iget-object v0, p0, Lcom/android/camera/ui/FilmStripView$MyGestureReceiver;->this$0:Lcom/android/camera/ui/FilmStripView;

    invoke-static {v0}, Lcom/android/camera/ui/FilmStripView;->access$1800(Lcom/android/camera/ui/FilmStripView;)Lcom/android/camera/ui/FilmStripView$MyController;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/ui/FilmStripView$MyController;->goToFilmStrip()V

    goto :goto_1

    .line 3156
    :cond_1
    iget v0, p0, Lcom/android/camera/ui/FilmStripView$MyGestureReceiver;->mScaleTrend:F

    cmpl-float v0, v0, v1

    if-gtz v0, :cond_3

    iget-object v0, p0, Lcom/android/camera/ui/FilmStripView$MyGestureReceiver;->this$0:Lcom/android/camera/ui/FilmStripView;

    invoke-static {v0}, Lcom/android/camera/ui/FilmStripView;->access$2200(Lcom/android/camera/ui/FilmStripView;)F

    move-result v0

    const v2, 0x3f666666    # 0.9f

    cmpl-float v0, v0, v2

    if-lez v0, :cond_2

    goto :goto_0

    .line 3163
    :cond_2
    iget-object v0, p0, Lcom/android/camera/ui/FilmStripView$MyGestureReceiver;->this$0:Lcom/android/camera/ui/FilmStripView;

    invoke-static {v0}, Lcom/android/camera/ui/FilmStripView;->access$1800(Lcom/android/camera/ui/FilmStripView;)Lcom/android/camera/ui/FilmStripView$MyController;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/ui/FilmStripView$MyController;->goToFilmStrip()V

    goto :goto_1

    .line 3157
    :cond_3
    :goto_0
    iget-object v0, p0, Lcom/android/camera/ui/FilmStripView$MyGestureReceiver;->this$0:Lcom/android/camera/ui/FilmStripView;

    invoke-static {v0}, Lcom/android/camera/ui/FilmStripView;->access$1800(Lcom/android/camera/ui/FilmStripView;)Lcom/android/camera/ui/FilmStripView$MyController;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/ui/FilmStripView$MyController;->isZoomStarted()Z

    move-result v0

    if-eqz v0, :cond_4

    .line 3158
    iget-object v0, p0, Lcom/android/camera/ui/FilmStripView$MyGestureReceiver;->this$0:Lcom/android/camera/ui/FilmStripView;

    invoke-static {v0, v1}, Lcom/android/camera/ui/FilmStripView;->access$2202(Lcom/android/camera/ui/FilmStripView;F)F

    .line 3159
    iget-object v0, p0, Lcom/android/camera/ui/FilmStripView$MyGestureReceiver;->this$0:Lcom/android/camera/ui/FilmStripView;

    invoke-static {v0}, Lcom/android/camera/ui/FilmStripView;->access$3300(Lcom/android/camera/ui/FilmStripView;)V

    .line 3161
    :cond_4
    iget-object v0, p0, Lcom/android/camera/ui/FilmStripView$MyGestureReceiver;->this$0:Lcom/android/camera/ui/FilmStripView;

    invoke-static {v0}, Lcom/android/camera/ui/FilmStripView;->access$1800(Lcom/android/camera/ui/FilmStripView;)Lcom/android/camera/ui/FilmStripView$MyController;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/ui/FilmStripView$MyController;->goToFullScreen()V

    .line 3165
    :goto_1
    iput v1, p0, Lcom/android/camera/ui/FilmStripView$MyGestureReceiver;->mScaleTrend:F

    return-void
.end method

.method public onScroll(FFFFFF)Z
    .locals 11

    move-object v0, p0

    move v1, p1

    move v2, p2

    move v3, p3

    move v4, p4

    sub-float v5, v1, v3

    float-to-int v5, v5

    sub-float v6, v2, v4

    float-to-int v6, v6

    .line 2943
    iget-object v7, v0, Lcom/android/camera/ui/FilmStripView$MyGestureReceiver;->this$0:Lcom/android/camera/ui/FilmStripView;

    invoke-static {v7}, Lcom/android/camera/ui/FilmStripView;->access$4600(Lcom/android/camera/ui/FilmStripView;)Z

    move-result v7

    const/4 v8, 0x1

    if-eqz v7, :cond_0

    iget-object v7, v0, Lcom/android/camera/ui/FilmStripView$MyGestureReceiver;->this$0:Lcom/android/camera/ui/FilmStripView;

    int-to-float v5, v5

    int-to-float v6, v6

    invoke-static {v7, p1, p2, v5, v6}, Lcom/android/camera/ui/FilmStripView;->access$4700(Lcom/android/camera/ui/FilmStripView;FFFF)Z

    move-result v1

    if-eqz v1, :cond_0

    iget-object v1, v0, Lcom/android/camera/ui/FilmStripView$MyGestureReceiver;->this$0:Lcom/android/camera/ui/FilmStripView;

    invoke-static {v1}, Lcom/android/camera/ui/FilmStripView;->access$700(Lcom/android/camera/ui/FilmStripView;)Lcom/android/camera/CameraActivity;

    move-result-object v1

    invoke-virtual {v1}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f050046

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 2944
    iget-object v1, v0, Lcom/android/camera/ui/FilmStripView$MyGestureReceiver;->this$0:Lcom/android/camera/ui/FilmStripView;

    invoke-static {v1}, Lcom/android/camera/ui/FilmStripView;->access$4800(Lcom/android/camera/ui/FilmStripView;)Landroid/os/Handler;

    move-result-object v1

    new-instance v2, Lcom/android/camera/ui/FilmStripView$MyGestureReceiver$1;

    invoke-direct {v2, p0}, Lcom/android/camera/ui/FilmStripView$MyGestureReceiver$1;-><init>(Lcom/android/camera/ui/FilmStripView$MyGestureReceiver;)V

    const-wide/16 v3, 0xa

    invoke-virtual {v1, v2, v3, v4}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return v8

    .line 2957
    :cond_0
    iget-object v1, v0, Lcom/android/camera/ui/FilmStripView$MyGestureReceiver;->this$0:Lcom/android/camera/ui/FilmStripView;

    invoke-static {v1}, Lcom/android/camera/ui/FilmStripView;->access$4900(Lcom/android/camera/ui/FilmStripView;)Lcom/android/camera/PreviewGestures;

    move-result-object v1

    const/4 v2, 0x0

    if-eqz v1, :cond_1

    iget-object v1, v0, Lcom/android/camera/ui/FilmStripView$MyGestureReceiver;->this$0:Lcom/android/camera/ui/FilmStripView;

    invoke-static {v1}, Lcom/android/camera/ui/FilmStripView;->access$4900(Lcom/android/camera/ui/FilmStripView;)Lcom/android/camera/PreviewGestures;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/camera/PreviewGestures;->waitUntilNextDown()Z

    move-result v1

    if-eqz v1, :cond_1

    return v2

    .line 2959
    :cond_1
    iget-object v1, v0, Lcom/android/camera/ui/FilmStripView$MyGestureReceiver;->this$0:Lcom/android/camera/ui/FilmStripView;

    invoke-static {v1}, Lcom/android/camera/ui/FilmStripView;->access$1100(Lcom/android/camera/ui/FilmStripView;)[Lcom/android/camera/ui/FilmStripView$ViewItem;

    move-result-object v1

    const/4 v5, 0x2

    aget-object v1, v1, v5

    if-nez v1, :cond_2

    return v2

    .line 2963
    :cond_2
    iget-object v6, v0, Lcom/android/camera/ui/FilmStripView$MyGestureReceiver;->this$0:Lcom/android/camera/ui/FilmStripView;

    invoke-static {v6}, Lcom/android/camera/ui/FilmStripView;->access$2400(Lcom/android/camera/ui/FilmStripView;)Lcom/android/camera/ui/FilmStripView$DataAdapter;

    move-result-object v6

    invoke-virtual {v1}, Lcom/android/camera/ui/FilmStripView$ViewItem;->getId()I

    move-result v1

    invoke-interface {v6, v1}, Lcom/android/camera/ui/FilmStripView$DataAdapter;->canSwipeInFullScreen(I)Z

    move-result v1

    if-nez v1, :cond_3

    return v2

    .line 2966
    :cond_3
    iget-object v1, v0, Lcom/android/camera/ui/FilmStripView$MyGestureReceiver;->this$0:Lcom/android/camera/ui/FilmStripView;

    invoke-static {v1}, Lcom/android/camera/ui/FilmStripView;->access$5000(Lcom/android/camera/ui/FilmStripView;)V

    .line 2968
    iget-object v1, v0, Lcom/android/camera/ui/FilmStripView$MyGestureReceiver;->this$0:Lcom/android/camera/ui/FilmStripView;

    invoke-static {v1}, Lcom/android/camera/ui/FilmStripView;->access$1800(Lcom/android/camera/ui/FilmStripView;)Lcom/android/camera/ui/FilmStripView$MyController;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/camera/ui/FilmStripView$MyController;->isZoomStarted()Z

    move-result v1

    if-eqz v1, :cond_4

    .line 2969
    iget-object v1, v0, Lcom/android/camera/ui/FilmStripView$MyGestureReceiver;->this$0:Lcom/android/camera/ui/FilmStripView;

    invoke-static {v1}, Lcom/android/camera/ui/FilmStripView;->access$1100(Lcom/android/camera/ui/FilmStripView;)[Lcom/android/camera/ui/FilmStripView$ViewItem;

    move-result-object v1

    aget-object v1, v1, v5

    .line 2970
    invoke-virtual {v1}, Lcom/android/camera/ui/FilmStripView$ViewItem;->getTranslationX()F

    move-result v2

    sub-float v2, v2, p5

    .line 2971
    invoke-virtual {v1}, Lcom/android/camera/ui/FilmStripView$ViewItem;->getTranslationY()F

    move-result v3

    sub-float v3, v3, p6

    .line 2972
    iget-object v4, v0, Lcom/android/camera/ui/FilmStripView$MyGestureReceiver;->this$0:Lcom/android/camera/ui/FilmStripView;

    invoke-static {v4}, Lcom/android/camera/ui/FilmStripView;->access$2200(Lcom/android/camera/ui/FilmStripView;)F

    move-result v4

    iget-object v5, v0, Lcom/android/camera/ui/FilmStripView$MyGestureReceiver;->this$0:Lcom/android/camera/ui/FilmStripView;

    invoke-static {v5}, Lcom/android/camera/ui/FilmStripView;->access$2200(Lcom/android/camera/ui/FilmStripView;)F

    move-result v5

    iget-object v6, v0, Lcom/android/camera/ui/FilmStripView$MyGestureReceiver;->this$0:Lcom/android/camera/ui/FilmStripView;

    invoke-static {v6}, Lcom/android/camera/ui/FilmStripView;->access$2600(Lcom/android/camera/ui/FilmStripView;)Landroid/graphics/Rect;

    move-result-object v6

    invoke-virtual {v6}, Landroid/graphics/Rect;->width()I

    move-result v6

    iget-object v0, v0, Lcom/android/camera/ui/FilmStripView$MyGestureReceiver;->this$0:Lcom/android/camera/ui/FilmStripView;

    .line 2973
    invoke-static {v0}, Lcom/android/camera/ui/FilmStripView;->access$2600(Lcom/android/camera/ui/FilmStripView;)Landroid/graphics/Rect;

    move-result-object v0

    invoke-virtual {v0}, Landroid/graphics/Rect;->height()I

    move-result v0

    move-object p0, v1

    move p1, v2

    move p2, v3

    move p3, v4

    move p4, v5

    move/from16 p5, v6

    move/from16 p6, v0

    .line 2972
    invoke-virtual/range {p0 .. p6}, Lcom/android/camera/ui/FilmStripView$ViewItem;->updateTransform(FFFFII)V

    return v8

    .line 2976
    :cond_4
    iget-object v1, v0, Lcom/android/camera/ui/FilmStripView$MyGestureReceiver;->this$0:Lcom/android/camera/ui/FilmStripView;

    invoke-static {v1}, Lcom/android/camera/ui/FilmStripView;->access$2200(Lcom/android/camera/ui/FilmStripView;)F

    move-result v1

    div-float v1, p5, v1

    float-to-int v1, v1

    .line 2978
    iget-object v6, v0, Lcom/android/camera/ui/FilmStripView$MyGestureReceiver;->this$0:Lcom/android/camera/ui/FilmStripView;

    invoke-static {v6}, Lcom/android/camera/ui/FilmStripView;->access$1800(Lcom/android/camera/ui/FilmStripView;)Lcom/android/camera/ui/FilmStripView$MyController;

    move-result-object v6

    invoke-virtual {v6, v8}, Lcom/android/camera/ui/FilmStripView$MyController;->stopScrolling(Z)Z

    .line 2979
    iget-object v6, v0, Lcom/android/camera/ui/FilmStripView$MyGestureReceiver;->this$0:Lcom/android/camera/ui/FilmStripView;

    invoke-static {v6}, Lcom/android/camera/ui/FilmStripView;->access$4200(Lcom/android/camera/ui/FilmStripView;)Z

    move-result v6

    if-nez v6, :cond_5

    .line 2980
    iget-object v6, v0, Lcom/android/camera/ui/FilmStripView$MyGestureReceiver;->this$0:Lcom/android/camera/ui/FilmStripView;

    invoke-static {v6, v8}, Lcom/android/camera/ui/FilmStripView;->access$4202(Lcom/android/camera/ui/FilmStripView;Z)Z

    .line 2981
    iget-object v6, v0, Lcom/android/camera/ui/FilmStripView$MyGestureReceiver;->this$0:Lcom/android/camera/ui/FilmStripView;

    invoke-static {v6}, Lcom/android/camera/ui/FilmStripView;->access$1100(Lcom/android/camera/ui/FilmStripView;)[Lcom/android/camera/ui/FilmStripView$ViewItem;

    move-result-object v7

    aget-object v7, v7, v5

    invoke-virtual {v7}, Lcom/android/camera/ui/FilmStripView$ViewItem;->getId()I

    move-result v7

    invoke-static {v6, v7}, Lcom/android/camera/ui/FilmStripView;->access$4502(Lcom/android/camera/ui/FilmStripView;I)I

    .line 2983
    :cond_5
    iget-object v6, v0, Lcom/android/camera/ui/FilmStripView$MyGestureReceiver;->this$0:Lcom/android/camera/ui/FilmStripView;

    invoke-virtual {v6}, Lcom/android/camera/ui/FilmStripView;->inFilmStrip()Z

    move-result v6

    if-eqz v6, :cond_d

    .line 2984
    invoke-static/range {p5 .. p5}, Ljava/lang/Math;->abs(F)F

    move-result v6

    invoke-static/range {p6 .. p6}, Ljava/lang/Math;->abs(F)F

    move-result v7

    cmpl-float v6, v6, v7

    if-lez v6, :cond_6

    .line 2985
    iget-object v2, v0, Lcom/android/camera/ui/FilmStripView$MyGestureReceiver;->this$0:Lcom/android/camera/ui/FilmStripView;

    invoke-static {v2}, Lcom/android/camera/ui/FilmStripView;->access$1800(Lcom/android/camera/ui/FilmStripView;)Lcom/android/camera/ui/FilmStripView$MyController;

    move-result-object v2

    int-to-float v1, v1

    invoke-virtual {v2, v1}, Lcom/android/camera/ui/FilmStripView$MyController;->scroll(F)V

    goto/16 :goto_4

    .line 2989
    :cond_6
    new-instance v1, Landroid/graphics/Rect;

    invoke-direct {v1}, Landroid/graphics/Rect;-><init>()V

    move v6, v2

    :goto_0
    const/4 v7, 0x5

    if-ge v6, v7, :cond_9

    .line 2991
    iget-object v9, v0, Lcom/android/camera/ui/FilmStripView$MyGestureReceiver;->this$0:Lcom/android/camera/ui/FilmStripView;

    invoke-static {v9}, Lcom/android/camera/ui/FilmStripView;->access$1100(Lcom/android/camera/ui/FilmStripView;)[Lcom/android/camera/ui/FilmStripView$ViewItem;

    move-result-object v9

    aget-object v9, v9, v6

    if-nez v9, :cond_7

    goto :goto_1

    .line 2994
    :cond_7
    iget-object v9, v0, Lcom/android/camera/ui/FilmStripView$MyGestureReceiver;->this$0:Lcom/android/camera/ui/FilmStripView;

    invoke-static {v9}, Lcom/android/camera/ui/FilmStripView;->access$1100(Lcom/android/camera/ui/FilmStripView;)[Lcom/android/camera/ui/FilmStripView$ViewItem;

    move-result-object v9

    aget-object v9, v9, v6

    invoke-virtual {v9}, Lcom/android/camera/ui/FilmStripView$ViewItem;->getView()Landroid/view/View;

    move-result-object v9

    invoke-virtual {v9, v1}, Landroid/view/View;->getHitRect(Landroid/graphics/Rect;)V

    float-to-int v9, v3

    float-to-int v10, v4

    .line 2995
    invoke-virtual {v1, v9, v10}, Landroid/graphics/Rect;->contains(II)Z

    move-result v9

    if-eqz v9, :cond_8

    goto :goto_2

    :cond_8
    :goto_1
    add-int/lit8 v6, v6, 0x1

    goto :goto_0

    :cond_9
    :goto_2
    if-ne v6, v7, :cond_a

    return v2

    .line 3003
    :cond_a
    iget-object v1, v0, Lcom/android/camera/ui/FilmStripView$MyGestureReceiver;->this$0:Lcom/android/camera/ui/FilmStripView;

    invoke-static {v1}, Lcom/android/camera/ui/FilmStripView;->access$2400(Lcom/android/camera/ui/FilmStripView;)Lcom/android/camera/ui/FilmStripView$DataAdapter;

    move-result-object v1

    iget-object v2, v0, Lcom/android/camera/ui/FilmStripView$MyGestureReceiver;->this$0:Lcom/android/camera/ui/FilmStripView;

    invoke-static {v2}, Lcom/android/camera/ui/FilmStripView;->access$1100(Lcom/android/camera/ui/FilmStripView;)[Lcom/android/camera/ui/FilmStripView$ViewItem;

    move-result-object v2

    aget-object v2, v2, v6

    invoke-virtual {v2}, Lcom/android/camera/ui/FilmStripView$ViewItem;->getId()I

    move-result v2

    invoke-interface {v1, v2}, Lcom/android/camera/ui/FilmStripView$DataAdapter;->getImageData(I)Lcom/android/camera/ui/FilmStripView$ImageData;

    move-result-object v1

    .line 3004
    iget-object v2, v0, Lcom/android/camera/ui/FilmStripView$MyGestureReceiver;->this$0:Lcom/android/camera/ui/FilmStripView;

    invoke-static {v2}, Lcom/android/camera/ui/FilmStripView;->access$1100(Lcom/android/camera/ui/FilmStripView;)[Lcom/android/camera/ui/FilmStripView$ViewItem;

    move-result-object v2

    aget-object v2, v2, v6

    iget-object v3, v0, Lcom/android/camera/ui/FilmStripView$MyGestureReceiver;->this$0:Lcom/android/camera/ui/FilmStripView;

    invoke-static {v3}, Lcom/android/camera/ui/FilmStripView;->access$2200(Lcom/android/camera/ui/FilmStripView;)F

    move-result v3

    invoke-virtual {v2, v3}, Lcom/android/camera/ui/FilmStripView$ViewItem;->getScaledTranslationY(F)F

    move-result v2

    iget-object v3, v0, Lcom/android/camera/ui/FilmStripView$MyGestureReceiver;->this$0:Lcom/android/camera/ui/FilmStripView;

    invoke-static {v3}, Lcom/android/camera/ui/FilmStripView;->access$2200(Lcom/android/camera/ui/FilmStripView;)F

    move-result v3

    div-float v3, p6, v3

    sub-float/2addr v2, v3

    .line 3005
    invoke-interface {v1, v5}, Lcom/android/camera/ui/FilmStripView$ImageData;->isUIActionSupported(I)Z

    move-result v3

    const/4 v4, 0x0

    if-nez v3, :cond_b

    cmpl-float v3, v2, v4

    if-lez v3, :cond_b

    move v2, v4

    .line 3008
    :cond_b
    invoke-interface {v1, v8}, Lcom/android/camera/ui/FilmStripView$ImageData;->isUIActionSupported(I)Z

    move-result v1

    if-nez v1, :cond_c

    cmpg-float v1, v2, v4

    if-gez v1, :cond_c

    goto :goto_3

    :cond_c
    move v4, v2

    .line 3011
    :goto_3
    iget-object v1, v0, Lcom/android/camera/ui/FilmStripView$MyGestureReceiver;->this$0:Lcom/android/camera/ui/FilmStripView;

    invoke-static {v1}, Lcom/android/camera/ui/FilmStripView;->access$1100(Lcom/android/camera/ui/FilmStripView;)[Lcom/android/camera/ui/FilmStripView$ViewItem;

    move-result-object v1

    aget-object v1, v1, v6

    iget-object v2, v0, Lcom/android/camera/ui/FilmStripView$MyGestureReceiver;->this$0:Lcom/android/camera/ui/FilmStripView;

    invoke-static {v2}, Lcom/android/camera/ui/FilmStripView;->access$2200(Lcom/android/camera/ui/FilmStripView;)F

    move-result v2

    invoke-virtual {v1, v4, v2}, Lcom/android/camera/ui/FilmStripView$ViewItem;->setTranslationY(FF)V

    goto :goto_4

    .line 3013
    :cond_d
    iget-object v2, v0, Lcom/android/camera/ui/FilmStripView$MyGestureReceiver;->this$0:Lcom/android/camera/ui/FilmStripView;

    invoke-virtual {v2}, Lcom/android/camera/ui/FilmStripView;->inFullScreen()Z

    move-result v2

    if-eqz v2, :cond_e

    .line 3015
    iget-object v2, v0, Lcom/android/camera/ui/FilmStripView$MyGestureReceiver;->this$0:Lcom/android/camera/ui/FilmStripView;

    invoke-static {v2}, Lcom/android/camera/ui/FilmStripView;->access$1800(Lcom/android/camera/ui/FilmStripView;)Lcom/android/camera/ui/FilmStripView$MyController;

    move-result-object v2

    int-to-double v3, v1

    const-wide v5, 0x3ff3333333333333L    # 1.2

    mul-double/2addr v3, v5

    double-to-int v1, v3

    int-to-float v1, v1

    invoke-virtual {v2, v1}, Lcom/android/camera/ui/FilmStripView$MyController;->scroll(F)V

    .line 3017
    :cond_e
    :goto_4
    iget-object v0, v0, Lcom/android/camera/ui/FilmStripView$MyGestureReceiver;->this$0:Lcom/android/camera/ui/FilmStripView;

    invoke-virtual {v0}, Landroid/view/ViewGroup;->invalidate()V

    return v8
.end method

.method public onSingleTapUp(FF)Z
    .locals 6

    .line 2802
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onSingleTapUp x = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v1, " y = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "CAM_FilmStripView"

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 2803
    iget-object v0, p0, Lcom/android/camera/ui/FilmStripView$MyGestureReceiver;->this$0:Lcom/android/camera/ui/FilmStripView;

    invoke-static {v0}, Lcom/android/camera/ui/FilmStripView;->access$1100(Lcom/android/camera/ui/FilmStripView;)[Lcom/android/camera/ui/FilmStripView$ViewItem;

    move-result-object v0

    const/4 v1, 0x2

    aget-object v0, v0, v1

    .line 2804
    iget-object v1, p0, Lcom/android/camera/ui/FilmStripView$MyGestureReceiver;->this$0:Lcom/android/camera/ui/FilmStripView;

    invoke-static {v1}, Lcom/android/camera/ui/FilmStripView;->access$1100(Lcom/android/camera/ui/FilmStripView;)[Lcom/android/camera/ui/FilmStripView$ViewItem;

    move-result-object v1

    const/4 v2, 0x1

    aget-object v1, v1, v2

    .line 2805
    iget-object v3, p0, Lcom/android/camera/ui/FilmStripView$MyGestureReceiver;->this$0:Lcom/android/camera/ui/FilmStripView;

    invoke-static {v3}, Lcom/android/camera/ui/FilmStripView;->access$1100(Lcom/android/camera/ui/FilmStripView;)[Lcom/android/camera/ui/FilmStripView$ViewItem;

    move-result-object v3

    const/4 v4, 0x3

    aget-object v3, v3, v4

    .line 2806
    iget-object v4, p0, Lcom/android/camera/ui/FilmStripView$MyGestureReceiver;->this$0:Lcom/android/camera/ui/FilmStripView;

    invoke-virtual {v4}, Lcom/android/camera/ui/FilmStripView;->inFilmStrip()Z

    move-result v4

    const/4 v5, 0x0

    if-eqz v4, :cond_3

    if-eqz v0, :cond_0

    .line 2807
    invoke-virtual {v0, p1, p2}, Lcom/android/camera/ui/FilmStripView$ViewItem;->areaContains(FF)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 2808
    iget-object p0, p0, Lcom/android/camera/ui/FilmStripView$MyGestureReceiver;->this$0:Lcom/android/camera/ui/FilmStripView;

    invoke-static {p0}, Lcom/android/camera/ui/FilmStripView;->access$1800(Lcom/android/camera/ui/FilmStripView;)Lcom/android/camera/ui/FilmStripView$MyController;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/camera/ui/FilmStripView$MyController;->goToFullScreen()V

    return v2

    :cond_0
    if-eqz v1, :cond_2

    .line 2810
    invoke-virtual {v1, p1, p2}, Lcom/android/camera/ui/FilmStripView$ViewItem;->areaContains(FF)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 2811
    iget-object p1, p0, Lcom/android/camera/ui/FilmStripView$MyGestureReceiver;->this$0:Lcom/android/camera/ui/FilmStripView;

    invoke-static {p1}, Lcom/android/camera/ui/FilmStripView;->access$1800(Lcom/android/camera/ui/FilmStripView;)Lcom/android/camera/ui/FilmStripView$MyController;

    move-result-object p1

    invoke-virtual {p1, v2}, Lcom/android/camera/ui/FilmStripView$MyController;->stopScrolling(Z)Z

    .line 2812
    iget-object p1, p0, Lcom/android/camera/ui/FilmStripView$MyGestureReceiver;->this$0:Lcom/android/camera/ui/FilmStripView;

    invoke-static {p1}, Lcom/android/camera/ui/FilmStripView;->access$1800(Lcom/android/camera/ui/FilmStripView;)Lcom/android/camera/ui/FilmStripView$MyController;

    move-result-object p1

    invoke-virtual {v1}, Lcom/android/camera/ui/FilmStripView$ViewItem;->getCenterX()I

    move-result p2

    const/16 v0, 0x320

    invoke-virtual {p1, p2, v0, v5}, Lcom/android/camera/ui/FilmStripView$MyController;->scrollToPosition(IIZ)V

    .line 2813
    iget-object p1, p0, Lcom/android/camera/ui/FilmStripView$MyGestureReceiver;->this$0:Lcom/android/camera/ui/FilmStripView;

    invoke-static {p1}, Lcom/android/camera/ui/FilmStripView;->access$2400(Lcom/android/camera/ui/FilmStripView;)Lcom/android/camera/ui/FilmStripView$DataAdapter;

    move-result-object p1

    invoke-virtual {v1}, Lcom/android/camera/ui/FilmStripView$ViewItem;->getId()I

    move-result p2

    invoke-interface {p1, p2}, Lcom/android/camera/ui/FilmStripView$DataAdapter;->getImageData(I)Lcom/android/camera/ui/FilmStripView$ImageData;

    move-result-object p1

    invoke-interface {p1}, Lcom/android/camera/ui/FilmStripView$ImageData;->getViewType()I

    move-result p1

    if-ne p1, v2, :cond_1

    .line 2815
    iget-object p0, p0, Lcom/android/camera/ui/FilmStripView$MyGestureReceiver;->this$0:Lcom/android/camera/ui/FilmStripView;

    invoke-static {p0}, Lcom/android/camera/ui/FilmStripView;->access$1800(Lcom/android/camera/ui/FilmStripView;)Lcom/android/camera/ui/FilmStripView$MyController;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/camera/ui/FilmStripView$MyController;->goToFirstItem()V

    :cond_1
    return v2

    :cond_2
    if-eqz v3, :cond_5

    .line 2818
    invoke-virtual {v3, p1, p2}, Lcom/android/camera/ui/FilmStripView$ViewItem;->areaContains(FF)Z

    move-result p1

    if-eqz p1, :cond_5

    .line 2819
    iget-object p0, p0, Lcom/android/camera/ui/FilmStripView$MyGestureReceiver;->this$0:Lcom/android/camera/ui/FilmStripView;

    invoke-static {p0}, Lcom/android/camera/ui/FilmStripView;->access$1800(Lcom/android/camera/ui/FilmStripView;)Lcom/android/camera/ui/FilmStripView$MyController;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/camera/ui/FilmStripView$MyController;->goToNextItem()Z

    return v2

    .line 2822
    :cond_3
    iget-object p1, p0, Lcom/android/camera/ui/FilmStripView$MyGestureReceiver;->this$0:Lcom/android/camera/ui/FilmStripView;

    invoke-virtual {p1}, Lcom/android/camera/ui/FilmStripView;->inFullScreen()Z

    move-result p1

    if-eqz p1, :cond_5

    if-eqz v0, :cond_4

    .line 2825
    invoke-virtual {v0}, Lcom/android/camera/ui/FilmStripView$ViewItem;->getId()I

    move-result p1

    goto :goto_0

    :cond_4
    const/4 p1, -0x1

    .line 2827
    :goto_0
    iget-object p0, p0, Lcom/android/camera/ui/FilmStripView$MyGestureReceiver;->this$0:Lcom/android/camera/ui/FilmStripView;

    invoke-static {p0}, Lcom/android/camera/ui/FilmStripView;->access$100(Lcom/android/camera/ui/FilmStripView;)Lcom/android/camera/ui/FilmStripView$Listener;

    move-result-object p0

    invoke-interface {p0, p1}, Lcom/android/camera/ui/FilmStripView$Listener;->onToggleSystemDecorsVisibility(I)V

    return v2

    :cond_5
    return v5
.end method

.method public onUp(FF)Z
    .locals 9

    .line 2865
    iget-object p1, p0, Lcom/android/camera/ui/FilmStripView$MyGestureReceiver;->this$0:Lcom/android/camera/ui/FilmStripView;

    const/4 p2, 0x1

    invoke-static {p1, p2}, Lcom/android/camera/ui/FilmStripView;->access$4002(Lcom/android/camera/ui/FilmStripView;Z)Z

    .line 2866
    iget-object p1, p0, Lcom/android/camera/ui/FilmStripView$MyGestureReceiver;->this$0:Lcom/android/camera/ui/FilmStripView;

    invoke-static {p1, p2}, Lcom/android/camera/ui/FilmStripView;->access$4102(Lcom/android/camera/ui/FilmStripView;Z)Z

    .line 2867
    iget-object p1, p0, Lcom/android/camera/ui/FilmStripView$MyGestureReceiver;->this$0:Lcom/android/camera/ui/FilmStripView;

    invoke-static {p1}, Lcom/android/camera/ui/FilmStripView;->access$1100(Lcom/android/camera/ui/FilmStripView;)[Lcom/android/camera/ui/FilmStripView$ViewItem;

    move-result-object p1

    const/4 v0, 0x2

    aget-object p1, p1, v0

    const/4 v1, 0x0

    if-nez p1, :cond_0

    return v1

    .line 2871
    :cond_0
    iget-object v2, p0, Lcom/android/camera/ui/FilmStripView$MyGestureReceiver;->this$0:Lcom/android/camera/ui/FilmStripView;

    invoke-static {v2}, Lcom/android/camera/ui/FilmStripView;->access$1800(Lcom/android/camera/ui/FilmStripView;)Lcom/android/camera/ui/FilmStripView$MyController;

    move-result-object v2

    invoke-virtual {v2}, Lcom/android/camera/ui/FilmStripView$MyController;->isZoomAnimationRunning()Z

    move-result v2

    if-nez v2, :cond_c

    iget-object v2, p0, Lcom/android/camera/ui/FilmStripView$MyGestureReceiver;->this$0:Lcom/android/camera/ui/FilmStripView;

    invoke-static {v2}, Lcom/android/camera/ui/FilmStripView;->access$1800(Lcom/android/camera/ui/FilmStripView;)Lcom/android/camera/ui/FilmStripView$MyController;

    move-result-object v2

    invoke-virtual {v2}, Lcom/android/camera/ui/FilmStripView$MyController;->isFlingAnimationRunning()Z

    move-result v2

    if-eqz v2, :cond_1

    goto/16 :goto_3

    .line 2874
    :cond_1
    iget-object v2, p0, Lcom/android/camera/ui/FilmStripView$MyGestureReceiver;->this$0:Lcom/android/camera/ui/FilmStripView;

    invoke-static {v2}, Lcom/android/camera/ui/FilmStripView;->access$1800(Lcom/android/camera/ui/FilmStripView;)Lcom/android/camera/ui/FilmStripView$MyController;

    move-result-object v2

    invoke-virtual {v2}, Lcom/android/camera/ui/FilmStripView$MyController;->isZoomStarted()Z

    move-result v2

    if-eqz v2, :cond_2

    .line 2875
    iget-object p0, p0, Lcom/android/camera/ui/FilmStripView$MyGestureReceiver;->this$0:Lcom/android/camera/ui/FilmStripView;

    invoke-static {p0}, Lcom/android/camera/ui/FilmStripView;->access$1800(Lcom/android/camera/ui/FilmStripView;)Lcom/android/camera/ui/FilmStripView$MyController;

    move-result-object p0

    invoke-static {p0}, Lcom/android/camera/ui/FilmStripView$MyController;->access$2800(Lcom/android/camera/ui/FilmStripView$MyController;)V

    return p2

    .line 2878
    :cond_2
    iget-object v2, p0, Lcom/android/camera/ui/FilmStripView$MyGestureReceiver;->this$0:Lcom/android/camera/ui/FilmStripView;

    invoke-virtual {v2}, Landroid/view/ViewGroup;->getHeight()I

    move-result v2

    div-int/2addr v2, v0

    int-to-float v2, v2

    .line 2879
    iget-object v3, p0, Lcom/android/camera/ui/FilmStripView$MyGestureReceiver;->this$0:Lcom/android/camera/ui/FilmStripView;

    invoke-static {v3, v1}, Lcom/android/camera/ui/FilmStripView;->access$4202(Lcom/android/camera/ui/FilmStripView;Z)Z

    move v3, v1

    :goto_0
    const/4 v4, 0x5

    if-ge v3, v4, :cond_7

    .line 2882
    iget-object v4, p0, Lcom/android/camera/ui/FilmStripView$MyGestureReceiver;->this$0:Lcom/android/camera/ui/FilmStripView;

    invoke-static {v4}, Lcom/android/camera/ui/FilmStripView;->access$1100(Lcom/android/camera/ui/FilmStripView;)[Lcom/android/camera/ui/FilmStripView$ViewItem;

    move-result-object v4

    aget-object v4, v4, v3

    if-nez v4, :cond_3

    goto/16 :goto_1

    .line 2885
    :cond_3
    iget-object v4, p0, Lcom/android/camera/ui/FilmStripView$MyGestureReceiver;->this$0:Lcom/android/camera/ui/FilmStripView;

    invoke-static {v4}, Lcom/android/camera/ui/FilmStripView;->access$1100(Lcom/android/camera/ui/FilmStripView;)[Lcom/android/camera/ui/FilmStripView$ViewItem;

    move-result-object v4

    aget-object v4, v4, v3

    iget-object v5, p0, Lcom/android/camera/ui/FilmStripView$MyGestureReceiver;->this$0:Lcom/android/camera/ui/FilmStripView;

    invoke-static {v5}, Lcom/android/camera/ui/FilmStripView;->access$2200(Lcom/android/camera/ui/FilmStripView;)F

    move-result v5

    invoke-virtual {v4, v5}, Lcom/android/camera/ui/FilmStripView$ViewItem;->getScaledTranslationY(F)F

    move-result v4

    const/4 v5, 0x0

    cmpl-float v6, v4, v5

    if-nez v6, :cond_4

    goto :goto_1

    .line 2889
    :cond_4
    iget-object v6, p0, Lcom/android/camera/ui/FilmStripView$MyGestureReceiver;->this$0:Lcom/android/camera/ui/FilmStripView;

    invoke-static {v6}, Lcom/android/camera/ui/FilmStripView;->access$1100(Lcom/android/camera/ui/FilmStripView;)[Lcom/android/camera/ui/FilmStripView$ViewItem;

    move-result-object v6

    aget-object v6, v6, v3

    invoke-virtual {v6}, Lcom/android/camera/ui/FilmStripView$ViewItem;->getId()I

    move-result v6

    .line 2890
    iget-object v7, p0, Lcom/android/camera/ui/FilmStripView$MyGestureReceiver;->this$0:Lcom/android/camera/ui/FilmStripView;

    invoke-static {v7}, Lcom/android/camera/ui/FilmStripView;->access$2400(Lcom/android/camera/ui/FilmStripView;)Lcom/android/camera/ui/FilmStripView$DataAdapter;

    move-result-object v7

    invoke-interface {v7, v6}, Lcom/android/camera/ui/FilmStripView$DataAdapter;->getImageData(I)Lcom/android/camera/ui/FilmStripView$ImageData;

    move-result-object v7

    if-eqz v7, :cond_5

    .line 2891
    invoke-interface {v7, v0}, Lcom/android/camera/ui/FilmStripView$ImageData;->isUIActionSupported(I)Z

    move-result v8

    if-eqz v8, :cond_5

    cmpl-float v8, v4, v2

    if-lez v8, :cond_5

    .line 2893
    iget-object v4, p0, Lcom/android/camera/ui/FilmStripView$MyGestureReceiver;->this$0:Lcom/android/camera/ui/FilmStripView;

    invoke-static {v4, v3, v6}, Lcom/android/camera/ui/FilmStripView;->access$4300(Lcom/android/camera/ui/FilmStripView;II)V

    goto :goto_1

    :cond_5
    if-eqz v7, :cond_6

    .line 2895
    invoke-interface {v7, p2}, Lcom/android/camera/ui/FilmStripView$ImageData;->isUIActionSupported(I)Z

    move-result v7

    if-eqz v7, :cond_6

    neg-float v7, v2

    cmpg-float v4, v4, v7

    if-gez v4, :cond_6

    .line 2897
    iget-object v4, p0, Lcom/android/camera/ui/FilmStripView$MyGestureReceiver;->this$0:Lcom/android/camera/ui/FilmStripView;

    invoke-static {v4, v3, v6}, Lcom/android/camera/ui/FilmStripView;->access$4400(Lcom/android/camera/ui/FilmStripView;II)V

    goto :goto_1

    .line 2900
    :cond_6
    iget-object v4, p0, Lcom/android/camera/ui/FilmStripView$MyGestureReceiver;->this$0:Lcom/android/camera/ui/FilmStripView;

    invoke-static {v4}, Lcom/android/camera/ui/FilmStripView;->access$1100(Lcom/android/camera/ui/FilmStripView;)[Lcom/android/camera/ui/FilmStripView$ViewItem;

    move-result-object v4

    aget-object v4, v4, v3

    invoke-virtual {v4}, Lcom/android/camera/ui/FilmStripView$ViewItem;->getView()Landroid/view/View;

    move-result-object v4

    invoke-virtual {v4}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v4

    .line 2901
    invoke-virtual {v4, v5}, Landroid/view/ViewPropertyAnimator;->translationY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v4

    const/high16 v5, 0x3f800000    # 1.0f

    .line 2902
    invoke-virtual {v4, v5}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v4

    const-wide/16 v5, 0x190

    .line 2903
    invoke-virtual {v4, v5, v6}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v4

    .line 2904
    invoke-virtual {v4}, Landroid/view/ViewPropertyAnimator;->start()V

    :goto_1
    add-int/lit8 v3, v3, 0x1

    goto/16 :goto_0

    .line 2908
    :cond_7
    invoke-virtual {p1}, Lcom/android/camera/ui/FilmStripView$ViewItem;->getId()I

    move-result v0

    .line 2909
    iget-object v2, p0, Lcom/android/camera/ui/FilmStripView$MyGestureReceiver;->this$0:Lcom/android/camera/ui/FilmStripView;

    invoke-static {v2}, Lcom/android/camera/ui/FilmStripView;->access$1500(Lcom/android/camera/ui/FilmStripView;)I

    move-result v2

    invoke-virtual {p1}, Lcom/android/camera/ui/FilmStripView$ViewItem;->getCenterX()I

    move-result v3

    add-int/lit16 v3, v3, 0x12c

    if-le v2, v3, :cond_9

    if-nez v0, :cond_9

    iget-object v2, p0, Lcom/android/camera/ui/FilmStripView$MyGestureReceiver;->this$0:Lcom/android/camera/ui/FilmStripView;

    .line 2911
    invoke-static {v2}, Lcom/android/camera/ui/FilmStripView;->access$2100(Lcom/android/camera/ui/FilmStripView;)I

    move-result v2

    if-ne v2, p2, :cond_9

    iget-object v2, p0, Lcom/android/camera/ui/FilmStripView$MyGestureReceiver;->this$0:Lcom/android/camera/ui/FilmStripView;

    .line 2912
    invoke-static {v2}, Lcom/android/camera/ui/FilmStripView;->access$4500(Lcom/android/camera/ui/FilmStripView;)I

    move-result v2

    if-nez v2, :cond_9

    .line 2913
    iget-object v2, p0, Lcom/android/camera/ui/FilmStripView$MyGestureReceiver;->this$0:Lcom/android/camera/ui/FilmStripView;

    invoke-static {v2}, Lcom/android/camera/ui/FilmStripView;->access$1800(Lcom/android/camera/ui/FilmStripView;)Lcom/android/camera/ui/FilmStripView$MyController;

    move-result-object v2

    invoke-virtual {v2}, Lcom/android/camera/ui/FilmStripView$MyController;->goToFilmStrip()V

    .line 2915
    iget-object v2, p0, Lcom/android/camera/ui/FilmStripView$MyGestureReceiver;->this$0:Lcom/android/camera/ui/FilmStripView;

    invoke-static {v2}, Lcom/android/camera/ui/FilmStripView;->access$1100(Lcom/android/camera/ui/FilmStripView;)[Lcom/android/camera/ui/FilmStripView$ViewItem;

    move-result-object v2

    const/4 v3, 0x3

    aget-object v2, v2, v3

    if-eqz v2, :cond_8

    .line 2916
    iget-object v2, p0, Lcom/android/camera/ui/FilmStripView$MyGestureReceiver;->this$0:Lcom/android/camera/ui/FilmStripView;

    invoke-static {v2}, Lcom/android/camera/ui/FilmStripView;->access$1800(Lcom/android/camera/ui/FilmStripView;)Lcom/android/camera/ui/FilmStripView$MyController;

    move-result-object v2

    iget-object v4, p0, Lcom/android/camera/ui/FilmStripView$MyGestureReceiver;->this$0:Lcom/android/camera/ui/FilmStripView;

    .line 2917
    invoke-static {v4}, Lcom/android/camera/ui/FilmStripView;->access$1100(Lcom/android/camera/ui/FilmStripView;)[Lcom/android/camera/ui/FilmStripView$ViewItem;

    move-result-object v4

    aget-object v3, v4, v3

    invoke-virtual {v3}, Lcom/android/camera/ui/FilmStripView$ViewItem;->getCenterX()I

    move-result v3

    const/16 v4, 0x190

    .line 2916
    invoke-virtual {v2, v3, v4, v1}, Lcom/android/camera/ui/FilmStripView$MyController;->scrollToPosition(IIZ)V

    goto :goto_2

    .line 2921
    :cond_8
    iget-object v2, p0, Lcom/android/camera/ui/FilmStripView$MyGestureReceiver;->this$0:Lcom/android/camera/ui/FilmStripView;

    invoke-static {v2}, Lcom/android/camera/ui/FilmStripView;->access$2000(Lcom/android/camera/ui/FilmStripView;)V

    .line 2923
    :cond_9
    :goto_2
    iget-object v2, p0, Lcom/android/camera/ui/FilmStripView$MyGestureReceiver;->this$0:Lcom/android/camera/ui/FilmStripView;

    invoke-static {v2}, Lcom/android/camera/ui/FilmStripView;->access$1500(Lcom/android/camera/ui/FilmStripView;)I

    move-result v2

    invoke-virtual {p1}, Lcom/android/camera/ui/FilmStripView$ViewItem;->getCenterX()I

    move-result p1

    if-ne v2, p1, :cond_a

    if-nez v0, :cond_a

    iget-object p1, p0, Lcom/android/camera/ui/FilmStripView$MyGestureReceiver;->this$0:Lcom/android/camera/ui/FilmStripView;

    .line 2924
    invoke-static {p1}, Lcom/android/camera/ui/FilmStripView;->access$2100(Lcom/android/camera/ui/FilmStripView;)I

    move-result p1

    if-ne p1, p2, :cond_a

    .line 2925
    iget-object p0, p0, Lcom/android/camera/ui/FilmStripView$MyGestureReceiver;->this$0:Lcom/android/camera/ui/FilmStripView;

    invoke-static {p0}, Lcom/android/camera/ui/FilmStripView;->access$1800(Lcom/android/camera/ui/FilmStripView;)Lcom/android/camera/ui/FilmStripView$MyController;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/camera/ui/FilmStripView$MyController;->goToFullScreen()V

    goto :goto_3

    .line 2927
    :cond_a
    iget-object p1, p0, Lcom/android/camera/ui/FilmStripView$MyGestureReceiver;->this$0:Lcom/android/camera/ui/FilmStripView;

    invoke-static {p1}, Lcom/android/camera/ui/FilmStripView;->access$4500(Lcom/android/camera/ui/FilmStripView;)I

    move-result p1

    if-nez p1, :cond_b

    if-eqz v0, :cond_b

    .line 2931
    iget-object p1, p0, Lcom/android/camera/ui/FilmStripView$MyGestureReceiver;->this$0:Lcom/android/camera/ui/FilmStripView;

    invoke-static {p1}, Lcom/android/camera/ui/FilmStripView;->access$1800(Lcom/android/camera/ui/FilmStripView;)Lcom/android/camera/ui/FilmStripView$MyController;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/camera/ui/FilmStripView$MyController;->goToFilmStrip()V

    .line 2932
    iget-object p1, p0, Lcom/android/camera/ui/FilmStripView$MyGestureReceiver;->this$0:Lcom/android/camera/ui/FilmStripView;

    invoke-static {p1, v0}, Lcom/android/camera/ui/FilmStripView;->access$4502(Lcom/android/camera/ui/FilmStripView;I)I

    .line 2934
    :cond_b
    iget-object p0, p0, Lcom/android/camera/ui/FilmStripView$MyGestureReceiver;->this$0:Lcom/android/camera/ui/FilmStripView;

    invoke-static {p0}, Lcom/android/camera/ui/FilmStripView;->access$2000(Lcom/android/camera/ui/FilmStripView;)V

    :cond_c
    :goto_3
    return v1
.end method
