.class public Lcom/morphoinc/app/panoramagp31/direction/DirectionFunction;
.super Ljava/lang/Object;
.source "DirectionFunction.java"


# static fields
.field public static final DIRECTION_DOWN:I = 0x3

.field public static final DIRECTION_LEFT:I = 0x0

.field public static final DIRECTION_NONE:I = -0x1

.field public static final DIRECTION_RIGHT:I = 0x1

.field public static final DIRECTION_UP:I = 0x2

.field public static final ERROR_NO_EFFECTIVE_PIXEL:I = -0x1

.field public static final ERROR_OVER_SWING:I = -0x2

.field public static final SUCCEEDED:I


# instance fields
.field final angle:I

.field public direction:I

.field final inputHeight:I

.field final inputWidth:I

.field final maxHeight:I

.field final maxWidth:I

.field private requestQuitFlag:Z

.field private final scale:I


# direct methods
.method public constructor <init>(IIIIII)V
    .locals 3

    .line 36
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, -0x1

    .line 104
    iput v0, p0, Lcom/morphoinc/app/panoramagp31/direction/DirectionFunction;->direction:I

    .line 37
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "inputWidth-->"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "yyyy"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 38
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "inputHeight-->"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 39
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "maxWidth-->"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 40
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "maxHeight-->"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 41
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "this-->"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 42
    iput p1, p0, Lcom/morphoinc/app/panoramagp31/direction/DirectionFunction;->inputWidth:I

    .line 43
    iput p2, p0, Lcom/morphoinc/app/panoramagp31/direction/DirectionFunction;->inputHeight:I

    .line 44
    iput p5, p0, Lcom/morphoinc/app/panoramagp31/direction/DirectionFunction;->scale:I

    .line 45
    iput p6, p0, Lcom/morphoinc/app/panoramagp31/direction/DirectionFunction;->angle:I

    .line 46
    iput p3, p0, Lcom/morphoinc/app/panoramagp31/direction/DirectionFunction;->maxWidth:I

    .line 47
    iput p4, p0, Lcom/morphoinc/app/panoramagp31/direction/DirectionFunction;->maxHeight:I

    const/4 p1, 0x0

    .line 48
    iput-boolean p1, p0, Lcom/morphoinc/app/panoramagp31/direction/DirectionFunction;->requestQuitFlag:Z

    return-void
.end method


# virtual methods
.method public enabled()Z
    .locals 0

    .line 0
    const/4 p0, 0x0

    return p0
.end method

.method public getDirection()I
    .locals 0

    .line 106
    iget p0, p0, Lcom/morphoinc/app/panoramagp31/direction/DirectionFunction;->direction:I

    return p0
.end method

.method public getHorizontalPreviewSize()Landroid/util/Size;
    .locals 4

    .line 70
    iget v0, p0, Lcom/morphoinc/app/panoramagp31/direction/DirectionFunction;->maxWidth:I

    iget v1, p0, Lcom/morphoinc/app/panoramagp31/direction/DirectionFunction;->scale:I

    add-int/2addr v0, v1

    add-int/lit8 v0, v0, -0x1

    div-int/2addr v0, v1

    .line 72
    iget v2, p0, Lcom/morphoinc/app/panoramagp31/direction/DirectionFunction;->angle:I

    const/16 v3, 0x5a

    if-eq v3, v2, :cond_1

    const/16 v3, 0x10e

    if-ne v3, v2, :cond_0

    goto :goto_0

    .line 75
    :cond_0
    iget p0, p0, Lcom/morphoinc/app/panoramagp31/direction/DirectionFunction;->inputHeight:I

    add-int/2addr p0, v1

    add-int/lit8 p0, p0, -0x1

    div-int/2addr p0, v1

    goto :goto_1

    .line 73
    :cond_1
    :goto_0
    iget p0, p0, Lcom/morphoinc/app/panoramagp31/direction/DirectionFunction;->inputWidth:I

    add-int/2addr p0, v1

    add-int/lit8 p0, p0, -0x1

    div-int/2addr p0, v1

    :goto_1
    and-int/lit8 v0, v0, -0x2

    and-int/lit8 p0, p0, -0x2

    .line 80
    new-instance v1, Landroid/util/Size;

    invoke-direct {v1, v0, p0}, Landroid/util/Size;-><init>(II)V

    return-object v1
.end method

.method public getPreviewSize()Landroid/util/Size;
    .locals 2

    .line 52
    new-instance v0, Landroid/util/Size;

    iget v1, p0, Lcom/morphoinc/app/panoramagp31/direction/DirectionFunction;->inputWidth:I

    iget p0, p0, Lcom/morphoinc/app/panoramagp31/direction/DirectionFunction;->inputHeight:I

    invoke-direct {v0, v1, p0}, Landroid/util/Size;-><init>(II)V

    return-object v0
.end method

.method public getScale()I
    .locals 0

    .line 16
    iget p0, p0, Lcom/morphoinc/app/panoramagp31/direction/DirectionFunction;->scale:I

    return p0
.end method

.method public getVerticalPreviewSize()Landroid/util/Size;
    .locals 4

    .line 57
    iget v0, p0, Lcom/morphoinc/app/panoramagp31/direction/DirectionFunction;->maxHeight:I

    iget v1, p0, Lcom/morphoinc/app/panoramagp31/direction/DirectionFunction;->scale:I

    add-int/2addr v0, v1

    add-int/lit8 v0, v0, -0x1

    div-int/2addr v0, v1

    .line 58
    iget v2, p0, Lcom/morphoinc/app/panoramagp31/direction/DirectionFunction;->angle:I

    const/16 v3, 0x5a

    if-eq v3, v2, :cond_1

    const/16 v3, 0x10e

    if-ne v3, v2, :cond_0

    goto :goto_0

    .line 61
    :cond_0
    iget p0, p0, Lcom/morphoinc/app/panoramagp31/direction/DirectionFunction;->inputWidth:I

    add-int/2addr p0, v1

    add-int/lit8 p0, p0, -0x1

    div-int/2addr p0, v1

    goto :goto_1

    .line 59
    :cond_1
    :goto_0
    iget p0, p0, Lcom/morphoinc/app/panoramagp31/direction/DirectionFunction;->inputHeight:I

    add-int/2addr p0, v1

    add-int/lit8 p0, p0, -0x1

    div-int/2addr p0, v1

    :goto_1
    and-int/lit8 p0, p0, -0x2

    and-int/lit8 v0, v0, -0x2

    .line 66
    new-instance v1, Landroid/util/Size;

    invoke-direct {v1, p0, v0}, Landroid/util/Size;-><init>(II)V

    return-object v1
.end method

.method public isImageComplete()Z
    .locals 0

    .line 84
    iget-boolean p0, p0, Lcom/morphoinc/app/panoramagp31/direction/DirectionFunction;->requestQuitFlag:Z

    return p0
.end method

.method public requestQuit()V
    .locals 1

    const/4 v0, 0x1

    .line 96
    iput-boolean v0, p0, Lcom/morphoinc/app/panoramagp31/direction/DirectionFunction;->requestQuitFlag:Z

    return-void
.end method
