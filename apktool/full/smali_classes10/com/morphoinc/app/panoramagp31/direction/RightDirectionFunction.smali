.class public Lcom/morphoinc/app/panoramagp31/direction/RightDirectionFunction;
.super Lcom/morphoinc/app/panoramagp31/direction/DirectionFunction;
.source "RightDirectionFunction.java"


# direct methods
.method public constructor <init>(IIIIII)V
    .locals 0

    .line 12
    invoke-direct/range {p0 .. p6}, Lcom/morphoinc/app/panoramagp31/direction/DirectionFunction;-><init>(IIIIII)V

    const/4 p1, 0x1

    .line 13
    iput p1, p0, Lcom/morphoinc/app/panoramagp31/direction/DirectionFunction;->direction:I

    .line 14
    new-instance p0, Ljava/lang/Exception;

    invoke-direct {p0}, Ljava/lang/Exception;-><init>()V

    const-string p1, "yyyy"

    const-string p2, "RightDirectionFunction"

    invoke-static {p1, p2, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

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

    .line 19
    invoke-virtual {p0}, Lcom/morphoinc/app/panoramagp31/direction/DirectionFunction;->getHorizontalPreviewSize()Landroid/util/Size;

    move-result-object p0

    return-object p0
.end method
