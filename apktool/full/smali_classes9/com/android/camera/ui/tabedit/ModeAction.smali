.class public Lcom/android/camera/ui/tabedit/ModeAction;
.super Ljava/lang/Object;
.source "ModeAction.java"


# static fields
.field private static mLineTabModePerWidthRange:F

.field private static mTabModePerCount:F


# instance fields
.field private mActionView:Landroid/view/View;

.field private mAnimatorDrawsValueAnimator:Landroid/animation/ValueAnimator;

.field private mCameraTabModeDraws:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/android/camera/ui/tabedit/CameraTabEditDraw;",
            ">;"
        }
    .end annotation
.end field

.field private mCameraTabModeRectMap:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/Integer;",
            "Landroid/graphics/RectF;",
            ">;"
        }
    .end annotation
.end field

.field private mCameraTabModeRectTextMap:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/Integer;",
            "Landroid/graphics/RectF;",
            ">;"
        }
    .end annotation
.end field

.field private mCameraTabModeRectTitleMap:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/Integer;",
            "Landroid/graphics/RectF;",
            ">;"
        }
    .end annotation
.end field

.field private mCameraTabModeTitlePerDraws:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/android/camera/ui/tabedit/CameraTabTitleDraw;",
            ">;"
        }
    .end annotation
.end field

.field private mIsUpdateDraws:Z

.field private mIsUpdateTitleDraw:Z


# direct methods
.method public constructor <init>(Landroid/view/View;Ljava/util/List;Ljava/util/List;Ljava/util/HashMap;Ljava/util/HashMap;Ljava/util/HashMap;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/view/View;",
            "Ljava/util/List<",
            "Lcom/android/camera/ui/tabedit/CameraTabTitleDraw;",
            ">;",
            "Ljava/util/List<",
            "Lcom/android/camera/ui/tabedit/CameraTabEditDraw;",
            ">;",
            "Ljava/util/HashMap<",
            "Ljava/lang/Integer;",
            "Landroid/graphics/RectF;",
            ">;",
            "Ljava/util/HashMap<",
            "Ljava/lang/Integer;",
            "Landroid/graphics/RectF;",
            ">;",
            "Ljava/util/HashMap<",
            "Ljava/lang/Integer;",
            "Landroid/graphics/RectF;",
            ">;)V"
        }
    .end annotation

    .line 38
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 28
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/android/camera/ui/tabedit/ModeAction;->mCameraTabModeDraws:Ljava/util/List;

    .line 29
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/android/camera/ui/tabedit/ModeAction;->mCameraTabModeRectTitleMap:Ljava/util/HashMap;

    .line 30
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/android/camera/ui/tabedit/ModeAction;->mCameraTabModeRectMap:Ljava/util/HashMap;

    .line 31
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 39
    iput-object p1, p0, Lcom/android/camera/ui/tabedit/ModeAction;->mActionView:Landroid/view/View;

    .line 40
    iput-object p2, p0, Lcom/android/camera/ui/tabedit/ModeAction;->mCameraTabModeTitlePerDraws:Ljava/util/List;

    .line 41
    iput-object p4, p0, Lcom/android/camera/ui/tabedit/ModeAction;->mCameraTabModeRectTitleMap:Ljava/util/HashMap;

    .line 42
    iput-object p3, p0, Lcom/android/camera/ui/tabedit/ModeAction;->mCameraTabModeDraws:Ljava/util/List;

    .line 43
    iput-object p5, p0, Lcom/android/camera/ui/tabedit/ModeAction;->mCameraTabModeRectMap:Ljava/util/HashMap;

    .line 44
    iput-object p6, p0, Lcom/android/camera/ui/tabedit/ModeAction;->mCameraTabModeRectTextMap:Ljava/util/HashMap;

    return-void
.end method

.method static synthetic access$000(Lcom/android/camera/ui/tabedit/ModeAction;)Z
    .locals 0

    .line 18
    iget-boolean p0, p0, Lcom/android/camera/ui/tabedit/ModeAction;->mIsUpdateDraws:Z

    return p0
.end method

.method static synthetic access$100(Lcom/android/camera/ui/tabedit/ModeAction;)Z
    .locals 0

    .line 18
    iget-boolean p0, p0, Lcom/android/camera/ui/tabedit/ModeAction;->mIsUpdateTitleDraw:Z

    return p0
.end method

.method static synthetic access$102(Lcom/android/camera/ui/tabedit/ModeAction;Z)Z
    .locals 0

    .line 18
    iput-boolean p1, p0, Lcom/android/camera/ui/tabedit/ModeAction;->mIsUpdateTitleDraw:Z

    return p1
.end method

.method static synthetic access$200(Lcom/android/camera/ui/tabedit/ModeAction;)Ljava/util/List;
    .locals 0

    .line 18
    iget-object p0, p0, Lcom/android/camera/ui/tabedit/ModeAction;->mCameraTabModeTitlePerDraws:Ljava/util/List;

    return-object p0
.end method

.method static synthetic access$300(Lcom/android/camera/ui/tabedit/ModeAction;)Ljava/util/HashMap;
    .locals 0

    .line 18
    iget-object p0, p0, Lcom/android/camera/ui/tabedit/ModeAction;->mCameraTabModeRectTitleMap:Ljava/util/HashMap;

    return-object p0
.end method

.method static synthetic access$400(Lcom/android/camera/ui/tabedit/ModeAction;Ljava/util/List;Ljava/util/HashMap;F)V
    .locals 0

    .line 18
    invoke-direct {p0, p1, p2, p3}, Lcom/android/camera/ui/tabedit/ModeAction;->updateTitleDraws(Ljava/util/List;Ljava/util/HashMap;F)V

    return-void
.end method

.method static synthetic access$500(Lcom/android/camera/ui/tabedit/ModeAction;)Ljava/util/List;
    .locals 0

    .line 18
    iget-object p0, p0, Lcom/android/camera/ui/tabedit/ModeAction;->mCameraTabModeDraws:Ljava/util/List;

    return-object p0
.end method

.method static synthetic access$600(Lcom/android/camera/ui/tabedit/ModeAction;)Ljava/util/HashMap;
    .locals 0

    .line 18
    iget-object p0, p0, Lcom/android/camera/ui/tabedit/ModeAction;->mCameraTabModeRectMap:Ljava/util/HashMap;

    return-object p0
.end method

.method static synthetic access$700(Lcom/android/camera/ui/tabedit/ModeAction;)Ljava/util/HashMap;
    .locals 0

    .line 18
    iget-object p0, p0, Lcom/android/camera/ui/tabedit/ModeAction;->mCameraTabModeRectTextMap:Ljava/util/HashMap;

    return-object p0
.end method

.method static synthetic access$800(Lcom/android/camera/ui/tabedit/ModeAction;Ljava/util/List;Ljava/util/HashMap;Ljava/util/HashMap;ZF[I)V
    .locals 0

    .line 18
    invoke-direct/range {p0 .. p6}, Lcom/android/camera/ui/tabedit/ModeAction;->updateDraws(Ljava/util/List;Ljava/util/HashMap;Ljava/util/HashMap;ZF[I)V

    return-void
.end method

.method public static getBorderRange(Landroid/graphics/RectF;Z)Landroid/graphics/RectF;
    .locals 4

    .line 121
    invoke-virtual {p0}, Landroid/graphics/RectF;->height()F

    move-result v0

    const/high16 v1, 0x41200000    # 10.0f

    div-float/2addr v0, v1

    if-eqz p1, :cond_0

    .line 122
    sget p1, Lcom/android/camera/ui/tabedit/ModeAction;->mLineTabModePerWidthRange:F

    invoke-virtual {p0}, Landroid/graphics/RectF;->width()F

    move-result v1

    sub-float/2addr p1, v1

    neg-float p1, p1

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Landroid/graphics/RectF;->width()F

    move-result p1

    .line 123
    :goto_0
    iget v1, p0, Landroid/graphics/RectF;->left:F

    .line 124
    sget v2, Lcom/android/camera/ui/tabedit/ModeAction;->mLineTabModePerWidthRange:F

    invoke-virtual {p0}, Landroid/graphics/RectF;->width()F

    move-result v3

    sub-float/2addr v2, v3

    add-float/2addr v2, v1

    .line 125
    invoke-virtual {p0}, Landroid/graphics/RectF;->centerY()F

    move-result v3

    sub-float/2addr v3, v0

    .line 126
    invoke-virtual {p0}, Landroid/graphics/RectF;->centerY()F

    move-result p0

    add-float/2addr p0, v0

    .line 128
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0, v1, v3, v2, p0}, Landroid/graphics/RectF;-><init>(FFFF)V

    const/4 p0, 0x0

    .line 129
    invoke-virtual {v0, p1, p0}, Landroid/graphics/RectF;->offset(FF)V

    return-object v0
.end method

.method private varargs updateDraws(Ljava/util/List;Ljava/util/HashMap;Ljava/util/HashMap;ZF[I)V
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/android/camera/ui/tabedit/CameraTabEditDraw;",
            ">;",
            "Ljava/util/HashMap<",
            "Ljava/lang/Integer;",
            "Landroid/graphics/RectF;",
            ">;",
            "Ljava/util/HashMap<",
            "Ljava/lang/Integer;",
            "Landroid/graphics/RectF;",
            ">;ZF[I)V"
        }
    .end annotation

    const/4 v0, 0x0

    .line 192
    :goto_0
    array-length v1, p6

    if-ge v0, v1, :cond_2

    .line 193
    aget v1, p6, v0

    .line 195
    invoke-interface {p1, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/camera/ui/tabedit/CameraTabEditDraw;

    invoke-virtual {v2}, Lcom/android/camera/ui/tabedit/CameraTabEditDraw;->getTabModeRect()Landroid/graphics/RectF;

    move-result-object v2

    .line 196
    invoke-interface {p1, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/camera/ui/tabedit/CameraTabEditDraw;

    invoke-virtual {v3}, Lcom/android/camera/ui/tabedit/CameraTabEditDraw;->getTabModeTextRect()Landroid/graphics/RectF;

    move-result-object v3

    if-eqz p4, :cond_0

    add-int/lit8 v4, v1, 0x1

    goto :goto_1

    :cond_0
    move v4, v1

    .line 197
    :goto_1
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {p2, v4}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/graphics/RectF;

    if-eqz p4, :cond_1

    add-int/lit8 v5, v1, 0x1

    goto :goto_2

    :cond_1
    move v5, v1

    .line 198
    :goto_2
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {p3, v5}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/graphics/RectF;

    .line 200
    iget v6, v4, Landroid/graphics/RectF;->left:F

    iget v7, v2, Landroid/graphics/RectF;->left:F

    sub-float/2addr v6, v7

    mul-float/2addr v6, p5

    .line 201
    iget v4, v4, Landroid/graphics/RectF;->top:F

    iget v7, v2, Landroid/graphics/RectF;->top:F

    sub-float/2addr v4, v7

    mul-float/2addr v4, p5

    .line 202
    new-instance v7, Landroid/graphics/RectF;

    invoke-direct {v7, v2}, Landroid/graphics/RectF;-><init>(Landroid/graphics/RectF;)V

    .line 203
    invoke-virtual {v7, v6, v4}, Landroid/graphics/RectF;->offset(FF)V

    .line 205
    iget v2, v5, Landroid/graphics/RectF;->left:F

    iget v4, v3, Landroid/graphics/RectF;->left:F

    sub-float/2addr v2, v4

    mul-float/2addr v2, p5

    .line 206
    iget v4, v5, Landroid/graphics/RectF;->top:F

    iget v5, v3, Landroid/graphics/RectF;->top:F

    sub-float/2addr v4, v5

    mul-float/2addr v4, p5

    .line 207
    new-instance v5, Landroid/graphics/RectF;

    invoke-direct {v5, v3}, Landroid/graphics/RectF;-><init>(Landroid/graphics/RectF;)V

    .line 208
    invoke-virtual {v5, v2, v4}, Landroid/graphics/RectF;->offset(FF)V

    .line 210
    invoke-interface {p1, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/camera/ui/tabedit/CameraTabEditDraw;

    invoke-virtual {v2, v7}, Lcom/android/camera/ui/tabedit/CameraTabEditDraw;->setTabModeRect(Landroid/graphics/RectF;)V

    .line 211
    invoke-interface {p1, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/camera/ui/tabedit/CameraTabEditDraw;

    invoke-virtual {v1, v5}, Lcom/android/camera/ui/tabedit/CameraTabEditDraw;->setTabModeTextRect(Landroid/graphics/RectF;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 213
    :cond_2
    iget-object p0, p0, Lcom/android/camera/ui/tabedit/ModeAction;->mActionView:Landroid/view/View;

    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    return-void
.end method

.method private updateTitleDraws(Ljava/util/List;Ljava/util/HashMap;F)V
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/android/camera/ui/tabedit/CameraTabTitleDraw;",
            ">;",
            "Ljava/util/HashMap<",
            "Ljava/lang/Integer;",
            "Landroid/graphics/RectF;",
            ">;F)V"
        }
    .end annotation

    const/4 v0, 0x0

    .line 223
    :goto_0
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_0

    .line 225
    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/camera/ui/tabedit/CameraTabTitleDraw;

    invoke-virtual {v1}, Lcom/android/camera/ui/tabedit/CameraTabTitleDraw;->getRange()Landroid/graphics/RectF;

    move-result-object v1

    .line 226
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {p2, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/graphics/RectF;

    .line 228
    iget v3, v2, Landroid/graphics/RectF;->left:F

    iget v4, v1, Landroid/graphics/RectF;->left:F

    sub-float/2addr v3, v4

    mul-float/2addr v3, p3

    .line 229
    iget v4, v2, Landroid/graphics/RectF;->top:F

    iget v5, v1, Landroid/graphics/RectF;->top:F

    sub-float/2addr v4, v5

    mul-float/2addr v4, p3

    .line 230
    new-instance v5, Landroid/graphics/RectF;

    invoke-direct {v5, v1}, Landroid/graphics/RectF;-><init>(Landroid/graphics/RectF;)V

    .line 231
    invoke-virtual {v5, v3, v4}, Landroid/graphics/RectF;->offset(FF)V

    .line 233
    iget v3, v2, Landroid/graphics/RectF;->left:F

    iget v4, v1, Landroid/graphics/RectF;->left:F

    sub-float/2addr v3, v4

    mul-float/2addr v3, p3

    .line 234
    iget v2, v2, Landroid/graphics/RectF;->top:F

    iget v4, v1, Landroid/graphics/RectF;->top:F

    sub-float/2addr v2, v4

    mul-float/2addr v2, p3

    .line 235
    new-instance v4, Landroid/graphics/RectF;

    invoke-direct {v4, v1}, Landroid/graphics/RectF;-><init>(Landroid/graphics/RectF;)V

    .line 236
    invoke-virtual {v4, v3, v2}, Landroid/graphics/RectF;->offset(FF)V

    .line 238
    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/camera/ui/tabedit/CameraTabTitleDraw;

    invoke-virtual {v1, v5}, Lcom/android/camera/ui/tabedit/CameraTabTitleDraw;->setRange(Landroid/graphics/RectF;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 240
    :cond_0
    iget-object p0, p0, Lcom/android/camera/ui/tabedit/ModeAction;->mActionView:Landroid/view/View;

    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    return-void
.end method


# virtual methods
.method public cancelAnimator()V
    .locals 1

    const/4 v0, 0x0

    .line 244
    iput-boolean v0, p0, Lcom/android/camera/ui/tabedit/ModeAction;->mIsUpdateDraws:Z

    .line 245
    iget-object p0, p0, Lcom/android/camera/ui/tabedit/ModeAction;->mAnimatorDrawsValueAnimator:Landroid/animation/ValueAnimator;

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Landroid/animation/ValueAnimator;->cancel()V

    :cond_0
    return-void
.end method

.method public containsTabMode(Ljava/util/Map$Entry;IFF)Z
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map$Entry<",
            "Ljava/lang/Integer;",
            "Landroid/graphics/RectF;",
            ">;IFF)Z"
        }
    .end annotation

    .line 93
    invoke-interface {p1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/graphics/RectF;

    .line 94
    invoke-interface {p1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    .line 95
    invoke-virtual {p0, p3, p4}, Landroid/graphics/RectF;->contains(FF)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    return v1

    :cond_0
    int-to-float v0, p1

    .line 99
    sget v2, Lcom/android/camera/ui/tabedit/ModeAction;->mTabModePerCount:F

    rem-float/2addr v0, v2

    sub-int/2addr p2, v1

    const/4 v3, 0x0

    if-ne p1, p2, :cond_2

    .line 101
    invoke-static {p0, v1}, Lcom/android/camera/ui/tabedit/ModeAction;->getBorderRange(Landroid/graphics/RectF;Z)Landroid/graphics/RectF;

    move-result-object p1

    .line 102
    invoke-static {p0, v3}, Lcom/android/camera/ui/tabedit/ModeAction;->getBorderRange(Landroid/graphics/RectF;Z)Landroid/graphics/RectF;

    move-result-object p0

    .line 103
    invoke-virtual {p1, p3, p4}, Landroid/graphics/RectF;->contains(FF)Z

    move-result p1

    if-nez p1, :cond_5

    invoke-virtual {p0, p3, p4}, Landroid/graphics/RectF;->contains(FF)Z

    move-result p0

    if-eqz p0, :cond_1

    goto :goto_0

    :cond_1
    move v1, v3

    goto :goto_0

    :cond_2
    const/4 p1, 0x0

    cmpl-float p1, v0, p1

    if-nez p1, :cond_3

    .line 105
    invoke-static {p0, v1}, Lcom/android/camera/ui/tabedit/ModeAction;->getBorderRange(Landroid/graphics/RectF;Z)Landroid/graphics/RectF;

    move-result-object p0

    .line 106
    invoke-virtual {p0, p3, p4}, Landroid/graphics/RectF;->contains(FF)Z

    move-result v1

    goto :goto_0

    :cond_3
    const/high16 p1, 0x3f800000    # 1.0f

    sub-float/2addr v2, p1

    cmpl-float p1, v0, v2

    if-nez p1, :cond_4

    .line 108
    invoke-static {p0, v3}, Lcom/android/camera/ui/tabedit/ModeAction;->getBorderRange(Landroid/graphics/RectF;Z)Landroid/graphics/RectF;

    move-result-object p0

    .line 109
    invoke-virtual {p0, p3, p4}, Landroid/graphics/RectF;->contains(FF)Z

    move-result v1

    goto :goto_0

    .line 111
    :cond_4
    invoke-static {p0, v1}, Lcom/android/camera/ui/tabedit/ModeAction;->getBorderRange(Landroid/graphics/RectF;Z)Landroid/graphics/RectF;

    move-result-object p1

    .line 112
    invoke-static {p0, v3}, Lcom/android/camera/ui/tabedit/ModeAction;->getBorderRange(Landroid/graphics/RectF;Z)Landroid/graphics/RectF;

    move-result-object p0

    .line 114
    invoke-virtual {p1, p3, p4}, Landroid/graphics/RectF;->contains(FF)Z

    move-result p1

    if-nez p1, :cond_5

    invoke-virtual {p0, p3, p4}, Landroid/graphics/RectF;->contains(FF)Z

    move-result p0

    if-eqz p0, :cond_1

    :cond_5
    :goto_0
    return v1
.end method

.method public getAnimatorRange(ZII)[I
    .locals 5

    sub-int/2addr p3, p2

    if-nez p3, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 63
    :cond_0
    invoke-static {p3}, Ljava/lang/Math;->abs(I)I

    move-result p0

    new-array v0, p0, [I

    .line 64
    div-int/2addr p3, p0

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    if-ge v2, p0, :cond_2

    mul-int v3, p3, v2

    add-int/2addr v3, p2

    if-eqz p1, :cond_1

    move v4, v1

    goto :goto_1

    :cond_1
    const/4 v4, -0x1

    :goto_1
    add-int/2addr v3, v4

    .line 66
    aput v3, v0, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_2
    return-object v0
.end method

.method public getCurrentTabEditDraws()Ljava/util/List;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/android/camera/ui/tabedit/CameraTabEditDraw;",
            ">;"
        }
    .end annotation

    .line 57
    iget-object p0, p0, Lcom/android/camera/ui/tabedit/ModeAction;->mCameraTabModeDraws:Ljava/util/List;

    return-object p0
.end method

.method public getSelectedTabModeIndex(FF)I
    .locals 1

    const/4 v0, 0x0

    .line 72
    invoke-virtual {p0, p1, p2, v0}, Lcom/android/camera/ui/tabedit/ModeAction;->getSelectedTabModeIndex(FFZ)I

    move-result p0

    return p0
.end method

.method public getSelectedTabModeIndex(FFZ)I
    .locals 6

    .line 76
    iget-object v0, p0, Lcom/android/camera/ui/tabedit/ModeAction;->mCameraTabModeRectMap:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->entrySet()Ljava/util/Set;

    move-result-object v0

    .line 77
    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    const/4 v3, -0x1

    if-eqz v2, :cond_4

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    .line 78
    invoke-interface {v0}, Ljava/util/Set;->size()I

    move-result v4

    invoke-virtual {p0, v2, v4, p1, p2}, Lcom/android/camera/ui/tabedit/ModeAction;->containsTabMode(Ljava/util/Map$Entry;IFF)Z

    move-result v4

    if-eqz v4, :cond_0

    if-nez p3, :cond_1

    .line 79
    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Integer;

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    invoke-interface {v0}, Ljava/util/Set;->size()I

    move-result v5

    add-int/lit8 v5, v5, -0x1

    if-eq v4, v5, :cond_0

    .line 80
    :cond_1
    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    .line 81
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p2

    iget-object p3, p0, Lcom/android/camera/ui/tabedit/ModeAction;->mCameraTabModeDraws:Ljava/util/List;

    invoke-interface {p3}, Ljava/util/List;->size()I

    move-result p3

    if-ge p2, p3, :cond_3

    .line 82
    iget-object p0, p0, Lcom/android/camera/ui/tabedit/ModeAction;->mCameraTabModeDraws:Ljava/util/List;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p2

    invoke-interface {p0, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/camera/ui/tabedit/CameraTabEditDraw;

    invoke-virtual {p0}, Lcom/android/camera/ui/tabedit/CameraTabEditDraw;->getTabModeBean()Lcom/android/camera/ui/tabedit/CameraTabModeBean;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/camera/ui/tabedit/CameraTabModeBean;->isTabModeFixed()Z

    move-result p0

    if-eqz p0, :cond_2

    goto :goto_0

    .line 83
    :cond_2
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result v3

    :goto_0
    return v3

    .line 85
    :cond_3
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p0

    return p0

    :cond_4
    return v3
.end method

.method public getTabModeSize()I
    .locals 0

    .line 53
    iget-object p0, p0, Lcom/android/camera/ui/tabedit/ModeAction;->mCameraTabModeDraws:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result p0

    return p0
.end method

.method public setLineTabModePerWidthRange(FF)V
    .locals 0

    .line 48
    sput p1, Lcom/android/camera/ui/tabedit/ModeAction;->mLineTabModePerWidthRange:F

    .line 49
    sput p2, Lcom/android/camera/ui/tabedit/ModeAction;->mTabModePerCount:F

    return-void
.end method

.method public startUpdateTitleDraws()V
    .locals 1

    const/4 v0, 0x1

    .line 217
    iput-boolean v0, p0, Lcom/android/camera/ui/tabedit/ModeAction;->mIsUpdateTitleDraw:Z

    return-void
.end method

.method public varargs translateAnimatorDraws(Z[I)V
    .locals 3

    if-nez p2, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x1

    .line 135
    iput-boolean v0, p0, Lcom/android/camera/ui/tabedit/ModeAction;->mIsUpdateDraws:Z

    .line 136
    new-instance v0, Landroid/animation/ValueAnimator;

    invoke-direct {v0}, Landroid/animation/ValueAnimator;-><init>()V

    iput-object v0, p0, Lcom/android/camera/ui/tabedit/ModeAction;->mAnimatorDrawsValueAnimator:Landroid/animation/ValueAnimator;

    .line 137
    new-instance v1, Landroid/view/animation/LinearInterpolator;

    invoke-direct {v1}, Landroid/view/animation/LinearInterpolator;-><init>()V

    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 138
    iget-object v0, p0, Lcom/android/camera/ui/tabedit/ModeAction;->mAnimatorDrawsValueAnimator:Landroid/animation/ValueAnimator;

    const/4 v1, 0x2

    new-array v1, v1, [F

    fill-array-data v1, :array_0

    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->setFloatValues([F)V

    .line 139
    iget-object v0, p0, Lcom/android/camera/ui/tabedit/ModeAction;->mAnimatorDrawsValueAnimator:Landroid/animation/ValueAnimator;

    const-wide/16 v1, 0x12c

    invoke-virtual {v0, v1, v2}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    move-result-object v0

    new-instance v1, Lcom/android/camera/ui/tabedit/ModeAction$1;

    invoke-direct {v1, p0, p1, p2}, Lcom/android/camera/ui/tabedit/ModeAction$1;-><init>(Lcom/android/camera/ui/tabedit/ModeAction;Z[I)V

    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 150
    iget-object p1, p0, Lcom/android/camera/ui/tabedit/ModeAction;->mAnimatorDrawsValueAnimator:Landroid/animation/ValueAnimator;

    new-instance p2, Lcom/android/camera/ui/tabedit/ModeAction$2;

    invoke-direct {p2, p0}, Lcom/android/camera/ui/tabedit/ModeAction$2;-><init>(Lcom/android/camera/ui/tabedit/ModeAction;)V

    invoke-virtual {p1, p2}, Landroid/animation/ValueAnimator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    .line 183
    iget-object p0, p0, Lcom/android/camera/ui/tabedit/ModeAction;->mAnimatorDrawsValueAnimator:Landroid/animation/ValueAnimator;

    invoke-virtual {p0}, Landroid/animation/ValueAnimator;->start()V

    return-void

    :array_0
    .array-data 4
        0x0
        0x3f800000    # 1.0f
    .end array-data
.end method
