.class public Lcom/android/camera/singleblur/SingleBlurUtils;
.super Ljava/lang/Object;
.source "SingleBlurUtils.java"


# static fields
.field public static final BLUR_DEBUG:Z = false

.field public static final BLUR_DEBUG_MASK:Z = false

.field public static final BLUR_ENABLE:Z = true

.field public static final BLUR_GRADUAL:Z = false

.field public static final BLUR_PREVIEW_SEGMENT_MODEL:Ljava/lang/String;

.field public static final BLUR_PROCESS_INTERVAL:I = 0x0

.field public static final BLUR_USE_FACE:Z = false


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 20
    sget-object v0, Lcom/android/camera/singleblur/Share;->SPINNER_PREVIEW_SEGMENT_MODEL_LISTS:[Ljava/lang/String;

    const/4 v1, 0x0

    aget-object v0, v0, v1

    sput-object v0, Lcom/android/camera/singleblur/SingleBlurUtils;->BLUR_PREVIEW_SEGMENT_MODEL:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static checkLicense(Landroid/content/Context;)V
    .locals 5

    const-string v0, "license_debug.lic"

    .line 47
    invoke-static {p0, v0}, Lcom/android/camera/singleblur/SingleBlurUtils;->getAssertData(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    const-string v2, "no license file !!!"

    .line 49
    invoke-static {p0, v2, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v2

    invoke-virtual {v2}, Landroid/widget/Toast;->show()V

    .line 51
    :cond_0
    invoke-static {v0}, Lcom/sensetime/faceapi/LicenseHelper;->initLicense(Ljava/lang/String;)I

    move-result v0

    if-eqz v0, :cond_3

    const/16 v2, -0xf

    if-ne v0, v2, :cond_1

    const-string v2, "errorMsg=auth_expire,"

    goto :goto_0

    :cond_1
    const/16 v2, -0xd

    if-ne v0, v2, :cond_2

    const-string v2, "errorMsg=invalid_auth,"

    goto :goto_0

    :cond_2
    const-string v2, ""

    .line 59
    :goto_0
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "license check failed, "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " errorCode="

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    .line 60
    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    .line 64
    :cond_3
    invoke-static {}, Lcom/sensetime/faceapi/FaceLibrary;->cvFaceShowInsideModel()V

    return-void
.end method

.method private static copyModelIfNeed(Landroid/content/Context;)V
    .locals 6

    const/4 v0, 0x0

    move v1, v0

    .line 30
    :goto_0
    :try_start_0
    sget-object v2, Lcom/android/camera/singleblur/Share;->PREVIEW_SEGMENT_MODEL_LISTS:[Ljava/lang/String;

    array-length v3, v2

    if-ge v1, v3, :cond_0

    .line 31
    aget-object v3, v2, v1

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    .line 32
    invoke-virtual {p0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v5

    invoke-virtual {v5}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v5, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-object v2, v2, v1

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 31
    invoke-static {p0, v3, v2, v0}, Lcom/android/camera/singleblur/FileUtil;->copyAssetsFileToLocalIfNeed(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Z)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :catch_0
    move-exception p0

    .line 39
    invoke-virtual {p0}, Ljava/io/IOException;->printStackTrace()V

    :cond_0
    return-void
.end method

.method private static getAssertData(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 70
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object p0

    invoke-virtual {p0, p1}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p0

    .line 71
    invoke-virtual {p0}, Ljava/io/InputStream;->available()I

    move-result p1

    .line 72
    new-array p1, p1, [B

    .line 73
    invoke-virtual {p0, p1}, Ljava/io/InputStream;->read([B)I

    .line 74
    new-instance p0, Ljava/lang/String;

    invoke-direct {p0, p1}, Ljava/lang/String;-><init>([B)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    move-exception p0

    .line 76
    invoke-virtual {p0}, Ljava/io/IOException;->printStackTrace()V

    const/4 p0, 0x0

    return-object p0
.end method

.method public static initLisence(Landroid/content/Context;)V
    .locals 0

    .line 23
    invoke-static {p0}, Lcom/android/camera/singleblur/SingleBlurUtils;->checkLicense(Landroid/content/Context;)V

    .line 24
    invoke-static {p0}, Lcom/android/camera/singleblur/SingleBlurUtils;->copyModelIfNeed(Landroid/content/Context;)V

    .line 25
    invoke-static {}, Lcom/android/camera/singleblur/SingleBlurUtils;->showInsideModelInfo()V

    return-void
.end method

.method private static showInsideModelInfo()V
    .locals 0

    .line 82
    invoke-static {}, Lcom/sensetime/faceapi/FaceLibrary;->cvFaceShowInsideModel()V

    return-void
.end method
