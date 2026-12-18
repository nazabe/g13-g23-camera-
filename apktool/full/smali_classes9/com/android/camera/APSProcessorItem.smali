.class public Lcom/android/camera/APSProcessorItem;
.super Ljava/lang/Object;
.source "APSProcessorItem.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/camera/APSProcessorItem$IntegerLock;,
        Lcom/android/camera/APSProcessorItem$MetaDataInfo;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "APSProcessorItem"


# instance fields
.field public imagesNum:Lcom/android/camera/APSProcessorItem$IntegerLock;

.field public isLongShot:Z

.field public mBeautyLevel:I

.field public mCameraId:I

.field public mCaptureResult:Landroid/hardware/camera2/TotalCaptureResult;

.field public mCurrentFilterEffect:Lcom/meicam/effect/sdk/NvsEffect;

.field public mEnableFaceBeauty:I

.field public mEnableLiveFilter:I

.field public mEnableLogoMask:Z

.field public mEnableSelfMirror:I

.field public mEnableSingleBlur:I

.field public mEnableTimeMask:Z

.field public mEyeEnlarge:I

.field public mFaceNum:I

.field public mFaceRects:[I

.field public mFaceSlender:I

.field public mGain:I

.field public mHDRType:I

.field public mHeight:I

.field public mHighConfig:I

.field public mImageRefinerMode:Lcom/android/camera/APSService$ImageRefinerMode;

.field public mJpegName:Ljava/lang/String;

.field public mJpegRotation:I

.field public mMetaDatas:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/android/camera/APSProcessorItem$MetaDataInfo;",
            ">;"
        }
    .end annotation
.end field

.field public mNvsCaptureEffectRenderCore:Lcom/meicam/effect/sdk/NvsEffectRenderCore;

.field public mOutHeight:I

.field public mOutWidth:I

.field public mSingleBlurLevel:I

.field public mStride:I

.field public mUVBytes:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "[B>;"
        }
    .end annotation
.end field

.field public mWidth:I

.field public mYBytes:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "[B>;"
        }
    .end annotation
.end field

.field public mZoomRatio:F

.field public metasNum:Lcom/android/camera/APSProcessorItem$IntegerLock;


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 83
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 128
    iput v0, p0, Lcom/android/camera/APSProcessorItem;->mCameraId:I

    .line 129
    iput v0, p0, Lcom/android/camera/APSProcessorItem;->mHighConfig:I

    .line 130
    new-instance v1, Lcom/android/camera/APSProcessorItem$IntegerLock;

    invoke-direct {v1, v0}, Lcom/android/camera/APSProcessorItem$IntegerLock;-><init>(I)V

    iput-object v1, p0, Lcom/android/camera/APSProcessorItem;->imagesNum:Lcom/android/camera/APSProcessorItem$IntegerLock;

    .line 131
    new-instance v1, Lcom/android/camera/APSProcessorItem$IntegerLock;

    invoke-direct {v1, v0}, Lcom/android/camera/APSProcessorItem$IntegerLock;-><init>(I)V

    iput-object v1, p0, Lcom/android/camera/APSProcessorItem;->metasNum:Lcom/android/camera/APSProcessorItem$IntegerLock;

    .line 132
    iput v0, p0, Lcom/android/camera/APSProcessorItem;->mFaceNum:I

    const/16 v1, 0x14

    new-array v1, v1, [I

    .line 133
    iput-object v1, p0, Lcom/android/camera/APSProcessorItem;->mFaceRects:[I

    .line 134
    sget-object v1, Lcom/android/camera/APSService$ImageRefinerMode;->OFF:Lcom/android/camera/APSService$ImageRefinerMode;

    iput-object v1, p0, Lcom/android/camera/APSProcessorItem;->mImageRefinerMode:Lcom/android/camera/APSService$ImageRefinerMode;

    const/4 v1, 0x0

    .line 135
    iput v1, p0, Lcom/android/camera/APSProcessorItem;->mZoomRatio:F

    .line 136
    iput v0, p0, Lcom/android/camera/APSProcessorItem;->mEnableFaceBeauty:I

    .line 137
    iput v0, p0, Lcom/android/camera/APSProcessorItem;->mEnableSelfMirror:I

    .line 138
    iput-boolean v0, p0, Lcom/android/camera/APSProcessorItem;->mEnableLogoMask:Z

    .line 139
    iput-boolean v0, p0, Lcom/android/camera/APSProcessorItem;->mEnableTimeMask:Z

    .line 140
    iput v0, p0, Lcom/android/camera/APSProcessorItem;->mEnableSingleBlur:I

    .line 141
    iput v0, p0, Lcom/android/camera/APSProcessorItem;->mEnableLiveFilter:I

    .line 142
    iput v0, p0, Lcom/android/camera/APSProcessorItem;->mJpegRotation:I

    .line 143
    iput v0, p0, Lcom/android/camera/APSProcessorItem;->mHDRType:I

    .line 144
    iput-boolean v0, p0, Lcom/android/camera/APSProcessorItem;->isLongShot:Z

    const/4 v0, 0x0

    .line 146
    iput-object v0, p0, Lcom/android/camera/APSProcessorItem;->mNvsCaptureEffectRenderCore:Lcom/meicam/effect/sdk/NvsEffectRenderCore;

    .line 147
    iput-object v0, p0, Lcom/android/camera/APSProcessorItem;->mCurrentFilterEffect:Lcom/meicam/effect/sdk/NvsEffect;

    .line 149
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lcom/android/camera/APSProcessorItem;->mMetaDatas:Ljava/util/ArrayList;

    .line 150
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lcom/android/camera/APSProcessorItem;->mYBytes:Ljava/util/ArrayList;

    .line 151
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lcom/android/camera/APSProcessorItem;->mUVBytes:Ljava/util/ArrayList;

    .line 156
    iput-object v0, p0, Lcom/android/camera/APSProcessorItem;->mJpegName:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public APSProcessorItem()V
    .locals 2

    const-string v0, "APSProcessorItem"

    const-string v1, "ProcessorItem: "

    .line 158
    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 159
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/android/camera/APSProcessorItem;->mMetaDatas:Ljava/util/ArrayList;

    return-void
.end method

.method public getFrameNumbers()I
    .locals 5

    .line 197
    sget-object v0, Lcom/android/camera/APSProcessorItem$1;->$SwitchMap$com$android$camera$APSService$ImageRefinerMode:[I

    iget-object v1, p0, Lcom/android/camera/APSProcessorItem;->mImageRefinerMode:Lcom/android/camera/APSService$ImageRefinerMode;

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    aget v0, v0, v1

    const/4 v1, 0x4

    const/4 v2, 0x1

    if-eq v0, v2, :cond_4

    const/4 v3, 0x3

    const/4 v4, 0x2

    if-eq v0, v4, :cond_1

    if-eq v0, v3, :cond_0

    if-eq v0, v1, :cond_6

    move v1, v2

    goto :goto_0

    :cond_0
    const/16 v1, 0x8

    goto :goto_0

    .line 206
    :cond_1
    iget v0, p0, Lcom/android/camera/APSProcessorItem;->mHDRType:I

    if-ne v0, v4, :cond_2

    goto :goto_0

    .line 209
    :cond_2
    iget p0, p0, Lcom/android/camera/APSProcessorItem;->mCameraId:I

    if-ne p0, v2, :cond_3

    move v1, v4

    goto :goto_0

    :cond_3
    move v1, v3

    goto :goto_0

    .line 199
    :cond_4
    iget p0, p0, Lcom/android/camera/APSProcessorItem;->mCameraId:I

    const-string v0, "debug.lls.inputnum"

    if-ne p0, v2, :cond_5

    const/4 p0, 0x5

    .line 200
    invoke-static {v0, p0}, Landroid/os/SystemProperties;->getInt(Ljava/lang/String;I)I

    move-result v1

    goto :goto_0

    .line 202
    :cond_5
    invoke-static {v0, v1}, Landroid/os/SystemProperties;->getInt(Ljava/lang/String;I)I

    move-result v1

    .line 225
    :cond_6
    :goto_0
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "numFrames: "

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "APSProcessorItem"

    invoke-static {v0, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return v1
.end method

.method public getImagesNum()I
    .locals 0

    .line 353
    iget-object p0, p0, Lcom/android/camera/APSProcessorItem;->imagesNum:Lcom/android/camera/APSProcessorItem$IntegerLock;

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return p0

    .line 356
    :cond_0
    invoke-virtual {p0}, Lcom/android/camera/APSProcessorItem$IntegerLock;->get()I

    move-result p0

    return p0
.end method

.method public getJpegName()Ljava/lang/String;
    .locals 0

    .line 369
    iget-object p0, p0, Lcom/android/camera/APSProcessorItem;->mJpegName:Ljava/lang/String;

    return-object p0
.end method

.method public getMetasNum()I
    .locals 0

    .line 362
    iget-object p0, p0, Lcom/android/camera/APSProcessorItem;->metasNum:Lcom/android/camera/APSProcessorItem$IntegerLock;

    if-eqz p0, :cond_0

    .line 363
    invoke-virtual {p0}, Lcom/android/camera/APSProcessorItem$IntegerLock;->get()I

    move-result p0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public initAPSSetting(IZIILcom/android/camera/APSService$ImageRefinerMode;FZZZZZIIZZ)V
    .locals 0

    .line 167
    iput p1, p0, Lcom/android/camera/APSProcessorItem;->mCameraId:I

    .line 168
    iput p2, p0, Lcom/android/camera/APSProcessorItem;->mHighConfig:I

    .line 169
    iput p3, p0, Lcom/android/camera/APSProcessorItem;->mOutWidth:I

    .line 170
    iput p4, p0, Lcom/android/camera/APSProcessorItem;->mOutHeight:I

    .line 171
    iput-object p5, p0, Lcom/android/camera/APSProcessorItem;->mImageRefinerMode:Lcom/android/camera/APSService$ImageRefinerMode;

    .line 172
    iput p6, p0, Lcom/android/camera/APSProcessorItem;->mZoomRatio:F

    .line 173
    iput p7, p0, Lcom/android/camera/APSProcessorItem;->mEnableFaceBeauty:I

    .line 174
    iput p8, p0, Lcom/android/camera/APSProcessorItem;->mEnableSelfMirror:I

    .line 175
    iput-boolean p9, p0, Lcom/android/camera/APSProcessorItem;->mEnableLogoMask:Z

    .line 176
    iput-boolean p10, p0, Lcom/android/camera/APSProcessorItem;->mEnableTimeMask:Z

    .line 177
    iput p11, p0, Lcom/android/camera/APSProcessorItem;->mEnableSingleBlur:I

    .line 178
    iput p15, p0, Lcom/android/camera/APSProcessorItem;->mEnableLiveFilter:I

    .line 179
    iput p12, p0, Lcom/android/camera/APSProcessorItem;->mJpegRotation:I

    .line 180
    iput p13, p0, Lcom/android/camera/APSProcessorItem;->mHDRType:I

    .line 181
    iput-boolean p14, p0, Lcom/android/camera/APSProcessorItem;->isLongShot:Z

    .line 182
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "mImageRefinerMode = "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lcom/android/camera/APSProcessorItem;->mImageRefinerMode:Lcom/android/camera/APSService$ImageRefinerMode;

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p0, ", faceBeauty = "

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p7}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string p0, ", selfMirror = "

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p8}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string p0, ", logoMask = "

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p9}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string p0, ", timeMask = "

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p10}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string p0, ",singleBlur="

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p11}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string p0, ", mEnableLiveFilter = "

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p15}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "APSProcessorItem"

    invoke-static {p1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public isLongShotMode()Z
    .locals 0

    .line 231
    iget-boolean p0, p0, Lcom/android/camera/APSProcessorItem;->isLongShot:Z

    return p0
.end method

.method public onAPSImageAvailable(Landroid/media/Image;)V
    .locals 7

    const-string v0, "APSProcessorItem"

    :try_start_0
    const-string v1, "onImageAvailable"

    .line 291
    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 298
    invoke-virtual {p1}, Landroid/media/Image;->getWidth()I

    move-result v1

    iput v1, p0, Lcom/android/camera/APSProcessorItem;->mWidth:I

    .line 299
    invoke-virtual {p1}, Landroid/media/Image;->getHeight()I

    move-result v1

    iput v1, p0, Lcom/android/camera/APSProcessorItem;->mHeight:I

    .line 300
    invoke-virtual {p1}, Landroid/media/Image;->getPlanes()[Landroid/media/Image$Plane;

    move-result-object v1

    const/4 v2, 0x0

    aget-object v1, v1, v2

    invoke-virtual {v1}, Landroid/media/Image$Plane;->getRowStride()I

    move-result v1

    iput v1, p0, Lcom/android/camera/APSProcessorItem;->mStride:I
    :try_end_0
    .catch Ljava/lang/IllegalStateException; {:try_start_0 .. :try_end_0} :catch_3
    .catch Ljava/lang/NullPointerException; {:try_start_0 .. :try_end_0} :catch_2

    const/4 v1, 0x0

    .line 304
    :try_start_1
    invoke-virtual {p1}, Landroid/media/Image;->getPlanes()[Landroid/media/Image$Plane;

    move-result-object v3

    aget-object v3, v3, v2

    invoke-virtual {v3}, Landroid/media/Image$Plane;->getBuffer()Ljava/nio/ByteBuffer;

    move-result-object v3
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    .line 305
    :try_start_2
    invoke-virtual {p1}, Landroid/media/Image;->getPlanes()[Landroid/media/Image$Plane;

    move-result-object v4

    const/4 v5, 0x2

    aget-object v4, v4, v5

    invoke-virtual {v4}, Landroid/media/Image$Plane;->getBuffer()Ljava/nio/ByteBuffer;

    move-result-object v1
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    .line 312
    :try_start_3
    iget v4, p0, Lcom/android/camera/APSProcessorItem;->mStride:I

    iget v5, p0, Lcom/android/camera/APSProcessorItem;->mHeight:I

    mul-int/2addr v4, v5

    .line 313
    div-int/lit8 v5, v4, 0x2

    .line 314
    new-array v4, v4, [B

    .line 315
    new-array v5, v5, [B

    .line 316
    invoke-virtual {v3}, Ljava/nio/ByteBuffer;->rewind()Ljava/nio/Buffer;

    .line 317
    invoke-virtual {v3}, Ljava/nio/ByteBuffer;->capacity()I

    move-result v6

    invoke-virtual {v3, v4, v2, v6}, Ljava/nio/ByteBuffer;->get([BII)Ljava/nio/ByteBuffer;

    .line 318
    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->rewind()Ljava/nio/Buffer;

    .line 319
    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->capacity()I

    move-result v6

    invoke-virtual {v1, v5, v2, v6}, Ljava/nio/ByteBuffer;->get([BII)Ljava/nio/ByteBuffer;

    .line 320
    iget-object v2, p0, Lcom/android/camera/APSProcessorItem;->mYBytes:Ljava/util/ArrayList;

    invoke-virtual {v2, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 321
    iget-object v2, p0, Lcom/android/camera/APSProcessorItem;->mUVBytes:Ljava/util/ArrayList;

    invoke-virtual {v2, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 322
    iget-object p0, p0, Lcom/android/camera/APSProcessorItem;->imagesNum:Lcom/android/camera/APSProcessorItem$IntegerLock;

    const/4 v2, 0x1

    invoke-virtual {p0, v2}, Lcom/android/camera/APSProcessorItem$IntegerLock;->incrementAndGet(I)I

    .line 323
    invoke-virtual {v3}, Ljava/nio/ByteBuffer;->clear()Ljava/nio/Buffer;

    .line 324
    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->clear()Ljava/nio/Buffer;

    .line 325
    invoke-virtual {p1}, Landroid/media/Image;->close()V

    goto :goto_1

    :catch_0
    move-exception p0

    goto :goto_0

    :catch_1
    move-exception p0

    move-object v3, v1

    .line 307
    :goto_0
    invoke-virtual {p0}, Ljava/lang/Exception;->printStackTrace()V

    .line 308
    invoke-virtual {v3}, Ljava/nio/ByteBuffer;->clear()Ljava/nio/Buffer;
    :try_end_3
    .catch Ljava/lang/IllegalStateException; {:try_start_3 .. :try_end_3} :catch_3
    .catch Ljava/lang/NullPointerException; {:try_start_3 .. :try_end_3} :catch_2

    .line 309
    :try_start_4
    throw v1
    :try_end_4
    .catch Ljava/lang/NullPointerException; {:try_start_4 .. :try_end_4} :catch_2

    :catch_2
    move-exception p0

    .line 329
    invoke-virtual {p0}, Ljava/lang/NullPointerException;->printStackTrace()V

    goto :goto_1

    :catch_3
    const-string p0, "Max images has been already acquired. "

    .line 327
    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_1
    return-void
.end method

.method public onAPSImageAvailableForLongShot(Landroid/media/Image;)V
    .locals 0

    const-string p0, "APSProcessorItem"

    :try_start_0
    const-string p1, "onAPSImageAvailableForLongShot"

    .line 335
    invoke-static {p0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catch Ljava/lang/IllegalStateException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    const-string p1, "Max images has been already acquired. "

    .line 344
    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_0
    return-void
.end method

.method public releaseAPSSetting()V
    .locals 2

    const/4 v0, 0x0

    .line 273
    iput-object v0, p0, Lcom/android/camera/APSProcessorItem;->imagesNum:Lcom/android/camera/APSProcessorItem$IntegerLock;

    .line 274
    iput-object v0, p0, Lcom/android/camera/APSProcessorItem;->metasNum:Lcom/android/camera/APSProcessorItem$IntegerLock;

    .line 275
    iget-object v1, p0, Lcom/android/camera/APSProcessorItem;->mYBytes:Ljava/util/ArrayList;

    if-eqz v1, :cond_0

    .line 276
    invoke-virtual {v1}, Ljava/util/ArrayList;->clear()V

    .line 277
    iput-object v0, p0, Lcom/android/camera/APSProcessorItem;->mYBytes:Ljava/util/ArrayList;

    .line 279
    :cond_0
    iget-object v1, p0, Lcom/android/camera/APSProcessorItem;->mUVBytes:Ljava/util/ArrayList;

    if-eqz v1, :cond_1

    .line 280
    invoke-virtual {v1}, Ljava/util/ArrayList;->clear()V

    .line 281
    iput-object v0, p0, Lcom/android/camera/APSProcessorItem;->mUVBytes:Ljava/util/ArrayList;

    .line 283
    :cond_1
    iget-object v1, p0, Lcom/android/camera/APSProcessorItem;->mMetaDatas:Ljava/util/ArrayList;

    if-eqz v1, :cond_2

    .line 284
    invoke-virtual {v1}, Ljava/util/ArrayList;->clear()V

    .line 285
    iput-object v0, p0, Lcom/android/camera/APSProcessorItem;->mMetaDatas:Ljava/util/ArrayList;

    :cond_2
    return-void
.end method

.method public setBeautyParams(III)V
    .locals 0

    .line 265
    iput p1, p0, Lcom/android/camera/APSProcessorItem;->mBeautyLevel:I

    .line 266
    iput p2, p0, Lcom/android/camera/APSProcessorItem;->mEyeEnlarge:I

    .line 267
    iput p3, p0, Lcom/android/camera/APSProcessorItem;->mFaceSlender:I

    return-void
.end method

.method public setCaptureResult(Landroid/hardware/camera2/TotalCaptureResult;)V
    .locals 0

    .line 239
    iput-object p1, p0, Lcom/android/camera/APSProcessorItem;->mCaptureResult:Landroid/hardware/camera2/TotalCaptureResult;

    return-void
.end method

.method public setFaces([II)V
    .locals 0

    .line 258
    iput-object p1, p0, Lcom/android/camera/APSProcessorItem;->mFaceRects:[I

    .line 259
    iput p2, p0, Lcom/android/camera/APSProcessorItem;->mFaceNum:I

    return-void
.end method

.method public setFilterCaptureParams(Lcom/meicam/effect/sdk/NvsEffect;)V
    .locals 0

    .line 192
    iput-object p1, p0, Lcom/android/camera/APSProcessorItem;->mCurrentFilterEffect:Lcom/meicam/effect/sdk/NvsEffect;

    return-void
.end method

.method public setFilterCaptureRenderCore(Lcom/meicam/effect/sdk/NvsEffectRenderCore;)V
    .locals 0

    .line 189
    iput-object p1, p0, Lcom/android/camera/APSProcessorItem;->mNvsCaptureEffectRenderCore:Lcom/meicam/effect/sdk/NvsEffectRenderCore;

    return-void
.end method

.method public setGain(I)V
    .locals 0

    .line 235
    iput p1, p0, Lcom/android/camera/APSProcessorItem;->mGain:I

    return-void
.end method

.method public setJpegName(Ljava/lang/String;)V
    .locals 0

    .line 373
    iput-object p1, p0, Lcom/android/camera/APSProcessorItem;->mJpegName:Ljava/lang/String;

    return-void
.end method

.method public setMetaData(IIJ)V
    .locals 1

    .line 242
    new-instance v0, Lcom/android/camera/APSProcessorItem$MetaDataInfo;

    invoke-direct {v0}, Lcom/android/camera/APSProcessorItem$MetaDataInfo;-><init>()V

    .line 243
    iput p1, v0, Lcom/android/camera/APSProcessorItem$MetaDataInfo;->iso:I

    .line 244
    iput p2, v0, Lcom/android/camera/APSProcessorItem$MetaDataInfo;->ev:I

    .line 245
    iput-wide p3, v0, Lcom/android/camera/APSProcessorItem$MetaDataInfo;->exp:J

    .line 246
    iget-object p1, p0, Lcom/android/camera/APSProcessorItem;->mMetaDatas:Ljava/util/ArrayList;

    if-nez p1, :cond_0

    .line 247
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lcom/android/camera/APSProcessorItem;->mMetaDatas:Ljava/util/ArrayList;

    .line 249
    :cond_0
    iget-object p1, p0, Lcom/android/camera/APSProcessorItem;->mMetaDatas:Ljava/util/ArrayList;

    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 251
    iget-object p0, p0, Lcom/android/camera/APSProcessorItem;->metasNum:Lcom/android/camera/APSProcessorItem$IntegerLock;

    if-eqz p0, :cond_1

    const/4 p1, 0x1

    .line 252
    invoke-virtual {p0, p1}, Lcom/android/camera/APSProcessorItem$IntegerLock;->incrementAndGet(I)I

    :cond_1
    return-void
.end method

.method public setSingleBlurParams(I)V
    .locals 0

    .line 270
    iput p1, p0, Lcom/android/camera/APSProcessorItem;->mSingleBlurLevel:I

    return-void
.end method

.method public wantImagesNum(I)V
    .locals 0

    .line 349
    iget-object p0, p0, Lcom/android/camera/APSProcessorItem;->imagesNum:Lcom/android/camera/APSProcessorItem$IntegerLock;

    invoke-virtual {p0, p1}, Lcom/android/camera/APSProcessorItem$IntegerLock;->waitUntilIs(I)V

    return-void
.end method
