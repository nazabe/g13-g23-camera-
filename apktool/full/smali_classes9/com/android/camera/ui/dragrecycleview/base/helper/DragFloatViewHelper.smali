.class public Lcom/android/camera/ui/dragrecycleview/base/helper/DragFloatViewHelper;
.super Ljava/lang/Object;
.source "DragFloatViewHelper.java"


# instance fields
.field private currTouchedView:Landroid/view/View;

.field private manager:Landroid/view/WindowManager;

.field private offsetX:I

.field private offsetY:I

.field private params:Landroid/view/WindowManager$LayoutParams;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private initParams(Landroid/view/View;)Landroid/view/WindowManager$LayoutParams;
    .locals 0

    .line 80
    new-instance p0, Landroid/view/WindowManager$LayoutParams;

    invoke-direct {p0}, Landroid/view/WindowManager$LayoutParams;-><init>()V

    .line 81
    invoke-virtual {p1}, Landroid/view/View;->getWindowToken()Landroid/os/IBinder;

    move-result-object p1

    iput-object p1, p0, Landroid/view/WindowManager$LayoutParams;->token:Landroid/os/IBinder;

    const/4 p1, 0x2

    .line 82
    iput p1, p0, Landroid/view/WindowManager$LayoutParams;->type:I

    const/4 p1, -0x3

    .line 83
    iput p1, p0, Landroid/view/WindowManager$LayoutParams;->format:I

    const p1, 0x40320

    .line 85
    iput p1, p0, Landroid/view/WindowManager$LayoutParams;->flags:I

    const/16 p1, 0x33

    .line 87
    iput p1, p0, Landroid/view/WindowManager$LayoutParams;->gravity:I

    return-object p0
.end method


# virtual methods
.method protected createFloatView(Landroid/view/View;)Landroid/view/View;
    .locals 2

    .line 52
    new-instance p0, Landroid/widget/ImageView;

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-direct {p0, v0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 53
    invoke-virtual {p1}, Landroid/view/View;->destroyDrawingCache()V

    const/4 v0, 0x1

    .line 54
    invoke-virtual {p1, v0}, Landroid/view/View;->setDrawingCacheEnabled(Z)V

    .line 55
    invoke-virtual {p1}, Landroid/view/View;->getDrawingCache()Landroid/graphics/Bitmap;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 56
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v0

    if-nez v0, :cond_0

    .line 57
    new-instance v0, Landroid/view/ViewGroup$LayoutParams;

    const/4 v1, -0x2

    invoke-direct {v0, v1, v1}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {p0, v0}, Landroid/widget/ImageView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 58
    invoke-virtual {p0, p1}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    :cond_0
    return-object p0
.end method

.method public createView(Landroid/view/View;FFF)V
    .locals 4

    .line 31
    invoke-virtual {p0, p1}, Lcom/android/camera/ui/dragrecycleview/base/helper/DragFloatViewHelper;->createFloatView(Landroid/view/View;)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/android/camera/ui/dragrecycleview/base/helper/DragFloatViewHelper;->currTouchedView:Landroid/view/View;

    .line 33
    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "window"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/WindowManager;

    iput-object v0, p0, Lcom/android/camera/ui/dragrecycleview/base/helper/DragFloatViewHelper;->manager:Landroid/view/WindowManager;

    .line 35
    iget-object v0, p0, Lcom/android/camera/ui/dragrecycleview/base/helper/DragFloatViewHelper;->currTouchedView:Landroid/view/View;

    invoke-direct {p0, v0}, Lcom/android/camera/ui/dragrecycleview/base/helper/DragFloatViewHelper;->initParams(Landroid/view/View;)Landroid/view/WindowManager$LayoutParams;

    move-result-object v0

    iput-object v0, p0, Lcom/android/camera/ui/dragrecycleview/base/helper/DragFloatViewHelper;->params:Landroid/view/WindowManager$LayoutParams;

    .line 36
    invoke-virtual {p1}, Landroid/view/View;->getWidth()I

    move-result v1

    int-to-float v1, v1

    mul-float/2addr v1, p4

    float-to-int v1, v1

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->width:I

    .line 37
    iget-object v0, p0, Lcom/android/camera/ui/dragrecycleview/base/helper/DragFloatViewHelper;->params:Landroid/view/WindowManager$LayoutParams;

    invoke-virtual {p1}, Landroid/view/View;->getHeight()I

    move-result v1

    int-to-float v1, v1

    mul-float/2addr v1, p4

    float-to-int p4, v1

    iput p4, v0, Landroid/view/WindowManager$LayoutParams;->height:I

    .line 38
    invoke-virtual {p0, p1}, Lcom/android/camera/ui/dragrecycleview/base/helper/DragFloatViewHelper;->getLocation(Landroid/view/View;)[I

    move-result-object p1

    .line 39
    iget-object p4, p0, Lcom/android/camera/ui/dragrecycleview/base/helper/DragFloatViewHelper;->params:Landroid/view/WindowManager$LayoutParams;

    const/4 v0, 0x0

    aget v1, p1, v0

    iput v1, p4, Landroid/view/WindowManager$LayoutParams;->x:I

    const/4 v1, 0x1

    .line 40
    aget v2, p1, v1

    iput v2, p4, Landroid/view/WindowManager$LayoutParams;->y:I

    .line 41
    iget-object v2, p0, Lcom/android/camera/ui/dragrecycleview/base/helper/DragFloatViewHelper;->manager:Landroid/view/WindowManager;

    iget-object v3, p0, Lcom/android/camera/ui/dragrecycleview/base/helper/DragFloatViewHelper;->currTouchedView:Landroid/view/View;

    invoke-interface {v2, v3, p4}, Landroid/view/WindowManager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 43
    aget p4, p1, v0

    int-to-float p4, p4

    sub-float/2addr p2, p4

    float-to-int p2, p2

    iput p2, p0, Lcom/android/camera/ui/dragrecycleview/base/helper/DragFloatViewHelper;->offsetX:I

    .line 44
    aget p1, p1, v1

    int-to-float p1, p1

    sub-float/2addr p3, p1

    float-to-int p1, p3

    iput p1, p0, Lcom/android/camera/ui/dragrecycleview/base/helper/DragFloatViewHelper;->offsetY:I

    return-void
.end method

.method public getFloatView()Landroid/view/View;
    .locals 0

    .line 67
    iget-object p0, p0, Lcom/android/camera/ui/dragrecycleview/base/helper/DragFloatViewHelper;->currTouchedView:Landroid/view/View;

    return-object p0
.end method

.method protected getLocation(Landroid/view/View;)[I
    .locals 0

    const/4 p0, 0x2

    new-array p0, p0, [I

    .line 73
    invoke-virtual {p1, p0}, Landroid/view/View;->getLocationOnScreen([I)V

    return-object p0
.end method

.method public removeView()V
    .locals 1

    .line 109
    iget-object v0, p0, Lcom/android/camera/ui/dragrecycleview/base/helper/DragFloatViewHelper;->currTouchedView:Landroid/view/View;

    if-eqz v0, :cond_0

    iget-object p0, p0, Lcom/android/camera/ui/dragrecycleview/base/helper/DragFloatViewHelper;->manager:Landroid/view/WindowManager;

    if-eqz p0, :cond_0

    .line 110
    invoke-interface {p0, v0}, Landroid/view/WindowManager;->removeView(Landroid/view/View;)V

    :cond_0
    return-void
.end method

.method public updateView(II)V
    .locals 3

    .line 98
    iget-object v0, p0, Lcom/android/camera/ui/dragrecycleview/base/helper/DragFloatViewHelper;->currTouchedView:Landroid/view/View;

    if-eqz v0, :cond_0

    .line 99
    iget-object v1, p0, Lcom/android/camera/ui/dragrecycleview/base/helper/DragFloatViewHelper;->params:Landroid/view/WindowManager$LayoutParams;

    iget v2, p0, Lcom/android/camera/ui/dragrecycleview/base/helper/DragFloatViewHelper;->offsetX:I

    sub-int/2addr p1, v2

    iput p1, v1, Landroid/view/WindowManager$LayoutParams;->x:I

    .line 100
    iget p1, p0, Lcom/android/camera/ui/dragrecycleview/base/helper/DragFloatViewHelper;->offsetY:I

    sub-int/2addr p2, p1

    iput p2, v1, Landroid/view/WindowManager$LayoutParams;->y:I

    .line 101
    iget-object p0, p0, Lcom/android/camera/ui/dragrecycleview/base/helper/DragFloatViewHelper;->manager:Landroid/view/WindowManager;

    invoke-interface {p0, v0, v1}, Landroid/view/WindowManager;->updateViewLayout(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    :cond_0
    return-void
.end method
