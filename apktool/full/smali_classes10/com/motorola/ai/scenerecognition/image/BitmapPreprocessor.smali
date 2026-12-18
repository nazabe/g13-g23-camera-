.class public final Lcom/motorola/ai/scenerecognition/image/BitmapPreprocessor;
.super Ljava/lang/Object;
.source "BitmapPreprocessor.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/motorola/ai/scenerecognition/image/BitmapPreprocessor$Companion;
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u001a\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0002\n\u0002\u0010\u0014\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\u0008\u0000\u0018\u0000 \u00072\u00020\u0001:\u0001\u0007B\u0005\u00a2\u0006\u0002\u0010\u0002J\u000e\u0010\u0003\u001a\u00020\u00042\u0006\u0010\u0005\u001a\u00020\u0006\u00a8\u0006\u0008"
    }
    d2 = {
        "Lcom/motorola/ai/scenerecognition/image/BitmapPreprocessor;",
        "",
        "()V",
        "preprocess",
        "",
        "bmp",
        "Landroid/graphics/Bitmap;",
        "Companion",
        "scenerecognition-v1.00_release"
    }
    k = 0x1
    mv = {
        0x1,
        0x6,
        0x0
    }
    xi = 0x30
.end annotation


# static fields
.field public static final Companion:Lcom/motorola/ai/scenerecognition/image/BitmapPreprocessor$Companion;
    .annotation build Lorg/jetbrains/annotations/NotNull;
    .end annotation
.end field

.field private static final RGB_CHANNELS_AMOUNT:I

.field private static final RGB_HALF_RANGE:F = 127.5f


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/motorola/ai/scenerecognition/image/BitmapPreprocessor$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/motorola/ai/scenerecognition/image/BitmapPreprocessor$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lcom/motorola/ai/scenerecognition/image/BitmapPreprocessor;->Companion:Lcom/motorola/ai/scenerecognition/image/BitmapPreprocessor$Companion;

    .line 57
    invoke-static {}, Lcom/motorola/ai/scenerecognition/image/BitmapPreprocessor$Companion$RGB;->values()[Lcom/motorola/ai/scenerecognition/image/BitmapPreprocessor$Companion$RGB;

    move-result-object v0

    array-length v0, v0

    sput v0, Lcom/motorola/ai/scenerecognition/image/BitmapPreprocessor;->RGB_CHANNELS_AMOUNT:I

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final preprocess(Landroid/graphics/Bitmap;)[F
    .locals 10
    .param p1    # Landroid/graphics/Bitmap;
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param
    .annotation build Lorg/jetbrains/annotations/NotNull;
    .end annotation

    const-string p0, "bmp"

    invoke-static {p1, p0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 25
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result p0

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v0

    mul-int/2addr p0, v0

    new-array v8, p0, [I

    .line 26
    sget v0, Lcom/motorola/ai/scenerecognition/image/BitmapPreprocessor;->RGB_CHANNELS_AMOUNT:I

    mul-int/2addr v0, p0

    new-array v9, v0, [F

    const/4 v2, 0x0

    .line 28
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v3

    const/4 v4, 0x0

    const/4 v5, 0x0

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v6

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v7

    move-object v0, p1

    move-object v1, v8

    invoke-virtual/range {v0 .. v7}, Landroid/graphics/Bitmap;->getPixels([IIIIIII)V

    const/4 p1, 0x0

    :goto_0
    if-ge p1, p0, :cond_0

    add-int/lit8 v0, p1, 0x1

    .line 31
    aget v1, v8, p1

    .line 33
    invoke-static {v1}, Landroid/graphics/Color;->red(I)I

    move-result v2

    int-to-float v2, v2

    .line 34
    invoke-static {v1}, Landroid/graphics/Color;->green(I)I

    move-result v3

    int-to-float v3, v3

    .line 35
    invoke-static {v1}, Landroid/graphics/Color;->blue(I)I

    move-result v1

    int-to-float v1, v1

    const/high16 v4, 0x42ff0000    # 127.5f

    div-float/2addr v2, v4

    const/4 v5, 0x1

    int-to-float v5, v5

    sub-float/2addr v2, v5

    div-float/2addr v3, v4

    sub-float/2addr v3, v5

    div-float/2addr v1, v4

    sub-float/2addr v1, v5

    .line 41
    sget v4, Lcom/motorola/ai/scenerecognition/image/BitmapPreprocessor;->RGB_CHANNELS_AMOUNT:I

    mul-int v5, p1, v4

    sget-object v6, Lcom/motorola/ai/scenerecognition/image/BitmapPreprocessor$Companion$RGB;->RED:Lcom/motorola/ai/scenerecognition/image/BitmapPreprocessor$Companion$RGB;

    invoke-virtual {v6}, Ljava/lang/Enum;->ordinal()I

    move-result v6

    add-int/2addr v5, v6

    aput v2, v9, v5

    mul-int v2, p1, v4

    .line 42
    sget-object v5, Lcom/motorola/ai/scenerecognition/image/BitmapPreprocessor$Companion$RGB;->GREEN:Lcom/motorola/ai/scenerecognition/image/BitmapPreprocessor$Companion$RGB;

    invoke-virtual {v5}, Ljava/lang/Enum;->ordinal()I

    move-result v5

    add-int/2addr v2, v5

    aput v3, v9, v2

    mul-int/2addr p1, v4

    .line 43
    sget-object v2, Lcom/motorola/ai/scenerecognition/image/BitmapPreprocessor$Companion$RGB;->BLUE:Lcom/motorola/ai/scenerecognition/image/BitmapPreprocessor$Companion$RGB;

    invoke-virtual {v2}, Ljava/lang/Enum;->ordinal()I

    move-result v2

    add-int/2addr p1, v2

    aput v1, v9, p1

    move p1, v0

    goto :goto_0

    :cond_0
    return-object v9
.end method
