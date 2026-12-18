.class public Lcom/android/camera/ui/dragrecycleview/base/animation/AnimationLoader;
.super Ljava/lang/Object;
.source "AnimationLoader.java"


# instance fields
.field protected animDuration:J

.field protected animation:Lcom/android/camera/ui/dragrecycleview/base/animation/BaseAnimation;

.field protected interpolator:Landroid/view/animation/Interpolator;

.field protected isAnimEnable:Z

.field protected isShowAnimWhenFirst:Z

.field protected lastAnimIndex:I


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, -0x1

    .line 16
    iput v0, p0, Lcom/android/camera/ui/dragrecycleview/base/animation/AnimationLoader;->lastAnimIndex:I

    const-wide/16 v0, 0x190

    .line 20
    iput-wide v0, p0, Lcom/android/camera/ui/dragrecycleview/base/animation/AnimationLoader;->animDuration:J

    .line 21
    new-instance v0, Landroid/view/animation/LinearInterpolator;

    invoke-direct {v0}, Landroid/view/animation/LinearInterpolator;-><init>()V

    iput-object v0, p0, Lcom/android/camera/ui/dragrecycleview/base/animation/AnimationLoader;->interpolator:Landroid/view/animation/Interpolator;

    return-void
.end method


# virtual methods
.method public clear()V
    .locals 1

    const/4 v0, -0x1

    .line 25
    iput v0, p0, Lcom/android/camera/ui/dragrecycleview/base/animation/AnimationLoader;->lastAnimIndex:I

    return-void
.end method

.method public enableLoadAnimation(Lcom/android/camera/ui/dragrecycleview/base/animation/BaseAnimation;Z)V
    .locals 1
    .param p1    # Lcom/android/camera/ui/dragrecycleview/base/animation/BaseAnimation;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param

    const/4 v0, 0x1

    .line 35
    iput-boolean v0, p0, Lcom/android/camera/ui/dragrecycleview/base/animation/AnimationLoader;->isAnimEnable:Z

    .line 36
    iput-boolean p2, p0, Lcom/android/camera/ui/dragrecycleview/base/animation/AnimationLoader;->isShowAnimWhenFirst:Z

    if-nez p1, :cond_0

    .line 37
    new-instance p1, Lcom/android/camera/ui/dragrecycleview/base/animation/SlideInLeftAnimation;

    invoke-direct {p1}, Lcom/android/camera/ui/dragrecycleview/base/animation/SlideInLeftAnimation;-><init>()V

    :cond_0
    iput-object p1, p0, Lcom/android/camera/ui/dragrecycleview/base/animation/AnimationLoader;->animation:Lcom/android/camera/ui/dragrecycleview/base/animation/BaseAnimation;

    return-void
.end method

.method public getAnimDuration()J
    .locals 2

    .line 114
    iget-wide v0, p0, Lcom/android/camera/ui/dragrecycleview/base/animation/AnimationLoader;->animDuration:J

    return-wide v0
.end method

.method public getAnimation()Lcom/android/camera/ui/dragrecycleview/base/animation/BaseAnimation;
    .locals 0

    .line 106
    iget-object p0, p0, Lcom/android/camera/ui/dragrecycleview/base/animation/AnimationLoader;->animation:Lcom/android/camera/ui/dragrecycleview/base/animation/BaseAnimation;

    return-object p0
.end method

.method public getInterpolator()Landroid/view/animation/Interpolator;
    .locals 0

    .line 119
    iget-object p0, p0, Lcom/android/camera/ui/dragrecycleview/base/animation/AnimationLoader;->interpolator:Landroid/view/animation/Interpolator;

    return-object p0
.end method

.method public isAnimEnable()Z
    .locals 0

    .line 90
    iget-boolean p0, p0, Lcom/android/camera/ui/dragrecycleview/base/animation/AnimationLoader;->isAnimEnable:Z

    return p0
.end method

.method public isShowAnimWhenFirst()Z
    .locals 0

    .line 98
    iget-boolean p0, p0, Lcom/android/camera/ui/dragrecycleview/base/animation/AnimationLoader;->isShowAnimWhenFirst:Z

    return p0
.end method

.method public setAnimDuration(J)V
    .locals 0

    .line 77
    iput-wide p1, p0, Lcom/android/camera/ui/dragrecycleview/base/animation/AnimationLoader;->animDuration:J

    return-void
.end method

.method public setAnimEnable(Z)V
    .locals 0

    .line 94
    iput-boolean p1, p0, Lcom/android/camera/ui/dragrecycleview/base/animation/AnimationLoader;->isAnimEnable:Z

    return-void
.end method

.method public setAnimation(Lcom/android/camera/ui/dragrecycleview/base/animation/BaseAnimation;)V
    .locals 0
    .param p1    # Lcom/android/camera/ui/dragrecycleview/base/animation/BaseAnimation;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param

    .line 110
    iput-object p1, p0, Lcom/android/camera/ui/dragrecycleview/base/animation/AnimationLoader;->animation:Lcom/android/camera/ui/dragrecycleview/base/animation/BaseAnimation;

    return-void
.end method

.method public setInterpolator(Landroid/view/animation/Interpolator;)V
    .locals 0
    .param p1    # Landroid/view/animation/Interpolator;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param

    .line 86
    iput-object p1, p0, Lcom/android/camera/ui/dragrecycleview/base/animation/AnimationLoader;->interpolator:Landroid/view/animation/Interpolator;

    return-void
.end method

.method public setShowAnimWhenFirst(Z)V
    .locals 0

    .line 102
    iput-boolean p1, p0, Lcom/android/camera/ui/dragrecycleview/base/animation/AnimationLoader;->isShowAnimWhenFirst:Z

    return-void
.end method

.method protected startAnim(Landroid/animation/Animator;)V
    .locals 2

    .line 67
    iget-wide v0, p0, Lcom/android/camera/ui/dragrecycleview/base/animation/AnimationLoader;->animDuration:J

    invoke-virtual {p1, v0, v1}, Landroid/animation/Animator;->setDuration(J)Landroid/animation/Animator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/animation/Animator;->start()V

    .line 68
    iget-object p0, p0, Lcom/android/camera/ui/dragrecycleview/base/animation/AnimationLoader;->interpolator:Landroid/view/animation/Interpolator;

    invoke-virtual {p1, p0}, Landroid/animation/Animator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    return-void
.end method

.method public startAnimation(Lcom/android/camera/ui/dragrecycleview/base/adapter/holder/BaseViewHolder;)V
    .locals 4
    .param p1    # Lcom/android/camera/ui/dragrecycleview/base/adapter/holder/BaseViewHolder;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param

    .line 48
    iget-boolean v0, p0, Lcom/android/camera/ui/dragrecycleview/base/animation/AnimationLoader;->isAnimEnable:Z

    if-nez v0, :cond_0

    return-void

    .line 53
    :cond_0
    iget-boolean v0, p0, Lcom/android/camera/ui/dragrecycleview/base/animation/AnimationLoader;->isShowAnimWhenFirst:Z

    if-eqz v0, :cond_1

    invoke-virtual {p1}, Lcom/android/camera/ui/dragrecycleview/base/adapter/holder/BaseViewHolder;->getItemPosition()I

    move-result v0

    iget v1, p0, Lcom/android/camera/ui/dragrecycleview/base/animation/AnimationLoader;->lastAnimIndex:I

    if-le v0, v1, :cond_3

    .line 54
    :cond_1
    iget-object v0, p0, Lcom/android/camera/ui/dragrecycleview/base/animation/AnimationLoader;->animation:Lcom/android/camera/ui/dragrecycleview/base/animation/BaseAnimation;

    iget-object v1, p1, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->itemView:Landroid/view/View;

    invoke-interface {v0, v1}, Lcom/android/camera/ui/dragrecycleview/base/animation/BaseAnimation;->getAnimators(Landroid/view/View;)[Landroid/animation/Animator;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_2

    aget-object v3, v0, v2

    .line 55
    invoke-virtual {p0, v3}, Lcom/android/camera/ui/dragrecycleview/base/animation/AnimationLoader;->startAnim(Landroid/animation/Animator;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 57
    :cond_2
    invoke-virtual {p1}, Lcom/android/camera/ui/dragrecycleview/base/adapter/holder/BaseViewHolder;->getItemPosition()I

    move-result p1

    iput p1, p0, Lcom/android/camera/ui/dragrecycleview/base/animation/AnimationLoader;->lastAnimIndex:I

    :cond_3
    return-void
.end method
