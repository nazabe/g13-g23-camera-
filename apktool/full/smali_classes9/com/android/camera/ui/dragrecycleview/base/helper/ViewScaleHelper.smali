.class public Lcom/android/camera/ui/dragrecycleview/base/helper/ViewScaleHelper;
.super Ljava/lang/Object;
.source "ViewScaleHelper.java"


# static fields
.field public static final VIEW_HEIGHT_KEY:I = -0x54b2

.field public static final VIEW_WIDTH_KEY:I = -0x54b1


# instance fields
.field private contentView:Landroid/view/View;

.field private horizontalView:Landroid/view/View;

.field private isInScaleMode:Z

.field private scale:F

.field private verticalViewList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/view/View;",
            ">;"
        }
    .end annotation
.end field

.field private verticalWidth:I


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 14
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 18
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/android/camera/ui/dragrecycleview/base/helper/ViewScaleHelper;->verticalViewList:Ljava/util/List;

    const/high16 v0, 0x3f000000    # 0.5f

    .line 24
    iput v0, p0, Lcom/android/camera/ui/dragrecycleview/base/helper/ViewScaleHelper;->scale:F

    return-void
.end method

.method private recordViewHeight(Landroid/view/View;)V
    .locals 1

    .line 129
    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p0

    iget p0, p0, Landroid/view/ViewGroup$LayoutParams;->height:I

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    const/16 v0, -0x54b2

    invoke-virtual {p1, v0, p0}, Landroid/view/View;->setTag(ILjava/lang/Object;)V

    return-void
.end method

.method private recordViewWidth(Landroid/view/View;)V
    .locals 1

    .line 125
    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p0

    iget p0, p0, Landroid/view/ViewGroup$LayoutParams;->width:I

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    const/16 v0, -0x54b1

    invoke-virtual {p1, v0, p0}, Landroid/view/View;->setTag(ILjava/lang/Object;)V

    return-void
.end method

.method private restoreView(Landroid/view/View;)V
    .locals 1

    const/16 p0, -0x54b1

    .line 134
    invoke-virtual {p1, p0}, Landroid/view/View;->getTag(I)Ljava/lang/Object;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 135
    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast p0, Ljava/lang/Integer;

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    iput p0, v0, Landroid/view/ViewGroup$LayoutParams;->width:I

    :cond_0
    const/16 p0, -0x54b2

    .line 137
    invoke-virtual {p1, p0}, Landroid/view/View;->getTag(I)Ljava/lang/Object;

    move-result-object p0

    if-eqz p0, :cond_1

    .line 138
    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p1

    check-cast p0, Ljava/lang/Integer;

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    iput p0, p1, Landroid/view/ViewGroup$LayoutParams;->height:I

    :cond_1
    return-void
.end method

.method private scaleContentView(Landroid/view/View;)V
    .locals 3

    .line 118
    invoke-direct {p0, p1}, Lcom/android/camera/ui/dragrecycleview/base/helper/ViewScaleHelper;->recordViewWidth(Landroid/view/View;)V

    .line 119
    invoke-direct {p0, p1}, Lcom/android/camera/ui/dragrecycleview/base/helper/ViewScaleHelper;->recordViewHeight(Landroid/view/View;)V

    .line 120
    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    invoke-virtual {p1}, Landroid/view/View;->getWidth()I

    move-result v1

    int-to-float v1, v1

    iget v2, p0, Lcom/android/camera/ui/dragrecycleview/base/helper/ViewScaleHelper;->scale:F

    div-float/2addr v1, v2

    float-to-int v1, v1

    iput v1, v0, Landroid/view/ViewGroup$LayoutParams;->width:I

    .line 121
    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    invoke-virtual {p1}, Landroid/view/View;->getHeight()I

    move-result p1

    int-to-float p1, p1

    iget p0, p0, Lcom/android/camera/ui/dragrecycleview/base/helper/ViewScaleHelper;->scale:F

    div-float/2addr p1, p0

    float-to-int p0, p1

    iput p0, v0, Landroid/view/ViewGroup$LayoutParams;->height:I

    return-void
.end method

.method private scaleVerticalView(Landroid/view/View;I)V
    .locals 0

    .line 107
    invoke-direct {p0, p1}, Lcom/android/camera/ui/dragrecycleview/base/helper/ViewScaleHelper;->recordViewWidth(Landroid/view/View;)V

    .line 108
    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p0

    iput p2, p0, Landroid/view/ViewGroup$LayoutParams;->width:I

    return-void
.end method


# virtual methods
.method public addVerticalView(Landroid/view/View;)V
    .locals 1

    .line 91
    iget-object v0, p0, Lcom/android/camera/ui/dragrecycleview/base/helper/ViewScaleHelper;->verticalViewList:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 93
    iget-boolean v0, p0, Lcom/android/camera/ui/dragrecycleview/base/helper/ViewScaleHelper;->isInScaleMode:Z

    if-eqz v0, :cond_0

    .line 94
    iget v0, p0, Lcom/android/camera/ui/dragrecycleview/base/helper/ViewScaleHelper;->verticalWidth:I

    invoke-direct {p0, p1, v0}, Lcom/android/camera/ui/dragrecycleview/base/helper/ViewScaleHelper;->scaleVerticalView(Landroid/view/View;I)V

    :cond_0
    return-void
.end method

.method public getContentView()Landroid/view/View;
    .locals 0

    .line 143
    iget-object p0, p0, Lcom/android/camera/ui/dragrecycleview/base/helper/ViewScaleHelper;->contentView:Landroid/view/View;

    return-object p0
.end method

.method public getHorizontalView()Landroid/view/View;
    .locals 0

    .line 151
    iget-object p0, p0, Lcom/android/camera/ui/dragrecycleview/base/helper/ViewScaleHelper;->horizontalView:Landroid/view/View;

    return-object p0
.end method

.method public getScale()F
    .locals 0

    .line 32
    iget p0, p0, Lcom/android/camera/ui/dragrecycleview/base/helper/ViewScaleHelper;->scale:F

    return p0
.end method

.method public declared-synchronized isInScaleMode()Z
    .locals 1

    monitor-enter p0

    .line 28
    :try_start_0
    iget-boolean v0, p0, Lcom/android/camera/ui/dragrecycleview/base/helper/ViewScaleHelper;->isInScaleMode:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return v0

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public setContentView(Landroid/view/View;)V
    .locals 0

    .line 147
    iput-object p1, p0, Lcom/android/camera/ui/dragrecycleview/base/helper/ViewScaleHelper;->contentView:Landroid/view/View;

    return-void
.end method

.method public setHorizontalView(Landroid/view/View;)V
    .locals 0

    .line 155
    iput-object p1, p0, Lcom/android/camera/ui/dragrecycleview/base/helper/ViewScaleHelper;->horizontalView:Landroid/view/View;

    return-void
.end method

.method public declared-synchronized startScaleModel()V
    .locals 3

    monitor-enter p0

    .line 50
    :try_start_0
    iget-boolean v0, p0, Lcom/android/camera/ui/dragrecycleview/base/helper/ViewScaleHelper;->isInScaleMode:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v0, :cond_0

    .line 51
    monitor-exit p0

    return-void

    :cond_0
    const/4 v0, 0x1

    .line 53
    :try_start_1
    iput-boolean v0, p0, Lcom/android/camera/ui/dragrecycleview/base/helper/ViewScaleHelper;->isInScaleMode:Z

    .line 55
    iget-object v0, p0, Lcom/android/camera/ui/dragrecycleview/base/helper/ViewScaleHelper;->contentView:Landroid/view/View;

    invoke-direct {p0, v0}, Lcom/android/camera/ui/dragrecycleview/base/helper/ViewScaleHelper;->scaleContentView(Landroid/view/View;)V

    .line 56
    iget-object v0, p0, Lcom/android/camera/ui/dragrecycleview/base/helper/ViewScaleHelper;->horizontalView:Landroid/view/View;

    invoke-direct {p0, v0}, Lcom/android/camera/ui/dragrecycleview/base/helper/ViewScaleHelper;->scaleContentView(Landroid/view/View;)V

    .line 57
    iget-object v0, p0, Lcom/android/camera/ui/dragrecycleview/base/helper/ViewScaleHelper;->horizontalView:Landroid/view/View;

    iget v1, p0, Lcom/android/camera/ui/dragrecycleview/base/helper/ViewScaleHelper;->scale:F

    invoke-virtual {v0, v1}, Landroid/view/View;->setScaleX(F)V

    .line 58
    iget-object v0, p0, Lcom/android/camera/ui/dragrecycleview/base/helper/ViewScaleHelper;->horizontalView:Landroid/view/View;

    iget v1, p0, Lcom/android/camera/ui/dragrecycleview/base/helper/ViewScaleHelper;->scale:F

    invoke-virtual {v0, v1}, Landroid/view/View;->setScaleY(F)V

    .line 59
    iget-object v0, p0, Lcom/android/camera/ui/dragrecycleview/base/helper/ViewScaleHelper;->horizontalView:Landroid/view/View;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setPivotX(F)V

    .line 60
    iget-object v0, p0, Lcom/android/camera/ui/dragrecycleview/base/helper/ViewScaleHelper;->horizontalView:Landroid/view/View;

    invoke-virtual {v0, v1}, Landroid/view/View;->setPivotY(F)V

    .line 63
    iget-object v0, p0, Lcom/android/camera/ui/dragrecycleview/base/helper/ViewScaleHelper;->verticalViewList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/View;

    .line 65
    invoke-virtual {v1}, Landroid/view/View;->getWidth()I

    move-result v2

    iput v2, p0, Lcom/android/camera/ui/dragrecycleview/base/helper/ViewScaleHelper;->verticalWidth:I

    .line 66
    invoke-direct {p0, v1, v2}, Lcom/android/camera/ui/dragrecycleview/base/helper/ViewScaleHelper;->scaleVerticalView(Landroid/view/View;I)V

    .line 67
    invoke-virtual {v1}, Landroid/view/View;->requestLayout()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    .line 69
    :cond_1
    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public declared-synchronized stopScaleModel()V
    .locals 2

    monitor-enter p0

    .line 75
    :try_start_0
    iget-boolean v0, p0, Lcom/android/camera/ui/dragrecycleview/base/helper/ViewScaleHelper;->isInScaleMode:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v0, :cond_0

    .line 76
    monitor-exit p0

    return-void

    :cond_0
    const/4 v0, 0x0

    .line 78
    :try_start_1
    iput-boolean v0, p0, Lcom/android/camera/ui/dragrecycleview/base/helper/ViewScaleHelper;->isInScaleMode:Z

    .line 79
    iget-object v0, p0, Lcom/android/camera/ui/dragrecycleview/base/helper/ViewScaleHelper;->contentView:Landroid/view/View;

    invoke-direct {p0, v0}, Lcom/android/camera/ui/dragrecycleview/base/helper/ViewScaleHelper;->restoreView(Landroid/view/View;)V

    .line 80
    iget-object v0, p0, Lcom/android/camera/ui/dragrecycleview/base/helper/ViewScaleHelper;->horizontalView:Landroid/view/View;

    invoke-direct {p0, v0}, Lcom/android/camera/ui/dragrecycleview/base/helper/ViewScaleHelper;->restoreView(Landroid/view/View;)V

    .line 81
    iget-object v0, p0, Lcom/android/camera/ui/dragrecycleview/base/helper/ViewScaleHelper;->verticalViewList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/View;

    .line 82
    invoke-direct {p0, v1}, Lcom/android/camera/ui/dragrecycleview/base/helper/ViewScaleHelper;->restoreView(Landroid/view/View;)V

    .line 83
    invoke-virtual {v1}, Landroid/view/View;->requestLayout()V

    goto :goto_0

    .line 85
    :cond_1
    iget-object v0, p0, Lcom/android/camera/ui/dragrecycleview/base/helper/ViewScaleHelper;->horizontalView:Landroid/view/View;

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-virtual {v0, v1}, Landroid/view/View;->setScaleX(F)V

    .line 86
    iget-object v0, p0, Lcom/android/camera/ui/dragrecycleview/base/helper/ViewScaleHelper;->horizontalView:Landroid/view/View;

    invoke-virtual {v0, v1}, Landroid/view/View;->setScaleY(F)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 88
    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public toggleScaleModel()V
    .locals 1

    .line 39
    iget-boolean v0, p0, Lcom/android/camera/ui/dragrecycleview/base/helper/ViewScaleHelper;->isInScaleMode:Z

    if-eqz v0, :cond_0

    .line 40
    invoke-virtual {p0}, Lcom/android/camera/ui/dragrecycleview/base/helper/ViewScaleHelper;->stopScaleModel()V

    goto :goto_0

    .line 42
    :cond_0
    invoke-virtual {p0}, Lcom/android/camera/ui/dragrecycleview/base/helper/ViewScaleHelper;->startScaleModel()V

    :goto_0
    return-void
.end method
