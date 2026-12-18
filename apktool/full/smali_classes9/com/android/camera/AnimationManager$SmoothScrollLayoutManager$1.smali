.class Lcom/android/camera/AnimationManager$SmoothScrollLayoutManager$1;
.super Landroidx/recyclerview/widget/LinearSmoothScroller;
.source "AnimationManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/AnimationManager$SmoothScrollLayoutManager;->smoothScrollToPosition(Landroidx/recyclerview/widget/RecyclerView;Landroidx/recyclerview/widget/RecyclerView$State;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/android/camera/AnimationManager$SmoothScrollLayoutManager;


# direct methods
.method constructor <init>(Lcom/android/camera/AnimationManager$SmoothScrollLayoutManager;Landroid/content/Context;)V
    .locals 0

    .line 2270
    iput-object p1, p0, Lcom/android/camera/AnimationManager$SmoothScrollLayoutManager$1;->this$1:Lcom/android/camera/AnimationManager$SmoothScrollLayoutManager;

    invoke-direct {p0, p2}, Landroidx/recyclerview/widget/LinearSmoothScroller;-><init>(Landroid/content/Context;)V

    return-void
.end method


# virtual methods
.method protected calculateSpeedPerPixel(Landroid/util/DisplayMetrics;)F
    .locals 0

    .line 2273
    iget p0, p1, Landroid/util/DisplayMetrics;->densityDpi:I

    int-to-float p0, p0

    const/high16 p1, 0x43af0000    # 350.0f

    div-float/2addr p1, p0

    return p1
.end method
