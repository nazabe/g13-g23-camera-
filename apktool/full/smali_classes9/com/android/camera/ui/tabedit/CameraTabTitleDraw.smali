.class public Lcom/android/camera/ui/tabedit/CameraTabTitleDraw;
.super Ljava/lang/Object;
.source "CameraTabTitleDraw.java"


# instance fields
.field private mContext:Landroid/content/Context;

.field private mRange:Landroid/graphics/RectF;

.field private mTextPaint:Landroid/graphics/Paint;

.field private mTitle:Ljava/lang/String;


# direct methods
.method public constructor <init>(Landroid/content/Context;Ljava/lang/String;Landroid/graphics/Paint;)V
    .locals 0

    .line 19
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 20
    iput-object p1, p0, Lcom/android/camera/ui/tabedit/CameraTabTitleDraw;->mContext:Landroid/content/Context;

    .line 21
    iput-object p3, p0, Lcom/android/camera/ui/tabedit/CameraTabTitleDraw;->mTextPaint:Landroid/graphics/Paint;

    .line 22
    iput-object p2, p0, Lcom/android/camera/ui/tabedit/CameraTabTitleDraw;->mTitle:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public getContext()Landroid/content/Context;
    .locals 0

    .line 30
    iget-object p0, p0, Lcom/android/camera/ui/tabedit/CameraTabTitleDraw;->mContext:Landroid/content/Context;

    return-object p0
.end method

.method public getRange()Landroid/graphics/RectF;
    .locals 0

    .line 54
    iget-object p0, p0, Lcom/android/camera/ui/tabedit/CameraTabTitleDraw;->mRange:Landroid/graphics/RectF;

    return-object p0
.end method

.method public getTextPaint()Landroid/graphics/Paint;
    .locals 0

    .line 38
    iget-object p0, p0, Lcom/android/camera/ui/tabedit/CameraTabTitleDraw;->mTextPaint:Landroid/graphics/Paint;

    return-object p0
.end method

.method public getTitle()Ljava/lang/String;
    .locals 0

    .line 46
    iget-object p0, p0, Lcom/android/camera/ui/tabedit/CameraTabTitleDraw;->mTitle:Ljava/lang/String;

    return-object p0
.end method

.method public onDraw(Landroid/graphics/Canvas;)V
    .locals 4

    .line 26
    iget-object v0, p0, Lcom/android/camera/ui/tabedit/CameraTabTitleDraw;->mTitle:Ljava/lang/String;

    iget-object v1, p0, Lcom/android/camera/ui/tabedit/CameraTabTitleDraw;->mRange:Landroid/graphics/RectF;

    iget v2, v1, Landroid/graphics/RectF;->left:F

    iget v1, v1, Landroid/graphics/RectF;->bottom:F

    iget-object v3, p0, Lcom/android/camera/ui/tabedit/CameraTabTitleDraw;->mTextPaint:Landroid/graphics/Paint;

    invoke-virtual {v3}, Landroid/graphics/Paint;->getFontMetrics()Landroid/graphics/Paint$FontMetrics;

    move-result-object v3

    iget v3, v3, Landroid/graphics/Paint$FontMetrics;->bottom:F

    sub-float/2addr v1, v3

    iget-object p0, p0, Lcom/android/camera/ui/tabedit/CameraTabTitleDraw;->mTextPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v2, v1, p0}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    return-void
.end method

.method public setContext(Landroid/content/Context;)V
    .locals 0

    .line 34
    iput-object p1, p0, Lcom/android/camera/ui/tabedit/CameraTabTitleDraw;->mContext:Landroid/content/Context;

    return-void
.end method

.method public setRange(Landroid/graphics/RectF;)V
    .locals 0

    .line 58
    iput-object p1, p0, Lcom/android/camera/ui/tabedit/CameraTabTitleDraw;->mRange:Landroid/graphics/RectF;

    return-void
.end method

.method public setTextPaint(Landroid/graphics/Paint;)V
    .locals 0

    .line 42
    iput-object p1, p0, Lcom/android/camera/ui/tabedit/CameraTabTitleDraw;->mTextPaint:Landroid/graphics/Paint;

    return-void
.end method

.method public setTitle(Ljava/lang/String;)V
    .locals 0

    .line 50
    iput-object p1, p0, Lcom/android/camera/ui/tabedit/CameraTabTitleDraw;->mTitle:Ljava/lang/String;

    return-void
.end method
