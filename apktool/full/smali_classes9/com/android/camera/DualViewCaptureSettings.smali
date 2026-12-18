.class public Lcom/android/camera/DualViewCaptureSettings;
.super Ljava/lang/Object;
.source "DualViewCaptureSettings.java"


# static fields
.field public static DUAL_VIEW_CAMERA_BACK:I = 0x1

.field public static DUAL_VIEW_CAMERA_FRONT:I = 0x2

.field public static DUAL_VIEW_LAYOUT_PIP:I = 0x1

.field public static DUAL_VIEW_LAYOUT_SS:I = 0x2

.field public static final DUAL_VIEW_LAYOYT_PIP_HEIGHT:I = 0x2d0

.field public static final DUAL_VIEW_LAYOYT_PIP_WIDTH:I = 0x500

.field public static final DUAL_VIEW_LAYOYT_SS_HEIGHT:I = 0x438

.field public static final DUAL_VIEW_LAYOYT_SS_WIDTH:I = 0x5a0

.field public static final DUAL_VIEW_TextureView_HEIGHT:I = 0x2d0

.field public static final DUAL_VIEW_TextureView_WIDTH:I = 0x500

.field public static SMALL_VIEW_HEIGHT:I = 0x1aa

.field public static SMALL_VIEW_MARGIN_BOTTOM:I = 0x14

.field public static SMALL_VIEW_MARGIN_Left:I = 0x14

.field public static SMALL_VIEW_MARGIN_RIGHT:I = 0x14

.field public static SMALL_VIEW_MARGIN_TOP:I = 0x14

.field public static SMALL_VIEW_START_BOTTOM:I = 0x0

.field public static SMALL_VIEW_START_LEFT:I = 0x0

.field public static SMALL_VIEW_START_RIGHT:I = 0x0

.field public static SMALL_VIEW_START_TOP:I = 0x14

.field public static SMALL_VIEW_WIDTH:I = 0xf0


# direct methods
.method static constructor <clinit>()V
    .locals 2

    const/16 v0, 0x14

    rsub-int v1, v0, 0x2d0

    add-int/lit16 v1, v1, -0xf0

    .line 21
    sput v1, Lcom/android/camera/DualViewCaptureSettings;->SMALL_VIEW_START_LEFT:I

    add-int/lit16 v1, v1, 0xf0

    .line 23
    sput v1, Lcom/android/camera/DualViewCaptureSettings;->SMALL_VIEW_START_RIGHT:I

    add-int/lit16 v0, v0, 0x1aa

    .line 24
    sput v0, Lcom/android/camera/DualViewCaptureSettings;->SMALL_VIEW_START_BOTTOM:I

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
