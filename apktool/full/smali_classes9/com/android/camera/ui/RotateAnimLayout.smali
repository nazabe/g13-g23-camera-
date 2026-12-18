.class public Lcom/android/camera/ui/RotateAnimLayout;
.super Landroid/widget/FrameLayout;
.source "RotateAnimLayout.java"


# static fields
.field private static final MAX_ROTATE_DURATION:J = 0x3e8L

.field private static final MAX_ROTATE_ORIENTATION:I = 0x10e


# instance fields
.field private mOrientation:I

.field private final mRotateAnim:Landroid/animation/ValueAnimator;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1
    .param p1    # Landroid/content/Context;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param

    const/4 v0, 0x0

    .line 21
    invoke-direct {p0, p1, v0}, Lcom/android/camera/ui/RotateAnimLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1
    .param p1    # Landroid/content/Context;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Landroid/util/AttributeSet;
        .annotation build Landroidx/annotation/Nullable;
        .end annotation
    .end param

    const/4 v0, 0x0

    .line 25
    invoke-direct {p0, p1, p2, v0}, Lcom/android/camera/ui/RotateAnimLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0
    .param p1    # Landroid/content/Context;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Landroid/util/AttributeSet;
        .annotation build Landroidx/annotation/Nullable;
        .end annotation
    .end param

    .line 29
    invoke-direct {p0, p1, p2, p3}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const/4 p1, 0x0

    const/4 p2, 0x1

    .line 30
    filled-new-array {p1, p2}, [I

    move-result-object p1

    invoke-static {p1}, Landroid/animation/ValueAnimator;->ofInt([I)Landroid/animation/ValueAnimator;

    move-result-object p1

    iput-object p1, p0, Lcom/android/camera/ui/RotateAnimLayout;->mRotateAnim:Landroid/animation/ValueAnimator;

    .line 31
    new-instance p2, Landroid/view/animation/LinearInterpolator;

    invoke-direct {p2}, Landroid/view/animation/LinearInterpolator;-><init>()V

    invoke-virtual {p1, p2}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 32
    new-instance p2, Lcom/android/camera/ui/RotateAnimLayout$1;

    invoke-direct {p2, p0}, Lcom/android/camera/ui/RotateAnimLayout$1;-><init>(Lcom/android/camera/ui/RotateAnimLayout;)V

    invoke-virtual {p1, p2}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    return-void
.end method

.method static synthetic access$000(Lcom/android/camera/ui/RotateAnimLayout;)I
    .locals 0

    .line 13
    iget p0, p0, Lcom/android/camera/ui/RotateAnimLayout;->mOrientation:I

    return p0
.end method

.method static synthetic access$002(Lcom/android/camera/ui/RotateAnimLayout;I)I
    .locals 0

    .line 13
    iput p1, p0, Lcom/android/camera/ui/RotateAnimLayout;->mOrientation:I

    return p1
.end method


# virtual methods
.method public setOrientation(IZ)V
    .locals 4

    .line 43
    iget-object v0, p0, Lcom/android/camera/ui/RotateAnimLayout;->mRotateAnim:Landroid/animation/ValueAnimator;

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->isStarted()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 44
    iget-object v0, p0, Lcom/android/camera/ui/RotateAnimLayout;->mRotateAnim:Landroid/animation/ValueAnimator;

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->cancel()V

    :cond_0
    if-eqz p2, :cond_3

    .line 47
    iget p2, p0, Lcom/android/camera/ui/RotateAnimLayout;->mOrientation:I

    sub-int/2addr p1, p2

    if-gez p1, :cond_1

    add-int/lit16 p1, p1, 0x168

    :cond_1
    const/16 p2, 0xb4

    if-le p1, p2, :cond_2

    add-int/lit16 p1, p1, -0x168

    .line 50
    :cond_2
    iget-object p2, p0, Lcom/android/camera/ui/RotateAnimLayout;->mRotateAnim:Landroid/animation/ValueAnimator;

    invoke-static {p1}, Ljava/lang/Math;->abs(I)I

    move-result v0

    int-to-long v0, v0

    const-wide/16 v2, 0x3e8

    mul-long/2addr v0, v2

    const-wide/16 v2, 0x10e

    div-long/2addr v0, v2

    invoke-virtual {p2, v0, v1}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 51
    iget-object p2, p0, Lcom/android/camera/ui/RotateAnimLayout;->mRotateAnim:Landroid/animation/ValueAnimator;

    iget v0, p0, Lcom/android/camera/ui/RotateAnimLayout;->mOrientation:I

    add-int/2addr p1, v0

    filled-new-array {v0, p1}, [I

    move-result-object p1

    invoke-virtual {p2, p1}, Landroid/animation/ValueAnimator;->setIntValues([I)V

    .line 52
    iget-object p0, p0, Lcom/android/camera/ui/RotateAnimLayout;->mRotateAnim:Landroid/animation/ValueAnimator;

    invoke-virtual {p0}, Landroid/animation/ValueAnimator;->start()V

    goto :goto_0

    .line 54
    :cond_3
    iput p1, p0, Lcom/android/camera/ui/RotateAnimLayout;->mOrientation:I

    int-to-float p1, p1

    .line 55
    invoke-virtual {p0, p1}, Landroid/widget/FrameLayout;->setRotation(F)V

    :goto_0
    return-void
.end method
