.class public Lcom/android/camera/ui/SelfieFlashView;
.super Landroid/view/View;
.source "SelfieFlashView.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "CAM_SelfieFlashView"


# instance fields
.field private rectF:Landroid/graphics/RectF;

.field private targetPaint:Landroid/graphics/Paint;


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    .line 47
    invoke-direct {p0, p1, p2}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 48
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1}, Landroid/graphics/Paint;-><init>()V

    iput-object p1, p0, Lcom/android/camera/ui/SelfieFlashView;->targetPaint:Landroid/graphics/Paint;

    const/4 p0, -0x1

    .line 49
    invoke-virtual {p1, p0}, Landroid/graphics/Paint;->setColor(I)V

    return-void
.end method


# virtual methods
.method public close()V
    .locals 1

    const/16 v0, 0x8

    .line 67
    invoke-virtual {p0, v0}, Landroid/view/View;->setVisibility(I)V

    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 3

    .line 54
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lcom/android/camera/ui/SelfieFlashView;->rectF:Landroid/graphics/RectF;

    const/4 v1, 0x0

    .line 55
    iput v1, v0, Landroid/graphics/RectF;->left:F

    .line 56
    invoke-virtual {p1}, Landroid/graphics/Canvas;->getWidth()I

    move-result v2

    int-to-float v2, v2

    iput v2, v0, Landroid/graphics/RectF;->right:F

    .line 57
    iget-object v0, p0, Lcom/android/camera/ui/SelfieFlashView;->rectF:Landroid/graphics/RectF;

    iput v1, v0, Landroid/graphics/RectF;->top:F

    .line 58
    invoke-virtual {p1}, Landroid/graphics/Canvas;->getHeight()I

    move-result v1

    int-to-float v1, v1

    iput v1, v0, Landroid/graphics/RectF;->bottom:F

    .line 59
    iget-object v0, p0, Lcom/android/camera/ui/SelfieFlashView;->rectF:Landroid/graphics/RectF;

    iget-object p0, p0, Lcom/android/camera/ui/SelfieFlashView;->targetPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, p0}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 0

    .line 0
    const/4 p0, 0x1

    return p0
.end method

.method public open()V
    .locals 1

    const/4 v0, 0x0

    .line 63
    invoke-virtual {p0, v0}, Landroid/view/View;->setVisibility(I)V

    return-void
.end method
