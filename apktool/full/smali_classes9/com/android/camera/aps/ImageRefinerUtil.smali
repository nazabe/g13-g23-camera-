.class public Lcom/android/camera/aps/ImageRefinerUtil;
.super Ljava/lang/Object;
.source "ImageRefinerUtil.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "ImageRefinerUtil"

.field private static mIsSupported:Z = false


# instance fields
.field private mActivity:Lcom/android/camera/CameraActivity;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    :try_start_0
    const-string v0, "jni_ImageRefiner"

    .line 58
    invoke-static {v0}, Ljava/lang/System;->loadLibrary(Ljava/lang/String;)V

    const/4 v0, 0x1

    .line 59
    sput-boolean v0, Lcom/android/camera/aps/ImageRefinerUtil;->mIsSupported:Z
    :try_end_0
    .catch Ljava/lang/UnsatisfiedLinkError; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    const/4 v1, 0x0

    .line 61
    sput-boolean v1, Lcom/android/camera/aps/ImageRefinerUtil;->mIsSupported:Z

    const-string v1, "ImageRefinerUtil"

    .line 62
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

.method public static isImageRefinerSupported()Z
    .locals 1

    .line 67
    sget-boolean v0, Lcom/android/camera/aps/ImageRefinerUtil;->mIsSupported:Z

    return v0
.end method


# virtual methods
.method public native nativeImageRefinerAddImage([B[BIII)I
.end method

.method public native nativeImageRefinerAddMetaData(IIJ)I
.end method

.method public native nativeImageRefinerInit()I
.end method

.method public native nativeImageRefinerProcess([B[BIIIII[IIIII)I
.end method

.method public native nativeImageRefinerUninit()I
.end method
