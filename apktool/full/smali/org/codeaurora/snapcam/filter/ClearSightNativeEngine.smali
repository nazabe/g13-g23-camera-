.class public Lorg/codeaurora/snapcam/filter/ClearSightNativeEngine;
.super Ljava/lang/Object;
.source "ClearSightNativeEngine.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/codeaurora/snapcam/filter/ClearSightNativeEngine$CamSystemCalibrationData;,
        Lorg/codeaurora/snapcam/filter/ClearSightNativeEngine$SourceImage;,
        Lorg/codeaurora/snapcam/filter/ClearSightNativeEngine$ClearsightImage;,
        Lorg/codeaurora/snapcam/filter/ClearSightNativeEngine$CamSensorCalibrationData;
    }
.end annotation


# static fields
.field private static final DEBUG:Z = false

.field private static final METADATA_SIZE:I = 0x6

.field private static final TAG:Ljava/lang/String; = "ClearSightNativeEngine"

.field private static final VU_PLANE:I = 0x2

.field private static final Y_PLANE:I

.field private static mInstance:Lorg/codeaurora/snapcam/filter/ClearSightNativeEngine;

.field private static mLibLoaded:Z


# instance fields
.field private mCache:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lorg/codeaurora/snapcam/filter/ClearSightNativeEngine$SourceImage;",
            ">;"
        }
    .end annotation
.end field

.field private mImageHeight:I

.field private mImageWidth:I

.field private mOtpCalibData:[B

.field private mRefColorImage:Landroid/media/Image;

.field private mRefColorResult:Landroid/hardware/camera2/TotalCaptureResult;

.field private mRefMonoImage:Landroid/media/Image;

.field private mRefMonoResult:Landroid/hardware/camera2/TotalCaptureResult;

.field private mSrcColor:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lorg/codeaurora/snapcam/filter/ClearSightNativeEngine$SourceImage;",
            ">;"
        }
    .end annotation
.end field

.field private mSrcMono:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lorg/codeaurora/snapcam/filter/ClearSightNativeEngine$SourceImage;",
            ">;"
        }
    .end annotation
.end field

.field private mVUStride:I

.field private mYStride:I


# direct methods
.method static constructor <clinit>()V
    .locals 3

    const-string v0, "ClearSightNativeEngine"

    :try_start_0
    const-string v1, "jni_clearsight"

    .line 49
    invoke-static {v1}, Ljava/lang/System;->loadLibrary(Ljava/lang/String;)V

    const/4 v1, 0x1

    .line 50
    sput-boolean v1, Lorg/codeaurora/snapcam/filter/ClearSightNativeEngine;->mLibLoaded:Z

    const-string v1, "successfully loaded clearsight lib"

    .line 51
    invoke-static {v0, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catch Ljava/lang/UnsatisfiedLinkError; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v1

    const-string v2, "failed to load clearsight lib"

    .line 53
    invoke-static {v0, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 54
    invoke-virtual {v1}, Ljava/lang/UnsatisfiedLinkError;->printStackTrace()V

    const/4 v0, 0x0

    .line 55
    sput-boolean v0, Lorg/codeaurora/snapcam/filter/ClearSightNativeEngine;->mLibLoaded:Z

    :goto_0
    return-void
.end method

.method private constructor <init>()V
    .locals 1

    .line 79
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 75
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lorg/codeaurora/snapcam/filter/ClearSightNativeEngine;->mCache:Ljava/util/ArrayList;

    .line 76
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lorg/codeaurora/snapcam/filter/ClearSightNativeEngine;->mSrcColor:Ljava/util/ArrayList;

    .line 77
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lorg/codeaurora/snapcam/filter/ClearSightNativeEngine;->mSrcMono:Ljava/util/ArrayList;

    return-void
.end method

.method private cacheSourceImage(Lorg/codeaurora/snapcam/filter/ClearSightNativeEngine$SourceImage;)V
    .locals 1

    .line 139
    iget-object v0, p0, Lorg/codeaurora/snapcam/filter/ClearSightNativeEngine;->mCache:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 140
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "cacheSourceImage: "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lorg/codeaurora/snapcam/filter/ClearSightNativeEngine;->mCache:Ljava/util/ArrayList;

    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    move-result p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "ClearSightNativeEngine"

    invoke-static {p1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public static createInstance()V
    .locals 1

    .line 83
    sget-object v0, Lorg/codeaurora/snapcam/filter/ClearSightNativeEngine;->mInstance:Lorg/codeaurora/snapcam/filter/ClearSightNativeEngine;

    if-nez v0, :cond_0

    .line 84
    new-instance v0, Lorg/codeaurora/snapcam/filter/ClearSightNativeEngine;

    invoke-direct {v0}, Lorg/codeaurora/snapcam/filter/ClearSightNativeEngine;-><init>()V

    sput-object v0, Lorg/codeaurora/snapcam/filter/ClearSightNativeEngine;->mInstance:Lorg/codeaurora/snapcam/filter/ClearSightNativeEngine;

    :cond_0
    return-void
.end method

.method public static getInstance()Lorg/codeaurora/snapcam/filter/ClearSightNativeEngine;
    .locals 1

    .line 89
    invoke-static {}, Lorg/codeaurora/snapcam/filter/ClearSightNativeEngine;->createInstance()V

    .line 90
    sget-object v0, Lorg/codeaurora/snapcam/filter/ClearSightNativeEngine;->mInstance:Lorg/codeaurora/snapcam/filter/ClearSightNativeEngine;

    return-object v0
.end method

.method private getNewSourceImage()Lorg/codeaurora/snapcam/filter/ClearSightNativeEngine$SourceImage;
    .locals 2

    .line 134
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "getNewSourceImage: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lorg/codeaurora/snapcam/filter/ClearSightNativeEngine;->mCache:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "ClearSightNativeEngine"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 135
    iget-object p0, p0, Lorg/codeaurora/snapcam/filter/ClearSightNativeEngine;->mCache:Ljava/util/ArrayList;

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lorg/codeaurora/snapcam/filter/ClearSightNativeEngine$SourceImage;

    return-object p0
.end method

.method private final native nativeClearSightProcess(Ljava/nio/ByteBuffer;Ljava/nio/ByteBuffer;II[I)Z
.end method

.method private final native nativeClearSightProcessInit(I[Ljava/nio/ByteBuffer;[Ljava/nio/ByteBuffer;[[FIIII[Ljava/nio/ByteBuffer;[[FIII[BII)Z
.end method

.method private final native nativeClearSightRegisterImage(Ljava/nio/ByteBuffer;Ljava/nio/ByteBuffer;Ljava/nio/ByteBuffer;IIIILjava/nio/ByteBuffer;Ljava/nio/ByteBuffer;[F)Z
.end method

.method private setReferenceColorImage(Landroid/media/Image;)V
    .locals 3

    .line 166
    iget-object v0, p0, Lorg/codeaurora/snapcam/filter/ClearSightNativeEngine;->mRefColorImage:Landroid/media/Image;

    if-eqz v0, :cond_0

    .line 167
    invoke-virtual {v0}, Landroid/media/Image;->close()V

    const/4 v0, 0x0

    .line 168
    iput-object v0, p0, Lorg/codeaurora/snapcam/filter/ClearSightNativeEngine;->mRefColorImage:Landroid/media/Image;

    .line 171
    :cond_0
    iput-object p1, p0, Lorg/codeaurora/snapcam/filter/ClearSightNativeEngine;->mRefColorImage:Landroid/media/Image;

    if-eqz p1, :cond_1

    const-string p1, "ClearSightNativeEngine"

    const-string v0, "setRefColorImage"

    .line 174
    invoke-static {p1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 175
    iget-object p1, p0, Lorg/codeaurora/snapcam/filter/ClearSightNativeEngine;->mRefColorImage:Landroid/media/Image;

    invoke-virtual {p1}, Landroid/media/Image;->getPlanes()[Landroid/media/Image$Plane;

    move-result-object p1

    .line 176
    invoke-direct {p0}, Lorg/codeaurora/snapcam/filter/ClearSightNativeEngine;->getNewSourceImage()Lorg/codeaurora/snapcam/filter/ClearSightNativeEngine$SourceImage;

    move-result-object v0

    const/4 v1, 0x0

    .line 177
    aget-object v1, p1, v1

    invoke-virtual {v1}, Landroid/media/Image$Plane;->getBuffer()Ljava/nio/ByteBuffer;

    move-result-object v1

    const/4 v2, 0x2

    .line 178
    aget-object p1, p1, v2

    invoke-virtual {p1}, Landroid/media/Image$Plane;->getBuffer()Ljava/nio/ByteBuffer;

    move-result-object p1

    .line 179
    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->rewind()Ljava/nio/Buffer;

    .line 180
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->rewind()Ljava/nio/Buffer;

    .line 181
    iget-object v2, v0, Lorg/codeaurora/snapcam/filter/ClearSightNativeEngine$SourceImage;->mY:Ljava/nio/ByteBuffer;

    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->rewind()Ljava/nio/Buffer;

    .line 182
    iget-object v2, v0, Lorg/codeaurora/snapcam/filter/ClearSightNativeEngine$SourceImage;->mY:Ljava/nio/ByteBuffer;

    invoke-virtual {v2, v1}, Ljava/nio/ByteBuffer;->put(Ljava/nio/ByteBuffer;)Ljava/nio/ByteBuffer;

    .line 183
    iget-object v1, v0, Lorg/codeaurora/snapcam/filter/ClearSightNativeEngine$SourceImage;->mVU:Ljava/nio/ByteBuffer;

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->rewind()Ljava/nio/Buffer;

    .line 184
    iget-object v1, v0, Lorg/codeaurora/snapcam/filter/ClearSightNativeEngine$SourceImage;->mVU:Ljava/nio/ByteBuffer;

    invoke-virtual {v1, p1}, Ljava/nio/ByteBuffer;->put(Ljava/nio/ByteBuffer;)Ljava/nio/ByteBuffer;

    .line 185
    iget-object p0, p0, Lorg/codeaurora/snapcam/filter/ClearSightNativeEngine;->mSrcColor:Ljava/util/ArrayList;

    invoke-virtual {p0, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_1
    return-void
.end method

.method private setReferenceColorResult(Landroid/hardware/camera2/TotalCaptureResult;)V
    .locals 0

    .line 151
    iput-object p1, p0, Lorg/codeaurora/snapcam/filter/ClearSightNativeEngine;->mRefColorResult:Landroid/hardware/camera2/TotalCaptureResult;

    return-void
.end method

.method private setReferenceMonoImage(Landroid/media/Image;)V
    .locals 2

    .line 190
    iget-object v0, p0, Lorg/codeaurora/snapcam/filter/ClearSightNativeEngine;->mRefMonoImage:Landroid/media/Image;

    if-eqz v0, :cond_0

    .line 191
    invoke-virtual {v0}, Landroid/media/Image;->close()V

    const/4 v0, 0x0

    .line 192
    iput-object v0, p0, Lorg/codeaurora/snapcam/filter/ClearSightNativeEngine;->mRefMonoImage:Landroid/media/Image;

    .line 195
    :cond_0
    iput-object p1, p0, Lorg/codeaurora/snapcam/filter/ClearSightNativeEngine;->mRefMonoImage:Landroid/media/Image;

    if-eqz p1, :cond_1

    const-string p1, "ClearSightNativeEngine"

    const-string v0, "setRefMonoImage"

    .line 198
    invoke-static {p1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 199
    iget-object p1, p0, Lorg/codeaurora/snapcam/filter/ClearSightNativeEngine;->mRefMonoImage:Landroid/media/Image;

    invoke-virtual {p1}, Landroid/media/Image;->getPlanes()[Landroid/media/Image$Plane;

    move-result-object p1

    .line 200
    invoke-direct {p0}, Lorg/codeaurora/snapcam/filter/ClearSightNativeEngine;->getNewSourceImage()Lorg/codeaurora/snapcam/filter/ClearSightNativeEngine$SourceImage;

    move-result-object v0

    const/4 v1, 0x0

    .line 201
    aget-object p1, p1, v1

    invoke-virtual {p1}, Landroid/media/Image$Plane;->getBuffer()Ljava/nio/ByteBuffer;

    move-result-object p1

    .line 202
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->rewind()Ljava/nio/Buffer;

    .line 203
    iget-object v1, v0, Lorg/codeaurora/snapcam/filter/ClearSightNativeEngine$SourceImage;->mY:Ljava/nio/ByteBuffer;

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->rewind()Ljava/nio/Buffer;

    .line 204
    iget-object v1, v0, Lorg/codeaurora/snapcam/filter/ClearSightNativeEngine$SourceImage;->mY:Ljava/nio/ByteBuffer;

    invoke-virtual {v1, p1}, Ljava/nio/ByteBuffer;->put(Ljava/nio/ByteBuffer;)Ljava/nio/ByteBuffer;

    .line 205
    iget-object p0, p0, Lorg/codeaurora/snapcam/filter/ClearSightNativeEngine;->mSrcMono:Ljava/util/ArrayList;

    invoke-virtual {p0, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_1
    return-void
.end method

.method private setReferenceMonoResult(Landroid/hardware/camera2/TotalCaptureResult;)V
    .locals 0

    .line 155
    iput-object p1, p0, Lorg/codeaurora/snapcam/filter/ClearSightNativeEngine;->mRefMonoResult:Landroid/hardware/camera2/TotalCaptureResult;

    return-void
.end method


# virtual methods
.method public close()V
    .locals 1

    .line 108
    invoke-virtual {p0}, Lorg/codeaurora/snapcam/filter/ClearSightNativeEngine;->reset()V

    .line 109
    iget-object v0, p0, Lorg/codeaurora/snapcam/filter/ClearSightNativeEngine;->mCache:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    const/4 v0, 0x0

    .line 110
    iput v0, p0, Lorg/codeaurora/snapcam/filter/ClearSightNativeEngine;->mImageWidth:I

    .line 111
    iput v0, p0, Lorg/codeaurora/snapcam/filter/ClearSightNativeEngine;->mImageHeight:I

    .line 112
    iput v0, p0, Lorg/codeaurora/snapcam/filter/ClearSightNativeEngine;->mYStride:I

    .line 113
    iput v0, p0, Lorg/codeaurora/snapcam/filter/ClearSightNativeEngine;->mVUStride:I

    return-void
.end method

.method public getImageCount(Z)I
    .locals 0

    if-eqz p1, :cond_0

    .line 214
    iget-object p0, p0, Lorg/codeaurora/snapcam/filter/ClearSightNativeEngine;->mSrcColor:Ljava/util/ArrayList;

    goto :goto_0

    :cond_0
    iget-object p0, p0, Lorg/codeaurora/snapcam/filter/ClearSightNativeEngine;->mSrcMono:Ljava/util/ArrayList;

    :goto_0
    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    move-result p0

    return p0
.end method

.method public getReferenceImage(Z)Landroid/media/Image;
    .locals 0

    if-eqz p1, :cond_0

    .line 218
    iget-object p0, p0, Lorg/codeaurora/snapcam/filter/ClearSightNativeEngine;->mRefColorImage:Landroid/media/Image;

    goto :goto_0

    :cond_0
    iget-object p0, p0, Lorg/codeaurora/snapcam/filter/ClearSightNativeEngine;->mRefMonoImage:Landroid/media/Image;

    :goto_0
    return-object p0
.end method

.method public getReferenceResult(Z)Landroid/hardware/camera2/TotalCaptureResult;
    .locals 0

    if-eqz p1, :cond_0

    .line 222
    iget-object p0, p0, Lorg/codeaurora/snapcam/filter/ClearSightNativeEngine;->mRefColorResult:Landroid/hardware/camera2/TotalCaptureResult;

    goto :goto_0

    :cond_0
    iget-object p0, p0, Lorg/codeaurora/snapcam/filter/ClearSightNativeEngine;->mRefMonoResult:Landroid/hardware/camera2/TotalCaptureResult;

    :goto_0
    return-object p0
.end method

.method public hasReferenceImage(Z)Z
    .locals 0

    .line 210
    invoke-virtual {p0, p1}, Lorg/codeaurora/snapcam/filter/ClearSightNativeEngine;->getImageCount(Z)I

    move-result p0

    if-lez p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public init(IIILorg/codeaurora/snapcam/filter/ClearSightNativeEngine$CamSystemCalibrationData;)V
    .locals 2

    .line 94
    invoke-virtual {p4}, Lorg/codeaurora/snapcam/filter/ClearSightNativeEngine$CamSystemCalibrationData;->toString()Ljava/lang/String;

    move-result-object p4

    .line 95
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "OTP calibration data: \n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "ClearSightNativeEngine"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 96
    invoke-virtual {p4}, Ljava/lang/String;->getBytes()[B

    move-result-object p4

    iput-object p4, p0, Lorg/codeaurora/snapcam/filter/ClearSightNativeEngine;->mOtpCalibData:[B

    .line 97
    iput p2, p0, Lorg/codeaurora/snapcam/filter/ClearSightNativeEngine;->mImageWidth:I

    .line 98
    iput p3, p0, Lorg/codeaurora/snapcam/filter/ClearSightNativeEngine;->mImageHeight:I

    .line 99
    iput p2, p0, Lorg/codeaurora/snapcam/filter/ClearSightNativeEngine;->mYStride:I

    .line 100
    iput p2, p0, Lorg/codeaurora/snapcam/filter/ClearSightNativeEngine;->mVUStride:I

    :goto_0
    if-lez p1, :cond_0

    .line 102
    new-instance p4, Lorg/codeaurora/snapcam/filter/ClearSightNativeEngine$SourceImage;

    mul-int v0, p2, p3

    div-int/lit8 v1, v0, 0x2

    invoke-direct {p4, p0, v0, v1}, Lorg/codeaurora/snapcam/filter/ClearSightNativeEngine$SourceImage;-><init>(Lorg/codeaurora/snapcam/filter/ClearSightNativeEngine;II)V

    invoke-direct {p0, p4}, Lorg/codeaurora/snapcam/filter/ClearSightNativeEngine;->cacheSourceImage(Lorg/codeaurora/snapcam/filter/ClearSightNativeEngine$SourceImage;)V

    add-int/lit8 p1, p1, -0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public initProcessImage()Z
    .locals 19

    move-object/from16 v0, p0

    .line 265
    iget-object v1, v0, Lorg/codeaurora/snapcam/filter/ClearSightNativeEngine;->mSrcColor:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    iget-object v2, v0, Lorg/codeaurora/snapcam/filter/ClearSightNativeEngine;->mSrcMono:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    const/4 v3, 0x0

    const-string v4, "ClearSightNativeEngine"

    if-eq v1, v2, :cond_0

    .line 267
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "processImage - numImages mismatch - bayer: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, v0, Lorg/codeaurora/snapcam/filter/ClearSightNativeEngine;->mSrcColor:Ljava/util/ArrayList;

    .line 268
    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", mono: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, v0, Lorg/codeaurora/snapcam/filter/ClearSightNativeEngine;->mSrcMono:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 267
    invoke-static {v4, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return v3

    .line 272
    :cond_0
    iget-object v1, v0, Lorg/codeaurora/snapcam/filter/ClearSightNativeEngine;->mSrcColor:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    .line 273
    new-array v2, v1, [Ljava/nio/ByteBuffer;

    .line 274
    new-array v9, v1, [Ljava/nio/ByteBuffer;

    .line 275
    new-array v10, v1, [[F

    .line 276
    new-array v15, v1, [Ljava/nio/ByteBuffer;

    .line 277
    new-array v14, v1, [[F

    .line 279
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "processImage - num Images: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :goto_0
    if-ge v3, v1, :cond_1

    .line 282
    iget-object v5, v0, Lorg/codeaurora/snapcam/filter/ClearSightNativeEngine;->mSrcColor:Ljava/util/ArrayList;

    invoke-virtual {v5, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lorg/codeaurora/snapcam/filter/ClearSightNativeEngine$SourceImage;

    .line 283
    iget-object v6, v0, Lorg/codeaurora/snapcam/filter/ClearSightNativeEngine;->mSrcMono:Ljava/util/ArrayList;

    invoke-virtual {v6, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lorg/codeaurora/snapcam/filter/ClearSightNativeEngine$SourceImage;

    .line 285
    iget-object v7, v5, Lorg/codeaurora/snapcam/filter/ClearSightNativeEngine$SourceImage;->mY:Ljava/nio/ByteBuffer;

    aput-object v7, v2, v3

    .line 286
    iget-object v7, v5, Lorg/codeaurora/snapcam/filter/ClearSightNativeEngine$SourceImage;->mVU:Ljava/nio/ByteBuffer;

    aput-object v7, v9, v3

    .line 287
    iget-object v5, v5, Lorg/codeaurora/snapcam/filter/ClearSightNativeEngine$SourceImage;->mMetadata:[F

    aput-object v5, v10, v3

    .line 289
    iget-object v5, v6, Lorg/codeaurora/snapcam/filter/ClearSightNativeEngine$SourceImage;->mY:Ljava/nio/ByteBuffer;

    aput-object v5, v15, v3

    .line 290
    iget-object v5, v6, Lorg/codeaurora/snapcam/filter/ClearSightNativeEngine$SourceImage;->mMetadata:[F

    aput-object v5, v14, v3

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 293
    :cond_1
    iget-object v3, v0, Lorg/codeaurora/snapcam/filter/ClearSightNativeEngine;->mRefMonoResult:Landroid/hardware/camera2/TotalCaptureResult;

    sget-object v5, Landroid/hardware/camera2/CaptureResult;->SENSOR_SENSITIVITY:Landroid/hardware/camera2/CaptureResult$Key;

    invoke-virtual {v3, v5}, Landroid/hardware/camera2/TotalCaptureResult;->get(Landroid/hardware/camera2/CaptureResult$Key;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    move/from16 v16, v3

    .line 294
    iget-object v5, v0, Lorg/codeaurora/snapcam/filter/ClearSightNativeEngine;->mRefMonoResult:Landroid/hardware/camera2/TotalCaptureResult;

    sget-object v6, Landroid/hardware/camera2/CaptureResult;->SENSOR_EXPOSURE_TIME:Landroid/hardware/camera2/CaptureResult$Key;

    invoke-virtual {v5, v6}, Landroid/hardware/camera2/TotalCaptureResult;->get(Landroid/hardware/camera2/CaptureResult$Key;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Long;

    invoke-virtual {v5}, Ljava/lang/Long;->longValue()J

    move-result-wide v5

    const-wide/32 v7, 0x186a0

    .line 296
    div-long v7, v5, v7

    .line 298
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "processImage - iso: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " exposure ms: "

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v7, v8}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v4, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 299
    iget v11, v0, Lorg/codeaurora/snapcam/filter/ClearSightNativeEngine;->mImageWidth:I

    move v5, v11

    iget v12, v0, Lorg/codeaurora/snapcam/filter/ClearSightNativeEngine;->mImageHeight:I

    move v6, v12

    iget v13, v0, Lorg/codeaurora/snapcam/filter/ClearSightNativeEngine;->mYStride:I

    move-wide v3, v7

    move v7, v13

    iget v8, v0, Lorg/codeaurora/snapcam/filter/ClearSightNativeEngine;->mVUStride:I

    move-object/from16 v17, v14

    iget-object v14, v0, Lorg/codeaurora/snapcam/filter/ClearSightNativeEngine;->mOtpCalibData:[B

    long-to-int v3, v3

    move-object/from16 v18, v15

    move v15, v3

    move-object/from16 v0, p0

    move-object v3, v9

    move-object v4, v10

    move-object/from16 v9, v18

    move-object/from16 v10, v17

    invoke-direct/range {v0 .. v16}, Lorg/codeaurora/snapcam/filter/ClearSightNativeEngine;->nativeClearSightProcessInit(I[Ljava/nio/ByteBuffer;[Ljava/nio/ByteBuffer;[[FIIII[Ljava/nio/ByteBuffer;[[FIII[BII)Z

    move-result v0

    return v0
.end method

.method public isLibLoaded()Z
    .locals 0

    .line 117
    sget-boolean p0, Lorg/codeaurora/snapcam/filter/ClearSightNativeEngine;->mLibLoaded:Z

    return p0
.end method

.method public processImage(Lorg/codeaurora/snapcam/filter/ClearSightNativeEngine$ClearsightImage;)Z
    .locals 8

    .line 307
    invoke-virtual {p1}, Lorg/codeaurora/snapcam/filter/ClearSightNativeEngine$ClearsightImage;->getYBuffer()Ljava/nio/ByteBuffer;

    move-result-object v1

    .line 308
    invoke-virtual {p1}, Lorg/codeaurora/snapcam/filter/ClearSightNativeEngine$ClearsightImage;->getVUBuffer()Ljava/nio/ByteBuffer;

    move-result-object v2

    const/4 v0, 0x4

    new-array v6, v0, [I

    .line 311
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "processImage - dst size - y: "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 312
    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->capacity()I

    move-result v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " vu: "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->capacity()I

    move-result v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v7, "ClearSightNativeEngine"

    .line 311
    invoke-static {v7, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 314
    iget v3, p0, Lorg/codeaurora/snapcam/filter/ClearSightNativeEngine;->mYStride:I

    iget v4, p0, Lorg/codeaurora/snapcam/filter/ClearSightNativeEngine;->mVUStride:I

    move-object v0, p0

    move-object v5, v6

    invoke-direct/range {v0 .. v5}, Lorg/codeaurora/snapcam/filter/ClearSightNativeEngine;->nativeClearSightProcess(Ljava/nio/ByteBuffer;Ljava/nio/ByteBuffer;II[I)Z

    move-result p0

    .line 316
    invoke-virtual {p1, v6}, Lorg/codeaurora/snapcam/filter/ClearSightNativeEngine$ClearsightImage;->setRoiRect([I)V

    .line 318
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "processImage - roiRect: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 319
    invoke-virtual {p1}, Lorg/codeaurora/snapcam/filter/ClearSightNativeEngine$ClearsightImage;->getRoiRect()Landroid/graphics/Rect;

    move-result-object p1

    invoke-virtual {p1}, Landroid/graphics/Rect;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 318
    invoke-static {v7, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return p0
.end method

.method public registerImage(ZLandroid/media/Image;)Z
    .locals 14

    move-object v0, p0

    if-eqz p1, :cond_0

    .line 226
    iget-object v1, v0, Lorg/codeaurora/snapcam/filter/ClearSightNativeEngine;->mSrcColor:Ljava/util/ArrayList;

    goto :goto_0

    :cond_0
    iget-object v1, v0, Lorg/codeaurora/snapcam/filter/ClearSightNativeEngine;->mSrcMono:Ljava/util/ArrayList;

    :goto_0
    move-object v11, v1

    .line 227
    invoke-interface {v11}, Ljava/util/List;->isEmpty()Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_1

    const-string v0, "ClearSightNativeEngine"

    const-string v1, "reference image not yet set"

    .line 228
    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return v2

    .line 232
    :cond_1
    invoke-direct {p0}, Lorg/codeaurora/snapcam/filter/ClearSightNativeEngine;->getNewSourceImage()Lorg/codeaurora/snapcam/filter/ClearSightNativeEngine$SourceImage;

    move-result-object v12

    .line 233
    invoke-interface {v11, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/codeaurora/snapcam/filter/ClearSightNativeEngine$SourceImage;

    .line 234
    invoke-virtual/range {p2 .. p2}, Landroid/media/Image;->getPlanes()[Landroid/media/Image$Plane;

    move-result-object v3

    .line 235
    aget-object v4, v3, v2

    invoke-virtual {v4}, Landroid/media/Image$Plane;->getBuffer()Ljava/nio/ByteBuffer;

    move-result-object v4

    .line 236
    iget-object v1, v1, Lorg/codeaurora/snapcam/filter/ClearSightNativeEngine$SourceImage;->mY:Ljava/nio/ByteBuffer;

    .line 237
    iget-object v8, v12, Lorg/codeaurora/snapcam/filter/ClearSightNativeEngine$SourceImage;->mY:Ljava/nio/ByteBuffer;

    .line 238
    aget-object v5, v3, v2

    invoke-virtual {v5}, Landroid/media/Image$Plane;->getRowStride()I

    move-result v6

    if-eqz p1, :cond_2

    const/4 v2, 0x2

    .line 244
    aget-object v5, v3, v2

    invoke-virtual {v5}, Landroid/media/Image$Plane;->getBuffer()Ljava/nio/ByteBuffer;

    move-result-object v5

    .line 245
    iget-object v7, v12, Lorg/codeaurora/snapcam/filter/ClearSightNativeEngine$SourceImage;->mVU:Ljava/nio/ByteBuffer;

    .line 246
    aget-object v2, v3, v2

    invoke-virtual {v2}, Landroid/media/Image$Plane;->getRowStride()I

    move-result v2

    move-object v3, v5

    move-object v9, v7

    move v7, v2

    goto :goto_1

    :cond_2
    const/4 v3, 0x0

    move v7, v2

    move-object v9, v3

    .line 249
    :goto_1
    iget-object v10, v12, Lorg/codeaurora/snapcam/filter/ClearSightNativeEngine$SourceImage;->mMetadata:[F

    .line 251
    iget v5, v0, Lorg/codeaurora/snapcam/filter/ClearSightNativeEngine;->mImageWidth:I

    iget v13, v0, Lorg/codeaurora/snapcam/filter/ClearSightNativeEngine;->mImageHeight:I

    move-object v0, p0

    move-object v2, v4

    move v4, v5

    move v5, v13

    invoke-direct/range {v0 .. v10}, Lorg/codeaurora/snapcam/filter/ClearSightNativeEngine;->nativeClearSightRegisterImage(Ljava/nio/ByteBuffer;Ljava/nio/ByteBuffer;Ljava/nio/ByteBuffer;IIIILjava/nio/ByteBuffer;Ljava/nio/ByteBuffer;[F)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 256
    invoke-interface {v11, v12}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 259
    :cond_3
    invoke-virtual/range {p2 .. p2}, Landroid/media/Image;->close()V

    return v0
.end method

.method public reset()V
    .locals 2

    .line 121
    :goto_0
    iget-object v0, p0, Lorg/codeaurora/snapcam/filter/ClearSightNativeEngine;->mSrcColor:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 122
    iget-object v0, p0, Lorg/codeaurora/snapcam/filter/ClearSightNativeEngine;->mSrcColor:Ljava/util/ArrayList;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/codeaurora/snapcam/filter/ClearSightNativeEngine$SourceImage;

    invoke-direct {p0, v0}, Lorg/codeaurora/snapcam/filter/ClearSightNativeEngine;->cacheSourceImage(Lorg/codeaurora/snapcam/filter/ClearSightNativeEngine$SourceImage;)V

    goto :goto_0

    .line 124
    :cond_0
    :goto_1
    iget-object v0, p0, Lorg/codeaurora/snapcam/filter/ClearSightNativeEngine;->mSrcMono:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1

    .line 125
    iget-object v0, p0, Lorg/codeaurora/snapcam/filter/ClearSightNativeEngine;->mSrcMono:Ljava/util/ArrayList;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/codeaurora/snapcam/filter/ClearSightNativeEngine$SourceImage;

    invoke-direct {p0, v0}, Lorg/codeaurora/snapcam/filter/ClearSightNativeEngine;->cacheSourceImage(Lorg/codeaurora/snapcam/filter/ClearSightNativeEngine$SourceImage;)V

    goto :goto_1

    :cond_1
    const/4 v0, 0x0

    .line 127
    invoke-direct {p0, v0}, Lorg/codeaurora/snapcam/filter/ClearSightNativeEngine;->setReferenceColorImage(Landroid/media/Image;)V

    .line 128
    invoke-direct {p0, v0}, Lorg/codeaurora/snapcam/filter/ClearSightNativeEngine;->setReferenceMonoImage(Landroid/media/Image;)V

    .line 129
    invoke-direct {p0, v0}, Lorg/codeaurora/snapcam/filter/ClearSightNativeEngine;->setReferenceColorResult(Landroid/hardware/camera2/TotalCaptureResult;)V

    .line 130
    invoke-direct {p0, v0}, Lorg/codeaurora/snapcam/filter/ClearSightNativeEngine;->setReferenceMonoResult(Landroid/hardware/camera2/TotalCaptureResult;)V

    return-void
.end method

.method public setReferenceImage(ZLandroid/media/Image;)V
    .locals 0

    if-eqz p1, :cond_0

    .line 160
    invoke-direct {p0, p2}, Lorg/codeaurora/snapcam/filter/ClearSightNativeEngine;->setReferenceColorImage(Landroid/media/Image;)V

    goto :goto_0

    .line 162
    :cond_0
    invoke-direct {p0, p2}, Lorg/codeaurora/snapcam/filter/ClearSightNativeEngine;->setReferenceMonoImage(Landroid/media/Image;)V

    :goto_0
    return-void
.end method

.method public setReferenceResult(ZLandroid/hardware/camera2/TotalCaptureResult;)V
    .locals 0

    if-eqz p1, :cond_0

    .line 145
    invoke-direct {p0, p2}, Lorg/codeaurora/snapcam/filter/ClearSightNativeEngine;->setReferenceColorResult(Landroid/hardware/camera2/TotalCaptureResult;)V

    goto :goto_0

    .line 147
    :cond_0
    invoke-direct {p0, p2}, Lorg/codeaurora/snapcam/filter/ClearSightNativeEngine;->setReferenceMonoResult(Landroid/hardware/camera2/TotalCaptureResult;)V

    :goto_0
    return-void
.end method
