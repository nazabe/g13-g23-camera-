.class public Lcom/android/camera/ui/PreviewLineView;
.super Landroid/view/View;
.source "PreviewLineView.java"


# static fields
.field private static final STATS_SIZE:I = 0x100

.field private static final TAG:Ljava/lang/String; = "CAM_PreviewLineView"


# instance fields
.field private context:Landroid/content/Context;

.field currentLineMode:Ljava/lang/String;

.field private mActivity:Lcom/android/camera/CameraActivity;

.field private mDisplaytoffsetRatio:F

.field private mGraphHeight:F

.field private mGraphWidth:F

.field private mMarginBottom:F

.field private mMarginTop:F

.field private mOrientation:I

.field private mPaint:Landroid/graphics/Paint;

.field private mPaintRect:Landroid/graphics/Paint;

.field private mScale:F

.field private mWindowHeight:F

.field private mWindowWidth:F

.field private scaled:F


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    .line 38
    invoke-direct {p0, p1, p2}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 19
    new-instance p2, Landroid/graphics/Paint;

    invoke-direct {p2}, Landroid/graphics/Paint;-><init>()V

    iput-object p2, p0, Lcom/android/camera/ui/PreviewLineView;->mPaint:Landroid/graphics/Paint;

    .line 20
    new-instance p2, Landroid/graphics/Paint;

    invoke-direct {p2}, Landroid/graphics/Paint;-><init>()V

    iput-object p2, p0, Lcom/android/camera/ui/PreviewLineView;->mPaintRect:Landroid/graphics/Paint;

    const/high16 p2, 0x40400000    # 3.0f

    .line 21
    iput p2, p0, Lcom/android/camera/ui/PreviewLineView;->mScale:F

    const/high16 p2, 0x3f000000    # 0.5f

    .line 23
    iput p2, p0, Lcom/android/camera/ui/PreviewLineView;->mDisplaytoffsetRatio:F

    const-string p2, "none"

    .line 34
    iput-object p2, p0, Lcom/android/camera/ui/PreviewLineView;->currentLineMode:Ljava/lang/String;

    .line 39
    iput-object p1, p0, Lcom/android/camera/ui/PreviewLineView;->context:Landroid/content/Context;

    .line 40
    iget-object p1, p0, Lcom/android/camera/ui/PreviewLineView;->mPaint:Landroid/graphics/Paint;

    const/4 p2, 0x1

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setFlags(I)V

    .line 41
    iget-object p1, p0, Lcom/android/camera/ui/PreviewLineView;->mPaintRect:Landroid/graphics/Paint;

    const/4 p2, -0x1

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setColor(I)V

    .line 42
    iget-object p0, p0, Lcom/android/camera/ui/PreviewLineView;->mPaintRect:Landroid/graphics/Paint;

    sget-object p1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {p0, p1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    return-void
.end method


# virtual methods
.method public PreviewChanged()V
    .locals 0

    .line 111
    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    return-void
.end method

.method public PreviewChanged(I)V
    .locals 2

    .line 106
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "PreviewChanged rotation = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "CAM_PreviewLineView"

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 107
    iput p1, p0, Lcom/android/camera/ui/PreviewLineView;->mOrientation:I

    .line 108
    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    return-void
.end method

.method public PreviewChanged(IIII)V
    .locals 0

    int-to-float p1, p1

    .line 114
    iput p1, p0, Lcom/android/camera/ui/PreviewLineView;->mMarginTop:F

    int-to-float p1, p2

    .line 115
    iput p1, p0, Lcom/android/camera/ui/PreviewLineView;->mMarginBottom:F

    int-to-float p1, p3

    .line 116
    iput p1, p0, Lcom/android/camera/ui/PreviewLineView;->mWindowWidth:F

    int-to-float p1, p4

    .line 117
    iput p1, p0, Lcom/android/camera/ui/PreviewLineView;->mWindowHeight:F

    .line 118
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "mMarginTop = "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p2, p0, Lcom/android/camera/ui/PreviewLineView;->mMarginTop:F

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string p2, ";mMarginBottom = "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p2, p0, Lcom/android/camera/ui/PreviewLineView;->mMarginBottom:F

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string p2, ";mWindowWidth = "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p2, p0, Lcom/android/camera/ui/PreviewLineView;->mWindowWidth:F

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string p2, ";mWindowHeight = "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p2, p0, Lcom/android/camera/ui/PreviewLineView;->mWindowHeight:F

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "CAM_PreviewLineView"

    invoke-static {p2, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 119
    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 19

    move-object/from16 v0, p0

    .line 52
    iget-object v7, v0, Lcom/android/camera/ui/PreviewLineView;->mPaint:Landroid/graphics/Paint;

    .line 53
    iget v8, v0, Lcom/android/camera/ui/PreviewLineView;->mGraphHeight:F

    .line 54
    iget v9, v0, Lcom/android/camera/ui/PreviewLineView;->mGraphWidth:F

    .line 55
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v1

    const-string v2, "pref_camera2_grid_key"

    invoke-virtual {v1, v2}, Lcom/android/camera/SettingsManager;->getValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/android/camera/ui/PreviewLineView;->currentLineMode:Ljava/lang/String;

    .line 56
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v1

    const-string v2, "pref_camera2_dualview_layoutswap_key"

    invoke-virtual {v1, v2}, Lcom/android/camera/SettingsManager;->getValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    .line 57
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v1

    const-string v2, "pref_camera2_dualview_pipswap_key"

    invoke-virtual {v1, v2}, Lcom/android/camera/SettingsManager;->getValue(Ljava/lang/String;)Ljava/lang/String;

    .line 59
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "graphheight = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v2, ";graphwidth = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v9}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v2, ";currentLineMode = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, v0, Lcom/android/camera/ui/PreviewLineView;->currentLineMode:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "CAM_PreviewLineView"

    invoke-static {v2, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v1, -0x1

    .line 60
    invoke-virtual {v7, v1}, Landroid/graphics/Paint;->setColor(I)V

    const/high16 v1, 0x40200000    # 2.5f

    .line 61
    invoke-virtual {v7, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    const/16 v1, 0x64

    .line 62
    invoke-virtual {v7, v1}, Landroid/graphics/Paint;->setAlpha(I)V

    const-string v1, "on"

    .line 63
    iget-object v2, v0, Lcom/android/camera/ui/PreviewLineView;->currentLineMode:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_6

    .line 64
    iget v1, v0, Lcom/android/camera/ui/PreviewLineView;->mOrientation:I

    const/high16 v11, 0x40400000    # 3.0f

    const/4 v12, 0x2

    const/high16 v13, 0x40000000    # 2.0f

    const/4 v14, 0x1

    if-eqz v1, :cond_2

    const/16 v2, 0x5a

    if-eq v1, v2, :cond_2

    const/16 v2, 0xb4

    if-eq v1, v2, :cond_0

    const/16 v2, 0x10e

    if-eq v1, v2, :cond_0

    goto/16 :goto_5

    :cond_0
    move v10, v14

    :goto_0
    const/high16 v15, 0x3f800000    # 1.0f

    if-gt v10, v12, :cond_1

    .line 89
    iget v1, v0, Lcom/android/camera/ui/PreviewLineView;->mDisplaytoffsetRatio:F

    add-float v2, v1, v15

    iget v3, v0, Lcom/android/camera/ui/PreviewLineView;->mWindowWidth:F

    sub-float/2addr v3, v9

    div-float/2addr v3, v13

    mul-float/2addr v2, v3

    div-float v3, v8, v11

    int-to-float v4, v10

    mul-float/2addr v3, v4

    add-float/2addr v1, v15

    .line 90
    iget v4, v0, Lcom/android/camera/ui/PreviewLineView;->mWindowHeight:F

    sub-float/2addr v4, v8

    mul-float/2addr v1, v4

    div-float/2addr v1, v13

    add-float v5, v3, v1

    add-float v4, v2, v9

    move-object/from16 v1, p1

    move v3, v5

    move-object v6, v7

    .line 91
    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    add-int/lit8 v10, v10, 0x1

    goto :goto_0

    :cond_1
    :goto_1
    if-gt v14, v12, :cond_6

    div-float v1, v9, v11

    int-to-float v2, v14

    mul-float/2addr v1, v2

    .line 94
    iget v2, v0, Lcom/android/camera/ui/PreviewLineView;->mDisplaytoffsetRatio:F

    add-float v3, v2, v15

    iget v4, v0, Lcom/android/camera/ui/PreviewLineView;->mWindowWidth:F

    sub-float/2addr v4, v9

    div-float/2addr v4, v13

    mul-float/2addr v3, v4

    add-float v4, v1, v3

    add-float v1, v2, v15

    .line 95
    iget v3, v0, Lcom/android/camera/ui/PreviewLineView;->mWindowHeight:F

    sub-float v5, v3, v8

    mul-float/2addr v1, v5

    div-float v5, v1, v13

    add-float v1, v3, v8

    div-float/2addr v1, v13

    sub-float/2addr v3, v8

    mul-float/2addr v2, v3

    div-float/2addr v2, v13

    add-float v6, v1, v2

    move-object/from16 v1, p1

    move v2, v4

    move v3, v5

    move v5, v6

    move-object v6, v7

    .line 97
    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    add-int/lit8 v14, v14, 0x1

    goto :goto_1

    :cond_2
    move v15, v14

    :goto_2
    if-gt v15, v12, :cond_5

    .line 68
    iget v1, v0, Lcom/android/camera/ui/PreviewLineView;->mWindowWidth:F

    sub-float/2addr v1, v9

    div-float v16, v1, v13

    div-float v1, v8, v11

    int-to-float v6, v15

    mul-float/2addr v1, v6

    .line 69
    iget v2, v0, Lcom/android/camera/ui/PreviewLineView;->mMarginTop:F

    add-float v5, v1, v2

    add-float v17, v16, v9

    move-object/from16 v1, p1

    move/from16 v2, v16

    move v3, v5

    move/from16 v4, v17

    move/from16 v18, v6

    move-object v6, v7

    .line 70
    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 71
    iget-object v1, v0, Lcom/android/camera/ui/PreviewLineView;->context:Landroid/content/Context;

    check-cast v1, Lcom/android/camera/CameraActivity;

    invoke-virtual {v1}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result v1

    const/16 v2, 0x15

    if-ne v1, v2, :cond_4

    const-string v1, "SS"

    .line 72
    invoke-virtual {v10, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_4

    const/high16 v1, 0x40c00000    # 6.0f

    div-float v1, v8, v1

    mul-float v6, v1, v18

    .line 73
    iget v2, v0, Lcom/android/camera/ui/PreviewLineView;->mMarginTop:F

    add-float/2addr v6, v2

    if-ne v15, v12, :cond_3

    const/high16 v3, 0x40a00000    # 5.0f

    mul-float/2addr v1, v3

    add-float/2addr v1, v2

    move v5, v1

    goto :goto_3

    :cond_3
    move v5, v6

    :goto_3
    move-object/from16 v1, p1

    move/from16 v2, v16

    move v3, v5

    move/from16 v4, v17

    move-object v6, v7

    .line 75
    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    :cond_4
    add-int/lit8 v15, v15, 0x1

    goto :goto_2

    :cond_5
    :goto_4
    if-gt v14, v12, :cond_6

    div-float v1, v9, v11

    int-to-float v2, v14

    mul-float/2addr v1, v2

    .line 79
    iget v2, v0, Lcom/android/camera/ui/PreviewLineView;->mWindowWidth:F

    sub-float/2addr v2, v9

    div-float/2addr v2, v13

    add-float v4, v1, v2

    .line 80
    iget v3, v0, Lcom/android/camera/ui/PreviewLineView;->mMarginTop:F

    add-float v5, v3, v8

    move-object/from16 v1, p1

    move v2, v4

    move-object v6, v7

    .line 82
    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    add-int/lit8 v14, v14, 0x1

    goto :goto_4

    .line 103
    :cond_6
    :goto_5
    invoke-super/range {p0 .. p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    return-void
.end method

.method protected onSizeChanged(IIII)V
    .locals 0

    .line 47
    invoke-super {p0, p1, p2, p3, p4}, Landroid/view/View;->onSizeChanged(IIII)V

    return-void
.end method

.method public setPhotoModuleObject(FLjava/lang/String;FF)V
    .locals 2

    .line 123
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "graphWidth = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v1, ";graphHeight = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p4}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "CAM_PreviewLineView"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 124
    iput p1, p0, Lcom/android/camera/ui/PreviewLineView;->mDisplaytoffsetRatio:F

    .line 125
    iput-object p2, p0, Lcom/android/camera/ui/PreviewLineView;->currentLineMode:Ljava/lang/String;

    .line 126
    iput p3, p0, Lcom/android/camera/ui/PreviewLineView;->mGraphWidth:F

    .line 127
    iput p4, p0, Lcom/android/camera/ui/PreviewLineView;->mGraphHeight:F

    return-void
.end method
