.class public Lcom/android/camera/WatermarkGenerator;
.super Ljava/lang/Object;
.source "WatermarkGenerator.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/camera/WatermarkGenerator$LazyLoader;,
        Lcom/android/camera/WatermarkGenerator$Info;,
        Lcom/android/camera/WatermarkGenerator$WatermarkItem;
    }
.end annotation


# static fields
.field public static final AREA_RATIO:F

.field public static final DATE_FORMAT_12:Ljava/lang/String; = "MMMdyyyyhm"

.field public static final DATE_FORMAT_24:Ljava/lang/String; = "MMMdyyyyHm"

.field public static final DATE_FORMAT_24_SHORT:Ljava/lang/String; = "MMdyyyyHm"

.field public static final DAY_FORMAT_DOUBLE:Ljava/lang/String; = "dd"

.field public static final DAY_FORMAT_SINGLE:Ljava/lang/String; = "d"

.field public static final DRAW_WATERMARK_BKG_COLOR:Z = false

.field private static final DUMP_WATERMARK_TO_FILE:Z = false

.field public static final MONTH_FORMAT_DOUBLE:Ljava/lang/String; = "MM"

.field public static final MONTH_FORMAT_SINGLE:Ljava/lang/String; = "M"

.field public static final MONTH_FORMAT_TRIPLE:Ljava/lang/String; = "MMM"

.field public static final SCALE_LINE:F

.field public static final SCALE_LOGO:F

.field public static final SCALE_SHOT_BY:F

.field public static final SCALE_SHOT_BY_BASELINE:F

.field public static final SCALE_SHOT_ON:F

.field public static final SCALE_SHOT_ON_BASELINE:F

.field public static final SCALE_SHOT_ON_SECOND_BASELINE:F

.field private static final SCALE_SIGN:F = 0.2f

.field private static final SCALE_TS:F = 0.5f

.field public static final SCALE_TS_TEXT:F

.field public static final SCALE_TS_X:F

.field public static final SCALE_TS_Y:F

.field private static final TAG:Ljava/lang/String; = "WatermarkGenerator"

.field private static final WATERMARK:Ljava/lang/String; = "Watermark"

.field private static final WM_LAYOUT_DIR_LTR:Ljava/lang/String; = "ltr"

.field private static final WM_LAYOUT_DIR_RTL:Ljava/lang/String; = "rtl"


# instance fields
.field private mAreaHeight:I

.field private mAreaWidth:I

.field private mByTxtSize:I

.field private mIsRtl:Z

.field private mIsSignPresent:Z

.field private mIsSignatureOn:Z

.field private mIsTimestampOn:Z

.field private mLeftPreviewTemplate:Landroid/graphics/Bitmap;

.field private mLeftSignTemplate:Landroid/graphics/Bitmap;

.field private final mLineColor:I

.field private mLineHeight:I

.field private mLineTop:I

.field private mLineWidth:I

.field private mLogoBitmap:Landroid/graphics/Bitmap;

.field private mLogoHeight:I

.field private mLogoMarginH:I

.field private mLogoMarginV:I

.field private mLogoWidth:I

.field private mPreviewHeight:I

.field private mPreviewWidth:I

.field private final mResource:Landroid/content/res/Resources;

.field private mRightPreviewTemplate:Landroid/graphics/Bitmap;

.field private final mShotOnText:Ljava/lang/String;

.field private mShotOnTxtSize:I

.field private mSignText:Ljava/lang/String;

.field private mSignXOffset:I

.field private mTimestampTemplate:Landroid/graphics/Bitmap;

.field private mTsTxtSize:I

.field private mTsTxtXStart:I

.field private mTsTxtYStart:I

.field private mTsXMargin:I

.field private mTsYMargin:I


# direct methods
.method static constructor <clinit>()V
    .locals 6

    .line 93
    sget-object v0, Lcom/android/camera/Util;->mGlobalContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f0704c9

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v0

    sget-object v1, Lcom/android/camera/Util;->mGlobalContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f0704c8

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v1

    div-float/2addr v0, v1

    sput v0, Lcom/android/camera/WatermarkGenerator;->AREA_RATIO:F

    .line 97
    sget-object v0, Lcom/android/camera/Util;->mGlobalContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    .line 98
    invoke-virtual {v0, v2}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v1

    .line 99
    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v3

    const/4 v4, 0x2

    const/high16 v5, 0x3f800000    # 1.0f

    invoke-static {v4, v5, v3}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    const/4 v3, 0x1

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v4

    invoke-static {v3, v5, v4}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    const v3, 0x7f0704d0

    .line 100
    invoke-virtual {v0, v3}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v3

    div-float/2addr v3, v1

    sput v3, Lcom/android/camera/WatermarkGenerator;->SCALE_LOGO:F

    const v3, 0x7f0704cd

    .line 101
    invoke-virtual {v0, v3}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v3

    div-float/2addr v3, v1

    sput v3, Lcom/android/camera/WatermarkGenerator;->SCALE_LINE:F

    const v3, 0x7f0704d6

    .line 102
    invoke-virtual {v0, v3}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v3

    div-float/2addr v3, v1

    sput v3, Lcom/android/camera/WatermarkGenerator;->SCALE_SHOT_ON:F

    const v3, 0x7f0704d7

    .line 103
    invoke-virtual {v0, v3}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v4

    div-float/2addr v4, v1

    sput v4, Lcom/android/camera/WatermarkGenerator;->SCALE_SHOT_ON_BASELINE:F

    const v4, 0x7f0704d8

    .line 104
    invoke-virtual {v0, v4}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v4

    div-float/2addr v4, v1

    sput v4, Lcom/android/camera/WatermarkGenerator;->SCALE_SHOT_ON_SECOND_BASELINE:F

    const v4, 0x7f0704ca

    .line 105
    invoke-virtual {v0, v4}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v4

    div-float/2addr v4, v1

    sput v4, Lcom/android/camera/WatermarkGenerator;->SCALE_SHOT_BY:F

    .line 106
    invoke-virtual {v0, v3}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v3

    const v4, 0x7f0704cb

    invoke-virtual {v0, v4}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v4

    add-float/2addr v3, v4

    div-float/2addr v3, v1

    sput v3, Lcom/android/camera/WatermarkGenerator;->SCALE_SHOT_BY_BASELINE:F

    const v3, 0x7f0704da

    .line 107
    invoke-virtual {v0, v3}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v3

    invoke-virtual {v0, v2}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v4

    div-float/2addr v3, v4

    sput v3, Lcom/android/camera/WatermarkGenerator;->SCALE_TS_X:F

    const v3, 0x7f0704db

    .line 108
    invoke-virtual {v0, v3}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v3

    invoke-virtual {v0, v2}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v2

    div-float/2addr v3, v2

    sput v3, Lcom/android/camera/WatermarkGenerator;->SCALE_TS_Y:F

    const v2, 0x7f0704dc

    .line 109
    invoke-virtual {v0, v2}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v0

    div-float/2addr v0, v1

    sput v0, Lcom/android/camera/WatermarkGenerator;->SCALE_TS_TEXT:F

    return-void
.end method

.method private constructor <init>()V
    .locals 3

    .line 120
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 121
    sget-object v0, Lcom/android/camera/Util;->mGlobalContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    .line 122
    iput-object v0, p0, Lcom/android/camera/WatermarkGenerator;->mResource:Landroid/content/res/Resources;

    const v1, 0x7f0602fd

    const/4 v2, 0x0

    .line 123
    invoke-virtual {v0, v1, v2}, Landroid/content/res/Resources;->getColor(ILandroid/content/res/Resources$Theme;)I

    move-result v1

    iput v1, p0, Lcom/android/camera/WatermarkGenerator;->mLineColor:I

    const v1, 0x7f1209b1

    .line 124
    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v0

    sget-object v1, Landroid/os/Build;->MODEL:Ljava/lang/String;

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    invoke-static {v0, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/android/camera/WatermarkGenerator;->mShotOnText:Ljava/lang/String;

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/camera/WatermarkGenerator$1;)V
    .locals 0

    .line 32
    invoke-direct {p0}, Lcom/android/camera/WatermarkGenerator;-><init>()V

    return-void
.end method

.method public static convertToPortraitSize(Landroid/util/Size;)Landroid/util/Size;
    .locals 1

    .line 585
    invoke-static {p0}, Lcom/android/camera/WatermarkGenerator;->isPortraitSize(Landroid/util/Size;)Z

    move-result v0

    if-nez v0, :cond_0

    invoke-static {p0}, Lcom/android/camera/WatermarkGenerator;->transposeSize(Landroid/util/Size;)Landroid/util/Size;

    move-result-object p0

    :cond_0
    return-object p0
.end method

.method private createLeftPreviewBitmap()Landroid/graphics/Bitmap;
    .locals 5

    .line 130
    iget-object v0, p0, Lcom/android/camera/WatermarkGenerator;->mLeftPreviewTemplate:Landroid/graphics/Bitmap;

    invoke-static {v0}, Lcom/android/camera/WatermarkGenerator;->isBitmapValid(Landroid/graphics/Bitmap;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 131
    sget-object p0, Lcom/android/camera/WatermarkGenerator;->TAG:Ljava/lang/String;

    const-string v0, "The left template is null or has been recycled!"

    invoke-static {p0, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-object v1

    .line 134
    :cond_0
    iget-object v0, p0, Lcom/android/camera/WatermarkGenerator;->mLeftPreviewTemplate:Landroid/graphics/Bitmap;

    .line 135
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getConfig()Landroid/graphics/Bitmap$Config;

    move-result-object v2

    const/4 v3, 0x1

    invoke-virtual {v0, v2, v3}, Landroid/graphics/Bitmap;->copy(Landroid/graphics/Bitmap$Config;Z)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 136
    invoke-static {v0}, Lcom/android/camera/WatermarkGenerator;->isBitmapValid(Landroid/graphics/Bitmap;)Z

    move-result v2

    if-nez v2, :cond_1

    .line 137
    sget-object p0, Lcom/android/camera/WatermarkGenerator;->TAG:Ljava/lang/String;

    const-string v0, "Can\'t create a copy of left template!"

    invoke-static {p0, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-object v1

    .line 140
    :cond_1
    iget-boolean v1, p0, Lcom/android/camera/WatermarkGenerator;->mIsTimestampOn:Z

    if-eqz v1, :cond_2

    invoke-direct {p0}, Lcom/android/camera/WatermarkGenerator;->createTsBmp()Landroid/graphics/Bitmap;

    move-result-object v1

    if-eqz v1, :cond_2

    .line 141
    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v2

    int-to-float v2, v2

    const/high16 v3, 0x3f000000    # 0.5f

    mul-float/2addr v2, v3

    float-to-int v2, v2

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v4

    int-to-float v4, v4

    mul-float/2addr v4, v3

    float-to-int v3, v4

    invoke-static {v1, v2, v3}, Lcom/android/camera/WatermarkGenerator;->scaleBitmap(Landroid/graphics/Bitmap;II)Landroid/graphics/Bitmap;

    move-result-object v1

    .line 142
    invoke-direct {p0, v0, v1}, Lcom/android/camera/WatermarkGenerator;->drawTsToPreview(Landroid/graphics/Bitmap;Landroid/graphics/Bitmap;)V

    .line 143
    invoke-static {v1}, Lcom/android/camera/WatermarkGenerator;->releaseBitmap(Landroid/graphics/Bitmap;)V

    .line 145
    :cond_2
    iget-boolean v1, p0, Lcom/android/camera/WatermarkGenerator;->mIsSignatureOn:Z

    if-eqz v1, :cond_3

    invoke-direct {p0}, Lcom/android/camera/WatermarkGenerator;->createSignLeft()Landroid/graphics/Bitmap;

    move-result-object v1

    if-eqz v1, :cond_3

    .line 146
    iget v2, p0, Lcom/android/camera/WatermarkGenerator;->mPreviewHeight:I

    int-to-float v2, v2

    const v3, 0x3e4ccccd    # 0.2f

    mul-float/2addr v2, v3

    float-to-int v2, v2

    .line 147
    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v3

    mul-int/2addr v3, v2

    int-to-float v3, v3

    const/high16 v4, 0x3f800000    # 1.0f

    mul-float/2addr v3, v4

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v4

    int-to-float v4, v4

    div-float/2addr v3, v4

    float-to-int v3, v3

    invoke-static {v1, v3, v2}, Lcom/android/camera/WatermarkGenerator;->scaleBitmap(Landroid/graphics/Bitmap;II)Landroid/graphics/Bitmap;

    move-result-object v1

    .line 148
    invoke-direct {p0, v0, v1}, Lcom/android/camera/WatermarkGenerator;->drawSignToPreview(Landroid/graphics/Bitmap;Landroid/graphics/Bitmap;)V

    .line 149
    invoke-static {v1}, Lcom/android/camera/WatermarkGenerator;->releaseBitmap(Landroid/graphics/Bitmap;)V

    :cond_3
    return-object v0
.end method

.method private createLeftSignTemplate()V
    .locals 1

    .line 155
    iget-object v0, p0, Lcom/android/camera/WatermarkGenerator;->mLeftSignTemplate:Landroid/graphics/Bitmap;

    invoke-static {v0}, Lcom/android/camera/WatermarkGenerator;->isBitmapValid(Landroid/graphics/Bitmap;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 156
    sget-object p0, Lcom/android/camera/WatermarkGenerator;->TAG:Ljava/lang/String;

    const-string v0, "The left sign template is null or has been recycled!"

    invoke-static {p0, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    .line 158
    :cond_0
    iget-object v0, p0, Lcom/android/camera/WatermarkGenerator;->mLeftSignTemplate:Landroid/graphics/Bitmap;

    invoke-direct {p0, v0}, Lcom/android/camera/WatermarkGenerator;->preDraw(Landroid/graphics/Bitmap;)V

    :goto_0
    return-void
.end method

.method private createRightPreviewBitmap()Landroid/graphics/Bitmap;
    .locals 4

    .line 163
    iget-object v0, p0, Lcom/android/camera/WatermarkGenerator;->mRightPreviewTemplate:Landroid/graphics/Bitmap;

    invoke-static {v0}, Lcom/android/camera/WatermarkGenerator;->isBitmapValid(Landroid/graphics/Bitmap;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 164
    sget-object p0, Lcom/android/camera/WatermarkGenerator;->TAG:Ljava/lang/String;

    const-string v0, "The right template is null or has been recycled!"

    invoke-static {p0, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-object v1

    .line 167
    :cond_0
    iget-object v0, p0, Lcom/android/camera/WatermarkGenerator;->mRightPreviewTemplate:Landroid/graphics/Bitmap;

    .line 168
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getConfig()Landroid/graphics/Bitmap$Config;

    move-result-object v2

    const/4 v3, 0x1

    invoke-virtual {v0, v2, v3}, Landroid/graphics/Bitmap;->copy(Landroid/graphics/Bitmap$Config;Z)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 169
    invoke-static {v0}, Lcom/android/camera/WatermarkGenerator;->isBitmapValid(Landroid/graphics/Bitmap;)Z

    move-result v2

    if-nez v2, :cond_1

    .line 170
    sget-object p0, Lcom/android/camera/WatermarkGenerator;->TAG:Ljava/lang/String;

    const-string v0, "Can\'t create a copy of right template!"

    invoke-static {p0, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-object v1

    .line 173
    :cond_1
    iget-boolean v1, p0, Lcom/android/camera/WatermarkGenerator;->mIsSignatureOn:Z

    if-eqz v1, :cond_2

    .line 174
    invoke-direct {p0}, Lcom/android/camera/WatermarkGenerator;->createSignatureRight()Landroid/graphics/Bitmap;

    move-result-object v1

    invoke-direct {p0, v1, v0}, Lcom/android/camera/WatermarkGenerator;->scaleSignBmpRight(Landroid/graphics/Bitmap;Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;

    move-result-object v1

    .line 175
    invoke-direct {p0, v0, v1}, Lcom/android/camera/WatermarkGenerator;->drawSignToPreview(Landroid/graphics/Bitmap;Landroid/graphics/Bitmap;)V

    .line 176
    invoke-static {v1}, Lcom/android/camera/WatermarkGenerator;->releaseBitmap(Landroid/graphics/Bitmap;)V

    :cond_2
    return-object v0
.end method

.method private createSignLeft()Landroid/graphics/Bitmap;
    .locals 3

    .line 182
    iget-object v0, p0, Lcom/android/camera/WatermarkGenerator;->mLeftSignTemplate:Landroid/graphics/Bitmap;

    invoke-static {v0}, Lcom/android/camera/WatermarkGenerator;->isBitmapValid(Landroid/graphics/Bitmap;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 183
    sget-object p0, Lcom/android/camera/WatermarkGenerator;->TAG:Ljava/lang/String;

    const-string v0, "The left sign template is null or has been recycled!"

    invoke-static {p0, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    return-object p0

    .line 186
    :cond_0
    new-instance v0, Landroid/text/TextPaint;

    invoke-direct {v0}, Landroid/text/TextPaint;-><init>()V

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/text/TextPaint;->setAntiAlias(Z)V

    .line 187
    iget-object v0, p0, Lcom/android/camera/WatermarkGenerator;->mLeftSignTemplate:Landroid/graphics/Bitmap;

    .line 188
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getConfig()Landroid/graphics/Bitmap$Config;

    move-result-object v2

    invoke-virtual {v0, v2, v1}, Landroid/graphics/Bitmap;->copy(Landroid/graphics/Bitmap$Config;Z)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 189
    invoke-direct {p0, v0, v1}, Lcom/android/camera/WatermarkGenerator;->drawSignature(Landroid/graphics/Bitmap;Z)V

    return-object v0
.end method

.method private createSignatureRight()Landroid/graphics/Bitmap;
    .locals 3

    .line 194
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    const/4 v1, 0x1

    .line 195
    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 196
    iget v1, p0, Lcom/android/camera/WatermarkGenerator;->mLineWidth:I

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 198
    iget v1, p0, Lcom/android/camera/WatermarkGenerator;->mShotOnTxtSize:I

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 199
    iget-object v1, p0, Lcom/android/camera/WatermarkGenerator;->mShotOnText:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v1

    .line 200
    iget-boolean v2, p0, Lcom/android/camera/WatermarkGenerator;->mIsSignPresent:Z

    if-eqz v2, :cond_0

    .line 201
    iget v2, p0, Lcom/android/camera/WatermarkGenerator;->mByTxtSize:I

    int-to-float v2, v2

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 202
    iget-object v2, p0, Lcom/android/camera/WatermarkGenerator;->mSignText:Ljava/lang/String;

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 204
    :goto_0
    iget v2, p0, Lcom/android/camera/WatermarkGenerator;->mSignXOffset:I

    invoke-static {v1, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    float-to-int v0, v0

    add-int/2addr v2, v0

    iget v0, p0, Lcom/android/camera/WatermarkGenerator;->mLogoMarginH:I

    add-int/2addr v2, v0

    invoke-static {v2}, Lcom/android/camera/Util;->roundToFour(I)I

    move-result v0

    iget v1, p0, Lcom/android/camera/WatermarkGenerator;->mAreaHeight:I

    sget-object v2, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v0, v1, v2}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 205
    invoke-direct {p0, v0}, Lcom/android/camera/WatermarkGenerator;->preDraw(Landroid/graphics/Bitmap;)V

    const/4 v1, 0x0

    .line 206
    invoke-direct {p0, v0, v1}, Lcom/android/camera/WatermarkGenerator;->drawSignature(Landroid/graphics/Bitmap;Z)V

    return-object v0
.end method

.method private createTsBmp()Landroid/graphics/Bitmap;
    .locals 5

    .line 211
    iget-object v0, p0, Lcom/android/camera/WatermarkGenerator;->mTimestampTemplate:Landroid/graphics/Bitmap;

    invoke-static {v0}, Lcom/android/camera/WatermarkGenerator;->isBitmapValid(Landroid/graphics/Bitmap;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 212
    sget-object p0, Lcom/android/camera/WatermarkGenerator;->TAG:Ljava/lang/String;

    const-string v0, "The timestamp template is null or has been recycled!"

    invoke-static {p0, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    return-object p0

    :cond_0
    const-wide/16 v0, 0x0

    .line 215
    invoke-static {v0, v1}, Lcom/android/camera/WatermarkGenerator;->getTimestampString(J)Ljava/lang/String;

    move-result-object v0

    .line 216
    new-instance v1, Landroid/graphics/Paint;

    invoke-direct {v1}, Landroid/graphics/Paint;-><init>()V

    const/4 v2, 0x1

    .line 217
    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 218
    iget v3, p0, Lcom/android/camera/WatermarkGenerator;->mTsTxtSize:I

    int-to-float v3, v3

    invoke-virtual {v1, v3}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 219
    iget v3, p0, Lcom/android/camera/WatermarkGenerator;->mLineColor:I

    invoke-virtual {v1, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 220
    iget-object v3, p0, Lcom/android/camera/WatermarkGenerator;->mTimestampTemplate:Landroid/graphics/Bitmap;

    .line 221
    invoke-virtual {v3}, Landroid/graphics/Bitmap;->getConfig()Landroid/graphics/Bitmap$Config;

    move-result-object v4

    invoke-virtual {v3, v4, v2}, Landroid/graphics/Bitmap;->copy(Landroid/graphics/Bitmap$Config;Z)Landroid/graphics/Bitmap;

    move-result-object v2

    .line 222
    new-instance v3, Landroid/graphics/Canvas;

    invoke-direct {v3, v2}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    iget v4, p0, Lcom/android/camera/WatermarkGenerator;->mTsTxtXStart:I

    int-to-float v4, v4

    iget p0, p0, Lcom/android/camera/WatermarkGenerator;->mTsTxtYStart:I

    int-to-float p0, p0

    invoke-virtual {v3, v0, v4, p0, v1}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    return-object v2
.end method

.method private createTsBmpTemplate()Landroid/graphics/Bitmap;
    .locals 5

    const-wide/16 v0, 0x0

    .line 227
    invoke-static {v0, v1}, Lcom/android/camera/WatermarkGenerator;->getTimestampString(J)Ljava/lang/String;

    move-result-object v0

    .line 228
    new-instance v1, Landroid/graphics/Paint;

    invoke-direct {v1}, Landroid/graphics/Paint;-><init>()V

    const/4 v2, 0x1

    .line 229
    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 230
    iget v2, p0, Lcom/android/camera/WatermarkGenerator;->mTsTxtSize:I

    int-to-float v2, v2

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 231
    iget v2, p0, Lcom/android/camera/WatermarkGenerator;->mLineColor:I

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 232
    new-instance v2, Landroid/graphics/Rect;

    invoke-direct {v2}, Landroid/graphics/Rect;-><init>()V

    .line 233
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v3

    const/4 v4, 0x0

    invoke-virtual {v1, v0, v4, v3, v2}, Landroid/graphics/Paint;->getTextBounds(Ljava/lang/String;IILandroid/graphics/Rect;)V

    .line 234
    iget v0, v2, Landroid/graphics/Rect;->bottom:I

    iget v1, v2, Landroid/graphics/Rect;->top:I

    sub-int/2addr v0, v1

    .line 235
    iget v1, p0, Lcom/android/camera/WatermarkGenerator;->mTsXMargin:I

    mul-int/lit8 v1, v1, 0x2

    iget v3, v2, Landroid/graphics/Rect;->right:I

    iget v2, v2, Landroid/graphics/Rect;->left:I

    sub-int/2addr v3, v2

    add-int/2addr v1, v3

    iget v2, p0, Lcom/android/camera/WatermarkGenerator;->mTsYMargin:I

    add-int/2addr v2, v0

    sget-object v3, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v1, v2, v3}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v1

    .line 236
    iget v2, p0, Lcom/android/camera/WatermarkGenerator;->mTsXMargin:I

    iput v2, p0, Lcom/android/camera/WatermarkGenerator;->mTsTxtXStart:I

    .line 237
    iput v0, p0, Lcom/android/camera/WatermarkGenerator;->mTsTxtYStart:I

    return-object v1
.end method

.method public static createWatermarkBitmap(ZZLjava/lang/String;JLandroid/util/Size;)Landroid/graphics/Bitmap;
    .locals 14

    move-object/from16 v0, p2

    move-object/from16 v1, p5

    .line 489
    invoke-static {v1, v0}, Lcom/android/camera/WatermarkGenerator;->createWatermarkItem(Landroid/util/Size;Ljava/lang/String;)Lcom/android/camera/WatermarkGenerator$WatermarkItem;

    move-result-object v2

    .line 493
    sget-object v3, Lcom/android/camera/Util;->mGlobalContext:Landroid/content/Context;

    invoke-static {}, Lcom/android/camera/WatermarkGenerator;->getLogoId()I

    move-result v4

    invoke-virtual {v3, v4}, Landroid/content/Context;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v3

    .line 494
    sget-object v4, Lcom/android/camera/Util;->mGlobalContext:Landroid/content/Context;

    invoke-virtual {v4}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    .line 495
    invoke-virtual/range {p5 .. p5}, Landroid/util/Size;->getWidth()I

    move-result v1

    iget v5, v2, Lcom/android/camera/WatermarkGenerator$WatermarkItem;->mWatermarkHeight:I

    sget-object v6, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v1, v5, v6}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v1

    if-nez v1, :cond_0

    .line 497
    sget-object v0, Lcom/android/camera/WatermarkGenerator;->TAG:Ljava/lang/String;

    const-string v2, "create signature bitmap error!"

    invoke-static {v0, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_3

    .line 499
    :cond_0
    new-instance v5, Landroid/graphics/Canvas;

    invoke-direct {v5, v1}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 500
    sget-object v6, Landroid/graphics/PorterDuff$Mode;->CLEAR:Landroid/graphics/PorterDuff$Mode;

    const/4 v7, 0x0

    invoke-virtual {v5, v7, v6}, Landroid/graphics/Canvas;->drawColor(ILandroid/graphics/PorterDuff$Mode;)V

    const v6, 0x7f0602fd

    const/4 v8, 0x0

    .line 501
    invoke-virtual {v4, v6, v8}, Landroid/content/res/Resources;->getColor(ILandroid/content/res/Resources$Theme;)I

    move-result v6

    .line 502
    new-instance v8, Landroid/graphics/Paint;

    invoke-direct {v8}, Landroid/graphics/Paint;-><init>()V

    .line 503
    new-instance v9, Landroid/graphics/PorterDuffXfermode;

    sget-object v10, Landroid/graphics/PorterDuff$Mode;->SRC:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {v9, v10}, Landroid/graphics/PorterDuffXfermode;-><init>(Landroid/graphics/PorterDuff$Mode;)V

    invoke-virtual {v8, v9}, Landroid/graphics/Paint;->setXfermode(Landroid/graphics/Xfermode;)Landroid/graphics/Xfermode;

    .line 504
    invoke-virtual {v8, v7}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    const/4 v7, 0x1

    .line 505
    invoke-virtual {v8, v7}, Landroid/graphics/Paint;->setDither(Z)V

    .line 506
    invoke-virtual {v8, v7}, Landroid/graphics/Paint;->setSubpixelText(Z)V

    .line 507
    invoke-virtual {v8, v6}, Landroid/graphics/Paint;->setColor(I)V

    const/4 v6, 0x0

    .line 508
    invoke-virtual {v8, v6}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 509
    sget-object v6, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {v8, v6}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 510
    sget-object v6, Landroid/graphics/Paint$Join;->ROUND:Landroid/graphics/Paint$Join;

    invoke-virtual {v8, v6}, Landroid/graphics/Paint;->setStrokeJoin(Landroid/graphics/Paint$Join;)V

    .line 511
    iget v6, v2, Lcom/android/camera/WatermarkGenerator$WatermarkItem;->mTextSizeBy:I

    int-to-float v6, v6

    invoke-virtual {v8, v6}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 513
    iget v6, v2, Lcom/android/camera/WatermarkGenerator$WatermarkItem;->mLogoMargin:I

    if-eqz p0, :cond_7

    .line 516
    iget v7, v2, Lcom/android/camera/WatermarkGenerator$WatermarkItem;->mLogoWidth:I

    iget v9, v2, Lcom/android/camera/WatermarkGenerator$WatermarkItem;->mLogoHeight:I

    invoke-static {v3, v7, v9}, Lcom/android/camera/WatermarkGenerator;->loadDrawableBitmap(Landroid/graphics/drawable/Drawable;II)Landroid/graphics/Bitmap;

    move-result-object v3

    if-eqz v3, :cond_2

    .line 520
    invoke-static {v2, v5, v3, v6}, Lcom/android/camera/WatermarkGenerator;->drawLogo(Lcom/android/camera/WatermarkGenerator$WatermarkItem;Landroid/graphics/Canvas;Landroid/graphics/Bitmap;I)I

    move-result v7

    add-int/2addr v6, v7

    iget v7, v2, Lcom/android/camera/WatermarkGenerator$WatermarkItem;->mLogoMargin:I

    add-int/2addr v6, v7

    add-int/2addr v7, v6

    .line 521
    iget-boolean v9, v2, Lcom/android/camera/WatermarkGenerator$WatermarkItem;->mIsRtl:Z

    if-eqz v9, :cond_1

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v9

    sub-int v6, v9, v6

    :cond_1
    invoke-static {v2, v5, v6, v8, v4}, Lcom/android/camera/WatermarkGenerator;->drawLine(Lcom/android/camera/WatermarkGenerator$WatermarkItem;Landroid/graphics/Canvas;ILandroid/graphics/Paint;Landroid/content/res/Resources;)I

    move-result v6

    add-int/2addr v6, v7

    .line 522
    iget-boolean v7, v2, Lcom/android/camera/WatermarkGenerator$WatermarkItem;->mIsRtl:Z

    if-eqz v7, :cond_2

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v7

    sub-int/2addr v7, v6

    goto :goto_0

    :cond_2
    move v7, v6

    :goto_0
    const v9, 0x7f1209b1

    .line 525
    invoke-virtual {v4, v9}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v4

    sget-object v9, Landroid/os/Build;->MODEL:Ljava/lang/String;

    filled-new-array {v9}, [Ljava/lang/Object;

    move-result-object v9

    invoke-static {v4, v9}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    .line 526
    iget v9, v2, Lcom/android/camera/WatermarkGenerator$WatermarkItem;->mTextSizeShotOn:I

    int-to-float v9, v9

    invoke-virtual {v8, v9}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 528
    invoke-static/range {p2 .. p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v9

    if-nez v9, :cond_3

    .line 529
    iget v9, v2, Lcom/android/camera/WatermarkGenerator$WatermarkItem;->mShotOnBaseline:I

    .line 530
    iget v10, v2, Lcom/android/camera/WatermarkGenerator$WatermarkItem;->mShotByBaseline:I

    goto :goto_1

    .line 532
    :cond_3
    iget v9, v2, Lcom/android/camera/WatermarkGenerator$WatermarkItem;->mShotOnSecondBaseline:I

    int-to-double v10, v9

    const-wide/high16 v12, 0x3ff4000000000000L    # 1.25

    mul-double/2addr v10, v12

    double-to-int v10, v10

    .line 535
    :goto_1
    iget-boolean v11, v2, Lcom/android/camera/WatermarkGenerator$WatermarkItem;->mIsRtl:Z

    if-eqz v11, :cond_4

    .line 536
    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v7

    invoke-virtual {v8, v4}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v11

    float-to-int v11, v11

    sub-int/2addr v7, v11

    sub-int/2addr v7, v6

    :cond_4
    int-to-float v11, v7

    int-to-float v9, v9

    .line 538
    invoke-virtual {v5, v4, v11, v9, v8}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 539
    invoke-static/range {p2 .. p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_6

    .line 540
    iget v4, v2, Lcom/android/camera/WatermarkGenerator$WatermarkItem;->mTextSizeBy:I

    int-to-float v4, v4

    invoke-virtual {v8, v4}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 541
    iget-boolean v4, v2, Lcom/android/camera/WatermarkGenerator$WatermarkItem;->mIsRtl:Z

    if-eqz v4, :cond_5

    .line 542
    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v4

    invoke-virtual {v8, v0}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v7

    float-to-int v7, v7

    sub-int/2addr v4, v7

    sub-int v7, v4, v6

    :cond_5
    int-to-float v4, v7

    int-to-float v6, v10

    .line 544
    invoke-virtual {v5, v0, v4, v6, v8}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 546
    :cond_6
    invoke-static {v3}, Lcom/android/camera/WatermarkGenerator;->releaseBitmap(Landroid/graphics/Bitmap;)V

    goto :goto_2

    .line 548
    :cond_7
    iget v10, v2, Lcom/android/camera/WatermarkGenerator$WatermarkItem;->mShotOnSecondBaseline:I

    :goto_2
    if-eqz p1, :cond_9

    .line 552
    invoke-static/range {p3 .. p4}, Lcom/android/camera/WatermarkGenerator;->getTimestampString(J)Ljava/lang/String;

    move-result-object v0

    .line 554
    invoke-static {}, Lcom/android/camera/util/CameraUtil;->isRtl()Z

    move-result v3

    if-eqz v3, :cond_8

    .line 555
    iget v2, v2, Lcom/android/camera/WatermarkGenerator$WatermarkItem;->mLogoMargin:I

    int-to-float v2, v2

    int-to-float v3, v10

    invoke-virtual {v5, v0, v2, v3, v8}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    goto :goto_3

    .line 557
    :cond_8
    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v3

    invoke-virtual {v8, v0}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v4

    float-to-int v4, v4

    sub-int/2addr v3, v4

    iget v2, v2, Lcom/android/camera/WatermarkGenerator$WatermarkItem;->mLogoMargin:I

    sub-int/2addr v3, v2

    int-to-float v2, v3

    int-to-float v3, v10

    invoke-virtual {v5, v0, v2, v3, v8}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    :cond_9
    :goto_3
    return-object v1
.end method

.method public static createWatermarkItem(Landroid/util/Size;Ljava/lang/String;)Lcom/android/camera/WatermarkGenerator$WatermarkItem;
    .locals 7

    .line 472
    new-instance v0, Lcom/android/camera/WatermarkGenerator$Info;

    invoke-direct {v0, p0}, Lcom/android/camera/WatermarkGenerator$Info;-><init>(Landroid/util/Size;)V

    .line 474
    invoke-virtual {p0}, Landroid/util/Size;->getWidth()I

    move-result v1

    int-to-float v1, v1

    const/high16 v2, 0x3f800000    # 1.0f

    mul-float/2addr v1, v2

    invoke-virtual {p0}, Landroid/util/Size;->getHeight()I

    move-result v3

    int-to-float v3, v3

    div-float/2addr v1, v3

    iget v3, v0, Lcom/android/camera/WatermarkGenerator$Info;->screenRatio:F

    sub-float/2addr v1, v3

    float-to-double v3, v1

    const-wide v5, 0x3eb0c6f7a0b5ed8dL    # 1.0E-6

    cmpg-double v1, v3, v5

    if-gez v1, :cond_0

    .line 475
    sget-object v1, Lcom/android/camera/WatermarkGenerator;->TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Current picture size is TALL! size(WxH): "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Landroid/util/Size;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 476
    iget-object v1, v0, Lcom/android/camera/WatermarkGenerator$Info;->baseWmSize:Landroid/util/Size;

    invoke-virtual {v1}, Landroid/util/Size;->getWidth()I

    move-result v1

    int-to-float v1, v1

    iget v0, v0, Lcom/android/camera/WatermarkGenerator$Info;->screenWidth:I

    int-to-float v0, v0

    mul-float/2addr v0, v2

    invoke-virtual {p0}, Landroid/util/Size;->getWidth()I

    move-result v2

    int-to-float v2, v2

    div-float/2addr v0, v2

    div-float/2addr v1, v0

    .line 477
    new-instance v0, Landroid/util/Size;

    float-to-int v2, v1

    sget v3, Lcom/android/camera/WatermarkGenerator;->AREA_RATIO:F

    div-float/2addr v1, v3

    float-to-int v1, v1

    invoke-direct {v0, v2, v1}, Landroid/util/Size;-><init>(II)V

    goto :goto_0

    .line 479
    :cond_0
    iget-object v1, v0, Lcom/android/camera/WatermarkGenerator$Info;->baseWmSize:Landroid/util/Size;

    invoke-virtual {v1}, Landroid/util/Size;->getWidth()I

    move-result v1

    int-to-float v1, v1

    iget v0, v0, Lcom/android/camera/WatermarkGenerator$Info;->screenWidth:I

    int-to-float v0, v0

    mul-float/2addr v0, v2

    invoke-virtual {p0}, Landroid/util/Size;->getWidth()I

    move-result v2

    int-to-float v2, v2

    div-float/2addr v0, v2

    div-float/2addr v1, v0

    .line 480
    new-instance v0, Landroid/util/Size;

    float-to-int v2, v1

    sget v3, Lcom/android/camera/WatermarkGenerator;->AREA_RATIO:F

    div-float/2addr v1, v3

    float-to-int v1, v1

    invoke-direct {v0, v2, v1}, Landroid/util/Size;-><init>(II)V

    .line 482
    :goto_0
    new-instance v1, Lcom/android/camera/WatermarkGenerator$WatermarkItem;

    invoke-direct {v1}, Lcom/android/camera/WatermarkGenerator$WatermarkItem;-><init>()V

    .line 483
    invoke-virtual {v1, v0, p0, p1}, Lcom/android/camera/WatermarkGenerator$WatermarkItem;->populateData(Landroid/util/Size;Landroid/util/Size;Ljava/lang/String;)V

    return-object v1
.end method

.method private static createWatermarkItem(Lcom/android/camera/WatermarkGenerator$Info;Landroid/util/Size;Ljava/lang/String;)Lcom/android/camera/WatermarkGenerator$WatermarkItem;
    .locals 6

    .line 567
    invoke-virtual {p1}, Landroid/util/Size;->getWidth()I

    move-result v0

    int-to-float v0, v0

    const/high16 v1, 0x3f800000    # 1.0f

    mul-float/2addr v0, v1

    invoke-virtual {p1}, Landroid/util/Size;->getHeight()I

    move-result v2

    int-to-float v2, v2

    div-float/2addr v0, v2

    iget v2, p0, Lcom/android/camera/WatermarkGenerator$Info;->screenRatio:F

    sub-float/2addr v0, v2

    float-to-double v2, v0

    const-wide v4, 0x3eb0c6f7a0b5ed8dL    # 1.0E-6

    cmpg-double v0, v2, v4

    if-gez v0, :cond_0

    .line 568
    iget-object v0, p0, Lcom/android/camera/WatermarkGenerator$Info;->baseWmSize:Landroid/util/Size;

    invoke-virtual {v0}, Landroid/util/Size;->getWidth()I

    move-result v0

    int-to-float v0, v0

    iget p0, p0, Lcom/android/camera/WatermarkGenerator$Info;->screenWidth:I

    int-to-float p0, p0

    mul-float/2addr p0, v1

    invoke-virtual {p1}, Landroid/util/Size;->getWidth()I

    move-result v1

    int-to-float v1, v1

    div-float/2addr p0, v1

    div-float/2addr v0, p0

    .line 569
    new-instance p0, Landroid/util/Size;

    float-to-int v1, v0

    sget v2, Lcom/android/camera/WatermarkGenerator;->AREA_RATIO:F

    div-float/2addr v0, v2

    float-to-int v0, v0

    invoke-direct {p0, v1, v0}, Landroid/util/Size;-><init>(II)V

    goto :goto_0

    .line 571
    :cond_0
    iget-object v0, p0, Lcom/android/camera/WatermarkGenerator$Info;->baseWmSize:Landroid/util/Size;

    invoke-virtual {v0}, Landroid/util/Size;->getWidth()I

    move-result v0

    int-to-float v0, v0

    iget p0, p0, Lcom/android/camera/WatermarkGenerator$Info;->screenWidth:I

    int-to-float p0, p0

    mul-float/2addr p0, v1

    invoke-virtual {p1}, Landroid/util/Size;->getWidth()I

    move-result v1

    int-to-float v1, v1

    div-float/2addr p0, v1

    div-float/2addr v0, p0

    .line 572
    new-instance p0, Landroid/util/Size;

    float-to-int v1, v0

    sget v2, Lcom/android/camera/WatermarkGenerator;->AREA_RATIO:F

    div-float/2addr v0, v2

    float-to-int v0, v0

    invoke-direct {p0, v1, v0}, Landroid/util/Size;-><init>(II)V

    .line 574
    :goto_0
    new-instance v0, Lcom/android/camera/WatermarkGenerator$WatermarkItem;

    invoke-direct {v0}, Lcom/android/camera/WatermarkGenerator$WatermarkItem;-><init>()V

    .line 575
    invoke-virtual {v0, p0, p1, p2}, Lcom/android/camera/WatermarkGenerator$WatermarkItem;->populateData(Landroid/util/Size;Landroid/util/Size;Ljava/lang/String;)V

    return-object v0
.end method

.method private static drawLine(Lcom/android/camera/WatermarkGenerator$WatermarkItem;Landroid/graphics/Canvas;ILandroid/graphics/Paint;Landroid/content/res/Resources;)I
    .locals 7

    const v0, 0x7f0704cf

    .line 637
    invoke-virtual {p4, v0}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p4

    add-int/lit8 p4, p4, 0x1

    int-to-float v0, p4

    .line 638
    invoke-virtual {p3, v0}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    int-to-float v4, p2

    .line 639
    iget p2, p0, Lcom/android/camera/WatermarkGenerator$WatermarkItem;->mLineYStart:I

    int-to-float v3, p2

    iget p0, p0, Lcom/android/camera/WatermarkGenerator$WatermarkItem;->mLineHeight:I

    add-int/2addr p2, p0

    int-to-float v5, p2

    move-object v1, p1

    move v2, v4

    move-object v6, p3

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    return p4
.end method

.method private static drawLogo(Lcom/android/camera/WatermarkGenerator$WatermarkItem;Landroid/graphics/Canvas;Landroid/graphics/Bitmap;I)I
    .locals 5

    .line 644
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    const/4 v1, 0x1

    .line 645
    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 646
    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setDither(Z)V

    .line 647
    new-instance v1, Landroid/graphics/Rect;

    invoke-virtual {p2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v2

    invoke-virtual {p2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v3

    const/4 v4, 0x0

    invoke-direct {v1, v4, v4, v2, v3}, Landroid/graphics/Rect;-><init>(IIII)V

    .line 648
    new-instance v2, Landroid/graphics/Rect;

    invoke-direct {v2}, Landroid/graphics/Rect;-><init>()V

    .line 649
    iget-boolean v3, p0, Lcom/android/camera/WatermarkGenerator$WatermarkItem;->mIsRtl:Z

    if-eqz v3, :cond_0

    .line 650
    invoke-virtual {p1}, Landroid/graphics/Canvas;->getWidth()I

    move-result v3

    sub-int/2addr v3, p3

    invoke-virtual {p2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result p3

    sub-int p3, v3, p3

    .line 652
    :cond_0
    iput p3, v2, Landroid/graphics/Rect;->left:I

    .line 653
    iget p0, p0, Lcom/android/camera/WatermarkGenerator$WatermarkItem;->mLogoMargin:I

    iput p0, v2, Landroid/graphics/Rect;->top:I

    .line 654
    invoke-virtual {p2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result p0

    add-int/2addr p3, p0

    iput p3, v2, Landroid/graphics/Rect;->right:I

    .line 655
    iget p0, v2, Landroid/graphics/Rect;->top:I

    invoke-virtual {p2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result p3

    add-int/2addr p0, p3

    iput p0, v2, Landroid/graphics/Rect;->bottom:I

    const/16 p0, 0xff

    .line 656
    invoke-virtual {v0, p0}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 657
    new-instance p0, Landroid/graphics/PorterDuffXfermode;

    sget-object p3, Landroid/graphics/PorterDuff$Mode;->SRC:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {p0, p3}, Landroid/graphics/PorterDuffXfermode;-><init>(Landroid/graphics/PorterDuff$Mode;)V

    invoke-virtual {v0, p0}, Landroid/graphics/Paint;->setXfermode(Landroid/graphics/Xfermode;)Landroid/graphics/Xfermode;

    .line 658
    invoke-virtual {p2}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result p0

    if-nez p0, :cond_1

    .line 659
    invoke-virtual {p1, p2, v1, v2, v0}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/Rect;Landroid/graphics/Paint;)V

    .line 661
    :cond_1
    iget p0, v2, Landroid/graphics/Rect;->right:I

    iget p1, v2, Landroid/graphics/Rect;->left:I

    sub-int/2addr p0, p1

    return p0
.end method

.method private drawSignToPreview(Landroid/graphics/Bitmap;Landroid/graphics/Bitmap;)V
    .locals 3

    .line 242
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    const/4 v1, 0x1

    .line 243
    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 244
    new-instance v1, Landroid/graphics/Canvas;

    invoke-direct {v1, p1}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    if-eqz p2, :cond_1

    .line 245
    invoke-virtual {p2}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v2

    if-nez v2, :cond_1

    .line 246
    iget-boolean p0, p0, Lcom/android/camera/WatermarkGenerator;->mIsRtl:Z

    if-nez p0, :cond_0

    .line 247
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result p0

    invoke-virtual {p2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result p1

    sub-int/2addr p0, p1

    int-to-float p0, p0

    const/4 p1, 0x0

    invoke-virtual {v1, p2, p1, p0, v0}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    goto :goto_0

    .line 249
    :cond_0
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result p0

    invoke-virtual {p2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v2

    sub-int/2addr p0, v2

    int-to-float p0, p0

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result p1

    invoke-virtual {p2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v2

    sub-int/2addr p1, v2

    int-to-float p1, p1

    invoke-virtual {v1, p2, p0, p1, v0}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    :cond_1
    :goto_0
    return-void
.end method

.method private drawSignature(Landroid/graphics/Bitmap;Z)V
    .locals 8

    .line 257
    iget-object v0, p0, Lcom/android/camera/WatermarkGenerator;->mLeftSignTemplate:Landroid/graphics/Bitmap;

    invoke-static {v0}, Lcom/android/camera/WatermarkGenerator;->isBitmapValid(Landroid/graphics/Bitmap;)Z

    move-result v0

    if-eqz v0, :cond_6

    iget-object v0, p0, Lcom/android/camera/WatermarkGenerator;->mTimestampTemplate:Landroid/graphics/Bitmap;

    invoke-static {v0}, Lcom/android/camera/WatermarkGenerator;->isBitmapValid(Landroid/graphics/Bitmap;)Z

    move-result v0

    if-nez v0, :cond_0

    goto/16 :goto_1

    .line 261
    :cond_0
    new-instance v7, Landroid/text/TextPaint;

    invoke-direct {v7}, Landroid/text/TextPaint;-><init>()V

    const/4 v0, 0x1

    .line 262
    invoke-virtual {v7, v0}, Landroid/text/TextPaint;->setAntiAlias(Z)V

    .line 263
    new-instance v1, Landroid/graphics/Canvas;

    invoke-direct {v1, p1}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 264
    iget-boolean p1, p0, Lcom/android/camera/WatermarkGenerator;->mIsSignPresent:Z

    const/4 v0, 0x0

    if-eqz p1, :cond_1

    .line 265
    iget-object p1, p0, Lcom/android/camera/WatermarkGenerator;->mResource:Landroid/content/res/Resources;

    const v2, 0x7f0704d7

    invoke-virtual {p1, v2}, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I

    move-result p1

    .line 267
    iget-object v2, p0, Lcom/android/camera/WatermarkGenerator;->mResource:Landroid/content/res/Resources;

    const v3, 0x7f0704cb

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I

    move-result v2

    add-int/2addr v2, p1

    goto :goto_0

    .line 269
    :cond_1
    iget-object p1, p0, Lcom/android/camera/WatermarkGenerator;->mResource:Landroid/content/res/Resources;

    const v2, 0x7f0704d8

    invoke-virtual {p1, v2}, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I

    move-result p1

    move v2, v0

    .line 272
    :goto_0
    iget v3, p0, Lcom/android/camera/WatermarkGenerator;->mShotOnTxtSize:I

    int-to-float v3, v3

    invoke-virtual {v7, v3}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 273
    iget v3, p0, Lcom/android/camera/WatermarkGenerator;->mLineColor:I

    invoke-virtual {v7, v3}, Landroid/text/TextPaint;->setColor(I)V

    .line 274
    iget v3, p0, Lcom/android/camera/WatermarkGenerator;->mSignXOffset:I

    .line 275
    iget-boolean v4, p0, Lcom/android/camera/WatermarkGenerator;->mIsRtl:Z

    if-eqz v4, :cond_2

    .line 276
    invoke-virtual {v1}, Landroid/graphics/Canvas;->getWidth()I

    move-result v3

    iget-object v4, p0, Lcom/android/camera/WatermarkGenerator;->mShotOnText:Ljava/lang/String;

    invoke-virtual {v7, v4}, Landroid/text/TextPaint;->measureText(Ljava/lang/String;)F

    move-result v4

    float-to-int v4, v4

    sub-int/2addr v3, v4

    iget v4, p0, Lcom/android/camera/WatermarkGenerator;->mSignXOffset:I

    sub-int/2addr v3, v4

    .line 278
    :cond_2
    iget-object v4, p0, Lcom/android/camera/WatermarkGenerator;->mShotOnText:Ljava/lang/String;

    int-to-float v3, v3

    int-to-float p1, p1

    invoke-virtual {v1, v4, v3, p1, v7}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 279
    iget-boolean p1, p0, Lcom/android/camera/WatermarkGenerator;->mIsSignPresent:Z

    if-nez p1, :cond_3

    return-void

    .line 282
    :cond_3
    iget p1, p0, Lcom/android/camera/WatermarkGenerator;->mByTxtSize:I

    int-to-float p1, p1

    invoke-virtual {v7, p1}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 283
    iget p1, p0, Lcom/android/camera/WatermarkGenerator;->mLineColor:I

    invoke-virtual {v7, p1}, Landroid/text/TextPaint;->setColor(I)V

    .line 284
    iget-object p1, p0, Lcom/android/camera/WatermarkGenerator;->mSignText:Ljava/lang/String;

    .line 285
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v3

    invoke-virtual {p1, v0, v3}, Ljava/lang/String;->subSequence(II)Ljava/lang/CharSequence;

    move-result-object p1

    if-eqz p2, :cond_4

    .line 287
    iget-object p1, p0, Lcom/android/camera/WatermarkGenerator;->mSignText:Ljava/lang/String;

    invoke-virtual {v1}, Landroid/graphics/Canvas;->getWidth()I

    move-result p2

    iget v3, p0, Lcom/android/camera/WatermarkGenerator;->mSignXOffset:I

    sub-int/2addr p2, v3

    int-to-float p2, p2

    iget-object v3, p0, Lcom/android/camera/WatermarkGenerator;->mTimestampTemplate:Landroid/graphics/Bitmap;

    invoke-virtual {v3}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v3

    int-to-float v3, v3

    const/high16 v4, 0x3f000000    # 0.5f

    mul-float/2addr v3, v4

    iget-object v4, p0, Lcom/android/camera/WatermarkGenerator;->mLeftSignTemplate:Landroid/graphics/Bitmap;

    invoke-virtual {v4}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v4

    iget v5, p0, Lcom/android/camera/WatermarkGenerator;->mPreviewHeight:I

    int-to-float v5, v5

    const v6, 0x3e4ccccd    # 0.2f

    mul-float/2addr v5, v6

    float-to-int v5, v5

    mul-int/2addr v4, v5

    int-to-float v4, v4

    const/high16 v5, 0x3f800000    # 1.0f

    mul-float/2addr v4, v5

    iget-object v6, p0, Lcom/android/camera/WatermarkGenerator;->mLeftSignTemplate:Landroid/graphics/Bitmap;

    invoke-virtual {v6}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v6

    int-to-float v6, v6

    div-float/2addr v4, v6

    float-to-int v4, v4

    int-to-float v4, v4

    mul-float/2addr v4, v5

    iget-object v5, p0, Lcom/android/camera/WatermarkGenerator;->mLeftSignTemplate:Landroid/graphics/Bitmap;

    invoke-virtual {v5}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v5

    int-to-float v5, v5

    div-float/2addr v4, v5

    div-float/2addr v3, v4

    sub-float/2addr p2, v3

    sget-object v3, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-static {p1, v7, p2, v3}, Landroid/text/TextUtils;->ellipsize(Ljava/lang/CharSequence;Landroid/text/TextPaint;FLandroid/text/TextUtils$TruncateAt;)Ljava/lang/CharSequence;

    move-result-object p1

    .line 289
    :cond_4
    iget p2, p0, Lcom/android/camera/WatermarkGenerator;->mSignXOffset:I

    .line 290
    iget-boolean v3, p0, Lcom/android/camera/WatermarkGenerator;->mIsRtl:Z

    if-eqz v3, :cond_5

    .line 291
    invoke-virtual {v1}, Landroid/graphics/Canvas;->getWidth()I

    move-result p2

    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result v3

    invoke-virtual {v7, p1, v0, v3}, Landroid/text/TextPaint;->measureText(Ljava/lang/CharSequence;II)F

    move-result v0

    float-to-int v0, v0

    sub-int/2addr p2, v0

    iget p0, p0, Lcom/android/camera/WatermarkGenerator;->mSignXOffset:I

    sub-int/2addr p2, p0

    :cond_5
    const/4 v3, 0x0

    .line 293
    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result v4

    int-to-float v5, p2

    int-to-float v6, v2

    move-object v2, p1

    invoke-virtual/range {v1 .. v7}, Landroid/graphics/Canvas;->drawText(Ljava/lang/CharSequence;IIFFLandroid/graphics/Paint;)V

    return-void

    .line 258
    :cond_6
    :goto_1
    sget-object p0, Lcom/android/camera/WatermarkGenerator;->TAG:Ljava/lang/String;

    const-string p1, "The template is null or has been recycled!"

    invoke-static {p0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method private drawTsToPreview(Landroid/graphics/Bitmap;Landroid/graphics/Bitmap;)V
    .locals 3

    .line 297
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    const/4 v1, 0x1

    .line 298
    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 299
    new-instance v1, Landroid/graphics/Canvas;

    invoke-direct {v1, p1}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    if-eqz p2, :cond_1

    .line 300
    invoke-virtual {p2}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v2

    if-nez v2, :cond_1

    .line 301
    iget-boolean p0, p0, Lcom/android/camera/WatermarkGenerator;->mIsRtl:Z

    if-nez p0, :cond_0

    .line 302
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result p0

    invoke-virtual {p2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v2

    sub-int/2addr p0, v2

    int-to-float p0, p0

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result p1

    invoke-virtual {p2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v2

    sub-int/2addr p1, v2

    int-to-float p1, p1

    invoke-virtual {v1, p2, p0, p1, v0}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    goto :goto_0

    .line 304
    :cond_0
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result p0

    invoke-virtual {p2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result p1

    sub-int/2addr p0, p1

    int-to-float p0, p0

    const/4 p1, 0x0

    invoke-virtual {v1, p2, p1, p0, v0}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    :cond_1
    :goto_0
    return-void
.end method

.method private static drawableToBitmap(Landroid/graphics/drawable/Drawable;II)Landroid/graphics/Bitmap;
    .locals 9

    const/4 v0, 0x0

    if-nez p0, :cond_0

    .line 666
    sget-object p0, Lcom/android/camera/WatermarkGenerator;->TAG:Ljava/lang/String;

    const-string p1, "the logo drawable is null!"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-object v0

    :cond_0
    if-lez p1, :cond_2

    if-gtz p2, :cond_1

    goto :goto_0

    .line 672
    :cond_1
    sget-object v0, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {p1, p2, v0}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 673
    new-instance v1, Landroid/graphics/Canvas;

    invoke-direct {v1, v0}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    const/4 v2, 0x0

    .line 674
    invoke-virtual {p0, v2, v2, p1, p2}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    .line 675
    invoke-virtual {p0, v1}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    .line 676
    sget-object p1, Lcom/android/camera/WatermarkGenerator;->TAG:Ljava/lang/String;

    sget-object p2, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;

    invoke-virtual {v1}, Landroid/graphics/Canvas;->getWidth()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v1}, Landroid/graphics/Canvas;->getHeight()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    filled-new-array/range {v3 .. v8}, [Ljava/lang/Object;

    move-result-object p0

    const-string v1, "canvas: w=%d h=%d, bitmap: w=%d h=%d, vector: w=%d, h=%d"

    invoke-static {p2, v1, p0}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-object v0

    .line 669
    :cond_2
    :goto_0
    sget-object p0, Lcom/android/camera/WatermarkGenerator;->TAG:Ljava/lang/String;

    const-string p1, "width and height must be > 0"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-object v0
.end method

.method private static filterAlphaBitmap(Landroid/graphics/Bitmap;)V
    .locals 11

    .line 682
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v8

    .line 683
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v9

    mul-int v0, v8, v9

    .line 684
    new-array v10, v0, [I

    const/4 v2, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    move-object v0, p0

    move-object v1, v10

    move v3, v8

    move v6, v8

    move v7, v9

    .line 685
    invoke-virtual/range {v0 .. v7}, Landroid/graphics/Bitmap;->getPixels([IIIIIII)V

    const/4 v0, 0x0

    move v1, v0

    :goto_0
    if-ge v1, v9, :cond_2

    move v2, v0

    :goto_1
    if-ge v2, v8, :cond_1

    mul-int v3, v1, v8

    add-int/2addr v3, v2

    .line 689
    aget v4, v10, v3

    shr-int/lit8 v5, v4, 0x18

    and-int/lit16 v5, v5, 0xff

    const/16 v6, 0x10

    if-ge v5, v6, :cond_0

    move v5, v0

    goto :goto_2

    :cond_0
    const/16 v5, 0xf0

    :goto_2
    shl-int/lit8 v5, v5, 0x18

    const v6, 0xffffff

    and-int/2addr v4, v6

    or-int/2addr v4, v5

    .line 690
    aput v4, v10, v3

    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_2
    const/4 v2, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    move-object v0, p0

    move-object v1, v10

    move v3, v8

    move v6, v8

    move v7, v9

    .line 693
    invoke-virtual/range {v0 .. v7}, Landroid/graphics/Bitmap;->setPixels([IIIIIII)V

    return-void
.end method

.method public static getInstance()Lcom/android/camera/WatermarkGenerator;
    .locals 1

    .line 310
    invoke-static {}, Lcom/android/camera/WatermarkGenerator$LazyLoader;->access$100()Lcom/android/camera/WatermarkGenerator;

    move-result-object v0

    return-object v0
.end method

.method public static getLayoutDirection(Z)Ljava/lang/String;
    .locals 0

    .line 0
    if-eqz p0, :cond_0

    const-string p0, "rtl"

    goto :goto_0

    :cond_0
    const-string p0, "ltr"

    :goto_0
    return-object p0
.end method

.method public static getLogoId()I
    .locals 1

    .line 0
    const v0, 0x7f080432

    return v0
.end method

.method public static getTimestampString(J)Ljava/lang/String;
    .locals 5

    .line 593
    sget-object v0, Lcom/android/camera/Util;->mGlobalContext:Landroid/content/Context;

    invoke-static {v0}, Landroid/text/format/DateFormat;->is24HourFormat(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "MMMdyyyyHm"

    goto :goto_0

    :cond_0
    const-string v0, "MMMdyyyyhm"

    .line 595
    :goto_0
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v1

    invoke-static {v1, v0}, Landroid/text/format/DateFormat;->getBestDateTimePattern(Ljava/util/Locale;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "MM"

    .line 597
    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    const-string v3, "dd"

    if-eqz v2, :cond_1

    const-string v2, "MMM"

    .line 599
    invoke-virtual {v0, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_1

    const-string v2, "d"

    .line 601
    invoke-virtual {v0, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_1

    .line 603
    invoke-virtual {v0, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_1

    .line 604
    invoke-virtual {v0, v2, v3}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    :cond_1
    const-string v2, "M"

    .line 610
    invoke-virtual {v0, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_2

    .line 612
    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_2

    .line 614
    invoke-virtual {v0, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_2

    .line 615
    invoke-virtual {v0, v2, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    :cond_2
    const-wide/16 v1, 0x0

    cmp-long v1, p0, v1

    if-gtz v1, :cond_3

    .line 620
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p0

    .line 622
    :cond_3
    invoke-static {v0, p0, p1}, Landroid/text/format/DateFormat;->format(Ljava/lang/CharSequence;J)Ljava/lang/CharSequence;

    move-result-object p0

    invoke-interface {p0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private init()V
    .locals 3

    .line 315
    invoke-static {}, Lcom/android/camera/Util;->isRtlLayout()Z

    move-result v0

    iput-boolean v0, p0, Lcom/android/camera/WatermarkGenerator;->mIsRtl:Z

    .line 316
    iget-object v0, p0, Lcom/android/camera/WatermarkGenerator;->mResource:Landroid/content/res/Resources;

    const v1, 0x7f0704d6

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v0

    iput v0, p0, Lcom/android/camera/WatermarkGenerator;->mShotOnTxtSize:I

    .line 317
    iget-object v0, p0, Lcom/android/camera/WatermarkGenerator;->mResource:Landroid/content/res/Resources;

    const v1, 0x7f0704ca

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v0

    iput v0, p0, Lcom/android/camera/WatermarkGenerator;->mByTxtSize:I

    .line 318
    iget-object v0, p0, Lcom/android/camera/WatermarkGenerator;->mResource:Landroid/content/res/Resources;

    const v1, 0x7f0704da

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v0

    iput v0, p0, Lcom/android/camera/WatermarkGenerator;->mTsXMargin:I

    .line 319
    iget-object v0, p0, Lcom/android/camera/WatermarkGenerator;->mResource:Landroid/content/res/Resources;

    const v1, 0x7f0704db

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v0

    iput v0, p0, Lcom/android/camera/WatermarkGenerator;->mTsYMargin:I

    .line 320
    iget-object v0, p0, Lcom/android/camera/WatermarkGenerator;->mResource:Landroid/content/res/Resources;

    const v1, 0x7f0704dc

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v0

    iput v0, p0, Lcom/android/camera/WatermarkGenerator;->mTsTxtSize:I

    .line 321
    iget-object v0, p0, Lcom/android/camera/WatermarkGenerator;->mResource:Landroid/content/res/Resources;

    const v1, 0x7f0704cf

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v0

    iput v0, p0, Lcom/android/camera/WatermarkGenerator;->mLineWidth:I

    .line 322
    iget-object v0, p0, Lcom/android/camera/WatermarkGenerator;->mResource:Landroid/content/res/Resources;

    const v1, 0x7f0704cd

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I

    move-result v0

    iput v0, p0, Lcom/android/camera/WatermarkGenerator;->mLineHeight:I

    .line 323
    iget-object v0, p0, Lcom/android/camera/WatermarkGenerator;->mResource:Landroid/content/res/Resources;

    const v1, 0x7f0704ce

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I

    move-result v0

    iput v0, p0, Lcom/android/camera/WatermarkGenerator;->mLineTop:I

    .line 324
    iget-object v0, p0, Lcom/android/camera/WatermarkGenerator;->mResource:Landroid/content/res/Resources;

    const v1, 0x7f0704d5

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v0

    iput v0, p0, Lcom/android/camera/WatermarkGenerator;->mPreviewWidth:I

    .line 325
    iget-object v0, p0, Lcom/android/camera/WatermarkGenerator;->mResource:Landroid/content/res/Resources;

    const v1, 0x7f0704d4

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v0

    iput v0, p0, Lcom/android/camera/WatermarkGenerator;->mPreviewHeight:I

    .line 326
    iget-object v0, p0, Lcom/android/camera/WatermarkGenerator;->mResource:Landroid/content/res/Resources;

    const v1, 0x7f0704c9

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v0

    invoke-static {v0}, Lcom/android/camera/Util;->roundToFour(I)I

    move-result v0

    iput v0, p0, Lcom/android/camera/WatermarkGenerator;->mAreaWidth:I

    .line 327
    iget-object v0, p0, Lcom/android/camera/WatermarkGenerator;->mResource:Landroid/content/res/Resources;

    const v1, 0x7f0704c8

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v0

    invoke-static {v0}, Lcom/android/camera/Util;->roundToFour(I)I

    move-result v0

    iput v0, p0, Lcom/android/camera/WatermarkGenerator;->mAreaHeight:I

    .line 328
    iget-object v0, p0, Lcom/android/camera/WatermarkGenerator;->mResource:Landroid/content/res/Resources;

    const v1, 0x7f0704d2

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v0

    iput v0, p0, Lcom/android/camera/WatermarkGenerator;->mLogoWidth:I

    .line 329
    iget-object v0, p0, Lcom/android/camera/WatermarkGenerator;->mResource:Landroid/content/res/Resources;

    const v1, 0x7f0704d0

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v0

    iput v0, p0, Lcom/android/camera/WatermarkGenerator;->mLogoHeight:I

    .line 330
    iget-object v0, p0, Lcom/android/camera/WatermarkGenerator;->mResource:Landroid/content/res/Resources;

    const v1, 0x7f0704d1

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v0

    .line 331
    iput v0, p0, Lcom/android/camera/WatermarkGenerator;->mLogoMarginV:I

    .line 332
    iput v0, p0, Lcom/android/camera/WatermarkGenerator;->mLogoMarginH:I

    .line 335
    iget v1, p0, Lcom/android/camera/WatermarkGenerator;->mLineWidth:I

    iget v2, p0, Lcom/android/camera/WatermarkGenerator;->mLogoWidth:I

    add-int/2addr v1, v2

    add-int/2addr v1, v0

    add-int/2addr v1, v0

    add-int/2addr v1, v0

    .line 337
    iput v1, p0, Lcom/android/camera/WatermarkGenerator;->mSignXOffset:I

    return-void
.end method

.method public static isBitmapValid(Landroid/graphics/Bitmap;)Z
    .locals 0

    if-eqz p0, :cond_0

    .line 341
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result p0

    if-nez p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public static isPortraitSize(Landroid/util/Size;)Z
    .locals 1

    .line 581
    invoke-virtual {p0}, Landroid/util/Size;->getWidth()I

    move-result v0

    invoke-virtual {p0}, Landroid/util/Size;->getHeight()I

    move-result p0

    if-gt v0, p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public static loadDrawableBitmap(Landroid/graphics/drawable/Drawable;II)Landroid/graphics/Bitmap;
    .locals 0

    .line 627
    invoke-static {p0, p1, p2}, Lcom/android/camera/WatermarkGenerator;->drawableToBitmap(Landroid/graphics/drawable/Drawable;II)Landroid/graphics/Bitmap;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 629
    invoke-static {p0}, Lcom/android/camera/WatermarkGenerator;->filterAlphaBitmap(Landroid/graphics/Bitmap;)V

    goto :goto_0

    .line 631
    :cond_0
    sget-object p1, Lcom/android/camera/WatermarkGenerator;->TAG:Ljava/lang/String;

    const-string p2, "load watermark logo failed or no logo!"

    invoke-static {p1, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_0
    return-object p0
.end method

.method private preDraw(Landroid/graphics/Bitmap;)V
    .locals 6

    .line 345
    iget-object v0, p0, Lcom/android/camera/WatermarkGenerator;->mLogoBitmap:Landroid/graphics/Bitmap;

    invoke-static {v0}, Lcom/android/camera/WatermarkGenerator;->isBitmapValid(Landroid/graphics/Bitmap;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 346
    sget-object p0, Lcom/android/camera/WatermarkGenerator;->TAG:Ljava/lang/String;

    const-string p1, "The logo bitmap is null or has been recycled!"

    invoke-static {p0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 349
    :cond_0
    new-instance v5, Landroid/graphics/Paint;

    invoke-direct {v5}, Landroid/graphics/Paint;-><init>()V

    const/4 v0, 0x1

    .line 350
    invoke-virtual {v5, v0}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 351
    new-instance v0, Landroid/graphics/Canvas;

    invoke-direct {v0, p1}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 352
    new-instance v1, Landroid/graphics/Rect;

    invoke-direct {v1}, Landroid/graphics/Rect;-><init>()V

    const/4 v2, 0x0

    .line 353
    iput v2, v1, Landroid/graphics/Rect;->left:I

    .line 354
    iput v2, v1, Landroid/graphics/Rect;->top:I

    .line 355
    iget-object v2, p0, Lcom/android/camera/WatermarkGenerator;->mLogoBitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v2

    iput v2, v1, Landroid/graphics/Rect;->right:I

    .line 356
    iget-object v2, p0, Lcom/android/camera/WatermarkGenerator;->mLogoBitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v2

    iput v2, v1, Landroid/graphics/Rect;->bottom:I

    .line 357
    new-instance v2, Landroid/graphics/Rect;

    invoke-direct {v2}, Landroid/graphics/Rect;-><init>()V

    .line 358
    iget-boolean v3, p0, Lcom/android/camera/WatermarkGenerator;->mIsRtl:Z

    if-nez v3, :cond_1

    .line 359
    iget v3, p0, Lcom/android/camera/WatermarkGenerator;->mLogoMarginH:I

    iput v3, v2, Landroid/graphics/Rect;->left:I

    goto :goto_0

    .line 361
    :cond_1
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v3

    iget v4, p0, Lcom/android/camera/WatermarkGenerator;->mLogoMarginH:I

    sub-int/2addr v3, v4

    iget-object v4, p0, Lcom/android/camera/WatermarkGenerator;->mLogoBitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v4}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v4

    sub-int/2addr v3, v4

    iput v3, v2, Landroid/graphics/Rect;->left:I

    .line 363
    :goto_0
    iget v3, p0, Lcom/android/camera/WatermarkGenerator;->mLogoMarginV:I

    iput v3, v2, Landroid/graphics/Rect;->top:I

    .line 364
    iget v3, v2, Landroid/graphics/Rect;->left:I

    iget-object v4, p0, Lcom/android/camera/WatermarkGenerator;->mLogoBitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v4}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v4

    add-int/2addr v3, v4

    iput v3, v2, Landroid/graphics/Rect;->right:I

    .line 365
    iget v3, v2, Landroid/graphics/Rect;->top:I

    iget-object v4, p0, Lcom/android/camera/WatermarkGenerator;->mLogoBitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v4}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v4

    add-int/2addr v3, v4

    iput v3, v2, Landroid/graphics/Rect;->bottom:I

    .line 366
    iget-object v3, p0, Lcom/android/camera/WatermarkGenerator;->mLogoBitmap:Landroid/graphics/Bitmap;

    if-eqz v3, :cond_2

    invoke-virtual {v3}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v3

    if-nez v3, :cond_2

    .line 367
    iget-object v3, p0, Lcom/android/camera/WatermarkGenerator;->mLogoBitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v0, v3, v1, v2, v5}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/Rect;Landroid/graphics/Paint;)V

    .line 369
    :cond_2
    iget v1, p0, Lcom/android/camera/WatermarkGenerator;->mLogoMarginH:I

    iget-object v2, p0, Lcom/android/camera/WatermarkGenerator;->mLogoBitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v2

    add-int/2addr v1, v2

    iget v2, p0, Lcom/android/camera/WatermarkGenerator;->mLogoMarginH:I

    add-int/2addr v1, v2

    .line 370
    iget-boolean v2, p0, Lcom/android/camera/WatermarkGenerator;->mIsRtl:Z

    if-eqz v2, :cond_3

    .line 371
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result p1

    sub-int v1, p1, v1

    .line 373
    :cond_3
    iget p1, p0, Lcom/android/camera/WatermarkGenerator;->mLineWidth:I

    int-to-float p1, p1

    invoke-virtual {v5, p1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 374
    iget p1, p0, Lcom/android/camera/WatermarkGenerator;->mLineColor:I

    invoke-virtual {v5, p1}, Landroid/graphics/Paint;->setColor(I)V

    .line 375
    iget p1, p0, Lcom/android/camera/WatermarkGenerator;->mLineTop:I

    int-to-float v3, v1

    int-to-float v2, p1

    .line 376
    iget p0, p0, Lcom/android/camera/WatermarkGenerator;->mLineHeight:I

    add-int/2addr p1, p0

    int-to-float v4, p1

    move v1, v3

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    return-void
.end method

.method public static releaseBitmap(Landroid/graphics/Bitmap;)V
    .locals 1

    if-eqz p0, :cond_1

    .line 380
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 383
    :cond_0
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->recycle()V

    :cond_1
    :goto_0
    return-void
.end method

.method public static scaleBitmap(Landroid/graphics/Bitmap;II)Landroid/graphics/Bitmap;
    .locals 1

    const/4 v0, 0x1

    .line 387
    invoke-static {p0, p1, p2, v0}, Landroid/graphics/Bitmap;->createScaledBitmap(Landroid/graphics/Bitmap;IIZ)Landroid/graphics/Bitmap;

    move-result-object p1

    if-eq p0, p1, :cond_0

    .line 389
    invoke-static {p0}, Lcom/android/camera/WatermarkGenerator;->releaseBitmap(Landroid/graphics/Bitmap;)V

    :cond_0
    return-object p1
.end method

.method private scaleSignBmpRight(Landroid/graphics/Bitmap;Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;
    .locals 3

    .line 397
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result p0

    .line 398
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v0

    .line 399
    invoke-virtual {p2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    const/high16 v2, 0x3f800000    # 1.0f

    if-ge v1, p0, :cond_0

    .line 400
    invoke-virtual {p2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result p2

    int-to-float v0, v0

    mul-float/2addr v0, v2

    int-to-float v1, p2

    mul-float/2addr v0, v1

    int-to-float p0, p0

    div-float/2addr v0, p0

    float-to-int v0, v0

    goto :goto_0

    :cond_0
    mul-int/2addr p0, v0

    int-to-float p0, p0

    mul-float/2addr p0, v2

    int-to-float p2, v0

    div-float/2addr p0, p2

    float-to-int p2, p0

    .line 406
    :goto_0
    invoke-static {p1, p2, v0}, Lcom/android/camera/WatermarkGenerator;->scaleBitmap(Landroid/graphics/Bitmap;II)Landroid/graphics/Bitmap;

    move-result-object p0

    return-object p0
.end method

.method public static transposeSize(Landroid/util/Size;)Landroid/util/Size;
    .locals 2

    .line 589
    new-instance v0, Landroid/util/Size;

    invoke-virtual {p0}, Landroid/util/Size;->getHeight()I

    move-result v1

    invoke-virtual {p0}, Landroid/util/Size;->getWidth()I

    move-result p0

    invoke-direct {v0, v1, p0}, Landroid/util/Size;-><init>(II)V

    return-object v0
.end method


# virtual methods
.method public createPreviewBitmap(ZZ)Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(ZZ)",
            "Ljava/util/List<",
            "Landroid/graphics/Bitmap;",
            ">;"
        }
    .end annotation

    const/4 v0, 0x0

    if-eqz p1, :cond_0

    .line 411
    invoke-direct {p0}, Lcom/android/camera/WatermarkGenerator;->createLeftPreviewBitmap()Landroid/graphics/Bitmap;

    move-result-object p1

    goto :goto_0

    :cond_0
    move-object p1, v0

    :goto_0
    if-eqz p2, :cond_1

    .line 413
    invoke-direct {p0}, Lcom/android/camera/WatermarkGenerator;->createRightPreviewBitmap()Landroid/graphics/Bitmap;

    move-result-object v0

    .line 415
    :cond_1
    new-instance p0, Ljava/util/ArrayList;

    const/4 p2, 0x2

    invoke-direct {p0, p2}, Ljava/util/ArrayList;-><init>(I)V

    if-eqz p1, :cond_2

    .line 417
    invoke-virtual {p0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_2
    if-eqz v0, :cond_3

    .line 420
    invoke-virtual {p0, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_3
    return-object p0
.end method

.method public setSignText(Ljava/lang/String;)V
    .locals 1

    .line 426
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    .line 427
    iput-object p1, p0, Lcom/android/camera/WatermarkGenerator;->mSignText:Ljava/lang/String;

    .line 428
    iget-boolean v0, p0, Lcom/android/camera/WatermarkGenerator;->mIsSignatureOn:Z

    if-eqz v0, :cond_0

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    iput-boolean p1, p0, Lcom/android/camera/WatermarkGenerator;->mIsSignPresent:Z

    return-void
.end method

.method public setSignatureOn(Z)V
    .locals 0

    .line 432
    iput-boolean p1, p0, Lcom/android/camera/WatermarkGenerator;->mIsSignatureOn:Z

    if-eqz p1, :cond_0

    .line 433
    iget-object p1, p0, Lcom/android/camera/WatermarkGenerator;->mSignText:Ljava/lang/String;

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    iput-boolean p1, p0, Lcom/android/camera/WatermarkGenerator;->mIsSignPresent:Z

    return-void
.end method

.method public setTimestampOn(Z)V
    .locals 0

    .line 437
    iput-boolean p1, p0, Lcom/android/camera/WatermarkGenerator;->mIsTimestampOn:Z

    return-void
.end method

.method public unload()V
    .locals 1

    .line 441
    iget-object v0, p0, Lcom/android/camera/WatermarkGenerator;->mLeftSignTemplate:Landroid/graphics/Bitmap;

    invoke-static {v0}, Lcom/android/camera/WatermarkGenerator;->releaseBitmap(Landroid/graphics/Bitmap;)V

    .line 442
    iget-object v0, p0, Lcom/android/camera/WatermarkGenerator;->mLogoBitmap:Landroid/graphics/Bitmap;

    invoke-static {v0}, Lcom/android/camera/WatermarkGenerator;->releaseBitmap(Landroid/graphics/Bitmap;)V

    .line 443
    iget-object v0, p0, Lcom/android/camera/WatermarkGenerator;->mRightPreviewTemplate:Landroid/graphics/Bitmap;

    invoke-static {v0}, Lcom/android/camera/WatermarkGenerator;->releaseBitmap(Landroid/graphics/Bitmap;)V

    .line 444
    iget-object v0, p0, Lcom/android/camera/WatermarkGenerator;->mLeftPreviewTemplate:Landroid/graphics/Bitmap;

    invoke-static {v0}, Lcom/android/camera/WatermarkGenerator;->releaseBitmap(Landroid/graphics/Bitmap;)V

    .line 445
    iget-object p0, p0, Lcom/android/camera/WatermarkGenerator;->mTimestampTemplate:Landroid/graphics/Bitmap;

    invoke-static {p0}, Lcom/android/camera/WatermarkGenerator;->releaseBitmap(Landroid/graphics/Bitmap;)V

    return-void
.end method
