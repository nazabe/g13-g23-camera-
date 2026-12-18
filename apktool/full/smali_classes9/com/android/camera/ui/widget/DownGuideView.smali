.class public Lcom/android/camera/ui/widget/DownGuideView;
.super Landroid/view/View;
.source "DownGuideView.java"


# static fields
.field public static final LOG_TAG:Ljava/lang/String; = "DownGuideView"

.field public static final RING_CENTER_X:I = 0x3c

.field public static final RING_CENTER_Y:I = 0x258

.field static RING_RADIUS:I


# instance fields
.field private RING_BOTTOM_Y:I

.field private RING_TOP_Y:I

.field private baseX:F

.field private baseY:F

.field private fillAfter:Z

.field private height:I

.field private mBackgroundBitmap:Landroid/graphics/Bitmap;

.field mBgPaint:Landroid/graphics/Paint;

.field private mBgTopY:I

.field private mContext:Landroid/content/Context;

.field mFristLinePaint:Landroid/graphics/Paint;

.field mLinePaint:Landroid/graphics/Paint;

.field private final mLock:Ljava/lang/Object;

.field mPaint:Landroid/graphics/Paint;

.field private mRingBitmap:Landroid/graphics/Bitmap;

.field mWhitePaint:Landroid/graphics/Paint;

.field private paint:Landroid/graphics/Paint;

.field private sHasDrawLine:Z

.field private width:I


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    const/4 v0, 0x0

    .line 57
    invoke-direct {p0, p1, v0}, Lcom/android/camera/ui/widget/DownGuideView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    const/4 v0, 0x0

    .line 67
    invoke-direct {p0, p1, p2, v0}, Lcom/android/camera/ui/widget/DownGuideView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    .line 78
    invoke-direct {p0, p1, p2, p3}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 26
    new-instance p2, Landroid/graphics/Paint;

    const/4 p3, 0x1

    invoke-direct {p2, p3}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p2, p0, Lcom/android/camera/ui/widget/DownGuideView;->paint:Landroid/graphics/Paint;

    .line 28
    new-instance p2, Ljava/lang/Object;

    invoke-direct {p2}, Ljava/lang/Object;-><init>()V

    iput-object p2, p0, Lcom/android/camera/ui/widget/DownGuideView;->mLock:Ljava/lang/Object;

    .line 90
    new-instance p2, Landroid/graphics/Paint;

    invoke-direct {p2, p3}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p2, p0, Lcom/android/camera/ui/widget/DownGuideView;->mPaint:Landroid/graphics/Paint;

    .line 91
    new-instance p2, Landroid/graphics/Paint;

    invoke-direct {p2, p3}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p2, p0, Lcom/android/camera/ui/widget/DownGuideView;->mBgPaint:Landroid/graphics/Paint;

    .line 92
    new-instance p2, Landroid/graphics/Paint;

    invoke-direct {p2, p3}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p2, p0, Lcom/android/camera/ui/widget/DownGuideView;->mWhitePaint:Landroid/graphics/Paint;

    .line 93
    new-instance p2, Landroid/graphics/Paint;

    invoke-direct {p2, p3}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p2, p0, Lcom/android/camera/ui/widget/DownGuideView;->mLinePaint:Landroid/graphics/Paint;

    .line 94
    new-instance p2, Landroid/graphics/Paint;

    invoke-direct {p2, p3}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p2, p0, Lcom/android/camera/ui/widget/DownGuideView;->mFristLinePaint:Landroid/graphics/Paint;

    const/high16 p2, 0x42700000    # 60.0f

    .line 106
    iput p2, p0, Lcom/android/camera/ui/widget/DownGuideView;->baseX:F

    const p2, 0x443b8000    # 750.0f

    .line 107
    iput p2, p0, Lcom/android/camera/ui/widget/DownGuideView;->baseY:F

    .line 79
    iget-object p2, p0, Lcom/android/camera/ui/widget/DownGuideView;->paint:Landroid/graphics/Paint;

    sget-object p3, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {p2, p3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 81
    iput-object p1, p0, Lcom/android/camera/ui/widget/DownGuideView;->mContext:Landroid/content/Context;

    const p2, 0x7f08050f

    .line 82
    invoke-direct {p0, p1, p2}, Lcom/android/camera/ui/widget/DownGuideView;->getBitmap(Landroid/content/Context;I)Landroid/graphics/Bitmap;

    move-result-object p2

    iput-object p2, p0, Lcom/android/camera/ui/widget/DownGuideView;->mRingBitmap:Landroid/graphics/Bitmap;

    const p2, 0x7f080078

    .line 83
    invoke-direct {p0, p1, p2}, Lcom/android/camera/ui/widget/DownGuideView;->getBitmap(Landroid/content/Context;I)Landroid/graphics/Bitmap;

    move-result-object p1

    iput-object p1, p0, Lcom/android/camera/ui/widget/DownGuideView;->mBackgroundBitmap:Landroid/graphics/Bitmap;

    .line 85
    iget-object p1, p0, Lcom/android/camera/ui/widget/DownGuideView;->mRingBitmap:Landroid/graphics/Bitmap;

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result p1

    div-int/lit8 p1, p1, 0x2

    sput p1, Lcom/android/camera/ui/widget/DownGuideView;->RING_RADIUS:I

    add-int/lit16 p2, p1, 0x258

    .line 86
    iput p2, p0, Lcom/android/camera/ui/widget/DownGuideView;->RING_BOTTOM_Y:I

    rsub-int p1, p1, 0x258

    .line 87
    iput p1, p0, Lcom/android/camera/ui/widget/DownGuideView;->RING_TOP_Y:I

    return-void
.end method

.method public static dip2px(Landroid/content/Context;F)I
    .locals 0

    .line 212
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    iget p0, p0, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr p1, p0

    const/high16 p0, 0x3f000000    # 0.5f

    add-float/2addr p1, p0

    float-to-int p0, p1

    return p0
.end method

.method private getBitmap(Landroid/content/Context;I)Landroid/graphics/Bitmap;
    .locals 3

    .line 201
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0, p2}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object p0

    .line 202
    new-instance p1, Landroid/graphics/Canvas;

    invoke-direct {p1}, Landroid/graphics/Canvas;-><init>()V

    .line 203
    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I

    move-result p2

    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I

    move-result v0

    sget-object v1, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {p2, v0, v1}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object p2

    .line 204
    invoke-virtual {p1, p2}, Landroid/graphics/Canvas;->setBitmap(Landroid/graphics/Bitmap;)V

    .line 205
    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I

    move-result v0

    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I

    move-result v1

    const/4 v2, 0x0

    invoke-virtual {p0, v2, v2, v0, v1}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    .line 206
    invoke-virtual {p0, p1}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    return-object p2
.end method


# virtual methods
.method public getBgWidth()I
    .locals 0

    .line 129
    iget-object p0, p0, Lcom/android/camera/ui/widget/DownGuideView;->mRingBitmap:Landroid/graphics/Bitmap;

    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result p0

    return p0
.end method

.method public moveDown(F)V
    .locals 1

    .line 116
    iget v0, p0, Lcom/android/camera/ui/widget/DownGuideView;->baseY:F

    sub-float/2addr v0, p1

    iput v0, p0, Lcom/android/camera/ui/widget/DownGuideView;->baseY:F

    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 18

    move-object/from16 v0, p0

    move-object/from16 v7, p1

    .line 134
    invoke-super/range {p0 .. p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    .line 136
    iget-object v1, v0, Lcom/android/camera/ui/widget/DownGuideView;->mBgPaint:Landroid/graphics/Paint;

    const/16 v2, 0x1e

    const/4 v8, 0x0

    invoke-virtual {v1, v2, v8, v8, v8}, Landroid/graphics/Paint;->setARGB(IIII)V

    .line 137
    iget-object v1, v0, Lcom/android/camera/ui/widget/DownGuideView;->mPaint:Landroid/graphics/Paint;

    const/16 v2, 0xff

    invoke-virtual {v1, v2, v8, v8, v2}, Landroid/graphics/Paint;->setARGB(IIII)V

    .line 138
    iget-object v1, v0, Lcom/android/camera/ui/widget/DownGuideView;->mWhitePaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v2, v2, v2}, Landroid/graphics/Paint;->setARGB(IIII)V

    .line 140
    iget-object v1, v0, Lcom/android/camera/ui/widget/DownGuideView;->mFristLinePaint:Landroid/graphics/Paint;

    const/16 v3, 0xbc

    const/16 v4, 0xd4

    const/16 v5, 0x64

    invoke-virtual {v1, v5, v8, v3, v4}, Landroid/graphics/Paint;->setARGB(IIII)V

    .line 141
    iget-object v1, v0, Lcom/android/camera/ui/widget/DownGuideView;->mLinePaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v2, v2, v2}, Landroid/graphics/Paint;->setARGB(IIII)V

    .line 142
    iget-object v1, v0, Lcom/android/camera/ui/widget/DownGuideView;->mLinePaint:Landroid/graphics/Paint;

    const/high16 v2, 0x40a00000    # 5.0f

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 143
    iget-object v1, v0, Lcom/android/camera/ui/widget/DownGuideView;->mFristLinePaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 146
    iget-object v9, v0, Lcom/android/camera/ui/widget/DownGuideView;->mLock:Ljava/lang/Object;

    monitor-enter v9

    .line 147
    :try_start_0
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->save()I

    .line 148
    iput-boolean v8, v0, Lcom/android/camera/ui/widget/DownGuideView;->sHasDrawLine:Z

    .line 149
    iget-object v1, v0, Lcom/android/camera/ui/widget/DownGuideView;->mRingBitmap:Landroid/graphics/Bitmap;

    if-eqz v1, :cond_0

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v1

    if-nez v1, :cond_0

    .line 150
    iget-object v1, v0, Lcom/android/camera/ui/widget/DownGuideView;->mRingBitmap:Landroid/graphics/Bitmap;

    sget v2, Lcom/android/camera/ui/widget/DownGuideView;->RING_RADIUS:I

    rsub-int/lit8 v3, v2, 0x3c

    int-to-float v3, v3

    rsub-int v2, v2, 0x258

    int-to-float v2, v2

    iget-object v4, v0, Lcom/android/camera/ui/widget/DownGuideView;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {v7, v1, v3, v2, v4}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    :cond_0
    const/4 v10, 0x1

    move v11, v8

    move v12, v10

    :goto_0
    const/4 v1, 0x7

    const/high16 v13, 0x40800000    # 4.0f

    if-ge v11, v1, :cond_a

    const/high16 v14, 0x41000000    # 8.0f

    const/high16 v15, 0x41a00000    # 20.0f

    const/high16 v6, 0x41200000    # 10.0f

    if-nez v11, :cond_4

    .line 154
    iget v1, v0, Lcom/android/camera/ui/widget/DownGuideView;->baseY:F

    sub-float v2, v1, v15

    iget v3, v0, Lcom/android/camera/ui/widget/DownGuideView;->RING_BOTTOM_Y:I

    int-to-float v4, v3

    cmpl-float v2, v2, v4

    if-lez v2, :cond_4

    const/high16 v2, 0x42700000    # 60.0f

    if-eqz v12, :cond_1

    int-to-float v3, v3

    goto :goto_1

    :cond_1
    move v3, v1

    .line 155
    :goto_1
    iget v4, v0, Lcom/android/camera/ui/widget/DownGuideView;->baseX:F

    sub-float v5, v1, v15

    if-eqz v12, :cond_2

    .line 156
    iget-object v1, v0, Lcom/android/camera/ui/widget/DownGuideView;->mFristLinePaint:Landroid/graphics/Paint;

    goto :goto_2

    :cond_2
    iget-object v1, v0, Lcom/android/camera/ui/widget/DownGuideView;->mLinePaint:Landroid/graphics/Paint;

    :goto_2
    move-object/from16 v16, v1

    move-object/from16 v1, p1

    move v8, v6

    move-object/from16 v6, v16

    .line 155
    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    if-nez v12, :cond_3

    .line 158
    iget v1, v0, Lcom/android/camera/ui/widget/DownGuideView;->baseX:F

    iget v2, v0, Lcom/android/camera/ui/widget/DownGuideView;->baseY:F

    iget-object v3, v0, Lcom/android/camera/ui/widget/DownGuideView;->mWhitePaint:Landroid/graphics/Paint;

    invoke-virtual {v7, v1, v2, v8, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 159
    iget v1, v0, Lcom/android/camera/ui/widget/DownGuideView;->baseX:F

    iget v2, v0, Lcom/android/camera/ui/widget/DownGuideView;->baseY:F

    iget-object v3, v0, Lcom/android/camera/ui/widget/DownGuideView;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {v7, v1, v2, v13, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    goto :goto_3

    .line 161
    :cond_3
    iget v1, v0, Lcom/android/camera/ui/widget/DownGuideView;->baseX:F

    iget v2, v0, Lcom/android/camera/ui/widget/DownGuideView;->baseY:F

    iget-object v3, v0, Lcom/android/camera/ui/widget/DownGuideView;->mWhitePaint:Landroid/graphics/Paint;

    invoke-virtual {v7, v1, v2, v15, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 162
    iget v1, v0, Lcom/android/camera/ui/widget/DownGuideView;->baseX:F

    iget v2, v0, Lcom/android/camera/ui/widget/DownGuideView;->baseY:F

    iget-object v3, v0, Lcom/android/camera/ui/widget/DownGuideView;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {v7, v1, v2, v14, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 165
    :goto_3
    iput-boolean v10, v0, Lcom/android/camera/ui/widget/DownGuideView;->sHasDrawLine:Z

    move v1, v10

    :goto_4
    const/4 v12, 0x0

    goto/16 :goto_9

    :cond_4
    move v8, v6

    .line 167
    iget v1, v0, Lcom/android/camera/ui/widget/DownGuideView;->baseY:F

    mul-int/lit16 v2, v11, 0x96

    int-to-float v6, v2

    add-float v2, v1, v6

    iget v3, v0, Lcom/android/camera/ui/widget/DownGuideView;->RING_BOTTOM_Y:I

    int-to-float v4, v3

    cmpl-float v2, v2, v4

    if-lez v2, :cond_9

    if-eqz v12, :cond_5

    const/high16 v2, 0x42700000    # 60.0f

    goto :goto_5

    .line 168
    :cond_5
    iget v2, v0, Lcom/android/camera/ui/widget/DownGuideView;->baseX:F

    :goto_5
    add-int/lit8 v4, v11, -0x1

    mul-int/lit16 v4, v4, 0x96

    int-to-float v4, v4

    add-float v5, v1, v4

    int-to-float v10, v3

    cmpg-float v5, v5, v10

    if-gez v5, :cond_6

    int-to-float v3, v3

    goto :goto_6

    :cond_6
    add-float v3, v1, v8

    add-float/2addr v3, v4

    :goto_6
    iget v4, v0, Lcom/android/camera/ui/widget/DownGuideView;->baseX:F

    sub-float/2addr v1, v8

    add-float v5, v1, v6

    if-eqz v12, :cond_7

    .line 169
    iget-object v1, v0, Lcom/android/camera/ui/widget/DownGuideView;->mFristLinePaint:Landroid/graphics/Paint;

    goto :goto_7

    :cond_7
    iget-object v1, v0, Lcom/android/camera/ui/widget/DownGuideView;->mLinePaint:Landroid/graphics/Paint;

    :goto_7
    move-object v10, v1

    move-object/from16 v1, p1

    move/from16 v17, v6

    move-object v6, v10

    .line 168
    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    if-nez v12, :cond_8

    .line 171
    iget v1, v0, Lcom/android/camera/ui/widget/DownGuideView;->baseX:F

    iget v2, v0, Lcom/android/camera/ui/widget/DownGuideView;->baseY:F

    add-float v2, v2, v17

    iget-object v3, v0, Lcom/android/camera/ui/widget/DownGuideView;->mWhitePaint:Landroid/graphics/Paint;

    invoke-virtual {v7, v1, v2, v8, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 172
    iget v1, v0, Lcom/android/camera/ui/widget/DownGuideView;->baseX:F

    iget v2, v0, Lcom/android/camera/ui/widget/DownGuideView;->baseY:F

    add-float v2, v2, v17

    iget-object v3, v0, Lcom/android/camera/ui/widget/DownGuideView;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {v7, v1, v2, v13, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    goto :goto_8

    .line 174
    :cond_8
    iget v1, v0, Lcom/android/camera/ui/widget/DownGuideView;->baseX:F

    iget v2, v0, Lcom/android/camera/ui/widget/DownGuideView;->baseY:F

    add-float v2, v2, v17

    iget-object v3, v0, Lcom/android/camera/ui/widget/DownGuideView;->mWhitePaint:Landroid/graphics/Paint;

    invoke-virtual {v7, v1, v2, v15, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 175
    iget v1, v0, Lcom/android/camera/ui/widget/DownGuideView;->baseX:F

    iget v2, v0, Lcom/android/camera/ui/widget/DownGuideView;->baseY:F

    add-float v2, v2, v17

    iget-object v3, v0, Lcom/android/camera/ui/widget/DownGuideView;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {v7, v1, v2, v14, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    :goto_8
    const/4 v1, 0x1

    .line 178
    iput-boolean v1, v0, Lcom/android/camera/ui/widget/DownGuideView;->sHasDrawLine:Z

    .line 179
    iget v2, v0, Lcom/android/camera/ui/widget/DownGuideView;->baseY:F

    add-float/2addr v2, v8

    add-float v2, v2, v17

    const/high16 v3, 0x3f000000    # 0.5f

    add-float/2addr v2, v3

    float-to-int v2, v2

    iput v2, v0, Lcom/android/camera/ui/widget/DownGuideView;->mBgTopY:I

    const-string v2, "jjjj"

    .line 180
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "i->"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, ", mBgTopY->"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v4, v0, Lcom/android/camera/ui/widget/DownGuideView;->mBgTopY:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_4

    :cond_9
    move v1, v10

    :goto_9
    add-int/lit8 v11, v11, 0x1

    move v10, v1

    const/4 v8, 0x0

    goto/16 :goto_0

    .line 184
    :cond_a
    new-instance v1, Landroid/graphics/RectF;

    invoke-direct {v1}, Landroid/graphics/RectF;-><init>()V

    .line 185
    sget v2, Lcom/android/camera/ui/widget/DownGuideView;->RING_RADIUS:I

    rsub-int v3, v2, 0x258

    int-to-float v3, v3

    const/high16 v4, 0x40c00000    # 6.0f

    sub-float/2addr v3, v4

    iput v3, v1, Landroid/graphics/RectF;->top:F

    .line 186
    iget-boolean v3, v0, Lcom/android/camera/ui/widget/DownGuideView;->sHasDrawLine:Z

    if-eqz v3, :cond_b

    .line 187
    iget v2, v0, Lcom/android/camera/ui/widget/DownGuideView;->mBgTopY:I

    int-to-float v2, v2

    add-float/2addr v2, v13

    const v3, 0x44938000    # 1180.0f

    invoke-static {v2, v3}, Ljava/lang/Math;->min(FF)F

    move-result v2

    iput v2, v1, Landroid/graphics/RectF;->bottom:F

    goto :goto_a

    :cond_b
    add-int/lit16 v2, v2, 0x258

    int-to-float v2, v2

    add-float/2addr v2, v4

    .line 189
    iput v2, v1, Landroid/graphics/RectF;->bottom:F

    .line 191
    :goto_a
    sget v2, Lcom/android/camera/ui/widget/DownGuideView;->RING_RADIUS:I

    rsub-int/lit8 v3, v2, 0x3c

    int-to-float v3, v3

    sub-float/2addr v3, v4

    iput v3, v1, Landroid/graphics/RectF;->left:F

    add-int/lit8 v3, v2, 0x3c

    int-to-float v3, v3

    add-float/2addr v3, v4

    .line 192
    iput v3, v1, Landroid/graphics/RectF;->right:F

    int-to-float v3, v2

    int-to-float v2, v2

    .line 194
    iget-object v0, v0, Lcom/android/camera/ui/widget/DownGuideView;->mBgPaint:Landroid/graphics/Paint;

    invoke-virtual {v7, v1, v3, v2, v0}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 196
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->restore()V

    .line 197
    monitor-exit v9

    return-void

    :catchall_0
    move-exception v0

    monitor-exit v9
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0
.end method

.method public reset()V
    .locals 1

    const/high16 v0, 0x42700000    # 60.0f

    .line 120
    iput v0, p0, Lcom/android/camera/ui/widget/DownGuideView;->baseX:F

    const v0, 0x443b8000    # 750.0f

    .line 121
    iput v0, p0, Lcom/android/camera/ui/widget/DownGuideView;->baseY:F

    return-void
.end method

.method public setBaseX(F)V
    .locals 1

    .line 125
    iget-object v0, p0, Lcom/android/camera/ui/widget/DownGuideView;->mRingBitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    div-int/lit8 v0, v0, 0x2

    rsub-int/lit8 v0, v0, 0x3c

    int-to-float v0, v0

    add-float/2addr p1, v0

    iput p1, p0, Lcom/android/camera/ui/widget/DownGuideView;->baseX:F

    return-void
.end method
