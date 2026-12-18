.class public Lcom/android/camera/aps/SingleFrameUtil;
.super Ljava/lang/Object;
.source "SingleFrameUtil.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "SingleFrameUtil"

.field private static mIsSupported:Z = false


# instance fields
.field private mActivity:Lcom/android/camera/CameraActivity;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    :try_start_0
    const-string v0, "jni_singleframe"

    .line 59
    invoke-static {v0}, Ljava/lang/System;->loadLibrary(Ljava/lang/String;)V

    const/4 v0, 0x1

    .line 60
    sput-boolean v0, Lcom/android/camera/aps/SingleFrameUtil;->mIsSupported:Z
    :try_end_0
    .catch Ljava/lang/UnsatisfiedLinkError; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    const/4 v1, 0x0

    .line 62
    sput-boolean v1, Lcom/android/camera/aps/SingleFrameUtil;->mIsSupported:Z

    const-string v1, "SingleFrameUtil"

    .line 63
    invoke-virtual {v0}, Ljava/lang/UnsatisfiedLinkError;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :goto_0
    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 46
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static isSingleFrameSupported()Z
    .locals 1

    .line 68
    sget-boolean v0, Lcom/android/camera/aps/SingleFrameUtil;->mIsSupported:Z

    return v0
.end method


# virtual methods
.method public native nativeSingleFrameAddBeautyParams(III)I
.end method

.method public native nativeSingleFrameAddImage([B[BIII)I
.end method

.method public native nativeSingleFrameAddMetaData(I)I
.end method

.method public native nativeSingleFrameAddSingleBlurParams(I)I
.end method

.method public native nativeSingleFrameInit(IIIII)I
.end method

.method public native nativeSingleFrameProcess([B[BIII[II)I
.end method
