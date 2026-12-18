.class public Lcom/morphoinc/core/MorphoPanoramaGP3;
.super Ljava/lang/Object;
.source "MorphoPanoramaGP3.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/morphoinc/core/MorphoPanoramaGP3$GravityParam;,
        Lcom/morphoinc/core/MorphoPanoramaGP3$GalleryInfoData;
    }
.end annotation


# static fields
.field private static GAIN_COEF:D = 0.0

.field private static final POINT_INFO_SIZE:I = 0x2

.field private static final POINT_X_OFFSET:I = 0x0

.field private static final POINT_Y_OFFSET:I = 0x1

.field private static final RECT_BOTTOM_OFFSET:I = 0x3

.field private static final RECT_INFO_SIZE:I = 0x4

.field private static final RECT_LEFT_OFFSET:I = 0x0

.field private static final RECT_RIGHT_OFFSET:I = 0x2

.field private static final RECT_TOP_OFFSET:I = 0x1

.field private static final TAG:Ljava/lang/String; = "MorphoPanoramaGP3"

.field private static final USE_STANDARD_DEVIATION:Z = true


# instance fields
.field private mAttachCount:J

.field private mAttachEnabled:Z

.field private mAttachFirstNanoTime:J

.field private mAttachLastNanoTime:J

.field private mFolderPathInputImages:Ljava/lang/String;

.field private final mGravity:Lcom/morphoinc/core/MorphoPanoramaGP3$GravityParam;

.field private mInputImageFormat:Ljava/lang/String;

.field private mIntervalArray:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end field

.field private mNative:J

.field private mNativeOutputInfo:J

.field private mSaveInputImages:Z

.field private mSaveInputImagesWithBuffering:Z

.field private mSaveRawImage:Z


# direct methods
.method static constructor <clinit>()V
    .locals 2

    :try_start_0
    const-string v0, "morpho_panorama_gp3_jni"

    .line 24
    invoke-static {v0}, Ljava/lang/System;->loadLibrary(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/UnsatisfiedLinkError; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 27
    invoke-virtual {v0}, Ljava/lang/UnsatisfiedLinkError;->getMessage()Ljava/lang/String;

    move-result-object v0

    const-string v1, "MorphoPanoramaGP3"

    invoke-static {v1, v0}, Lcom/morphoinc/app/LogFilter;->e(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "can\'t loadLibrary"

    .line 28
    invoke-static {v1, v0}, Lcom/morphoinc/app/LogFilter;->e(Ljava/lang/String;Ljava/lang/String;)V

    :goto_0
    const-wide/high16 v0, 0x3ff0000000000000L    # 1.0

    .line 59
    sput-wide v0, Lcom/morphoinc/core/MorphoPanoramaGP3;->GAIN_COEF:D

    return-void
.end method

.method public constructor <init>()V
    .locals 4

    .line 95
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-wide/16 v0, 0x0

    .line 35
    iput-wide v0, p0, Lcom/morphoinc/core/MorphoPanoramaGP3;->mNative:J

    .line 36
    iput-wide v0, p0, Lcom/morphoinc/core/MorphoPanoramaGP3;->mNativeOutputInfo:J

    const/4 v2, 0x0

    .line 37
    iput-boolean v2, p0, Lcom/morphoinc/core/MorphoPanoramaGP3;->mSaveInputImages:Z

    .line 38
    iput-boolean v2, p0, Lcom/morphoinc/core/MorphoPanoramaGP3;->mSaveRawImage:Z

    .line 39
    iput-boolean v2, p0, Lcom/morphoinc/core/MorphoPanoramaGP3;->mSaveInputImagesWithBuffering:Z

    const/4 v3, 0x0

    .line 42
    iput-object v3, p0, Lcom/morphoinc/core/MorphoPanoramaGP3;->mIntervalArray:Ljava/util/ArrayList;

    .line 43
    iput-boolean v2, p0, Lcom/morphoinc/core/MorphoPanoramaGP3;->mAttachEnabled:Z

    .line 45
    new-instance v2, Lcom/morphoinc/core/MorphoPanoramaGP3$GravityParam;

    invoke-direct {v2}, Lcom/morphoinc/core/MorphoPanoramaGP3$GravityParam;-><init>()V

    iput-object v2, p0, Lcom/morphoinc/core/MorphoPanoramaGP3;->mGravity:Lcom/morphoinc/core/MorphoPanoramaGP3$GravityParam;

    .line 184
    iput-wide v0, p0, Lcom/morphoinc/core/MorphoPanoramaGP3;->mAttachFirstNanoTime:J

    .line 185
    iput-wide v0, p0, Lcom/morphoinc/core/MorphoPanoramaGP3;->mAttachLastNanoTime:J

    .line 97
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/morphoinc/core/MorphoPanoramaGP3;->mIntervalArray:Ljava/util/ArrayList;

    return-void
.end method

.method public static convertSensorDataFile(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)I
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "dirPath",
            "filename",
            "instance"
        }
    .end annotation

    .line 824
    invoke-static {p0, p1, p2}, Lcom/morphoinc/core/MorphoPanoramaGP3;->nativeConvertSensorDataFile(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)I

    move-result p0

    return p0
.end method

.method private static createName(J)Ljava/lang/String;
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "dateTaken"
        }
    .end annotation

    const-string v0, "yyyy-MM-dd_kk-mm-ss"

    .line 270
    invoke-static {v0, p0, p1}, Landroid/text/format/DateFormat;->format(Ljava/lang/CharSequence;J)Ljava/lang/CharSequence;

    move-result-object p0

    invoke-interface {p0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private native createNativeObject()J
.end method

.method private native createNativeOutputInfoObject()J
.end method

.method private native deleteNativeObject(J)V
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "mNative"
        }
    .end annotation
.end method

.method private native deleteNativeOutputInfoObject(J)V
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "mNativeOutputInfo"
        }
    .end annotation
.end method

.method public static getFD(Ljava/io/FileDescriptor;)I
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "fd"
        }
    .end annotation

    .line 566
    :try_start_0
    const-class v0, Ljava/io/FileDescriptor;

    const-string v1, "descriptor"

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    const/4 v1, 0x1

    .line 567
    invoke-virtual {v0, v1}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 568
    invoke-virtual {v0, p0}, Ljava/lang/reflect/Field;->getInt(Ljava/lang/Object;)I

    move-result p0
    :try_end_0
    .catch Ljava/lang/NoSuchFieldException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/IllegalAccessException; {:try_start_0 .. :try_end_0} :catch_0

    return p0

    :catch_0
    const/4 p0, -0x1

    return p0
.end method

.method private native nativeAttach(J[B)I
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "mNative",
            "input_image"
        }
    .end annotation
.end method

.method private native nativeAttachYuv(JLjava/nio/ByteBuffer;Ljava/nio/ByteBuffer;Ljava/nio/ByteBuffer;IIIIII[D[I)I
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "mNative",
            "input_y",
            "input_u",
            "input_v",
            "row_stride_y",
            "row_stride_u",
            "row_stride_v",
            "pixel_stride_y",
            "pixel_stride_u",
            "pixel_stride_v",
            "cur_center",
            "attach_status"
        }
    .end annotation
.end method

.method private static native nativeConvertSensorDataFile(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)I
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "dirPath",
            "filename",
            "instance"
        }
    .end annotation
.end method

.method private native nativeCreateInputImageBuffer(JI)I
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "mNative",
            "num"
        }
    .end annotation
.end method

.method private native nativeCreateOutputImage(JIIII)I
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "mNative",
            "left",
            "top",
            "right",
            "bottom"
        }
    .end annotation
.end method

.method private native nativeEnd(J[IIDLjava/lang/Object;)I
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "mNative",
            "rect",
            "mode",
            "hw_degree",
            "instance"
        }
    .end annotation
.end method

.method private native nativeFinish(J)I
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "mNative"
        }
    .end annotation
.end method

.method private native nativeGetDirection(J[I)I
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "mNative",
            "direction"
        }
    .end annotation
.end method

.method private native nativeGetEndStatus(J)I
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "mNative"
        }
    .end annotation
.end method

.method private static native nativeGetGain(Ljava/nio/ByteBuffer;Ljava/nio/ByteBuffer;Ljava/nio/ByteBuffer;IIIIIILjava/lang/String;II[D)I
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "input_y",
            "input_u",
            "input_v",
            "row_stride_y",
            "row_stride_u",
            "row_stride_v",
            "pixel_stride_y",
            "pixel_stride_u",
            "pixel_stride_v",
            "fortmat",
            "width",
            "height",
            "gain"
        }
    .end annotation
.end method

.method private native nativeGetImage(J[BIIII)I
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "mNative",
            "output_image",
            "left",
            "top",
            "right",
            "bottom"
        }
    .end annotation
.end method

.method private native nativeGetOutputImage(J[BIIII)I
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "mNative",
            "output_image",
            "left",
            "top",
            "right",
            "bottom"
        }
    .end annotation
.end method

.method private native nativeGetOutputSize(J[I)I
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "mNative",
            "size"
        }
    .end annotation
.end method

.method private native nativeGetRecommendedOutputSize(JII)I
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "mNative",
            "width",
            "height"
        }
    .end annotation
.end method

.method private native nativeGetRotatedSmallImage(J[BIIIIII)I
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "mNative",
            "output_image",
            "left",
            "top",
            "right",
            "bottom",
            "shrink_ratio",
            "angle"
        }
    .end annotation
.end method

.method private static native nativeGetVersion()Ljava/lang/String;
.end method

.method private native nativeInitialize(JLcom/morphoinc/app/sdk/InitParam;J)I
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "mNative",
            "param",
            "mNativeOutputInfo"
        }
    .end annotation
.end method

.method private native nativePreparePanorama360(JIILjava/lang/String;Ljava/lang/String;ZLcom/morphoinc/core/MorphoPanoramaGP3$GalleryInfoData;)I
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "mNative",
            "width",
            "height",
            "first_date",
            "last_date",
            "addMargin",
            "galleryInfoData"
        }
    .end annotation
.end method

.method private static native nativeRenderByteArray([BLjava/nio/ByteBuffer;Ljava/nio/ByteBuffer;Ljava/nio/ByteBuffer;IIIIIILjava/lang/String;II)I
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "dst_buf",
            "input_y",
            "input_u",
            "input_v",
            "row_stride_y",
            "row_stride_u",
            "row_stride_v",
            "pixel_stride_y",
            "pixel_stride_u",
            "pixel_stride_v",
            "fortmat",
            "width",
            "height"
        }
    .end annotation
.end method

.method private static native nativeRenderByteArrayRaw([B[BLjava/lang/String;II)I
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "dst_buf",
            "buffer",
            "format",
            "width",
            "height"
        }
    .end annotation
.end method

.method private static native nativeRenderByteBuffer(Ljava/nio/ByteBuffer;Ljava/nio/ByteBuffer;Ljava/nio/ByteBuffer;Ljava/nio/ByteBuffer;IIIIIILjava/lang/String;II)I
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "dst_buf",
            "input_y",
            "input_u",
            "input_v",
            "row_stride_y",
            "row_stride_u",
            "row_stride_v",
            "pixel_stride_y",
            "pixel_stride_u",
            "pixel_stride_v",
            "fortmat",
            "width",
            "height"
        }
    .end annotation
.end method

.method private static native nativeRenderByteBufferRaw(Ljava/nio/ByteBuffer;[BLjava/lang/String;II)I
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "dst_buf",
            "buffer",
            "format",
            "width",
            "height"
        }
    .end annotation
.end method

.method private static native nativeSaveNotPanorama(Ljava/nio/ByteBuffer;Ljava/nio/ByteBuffer;Ljava/nio/ByteBuffer;Ljava/nio/ByteBuffer;IIIIIILjava/lang/String;IILjava/lang/String;I)I
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "input_raw",
            "input_y",
            "input_u",
            "input_v",
            "row_stride_y",
            "row_stride_u",
            "row_stride_v",
            "pixel_stride_y",
            "pixel_stride_u",
            "pixel_stride_v",
            "fortmat",
            "width",
            "height",
            "path",
            "fd"
        }
    .end annotation
.end method

.method private native nativeSavePanorama360(JIILjava/lang/String;ILjava/lang/String;Ljava/lang/String;ZLcom/morphoinc/core/MorphoPanoramaGP3$GalleryInfoData;Z)I
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "mNative",
            "width",
            "height",
            "path",
            "fd",
            "first_date",
            "last_date",
            "addMargin",
            "galleryInfoData",
            "useEndStatus"
        }
    .end annotation
.end method

.method private native nativeSavePanorama360Delay(JLjava/lang/String;IZIZ)I
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "mNativeOutputInfo",
            "path",
            "fd",
            "use_wdr2",
            "end_status",
            "useEndStatus"
        }
    .end annotation
.end method

.method private native nativeSaveYuv(JLjava/nio/ByteBuffer;Ljava/nio/ByteBuffer;Ljava/nio/ByteBuffer;IIIIIILjava/lang/String;Ljava/lang/Object;)I
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "mNative",
            "input_y",
            "input_u",
            "input_v",
            "row_stride_y",
            "row_stride_u",
            "row_stride_v",
            "pixel_stride_y",
            "pixel_stride_u",
            "pixel_stride_v",
            "save_file_path",
            "instance"
        }
    .end annotation
.end method

.method private native nativeSetGyroscopeData(J[Lcom/morphoinc/core/MorphoSensorFusion$SensorData;)I
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "mNative",
            "sensor_data"
        }
    .end annotation
.end method

.method private native nativeSetImageFormat(JLjava/lang/String;)I
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "mNative",
            "format"
        }
    .end annotation
.end method

.method private native nativeSetInitialRotationByGravity(JDDD)I
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "mNative",
            "x",
            "y",
            "z"
        }
    .end annotation
.end method

.method private native nativeSetParam(JLcom/morphoinc/app/sdk/InitParam;)I
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "mNative",
            "param"
        }
    .end annotation
.end method

.method private native nativeSetPreviewImageSize(JIILandroid/graphics/Bitmap;)I
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "mNative",
            "width",
            "height",
            "bitmap"
        }
    .end annotation
.end method

.method private native nativeSetRotationVector(J[D)I
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "mNative",
            "val"
        }
    .end annotation
.end method

.method private native nativeStart(JII)I
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "mNative",
            "input_width",
            "input_height"
        }
    .end annotation
.end method

.method private static native nativeYuv2Bitmap8888([BIILandroid/graphics/Bitmap;II)I
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "data",
            "src_width",
            "src_height",
            "dst",
            "rotate",
            "is_yuv"
        }
    .end annotation
.end method

.method public static renderByteArrayForEncoder([BLcom/morphoinc/app/sdk/CaptureImage;)I
    .locals 16
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "buffer",
            "srcImage"
        }
    .end annotation

    .line 645
    invoke-virtual/range {p1 .. p1}, Lcom/morphoinc/app/sdk/CaptureImage;->image()Landroid/media/Image;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 647
    invoke-static {v0}, Lcom/morphoinc/app/sdk/MorphoPanoramaImageFormat;->getImageFormat(Landroid/media/Image;)Ljava/lang/String;

    move-result-object v11

    const-string v1, "YUV"

    .line 649
    invoke-virtual {v11, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    const/4 v3, 0x1

    const/4 v4, 0x2

    if-eqz v2, :cond_0

    move v2, v3

    goto :goto_0

    :cond_0
    move v2, v4

    .line 650
    :goto_0
    invoke-virtual {v11, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    move v3, v4

    .line 651
    :cond_1
    invoke-virtual {v0}, Landroid/media/Image;->getPlanes()[Landroid/media/Image$Plane;

    move-result-object v1

    const/4 v4, 0x0

    aget-object v1, v1, v4

    invoke-virtual {v1}, Landroid/media/Image$Plane;->getBuffer()Ljava/nio/ByteBuffer;

    move-result-object v5

    invoke-virtual {v0}, Landroid/media/Image;->getPlanes()[Landroid/media/Image$Plane;

    move-result-object v1

    aget-object v1, v1, v2

    invoke-virtual {v1}, Landroid/media/Image$Plane;->getBuffer()Ljava/nio/ByteBuffer;

    move-result-object v6

    invoke-virtual {v0}, Landroid/media/Image;->getPlanes()[Landroid/media/Image$Plane;

    move-result-object v1

    aget-object v1, v1, v3

    invoke-virtual {v1}, Landroid/media/Image$Plane;->getBuffer()Ljava/nio/ByteBuffer;

    move-result-object v7

    .line 652
    invoke-virtual {v0}, Landroid/media/Image;->getPlanes()[Landroid/media/Image$Plane;

    move-result-object v1

    aget-object v1, v1, v4

    invoke-virtual {v1}, Landroid/media/Image$Plane;->getRowStride()I

    move-result v8

    invoke-virtual {v0}, Landroid/media/Image;->getPlanes()[Landroid/media/Image$Plane;

    move-result-object v1

    aget-object v1, v1, v2

    invoke-virtual {v1}, Landroid/media/Image$Plane;->getRowStride()I

    move-result v9

    invoke-virtual {v0}, Landroid/media/Image;->getPlanes()[Landroid/media/Image$Plane;

    move-result-object v1

    aget-object v1, v1, v3

    invoke-virtual {v1}, Landroid/media/Image$Plane;->getRowStride()I

    move-result v10

    .line 653
    invoke-virtual {v0}, Landroid/media/Image;->getPlanes()[Landroid/media/Image$Plane;

    move-result-object v1

    aget-object v1, v1, v4

    invoke-virtual {v1}, Landroid/media/Image$Plane;->getPixelStride()I

    move-result v12

    invoke-virtual {v0}, Landroid/media/Image;->getPlanes()[Landroid/media/Image$Plane;

    move-result-object v1

    aget-object v1, v1, v2

    invoke-virtual {v1}, Landroid/media/Image$Plane;->getPixelStride()I

    move-result v13

    invoke-virtual {v0}, Landroid/media/Image;->getPlanes()[Landroid/media/Image$Plane;

    move-result-object v0

    aget-object v0, v0, v3

    invoke-virtual {v0}, Landroid/media/Image$Plane;->getPixelStride()I

    move-result v0

    .line 654
    invoke-virtual/range {p1 .. p1}, Lcom/morphoinc/app/sdk/CaptureImage;->getWidth()I

    move-result v14

    invoke-virtual/range {p1 .. p1}, Lcom/morphoinc/app/sdk/CaptureImage;->getHeight()I

    move-result v15

    move-object/from16 v1, p0

    move-object v2, v5

    move-object v3, v6

    move-object v4, v7

    move v5, v8

    move v6, v9

    move v7, v10

    move v8, v12

    move v9, v13

    move v10, v0

    move v12, v14

    move v13, v15

    .line 651
    invoke-static/range {v1 .. v13}, Lcom/morphoinc/core/MorphoPanoramaGP3;->nativeRenderByteArray([BLjava/nio/ByteBuffer;Ljava/nio/ByteBuffer;Ljava/nio/ByteBuffer;IIIIIILjava/lang/String;II)I

    move-result v0

    goto :goto_1

    .line 656
    :cond_2
    invoke-virtual/range {p1 .. p1}, Lcom/morphoinc/app/sdk/CaptureImage;->getImageFormat()Ljava/lang/String;

    move-result-object v0

    .line 657
    invoke-virtual/range {p1 .. p1}, Lcom/morphoinc/app/sdk/CaptureImage;->getWidth()I

    .line 658
    invoke-virtual/range {p1 .. p1}, Lcom/morphoinc/app/sdk/CaptureImage;->getHeight()I

    .line 659
    invoke-virtual/range {p1 .. p1}, Lcom/morphoinc/app/sdk/CaptureImage;->raw()[B

    move-result-object v1

    .line 660
    invoke-virtual/range {p1 .. p1}, Lcom/morphoinc/app/sdk/CaptureImage;->getWidth()I

    move-result v2

    invoke-virtual/range {p1 .. p1}, Lcom/morphoinc/app/sdk/CaptureImage;->getHeight()I

    move-result v3

    move-object/from16 v4, p0

    invoke-static {v4, v1, v0, v2, v3}, Lcom/morphoinc/core/MorphoPanoramaGP3;->nativeRenderByteArrayRaw([B[BLjava/lang/String;II)I

    move-result v0

    :goto_1
    return v0
.end method

.method public static renderByteBuffer(Ljava/nio/ByteBuffer;Lcom/morphoinc/app/sdk/CaptureImage;)I
    .locals 16
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "buffer",
            "srcImage"
        }
    .end annotation

    .line 625
    invoke-virtual/range {p1 .. p1}, Lcom/morphoinc/app/sdk/CaptureImage;->image()Landroid/media/Image;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 627
    invoke-static {v0}, Lcom/morphoinc/app/sdk/MorphoPanoramaImageFormat;->getImageFormat(Landroid/media/Image;)Ljava/lang/String;

    move-result-object v11

    .line 628
    invoke-virtual {v0}, Landroid/media/Image;->getPlanes()[Landroid/media/Image$Plane;

    move-result-object v1

    const/4 v2, 0x0

    aget-object v1, v1, v2

    invoke-virtual {v1}, Landroid/media/Image$Plane;->getBuffer()Ljava/nio/ByteBuffer;

    move-result-object v3

    invoke-virtual {v0}, Landroid/media/Image;->getPlanes()[Landroid/media/Image$Plane;

    move-result-object v1

    const/4 v4, 0x1

    aget-object v1, v1, v4

    invoke-virtual {v1}, Landroid/media/Image$Plane;->getBuffer()Ljava/nio/ByteBuffer;

    move-result-object v5

    invoke-virtual {v0}, Landroid/media/Image;->getPlanes()[Landroid/media/Image$Plane;

    move-result-object v1

    const/4 v6, 0x2

    aget-object v1, v1, v6

    invoke-virtual {v1}, Landroid/media/Image$Plane;->getBuffer()Ljava/nio/ByteBuffer;

    move-result-object v7

    .line 629
    invoke-virtual {v0}, Landroid/media/Image;->getPlanes()[Landroid/media/Image$Plane;

    move-result-object v1

    aget-object v1, v1, v2

    invoke-virtual {v1}, Landroid/media/Image$Plane;->getRowStride()I

    move-result v8

    invoke-virtual {v0}, Landroid/media/Image;->getPlanes()[Landroid/media/Image$Plane;

    move-result-object v1

    aget-object v1, v1, v4

    invoke-virtual {v1}, Landroid/media/Image$Plane;->getRowStride()I

    move-result v9

    invoke-virtual {v0}, Landroid/media/Image;->getPlanes()[Landroid/media/Image$Plane;

    move-result-object v1

    aget-object v1, v1, v6

    invoke-virtual {v1}, Landroid/media/Image$Plane;->getRowStride()I

    move-result v10

    .line 630
    invoke-virtual {v0}, Landroid/media/Image;->getPlanes()[Landroid/media/Image$Plane;

    move-result-object v1

    aget-object v1, v1, v2

    invoke-virtual {v1}, Landroid/media/Image$Plane;->getPixelStride()I

    move-result v12

    invoke-virtual {v0}, Landroid/media/Image;->getPlanes()[Landroid/media/Image$Plane;

    move-result-object v1

    aget-object v1, v1, v4

    invoke-virtual {v1}, Landroid/media/Image$Plane;->getPixelStride()I

    move-result v13

    invoke-virtual {v0}, Landroid/media/Image;->getPlanes()[Landroid/media/Image$Plane;

    move-result-object v0

    aget-object v0, v0, v6

    invoke-virtual {v0}, Landroid/media/Image$Plane;->getPixelStride()I

    move-result v0

    .line 631
    invoke-virtual/range {p1 .. p1}, Lcom/morphoinc/app/sdk/CaptureImage;->getWidth()I

    move-result v14

    invoke-virtual/range {p1 .. p1}, Lcom/morphoinc/app/sdk/CaptureImage;->getHeight()I

    move-result v15

    move-object/from16 v1, p0

    move-object v2, v3

    move-object v3, v5

    move-object v4, v7

    move v5, v8

    move v6, v9

    move v7, v10

    move v8, v12

    move v9, v13

    move v10, v0

    move v12, v14

    move v13, v15

    .line 628
    invoke-static/range {v1 .. v13}, Lcom/morphoinc/core/MorphoPanoramaGP3;->nativeRenderByteBuffer(Ljava/nio/ByteBuffer;Ljava/nio/ByteBuffer;Ljava/nio/ByteBuffer;Ljava/nio/ByteBuffer;IIIIIILjava/lang/String;II)I

    move-result v0

    goto :goto_0

    .line 633
    :cond_0
    invoke-virtual/range {p1 .. p1}, Lcom/morphoinc/app/sdk/CaptureImage;->getImageFormat()Ljava/lang/String;

    move-result-object v0

    .line 634
    invoke-virtual/range {p1 .. p1}, Lcom/morphoinc/app/sdk/CaptureImage;->getWidth()I

    .line 635
    invoke-virtual/range {p1 .. p1}, Lcom/morphoinc/app/sdk/CaptureImage;->getHeight()I

    .line 636
    invoke-virtual/range {p1 .. p1}, Lcom/morphoinc/app/sdk/CaptureImage;->raw()[B

    move-result-object v1

    .line 637
    invoke-virtual/range {p1 .. p1}, Lcom/morphoinc/app/sdk/CaptureImage;->getWidth()I

    move-result v2

    invoke-virtual/range {p1 .. p1}, Lcom/morphoinc/app/sdk/CaptureImage;->getHeight()I

    move-result v3

    move-object/from16 v4, p0

    invoke-static {v4, v1, v0, v2, v3}, Lcom/morphoinc/core/MorphoPanoramaGP3;->nativeRenderByteBufferRaw(Ljava/nio/ByteBuffer;[BLjava/lang/String;II)I

    move-result v0

    :goto_0
    return v0
.end method

.method public static saveNotPanorama(Lcom/morphoinc/app/sdk/CaptureImage;Ljava/io/FileDescriptor;)I
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "captureImage",
            "fd"
        }
    .end annotation

    .line 811
    invoke-static {p1}, Lcom/morphoinc/core/MorphoPanoramaGP3;->getFD(Ljava/io/FileDescriptor;)I

    move-result p1

    if-ltz p1, :cond_0

    const/4 v0, 0x0

    .line 813
    invoke-static {p0, v0, p1}, Lcom/morphoinc/core/MorphoPanoramaGP3;->saveNotPanorama_sub(Lcom/morphoinc/app/sdk/CaptureImage;Ljava/lang/String;I)I

    move-result p0

    return p0

    :cond_0
    const p0, -0x7ffffff0

    return p0
.end method

.method public static saveNotPanorama(Lcom/morphoinc/app/sdk/CaptureImage;Ljava/lang/String;)I
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "captureImage",
            "path"
        }
    .end annotation

    const/4 v0, -0x1

    .line 820
    invoke-static {p0, p1, v0}, Lcom/morphoinc/core/MorphoPanoramaGP3;->saveNotPanorama_sub(Lcom/morphoinc/app/sdk/CaptureImage;Ljava/lang/String;I)I

    move-result p0

    return p0
.end method

.method private static saveNotPanorama_sub(Lcom/morphoinc/app/sdk/CaptureImage;Ljava/lang/String;I)I
    .locals 16
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "captureImage",
            "path",
            "fd"
        }
    .end annotation

    .line 778
    invoke-virtual/range {p0 .. p0}, Lcom/morphoinc/app/sdk/CaptureImage;->image()Landroid/media/Image;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 780
    invoke-virtual/range {p0 .. p0}, Lcom/morphoinc/app/sdk/CaptureImage;->getImageFormat()Ljava/lang/String;

    move-result-object v11

    .line 781
    invoke-virtual/range {p0 .. p0}, Lcom/morphoinc/app/sdk/CaptureImage;->getWidth()I

    move-result v12

    .line 782
    invoke-virtual/range {p0 .. p0}, Lcom/morphoinc/app/sdk/CaptureImage;->getHeight()I

    move-result v13

    const/4 v1, 0x0

    .line 783
    invoke-virtual {v0}, Landroid/media/Image;->getPlanes()[Landroid/media/Image$Plane;

    move-result-object v2

    const/4 v3, 0x0

    aget-object v2, v2, v3

    invoke-virtual {v2}, Landroid/media/Image$Plane;->getBuffer()Ljava/nio/ByteBuffer;

    move-result-object v2

    invoke-virtual {v0}, Landroid/media/Image;->getPlanes()[Landroid/media/Image$Plane;

    move-result-object v4

    const/4 v5, 0x1

    aget-object v4, v4, v5

    invoke-virtual {v4}, Landroid/media/Image$Plane;->getBuffer()Ljava/nio/ByteBuffer;

    move-result-object v4

    invoke-virtual {v0}, Landroid/media/Image;->getPlanes()[Landroid/media/Image$Plane;

    move-result-object v6

    const/4 v7, 0x2

    aget-object v6, v6, v7

    invoke-virtual {v6}, Landroid/media/Image$Plane;->getBuffer()Ljava/nio/ByteBuffer;

    move-result-object v6

    .line 784
    invoke-virtual {v0}, Landroid/media/Image;->getPlanes()[Landroid/media/Image$Plane;

    move-result-object v8

    aget-object v8, v8, v3

    invoke-virtual {v8}, Landroid/media/Image$Plane;->getRowStride()I

    move-result v8

    invoke-virtual {v0}, Landroid/media/Image;->getPlanes()[Landroid/media/Image$Plane;

    move-result-object v9

    aget-object v9, v9, v5

    invoke-virtual {v9}, Landroid/media/Image$Plane;->getRowStride()I

    move-result v9

    invoke-virtual {v0}, Landroid/media/Image;->getPlanes()[Landroid/media/Image$Plane;

    move-result-object v10

    aget-object v10, v10, v7

    invoke-virtual {v10}, Landroid/media/Image$Plane;->getRowStride()I

    move-result v10

    .line 785
    invoke-virtual {v0}, Landroid/media/Image;->getPlanes()[Landroid/media/Image$Plane;

    move-result-object v14

    aget-object v3, v14, v3

    invoke-virtual {v3}, Landroid/media/Image$Plane;->getPixelStride()I

    move-result v14

    invoke-virtual {v0}, Landroid/media/Image;->getPlanes()[Landroid/media/Image$Plane;

    move-result-object v3

    aget-object v3, v3, v5

    invoke-virtual {v3}, Landroid/media/Image$Plane;->getPixelStride()I

    move-result v15

    invoke-virtual {v0}, Landroid/media/Image;->getPlanes()[Landroid/media/Image$Plane;

    move-result-object v0

    aget-object v0, v0, v7

    invoke-virtual {v0}, Landroid/media/Image$Plane;->getPixelStride()I

    move-result v0

    move-object v3, v4

    move-object v4, v6

    move v5, v8

    move v6, v9

    move v7, v10

    move v8, v14

    move v9, v15

    move v10, v0

    move-object/from16 v14, p1

    move/from16 v15, p2

    .line 783
    invoke-static/range {v1 .. v15}, Lcom/morphoinc/core/MorphoPanoramaGP3;->nativeSaveNotPanorama(Ljava/nio/ByteBuffer;Ljava/nio/ByteBuffer;Ljava/nio/ByteBuffer;Ljava/nio/ByteBuffer;IIIIIILjava/lang/String;IILjava/lang/String;I)I

    move-result v0

    goto :goto_0

    :cond_0
    const/high16 v0, -0x40000000    # -2.0f

    :goto_0
    if-eqz v0, :cond_1

    .line 805
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "nativeSaveNotPanorama error. ret="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "MorphoPanoramaGP3"

    invoke-static {v2, v1}, Lcom/morphoinc/app/LogFilter;->e(Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    return v0
.end method

.method public static yuv2Bitmap8888([BIILandroid/graphics/Bitmap;I)I
    .locals 6
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "data",
            "src_width",
            "src_height",
            "dst",
            "rotate"
        }
    .end annotation

    const/4 v5, 0x1

    move-object v0, p0

    move v1, p1

    move v2, p2

    move-object v3, p3

    move v4, p4

    .line 666
    invoke-static/range {v0 .. v5}, Lcom/morphoinc/core/MorphoPanoramaGP3;->nativeYuv2Bitmap8888([BIILandroid/graphics/Bitmap;II)I

    move-result p0

    return p0
.end method

.method public static yvu2Bitmap8888([BIILandroid/graphics/Bitmap;I)I
    .locals 6
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "data",
            "src_width",
            "src_height",
            "dst",
            "rotate"
        }
    .end annotation

    const/4 v5, 0x0

    move-object v0, p0

    move v1, p1

    move v2, p2

    move-object v3, p3

    move v4, p4

    .line 670
    invoke-static/range {v0 .. v5}, Lcom/morphoinc/core/MorphoPanoramaGP3;->nativeYuv2Bitmap8888([BIILandroid/graphics/Bitmap;II)I

    move-result p0

    return p0
.end method


# virtual methods
.method public attach(Ljava/nio/ByteBuffer;Ljava/nio/ByteBuffer;Ljava/nio/ByteBuffer;IIIIIILcom/morphoinc/core/SensorInfoManager;[D[I)I
    .locals 18
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "yBuffer",
            "uBuffer",
            "vBuffer",
            "yRowStride",
            "uRowStride",
            "vRowStride",
            "yPixelStride",
            "uPixelStride",
            "vPixelStride",
            "sensorInfoManager",
            "cur_center",
            "attach_status"
        }
    .end annotation

    move-object/from16 v14, p0

    const-string v0, "attach -->"

    const-string v15, "MorphoPanoramaGP3"

    .line 238
    invoke-static {v15, v0}, Lcom/morphoinc/app/LogFilter;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 239
    iget-wide v0, v14, Lcom/morphoinc/core/MorphoPanoramaGP3;->mNative:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-nez v0, :cond_0

    const v0, -0x7ffffffe

    return v0

    .line 243
    :cond_0
    iget-wide v0, v14, Lcom/morphoinc/core/MorphoPanoramaGP3;->mAttachCount:J

    cmp-long v0, v0, v2

    if-nez v0, :cond_1

    .line 244
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v0

    iput-wide v0, v14, Lcom/morphoinc/core/MorphoPanoramaGP3;->mAttachFirstNanoTime:J

    .line 249
    :cond_1
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v16

    .line 251
    iget-boolean v0, v14, Lcom/morphoinc/core/MorphoPanoramaGP3;->mAttachEnabled:Z

    if-eqz v0, :cond_2

    .line 252
    iget-wide v1, v14, Lcom/morphoinc/core/MorphoPanoramaGP3;->mNative:J

    move-object/from16 v0, p0

    move-object/from16 v3, p1

    move-object/from16 v4, p2

    move-object/from16 v5, p3

    move/from16 v6, p4

    move/from16 v7, p5

    move/from16 v8, p6

    move/from16 v9, p7

    move/from16 v10, p8

    move/from16 v11, p9

    move-object/from16 v12, p11

    move-object/from16 v13, p12

    invoke-direct/range {v0 .. v13}, Lcom/morphoinc/core/MorphoPanoramaGP3;->nativeAttachYuv(JLjava/nio/ByteBuffer;Ljava/nio/ByteBuffer;Ljava/nio/ByteBuffer;IIIIII[D[I)I

    move-result v0

    goto :goto_0

    :cond_2
    const/4 v0, 0x0

    .line 257
    :goto_0
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v1

    .line 258
    sget-object v3, Ljava/util/Locale;->US:Ljava/util/Locale;

    sub-long v4, v1, v16

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    filled-new-array {v4}, [Ljava/lang/Object;

    move-result-object v4

    const-string v5, "Performance.JNI %1$,3d nsec"

    invoke-static {v3, v5, v4}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v15, v3}, Lcom/morphoinc/app/LogFilter;->v(Ljava/lang/String;Ljava/lang/String;)V

    .line 259
    iget-wide v3, v14, Lcom/morphoinc/core/MorphoPanoramaGP3;->mAttachCount:J

    const-wide/16 v5, 0x1

    add-long/2addr v3, v5

    iput-wide v3, v14, Lcom/morphoinc/core/MorphoPanoramaGP3;->mAttachCount:J

    cmp-long v3, v3, v5

    if-lez v3, :cond_3

    .line 262
    iget-object v3, v14, Lcom/morphoinc/core/MorphoPanoramaGP3;->mIntervalArray:Ljava/util/ArrayList;

    iget-wide v4, v14, Lcom/morphoinc/core/MorphoPanoramaGP3;->mAttachLastNanoTime:J

    sub-long v4, v1, v4

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 265
    :cond_3
    iput-wide v1, v14, Lcom/morphoinc/core/MorphoPanoramaGP3;->mAttachLastNanoTime:J

    return v0
.end method

.method public attach(Ljava/nio/ByteBuffer;Ljava/nio/ByteBuffer;Ljava/nio/ByteBuffer;IIIIII[D[I)I
    .locals 13
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "yBuffer",
            "uBuffer",
            "vBuffer",
            "yRowStride",
            "uRowStride",
            "vRowStride",
            "yPixelStride",
            "uPixelStride",
            "vPixelStride",
            "cur_center",
            "attach_status"
        }
    .end annotation

    const/4 v10, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object/from16 v3, p3

    move/from16 v4, p4

    move/from16 v5, p5

    move/from16 v6, p6

    move/from16 v7, p7

    move/from16 v8, p8

    move/from16 v9, p9

    move-object/from16 v11, p10

    move-object/from16 v12, p11

    .line 229
    invoke-virtual/range {v0 .. v12}, Lcom/morphoinc/core/MorphoPanoramaGP3;->attach(Ljava/nio/ByteBuffer;Ljava/nio/ByteBuffer;Ljava/nio/ByteBuffer;IIIIIILcom/morphoinc/core/SensorInfoManager;[D[I)I

    move-result v0

    return v0
.end method

.method public createNativeOutputInfo()I
    .locals 4

    const-string v0, "MorphoPanoramaGP3"

    const-string v1, "createNativeOutputInfo -->"

    .line 674
    invoke-static {v0, v1}, Lcom/morphoinc/app/LogFilter;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 675
    invoke-direct {p0}, Lcom/morphoinc/core/MorphoPanoramaGP3;->createNativeOutputInfoObject()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/morphoinc/core/MorphoPanoramaGP3;->mNativeOutputInfo:J

    const-wide/16 v2, 0x0

    cmp-long p0, v0, v2

    if-eqz p0, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    const p0, -0x7ffffffe

    return p0
.end method

.method public createOutputImage(Landroid/graphics/Rect;)I
    .locals 7
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "rect"
        }
    .end annotation

    .line 695
    iget-wide v1, p0, Lcom/morphoinc/core/MorphoPanoramaGP3;->mNative:J

    const-wide/16 v3, 0x0

    cmp-long v0, v1, v3

    if-eqz v0, :cond_0

    .line 696
    iget v3, p1, Landroid/graphics/Rect;->left:I

    iget v4, p1, Landroid/graphics/Rect;->top:I

    iget v5, p1, Landroid/graphics/Rect;->right:I

    iget v6, p1, Landroid/graphics/Rect;->bottom:I

    move-object v0, p0

    invoke-direct/range {v0 .. v6}, Lcom/morphoinc/core/MorphoPanoramaGP3;->nativeCreateOutputImage(JIIII)I

    move-result p0

    goto :goto_0

    :cond_0
    const p0, -0x7ffffffe

    :goto_0
    return p0
.end method

.method public deleteNativeOutputInfo()I
    .locals 2

    const-string v0, "MorphoPanoramaGP3"

    const-string v1, "deleteNativeOutputInfo -->"

    .line 687
    invoke-static {v0, v1}, Lcom/morphoinc/app/LogFilter;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 688
    iget-wide v0, p0, Lcom/morphoinc/core/MorphoPanoramaGP3;->mNativeOutputInfo:J

    invoke-direct {p0, v0, v1}, Lcom/morphoinc/core/MorphoPanoramaGP3;->deleteNativeOutputInfoObject(J)V

    const-wide/16 v0, 0x0

    .line 689
    iput-wide v0, p0, Lcom/morphoinc/core/MorphoPanoramaGP3;->mNativeOutputInfo:J

    const/4 p0, 0x0

    return p0
.end method

.method public deleteObject()I
    .locals 5

    const-string v0, "MorphoPanoramaGP3"

    const-string v1, "deleteObject -->"

    .line 162
    invoke-static {v0, v1}, Lcom/morphoinc/app/LogFilter;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 163
    iget-wide v0, p0, Lcom/morphoinc/core/MorphoPanoramaGP3;->mNative:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-eqz v4, :cond_0

    .line 164
    invoke-direct {p0, v0, v1}, Lcom/morphoinc/core/MorphoPanoramaGP3;->deleteNativeObject(J)V

    .line 165
    iput-wide v2, p0, Lcom/morphoinc/core/MorphoPanoramaGP3;->mNative:J

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public disableSaveInputImages()V
    .locals 1

    const/4 v0, 0x0

    .line 383
    iput-boolean v0, p0, Lcom/morphoinc/core/MorphoPanoramaGP3;->mSaveInputImagesWithBuffering:Z

    iput-boolean v0, p0, Lcom/morphoinc/core/MorphoPanoramaGP3;->mSaveInputImages:Z

    return-void
.end method

.method public enableSaveInputImages(Ljava/lang/String;Z)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "path",
            "raw"
        }
    .end annotation

    const/4 v0, 0x0

    .line 367
    invoke-virtual {p0, p1, p2, v0}, Lcom/morphoinc/core/MorphoPanoramaGP3;->enableSaveInputImages(Ljava/lang/String;ZI)V

    return-void
.end method

.method public enableSaveInputImages(Ljava/lang/String;ZI)V
    .locals 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "path",
            "raw",
            "num"
        }
    .end annotation

    const/4 v0, 0x1

    .line 371
    iput-boolean v0, p0, Lcom/morphoinc/core/MorphoPanoramaGP3;->mSaveInputImages:Z

    .line 372
    iput-boolean p2, p0, Lcom/morphoinc/core/MorphoPanoramaGP3;->mSaveRawImage:Z

    if-lez p3, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 373
    :goto_0
    iput-boolean v0, p0, Lcom/morphoinc/core/MorphoPanoramaGP3;->mSaveInputImagesWithBuffering:Z

    if-eqz v0, :cond_1

    .line 375
    iget-wide v0, p0, Lcom/morphoinc/core/MorphoPanoramaGP3;->mNative:J

    const-wide/16 v2, 0x0

    cmp-long p2, v0, v2

    if-eqz p2, :cond_1

    .line 376
    invoke-direct {p0, v0, v1, p3}, Lcom/morphoinc/core/MorphoPanoramaGP3;->nativeCreateInputImageBuffer(JI)I

    .line 379
    :cond_1
    iput-object p1, p0, Lcom/morphoinc/core/MorphoPanoramaGP3;->mFolderPathInputImages:Ljava/lang/String;

    return-void
.end method

.method public end([I)I
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "rect"
        }
    .end annotation

    const/4 v0, 0x1

    const-wide/16 v1, 0x0

    .line 422
    invoke-virtual {p0, p1, v0, v1, v2}, Lcom/morphoinc/core/MorphoPanoramaGP3;->end([IID)I

    move-result p0

    return p0
.end method

.method public end([IID)I
    .locals 10
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "rect",
            "mode",
            "hw_degree"
        }
    .end annotation

    .line 427
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "end mode-->"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "MorphoPanoramaGP3"

    invoke-static {v1, v0}, Lcom/morphoinc/app/LogFilter;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 428
    iget-wide v3, p0, Lcom/morphoinc/core/MorphoPanoramaGP3;->mNative:J

    const-wide/16 v0, 0x0

    cmp-long v0, v3, v0

    if-eqz v0, :cond_0

    const/4 v9, 0x0

    move-object v2, p0

    move-object v5, p1

    move v6, p2

    move-wide v7, p3

    .line 429
    invoke-direct/range {v2 .. v9}, Lcom/morphoinc/core/MorphoPanoramaGP3;->nativeEnd(J[IIDLjava/lang/Object;)I

    move-result p0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public finish()I
    .locals 1

    const/4 v0, 0x1

    .line 136
    invoke-virtual {p0, v0}, Lcom/morphoinc/core/MorphoPanoramaGP3;->finish(Z)I

    move-result p0

    return p0
.end method

.method public finish(Z)I
    .locals 6
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "delete"
        }
    .end annotation

    .line 141
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "finish -->"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "MorphoPanoramaGP3"

    invoke-static {v1, v0}, Lcom/morphoinc/app/LogFilter;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 144
    iget-wide v0, p0, Lcom/morphoinc/core/MorphoPanoramaGP3;->mNative:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-eqz v4, :cond_0

    .line 146
    invoke-direct {p0, v0, v1}, Lcom/morphoinc/core/MorphoPanoramaGP3;->nativeFinish(J)I

    move-result v0

    if-eqz p1, :cond_1

    .line 148
    iget-wide v4, p0, Lcom/morphoinc/core/MorphoPanoramaGP3;->mNative:J

    invoke-direct {p0, v4, v5}, Lcom/morphoinc/core/MorphoPanoramaGP3;->deleteNativeObject(J)V

    .line 149
    iput-wide v2, p0, Lcom/morphoinc/core/MorphoPanoramaGP3;->mNative:J

    goto :goto_0

    :cond_0
    const v0, -0x7ffffffe

    :cond_1
    :goto_0
    return v0
.end method

.method public getAttachAve()F
    .locals 8

    .line 188
    iget-wide v0, p0, Lcom/morphoinc/core/MorphoPanoramaGP3;->mAttachCount:J

    const-wide/16 v2, 0x0

    cmp-long v2, v0, v2

    const/4 v3, 0x0

    if-nez v2, :cond_0

    return v3

    .line 191
    :cond_0
    iget-wide v4, p0, Lcom/morphoinc/core/MorphoPanoramaGP3;->mAttachLastNanoTime:J

    iget-wide v6, p0, Lcom/morphoinc/core/MorphoPanoramaGP3;->mAttachFirstNanoTime:J

    sub-long/2addr v4, v6

    long-to-float p0, v4

    long-to-float v0, v0

    div-float/2addr p0, v0

    const v0, 0x49742400    # 1000000.0f

    div-float/2addr p0, v0

    cmpl-float v0, p0, v3

    if-nez v0, :cond_1

    return v3

    :cond_1
    return p0
.end method

.method public getAttachCount()J
    .locals 2

    .line 363
    iget-wide v0, p0, Lcom/morphoinc/core/MorphoPanoramaGP3;->mAttachCount:J

    return-wide v0
.end method

.method public getAttachFps()F
    .locals 2

    .line 218
    invoke-virtual {p0}, Lcom/morphoinc/core/MorphoPanoramaGP3;->getAttachAve()F

    move-result p0

    const/4 v0, 0x0

    cmpl-float v1, p0, v0

    if-nez v1, :cond_0

    return v0

    :cond_0
    const/high16 v0, 0x447a0000    # 1000.0f

    div-float/2addr v0, p0

    return v0
.end method

.method public getAttachStandardDeviation()F
    .locals 9

    .line 203
    invoke-virtual {p0}, Lcom/morphoinc/core/MorphoPanoramaGP3;->getAttachAve()F

    move-result v0

    const/4 v1, 0x0

    cmpl-float v2, v0, v1

    if-nez v2, :cond_0

    return v1

    .line 208
    :cond_0
    iget-object v1, p0, Lcom/morphoinc/core/MorphoPanoramaGP3;->mIntervalArray:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    const-wide/16 v2, 0x0

    const/4 v4, 0x0

    :goto_0
    if-ge v4, v1, :cond_1

    .line 210
    iget-object v5, p0, Lcom/morphoinc/core/MorphoPanoramaGP3;->mIntervalArray:Ljava/util/ArrayList;

    invoke-virtual {v5, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Long;

    invoke-virtual {v5}, Ljava/lang/Long;->longValue()J

    move-result-wide v5

    const-wide/32 v7, 0xf4240

    div-long/2addr v5, v7

    long-to-float v5, v5

    sub-float/2addr v5, v0

    mul-float/2addr v5, v5

    float-to-double v5, v5

    add-double/2addr v2, v5

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_1
    int-to-double v0, v1

    div-double/2addr v2, v0

    .line 213
    invoke-static {v2, v3}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v0

    double-to-float p0, v0

    return p0
.end method

.method public getDirection()I
    .locals 5

    const/4 v0, -0x1

    .line 410
    filled-new-array {v0}, [I

    move-result-object v0

    .line 411
    iget-wide v1, p0, Lcom/morphoinc/core/MorphoPanoramaGP3;->mNative:J

    const-wide/16 v3, 0x0

    cmp-long v3, v1, v3

    if-eqz v3, :cond_0

    .line 412
    invoke-direct {p0, v1, v2, v0}, Lcom/morphoinc/core/MorphoPanoramaGP3;->nativeGetDirection(J[I)I

    move-result p0

    if-eqz p0, :cond_0

    .line 414
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "MorphoPanoramaGP3.getDirection error. ret="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v1, "MorphoPanoramaGP3"

    invoke-static {v1, p0}, Lcom/morphoinc/app/LogFilter;->e(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    const/4 p0, 0x0

    .line 418
    aget p0, v0, p0

    return p0
.end method

.method public getEndStatus()I
    .locals 4

    .line 436
    iget-wide v0, p0, Lcom/morphoinc/core/MorphoPanoramaGP3;->mNative:J

    const-wide/16 v2, 0x0

    cmp-long v2, v0, v2

    if-eqz v2, :cond_0

    .line 437
    invoke-direct {p0, v0, v1}, Lcom/morphoinc/core/MorphoPanoramaGP3;->nativeGetEndStatus(J)I

    move-result p0

    return p0

    :cond_0
    const/4 p0, -0x1

    return p0
.end method

.method public getGain(Landroid/media/Image;)D
    .locals 16
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "image"
        }
    .end annotation

    .line 392
    invoke-static/range {p1 .. p1}, Lcom/morphoinc/app/sdk/MorphoPanoramaImageFormat;->getImageFormat(Landroid/media/Image;)Ljava/lang/String;

    move-result-object v9

    const/4 v0, 0x1

    new-array v13, v0, [D

    .line 394
    invoke-virtual/range {p1 .. p1}, Landroid/media/Image;->getPlanes()[Landroid/media/Image$Plane;

    move-result-object v1

    const/4 v14, 0x0

    aget-object v1, v1, v14

    invoke-virtual {v1}, Landroid/media/Image$Plane;->getBuffer()Ljava/nio/ByteBuffer;

    move-result-object v1

    invoke-virtual/range {p1 .. p1}, Landroid/media/Image;->getPlanes()[Landroid/media/Image$Plane;

    move-result-object v2

    aget-object v2, v2, v0

    invoke-virtual {v2}, Landroid/media/Image$Plane;->getBuffer()Ljava/nio/ByteBuffer;

    move-result-object v2

    invoke-virtual/range {p1 .. p1}, Landroid/media/Image;->getPlanes()[Landroid/media/Image$Plane;

    move-result-object v3

    const/4 v4, 0x2

    aget-object v3, v3, v4

    invoke-virtual {v3}, Landroid/media/Image$Plane;->getBuffer()Ljava/nio/ByteBuffer;

    move-result-object v3

    .line 395
    invoke-virtual/range {p1 .. p1}, Landroid/media/Image;->getPlanes()[Landroid/media/Image$Plane;

    move-result-object v5

    aget-object v5, v5, v14

    invoke-virtual {v5}, Landroid/media/Image$Plane;->getRowStride()I

    move-result v5

    invoke-virtual/range {p1 .. p1}, Landroid/media/Image;->getPlanes()[Landroid/media/Image$Plane;

    move-result-object v6

    aget-object v6, v6, v0

    invoke-virtual {v6}, Landroid/media/Image$Plane;->getRowStride()I

    move-result v6

    invoke-virtual/range {p1 .. p1}, Landroid/media/Image;->getPlanes()[Landroid/media/Image$Plane;

    move-result-object v7

    aget-object v7, v7, v4

    invoke-virtual {v7}, Landroid/media/Image$Plane;->getRowStride()I

    move-result v7

    .line 396
    invoke-virtual/range {p1 .. p1}, Landroid/media/Image;->getPlanes()[Landroid/media/Image$Plane;

    move-result-object v8

    aget-object v8, v8, v14

    invoke-virtual {v8}, Landroid/media/Image$Plane;->getPixelStride()I

    move-result v8

    invoke-virtual/range {p1 .. p1}, Landroid/media/Image;->getPlanes()[Landroid/media/Image$Plane;

    move-result-object v10

    aget-object v0, v10, v0

    invoke-virtual {v0}, Landroid/media/Image$Plane;->getPixelStride()I

    move-result v10

    invoke-virtual/range {p1 .. p1}, Landroid/media/Image;->getPlanes()[Landroid/media/Image$Plane;

    move-result-object v0

    aget-object v0, v0, v4

    invoke-virtual {v0}, Landroid/media/Image$Plane;->getPixelStride()I

    move-result v11

    .line 397
    invoke-virtual/range {p1 .. p1}, Landroid/media/Image;->getWidth()I

    move-result v12

    invoke-virtual/range {p1 .. p1}, Landroid/media/Image;->getHeight()I

    move-result v15

    move-object v0, v1

    move-object v1, v2

    move-object v2, v3

    move v3, v5

    move v4, v6

    move v5, v7

    move v6, v8

    move v7, v10

    move v8, v11

    move v10, v12

    move v11, v15

    move-object v12, v13

    .line 394
    invoke-static/range {v0 .. v12}, Lcom/morphoinc/core/MorphoPanoramaGP3;->nativeGetGain(Ljava/nio/ByteBuffer;Ljava/nio/ByteBuffer;Ljava/nio/ByteBuffer;IIIIIILjava/lang/String;II[D)I

    move-result v0

    if-eqz v0, :cond_0

    .line 400
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "nativeGetGain error. ret="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "MorphoPanoramaGP3"

    invoke-static {v1, v0}, Lcom/morphoinc/app/LogFilter;->e(Ljava/lang/String;Ljava/lang/String;)V

    const-wide/high16 v0, 0x3ff0000000000000L    # 1.0

    return-wide v0

    .line 403
    :cond_0
    sget-wide v0, Lcom/morphoinc/core/MorphoPanoramaGP3;->GAIN_COEF:D

    aget-wide v2, v13, v14

    mul-double/2addr v0, v2

    aput-wide v0, v13, v14

    return-wide v0
.end method

.method public getImage([BLandroid/graphics/Rect;)I
    .locals 10
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "output_image",
            "rect"
        }
    .end annotation

    const-string v0, "MorphoPanoramaGP3"

    const-string v1, "getImages -->"

    .line 275
    invoke-static {v0, v1}, Lcom/morphoinc/app/LogFilter;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 278
    iget-wide v3, p0, Lcom/morphoinc/core/MorphoPanoramaGP3;->mNative:J

    const-wide/16 v0, 0x0

    cmp-long v0, v3, v0

    if-eqz v0, :cond_0

    .line 280
    iget v6, p2, Landroid/graphics/Rect;->left:I

    iget v7, p2, Landroid/graphics/Rect;->top:I

    iget v8, p2, Landroid/graphics/Rect;->right:I

    iget v9, p2, Landroid/graphics/Rect;->bottom:I

    move-object v2, p0

    move-object v5, p1

    invoke-direct/range {v2 .. v9}, Lcom/morphoinc/core/MorphoPanoramaGP3;->nativeGetImage(J[BIIII)I

    move-result p0

    goto :goto_0

    :cond_0
    const p0, -0x7ffffffe

    :goto_0
    return p0
.end method

.method public getInputFolderPath()Ljava/lang/String;
    .locals 0

    .line 387
    iget-object p0, p0, Lcom/morphoinc/core/MorphoPanoramaGP3;->mFolderPathInputImages:Ljava/lang/String;

    return-object p0
.end method

.method public getInputImageFormat()Ljava/lang/String;
    .locals 0

    .line 322
    iget-object p0, p0, Lcom/morphoinc/core/MorphoPanoramaGP3;->mInputImageFormat:Ljava/lang/String;

    return-object p0
.end method

.method public getLastGravity()Lcom/morphoinc/core/MorphoPanoramaGP3$GravityParam;
    .locals 0

    .line 496
    iget-object p0, p0, Lcom/morphoinc/core/MorphoPanoramaGP3;->mGravity:Lcom/morphoinc/core/MorphoPanoramaGP3$GravityParam;

    invoke-virtual {p0}, Lcom/morphoinc/core/MorphoPanoramaGP3$GravityParam;->copyInstance()Lcom/morphoinc/core/MorphoPanoramaGP3$GravityParam;

    move-result-object p0

    return-object p0
.end method

.method public getOutputImage([BLandroid/graphics/Rect;)I
    .locals 10
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "output_image",
            "rect"
        }
    .end annotation

    const-string v0, "MorphoPanoramaGP3"

    const-string v1, "getOutputImage -->"

    .line 456
    invoke-static {v0, v1}, Lcom/morphoinc/app/LogFilter;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 457
    iget-wide v3, p0, Lcom/morphoinc/core/MorphoPanoramaGP3;->mNative:J

    const-wide/16 v0, 0x0

    cmp-long v0, v3, v0

    if-eqz v0, :cond_0

    .line 458
    iget v6, p2, Landroid/graphics/Rect;->left:I

    iget v7, p2, Landroid/graphics/Rect;->top:I

    iget v8, p2, Landroid/graphics/Rect;->right:I

    iget v9, p2, Landroid/graphics/Rect;->bottom:I

    move-object v2, p0

    move-object v5, p1

    invoke-direct/range {v2 .. v9}, Lcom/morphoinc/core/MorphoPanoramaGP3;->nativeGetOutputImage(J[BIIII)I

    move-result p0

    goto :goto_0

    :cond_0
    const p0, -0x7ffffffe

    :goto_0
    return p0
.end method

.method public getOutputImageSize([I)I
    .locals 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "size"
        }
    .end annotation

    const-string v0, "MorphoPanoramaGP3"

    const-string v1, "getOutputImageSize -->"

    .line 444
    invoke-static {v0, v1}, Lcom/morphoinc/app/LogFilter;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 445
    iget-wide v0, p0, Lcom/morphoinc/core/MorphoPanoramaGP3;->mNative:J

    const-wide/16 v2, 0x0

    cmp-long v2, v0, v2

    if-eqz v2, :cond_0

    .line 446
    invoke-direct {p0, v0, v1, p1}, Lcom/morphoinc/core/MorphoPanoramaGP3;->nativeGetOutputSize(J[I)I

    move-result p0

    goto :goto_0

    :cond_0
    const p0, -0x7ffffffe

    :goto_0
    return p0
.end method

.method public getRecommendedOutputSize(II)I
    .locals 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "width",
            "height"
        }
    .end annotation

    .line 768
    iget-wide v0, p0, Lcom/morphoinc/core/MorphoPanoramaGP3;->mNative:J

    const-wide/16 v2, 0x0

    cmp-long v2, v0, v2

    if-eqz v2, :cond_0

    .line 769
    invoke-direct {p0, v0, v1, p1, p2}, Lcom/morphoinc/core/MorphoPanoramaGP3;->nativeGetRecommendedOutputSize(JII)I

    move-result p0

    goto :goto_0

    :cond_0
    const p0, -0x7ffffffe

    :goto_0
    return p0
.end method

.method public getRotatedSmallImage([BLandroid/graphics/Rect;II)I
    .locals 10
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "output_image",
            "rect",
            "shrink_ratio",
            "angle"
        }
    .end annotation

    .line 294
    iget-wide v1, p0, Lcom/morphoinc/core/MorphoPanoramaGP3;->mNative:J

    const-wide/16 v3, 0x0

    cmp-long v0, v1, v3

    if-eqz v0, :cond_0

    .line 296
    iget v4, p2, Landroid/graphics/Rect;->left:I

    iget v5, p2, Landroid/graphics/Rect;->top:I

    iget v6, p2, Landroid/graphics/Rect;->right:I

    iget v7, p2, Landroid/graphics/Rect;->bottom:I

    move-object v0, p0

    move-object v3, p1

    move v8, p3

    move v9, p4

    invoke-direct/range {v0 .. v9}, Lcom/morphoinc/core/MorphoPanoramaGP3;->nativeGetRotatedSmallImage(J[BIIIIII)I

    move-result p0

    goto :goto_0

    :cond_0
    const p0, -0x7ffffffe

    :goto_0
    return p0
.end method

.method public getVersion()Ljava/lang/String;
    .locals 0

    .line 108
    invoke-static {}, Lcom/morphoinc/core/MorphoPanoramaGP3;->nativeGetVersion()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public initialize(Lcom/morphoinc/app/sdk/InitParam;)I
    .locals 8
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "param"
        }
    .end annotation

    .line 113
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "initialize -->"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/morphoinc/app/sdk/InitParam;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "MorphoPanoramaGP3"

    invoke-static {v1, v0}, Lcom/morphoinc/app/LogFilter;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 114
    iget-wide v0, p0, Lcom/morphoinc/core/MorphoPanoramaGP3;->mNativeOutputInfo:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-nez v0, :cond_0

    const p0, -0x7ffffffe

    return p0

    .line 120
    :cond_0
    invoke-direct {p0}, Lcom/morphoinc/core/MorphoPanoramaGP3;->createNativeObject()J

    move-result-wide v4

    iput-wide v4, p0, Lcom/morphoinc/core/MorphoPanoramaGP3;->mNative:J

    cmp-long v0, v4, v2

    if-eqz v0, :cond_1

    .line 123
    iget-wide v6, p0, Lcom/morphoinc/core/MorphoPanoramaGP3;->mNativeOutputInfo:J

    move-object v0, p0

    move-wide v1, v4

    move-object v3, p1

    move-wide v4, v6

    invoke-direct/range {v0 .. v5}, Lcom/morphoinc/core/MorphoPanoramaGP3;->nativeInitialize(JLcom/morphoinc/app/sdk/InitParam;J)I

    move-result v0

    goto :goto_0

    :cond_1
    const v0, -0x7ffffffc

    .line 130
    :goto_0
    iget-wide v1, p0, Lcom/morphoinc/core/MorphoPanoramaGP3;->mNative:J

    invoke-direct {p0, v1, v2, p1}, Lcom/morphoinc/core/MorphoPanoramaGP3;->nativeSetParam(JLcom/morphoinc/app/sdk/InitParam;)I

    return v0
.end method

.method public preparePanorama360(IILjava/lang/String;Ljava/lang/String;ZLcom/morphoinc/core/MorphoPanoramaGP3$GalleryInfoData;)I
    .locals 9
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "width",
            "height",
            "first_date",
            "last_date",
            "addMargin",
            "galleryInfoData"
        }
    .end annotation

    .line 708
    iget-wide v1, p0, Lcom/morphoinc/core/MorphoPanoramaGP3;->mNative:J

    const-wide/16 v3, 0x0

    cmp-long v0, v1, v3

    if-eqz v0, :cond_0

    move-object v0, p0

    move v3, p1

    move v4, p2

    move-object v5, p3

    move-object v6, p4

    move v7, p5

    move-object v8, p6

    .line 709
    invoke-direct/range {v0 .. v8}, Lcom/morphoinc/core/MorphoPanoramaGP3;->nativePreparePanorama360(JIILjava/lang/String;Ljava/lang/String;ZLcom/morphoinc/core/MorphoPanoramaGP3$GalleryInfoData;)I

    move-result p0

    goto :goto_0

    :cond_0
    const p0, -0x7ffffffe

    :goto_0
    return p0
.end method

.method public savePanorama360(IILjava/io/FileDescriptor;Ljava/lang/String;Ljava/lang/String;ZLcom/morphoinc/core/MorphoPanoramaGP3$GalleryInfoData;Z)I
    .locals 12
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "width",
            "height",
            "fd",
            "first_date",
            "last_date",
            "addMargin",
            "galleryInfoData",
            "useEndStatus"
        }
    .end annotation

    move-object v0, p0

    .line 592
    iget-wide v1, v0, Lcom/morphoinc/core/MorphoPanoramaGP3;->mNative:J

    const-wide/16 v3, 0x0

    cmp-long v1, v1, v3

    if-eqz v1, :cond_1

    .line 593
    invoke-static {p3}, Lcom/morphoinc/core/MorphoPanoramaGP3;->getFD(Ljava/io/FileDescriptor;)I

    move-result v6

    if-ltz v6, :cond_0

    .line 595
    iget-wide v1, v0, Lcom/morphoinc/core/MorphoPanoramaGP3;->mNative:J

    const/4 v5, 0x0

    move-object v0, p0

    move v3, p1

    move v4, p2

    move-object/from16 v7, p4

    move-object/from16 v8, p5

    move/from16 v9, p6

    move-object/from16 v10, p7

    move/from16 v11, p8

    invoke-direct/range {v0 .. v11}, Lcom/morphoinc/core/MorphoPanoramaGP3;->nativeSavePanorama360(JIILjava/lang/String;ILjava/lang/String;Ljava/lang/String;ZLcom/morphoinc/core/MorphoPanoramaGP3$GalleryInfoData;Z)I

    move-result v0

    goto :goto_0

    :cond_0
    const v0, -0x7ffffff0

    goto :goto_0

    :cond_1
    const v0, -0x7ffffffe

    :goto_0
    return v0
.end method

.method public savePanorama360(IILjava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLcom/morphoinc/core/MorphoPanoramaGP3$GalleryInfoData;Z)I
    .locals 12
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "width",
            "height",
            "path",
            "first_date",
            "last_date",
            "addMargin",
            "galleryInfoData",
            "useEndStatus"
        }
    .end annotation

    move-object v0, p0

    .line 579
    iget-wide v1, v0, Lcom/morphoinc/core/MorphoPanoramaGP3;->mNative:J

    const-wide/16 v3, 0x0

    cmp-long v3, v1, v3

    if-eqz v3, :cond_0

    const/4 v6, 0x0

    move-object v0, p0

    move v3, p1

    move v4, p2

    move-object v5, p3

    move-object/from16 v7, p4

    move-object/from16 v8, p5

    move/from16 v9, p6

    move-object/from16 v10, p7

    move/from16 v11, p8

    .line 580
    invoke-direct/range {v0 .. v11}, Lcom/morphoinc/core/MorphoPanoramaGP3;->nativeSavePanorama360(JIILjava/lang/String;ILjava/lang/String;Ljava/lang/String;ZLcom/morphoinc/core/MorphoPanoramaGP3$GalleryInfoData;Z)I

    move-result v0

    goto :goto_0

    :cond_0
    const v0, -0x7ffffffe

    :goto_0
    return v0
.end method

.method public savePanorama360Delay(Ljava/io/FileDescriptor;ZIZ)I
    .locals 9
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "fd",
            "use_wdr2",
            "endStatus",
            "useEndStatus"
        }
    .end annotation

    .line 737
    iget-wide v0, p0, Lcom/morphoinc/core/MorphoPanoramaGP3;->mNativeOutputInfo:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-eqz v0, :cond_1

    .line 739
    invoke-static {p1}, Lcom/morphoinc/core/MorphoPanoramaGP3;->getFD(Ljava/io/FileDescriptor;)I

    move-result v5

    if-ltz v5, :cond_0

    .line 741
    iget-wide v2, p0, Lcom/morphoinc/core/MorphoPanoramaGP3;->mNativeOutputInfo:J

    const/4 v4, 0x0

    move-object v1, p0

    move v6, p2

    move v7, p3

    move v8, p4

    invoke-direct/range {v1 .. v8}, Lcom/morphoinc/core/MorphoPanoramaGP3;->nativeSavePanorama360Delay(JLjava/lang/String;IZIZ)I

    move-result p0

    goto :goto_0

    :cond_0
    const p0, -0x7ffffff0

    goto :goto_0

    :cond_1
    const p0, -0x7ffffffe

    :goto_0
    return p0
.end method

.method public savePanorama360Delay(Ljava/lang/String;ZIZ)I
    .locals 8
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "path",
            "use_wdr2",
            "endStatus",
            "useEndStatus"
        }
    .end annotation

    .line 721
    iget-wide v1, p0, Lcom/morphoinc/core/MorphoPanoramaGP3;->mNativeOutputInfo:J

    const-wide/16 v3, 0x0

    cmp-long v0, v1, v3

    if-eqz v0, :cond_0

    const/4 v4, 0x0

    move-object v0, p0

    move-object v3, p1

    move v5, p2

    move v6, p3

    move v7, p4

    .line 723
    invoke-direct/range {v0 .. v7}, Lcom/morphoinc/core/MorphoPanoramaGP3;->nativeSavePanorama360Delay(JLjava/lang/String;IZIZ)I

    move-result p0

    goto :goto_0

    :cond_0
    const p0, -0x7ffffffe

    :goto_0
    return p0
.end method

.method public setAttachEnabled(Z)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "enabled"
        }
    .end annotation

    .line 102
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "setAttachEnabled -->"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "MorphoPanoramaGP3"

    invoke-static {v1, v0}, Lcom/morphoinc/app/LogFilter;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 103
    iput-boolean p1, p0, Lcom/morphoinc/core/MorphoPanoramaGP3;->mAttachEnabled:Z

    return-void
.end method

.method public setGyroscopeData([Lcom/morphoinc/core/MorphoSensorFusion$SensorData;)I
    .locals 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "sensor_data"
        }
    .end annotation

    .line 542
    iget-wide v0, p0, Lcom/morphoinc/core/MorphoPanoramaGP3;->mNative:J

    const-wide/16 v2, 0x0

    cmp-long v2, v0, v2

    if-eqz v2, :cond_0

    .line 543
    invoke-direct {p0, v0, v1, p1}, Lcom/morphoinc/core/MorphoPanoramaGP3;->nativeSetGyroscopeData(J[Lcom/morphoinc/core/MorphoSensorFusion$SensorData;)I

    move-result p0

    goto :goto_0

    :cond_0
    const p0, -0x7ffffffe

    :goto_0
    return p0
.end method

.method public setInitialRotationByGravity(DDD)I
    .locals 9
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "x",
            "y",
            "z"
        }
    .end annotation

    .line 483
    iget-wide v1, p0, Lcom/morphoinc/core/MorphoPanoramaGP3;->mNative:J

    const-wide/16 v3, 0x0

    cmp-long v0, v1, v3

    if-eqz v0, :cond_0

    move-object v0, p0

    move-wide v3, p1

    move-wide v5, p3

    move-wide v7, p5

    .line 484
    invoke-direct/range {v0 .. v8}, Lcom/morphoinc/core/MorphoPanoramaGP3;->nativeSetInitialRotationByGravity(JDDD)I

    move-result v0

    .line 485
    iget-object p0, p0, Lcom/morphoinc/core/MorphoPanoramaGP3;->mGravity:Lcom/morphoinc/core/MorphoPanoramaGP3$GravityParam;

    iput-wide p1, p0, Lcom/morphoinc/core/MorphoPanoramaGP3$GravityParam;->x:D

    .line 486
    iput-wide p3, p0, Lcom/morphoinc/core/MorphoPanoramaGP3$GravityParam;->y:D

    .line 487
    iput-wide p5, p0, Lcom/morphoinc/core/MorphoPanoramaGP3$GravityParam;->z:D

    goto :goto_0

    :cond_0
    const v0, -0x7ffffffe

    :goto_0
    return v0
.end method

.method public setInputImageFormat(Ljava/lang/String;)I
    .locals 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "format"
        }
    .end annotation

    .line 343
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "setInputImageFormat -->"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "MorphoPanoramaGP3"

    invoke-static {v1, v0}, Lcom/morphoinc/app/LogFilter;->i(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, ""

    .line 346
    iput-object v0, p0, Lcom/morphoinc/core/MorphoPanoramaGP3;->mInputImageFormat:Ljava/lang/String;

    .line 347
    iget-wide v0, p0, Lcom/morphoinc/core/MorphoPanoramaGP3;->mNative:J

    const-wide/16 v2, 0x0

    cmp-long v2, v0, v2

    if-eqz v2, :cond_0

    .line 349
    invoke-direct {p0, v0, v1, p1}, Lcom/morphoinc/core/MorphoPanoramaGP3;->nativeSetImageFormat(JLjava/lang/String;)I

    move-result v0

    if-nez v0, :cond_1

    .line 351
    iput-object p1, p0, Lcom/morphoinc/core/MorphoPanoramaGP3;->mInputImageFormat:Ljava/lang/String;

    goto :goto_0

    :cond_0
    const v0, -0x7ffffffe

    :cond_1
    :goto_0
    return v0
.end method

.method public setPreviewImageSize(IILandroid/graphics/Bitmap;)I
    .locals 8
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "width",
            "height",
            "bitmap"
        }
    .end annotation

    const-string v0, "MorphoPanoramaGP3"

    const-string v1, "updatePreviewImage -->"

    .line 309
    invoke-static {v0, v1}, Lcom/morphoinc/app/LogFilter;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 310
    iget-wide v3, p0, Lcom/morphoinc/core/MorphoPanoramaGP3;->mNative:J

    const-wide/16 v0, 0x0

    cmp-long v0, v3, v0

    if-eqz v0, :cond_0

    move-object v2, p0

    move v5, p1

    move v6, p2

    move-object v7, p3

    .line 311
    invoke-direct/range {v2 .. v7}, Lcom/morphoinc/core/MorphoPanoramaGP3;->nativeSetPreviewImageSize(JIILandroid/graphics/Bitmap;)I

    move-result p0

    goto :goto_0

    :cond_0
    const p0, -0x7ffffffe

    :goto_0
    return p0
.end method

.method public setRotationVector([D)I
    .locals 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "val"
        }
    .end annotation

    .line 555
    iget-wide v0, p0, Lcom/morphoinc/core/MorphoPanoramaGP3;->mNative:J

    const-wide/16 v2, 0x0

    cmp-long v2, v0, v2

    if-eqz v2, :cond_0

    .line 556
    invoke-direct {p0, v0, v1, p1}, Lcom/morphoinc/core/MorphoPanoramaGP3;->nativeSetRotationVector(J[D)I

    move-result p0

    goto :goto_0

    :cond_0
    const p0, -0x7ffffffe

    :goto_0
    return p0
.end method

.method public setRunParams(Lcom/morphoinc/app/sdk/InitParam;)I
    .locals 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "param"
        }
    .end annotation

    .line 757
    iget-wide v0, p0, Lcom/morphoinc/core/MorphoPanoramaGP3;->mNative:J

    const-wide/16 v2, 0x0

    cmp-long v2, v0, v2

    if-eqz v2, :cond_0

    .line 758
    invoke-direct {p0, v0, v1, p1}, Lcom/morphoinc/core/MorphoPanoramaGP3;->nativeSetParam(JLcom/morphoinc/app/sdk/InitParam;)I

    move-result p0

    goto :goto_0

    :cond_0
    const p0, -0x7ffffffe

    :goto_0
    return p0
.end method

.method public start(II)I
    .locals 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x10,
            0x10
        }
        names = {
            "input_width",
            "input_height"
        }
    .end annotation

    const-string v0, "MorphoPanoramaGP3"

    const-string v1, "start -->"

    .line 174
    invoke-static {v0, v1}, Lcom/morphoinc/app/LogFilter;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 175
    iget-wide v0, p0, Lcom/morphoinc/core/MorphoPanoramaGP3;->mNative:J

    const-wide/16 v2, 0x0

    cmp-long v2, v0, v2

    if-eqz v2, :cond_0

    .line 176
    invoke-direct {p0, v0, v1, p1, p2}, Lcom/morphoinc/core/MorphoPanoramaGP3;->nativeStart(JII)I

    move-result p0

    goto :goto_0

    :cond_0
    const p0, -0x7ffffffe

    :goto_0
    return p0
.end method
