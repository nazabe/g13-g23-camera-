.class public Lcom/android/camera/singleblur/Share;
.super Ljava/lang/Object;
.source "Share.java"


# static fields
.field public static final CAPTURE_SEGMENT_MODEL_LISTS:[Ljava/lang/String;

.field public static final IMAGE_LOAD_MAX_HEIGHT:I = 0x780

.field public static final IMAGE_LOAD_MAX_WIDTH:I = 0x438

.field public static final IMAGE_SAVE_DIR:Ljava/lang/String; = "/sdcard/sensetime/com.sensetime.blur.sample/"

.field public static final LICENSE_FILE_NAME:Ljava/lang/String; = "license_debug.lic"

.field public static final PREVIEW_SEGMENT_MODEL_LISTS:[Ljava/lang/String;

.field public static final SEGMENT_MODEL_NAME_4X:Ljava/lang/String; = "4x.model"

.field public static final SEGMENT_MODEL_NAME_4X_REARCAMERA:Ljava/lang/String; = "M_Segment_4x_RearCamera_V1.model"

.field public static final SEGMENT_MODEL_NAME_DOUBLELOSS_LARGE:Ljava/lang/String; = "doubleloss_large.model"

.field public static final SEGMENT_MODEL_NAME_DOUBLELOSS_V1:Ljava/lang/String; = "M_Segment_DoubleLoss_V1.model"

.field public static final SEGMENT_MODEL_NAME_SUBNET_REARCAMERA:Ljava/lang/String; = "M_Segment_Subnet_RearCamera_V1.model"

.field public static SPINNER_CAPTURE_SEGMENT_MODEL_LISTS:[Ljava/lang/String; = null

.field public static SPINNER_PREVIEW_SEGMENT_MODEL_LISTS:[Ljava/lang/String; = null

.field public static blurProgress:I = 0x0

.field public static gradualBlurStrength:[F = null

.field public static pictureData:[B = null

.field public static final segmentLenght:I = 0xf0


# direct methods
.method static constructor <clinit>()V
    .locals 6

    const/4 v0, 0x4

    new-array v0, v0, [F

    .line 9
    fill-array-data v0, :array_0

    sput-object v0, Lcom/android/camera/singleblur/Share;->gradualBlurStrength:[F

    const-string v0, "4x.model"

    const-string v1, "M_Segment_DoubleLoss_V1.model"

    const-string v2, "doubleloss_large.model"

    .line 20
    filled-new-array {v1, v2, v0}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/android/camera/singleblur/Share;->PREVIEW_SEGMENT_MODEL_LISTS:[Ljava/lang/String;

    .line 25
    filled-new-array {v1, v2}, [Ljava/lang/String;

    move-result-object v1

    sput-object v1, Lcom/android/camera/singleblur/Share;->CAPTURE_SEGMENT_MODEL_LISTS:[Ljava/lang/String;

    const/4 v1, 0x0

    .line 34
    sput-object v1, Lcom/android/camera/singleblur/Share;->SPINNER_PREVIEW_SEGMENT_MODEL_LISTS:[Ljava/lang/String;

    .line 35
    sput-object v1, Lcom/android/camera/singleblur/Share;->SPINNER_CAPTURE_SEGMENT_MODEL_LISTS:[Ljava/lang/String;

    .line 38
    array-length v0, v0

    add-int/lit8 v0, v0, 0x1

    new-array v0, v0, [Ljava/lang/String;

    sput-object v0, Lcom/android/camera/singleblur/Share;->SPINNER_PREVIEW_SEGMENT_MODEL_LISTS:[Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "Default"

    .line 39
    aput-object v2, v0, v1

    move v0, v1

    .line 40
    :goto_0
    sget-object v3, Lcom/android/camera/singleblur/Share;->PREVIEW_SEGMENT_MODEL_LISTS:[Ljava/lang/String;

    array-length v4, v3

    if-ge v0, v4, :cond_0

    .line 41
    sget-object v4, Lcom/android/camera/singleblur/Share;->SPINNER_PREVIEW_SEGMENT_MODEL_LISTS:[Ljava/lang/String;

    add-int/lit8 v5, v0, 0x1

    aget-object v0, v3, v0

    aput-object v0, v4, v5

    move v0, v5

    goto :goto_0

    .line 44
    :cond_0
    sget-object v0, Lcom/android/camera/singleblur/Share;->CAPTURE_SEGMENT_MODEL_LISTS:[Ljava/lang/String;

    array-length v0, v0

    add-int/lit8 v0, v0, 0x1

    new-array v0, v0, [Ljava/lang/String;

    sput-object v0, Lcom/android/camera/singleblur/Share;->SPINNER_CAPTURE_SEGMENT_MODEL_LISTS:[Ljava/lang/String;

    .line 45
    aput-object v2, v0, v1

    .line 46
    :goto_1
    sget-object v0, Lcom/android/camera/singleblur/Share;->CAPTURE_SEGMENT_MODEL_LISTS:[Ljava/lang/String;

    array-length v2, v0

    if-ge v1, v2, :cond_1

    .line 47
    sget-object v2, Lcom/android/camera/singleblur/Share;->SPINNER_CAPTURE_SEGMENT_MODEL_LISTS:[Ljava/lang/String;

    add-int/lit8 v3, v1, 0x1

    aget-object v0, v0, v1

    aput-object v0, v2, v3

    move v1, v3

    goto :goto_1

    :cond_1
    return-void

    :array_0
    .array-data 4
        0x3f800000    # 1.0f
        0x3f333333    # 0.7f
        0x3f000000    # 0.5f
        0x3e99999a    # 0.3f
    .end array-data
.end method

.method public constructor <init>()V
    .locals 0

    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
