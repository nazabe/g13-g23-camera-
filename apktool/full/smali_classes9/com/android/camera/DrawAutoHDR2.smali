.class Lcom/android/camera/DrawAutoHDR2;
.super Landroid/view/View;
.source "CaptureModule.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "AutoHdrView"


# instance fields
.field private mCaptureModule:Lcom/android/camera/CaptureModule;


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    .line 12903
    invoke-direct {p0, p1, p2}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method


# virtual methods
.method public AutoHDR()V
    .locals 0

    .line 12929
    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 3

    .line 12908
    iget-object v0, p0, Lcom/android/camera/DrawAutoHDR2;->mCaptureModule:Lcom/android/camera/CaptureModule;

    if-nez v0, :cond_0

    return-void

    .line 12910
    :cond_0
    iget-boolean v0, v0, Lcom/android/camera/CaptureModule;->mAutoHdrEnable:Z

    if-eqz v0, :cond_1

    .line 12911
    new-instance p0, Landroid/graphics/Paint;

    invoke-direct {p0}, Landroid/graphics/Paint;-><init>()V

    const/4 v0, -0x1

    .line 12912
    invoke-virtual {p0, v0}, Landroid/graphics/Paint;->setColor(I)V

    const/4 v0, 0x0

    .line 12913
    invoke-virtual {p0, v0}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 12914
    invoke-virtual {p1, p0}, Landroid/graphics/Canvas;->drawPaint(Landroid/graphics/Paint;)V

    .line 12915
    sget-object v0, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {p0, v0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    const v0, -0xff01

    .line 12916
    invoke-virtual {p0, v0}, Landroid/graphics/Paint;->setColor(I)V

    const/high16 v0, 0x3f800000    # 1.0f

    .line 12917
    invoke-virtual {p0, v0}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    const/high16 v0, 0x42000000    # 32.0f

    .line 12918
    invoke-virtual {p0, v0}, Landroid/graphics/Paint;->setTextSize(F)V

    const/16 v0, 0xff

    .line 12919
    invoke-virtual {p0, v0}, Landroid/graphics/Paint;->setAlpha(I)V

    const/high16 v0, 0x43480000    # 200.0f

    const/high16 v1, 0x42c80000    # 100.0f

    const-string v2, "HDR On"

    .line 12920
    invoke-virtual {p1, v2, v0, v1, p0}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    return-void

    .line 12923
    :cond_1
    invoke-super {p0, p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    return-void
.end method

.method public setCaptureModuleObject(Lcom/android/camera/CaptureModule;)V
    .locals 0

    .line 12933
    iput-object p1, p0, Lcom/android/camera/DrawAutoHDR2;->mCaptureModule:Lcom/android/camera/CaptureModule;

    return-void
.end method
