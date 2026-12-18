.class public Lcom/android/camera/util/SettingTranslation;
.super Ljava/lang/Object;
.source "SettingTranslation.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/camera/util/SettingTranslation$TwoWayMap;
    }
.end annotation


# static fields
.field private static final AUDIO_ENCODER_TABLE:Lcom/android/camera/util/SettingTranslation$TwoWayMap;

.field private static final NOISE_REDUCTION_TABLE:Lcom/android/camera/util/SettingTranslation$TwoWayMap;

.field public static final NOT_FOUND:I = -0x1

.field private static final VIDEO_ENCODER_PROFILE_TABLE:Lcom/android/camera/util/SettingTranslation$TwoWayMap;

.field private static final VIDEO_ENCODER_TABLE:Lcom/android/camera/util/SettingTranslation$TwoWayMap;


# direct methods
.method static constructor <clinit>()V
    .locals 11

    .line 40
    new-instance v0, Lcom/android/camera/util/SettingTranslation$TwoWayMap;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/android/camera/util/SettingTranslation$TwoWayMap;-><init>(Lcom/android/camera/util/SettingTranslation$1;)V

    sput-object v0, Lcom/android/camera/util/SettingTranslation;->VIDEO_ENCODER_TABLE:Lcom/android/camera/util/SettingTranslation$TwoWayMap;

    .line 41
    new-instance v2, Lcom/android/camera/util/SettingTranslation$TwoWayMap;

    invoke-direct {v2, v1}, Lcom/android/camera/util/SettingTranslation$TwoWayMap;-><init>(Lcom/android/camera/util/SettingTranslation$1;)V

    sput-object v2, Lcom/android/camera/util/SettingTranslation;->AUDIO_ENCODER_TABLE:Lcom/android/camera/util/SettingTranslation$TwoWayMap;

    .line 42
    new-instance v3, Lcom/android/camera/util/SettingTranslation$TwoWayMap;

    invoke-direct {v3, v1}, Lcom/android/camera/util/SettingTranslation$TwoWayMap;-><init>(Lcom/android/camera/util/SettingTranslation$1;)V

    sput-object v3, Lcom/android/camera/util/SettingTranslation;->NOISE_REDUCTION_TABLE:Lcom/android/camera/util/SettingTranslation$TwoWayMap;

    .line 43
    new-instance v4, Lcom/android/camera/util/SettingTranslation$TwoWayMap;

    invoke-direct {v4, v1}, Lcom/android/camera/util/SettingTranslation$TwoWayMap;-><init>(Lcom/android/camera/util/SettingTranslation$1;)V

    sput-object v4, Lcom/android/camera/util/SettingTranslation;->VIDEO_ENCODER_PROFILE_TABLE:Lcom/android/camera/util/SettingTranslation$TwoWayMap;

    const-string v5, "default"

    const/4 v6, 0x0

    .line 46
    invoke-virtual {v0, v5, v6}, Lcom/android/camera/util/SettingTranslation$TwoWayMap;->put(Ljava/lang/String;I)V

    const-string v7, "h263"

    const/4 v8, 0x1

    .line 47
    invoke-virtual {v0, v7, v8}, Lcom/android/camera/util/SettingTranslation$TwoWayMap;->put(Ljava/lang/String;I)V

    const-string v7, "h264"

    const/4 v9, 0x2

    .line 48
    invoke-virtual {v0, v7, v9}, Lcom/android/camera/util/SettingTranslation$TwoWayMap;->put(Ljava/lang/String;I)V

    .line 49
    const-class v7, Landroid/media/MediaRecorder$VideoEncoder;

    const-string v10, "HEVC"

    invoke-static {v7, v10, v1, v6}, Lcom/android/camera/util/ApiHelper;->getIntFieldIfExists(Ljava/lang/Class;Ljava/lang/String;Ljava/lang/Class;I)I

    move-result v7

    if-nez v7, :cond_0

    .line 52
    const-class v7, Landroid/media/MediaRecorder$VideoEncoder;

    const-string v10, "H265"

    invoke-static {v7, v10, v1, v6}, Lcom/android/camera/util/ApiHelper;->getIntFieldIfExists(Ljava/lang/Class;Ljava/lang/String;Ljava/lang/Class;I)I

    move-result v7

    :cond_0
    const-string v1, "h265"

    .line 55
    invoke-virtual {v0, v1, v7}, Lcom/android/camera/util/SettingTranslation$TwoWayMap;->put(Ljava/lang/String;I)V

    const-string v1, "mpeg-4-sp"

    const/4 v7, 0x3

    .line 56
    invoke-virtual {v0, v1, v7}, Lcom/android/camera/util/SettingTranslation$TwoWayMap;->put(Ljava/lang/String;I)V

    const-string v1, "vp8"

    const/4 v10, 0x4

    .line 57
    invoke-virtual {v0, v1, v10}, Lcom/android/camera/util/SettingTranslation$TwoWayMap;->put(Ljava/lang/String;I)V

    const-string v0, "aac"

    .line 59
    invoke-virtual {v2, v0, v7}, Lcom/android/camera/util/SettingTranslation$TwoWayMap;->put(Ljava/lang/String;I)V

    const-string v0, "aac-eld"

    const/4 v1, 0x5

    .line 60
    invoke-virtual {v2, v0, v1}, Lcom/android/camera/util/SettingTranslation$TwoWayMap;->put(Ljava/lang/String;I)V

    const-string v0, "amr-nb"

    .line 61
    invoke-virtual {v2, v0, v8}, Lcom/android/camera/util/SettingTranslation$TwoWayMap;->put(Ljava/lang/String;I)V

    const-string v0, "amr-wb"

    .line 62
    invoke-virtual {v2, v0, v9}, Lcom/android/camera/util/SettingTranslation$TwoWayMap;->put(Ljava/lang/String;I)V

    .line 63
    invoke-virtual {v2, v5, v6}, Lcom/android/camera/util/SettingTranslation$TwoWayMap;->put(Ljava/lang/String;I)V

    const-string v0, "he-aac"

    .line 64
    invoke-virtual {v2, v0, v10}, Lcom/android/camera/util/SettingTranslation$TwoWayMap;->put(Ljava/lang/String;I)V

    const-string v0, "vorbis"

    const/4 v1, 0x6

    .line 65
    invoke-virtual {v2, v0, v1}, Lcom/android/camera/util/SettingTranslation$TwoWayMap;->put(Ljava/lang/String;I)V

    const-string v0, "off"

    .line 67
    invoke-virtual {v3, v0, v6}, Lcom/android/camera/util/SettingTranslation$TwoWayMap;->put(Ljava/lang/String;I)V

    const-string v0, "fast"

    .line 68
    invoke-virtual {v3, v0, v8}, Lcom/android/camera/util/SettingTranslation$TwoWayMap;->put(Ljava/lang/String;I)V

    const-string v0, "high-quality"

    .line 69
    invoke-virtual {v3, v0, v9}, Lcom/android/camera/util/SettingTranslation$TwoWayMap;->put(Ljava/lang/String;I)V

    const-string v0, "minimal"

    .line 71
    invoke-virtual {v3, v0, v7}, Lcom/android/camera/util/SettingTranslation$TwoWayMap;->put(Ljava/lang/String;I)V

    const-string v0, "zero-shutter-lag"

    .line 72
    invoke-virtual {v3, v0, v10}, Lcom/android/camera/util/SettingTranslation$TwoWayMap;->put(Ljava/lang/String;I)V

    const-string v0, "HEVCProfileMain10"

    const/16 v1, 0x1000

    .line 75
    invoke-virtual {v4, v0, v1}, Lcom/android/camera/util/SettingTranslation$TwoWayMap;->put(Ljava/lang/String;I)V

    const-string v0, "HEVCProfileMain10HDR10"

    .line 77
    invoke-virtual {v4, v0, v1}, Lcom/android/camera/util/SettingTranslation$TwoWayMap;->put(Ljava/lang/String;I)V

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 38
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getAudioEncoder(Ljava/lang/String;)I
    .locals 1

    .line 90
    sget-object v0, Lcom/android/camera/util/SettingTranslation;->AUDIO_ENCODER_TABLE:Lcom/android/camera/util/SettingTranslation$TwoWayMap;

    invoke-virtual {v0, p0}, Lcom/android/camera/util/SettingTranslation$TwoWayMap;->get(Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method public static getAudioEncoder(I)Ljava/lang/String;
    .locals 1

    .line 94
    sget-object v0, Lcom/android/camera/util/SettingTranslation;->AUDIO_ENCODER_TABLE:Lcom/android/camera/util/SettingTranslation$TwoWayMap;

    invoke-virtual {v0, p0}, Lcom/android/camera/util/SettingTranslation$TwoWayMap;->get(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static getNoiseReduction(Ljava/lang/String;)I
    .locals 1

    .line 98
    sget-object v0, Lcom/android/camera/util/SettingTranslation;->NOISE_REDUCTION_TABLE:Lcom/android/camera/util/SettingTranslation$TwoWayMap;

    invoke-virtual {v0, p0}, Lcom/android/camera/util/SettingTranslation$TwoWayMap;->get(Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method public static getNoiseReduction(I)Ljava/lang/String;
    .locals 1

    .line 102
    sget-object v0, Lcom/android/camera/util/SettingTranslation;->NOISE_REDUCTION_TABLE:Lcom/android/camera/util/SettingTranslation$TwoWayMap;

    invoke-virtual {v0, p0}, Lcom/android/camera/util/SettingTranslation$TwoWayMap;->get(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static getVideoEncoder(Ljava/lang/String;)I
    .locals 1

    .line 82
    sget-object v0, Lcom/android/camera/util/SettingTranslation;->VIDEO_ENCODER_TABLE:Lcom/android/camera/util/SettingTranslation$TwoWayMap;

    invoke-virtual {v0, p0}, Lcom/android/camera/util/SettingTranslation$TwoWayMap;->get(Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method public static getVideoEncoder(I)Ljava/lang/String;
    .locals 1

    .line 86
    sget-object v0, Lcom/android/camera/util/SettingTranslation;->VIDEO_ENCODER_TABLE:Lcom/android/camera/util/SettingTranslation$TwoWayMap;

    invoke-virtual {v0, p0}, Lcom/android/camera/util/SettingTranslation$TwoWayMap;->get(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static getVideoEncoderProfile(Ljava/lang/String;)I
    .locals 1

    .line 106
    sget-object v0, Lcom/android/camera/util/SettingTranslation;->VIDEO_ENCODER_PROFILE_TABLE:Lcom/android/camera/util/SettingTranslation$TwoWayMap;

    invoke-virtual {v0, p0}, Lcom/android/camera/util/SettingTranslation$TwoWayMap;->get(Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method public static getVideoEncoderProfile(I)Ljava/lang/String;
    .locals 1

    .line 110
    sget-object v0, Lcom/android/camera/util/SettingTranslation;->VIDEO_ENCODER_PROFILE_TABLE:Lcom/android/camera/util/SettingTranslation$TwoWayMap;

    invoke-virtual {v0, p0}, Lcom/android/camera/util/SettingTranslation$TwoWayMap;->get(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
