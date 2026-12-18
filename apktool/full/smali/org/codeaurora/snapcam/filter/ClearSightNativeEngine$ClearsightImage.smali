.class public Lorg/codeaurora/snapcam/filter/ClearSightNativeEngine$ClearsightImage;
.super Ljava/lang/Object;
.source "ClearSightNativeEngine.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/codeaurora/snapcam/filter/ClearSightNativeEngine;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "ClearsightImage"
.end annotation


# instance fields
.field private mImage:Landroid/media/Image;

.field private mRoiRect:Landroid/graphics/Rect;


# direct methods
.method constructor <init>(Landroid/media/Image;)V
    .locals 0

    .line 355
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 356
    iput-object p1, p0, Lorg/codeaurora/snapcam/filter/ClearSightNativeEngine$ClearsightImage;->mImage:Landroid/media/Image;

    return-void
.end method


# virtual methods
.method public getRoiRect()Landroid/graphics/Rect;
    .locals 0

    .line 374
    iget-object p0, p0, Lorg/codeaurora/snapcam/filter/ClearSightNativeEngine$ClearsightImage;->mRoiRect:Landroid/graphics/Rect;

    return-object p0
.end method

.method public getVUBuffer()Ljava/nio/ByteBuffer;
    .locals 1

    .line 364
    iget-object p0, p0, Lorg/codeaurora/snapcam/filter/ClearSightNativeEngine$ClearsightImage;->mImage:Landroid/media/Image;

    invoke-virtual {p0}, Landroid/media/Image;->getPlanes()[Landroid/media/Image$Plane;

    move-result-object p0

    const/4 v0, 0x2

    aget-object p0, p0, v0

    invoke-virtual {p0}, Landroid/media/Image$Plane;->getBuffer()Ljava/nio/ByteBuffer;

    move-result-object p0

    return-object p0
.end method

.method public getYBuffer()Ljava/nio/ByteBuffer;
    .locals 1

    .line 360
    iget-object p0, p0, Lorg/codeaurora/snapcam/filter/ClearSightNativeEngine$ClearsightImage;->mImage:Landroid/media/Image;

    invoke-virtual {p0}, Landroid/media/Image;->getPlanes()[Landroid/media/Image$Plane;

    move-result-object p0

    const/4 v0, 0x0

    aget-object p0, p0, v0

    invoke-virtual {p0}, Landroid/media/Image$Plane;->getBuffer()Ljava/nio/ByteBuffer;

    move-result-object p0

    return-object p0
.end method

.method public setRoiRect([I)V
    .locals 5

    .line 368
    new-instance v0, Landroid/graphics/Rect;

    const/4 v1, 0x0

    aget v1, p1, v1

    const/4 v2, 0x1

    aget v2, p1, v2

    const/4 v3, 0x2

    aget v3, p1, v3

    add-int/2addr v3, v1

    const/4 v4, 0x3

    aget p1, p1, v4

    add-int/2addr p1, v2

    invoke-direct {v0, v1, v2, v3, p1}, Landroid/graphics/Rect;-><init>(IIII)V

    iput-object v0, p0, Lorg/codeaurora/snapcam/filter/ClearSightNativeEngine$ClearsightImage;->mRoiRect:Landroid/graphics/Rect;

    .line 370
    iget-object p0, p0, Lorg/codeaurora/snapcam/filter/ClearSightNativeEngine$ClearsightImage;->mImage:Landroid/media/Image;

    invoke-virtual {p0, v0}, Landroid/media/Image;->setCropRect(Landroid/graphics/Rect;)V

    return-void
.end method
