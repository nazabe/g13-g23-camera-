.class public Lcom/morphoinc/app/panoramagp31/direction/LeftDirectionFunction;
.super Lcom/morphoinc/app/panoramagp31/direction/DirectionFunction;
.source "LeftDirectionFunction.java"


# direct methods
.method public constructor <init>(IIIIII)V
    .locals 0

    .line 11
    invoke-direct/range {p0 .. p6}, Lcom/morphoinc/app/panoramagp31/direction/DirectionFunction;-><init>(IIIIII)V

    const/4 p1, 0x0

    .line 12
    iput p1, p0, Lcom/morphoinc/app/panoramagp31/direction/DirectionFunction;->direction:I

    return-void
.end method


# virtual methods
.method public enabled()Z
    .locals 0

    .line 0
    const/4 p0, 0x1

    return p0
.end method

.method public getPreviewSize()Landroid/util/Size;
    .locals 0

    .line 17
    invoke-virtual {p0}, Lcom/morphoinc/app/panoramagp31/direction/DirectionFunction;->getHorizontalPreviewSize()Landroid/util/Size;

    move-result-object p0

    return-object p0
.end method
