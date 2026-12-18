.class public Lcom/android/camera/drawable/HmctTextDrawable;
.super Lcom/android/camera/drawable/TextDrawable;
.source "HmctTextDrawable.java"


# instance fields
.field private mContext:Landroid/content/Context;

.field private mPressed:Z

.field private mTextColor:I

.field private mTextPressedColor:I

.field private scale:F


# direct methods
.method public constructor <init>(Landroid/content/res/Resources;)V
    .locals 1

    const-string v0, ""

    .line 43
    invoke-direct {p0, p1, v0}, Lcom/android/camera/drawable/TextDrawable;-><init>(Landroid/content/res/Resources;Ljava/lang/CharSequence;)V

    const/high16 v0, 0x40400000    # 3.0f

    .line 37
    iput v0, p0, Lcom/android/camera/drawable/HmctTextDrawable;->scale:F

    .line 44
    invoke-virtual {p1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    iput v0, p0, Lcom/android/camera/drawable/HmctTextDrawable;->scale:F

    const v0, 0x7f070485

    .line 45
    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p1

    int-to-float p1, p1

    .line 46
    iget-object p0, p0, Lcom/android/camera/drawable/TextDrawable;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {p0, p1}, Landroid/graphics/Paint;->setTextSize(F)V

    return-void
.end method

.method public constructor <init>(Landroid/content/res/Resources;Ljava/lang/CharSequence;)V
    .locals 0

    .line 50
    invoke-direct {p0, p1, p2}, Lcom/android/camera/drawable/TextDrawable;-><init>(Landroid/content/res/Resources;Ljava/lang/CharSequence;)V

    const/high16 p2, 0x40400000    # 3.0f

    .line 37
    iput p2, p0, Lcom/android/camera/drawable/HmctTextDrawable;->scale:F

    const p2, 0x7f070484

    .line 51
    invoke-virtual {p1, p2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p2

    iput p2, p0, Lcom/android/camera/drawable/TextDrawable;->mIntrinsicHeight:I

    .line 52
    invoke-virtual {p1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p2

    iget p2, p2, Landroid/util/DisplayMetrics;->density:F

    iput p2, p0, Lcom/android/camera/drawable/HmctTextDrawable;->scale:F

    const p2, 0x7f070485

    .line 53
    invoke-virtual {p1, p2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p1

    int-to-float p1, p1

    .line 54
    iget-object p0, p0, Lcom/android/camera/drawable/TextDrawable;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {p0, p1}, Landroid/graphics/Paint;->setTextSize(F)V

    return-void
.end method

.method public constructor <init>(Landroid/content/res/Resources;Ljava/lang/CharSequence;IILandroid/content/Context;)V
    .locals 0

    .line 76
    invoke-direct {p0, p1, p2, p3, p5}, Lcom/android/camera/drawable/TextDrawable;-><init>(Landroid/content/res/Resources;Ljava/lang/CharSequence;ILandroid/content/Context;)V

    const/high16 p2, 0x40400000    # 3.0f

    .line 37
    iput p2, p0, Lcom/android/camera/drawable/HmctTextDrawable;->scale:F

    .line 77
    iput-object p5, p0, Lcom/android/camera/drawable/HmctTextDrawable;->mContext:Landroid/content/Context;

    const p2, 0x7f070484

    .line 78
    invoke-virtual {p1, p2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p2

    iput p2, p0, Lcom/android/camera/drawable/TextDrawable;->mIntrinsicHeight:I

    .line 79
    invoke-virtual {p1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p2

    iget p2, p2, Landroid/util/DisplayMetrics;->density:F

    iput p2, p0, Lcom/android/camera/drawable/HmctTextDrawable;->scale:F

    const p2, 0x7f070485

    .line 80
    invoke-virtual {p1, p2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p1

    int-to-float p1, p1

    .line 81
    iget-object p2, p0, Lcom/android/camera/drawable/TextDrawable;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {p2, p1}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 82
    iput p4, p0, Lcom/android/camera/drawable/HmctTextDrawable;->mTextPressedColor:I

    .line 83
    iput p3, p0, Lcom/android/camera/drawable/HmctTextDrawable;->mTextColor:I

    return-void
.end method

.method public constructor <init>(Landroid/content/res/Resources;Ljava/lang/CharSequence;ILandroid/content/Context;)V
    .locals 0

    .line 67
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/android/camera/drawable/TextDrawable;-><init>(Landroid/content/res/Resources;Ljava/lang/CharSequence;ILandroid/content/Context;)V

    const/high16 p2, 0x40400000    # 3.0f

    .line 37
    iput p2, p0, Lcom/android/camera/drawable/HmctTextDrawable;->scale:F

    .line 68
    iput-object p4, p0, Lcom/android/camera/drawable/HmctTextDrawable;->mContext:Landroid/content/Context;

    const p2, 0x7f070484

    .line 69
    invoke-virtual {p1, p2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p2

    iput p2, p0, Lcom/android/camera/drawable/TextDrawable;->mIntrinsicHeight:I

    .line 70
    invoke-virtual {p1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p2

    iget p2, p2, Landroid/util/DisplayMetrics;->density:F

    iput p2, p0, Lcom/android/camera/drawable/HmctTextDrawable;->scale:F

    const p2, 0x7f070485

    .line 71
    invoke-virtual {p1, p2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p1

    int-to-float p1, p1

    .line 72
    iget-object p0, p0, Lcom/android/camera/drawable/TextDrawable;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {p0, p1}, Landroid/graphics/Paint;->setTextSize(F)V

    return-void
.end method

.method public constructor <init>(Landroid/content/res/Resources;Ljava/lang/CharSequence;Landroid/content/Context;)V
    .locals 0

    .line 58
    invoke-direct {p0, p1, p2, p3}, Lcom/android/camera/drawable/TextDrawable;-><init>(Landroid/content/res/Resources;Ljava/lang/CharSequence;Landroid/content/Context;)V

    const/high16 p2, 0x40400000    # 3.0f

    .line 37
    iput p2, p0, Lcom/android/camera/drawable/HmctTextDrawable;->scale:F

    .line 59
    iput-object p3, p0, Lcom/android/camera/drawable/HmctTextDrawable;->mContext:Landroid/content/Context;

    const p2, 0x7f070484

    .line 60
    invoke-virtual {p1, p2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p2

    iput p2, p0, Lcom/android/camera/drawable/TextDrawable;->mIntrinsicHeight:I

    .line 61
    invoke-virtual {p1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p2

    iget p2, p2, Landroid/util/DisplayMetrics;->density:F

    iput p2, p0, Lcom/android/camera/drawable/HmctTextDrawable;->scale:F

    const p2, 0x7f070485

    .line 62
    invoke-virtual {p1, p2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p1

    int-to-float p1, p1

    .line 63
    iget-object p0, p0, Lcom/android/camera/drawable/TextDrawable;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {p0, p1}, Landroid/graphics/Paint;->setTextSize(F)V

    return-void
.end method

.method private isPressed([I)Z
    .locals 4

    const/4 p0, 0x0

    if-eqz p1, :cond_0

    .line 139
    array-length v0, p1

    goto :goto_0

    :cond_0
    move v0, p0

    :goto_0
    move v1, p0

    :goto_1
    if-ge v1, v0, :cond_2

    .line 140
    aget v2, p1, v1

    const v3, 0x10100a7

    if-ne v2, v3, :cond_1

    const/4 p0, 0x1

    goto :goto_2

    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    :cond_2
    :goto_2
    return p0
.end method


# virtual methods
.method public draw(Landroid/graphics/Canvas;)V
    .locals 12

    .line 104
    iget-object v0, p0, Lcom/android/camera/drawable/TextDrawable;->mText:Ljava/lang/CharSequence;

    if-eqz v0, :cond_3

    .line 105
    invoke-virtual {p0}, Landroid/graphics/drawable/StateListDrawable;->getBounds()Landroid/graphics/Rect;

    move-result-object v0

    .line 106
    iget v1, p0, Lcom/android/camera/drawable/TextDrawable;->mIntrinsicWidth:I

    iget-object v2, p0, Lcom/android/camera/drawable/HmctTextDrawable;->mContext:Landroid/content/Context;

    check-cast v2, Lcom/android/camera/CameraActivity;

    invoke-virtual {v2}, Lcom/android/camera/CameraActivity;->getScreenWidth()I

    move-result v2

    div-int/lit8 v2, v2, 0x3

    if-ge v1, v2, :cond_0

    .line 107
    iget-object v4, p0, Lcom/android/camera/drawable/TextDrawable;->mText:Ljava/lang/CharSequence;

    const/4 v5, 0x0

    invoke-interface {v4}, Ljava/lang/CharSequence;->length()I

    move-result v6

    .line 108
    invoke-virtual {v0}, Landroid/graphics/Rect;->centerX()I

    move-result v1

    int-to-float v7, v1

    iget v0, v0, Landroid/graphics/Rect;->bottom:I

    int-to-float v8, v0

    iget-object v9, p0, Lcom/android/camera/drawable/TextDrawable;->mPaint:Landroid/graphics/Paint;

    move-object v3, p1

    .line 107
    invoke-virtual/range {v3 .. v9}, Landroid/graphics/Canvas;->drawText(Ljava/lang/CharSequence;IIFFLandroid/graphics/Paint;)V

    goto/16 :goto_2

    .line 110
    :cond_0
    iget-object v1, p0, Lcom/android/camera/drawable/TextDrawable;->mText:Ljava/lang/CharSequence;

    invoke-interface {v1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, " "

    .line 111
    invoke-virtual {v1, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v3

    .line 113
    array-length v3, v3

    const/4 v4, 0x4

    if-ne v3, v4, :cond_1

    .line 114
    invoke-virtual {v1, v2}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v3

    add-int/lit8 v3, v3, 0x1

    .line 115
    invoke-virtual {v1, v2, v3}, Ljava/lang/String;->indexOf(Ljava/lang/String;I)I

    move-result v1

    goto :goto_0

    .line 117
    :cond_1
    invoke-virtual {v1, v2}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v1

    :goto_0
    const/4 v2, -0x1

    const/4 v3, 0x0

    if-eq v1, v2, :cond_2

    .line 122
    iget-object v2, p0, Lcom/android/camera/drawable/TextDrawable;->mText:Ljava/lang/CharSequence;

    invoke-interface {v2, v3, v1}, Ljava/lang/CharSequence;->subSequence(II)Ljava/lang/CharSequence;

    move-result-object v2

    .line 123
    iget-object v3, p0, Lcom/android/camera/drawable/TextDrawable;->mText:Ljava/lang/CharSequence;

    invoke-interface {v3}, Ljava/lang/CharSequence;->length()I

    move-result v4

    invoke-interface {v3, v1, v4}, Ljava/lang/CharSequence;->subSequence(II)Ljava/lang/CharSequence;

    move-result-object v1

    goto :goto_1

    .line 125
    :cond_2
    iget-object v1, p0, Lcom/android/camera/drawable/TextDrawable;->mText:Ljava/lang/CharSequence;

    invoke-interface {v1}, Ljava/lang/CharSequence;->length()I

    move-result v2

    div-int/lit8 v2, v2, 0x2

    invoke-interface {v1, v3, v2}, Ljava/lang/CharSequence;->subSequence(II)Ljava/lang/CharSequence;

    move-result-object v1

    .line 126
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, "-"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 127
    iget-object v1, p0, Lcom/android/camera/drawable/TextDrawable;->mText:Ljava/lang/CharSequence;

    invoke-interface {v1}, Ljava/lang/CharSequence;->length()I

    move-result v3

    div-int/lit8 v3, v3, 0x2

    iget-object v4, p0, Lcom/android/camera/drawable/TextDrawable;->mText:Ljava/lang/CharSequence;

    invoke-interface {v4}, Ljava/lang/CharSequence;->length()I

    move-result v4

    invoke-interface {v1, v3, v4}, Ljava/lang/CharSequence;->subSequence(II)Ljava/lang/CharSequence;

    move-result-object v1

    :goto_1
    move-object v4, v1

    move-object v6, v2

    const/4 v7, 0x0

    .line 129
    invoke-interface {v6}, Ljava/lang/CharSequence;->length()I

    move-result v8

    .line 130
    invoke-virtual {v0}, Landroid/graphics/Rect;->centerX()I

    move-result v1

    int-to-float v9, v1

    iget v1, v0, Landroid/graphics/Rect;->bottom:I

    const/high16 v2, 0x40c00000    # 6.0f

    iget v3, p0, Lcom/android/camera/drawable/HmctTextDrawable;->scale:F

    mul-float/2addr v3, v2

    float-to-int v2, v3

    sub-int/2addr v1, v2

    int-to-float v10, v1

    iget-object v11, p0, Lcom/android/camera/drawable/TextDrawable;->mPaint:Landroid/graphics/Paint;

    move-object v5, p1

    .line 129
    invoke-virtual/range {v5 .. v11}, Landroid/graphics/Canvas;->drawText(Ljava/lang/CharSequence;IIFFLandroid/graphics/Paint;)V

    const/4 v5, 0x0

    .line 131
    invoke-interface {v4}, Ljava/lang/CharSequence;->length()I

    move-result v6

    .line 132
    invoke-virtual {v0}, Landroid/graphics/Rect;->centerX()I

    move-result v1

    int-to-float v7, v1

    iget v0, v0, Landroid/graphics/Rect;->bottom:I

    const/high16 v1, 0x41100000    # 9.0f

    iget v2, p0, Lcom/android/camera/drawable/HmctTextDrawable;->scale:F

    mul-float/2addr v2, v1

    float-to-int v1, v2

    add-int/2addr v0, v1

    int-to-float v8, v0

    iget-object v9, p0, Lcom/android/camera/drawable/TextDrawable;->mPaint:Landroid/graphics/Paint;

    move-object v3, p1

    .line 131
    invoke-virtual/range {v3 .. v9}, Landroid/graphics/Canvas;->drawText(Ljava/lang/CharSequence;IIFFLandroid/graphics/Paint;)V

    :cond_3
    :goto_2
    return-void
.end method

.method protected onStateChange([I)Z
    .locals 1

    .line 89
    invoke-direct {p0, p1}, Lcom/android/camera/drawable/HmctTextDrawable;->isPressed([I)Z

    move-result p1

    .line 90
    iget-boolean v0, p0, Lcom/android/camera/drawable/HmctTextDrawable;->mPressed:Z

    if-eq v0, p1, :cond_1

    .line 91
    iput-boolean p1, p0, Lcom/android/camera/drawable/HmctTextDrawable;->mPressed:Z

    if-eqz p1, :cond_0

    .line 93
    iget-object p1, p0, Lcom/android/camera/drawable/TextDrawable;->mPaint:Landroid/graphics/Paint;

    iget p0, p0, Lcom/android/camera/drawable/HmctTextDrawable;->mTextPressedColor:I

    invoke-virtual {p1, p0}, Landroid/graphics/Paint;->setColor(I)V

    goto :goto_0

    .line 95
    :cond_0
    iget-object p1, p0, Lcom/android/camera/drawable/TextDrawable;->mPaint:Landroid/graphics/Paint;

    iget p0, p0, Lcom/android/camera/drawable/HmctTextDrawable;->mTextColor:I

    invoke-virtual {p1, p0}, Landroid/graphics/Paint;->setColor(I)V

    :cond_1
    :goto_0
    const/4 p0, 0x1

    return p0
.end method
