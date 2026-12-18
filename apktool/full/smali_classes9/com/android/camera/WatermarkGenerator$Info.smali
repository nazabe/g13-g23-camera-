.class public Lcom/android/camera/WatermarkGenerator$Info;
.super Ljava/lang/Object;
.source "WatermarkGenerator.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/camera/WatermarkGenerator;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Info"
.end annotation


# instance fields
.field baseWmSize:Landroid/util/Size;

.field density:F

.field layoutDirection:Ljava/lang/String;

.field screenHeight:I

.field screenRatio:F

.field screenWidth:I


# direct methods
.method constructor <init>(Landroid/util/Size;)V
    .locals 6

    .line 457
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 452
    invoke-static {v0}, Lcom/android/camera/WatermarkGenerator;->getLayoutDirection(Z)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/android/camera/WatermarkGenerator$Info;->layoutDirection:Ljava/lang/String;

    .line 458
    sget-object v0, Lcom/android/camera/Util;->mGlobalContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    .line 459
    iget v1, v0, Landroid/util/DisplayMetrics;->density:F

    iput v1, p0, Lcom/android/camera/WatermarkGenerator$Info;->density:F

    .line 460
    iget v1, v0, Landroid/util/DisplayMetrics;->widthPixels:I

    iget v2, v0, Landroid/util/DisplayMetrics;->heightPixels:I

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v1

    iput v1, p0, Lcom/android/camera/WatermarkGenerator$Info;->screenWidth:I

    .line 461
    iget v1, v0, Landroid/util/DisplayMetrics;->widthPixels:I

    iget v0, v0, Landroid/util/DisplayMetrics;->heightPixels:I

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    .line 462
    iput v0, p0, Lcom/android/camera/WatermarkGenerator$Info;->screenHeight:I

    .line 463
    iget v1, p0, Lcom/android/camera/WatermarkGenerator$Info;->screenWidth:I

    int-to-float v1, v1

    const/high16 v2, 0x3f800000    # 1.0f

    mul-float/2addr v1, v2

    int-to-float v0, v0

    div-float/2addr v1, v0

    iput v1, p0, Lcom/android/camera/WatermarkGenerator$Info;->screenRatio:F

    .line 464
    invoke-static {p1}, Lcom/android/camera/WatermarkGenerator;->convertToPortraitSize(Landroid/util/Size;)Landroid/util/Size;

    move-result-object p1

    .line 465
    invoke-virtual {p1}, Landroid/util/Size;->getWidth()I

    move-result v0

    int-to-float v0, v0

    .line 466
    iget v1, p0, Lcom/android/camera/WatermarkGenerator$Info;->screenHeight:I

    int-to-float v1, v1

    mul-float/2addr v1, v2

    invoke-virtual {p1}, Landroid/util/Size;->getHeight()I

    move-result v3

    int-to-float v3, v3

    div-float/2addr v1, v3

    .line 467
    new-instance v3, Landroid/util/Size;

    invoke-virtual {p1}, Landroid/util/Size;->getHeight()I

    move-result v4

    int-to-float v4, v4

    iget v5, p0, Lcom/android/camera/WatermarkGenerator$Info;->screenWidth:I

    int-to-float v5, v5

    mul-float/2addr v5, v2

    invoke-virtual {p1}, Landroid/util/Size;->getWidth()I

    move-result p1

    int-to-float p1, p1

    div-float/2addr v5, p1

    mul-float/2addr v4, v5

    const p1, 0x3f0ccccd    # 0.55f

    mul-float/2addr v4, p1

    sget v2, Lcom/android/camera/WatermarkGenerator;->AREA_RATIO:F

    mul-float/2addr v4, v2

    float-to-int v4, v4

    mul-float/2addr v0, v1

    mul-float/2addr v0, p1

    div-float/2addr v0, v2

    float-to-int p1, v0

    invoke-direct {v3, v4, p1}, Landroid/util/Size;-><init>(II)V

    iput-object v3, p0, Lcom/android/camera/WatermarkGenerator$Info;->baseWmSize:Landroid/util/Size;

    return-void
.end method
