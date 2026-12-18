.class public Lcom/android/camera/ui/KmTextureView;
.super Landroid/view/TextureView;
.source "KmTextureView.java"


# static fields
.field private static final ASPECT_TOLERANCE:D = 0.03

.field private static final RATIOS:[D


# instance fields
.field private mAspectRatio:D

.field private mPreviewHeight:I

.field private mPreviewWidth:I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const/4 v0, 0x4

    new-array v0, v0, [D

    .line 60
    fill-array-data v0, :array_0

    sput-object v0, Lcom/android/camera/ui/KmTextureView;->RATIOS:[D

    return-void

    nop

    :array_0
    .array-data 8
        0x3ff55532617c1bdaL    # 1.3333
        0x3ff8000000000000L    # 1.5
        0x3ffaaacd9e83e426L    # 1.6667
        0x3ffc71de69ad42c4L    # 1.7778
    .end array-data
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    .line 80
    invoke-direct {p0, p1, p2}, Landroid/view/TextureView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const-wide/16 p1, 0x0

    .line 61
    iput-wide p1, p0, Lcom/android/camera/ui/KmTextureView;->mAspectRatio:D

    const/4 p1, 0x0

    .line 62
    iput p1, p0, Lcom/android/camera/ui/KmTextureView;->mPreviewWidth:I

    .line 63
    iput p1, p0, Lcom/android/camera/ui/KmTextureView;->mPreviewHeight:I

    return-void
.end method

.method private static findFullscreenRatio(Landroid/content/Context;)D
    .locals 9

    const-string v0, "window"

    .line 147
    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/view/WindowManager;

    .line 148
    invoke-interface {p0}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object p0

    .line 149
    new-instance v0, Landroid/graphics/Point;

    invoke-direct {v0}, Landroid/graphics/Point;-><init>()V

    .line 150
    invoke-virtual {p0, v0}, Landroid/view/Display;->getRealSize(Landroid/graphics/Point;)V

    .line 153
    iget p0, v0, Landroid/graphics/Point;->x:I

    iget v0, v0, Landroid/graphics/Point;->y:I

    if-le p0, v0, :cond_0

    int-to-double v1, p0

    int-to-double v3, v0

    div-double/2addr v1, v3

    goto :goto_0

    :cond_0
    int-to-double v0, v0

    int-to-double v2, p0

    div-double v1, v0, v2

    :goto_0
    const-wide v3, 0x3ff5555555555555L    # 1.3333333333333333

    const/4 p0, 0x0

    .line 158
    :goto_1
    sget-object v0, Lcom/android/camera/ui/KmTextureView;->RATIOS:[D

    array-length v5, v0

    if-ge p0, v5, :cond_2

    .line 159
    aget-wide v5, v0, p0

    sub-double/2addr v5, v1

    invoke-static {v5, v6}, Ljava/lang/Math;->abs(D)D

    move-result-wide v5

    sub-double v7, v1, v3

    invoke-static {v7, v8}, Ljava/lang/Math;->abs(D)D

    move-result-wide v7

    cmpg-double v5, v5, v7

    if-gez v5, :cond_1

    .line 160
    aget-wide v3, v0, p0

    :cond_1
    add-int/lit8 p0, p0, 0x1

    goto :goto_1

    :cond_2
    return-wide v3
.end method


# virtual methods
.method protected onMeasure(II)V
    .locals 13

    .line 98
    invoke-super {p0, p1, p2}, Landroid/view/TextureView;->onMeasure(II)V

    .line 99
    invoke-virtual {p0, p1, p2}, Landroid/view/TextureView;->setMeasuredDimension(II)V

    .line 100
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onMeasure w:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " h:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "KmTextureView"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 101
    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result p1

    .line 102
    invoke-static {p2}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result p2

    if-le p1, p2, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    if-eqz v0, :cond_1

    move v2, p1

    goto :goto_1

    :cond_1
    move v2, p2

    :goto_1
    if-eqz v0, :cond_2

    move p1, p2

    .line 106
    :cond_2
    iget-wide v3, p0, Lcom/android/camera/ui/KmTextureView;->mAspectRatio:D

    const-wide/16 v5, 0x0

    cmpl-double p2, v3, v5

    if-lez p2, :cond_6

    .line 107
    invoke-virtual {p0}, Landroid/view/TextureView;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-static {p2}, Lcom/android/camera/ui/KmTextureView;->findFullscreenRatio(Landroid/content/Context;)D

    move-result-wide v3

    .line 108
    iget-wide v5, p0, Lcom/android/camera/ui/KmTextureView;->mAspectRatio:D

    sub-double/2addr v5, v3

    invoke-static {v5, v6}, Ljava/lang/Math;->abs(D)D

    move-result-wide v3

    const-wide v5, 0x3f9eb851eb851eb8L    # 0.03

    cmpg-double p2, v3, v5

    const/high16 v3, 0x40000000    # 2.0f

    if-gtz p2, :cond_4

    int-to-double v4, v2

    int-to-double v6, p1

    .line 110
    iget-wide v8, p0, Lcom/android/camera/ui/KmTextureView;->mAspectRatio:D

    mul-double v10, v6, v8

    cmpg-double p2, v4, v10

    if-gez p2, :cond_3

    mul-double/2addr v6, v8

    double-to-float p2, v6

    div-float/2addr p2, v3

    .line 111
    invoke-static {p2}, Ljava/lang/Math;->round(F)I

    move-result p2

    goto :goto_2

    :cond_3
    div-double/2addr v4, v8

    double-to-float p1, v4

    div-float/2addr p1, v3

    .line 113
    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    goto :goto_3

    :cond_4
    int-to-double v4, v2

    int-to-double v6, p1

    .line 117
    iget-wide v8, p0, Lcom/android/camera/ui/KmTextureView;->mAspectRatio:D

    mul-double v10, v6, v8

    cmpl-double p2, v4, v10

    if-lez p2, :cond_5

    mul-double/2addr v6, v8

    double-to-float p2, v6

    div-float/2addr p2, v3

    .line 118
    invoke-static {p2}, Ljava/lang/Math;->round(F)I

    move-result p2

    :goto_2
    mul-int/lit8 v2, p2, 0x2

    goto :goto_4

    :cond_5
    div-double/2addr v4, v8

    double-to-float p1, v4

    div-float/2addr p1, v3

    .line 120
    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    :goto_3
    mul-int/lit8 p1, p1, 0x2

    :cond_6
    :goto_4
    if-eqz v0, :cond_7

    move v12, v2

    move v2, p1

    move p1, v12

    .line 133
    :cond_7
    invoke-virtual {p0}, Landroid/view/TextureView;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-virtual {p2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    invoke-virtual {p2}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object p2

    iget p2, p2, Landroid/content/res/Configuration;->orientation:I

    .line 141
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "onMeasure previewWidth:"

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " previewHeight:"

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {v1, p2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 142
    invoke-virtual {p0, p1, v2}, Landroid/view/TextureView;->setMeasuredDimension(II)V

    return-void
.end method

.method public setAspectRatio(D)V
    .locals 2

    .line 90
    iget-wide v0, p0, Lcom/android/camera/ui/KmTextureView;->mAspectRatio:D

    cmpl-double v0, v0, p1

    if-eqz v0, :cond_0

    .line 91
    iput-wide p1, p0, Lcom/android/camera/ui/KmTextureView;->mAspectRatio:D

    .line 92
    invoke-virtual {p0}, Landroid/view/TextureView;->requestLayout()V

    :cond_0
    return-void
.end method
