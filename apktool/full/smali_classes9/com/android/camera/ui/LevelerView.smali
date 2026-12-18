.class public Lcom/android/camera/ui/LevelerView;
.super Landroid/view/View;
.source "LevelerView.java"


# static fields
.field public static final HORIZONTAL:I = 0x2

.field public static final LINE_STRAIGHT:I = 0x1

.field private static final TAG:Ljava/lang/String; = "CAM_LevelerView"

.field public static final VERTICAL:I = 0x1


# instance fields
.field private abortAngel:I

.field public centerX:I

.field public centerY:I

.field private circlePaint:Landroid/graphics/Paint;

.field public circleRadius:F

.field private lineAngle:I

.field private lineBalanceColor:I

.field private lineColor:I

.field private lineHeight:F

.field private lineLength:F

.field private lineSize:F

.field private lineStyle:I

.field private lineWidth:F

.field public mBottomMargin:I

.field private mContext:Landroid/content/Context;

.field public mTopMargin:I

.field private orientation:I

.field private paint:Landroid/graphics/Paint;

.field private specModeHeight:I

.field private specModeWidth:I

.field private specSizwHeight:I

.field private specSizwWidth:I


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1
    .param p2    # Landroid/util/AttributeSet;
        .annotation build Landroidx/annotation/Nullable;
        .end annotation
    .end param

    const/4 v0, 0x0

    .line 51
    invoke-direct {p0, p1, p2, v0}, Lcom/android/camera/ui/LevelerView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 3
    .param p2    # Landroid/util/AttributeSet;
        .annotation build Landroidx/annotation/Nullable;
        .end annotation
    .end param

    .line 55
    invoke-direct {p0, p1, p2, p3}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const/4 p3, 0x0

    .line 20
    iput p3, p0, Lcom/android/camera/ui/LevelerView;->lineSize:F

    .line 21
    iput p3, p0, Lcom/android/camera/ui/LevelerView;->lineWidth:F

    .line 22
    iput p3, p0, Lcom/android/camera/ui/LevelerView;->lineHeight:F

    .line 23
    iput p3, p0, Lcom/android/camera/ui/LevelerView;->lineLength:F

    const/4 v0, 0x0

    .line 24
    iput v0, p0, Lcom/android/camera/ui/LevelerView;->lineColor:I

    .line 25
    iput v0, p0, Lcom/android/camera/ui/LevelerView;->lineBalanceColor:I

    .line 26
    iput v0, p0, Lcom/android/camera/ui/LevelerView;->lineAngle:I

    .line 27
    iput v0, p0, Lcom/android/camera/ui/LevelerView;->lineStyle:I

    .line 28
    iput v0, p0, Lcom/android/camera/ui/LevelerView;->orientation:I

    .line 29
    iput v0, p0, Lcom/android/camera/ui/LevelerView;->specModeWidth:I

    .line 30
    iput v0, p0, Lcom/android/camera/ui/LevelerView;->specModeHeight:I

    .line 31
    iput v0, p0, Lcom/android/camera/ui/LevelerView;->specSizwWidth:I

    .line 32
    iput v0, p0, Lcom/android/camera/ui/LevelerView;->specSizwHeight:I

    const/4 v1, 0x2

    .line 34
    iput v1, p0, Lcom/android/camera/ui/LevelerView;->abortAngel:I

    .line 39
    iput v0, p0, Lcom/android/camera/ui/LevelerView;->centerX:I

    .line 40
    iput v0, p0, Lcom/android/camera/ui/LevelerView;->centerY:I

    .line 56
    iput-object p1, p0, Lcom/android/camera/ui/LevelerView;->mContext:Landroid/content/Context;

    .line 58
    sget-object v2, Lcom/motorola/odm/camera3/R$styleable;->LineView:[I

    invoke-virtual {p1, p2, v2}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object p1

    const/4 p2, 0x6

    .line 59
    invoke-virtual {p1, p2, p3}, Landroid/content/res/TypedArray;->getDimension(IF)F

    move-result p2

    iput p2, p0, Lcom/android/camera/ui/LevelerView;->lineSize:F

    const/4 p2, 0x4

    .line 60
    invoke-virtual {p1, p2, p3}, Landroid/content/res/TypedArray;->getDimension(IF)F

    move-result p2

    iput p2, p0, Lcom/android/camera/ui/LevelerView;->lineHeight:F

    const/16 p2, 0x8

    .line 61
    invoke-virtual {p1, p2, p3}, Landroid/content/res/TypedArray;->getDimension(IF)F

    move-result p2

    iput p2, p0, Lcom/android/camera/ui/LevelerView;->lineWidth:F

    const/4 p2, 0x5

    .line 62
    invoke-virtual {p1, p2, p3}, Landroid/content/res/TypedArray;->getDimension(IF)F

    move-result p2

    iput p2, p0, Lcom/android/camera/ui/LevelerView;->lineLength:F

    const/4 p2, 0x3

    .line 63
    invoke-virtual {p1, p2, v0}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result p2

    iput p2, p0, Lcom/android/camera/ui/LevelerView;->lineColor:I

    .line 64
    invoke-virtual {p1, v1, v0}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result p2

    iput p2, p0, Lcom/android/camera/ui/LevelerView;->lineBalanceColor:I

    const/4 p2, 0x1

    .line 65
    invoke-virtual {p1, p2, v0}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v1

    iput v1, p0, Lcom/android/camera/ui/LevelerView;->lineAngle:I

    const/4 v1, 0x7

    .line 66
    invoke-virtual {p1, v1, v0}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v1

    iput v1, p0, Lcom/android/camera/ui/LevelerView;->lineStyle:I

    const/16 v1, 0x9

    .line 67
    invoke-virtual {p1, v1, p2}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v1

    iput v1, p0, Lcom/android/camera/ui/LevelerView;->orientation:I

    .line 68
    invoke-virtual {p1, v0, p3}, Landroid/content/res/TypedArray;->getDimension(IF)F

    move-result p1

    iput p1, p0, Lcom/android/camera/ui/LevelerView;->circleRadius:F

    .line 69
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1}, Landroid/graphics/Paint;-><init>()V

    iput-object p1, p0, Lcom/android/camera/ui/LevelerView;->paint:Landroid/graphics/Paint;

    .line 70
    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 71
    iget-object p1, p0, Lcom/android/camera/ui/LevelerView;->paint:Landroid/graphics/Paint;

    iget p3, p0, Lcom/android/camera/ui/LevelerView;->lineSize:F

    const/high16 v0, 0x40000000    # 2.0f

    mul-float/2addr p3, v0

    invoke-virtual {p1, p3}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 73
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1}, Landroid/graphics/Paint;-><init>()V

    iput-object p1, p0, Lcom/android/camera/ui/LevelerView;->circlePaint:Landroid/graphics/Paint;

    .line 74
    sget-object p3, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, p3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 75
    iget-object p1, p0, Lcom/android/camera/ui/LevelerView;->circlePaint:Landroid/graphics/Paint;

    iget p3, p0, Lcom/android/camera/ui/LevelerView;->lineSize:F

    mul-float/2addr p3, v0

    invoke-virtual {p1, p3}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 76
    iget-object p0, p0, Lcom/android/camera/ui/LevelerView;->circlePaint:Landroid/graphics/Paint;

    invoke-virtual {p0, p2}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    return-void
.end method

.method private drawCircle(Landroid/graphics/Canvas;)V
    .locals 3

    .line 137
    iget v0, p0, Lcom/android/camera/ui/LevelerView;->centerX:I

    int-to-float v0, v0

    iget v1, p0, Lcom/android/camera/ui/LevelerView;->centerY:I

    int-to-float v1, v1

    iget v2, p0, Lcom/android/camera/ui/LevelerView;->circleRadius:F

    iget-object p0, p0, Lcom/android/camera/ui/LevelerView;->circlePaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1, v2, p0}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    return-void
.end method

.method private drawLine(Landroid/graphics/Canvas;)V
    .locals 10

    .line 141
    iget v1, p0, Lcom/android/camera/ui/LevelerView;->orientation:I

    const/4 v2, 0x1

    const/high16 v7, 0x40000000    # 2.0f

    if-ne v1, v2, :cond_1

    .line 143
    iget v1, p0, Lcom/android/camera/ui/LevelerView;->centerX:I

    int-to-float v2, v1

    iget v3, p0, Lcom/android/camera/ui/LevelerView;->mTopMargin:I

    int-to-float v3, v3

    int-to-float v4, v1

    iget v1, p0, Lcom/android/camera/ui/LevelerView;->centerY:I

    int-to-float v1, v1

    iget v5, p0, Lcom/android/camera/ui/LevelerView;->lineLength:F

    div-float/2addr v5, v7

    sub-float v5, v1, v5

    iget-object v6, p0, Lcom/android/camera/ui/LevelerView;->paint:Landroid/graphics/Paint;

    move-object v1, p1

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 144
    iget v1, p0, Lcom/android/camera/ui/LevelerView;->centerX:I

    int-to-float v2, v1

    iget v3, p0, Lcom/android/camera/ui/LevelerView;->centerY:I

    int-to-float v3, v3

    iget v4, p0, Lcom/android/camera/ui/LevelerView;->lineLength:F

    div-float/2addr v4, v7

    add-float/2addr v3, v4

    int-to-float v4, v1

    iget v1, p0, Lcom/android/camera/ui/LevelerView;->mTopMargin:I

    int-to-float v1, v1

    iget v5, p0, Lcom/android/camera/ui/LevelerView;->lineHeight:F

    add-float/2addr v5, v1

    iget-object v6, p0, Lcom/android/camera/ui/LevelerView;->paint:Landroid/graphics/Paint;

    move-object v1, p1

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 145
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    .line 146
    iget v1, p0, Lcom/android/camera/ui/LevelerView;->lineAngle:I

    invoke-static {v1}, Ljava/lang/Math;->abs(I)I

    move-result v1

    iget v2, p0, Lcom/android/camera/ui/LevelerView;->abortAngel:I

    if-le v1, v2, :cond_0

    .line 147
    iget v1, p0, Lcom/android/camera/ui/LevelerView;->lineAngle:I

    int-to-float v1, v1

    iget v2, p0, Lcom/android/camera/ui/LevelerView;->centerX:I

    int-to-float v2, v2

    iget v3, p0, Lcom/android/camera/ui/LevelerView;->centerY:I

    int-to-float v3, v3

    invoke-virtual {p1, v1, v2, v3}, Landroid/graphics/Canvas;->rotate(FFF)V

    .line 149
    :cond_0
    iget v1, p0, Lcom/android/camera/ui/LevelerView;->centerX:I

    int-to-float v2, v1

    iget v3, p0, Lcom/android/camera/ui/LevelerView;->circleRadius:F

    sub-float/2addr v2, v3

    iget v4, p0, Lcom/android/camera/ui/LevelerView;->centerY:I

    int-to-float v5, v4

    int-to-float v1, v1

    add-float v6, v1, v3

    int-to-float v8, v4

    iget-object v9, p0, Lcom/android/camera/ui/LevelerView;->paint:Landroid/graphics/Paint;

    move-object v1, p1

    move v3, v5

    move v4, v6

    move v5, v8

    move-object v6, v9

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 150
    iget v1, p0, Lcom/android/camera/ui/LevelerView;->centerX:I

    int-to-float v2, v1

    iget v3, p0, Lcom/android/camera/ui/LevelerView;->centerY:I

    int-to-float v4, v3

    iget v5, p0, Lcom/android/camera/ui/LevelerView;->lineLength:F

    div-float v6, v5, v7

    sub-float/2addr v4, v6

    int-to-float v6, v1

    int-to-float v1, v3

    div-float/2addr v5, v7

    add-float/2addr v5, v1

    iget-object v7, p0, Lcom/android/camera/ui/LevelerView;->paint:Landroid/graphics/Paint;

    move-object v0, p1

    move v1, v2

    move v2, v4

    move v3, v6

    move v4, v5

    move-object v5, v7

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    goto/16 :goto_0

    :cond_1
    const/4 v2, 0x0

    .line 153
    iget v1, p0, Lcom/android/camera/ui/LevelerView;->centerY:I

    int-to-float v3, v1

    iget v4, p0, Lcom/android/camera/ui/LevelerView;->lineWidth:F

    iget v5, p0, Lcom/android/camera/ui/LevelerView;->lineLength:F

    sub-float/2addr v4, v5

    div-float/2addr v4, v7

    int-to-float v5, v1

    iget-object v6, p0, Lcom/android/camera/ui/LevelerView;->paint:Landroid/graphics/Paint;

    move-object v1, p1

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 154
    iget v4, p0, Lcom/android/camera/ui/LevelerView;->lineWidth:F

    iget v1, p0, Lcom/android/camera/ui/LevelerView;->lineLength:F

    sub-float v2, v4, v1

    div-float/2addr v2, v7

    add-float/2addr v2, v1

    iget v1, p0, Lcom/android/camera/ui/LevelerView;->centerY:I

    int-to-float v3, v1

    int-to-float v5, v1

    iget-object v6, p0, Lcom/android/camera/ui/LevelerView;->paint:Landroid/graphics/Paint;

    move-object v1, p1

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 155
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    .line 156
    iget v1, p0, Lcom/android/camera/ui/LevelerView;->lineAngle:I

    invoke-static {v1}, Ljava/lang/Math;->abs(I)I

    move-result v1

    iget v2, p0, Lcom/android/camera/ui/LevelerView;->abortAngel:I

    if-le v1, v2, :cond_2

    .line 157
    iget v1, p0, Lcom/android/camera/ui/LevelerView;->lineAngle:I

    int-to-float v1, v1

    iget v2, p0, Lcom/android/camera/ui/LevelerView;->centerX:I

    int-to-float v2, v2

    iget v3, p0, Lcom/android/camera/ui/LevelerView;->centerY:I

    int-to-float v3, v3

    invoke-virtual {p1, v1, v2, v3}, Landroid/graphics/Canvas;->rotate(FFF)V

    .line 159
    :cond_2
    iget v1, p0, Lcom/android/camera/ui/LevelerView;->centerX:I

    int-to-float v2, v1

    iget v3, p0, Lcom/android/camera/ui/LevelerView;->centerY:I

    int-to-float v4, v3

    iget v5, p0, Lcom/android/camera/ui/LevelerView;->circleRadius:F

    sub-float/2addr v4, v5

    int-to-float v6, v1

    int-to-float v1, v3

    add-float/2addr v5, v1

    iget-object v8, p0, Lcom/android/camera/ui/LevelerView;->paint:Landroid/graphics/Paint;

    move-object v1, p1

    move v3, v4

    move v4, v6

    move-object v6, v8

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 160
    iget v1, p0, Lcom/android/camera/ui/LevelerView;->lineWidth:F

    iget v2, p0, Lcom/android/camera/ui/LevelerView;->lineLength:F

    sub-float v3, v1, v2

    div-float/2addr v3, v7

    iget v4, p0, Lcom/android/camera/ui/LevelerView;->centerY:I

    int-to-float v5, v4

    sub-float/2addr v1, v2

    div-float/2addr v1, v7

    add-float v6, v1, v2

    int-to-float v4, v4

    iget-object v7, p0, Lcom/android/camera/ui/LevelerView;->paint:Landroid/graphics/Paint;

    move-object v0, p1

    move v1, v3

    move v2, v5

    move v3, v6

    move-object v5, v7

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 162
    :goto_0
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 2

    .line 124
    invoke-super {p0, p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    .line 125
    iget v0, p0, Lcom/android/camera/ui/LevelerView;->lineAngle:I

    invoke-static {v0}, Ljava/lang/Math;->abs(I)I

    move-result v0

    iget v1, p0, Lcom/android/camera/ui/LevelerView;->abortAngel:I

    if-gt v0, v1, :cond_0

    .line 126
    iget-object v0, p0, Lcom/android/camera/ui/LevelerView;->paint:Landroid/graphics/Paint;

    iget v1, p0, Lcom/android/camera/ui/LevelerView;->lineBalanceColor:I

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 127
    iget-object v0, p0, Lcom/android/camera/ui/LevelerView;->circlePaint:Landroid/graphics/Paint;

    iget v1, p0, Lcom/android/camera/ui/LevelerView;->lineBalanceColor:I

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    goto :goto_0

    .line 129
    :cond_0
    iget-object v0, p0, Lcom/android/camera/ui/LevelerView;->paint:Landroid/graphics/Paint;

    iget v1, p0, Lcom/android/camera/ui/LevelerView;->lineColor:I

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 130
    iget-object v0, p0, Lcom/android/camera/ui/LevelerView;->circlePaint:Landroid/graphics/Paint;

    iget v1, p0, Lcom/android/camera/ui/LevelerView;->lineColor:I

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 132
    :goto_0
    invoke-direct {p0, p1}, Lcom/android/camera/ui/LevelerView;->drawCircle(Landroid/graphics/Canvas;)V

    .line 133
    invoke-direct {p0, p1}, Lcom/android/camera/ui/LevelerView;->drawLine(Landroid/graphics/Canvas;)V

    return-void
.end method

.method protected onMeasure(II)V
    .locals 4

    .line 106
    invoke-super {p0, p1, p2}, Landroid/view/View;->onMeasure(II)V

    .line 107
    invoke-virtual {p0, p1, p2}, Landroid/view/View;->setMeasuredDimension(II)V

    .line 108
    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getMode(I)I

    move-result v0

    iput v0, p0, Lcom/android/camera/ui/LevelerView;->specModeWidth:I

    .line 109
    invoke-static {p2}, Landroid/view/View$MeasureSpec;->getMode(I)I

    move-result v0

    iput v0, p0, Lcom/android/camera/ui/LevelerView;->specModeHeight:I

    .line 110
    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result v0

    iput v0, p0, Lcom/android/camera/ui/LevelerView;->specSizwWidth:I

    .line 111
    invoke-static {p2}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result v0

    iput v0, p0, Lcom/android/camera/ui/LevelerView;->specSizwHeight:I

    .line 112
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onMeasure: orientation = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/camera/ui/LevelerView;->orientation:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "CAM_LevelerView"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 113
    iget v0, p0, Lcom/android/camera/ui/LevelerView;->specSizwWidth:I

    int-to-float v1, v0

    iput v1, p0, Lcom/android/camera/ui/LevelerView;->lineWidth:F

    .line 114
    iget v1, p0, Lcom/android/camera/ui/LevelerView;->specSizwHeight:I

    iget v2, p0, Lcom/android/camera/ui/LevelerView;->mTopMargin:I

    sub-int/2addr v1, v2

    iget v3, p0, Lcom/android/camera/ui/LevelerView;->mBottomMargin:I

    sub-int/2addr v1, v3

    int-to-float v1, v1

    iput v1, p0, Lcom/android/camera/ui/LevelerView;->lineHeight:F

    .line 115
    div-int/lit8 v3, v0, 0x3

    int-to-float v3, v3

    iput v3, p0, Lcom/android/camera/ui/LevelerView;->lineLength:F

    .line 117
    div-int/lit8 v0, v0, 0x2

    iput v0, p0, Lcom/android/camera/ui/LevelerView;->centerX:I

    float-to-int v0, v1

    .line 118
    div-int/lit8 v0, v0, 0x2

    add-int/2addr v2, v0

    iput v2, p0, Lcom/android/camera/ui/LevelerView;->centerY:I

    .line 119
    invoke-virtual {p0, p1, p2}, Landroid/view/View;->setMeasuredDimension(II)V

    return-void
.end method

.method public setLineAngle(I)V
    .locals 0

    .line 81
    iput p1, p0, Lcom/android/camera/ui/LevelerView;->lineAngle:I

    .line 82
    invoke-virtual {p0}, Landroid/view/View;->postInvalidate()V

    return-void
.end method

.method public setOrientation(I)V
    .locals 1

    const/16 v0, 0x10e

    if-eq p1, v0, :cond_1

    const/16 v0, 0x5a

    if-ne p1, v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p1, 0x2

    .line 89
    iput p1, p0, Lcom/android/camera/ui/LevelerView;->orientation:I

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p1, 0x1

    .line 87
    iput p1, p0, Lcom/android/camera/ui/LevelerView;->orientation:I

    .line 91
    :goto_1
    invoke-virtual {p0}, Landroid/view/View;->postInvalidate()V

    return-void
.end method

.method public setRegionOfPreview(II)V
    .locals 2

    .line 95
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "setRegionOfPreview: topmargin = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", bottommargin = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "CAM_LevelerView"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 96
    iput p1, p0, Lcom/android/camera/ui/LevelerView;->mTopMargin:I

    .line 97
    iput p2, p0, Lcom/android/camera/ui/LevelerView;->mBottomMargin:I

    .line 98
    iget v0, p0, Lcom/android/camera/ui/LevelerView;->specModeHeight:I

    if-eqz v0, :cond_0

    .line 99
    iget v0, p0, Lcom/android/camera/ui/LevelerView;->specSizwHeight:I

    sub-int/2addr v0, p1

    sub-int/2addr v0, p2

    int-to-float p2, v0

    iput p2, p0, Lcom/android/camera/ui/LevelerView;->lineHeight:F

    float-to-int p2, p2

    .line 100
    div-int/lit8 p2, p2, 0x2

    add-int/2addr p1, p2

    iput p1, p0, Lcom/android/camera/ui/LevelerView;->centerY:I

    :cond_0
    return-void
.end method
