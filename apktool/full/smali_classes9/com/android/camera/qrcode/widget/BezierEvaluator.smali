.class public Lcom/android/camera/qrcode/widget/BezierEvaluator;
.super Ljava/lang/Object;
.source "BezierEvaluator.java"

# interfaces
.implements Landroid/animation/TypeEvaluator;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Landroid/animation/TypeEvaluator<",
        "Landroid/graphics/PointF;",
        ">;"
    }
.end annotation


# instance fields
.field private controllerValue:Landroid/graphics/PointF;


# direct methods
.method public constructor <init>(Landroid/graphics/PointF;)V
    .locals 0

    .line 9
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 10
    iput-object p1, p0, Lcom/android/camera/qrcode/widget/BezierEvaluator;->controllerValue:Landroid/graphics/PointF;

    return-void
.end method


# virtual methods
.method public evaluate(FLandroid/graphics/PointF;Landroid/graphics/PointF;)Landroid/graphics/PointF;
    .locals 4

    const/high16 v0, 0x3f800000    # 1.0f

    sub-float/2addr v0, p1

    mul-float v1, v0, v0

    .line 15
    iget v2, p2, Landroid/graphics/PointF;->x:F

    mul-float/2addr v2, v1

    const/high16 v3, 0x40000000    # 2.0f

    mul-float/2addr v0, v3

    mul-float/2addr v0, p1

    iget-object p0, p0, Lcom/android/camera/qrcode/widget/BezierEvaluator;->controllerValue:Landroid/graphics/PointF;

    iget v3, p0, Landroid/graphics/PointF;->x:F

    mul-float/2addr v3, v0

    add-float/2addr v2, v3

    mul-float/2addr p1, p1

    iget v3, p3, Landroid/graphics/PointF;->x:F

    mul-float/2addr v3, p1

    add-float/2addr v2, v3

    .line 16
    iget p2, p2, Landroid/graphics/PointF;->y:F

    mul-float/2addr v1, p2

    iget p0, p0, Landroid/graphics/PointF;->y:F

    mul-float/2addr v0, p0

    add-float/2addr v1, v0

    iget p0, p3, Landroid/graphics/PointF;->y:F

    mul-float/2addr p1, p0

    add-float/2addr v1, p1

    .line 17
    new-instance p0, Landroid/graphics/PointF;

    invoke-direct {p0, v2, v1}, Landroid/graphics/PointF;-><init>(FF)V

    return-object p0
.end method

.method public bridge synthetic evaluate(FLjava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 6
    check-cast p2, Landroid/graphics/PointF;

    check-cast p3, Landroid/graphics/PointF;

    invoke-virtual {p0, p1, p2, p3}, Lcom/android/camera/qrcode/widget/BezierEvaluator;->evaluate(FLandroid/graphics/PointF;Landroid/graphics/PointF;)Landroid/graphics/PointF;

    move-result-object p0

    return-object p0
.end method
