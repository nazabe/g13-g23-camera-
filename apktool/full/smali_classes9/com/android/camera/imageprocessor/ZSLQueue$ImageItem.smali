.class Lcom/android/camera/imageprocessor/ZSLQueue$ImageItem;
.super Ljava/lang/Object;
.source "ZSLQueue.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/camera/imageprocessor/ZSLQueue;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "ImageItem"
.end annotation


# instance fields
.field private mImage:Landroid/media/Image;

.field private mMetadata:Landroid/hardware/camera2/TotalCaptureResult;

.field private mRawImage:Landroid/media/Image;


# direct methods
.method constructor <init>()V
    .locals 1

    .line 237
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 238
    iput-object v0, p0, Lcom/android/camera/imageprocessor/ZSLQueue$ImageItem;->mImage:Landroid/media/Image;

    .line 239
    iput-object v0, p0, Lcom/android/camera/imageprocessor/ZSLQueue$ImageItem;->mRawImage:Landroid/media/Image;

    .line 240
    iput-object v0, p0, Lcom/android/camera/imageprocessor/ZSLQueue$ImageItem;->mMetadata:Landroid/hardware/camera2/TotalCaptureResult;

    return-void
.end method


# virtual methods
.method public closeImage()V
    .locals 1

    .line 268
    iget-object v0, p0, Lcom/android/camera/imageprocessor/ZSLQueue$ImageItem;->mImage:Landroid/media/Image;

    if-eqz v0, :cond_0

    .line 269
    invoke-virtual {v0}, Landroid/media/Image;->close()V

    .line 271
    :cond_0
    iget-object v0, p0, Lcom/android/camera/imageprocessor/ZSLQueue$ImageItem;->mRawImage:Landroid/media/Image;

    if-eqz v0, :cond_1

    .line 272
    invoke-virtual {v0}, Landroid/media/Image;->close()V

    :cond_1
    const/4 v0, 0x0

    .line 274
    iput-object v0, p0, Lcom/android/camera/imageprocessor/ZSLQueue$ImageItem;->mImage:Landroid/media/Image;

    return-void
.end method

.method public closeMeta()V
    .locals 1

    const/4 v0, 0x0

    .line 278
    iput-object v0, p0, Lcom/android/camera/imageprocessor/ZSLQueue$ImageItem;->mMetadata:Landroid/hardware/camera2/TotalCaptureResult;

    return-void
.end method

.method public getImage()Landroid/media/Image;
    .locals 0

    .line 243
    iget-object p0, p0, Lcom/android/camera/imageprocessor/ZSLQueue$ImageItem;->mImage:Landroid/media/Image;

    return-object p0
.end method

.method public getMetadata()Landroid/hardware/camera2/TotalCaptureResult;
    .locals 0

    .line 260
    iget-object p0, p0, Lcom/android/camera/imageprocessor/ZSLQueue$ImageItem;->mMetadata:Landroid/hardware/camera2/TotalCaptureResult;

    return-object p0
.end method

.method public getRawImage()Landroid/media/Image;
    .locals 0

    .line 246
    iget-object p0, p0, Lcom/android/camera/imageprocessor/ZSLQueue$ImageItem;->mRawImage:Landroid/media/Image;

    return-object p0
.end method

.method public isValid()Z
    .locals 1

    .line 282
    iget-object v0, p0, Lcom/android/camera/imageprocessor/ZSLQueue$ImageItem;->mImage:Landroid/media/Image;

    if-eqz v0, :cond_0

    iget-object p0, p0, Lcom/android/camera/imageprocessor/ZSLQueue$ImageItem;->mMetadata:Landroid/hardware/camera2/TotalCaptureResult;

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public setImage(Landroid/media/Image;Landroid/media/Image;)V
    .locals 1

    .line 249
    iget-object v0, p0, Lcom/android/camera/imageprocessor/ZSLQueue$ImageItem;->mImage:Landroid/media/Image;

    if-eqz v0, :cond_0

    .line 250
    invoke-virtual {v0}, Landroid/media/Image;->close()V

    .line 252
    :cond_0
    iget-object v0, p0, Lcom/android/camera/imageprocessor/ZSLQueue$ImageItem;->mRawImage:Landroid/media/Image;

    if-eqz v0, :cond_1

    .line 253
    invoke-virtual {v0}, Landroid/media/Image;->close()V

    .line 255
    :cond_1
    iput-object p1, p0, Lcom/android/camera/imageprocessor/ZSLQueue$ImageItem;->mImage:Landroid/media/Image;

    .line 256
    iput-object p2, p0, Lcom/android/camera/imageprocessor/ZSLQueue$ImageItem;->mRawImage:Landroid/media/Image;

    return-void
.end method

.method public setMetadata(Landroid/hardware/camera2/TotalCaptureResult;)V
    .locals 0

    .line 264
    iput-object p1, p0, Lcom/android/camera/imageprocessor/ZSLQueue$ImageItem;->mMetadata:Landroid/hardware/camera2/TotalCaptureResult;

    return-void
.end method
