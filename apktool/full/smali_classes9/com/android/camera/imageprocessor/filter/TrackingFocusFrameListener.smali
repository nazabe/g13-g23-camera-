.class public Lcom/android/camera/imageprocessor/filter/TrackingFocusFrameListener;
.super Ljava/lang/Object;
.source "TrackingFocusFrameListener.java"

# interfaces
.implements Lcom/android/camera/imageprocessor/filter/ImageFilter;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/camera/imageprocessor/filter/TrackingFocusFrameListener$OperationMode;,
        Lcom/android/camera/imageprocessor/filter/TrackingFocusFrameListener$Precision;,
        Lcom/android/camera/imageprocessor/filter/TrackingFocusFrameListener$Result;
    }
.end annotation


# static fields
.field public static final MAX_NUM_TRACKED_OBJECTS:I = 0x3

.field public static final PENDING_REGISTRATION:J = 0x1L

.field private static TAG:Ljava/lang/String; = "TrackingFocusFrameListener"

.field private static mIsSupported:Z = false


# instance fields
.field private imageRect:Landroid/graphics/Rect;

.field mHeight:I

.field private mInputCords:[I

.field private mIsFirstTime:Z

.field private mIsInitialzed:Z

.field private mModule:Lcom/android/camera/CaptureModule;

.field mStrideVU:I

.field mStrideY:I

.field private mTrackedId:J

.field private mTrackingFocusRender:Lcom/android/camera/ui/TrackingFocusRenderer;

.field mWidth:I

.field yvuBytes:[B


# direct methods
.method static constructor <clinit>()V
    .locals 2

    :try_start_0
    const-string v0, "jni_trackingfocus"

    .line 291
    invoke-static {v0}, Ljava/lang/System;->loadLibrary(Ljava/lang/String;)V

    const/4 v0, 0x1

    .line 292
    sput-boolean v0, Lcom/android/camera/imageprocessor/filter/TrackingFocusFrameListener;->mIsSupported:Z
    :try_end_0
    .catch Ljava/lang/UnsatisfiedLinkError; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 294
    sget-object v1, Lcom/android/camera/imageprocessor/filter/TrackingFocusFrameListener;->TAG:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/UnsatisfiedLinkError;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v0, 0x0

    .line 295
    sput-boolean v0, Lcom/android/camera/imageprocessor/filter/TrackingFocusFrameListener;->mIsSupported:Z

    :goto_0
    return-void
.end method

.method public constructor <init>(Lcom/android/camera/CaptureModule;)V
    .locals 2

    .line 81
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-wide/16 v0, 0x1

    .line 62
    iput-wide v0, p0, Lcom/android/camera/imageprocessor/filter/TrackingFocusFrameListener;->mTrackedId:J

    const/4 v0, 0x0

    .line 63
    iput-boolean v0, p0, Lcom/android/camera/imageprocessor/filter/TrackingFocusFrameListener;->mIsInitialzed:Z

    const/4 v0, 0x0

    .line 65
    iput-object v0, p0, Lcom/android/camera/imageprocessor/filter/TrackingFocusFrameListener;->yvuBytes:[B

    .line 66
    iput-object v0, p0, Lcom/android/camera/imageprocessor/filter/TrackingFocusFrameListener;->mInputCords:[I

    const/4 v0, 0x1

    .line 67
    iput-boolean v0, p0, Lcom/android/camera/imageprocessor/filter/TrackingFocusFrameListener;->mIsFirstTime:Z

    .line 82
    iput-object p1, p0, Lcom/android/camera/imageprocessor/filter/TrackingFocusFrameListener;->mModule:Lcom/android/camera/CaptureModule;

    return-void
.end method

.method private getMinFrameSize()I
    .locals 1

    .line 247
    iget v0, p0, Lcom/android/camera/imageprocessor/filter/TrackingFocusFrameListener;->mStrideY:I

    iget-object p0, p0, Lcom/android/camera/imageprocessor/filter/TrackingFocusFrameListener;->imageRect:Landroid/graphics/Rect;

    iget p0, p0, Landroid/graphics/Rect;->bottom:I

    mul-int/2addr v0, p0

    mul-int/lit8 v0, v0, 0x3

    div-int/lit8 v0, v0, 0x2

    return v0
.end method

.method public static isSupportedStatic()Z
    .locals 1

    .line 261
    sget-boolean v0, Lcom/android/camera/imageprocessor/filter/TrackingFocusFrameListener;->mIsSupported:Z

    return v0
.end method

.method private native nGetMaxRoiDimension()I
.end method

.method private native nGetMinRoiDimension()I
.end method

.method private native nInit(IIIII)I
.end method

.method private native nRegisterObjectByPoint([BIIZ)J
.end method

.method private native nRegisterObjectByRect([BIIII)J
.end method

.method private native nRelease()V
.end method

.method private native nTrackObjects([B)[I
.end method

.method private native nUnregisterObject(J)V
.end method


# virtual methods
.method public addImage(Ljava/nio/ByteBuffer;Ljava/nio/ByteBuffer;ILjava/lang/Object;)V
    .locals 4

    .line 127
    iget-object p3, p0, Lcom/android/camera/imageprocessor/filter/TrackingFocusFrameListener;->yvuBytes:[B

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->remaining()I

    move-result p4

    const/4 v0, 0x0

    invoke-virtual {p1, p3, v0, p4}, Ljava/nio/ByteBuffer;->get([BII)Ljava/nio/ByteBuffer;

    .line 128
    iget-object p1, p0, Lcom/android/camera/imageprocessor/filter/TrackingFocusFrameListener;->yvuBytes:[B

    iget p3, p0, Lcom/android/camera/imageprocessor/filter/TrackingFocusFrameListener;->mStrideY:I

    iget p4, p0, Lcom/android/camera/imageprocessor/filter/TrackingFocusFrameListener;->mHeight:I

    mul-int/2addr p3, p4

    invoke-virtual {p2}, Ljava/nio/ByteBuffer;->remaining()I

    move-result p4

    invoke-virtual {p2, p1, p3, p4}, Ljava/nio/ByteBuffer;->get([BII)Ljava/nio/ByteBuffer;

    .line 129
    iget-object p1, p0, Lcom/android/camera/imageprocessor/filter/TrackingFocusFrameListener;->mTrackingFocusRender:Lcom/android/camera/ui/TrackingFocusRenderer;

    iget p2, p0, Lcom/android/camera/imageprocessor/filter/TrackingFocusFrameListener;->mWidth:I

    iget p3, p0, Lcom/android/camera/imageprocessor/filter/TrackingFocusFrameListener;->mHeight:I

    invoke-virtual {p1, p2, p3}, Lcom/android/camera/ui/TrackingFocusRenderer;->getInputCords(II)[I

    move-result-object p1

    const/4 p2, 0x1

    const-wide/16 p3, 0x1

    if-eqz p1, :cond_1

    .line 131
    iget-wide v1, p0, Lcom/android/camera/imageprocessor/filter/TrackingFocusFrameListener;->mTrackedId:J

    cmp-long v3, v1, p3

    if-eqz v3, :cond_0

    .line 132
    invoke-virtual {p0, v1, v2}, Lcom/android/camera/imageprocessor/filter/TrackingFocusFrameListener;->unregisterObject(J)V

    .line 133
    iput-wide p3, p0, Lcom/android/camera/imageprocessor/filter/TrackingFocusFrameListener;->mTrackedId:J

    .line 135
    :cond_0
    iput-boolean p2, p0, Lcom/android/camera/imageprocessor/filter/TrackingFocusFrameListener;->mIsFirstTime:Z

    .line 136
    iput-object p1, p0, Lcom/android/camera/imageprocessor/filter/TrackingFocusFrameListener;->mInputCords:[I

    .line 138
    :cond_1
    iget-object p1, p0, Lcom/android/camera/imageprocessor/filter/TrackingFocusFrameListener;->mInputCords:[I

    if-eqz p1, :cond_3

    .line 139
    iget-wide v1, p0, Lcom/android/camera/imageprocessor/filter/TrackingFocusFrameListener;->mTrackedId:J

    cmp-long p1, v1, p3

    if-nez p1, :cond_2

    .line 141
    :try_start_0
    iget-object p1, p0, Lcom/android/camera/imageprocessor/filter/TrackingFocusFrameListener;->yvuBytes:[B

    new-instance v1, Landroid/graphics/Point;

    iget-object v2, p0, Lcom/android/camera/imageprocessor/filter/TrackingFocusFrameListener;->mInputCords:[I

    aget v3, v2, v0

    aget p2, v2, p2

    invoke-direct {v1, v3, p2}, Landroid/graphics/Point;-><init>(II)V

    iget-boolean p2, p0, Lcom/android/camera/imageprocessor/filter/TrackingFocusFrameListener;->mIsFirstTime:Z

    invoke-virtual {p0, p1, v1, p2}, Lcom/android/camera/imageprocessor/filter/TrackingFocusFrameListener;->registerObject([BLandroid/graphics/Point;Z)J

    move-result-wide p1

    iput-wide p1, p0, Lcom/android/camera/imageprocessor/filter/TrackingFocusFrameListener;->mTrackedId:J

    .line 142
    iput-boolean v0, p0, Lcom/android/camera/imageprocessor/filter/TrackingFocusFrameListener;->mIsFirstTime:Z
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 144
    iput-wide p3, p0, Lcom/android/camera/imageprocessor/filter/TrackingFocusFrameListener;->mTrackedId:J

    .line 145
    sget-object p2, Lcom/android/camera/imageprocessor/filter/TrackingFocusFrameListener;->TAG:Ljava/lang/String;

    invoke-virtual {p1}, Ljava/lang/IllegalArgumentException;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p2, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 148
    :cond_2
    :goto_0
    iget-wide p1, p0, Lcom/android/camera/imageprocessor/filter/TrackingFocusFrameListener;->mTrackedId:J

    cmp-long p1, p1, p3

    if-eqz p1, :cond_3

    .line 149
    iget-object p1, p0, Lcom/android/camera/imageprocessor/filter/TrackingFocusFrameListener;->mTrackingFocusRender:Lcom/android/camera/ui/TrackingFocusRenderer;

    iget-object p2, p0, Lcom/android/camera/imageprocessor/filter/TrackingFocusFrameListener;->yvuBytes:[B

    invoke-virtual {p0, p2}, Lcom/android/camera/imageprocessor/filter/TrackingFocusFrameListener;->trackObjects([B)Lcom/android/camera/imageprocessor/filter/TrackingFocusFrameListener$Result;

    move-result-object p2

    iget p3, p0, Lcom/android/camera/imageprocessor/filter/TrackingFocusFrameListener;->mWidth:I

    iget p0, p0, Lcom/android/camera/imageprocessor/filter/TrackingFocusFrameListener;->mHeight:I

    invoke-virtual {p1, p2, p3, p0}, Lcom/android/camera/ui/TrackingFocusRenderer;->putRegisteredCords(Lcom/android/camera/imageprocessor/filter/TrackingFocusFrameListener$Result;II)V

    :cond_3
    return-void
.end method

.method public deinit()V
    .locals 1

    .line 119
    iget-boolean v0, p0, Lcom/android/camera/imageprocessor/filter/TrackingFocusFrameListener;->mIsInitialzed:Z

    if-eqz v0, :cond_0

    .line 120
    invoke-direct {p0}, Lcom/android/camera/imageprocessor/filter/TrackingFocusFrameListener;->nRelease()V

    const/4 v0, 0x0

    .line 121
    iput-boolean v0, p0, Lcom/android/camera/imageprocessor/filter/TrackingFocusFrameListener;->mIsInitialzed:Z

    :cond_0
    return-void
.end method

.method public getMaxRoiDimension()I
    .locals 1

    .line 180
    iget-boolean v0, p0, Lcom/android/camera/imageprocessor/filter/TrackingFocusFrameListener;->mIsInitialzed:Z

    if-eqz v0, :cond_0

    .line 184
    invoke-direct {p0}, Lcom/android/camera/imageprocessor/filter/TrackingFocusFrameListener;->nGetMaxRoiDimension()I

    move-result p0

    return p0

    .line 181
    :cond_0
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string v0, "already released"

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public getMinRoiDimension()I
    .locals 1

    .line 172
    iget-boolean v0, p0, Lcom/android/camera/imageprocessor/filter/TrackingFocusFrameListener;->mIsInitialzed:Z

    if-eqz v0, :cond_0

    .line 176
    invoke-direct {p0}, Lcom/android/camera/imageprocessor/filter/TrackingFocusFrameListener;->nGetMinRoiDimension()I

    move-result p0

    return p0

    .line 173
    :cond_0
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string v0, "already released"

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public getNumRequiredImage()I
    .locals 0

    .line 0
    const/4 p0, 0x1

    return p0
.end method

.method public getStringName()Ljava/lang/String;
    .locals 0

    .line 0
    const-string p0, "TrackingFocusFrameListener"

    return-object p0
.end method

.method public init(IIII)V
    .locals 6

    .line 102
    iput p1, p0, Lcom/android/camera/imageprocessor/filter/TrackingFocusFrameListener;->mWidth:I

    .line 103
    iput p2, p0, Lcom/android/camera/imageprocessor/filter/TrackingFocusFrameListener;->mHeight:I

    .line 104
    iput p3, p0, Lcom/android/camera/imageprocessor/filter/TrackingFocusFrameListener;->mStrideY:I

    .line 105
    iput p4, p0, Lcom/android/camera/imageprocessor/filter/TrackingFocusFrameListener;->mStrideVU:I

    .line 106
    iget-boolean p3, p0, Lcom/android/camera/imageprocessor/filter/TrackingFocusFrameListener;->mIsInitialzed:Z

    if-nez p3, :cond_1

    .line 107
    sget-object p3, Lcom/android/camera/imageprocessor/filter/TrackingFocusFrameListener$OperationMode;->PERFORMANCE:Lcom/android/camera/imageprocessor/filter/TrackingFocusFrameListener$OperationMode;

    invoke-virtual {p3}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    sget-object p3, Lcom/android/camera/imageprocessor/filter/TrackingFocusFrameListener$Precision;->HIGH:Lcom/android/camera/imageprocessor/filter/TrackingFocusFrameListener$Precision;

    invoke-virtual {p3}, Ljava/lang/Enum;->ordinal()I

    move-result v2

    iget v3, p0, Lcom/android/camera/imageprocessor/filter/TrackingFocusFrameListener;->mWidth:I

    iget v4, p0, Lcom/android/camera/imageprocessor/filter/TrackingFocusFrameListener;->mHeight:I

    iget v5, p0, Lcom/android/camera/imageprocessor/filter/TrackingFocusFrameListener;->mStrideY:I

    move-object v0, p0

    invoke-direct/range {v0 .. v5}, Lcom/android/camera/imageprocessor/filter/TrackingFocusFrameListener;->nInit(IIIII)I

    move-result p3

    if-gez p3, :cond_0

    .line 108
    sget-object p3, Lcom/android/camera/imageprocessor/filter/TrackingFocusFrameListener;->TAG:Ljava/lang/String;

    const-string p4, "Initialization failed."

    invoke-static {p3, p4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 110
    :cond_0
    new-instance p3, Landroid/graphics/Rect;

    const/4 p4, 0x0

    invoke-direct {p3, p4, p4, p1, p2}, Landroid/graphics/Rect;-><init>(IIII)V

    iput-object p3, p0, Lcom/android/camera/imageprocessor/filter/TrackingFocusFrameListener;->imageRect:Landroid/graphics/Rect;

    .line 111
    iget-object p1, p0, Lcom/android/camera/imageprocessor/filter/TrackingFocusFrameListener;->mModule:Lcom/android/camera/CaptureModule;

    invoke-virtual {p1}, Lcom/android/camera/CaptureModule;->getTrackingForcusRenderer()Lcom/android/camera/ui/TrackingFocusRenderer;

    move-result-object p1

    iput-object p1, p0, Lcom/android/camera/imageprocessor/filter/TrackingFocusFrameListener;->mTrackingFocusRender:Lcom/android/camera/ui/TrackingFocusRenderer;

    .line 112
    iget p1, p0, Lcom/android/camera/imageprocessor/filter/TrackingFocusFrameListener;->mStrideY:I

    iget p2, p0, Lcom/android/camera/imageprocessor/filter/TrackingFocusFrameListener;->mHeight:I

    mul-int/2addr p1, p2

    mul-int/lit8 p1, p1, 0x3

    div-int/lit8 p1, p1, 0x2

    new-array p1, p1, [B

    iput-object p1, p0, Lcom/android/camera/imageprocessor/filter/TrackingFocusFrameListener;->yvuBytes:[B

    const/4 p1, 0x1

    .line 113
    iput-boolean p1, p0, Lcom/android/camera/imageprocessor/filter/TrackingFocusFrameListener;->mIsInitialzed:Z

    :cond_1
    return-void
.end method

.method public isFrameListener()Z
    .locals 0

    .line 0
    const/4 p0, 0x1

    return p0
.end method

.method public isManualMode()Z
    .locals 0

    .line 0
    const/4 p0, 0x0

    return p0
.end method

.method public isSupported()Z
    .locals 0

    .line 257
    sget-boolean p0, Lcom/android/camera/imageprocessor/filter/TrackingFocusFrameListener;->mIsSupported:Z

    return p0
.end method

.method public manualCapture(Landroid/hardware/camera2/CaptureRequest$Builder;Landroid/hardware/camera2/CameraCaptureSession;Landroid/hardware/camera2/CameraCaptureSession$CaptureCallback;Landroid/os/Handler;)V
    .locals 0

    .line 0
    return-void
.end method

.method public processImage()Lcom/android/camera/imageprocessor/filter/ImageFilter$ResultImage;
    .locals 0

    .line 0
    const/4 p0, 0x0

    return-object p0
.end method

.method public registerObject([BLandroid/graphics/Point;Z)J
    .locals 3

    if-eqz p1, :cond_3

    .line 207
    array-length v0, p1

    invoke-direct {p0}, Lcom/android/camera/imageprocessor/filter/TrackingFocusFrameListener;->getMinFrameSize()I

    move-result v1

    if-lt v0, v1, :cond_3

    if-eqz p2, :cond_2

    .line 210
    iget-object v0, p0, Lcom/android/camera/imageprocessor/filter/TrackingFocusFrameListener;->imageRect:Landroid/graphics/Rect;

    iget v1, p2, Landroid/graphics/Point;->x:I

    iget v2, p2, Landroid/graphics/Point;->y:I

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Rect;->contains(II)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 212
    iget-boolean v0, p0, Lcom/android/camera/imageprocessor/filter/TrackingFocusFrameListener;->mIsInitialzed:Z

    if-eqz v0, :cond_1

    .line 215
    iget v0, p2, Landroid/graphics/Point;->x:I

    iget p2, p2, Landroid/graphics/Point;->y:I

    invoke-direct {p0, p1, v0, p2, p3}, Lcom/android/camera/imageprocessor/filter/TrackingFocusFrameListener;->nRegisterObjectByPoint([BIIZ)J

    move-result-wide p1

    const-wide/16 v0, 0x0

    cmp-long p3, p1, v0

    if-nez p3, :cond_0

    const-wide/16 p1, 0x1

    .line 219
    :cond_0
    iput-wide p1, p0, Lcom/android/camera/imageprocessor/filter/TrackingFocusFrameListener;->mTrackedId:J

    return-wide p1

    .line 213
    :cond_1
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "already released"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 211
    :cond_2
    new-instance p1, Ljava/lang/IllegalArgumentException;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "point is outside the image frame: "

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lcom/android/camera/imageprocessor/filter/TrackingFocusFrameListener;->imageRect:Landroid/graphics/Rect;

    invoke-virtual {p0}, Landroid/graphics/Rect;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 208
    :cond_3
    new-instance p2, Ljava/lang/IllegalArgumentException;

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "imageDataNV21 null or too small to encode frame"

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    array-length p1, p1

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " "

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 209
    invoke-direct {p0}, Lcom/android/camera/imageprocessor/filter/TrackingFocusFrameListener;->getMinFrameSize()I

    move-result p0

    invoke-virtual {p3, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p2, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p2
.end method

.method public registerObject([BLandroid/graphics/Rect;)J
    .locals 7

    if-eqz p1, :cond_3

    .line 189
    array-length v0, p1

    invoke-direct {p0}, Lcom/android/camera/imageprocessor/filter/TrackingFocusFrameListener;->getMinFrameSize()I

    move-result v1

    if-lt v0, v1, :cond_3

    if-eqz p2, :cond_2

    .line 191
    invoke-virtual {p2}, Landroid/graphics/Rect;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_2

    iget-object v0, p0, Lcom/android/camera/imageprocessor/filter/TrackingFocusFrameListener;->imageRect:Landroid/graphics/Rect;

    invoke-virtual {v0, p2}, Landroid/graphics/Rect;->contains(Landroid/graphics/Rect;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 194
    iget-boolean v0, p0, Lcom/android/camera/imageprocessor/filter/TrackingFocusFrameListener;->mIsInitialzed:Z

    if-eqz v0, :cond_1

    .line 197
    iget v3, p2, Landroid/graphics/Rect;->left:I

    iget v4, p2, Landroid/graphics/Rect;->top:I

    iget v5, p2, Landroid/graphics/Rect;->right:I

    iget v6, p2, Landroid/graphics/Rect;->bottom:I

    move-object v1, p0

    move-object v2, p1

    invoke-direct/range {v1 .. v6}, Lcom/android/camera/imageprocessor/filter/TrackingFocusFrameListener;->nRegisterObjectByRect([BIIII)J

    move-result-wide p1

    const-wide/16 v0, 0x0

    cmp-long v0, p1, v0

    if-nez v0, :cond_0

    const-wide/16 p1, 0x1

    .line 201
    :cond_0
    iput-wide p1, p0, Lcom/android/camera/imageprocessor/filter/TrackingFocusFrameListener;->mTrackedId:J

    return-wide p1

    .line 195
    :cond_1
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "already released"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 192
    :cond_2
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "rect must be non-empty and be entirely inside the frame"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 190
    :cond_3
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "imageDataNV21 null or too small to encode frame"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public setRequiredImages(Landroid/hardware/camera2/CaptureRequest$Builder;)Ljava/util/List;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/hardware/camera2/CaptureRequest$Builder;",
            ")",
            "Ljava/util/List<",
            "Landroid/hardware/camera2/CaptureRequest;",
            ">;"
        }
    .end annotation

    .line 0
    const/4 p0, 0x0

    return-object p0
.end method

.method public trackObjects([B)Lcom/android/camera/imageprocessor/filter/TrackingFocusFrameListener$Result;
    .locals 8

    if-eqz p1, :cond_1

    .line 235
    array-length v0, p1

    invoke-direct {p0}, Lcom/android/camera/imageprocessor/filter/TrackingFocusFrameListener;->getMinFrameSize()I

    move-result v1

    if-ge v0, v1, :cond_0

    goto :goto_0

    .line 238
    :cond_0
    iget-boolean v0, p0, Lcom/android/camera/imageprocessor/filter/TrackingFocusFrameListener;->mIsInitialzed:Z

    if-nez v0, :cond_2

    .line 239
    sget-object v0, Lcom/android/camera/imageprocessor/filter/TrackingFocusFrameListener;->TAG:Ljava/lang/String;

    const-string v1, "It\'s released"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_1

    .line 236
    :cond_1
    :goto_0
    sget-object v0, Lcom/android/camera/imageprocessor/filter/TrackingFocusFrameListener;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "imageDataNV21 null or too small to encode frame "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    array-length v2, p1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 237
    invoke-direct {p0}, Lcom/android/camera/imageprocessor/filter/TrackingFocusFrameListener;->getMinFrameSize()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 236
    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 242
    :cond_2
    :goto_1
    invoke-direct {p0, p1}, Lcom/android/camera/imageprocessor/filter/TrackingFocusFrameListener;->nTrackObjects([B)[I

    move-result-object p0

    .line 243
    new-instance p1, Lcom/android/camera/imageprocessor/filter/TrackingFocusFrameListener$Result;

    const/4 v0, 0x0

    aget v1, p0, v0

    const/4 v0, 0x1

    aget v2, p0, v0

    const/4 v0, 0x2

    aget v3, p0, v0

    const/4 v0, 0x3

    aget v4, p0, v0

    const/4 v0, 0x4

    aget v5, p0, v0

    const/4 v0, 0x5

    aget v6, p0, v0

    const/4 v7, 0x0

    move-object v0, p1

    invoke-direct/range {v0 .. v7}, Lcom/android/camera/imageprocessor/filter/TrackingFocusFrameListener$Result;-><init>(IIIIIILcom/android/camera/imageprocessor/filter/TrackingFocusFrameListener$1;)V

    return-object p1
.end method

.method public unregisterObject(J)V
    .locals 2

    const-wide/16 v0, 0x1

    cmp-long v0, p1, v0

    if-nez v0, :cond_0

    .line 226
    sget-object v0, Lcom/android/camera/imageprocessor/filter/TrackingFocusFrameListener;->TAG:Ljava/lang/String;

    const-string v1, "There\'s a pending object"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    .line 227
    :cond_0
    iget-boolean v0, p0, Lcom/android/camera/imageprocessor/filter/TrackingFocusFrameListener;->mIsInitialzed:Z

    if-nez v0, :cond_1

    .line 228
    sget-object v0, Lcom/android/camera/imageprocessor/filter/TrackingFocusFrameListener;->TAG:Ljava/lang/String;

    const-string v1, "already released"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 230
    :cond_1
    :goto_0
    invoke-direct {p0, p1, p2}, Lcom/android/camera/imageprocessor/filter/TrackingFocusFrameListener;->nUnregisterObject(J)V

    return-void
.end method
