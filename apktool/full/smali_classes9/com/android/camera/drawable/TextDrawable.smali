.class public Lcom/android/camera/drawable/TextDrawable;
.super Landroid/graphics/drawable/StateListDrawable;
.source "TextDrawable.java"


# static fields
.field private static final DEFAULT_COLOR:I = -0x1

.field private static final DEFAULT_TEXTSIZE:I = 0xf


# instance fields
.field protected mIntrinsicHeight:I

.field protected mIntrinsicWidth:I

.field protected mPaint:Landroid/graphics/Paint;

.field protected mText:Ljava/lang/CharSequence;

.field protected mUseDropShadow:Z


# direct methods
.method public constructor <init>(Landroid/content/res/Resources;)V
    .locals 1

    const-string v0, ""

    .line 46
    invoke-direct {p0, p1, v0}, Lcom/android/camera/drawable/TextDrawable;-><init>(Landroid/content/res/Resources;Ljava/lang/CharSequence;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/res/Resources;Ljava/lang/CharSequence;)V
    .locals 2

    .line 49
    invoke-direct {p0}, Landroid/graphics/drawable/StateListDrawable;-><init>()V

    .line 50
    iput-object p2, p0, Lcom/android/camera/drawable/TextDrawable;->mText:Ljava/lang/CharSequence;

    .line 51
    invoke-direct {p0}, Lcom/android/camera/drawable/TextDrawable;->updatePaint()V

    const/high16 p2, 0x41700000    # 15.0f

    .line 53
    invoke-virtual {p1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p1

    const/4 v0, 0x2

    .line 52
    invoke-static {v0, p2, p1}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result p1

    .line 54
    iget-object p2, p0, Lcom/android/camera/drawable/TextDrawable;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {p2, p1}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 55
    iget-object p1, p0, Lcom/android/camera/drawable/TextDrawable;->mPaint:Landroid/graphics/Paint;

    const/4 p2, -0x1

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setColor(I)V

    .line 56
    iget-object p1, p0, Lcom/android/camera/drawable/TextDrawable;->mPaint:Landroid/graphics/Paint;

    iget-object p2, p0, Lcom/android/camera/drawable/TextDrawable;->mText:Ljava/lang/CharSequence;

    const/4 v0, 0x0

    invoke-interface {p2}, Ljava/lang/CharSequence;->length()I

    move-result v1

    invoke-virtual {p1, p2, v0, v1}, Landroid/graphics/Paint;->measureText(Ljava/lang/CharSequence;II)F

    move-result p1

    float-to-double p1, p1

    const-wide/high16 v0, 0x3fe0000000000000L    # 0.5

    add-double/2addr p1, v0

    double-to-int p1, p1

    iput p1, p0, Lcom/android/camera/drawable/TextDrawable;->mIntrinsicWidth:I

    .line 57
    iget-object p1, p0, Lcom/android/camera/drawable/TextDrawable;->mPaint:Landroid/graphics/Paint;

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->getFontMetricsInt(Landroid/graphics/Paint$FontMetricsInt;)I

    move-result p1

    iput p1, p0, Lcom/android/camera/drawable/TextDrawable;->mIntrinsicHeight:I

    return-void
.end method

.method public constructor <init>(Landroid/content/res/Resources;Ljava/lang/CharSequence;ILandroid/content/Context;)V
    .locals 0

    .line 71
    invoke-direct {p0}, Landroid/graphics/drawable/StateListDrawable;-><init>()V

    .line 72
    iput-object p2, p0, Lcom/android/camera/drawable/TextDrawable;->mText:Ljava/lang/CharSequence;

    .line 73
    invoke-direct {p0}, Lcom/android/camera/drawable/TextDrawable;->updatePaint()V

    const/high16 p2, 0x41700000    # 15.0f

    .line 75
    invoke-virtual {p1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p1

    const/4 p4, 0x2

    .line 74
    invoke-static {p4, p2, p1}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result p1

    .line 76
    iget-object p2, p0, Lcom/android/camera/drawable/TextDrawable;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {p2, p1}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 77
    iget-object p1, p0, Lcom/android/camera/drawable/TextDrawable;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, p3}, Landroid/graphics/Paint;->setColor(I)V

    .line 78
    iget-object p1, p0, Lcom/android/camera/drawable/TextDrawable;->mPaint:Landroid/graphics/Paint;

    iget-object p2, p0, Lcom/android/camera/drawable/TextDrawable;->mText:Ljava/lang/CharSequence;

    const/4 p3, 0x0

    invoke-interface {p2}, Ljava/lang/CharSequence;->length()I

    move-result p4

    invoke-virtual {p1, p2, p3, p4}, Landroid/graphics/Paint;->measureText(Ljava/lang/CharSequence;II)F

    move-result p1

    float-to-double p1, p1

    const-wide/high16 p3, 0x3fe0000000000000L    # 0.5

    add-double/2addr p1, p3

    double-to-int p1, p1

    iput p1, p0, Lcom/android/camera/drawable/TextDrawable;->mIntrinsicWidth:I

    .line 79
    iget-object p1, p0, Lcom/android/camera/drawable/TextDrawable;->mPaint:Landroid/graphics/Paint;

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->getFontMetricsInt(Landroid/graphics/Paint$FontMetricsInt;)I

    move-result p1

    iput p1, p0, Lcom/android/camera/drawable/TextDrawable;->mIntrinsicHeight:I

    return-void
.end method

.method public constructor <init>(Landroid/content/res/Resources;Ljava/lang/CharSequence;Landroid/content/Context;)V
    .locals 2

    .line 60
    invoke-direct {p0}, Landroid/graphics/drawable/StateListDrawable;-><init>()V

    .line 61
    iput-object p2, p0, Lcom/android/camera/drawable/TextDrawable;->mText:Ljava/lang/CharSequence;

    .line 62
    invoke-direct {p0}, Lcom/android/camera/drawable/TextDrawable;->updatePaint()V

    const/high16 p2, 0x41700000    # 15.0f

    .line 64
    invoke-virtual {p1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p1

    const/4 p3, 0x2

    .line 63
    invoke-static {p3, p2, p1}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result p1

    .line 65
    iget-object p2, p0, Lcom/android/camera/drawable/TextDrawable;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {p2, p1}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 66
    iget-object p1, p0, Lcom/android/camera/drawable/TextDrawable;->mPaint:Landroid/graphics/Paint;

    const/4 p2, -0x1

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setColor(I)V

    .line 67
    iget-object p1, p0, Lcom/android/camera/drawable/TextDrawable;->mPaint:Landroid/graphics/Paint;

    iget-object p2, p0, Lcom/android/camera/drawable/TextDrawable;->mText:Ljava/lang/CharSequence;

    const/4 p3, 0x0

    invoke-interface {p2}, Ljava/lang/CharSequence;->length()I

    move-result v0

    invoke-virtual {p1, p2, p3, v0}, Landroid/graphics/Paint;->measureText(Ljava/lang/CharSequence;II)F

    move-result p1

    float-to-double p1, p1

    const-wide/high16 v0, 0x3fe0000000000000L    # 0.5

    add-double/2addr p1, v0

    double-to-int p1, p1

    iput p1, p0, Lcom/android/camera/drawable/TextDrawable;->mIntrinsicWidth:I

    .line 68
    iget-object p1, p0, Lcom/android/camera/drawable/TextDrawable;->mPaint:Landroid/graphics/Paint;

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->getFontMetricsInt(Landroid/graphics/Paint$FontMetricsInt;)I

    move-result p1

    iput p1, p0, Lcom/android/camera/drawable/TextDrawable;->mIntrinsicHeight:I

    return-void
.end method

.method private updatePaint()V
    .locals 3

    .line 83
    iget-object v0, p0, Lcom/android/camera/drawable/TextDrawable;->mPaint:Landroid/graphics/Paint;

    if-nez v0, :cond_0

    .line 84
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/android/camera/drawable/TextDrawable;->mPaint:Landroid/graphics/Paint;

    .line 86
    :cond_0
    iget-object v0, p0, Lcom/android/camera/drawable/TextDrawable;->mPaint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 87
    iget-boolean v0, p0, Lcom/android/camera/drawable/TextDrawable;->mUseDropShadow:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    .line 88
    iget-object v0, p0, Lcom/android/camera/drawable/TextDrawable;->mPaint:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 89
    iget-object p0, p0, Lcom/android/camera/drawable/TextDrawable;->mPaint:Landroid/graphics/Paint;

    const/high16 v0, 0x41200000    # 10.0f

    const/high16 v2, -0x1000000

    invoke-virtual {p0, v0, v1, v1, v2}, Landroid/graphics/Paint;->setShadowLayer(FFFI)V

    goto :goto_0

    .line 91
    :cond_1
    iget-object v0, p0, Lcom/android/camera/drawable/TextDrawable;->mPaint:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 92
    iget-object p0, p0, Lcom/android/camera/drawable/TextDrawable;->mPaint:Landroid/graphics/Paint;

    const/4 v0, 0x0

    invoke-virtual {p0, v1, v1, v1, v0}, Landroid/graphics/Paint;->setShadowLayer(FFFI)V

    :goto_0
    return-void
.end method


# virtual methods
.method public draw(Landroid/graphics/Canvas;)V
    .locals 8

    .line 109
    iget-object v0, p0, Lcom/android/camera/drawable/TextDrawable;->mText:Ljava/lang/CharSequence;

    if-eqz v0, :cond_0

    .line 110
    invoke-virtual {p0}, Landroid/graphics/drawable/StateListDrawable;->getBounds()Landroid/graphics/Rect;

    move-result-object v0

    .line 111
    iget-object v2, p0, Lcom/android/camera/drawable/TextDrawable;->mText:Ljava/lang/CharSequence;

    const/4 v3, 0x0

    invoke-interface {v2}, Ljava/lang/CharSequence;->length()I

    move-result v4

    .line 112
    invoke-virtual {v0}, Landroid/graphics/Rect;->centerX()I

    move-result v1

    int-to-float v5, v1

    invoke-virtual {v0}, Landroid/graphics/Rect;->centerY()I

    move-result v0

    int-to-float v6, v0

    iget-object v7, p0, Lcom/android/camera/drawable/TextDrawable;->mPaint:Landroid/graphics/Paint;

    move-object v1, p1

    .line 111
    invoke-virtual/range {v1 .. v7}, Landroid/graphics/Canvas;->drawText(Ljava/lang/CharSequence;IIFFLandroid/graphics/Paint;)V

    :cond_0
    return-void
.end method

.method public getIntrinsicHeight()I
    .locals 0

    .line 133
    iget p0, p0, Lcom/android/camera/drawable/TextDrawable;->mIntrinsicHeight:I

    return p0
.end method

.method public getIntrinsicWidth()I
    .locals 0

    .line 128
    iget p0, p0, Lcom/android/camera/drawable/TextDrawable;->mIntrinsicWidth:I

    return p0
.end method

.method public getOpacity()I
    .locals 0

    .line 123
    iget-object p0, p0, Lcom/android/camera/drawable/TextDrawable;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {p0}, Landroid/graphics/Paint;->getAlpha()I

    move-result p0

    return p0
.end method

.method public setAlpha(I)V
    .locals 0

    .line 138
    iget-object p0, p0, Lcom/android/camera/drawable/TextDrawable;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {p0, p1}, Landroid/graphics/Paint;->setAlpha(I)V

    return-void
.end method

.method public setColorFilter(Landroid/graphics/ColorFilter;)V
    .locals 0

    .line 143
    iget-object p0, p0, Lcom/android/camera/drawable/TextDrawable;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {p0, p1}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    return-void
.end method

.method public setDropShadow(Z)V
    .locals 0

    .line 117
    iput-boolean p1, p0, Lcom/android/camera/drawable/TextDrawable;->mUseDropShadow:Z

    .line 118
    invoke-direct {p0}, Lcom/android/camera/drawable/TextDrawable;->updatePaint()V

    return-void
.end method

.method public setText(Ljava/lang/CharSequence;)V
    .locals 4

    .line 97
    iput-object p1, p0, Lcom/android/camera/drawable/TextDrawable;->mText:Ljava/lang/CharSequence;

    const/4 v0, 0x0

    if-nez p1, :cond_0

    .line 99
    iput v0, p0, Lcom/android/camera/drawable/TextDrawable;->mIntrinsicWidth:I

    .line 100
    iput v0, p0, Lcom/android/camera/drawable/TextDrawable;->mIntrinsicHeight:I

    goto :goto_0

    .line 102
    :cond_0
    iget-object v1, p0, Lcom/android/camera/drawable/TextDrawable;->mPaint:Landroid/graphics/Paint;

    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result v2

    invoke-virtual {v1, p1, v0, v2}, Landroid/graphics/Paint;->measureText(Ljava/lang/CharSequence;II)F

    move-result p1

    float-to-double v0, p1

    const-wide/high16 v2, 0x3fe0000000000000L    # 0.5

    add-double/2addr v0, v2

    double-to-int p1, v0

    iput p1, p0, Lcom/android/camera/drawable/TextDrawable;->mIntrinsicWidth:I

    .line 103
    iget-object p1, p0, Lcom/android/camera/drawable/TextDrawable;->mPaint:Landroid/graphics/Paint;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->getFontMetricsInt(Landroid/graphics/Paint$FontMetricsInt;)I

    move-result p1

    iput p1, p0, Lcom/android/camera/drawable/TextDrawable;->mIntrinsicHeight:I

    :goto_0
    return-void
.end method
