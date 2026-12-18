.class public Lcom/android/camera/util/PersistUtil;
.super Ljava/lang/Object;
.source "PersistUtil.java"


# static fields
.field public static final CAMERA2_DEBUG_DUMP_ALL:I = 0x64

.field public static final CAMERA2_DEBUG_DUMP_IMAGE:I = 0x1

.field public static final CAMERA2_DEBUG_DUMP_LOG:I = 0x2

.field private static final CAMERA_SENSOR_HORIZONTAL_ALIGNED:I = 0x0

.field private static final CAMERA_SENSOR_VERTICAL_ALIGNED:I = 0x1

.field private static final CIRCULAR_BUFFER_SIZE_PERSIST:I

.field private static final PERSIST_BURST_COUNT:I

.field private static final PERSIST_CAMERA_CAMERA2:Z

.field private static final PERSIST_CAMERA_CANCEL_TOUCHFOCUS_DELAY:I

.field private static final PERSIST_CAMERA_CS_BRINTENSITY_KEY:Ljava/lang/String;

.field private static final PERSIST_CAMERA_CS_SMOOTH_KEY:Ljava/lang/String;

.field private static final PERSIST_CAMERA_DEBUG:I

.field private static final PERSIST_CAMERA_PREVIEW_RESTART_ENABLED:Z

.field private static final PERSIST_CAMERA_PREVIEW_SIZE:Ljava/lang/String;

.field private static final PERSIST_CAMERA_SAVE_IN_SD_ENABLED:Z

.field private static final PERSIST_CAMERA_SENSOR_ALIGN_KEY:I

.field private static final PERSIST_CAMERA_STILLMORE_BRCOLR:Ljava/lang/String;

.field private static final PERSIST_CAMERA_STILLMORE_BRINTENSITY:Ljava/lang/String;

.field private static final PERSIST_CAMERA_STILLMORE_NUM_REQUIRED_IMAGE:I

.field private static final PERSIST_CAMERA_STILLMORE_SMOOTHINGINTENSITY:Ljava/lang/String;

.field private static final PERSIST_CAMERA_UI_AUTO_TEST_ENABLED:Z

.field private static final PERSIST_CAMERA_VIDEO_SIZE:Ljava/lang/String;

.field private static final PERSIST_CAMERA_ZSL:Z

.field private static final PERSIST_CAPTURE_ANIMATION_ENABLED:Z

.field private static final PERSIST_CS_TIMEOUT:I

.field private static final PERSIST_DISABLE_QCOM_MISC_SETTING:Z

.field private static final PERSIST_DISPLAY_LMAX:Ljava/lang/String;

.field private static final PERSIST_DISPLAY_UMAX:Ljava/lang/String;

.field private static final PERSIST_DUMP_DEPTH_ENABLED:Z

.field private static final PERSIST_DUMP_FRAMES_ENABLED:Z

.field private static final PERSIST_DUMP_YUV_ENABLED:Z

.field private static final PERSIST_LONGSHOT_SHOT_LIMIT:I

.field private static final PERSIST_LONG_SAVE_ENABLED:Z

.field private static final PERSIST_MEMORY_LIMIT:I

.field private static final PERSIST_PICTURE_FLIP_VALUE:I

.field private static final PERSIST_PREVIEW_SIZE:I

.field private static final PERSIST_SKIP_MEMORY_CHECK:Z

.field private static final PERSIST_SKIP_MEM_CHECK_ENABLED:Z

.field private static final PERSIST_TIMESTAMP_LIMIT:J

.field private static final PERSIST_VIDEO_FLIP_VALUE:I

.field private static final PERSIST_YV_12_FORMAT_ENABLED:Z

.field private static final PERSIST_ZZHDR_ENABLED:Z

.field private static final PREVIEW_FLIP_VALUE:I

.field private static final SAVE_TASK_MEMORY_LIMIT_IN_MB:I


# direct methods
.method static constructor <clinit>()V
    .locals 10

    const/16 v0, 0x3c

    const-string v1, "persist.sys.camera.perf.memlimit"

    .line 46
    invoke-static {v1, v0}, Landroid/os/SystemProperties;->getInt(Ljava/lang/String;I)I

    move-result v0

    sput v0, Lcom/android/camera/util/PersistUtil;->PERSIST_MEMORY_LIMIT:I

    const-string v0, "persist.sys.camera.perf.skip_memck"

    const/4 v2, 0x0

    .line 48
    invoke-static {v0, v2}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z

    move-result v3

    sput-boolean v3, Lcom/android/camera/util/PersistUtil;->PERSIST_SKIP_MEMORY_CHECK:Z

    const-string v3, "persist.sys.camera.longshot.shotnum"

    const/16 v4, 0x1e

    .line 50
    invoke-static {v3, v4}, Landroid/os/SystemProperties;->getInt(Ljava/lang/String;I)I

    move-result v3

    sput v3, Lcom/android/camera/util/PersistUtil;->PERSIST_LONGSHOT_SHOT_LIMIT:I

    const-string v3, "persist.sys.camera.preview.size"

    const-string v4, ""

    .line 52
    invoke-static {v3, v4}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    sput-object v5, Lcom/android/camera/util/PersistUtil;->PERSIST_CAMERA_PREVIEW_SIZE:Ljava/lang/String;

    const-string v5, "persist.sys.camera.video.size"

    .line 54
    invoke-static {v5, v4}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    sput-object v5, Lcom/android/camera/util/PersistUtil;->PERSIST_CAMERA_VIDEO_SIZE:Ljava/lang/String;

    const-string v5, "persist.sys.camera.camera2"

    const/4 v6, 0x1

    .line 56
    invoke-static {v5, v6}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z

    move-result v5

    sput-boolean v5, Lcom/android/camera/util/PersistUtil;->PERSIST_CAMERA_CAMERA2:Z

    const-string v5, "persist.sys.camera.zsl.disabled"

    .line 58
    invoke-static {v5, v2}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z

    move-result v5

    sput-boolean v5, Lcom/android/camera/util/PersistUtil;->PERSIST_CAMERA_ZSL:Z

    const-string v5, "persist.sys.camera.focus_delay"

    const/16 v7, 0x1388

    .line 60
    invoke-static {v5, v7}, Landroid/os/SystemProperties;->getInt(Ljava/lang/String;I)I

    move-result v5

    sput v5, Lcom/android/camera/util/PersistUtil;->PERSIST_CAMERA_CANCEL_TOUCHFOCUS_DELAY:I

    const-string v5, "persist.sys.camera.debug"

    .line 62
    invoke-static {v5, v2}, Landroid/os/SystemProperties;->getInt(Ljava/lang/String;I)I

    move-result v5

    sput v5, Lcom/android/camera/util/PersistUtil;->PERSIST_CAMERA_DEBUG:I

    const-string v5, "persist.sys.camera.stm_brcolor"

    const-string v7, "0.5"

    .line 64
    invoke-static {v5, v7}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    sput-object v5, Lcom/android/camera/util/PersistUtil;->PERSIST_CAMERA_STILLMORE_BRCOLR:Ljava/lang/String;

    const-string v5, "persist.sys.camera.stm_brintensity"

    const-string v8, "0.6"

    .line 66
    invoke-static {v5, v8}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    sput-object v5, Lcom/android/camera/util/PersistUtil;->PERSIST_CAMERA_STILLMORE_BRINTENSITY:Ljava/lang/String;

    const-string v5, "persist.sys.camera.stm_smooth"

    const-string v8, "0"

    .line 68
    invoke-static {v5, v8}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    sput-object v5, Lcom/android/camera/util/PersistUtil;->PERSIST_CAMERA_STILLMORE_SMOOTHINGINTENSITY:Ljava/lang/String;

    const-string v5, "persist.sys.camera.stm_img_nums"

    const/4 v8, 0x5

    .line 70
    invoke-static {v5, v8}, Landroid/os/SystemProperties;->getInt(Ljava/lang/String;I)I

    move-result v5

    sput v5, Lcom/android/camera/util/PersistUtil;->PERSIST_CAMERA_STILLMORE_NUM_REQUIRED_IMAGE:I

    const-string v5, "persist.sys.camera.sensor.brinten"

    const-string v9, "0.0"

    .line 72
    invoke-static {v5, v9}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    sput-object v5, Lcom/android/camera/util/PersistUtil;->PERSIST_CAMERA_CS_BRINTENSITY_KEY:Ljava/lang/String;

    const-string v5, "persist.sys.camera.sensor.smooth"

    .line 74
    invoke-static {v5, v7}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    sput-object v5, Lcom/android/camera/util/PersistUtil;->PERSIST_CAMERA_CS_SMOOTH_KEY:Ljava/lang/String;

    const-string v5, "persist.sys.camera.sensor.align"

    .line 76
    invoke-static {v5, v2}, Landroid/os/SystemProperties;->getInt(Ljava/lang/String;I)I

    move-result v5

    sput v5, Lcom/android/camera/util/PersistUtil;->PERSIST_CAMERA_SENSOR_ALIGN_KEY:I

    const-string v5, "persist.sys.camera.zsl.buffer.size"

    .line 79
    invoke-static {v5, v8}, Landroid/os/SystemProperties;->getInt(Ljava/lang/String;I)I

    move-result v5

    sput v5, Lcom/android/camera/util/PersistUtil;->CIRCULAR_BUFFER_SIZE_PERSIST:I

    const/16 v5, 0x50

    .line 81
    invoke-static {v1, v5}, Landroid/os/SystemProperties;->getInt(Ljava/lang/String;I)I

    move-result v1

    sput v1, Lcom/android/camera/util/PersistUtil;->SAVE_TASK_MEMORY_LIMIT_IN_MB:I

    const-string v1, "persist.sys.camera.ui.auto_test"

    .line 83
    invoke-static {v1, v2}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    sput-boolean v1, Lcom/android/camera/util/PersistUtil;->PERSIST_CAMERA_UI_AUTO_TEST_ENABLED:Z

    const-string v1, "persist.sys.env.camera.saveinsd"

    .line 85
    invoke-static {v1, v2}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    sput-boolean v1, Lcom/android/camera/util/PersistUtil;->PERSIST_CAMERA_SAVE_IN_SD_ENABLED:Z

    const-string v1, "persist.sys.camera.longshot.save"

    .line 87
    invoke-static {v1, v2}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    sput-boolean v1, Lcom/android/camera/util/PersistUtil;->PERSIST_LONG_SAVE_ENABLED:Z

    const-string v1, "persist.sys.camera.feature.restart"

    .line 89
    invoke-static {v1, v2}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    sput-boolean v1, Lcom/android/camera/util/PersistUtil;->PERSIST_CAMERA_PREVIEW_RESTART_ENABLED:Z

    const-string v1, "persist.sys.camera.capture.animate"

    .line 91
    invoke-static {v1, v6}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    sput-boolean v1, Lcom/android/camera/util/PersistUtil;->PERSIST_CAPTURE_ANIMATION_ENABLED:Z

    .line 93
    invoke-static {v0, v2}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    sput-boolean v0, Lcom/android/camera/util/PersistUtil;->PERSIST_SKIP_MEM_CHECK_ENABLED:Z

    const-string v0, "persist.sys.camera.zzhdr.enable"

    .line 95
    invoke-static {v0, v2}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    sput-boolean v0, Lcom/android/camera/util/PersistUtil;->PERSIST_ZZHDR_ENABLED:Z

    .line 97
    invoke-static {v3, v2}, Landroid/os/SystemProperties;->getInt(Ljava/lang/String;I)I

    move-result v0

    sput v0, Lcom/android/camera/util/PersistUtil;->PERSIST_PREVIEW_SIZE:I

    const-string v0, "persist.sys.camera.cs.threshold"

    const-wide/16 v5, 0xa

    .line 99
    invoke-static {v0, v5, v6}, Landroid/os/SystemProperties;->getLong(Ljava/lang/String;J)J

    move-result-wide v0

    sput-wide v0, Lcom/android/camera/util/PersistUtil;->PERSIST_TIMESTAMP_LIMIT:J

    const-string v0, "persist.sys.camera.cs.burstcount"

    const/4 v1, 0x4

    .line 101
    invoke-static {v0, v1}, Landroid/os/SystemProperties;->getInt(Ljava/lang/String;I)I

    move-result v0

    sput v0, Lcom/android/camera/util/PersistUtil;->PERSIST_BURST_COUNT:I

    const-string v0, "persist.sys.camera.cs.dumpframes"

    .line 103
    invoke-static {v0, v2}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    sput-boolean v0, Lcom/android/camera/util/PersistUtil;->PERSIST_DUMP_FRAMES_ENABLED:Z

    const-string v0, "persist.sys.camera.cs.dumpyuv"

    .line 105
    invoke-static {v0, v2}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    sput-boolean v0, Lcom/android/camera/util/PersistUtil;->PERSIST_DUMP_YUV_ENABLED:Z

    const-string v0, "persist.sys.camera.cs.timeout"

    const/16 v1, 0x12c

    .line 107
    invoke-static {v0, v1}, Landroid/os/SystemProperties;->getInt(Ljava/lang/String;I)I

    move-result v0

    sput v0, Lcom/android/camera/util/PersistUtil;->PERSIST_CS_TIMEOUT:I

    const-string v0, "persist.sys.camera.cs.dumpdepth"

    .line 109
    invoke-static {v0, v2}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    sput-boolean v0, Lcom/android/camera/util/PersistUtil;->PERSIST_DUMP_DEPTH_ENABLED:Z

    const-string v0, "persist.sys.camera.qcom.misc.disable"

    .line 111
    invoke-static {v0, v2}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    sput-boolean v0, Lcom/android/camera/util/PersistUtil;->PERSIST_DISABLE_QCOM_MISC_SETTING:Z

    const-string v0, "persist.sys.debug.camera.preview.flip"

    .line 113
    invoke-static {v0, v2}, Landroid/os/SystemProperties;->getInt(Ljava/lang/String;I)I

    move-result v0

    sput v0, Lcom/android/camera/util/PersistUtil;->PREVIEW_FLIP_VALUE:I

    const-string v0, "persist.sys.debug.camera.video.flip"

    .line 115
    invoke-static {v0, v2}, Landroid/os/SystemProperties;->getInt(Ljava/lang/String;I)I

    move-result v0

    sput v0, Lcom/android/camera/util/PersistUtil;->PERSIST_VIDEO_FLIP_VALUE:I

    const-string v0, "persist.sys.debug.camera.picture.flip"

    .line 117
    invoke-static {v0, v2}, Landroid/os/SystemProperties;->getInt(Ljava/lang/String;I)I

    move-result v0

    sput v0, Lcom/android/camera/util/PersistUtil;->PERSIST_PICTURE_FLIP_VALUE:I

    const-string v0, "persist.sys.camera.debug.camera.yv12"

    .line 119
    invoke-static {v0, v2}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    sput-boolean v0, Lcom/android/camera/util/PersistUtil;->PERSIST_YV_12_FORMAT_ENABLED:Z

    const-string v0, "persist.sys.camera.display.umax"

    .line 121
    invoke-static {v0, v4}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/android/camera/util/PersistUtil;->PERSIST_DISPLAY_UMAX:Ljava/lang/String;

    const-string v0, "persist.sys.camera.display.lmax"

    .line 123
    invoke-static {v0, v4}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/android/camera/util/PersistUtil;->PERSIST_DISPLAY_LMAX:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 36
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getCamera2Debug()I
    .locals 1

    .line 175
    sget v0, Lcom/android/camera/util/PersistUtil;->PERSIST_CAMERA_DEBUG:I

    return v0
.end method

.method public static getCamera2Mode()Z
    .locals 1

    .line 167
    sget-boolean v0, Lcom/android/camera/util/PersistUtil;->PERSIST_CAMERA_CAMERA2:Z

    return v0
.end method

.method public static getCameraPreviewSize()Landroid/graphics/Point;
    .locals 3

    .line 142
    sget-object v0, Lcom/android/camera/util/PersistUtil;->PERSIST_CAMERA_PREVIEW_SIZE:Ljava/lang/String;

    if-eqz v0, :cond_0

    const-string v1, "x"

    .line 143
    invoke-virtual {v0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 144
    array-length v1, v0

    const/4 v2, 0x2

    if-lt v1, v2, :cond_0

    .line 145
    new-instance v1, Landroid/graphics/Point;

    invoke-direct {v1}, Landroid/graphics/Point;-><init>()V

    const/4 v2, 0x0

    .line 146
    aget-object v2, v0, v2

    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2

    iput v2, v1, Landroid/graphics/Point;->x:I

    const/4 v2, 0x1

    .line 147
    aget-object v0, v0, v2

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    iput v0, v1, Landroid/graphics/Point;->y:I

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    return-object v1
.end method

.method public static getCameraVideoSize()Landroid/graphics/Point;
    .locals 3

    .line 155
    sget-object v0, Lcom/android/camera/util/PersistUtil;->PERSIST_CAMERA_VIDEO_SIZE:Ljava/lang/String;

    if-eqz v0, :cond_0

    const-string v1, "x"

    .line 156
    invoke-virtual {v0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 157
    array-length v1, v0

    const/4 v2, 0x2

    if-lt v1, v2, :cond_0

    .line 158
    new-instance v1, Landroid/graphics/Point;

    invoke-direct {v1}, Landroid/graphics/Point;-><init>()V

    const/4 v2, 0x0

    .line 159
    aget-object v2, v0, v2

    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2

    iput v2, v1, Landroid/graphics/Point;->x:I

    const/4 v2, 0x1

    .line 160
    aget-object v0, v0, v2

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    iput v0, v1, Landroid/graphics/Point;->y:I

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    return-object v1
.end method

.method public static getCameraZSLDisabled()Z
    .locals 1

    .line 171
    sget-boolean v0, Lcom/android/camera/util/PersistUtil;->PERSIST_CAMERA_ZSL:Z

    return v0
.end method

.method public static getCancelTouchFocusDelay()I
    .locals 1

    .line 201
    sget v0, Lcom/android/camera/util/PersistUtil;->PERSIST_CAMERA_CANCEL_TOUCHFOCUS_DELAY:I

    return v0
.end method

.method public static getCircularBufferSize()I
    .locals 1

    .line 217
    sget v0, Lcom/android/camera/util/PersistUtil;->CIRCULAR_BUFFER_SIZE_PERSIST:I

    return v0
.end method

.method public static getClearSightTimeout()I
    .locals 1

    .line 279
    sget v0, Lcom/android/camera/util/PersistUtil;->PERSIST_CS_TIMEOUT:I

    return v0
.end method

.method public static getDisplayLMax()Ljava/lang/String;
    .locals 1

    .line 311
    sget-object v0, Lcom/android/camera/util/PersistUtil;->PERSIST_DISPLAY_LMAX:Ljava/lang/String;

    return-object v0
.end method

.method public static getDisplayUMax()Ljava/lang/String;
    .locals 1

    .line 307
    sget-object v0, Lcom/android/camera/util/PersistUtil;->PERSIST_DISPLAY_UMAX:Ljava/lang/String;

    return-object v0
.end method

.method public static getDualCameraBrIntensity()F
    .locals 1

    .line 205
    sget-object v0, Lcom/android/camera/util/PersistUtil;->PERSIST_CAMERA_CS_BRINTENSITY_KEY:Ljava/lang/String;

    invoke-static {v0}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v0

    return v0
.end method

.method public static getDualCameraSensorAlign()Z
    .locals 2

    .line 213
    sget v0, Lcom/android/camera/util/PersistUtil;->PERSIST_CAMERA_SENSOR_ALIGN_KEY:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    return v1
.end method

.method public static getDualCameraSmoothingIntensity()F
    .locals 1

    .line 209
    sget-object v0, Lcom/android/camera/util/PersistUtil;->PERSIST_CAMERA_CS_SMOOTH_KEY:Ljava/lang/String;

    invoke-static {v0}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v0

    return v0
.end method

.method public static getImageToBurst()I
    .locals 1

    .line 267
    sget v0, Lcom/android/camera/util/PersistUtil;->PERSIST_BURST_COUNT:I

    return v0
.end method

.method public static getLongshotShotLimit()I
    .locals 1

    .line 134
    sget v0, Lcom/android/camera/util/PersistUtil;->PERSIST_LONGSHOT_SHOT_LIMIT:I

    return v0
.end method

.method public static getLongshotShotLimit(I)I
    .locals 1

    const-string v0, "persist.sys.camera.longshot.shotnum"

    .line 137
    invoke-static {v0, p0}, Landroid/os/SystemProperties;->getInt(Ljava/lang/String;I)I

    move-result p0

    return p0
.end method

.method public static getMemoryLimit()I
    .locals 1

    .line 126
    sget v0, Lcom/android/camera/util/PersistUtil;->PERSIST_MEMORY_LIMIT:I

    return v0
.end method

.method public static getPictureFlip()I
    .locals 1

    .line 299
    sget v0, Lcom/android/camera/util/PersistUtil;->PERSIST_PICTURE_FLIP_VALUE:I

    return v0
.end method

.method public static getPreviewFlip()I
    .locals 1

    .line 291
    sget v0, Lcom/android/camera/util/PersistUtil;->PREVIEW_FLIP_VALUE:I

    return v0
.end method

.method public static getPreviewSize()I
    .locals 1

    .line 259
    sget v0, Lcom/android/camera/util/PersistUtil;->PERSIST_PREVIEW_SIZE:I

    return v0
.end method

.method public static getSaveTaskMemoryLimitInMb()I
    .locals 1

    .line 221
    sget v0, Lcom/android/camera/util/PersistUtil;->SAVE_TASK_MEMORY_LIMIT_IN_MB:I

    return v0
.end method

.method public static getSkipMemoryCheck()Z
    .locals 1

    .line 130
    sget-boolean v0, Lcom/android/camera/util/PersistUtil;->PERSIST_SKIP_MEMORY_CHECK:Z

    return v0
.end method

.method public static getStillmoreBrColor()F
    .locals 2

    .line 179
    sget-object v0, Lcom/android/camera/util/PersistUtil;->PERSIST_CAMERA_STILLMORE_BRCOLR:Ljava/lang/String;

    invoke-static {v0}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v0

    const/4 v1, 0x0

    cmpg-float v1, v0, v1

    if-ltz v1, :cond_0

    const/high16 v1, 0x3f800000    # 1.0f

    cmpl-float v1, v0, v1

    if-lez v1, :cond_1

    :cond_0
    const/high16 v0, 0x3f000000    # 0.5f

    :cond_1
    return v0
.end method

.method public static getStillmoreBrIntensity()F
    .locals 2

    .line 184
    sget-object v0, Lcom/android/camera/util/PersistUtil;->PERSIST_CAMERA_STILLMORE_BRINTENSITY:Ljava/lang/String;

    invoke-static {v0}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v0

    const/4 v1, 0x0

    cmpg-float v1, v0, v1

    if-ltz v1, :cond_0

    const/high16 v1, 0x3f800000    # 1.0f

    cmpl-float v1, v0, v1

    if-lez v1, :cond_1

    :cond_0
    const v0, 0x3f19999a    # 0.6f

    :cond_1
    return v0
.end method

.method public static getStillmoreNumRequiredImages()I
    .locals 3

    .line 195
    sget v0, Lcom/android/camera/util/PersistUtil;->PERSIST_CAMERA_STILLMORE_NUM_REQUIRED_IMAGE:I

    const/4 v1, 0x3

    const/4 v2, 0x5

    if-lt v0, v1, :cond_0

    if-le v0, v2, :cond_1

    :cond_0
    move v0, v2

    :cond_1
    return v0
.end method

.method public static getStillmoreSmoothingIntensity()F
    .locals 3

    .line 189
    sget-object v0, Lcom/android/camera/util/PersistUtil;->PERSIST_CAMERA_STILLMORE_SMOOTHINGINTENSITY:Ljava/lang/String;

    invoke-static {v0}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v0

    const/4 v1, 0x0

    cmpg-float v2, v0, v1

    if-ltz v2, :cond_0

    const/high16 v2, 0x3f800000    # 1.0f

    cmpl-float v2, v0, v2

    if-lez v2, :cond_1

    :cond_0
    move v0, v1

    :cond_1
    return v0
.end method

.method public static getTimestampLimit()J
    .locals 2

    .line 263
    sget-wide v0, Lcom/android/camera/util/PersistUtil;->PERSIST_TIMESTAMP_LIMIT:J

    return-wide v0
.end method

.method public static getVideoFlip()I
    .locals 1

    .line 295
    sget v0, Lcom/android/camera/util/PersistUtil;->PERSIST_VIDEO_FLIP_VALUE:I

    return v0
.end method

.method public static isAutoTestEnabled()Z
    .locals 1

    .line 225
    sget-boolean v0, Lcom/android/camera/util/PersistUtil;->PERSIST_CAMERA_UI_AUTO_TEST_ENABLED:Z

    return v0
.end method

.method public static isCaptureAnimationEnabled()Z
    .locals 1

    .line 241
    sget-boolean v0, Lcom/android/camera/util/PersistUtil;->PERSIST_CAPTURE_ANIMATION_ENABLED:Z

    return v0
.end method

.method public static isDisableQcomMiscSetting()Z
    .locals 1

    .line 287
    sget-boolean v0, Lcom/android/camera/util/PersistUtil;->PERSIST_DISABLE_QCOM_MISC_SETTING:Z

    return v0
.end method

.method public static isDumpDepthEnabled()Z
    .locals 1

    .line 283
    sget-boolean v0, Lcom/android/camera/util/PersistUtil;->PERSIST_DUMP_DEPTH_ENABLED:Z

    return v0
.end method

.method public static isDumpFramesEnabled()Z
    .locals 1

    .line 271
    sget-boolean v0, Lcom/android/camera/util/PersistUtil;->PERSIST_DUMP_FRAMES_ENABLED:Z

    return v0
.end method

.method public static isDumpYUVEnabled()Z
    .locals 1

    .line 275
    sget-boolean v0, Lcom/android/camera/util/PersistUtil;->PERSIST_DUMP_YUV_ENABLED:Z

    return v0
.end method

.method public static isLongSaveEnabled()Z
    .locals 1

    .line 233
    sget-boolean v0, Lcom/android/camera/util/PersistUtil;->PERSIST_LONG_SAVE_ENABLED:Z

    return v0
.end method

.method public static isPreviewRestartEnabled()Z
    .locals 1

    .line 237
    sget-boolean v0, Lcom/android/camera/util/PersistUtil;->PERSIST_CAMERA_PREVIEW_RESTART_ENABLED:Z

    return v0
.end method

.method public static isSaveInSdEnabled()Z
    .locals 1

    .line 229
    sget-boolean v0, Lcom/android/camera/util/PersistUtil;->PERSIST_CAMERA_SAVE_IN_SD_ENABLED:Z

    return v0
.end method

.method public static isSkipMemoryCheckEnabled()Z
    .locals 1

    .line 245
    sget-boolean v0, Lcom/android/camera/util/PersistUtil;->PERSIST_SKIP_MEM_CHECK_ENABLED:Z

    return v0
.end method

.method public static isYv12FormatEnable()Z
    .locals 1

    .line 303
    sget-boolean v0, Lcom/android/camera/util/PersistUtil;->PERSIST_YV_12_FORMAT_ENABLED:Z

    return v0
.end method

.method public static isZzhdrEnabled()Z
    .locals 1

    .line 249
    sget-boolean v0, Lcom/android/camera/util/PersistUtil;->PERSIST_ZZHDR_ENABLED:Z

    return v0
.end method
