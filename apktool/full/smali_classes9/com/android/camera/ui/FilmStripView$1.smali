.class Lcom/android/camera/ui/FilmStripView$1;
.super Ljava/lang/Object;
.source "FilmStripView.java"

# interfaces
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/ui/FilmStripView;->init(Lcom/android/camera/CameraActivity;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/camera/ui/FilmStripView;


# direct methods
.method constructor <init>(Lcom/android/camera/ui/FilmStripView;)V
    .locals 0

    .line 732
    iput-object p1, p0, Lcom/android/camera/ui/FilmStripView$1;->this$0:Lcom/android/camera/ui/FilmStripView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationUpdate(Landroid/animation/ValueAnimator;)V
    .locals 0

    .line 735
    iget-object p0, p0, Lcom/android/camera/ui/FilmStripView$1;->this$0:Lcom/android/camera/ui/FilmStripView;

    invoke-virtual {p0}, Landroid/view/ViewGroup;->invalidate()V

    return-void
.end method
