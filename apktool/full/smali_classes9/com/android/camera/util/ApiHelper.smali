.class public Lcom/android/camera/util/ApiHelper;
.super Ljava/lang/Object;
.source "ApiHelper.java"


# static fields
.field public static final AT_LEAST_16:Z

.field public static final HAS_ANNOUNCE_FOR_ACCESSIBILITY:Z

.field public static final HAS_APP_GALLERY:Z

.field public static final HAS_AUTO_FOCUS_MOVE_CALLBACK:Z

.field public static final HAS_CAMERA_HDR:Z

.field public static final HAS_CAMERA_HDR_PLUS:Z

.field public static final HAS_DISPLAY_LISTENER:Z

.field public static final HAS_FINE_RESOLUTION_QUALITY_LEVELS:Z

.field public static final HAS_HIDEYBARS:Z

.field public static final HAS_MEDIA_ACTION_SOUND:Z

.field public static final HAS_MEDIA_COLUMNS_WIDTH_AND_HEIGHT:Z

.field public static final HAS_ORIENTATION_LOCK:Z

.field public static final HAS_RESUME_SUPPORTED:Z

.field public static final HAS_ROTATION_ANIMATION:Z

.field public static final HAS_SET_BEAM_PUSH_URIS:Z

.field public static final HAS_SURFACE_TEXTURE_RECORDING:Z


# direct methods
.method static constructor <clinit>()V
    .locals 2

    const/4 v0, 0x1

    .line 24
    sput-boolean v0, Lcom/android/camera/util/ApiHelper;->AT_LEAST_16:Z

    .line 26
    sput-boolean v0, Lcom/android/camera/util/ApiHelper;->HAS_APP_GALLERY:Z

    .line 29
    sput-boolean v0, Lcom/android/camera/util/ApiHelper;->HAS_ANNOUNCE_FOR_ACCESSIBILITY:Z

    .line 31
    sput-boolean v0, Lcom/android/camera/util/ApiHelper;->HAS_AUTO_FOCUS_MOVE_CALLBACK:Z

    .line 33
    sput-boolean v0, Lcom/android/camera/util/ApiHelper;->HAS_MEDIA_ACTION_SOUND:Z

    .line 35
    sput-boolean v0, Lcom/android/camera/util/ApiHelper;->HAS_MEDIA_COLUMNS_WIDTH_AND_HEIGHT:Z

    .line 37
    sput-boolean v0, Lcom/android/camera/util/ApiHelper;->HAS_SET_BEAM_PUSH_URIS:Z

    .line 39
    sput-boolean v0, Lcom/android/camera/util/ApiHelper;->HAS_SURFACE_TEXTURE_RECORDING:Z

    .line 42
    invoke-static {}, Lcom/android/camera/util/ApiHelper;->isKitKatOrHigher()Z

    move-result v1

    sput-boolean v1, Lcom/android/camera/util/ApiHelper;->HAS_CAMERA_HDR_PLUS:Z

    .line 43
    sput-boolean v0, Lcom/android/camera/util/ApiHelper;->HAS_CAMERA_HDR:Z

    .line 45
    sput-boolean v0, Lcom/android/camera/util/ApiHelper;->HAS_DISPLAY_LISTENER:Z

    .line 48
    sput-boolean v0, Lcom/android/camera/util/ApiHelper;->HAS_ORIENTATION_LOCK:Z

    .line 50
    sput-boolean v0, Lcom/android/camera/util/ApiHelper;->HAS_ROTATION_ANIMATION:Z

    .line 52
    sput-boolean v0, Lcom/android/camera/util/ApiHelper;->HAS_FINE_RESOLUTION_QUALITY_LEVELS:Z

    .line 54
    invoke-static {}, Lcom/android/camera/util/ApiHelper;->isKitKatOrHigher()Z

    move-result v1

    sput-boolean v1, Lcom/android/camera/util/ApiHelper;->HAS_HIDEYBARS:Z

    .line 56
    sput-boolean v0, Lcom/android/camera/util/ApiHelper;->HAS_RESUME_SUPPORTED:Z

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 23
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getIntFieldIfExists(Ljava/lang/Class;Ljava/lang/String;Ljava/lang/Class;I)I
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;",
            "Ljava/lang/String;",
            "Ljava/lang/Class<",
            "*>;I)I"
        }
    .end annotation

    .line 62
    :try_start_0
    invoke-virtual {p0, p1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object p0

    .line 63
    invoke-virtual {p0, p2}, Ljava/lang/reflect/Field;->getInt(Ljava/lang/Object;)I

    move-result p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return p0

    :catch_0
    return p3
.end method

.method public static isAndroidPOrHigher()Z
    .locals 1

    .line 0
    const/4 v0, 0x1

    return v0
.end method

.method public static isAndroidQOrHigher()Z
    .locals 1

    .line 0
    const/4 v0, 0x1

    return v0
.end method

.method public static isAndroidROrHigher()Z
    .locals 1

    .line 0
    const/4 v0, 0x1

    return v0
.end method

.method public static isKitKatOrHigher()Z
    .locals 1

    .line 0
    const/4 v0, 0x1

    return v0
.end method
