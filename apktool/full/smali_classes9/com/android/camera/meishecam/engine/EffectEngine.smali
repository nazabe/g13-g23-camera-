.class public Lcom/android/camera/meishecam/engine/EffectEngine;
.super Ljava/lang/Object;
.source "EffectEngine.java"


# static fields
.field private static final INSTANCE:Lcom/android/camera/meishecam/engine/EffectEngine;

.field private static final TAG:Ljava/lang/String; = "EffectEngine"

.field public static final TYPE_VIDEOFX:I


# instance fields
.field private mCaptureNvsEffectRenderCore:Lcom/meicam/effect/sdk/NvsEffectRenderCore;

.field private mCaptureRendorCoreInited:Z

.field private mContext:Landroidx/appcompat/app/AppCompatActivity;

.field private mCurrentPreviewEffectIndex:I

.field mDen:I

.field mNum:I

.field private mNvsEffectRenderCore:Lcom/meicam/effect/sdk/NvsEffectRenderCore;

.field private mNvsEffectSdkContext:Lcom/meicam/effect/sdk/NvsEffectSdkContext;

.field private mNvsList:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/meicam/effect/sdk/NvsEffect;",
            ">;"
        }
    .end annotation
.end field

.field private mPreviewRendorCoreInited:Z

.field private mSmallNvsEffectRenderCore:Lcom/meicam/effect/sdk/NvsEffectRenderCore;

.field private mThumbEffectBitmap:Landroid/graphics/Bitmap;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 47
    new-instance v0, Lcom/android/camera/meishecam/engine/EffectEngine;

    invoke-direct {v0}, Lcom/android/camera/meishecam/engine/EffectEngine;-><init>()V

    sput-object v0, Lcom/android/camera/meishecam/engine/EffectEngine;->INSTANCE:Lcom/android/camera/meishecam/engine/EffectEngine;

    return-void
.end method

.method private constructor <init>()V
    .locals 2

    .line 51
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 35
    iput-object v0, p0, Lcom/android/camera/meishecam/engine/EffectEngine;->mNvsEffectRenderCore:Lcom/meicam/effect/sdk/NvsEffectRenderCore;

    .line 36
    iput-object v0, p0, Lcom/android/camera/meishecam/engine/EffectEngine;->mSmallNvsEffectRenderCore:Lcom/meicam/effect/sdk/NvsEffectRenderCore;

    .line 37
    iput-object v0, p0, Lcom/android/camera/meishecam/engine/EffectEngine;->mCaptureNvsEffectRenderCore:Lcom/meicam/effect/sdk/NvsEffectRenderCore;

    .line 39
    iput-object v0, p0, Lcom/android/camera/meishecam/engine/EffectEngine;->mNvsEffectSdkContext:Lcom/meicam/effect/sdk/NvsEffectSdkContext;

    .line 40
    iput-object v0, p0, Lcom/android/camera/meishecam/engine/EffectEngine;->mNvsList:Ljava/util/ArrayList;

    const/4 v1, 0x0

    .line 41
    iput-boolean v1, p0, Lcom/android/camera/meishecam/engine/EffectEngine;->mPreviewRendorCoreInited:Z

    .line 42
    iput-boolean v1, p0, Lcom/android/camera/meishecam/engine/EffectEngine;->mCaptureRendorCoreInited:Z

    .line 43
    iput v1, p0, Lcom/android/camera/meishecam/engine/EffectEngine;->mCurrentPreviewEffectIndex:I

    .line 44
    iput-object v0, p0, Lcom/android/camera/meishecam/engine/EffectEngine;->mThumbEffectBitmap:Landroid/graphics/Bitmap;

    .line 48
    iput v1, p0, Lcom/android/camera/meishecam/engine/EffectEngine;->mNum:I

    .line 49
    iput v1, p0, Lcom/android/camera/meishecam/engine/EffectEngine;->mDen:I

    return-void
.end method

.method private fileIsExist(Ljava/lang/String;)Z
    .locals 0

    .line 262
    new-instance p0, Ljava/io/File;

    invoke-direct {p0, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 263
    invoke-virtual {p0}, Ljava/io/File;->exists()Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p0, 0x1

    return p0

    .line 267
    :cond_0
    invoke-virtual {p0}, Ljava/io/File;->mkdirs()Z

    move-result p0

    return p0
.end method

.method public static getInstance()Lcom/android/camera/meishecam/engine/EffectEngine;
    .locals 1

    .line 57
    sget-object v0, Lcom/android/camera/meishecam/engine/EffectEngine;->INSTANCE:Lcom/android/camera/meishecam/engine/EffectEngine;

    return-object v0
.end method

.method private saveBitmap(Ljava/lang/String;Landroid/graphics/Bitmap;Landroid/content/Context;)V
    .locals 3

    const-string v0, "[MEISHE_FILTER_COMMON]Ready to save picture"

    const-string v1, "EffectEngine"

    .line 236
    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 238
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p3}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object p3

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p3, "/images/"

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    .line 239
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "[MEISHE_FILTER_COMMON]_Save Path="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 241
    invoke-direct {p0, p3}, Lcom/android/camera/meishecam/engine/EffectEngine;->fileIsExist(Ljava/lang/String;)Z

    move-result p0

    if-nez p0, :cond_0

    const-string p0, "[MEISHE_FILTER_COMMON]_TargetPath isn\'t exist"

    .line 242
    invoke-static {v1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    .line 245
    :cond_0
    new-instance p0, Ljava/io/File;

    invoke-direct {p0, p3, p1}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 247
    :try_start_0
    new-instance p1, Ljava/io/FileOutputStream;

    invoke-direct {p1, p0}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    .line 249
    sget-object p0, Landroid/graphics/Bitmap$CompressFormat;->JPEG:Landroid/graphics/Bitmap$CompressFormat;

    const/16 p3, 0x50

    invoke-virtual {p2, p0, p3, p1}, Landroid/graphics/Bitmap;->compress(Landroid/graphics/Bitmap$CompressFormat;ILjava/io/OutputStream;)Z

    .line 251
    invoke-virtual {p1}, Ljava/io/FileOutputStream;->flush()V

    .line 252
    invoke-virtual {p1}, Ljava/io/FileOutputStream;->close()V

    const-string p0, "[MEISHE_FILTER_COMMON]_The picture is save to your phone!"

    .line 253
    invoke-static {v1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    .line 255
    invoke-virtual {p0}, Ljava/io/IOException;->printStackTrace()V

    :goto_0
    return-void
.end method


# virtual methods
.method public closeNvsEffectContext()V
    .locals 1

    .line 121
    iget-object v0, p0, Lcom/android/camera/meishecam/engine/EffectEngine;->mNvsEffectSdkContext:Lcom/meicam/effect/sdk/NvsEffectSdkContext;

    if-eqz v0, :cond_0

    .line 122
    invoke-static {}, Lcom/meicam/effect/sdk/NvsEffectSdkContext;->close()V

    const/4 v0, 0x0

    .line 123
    iput-object v0, p0, Lcom/android/camera/meishecam/engine/EffectEngine;->mNvsEffectSdkContext:Lcom/meicam/effect/sdk/NvsEffectSdkContext;

    const-string p0, "EffectEngine"

    const-string v0, "[MEISHE_FILTER_UNINIT]_EffectEngine: NvsEffectSdkContext close"

    .line 124
    invoke-static {p0, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    return-void
.end method

.method public createVideoEffect(Ljava/lang/String;Ljava/lang/String;II)Lcom/meicam/effect/sdk/NvsEffect;
    .locals 2

    .line 147
    iget-object p1, p0, Lcom/android/camera/meishecam/engine/EffectEngine;->mNvsEffectSdkContext:Lcom/meicam/effect/sdk/NvsEffectSdkContext;

    const-string v0, "EffectEngine"

    if-nez p1, :cond_0

    const-string p0, "[MEISHE_FILTER_COMMON]_createVideoEffect_NvsEffectSdkContext is null"

    .line 148
    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    return-object p0

    .line 151
    :cond_0
    iput p3, p0, Lcom/android/camera/meishecam/engine/EffectEngine;->mNum:I

    .line 152
    iput p4, p0, Lcom/android/camera/meishecam/engine/EffectEngine;->mDen:I

    .line 153
    new-instance v1, Lcom/meicam/effect/sdk/NvsRational;

    invoke-direct {v1, p3, p4}, Lcom/meicam/effect/sdk/NvsRational;-><init>(II)V

    invoke-virtual {p1, p2, v1}, Lcom/meicam/effect/sdk/NvsEffectSdkContext;->createVideoEffect(Ljava/lang/String;Lcom/meicam/effect/sdk/NvsRational;)Lcom/meicam/effect/sdk/NvsVideoEffect;

    move-result-object p1

    .line 154
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "[MEISHE_FILTER_COMMON]_createVideoEffect: ="

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p3, " mNum = "

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p3, p0, Lcom/android/camera/meishecam/engine/EffectEngine;->mNum:I

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p3, "   mDen = "

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p0, p0, Lcom/android/camera/meishecam/engine/EffectEngine;->mDen:I

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-object p1
.end method

.method public dumpBufferFromTexture(ILjava/lang/String;Lcom/meicam/effect/sdk/NvsVideoResolution;)V
    .locals 3

    .line 227
    iget-object v0, p0, Lcom/android/camera/meishecam/engine/EffectEngine;->mNvsEffectRenderCore:Lcom/meicam/effect/sdk/NvsEffectRenderCore;

    const/4 v1, 0x2

    const/4 v2, 0x0

    invoke-virtual {v0, p1, p3, v1, v2}, Lcom/meicam/effect/sdk/NvsEffectRenderCore;->downloadFromTexture(ILcom/meicam/effect/sdk/NvsVideoResolution;II)Ljava/nio/ByteBuffer;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 229
    iget v0, p3, Lcom/meicam/effect/sdk/NvsVideoResolution;->imageWidth:I

    iget p3, p3, Lcom/meicam/effect/sdk/NvsVideoResolution;->imageHeight:I

    sget-object v1, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v0, p3, v1}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object p3

    .line 230
    invoke-virtual {p3, p1}, Landroid/graphics/Bitmap;->copyPixelsFromBuffer(Ljava/nio/Buffer;)V

    .line 231
    iget-object p1, p0, Lcom/android/camera/meishecam/engine/EffectEngine;->mContext:Landroidx/appcompat/app/AppCompatActivity;

    invoke-direct {p0, p2, p3, p1}, Lcom/android/camera/meishecam/engine/EffectEngine;->saveBitmap(Ljava/lang/String;Landroid/graphics/Bitmap;Landroid/content/Context;)V

    :cond_0
    return-void
.end method

.method public getCaptureEffectRenderCore()Lcom/meicam/effect/sdk/NvsEffectRenderCore;
    .locals 2

    .line 223
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "[MEISHE_FILTER_CAPTURE_getCaptureEffectRenderCore() = ]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/camera/meishecam/engine/EffectEngine;->mCaptureNvsEffectRenderCore:Lcom/meicam/effect/sdk/NvsEffectRenderCore;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "EffectEngine"

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 224
    iget-object p0, p0, Lcom/android/camera/meishecam/engine/EffectEngine;->mCaptureNvsEffectRenderCore:Lcom/meicam/effect/sdk/NvsEffectRenderCore;

    return-object p0
.end method

.method public getEffectRenderCore()Lcom/meicam/effect/sdk/NvsEffectRenderCore;
    .locals 0

    .line 215
    iget-object p0, p0, Lcom/android/camera/meishecam/engine/EffectEngine;->mSmallNvsEffectRenderCore:Lcom/meicam/effect/sdk/NvsEffectRenderCore;

    return-object p0
.end method

.method public getThumbImage()Landroid/graphics/Bitmap;
    .locals 0

    .line 219
    iget-object p0, p0, Lcom/android/camera/meishecam/engine/EffectEngine;->mThumbEffectBitmap:Landroid/graphics/Bitmap;

    return-object p0
.end method

.method public init(Landroidx/appcompat/app/AppCompatActivity;)V
    .locals 4

    .line 61
    iput-object p1, p0, Lcom/android/camera/meishecam/engine/EffectEngine;->mContext:Landroidx/appcompat/app/AppCompatActivity;

    .line 62
    invoke-virtual {p1}, Landroid/app/Activity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/content/Context;->getExternalFilesDir(Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v0

    .line 63
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "/filter/22276-803-286e7a0b-04e4-4f75-b538-0ea1bc23ee90.lic"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "22276-803-286e7a0b-04e4-4f75-b538-0ea1bc23ee90.lic"

    const-string v3, "filter"

    .line 64
    invoke-static {p1, v2, v3}, Lcom/android/camera/meishecam/utils/FileUtils;->copyFileIfNeed(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Z

    .line 66
    invoke-static {p1, v1}, Lcom/meicam/effect/sdk/NvsEffectSdkContext;->init(Landroid/app/Activity;Ljava/lang/String;)Lcom/meicam/effect/sdk/NvsEffectSdkContext;

    move-result-object p1

    iput-object p1, p0, Lcom/android/camera/meishecam/engine/EffectEngine;->mNvsEffectSdkContext:Lcom/meicam/effect/sdk/NvsEffectSdkContext;

    .line 67
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "[MEISHE_FILTER_COMMON]_onCreate: ===mNvsEffectSdkContext="

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/android/camera/meishecam/engine/EffectEngine;->mNvsEffectSdkContext:Lcom/meicam/effect/sdk/NvsEffectSdkContext;

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, "   path = "

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "     licpath = "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "EffectEngine"

    invoke-static {v0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 68
    iget-object p1, p0, Lcom/android/camera/meishecam/engine/EffectEngine;->mNvsEffectSdkContext:Lcom/meicam/effect/sdk/NvsEffectSdkContext;

    if-nez p1, :cond_0

    const-string p0, "[MEISHE_FILTER_COMMON]_EffectEngine: NvsEffectSdkContext is null"

    .line 69
    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 72
    :cond_0
    invoke-virtual {p1}, Lcom/meicam/effect/sdk/NvsEffectSdkContext;->createEffectRenderCore()Lcom/meicam/effect/sdk/NvsEffectRenderCore;

    move-result-object p1

    iput-object p1, p0, Lcom/android/camera/meishecam/engine/EffectEngine;->mNvsEffectRenderCore:Lcom/meicam/effect/sdk/NvsEffectRenderCore;

    .line 73
    iget-object p1, p0, Lcom/android/camera/meishecam/engine/EffectEngine;->mNvsEffectSdkContext:Lcom/meicam/effect/sdk/NvsEffectSdkContext;

    invoke-virtual {p1}, Lcom/meicam/effect/sdk/NvsEffectSdkContext;->createEffectRenderCore()Lcom/meicam/effect/sdk/NvsEffectRenderCore;

    move-result-object p1

    iput-object p1, p0, Lcom/android/camera/meishecam/engine/EffectEngine;->mSmallNvsEffectRenderCore:Lcom/meicam/effect/sdk/NvsEffectRenderCore;

    .line 74
    iget-object p1, p0, Lcom/android/camera/meishecam/engine/EffectEngine;->mNvsEffectSdkContext:Lcom/meicam/effect/sdk/NvsEffectSdkContext;

    invoke-virtual {p1}, Lcom/meicam/effect/sdk/NvsEffectSdkContext;->createEffectRenderCore()Lcom/meicam/effect/sdk/NvsEffectRenderCore;

    move-result-object p1

    iput-object p1, p0, Lcom/android/camera/meishecam/engine/EffectEngine;->mCaptureNvsEffectRenderCore:Lcom/meicam/effect/sdk/NvsEffectRenderCore;

    .line 76
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "[MEISHE_FILTER_COMMON]_onCreate: ====mNvsEffectRenderCore after="

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/camera/meishecam/engine/EffectEngine;->mNvsEffectRenderCore:Lcom/meicam/effect/sdk/NvsEffectRenderCore;

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, "   mSmallNvsEffectRenderCore = "

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/camera/meishecam/engine/EffectEngine;->mSmallNvsEffectRenderCore:Lcom/meicam/effect/sdk/NvsEffectRenderCore;

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, "    mCaptureNvsEffectRenderCore = "

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lcom/android/camera/meishecam/engine/EffectEngine;->mCaptureNvsEffectRenderCore:Lcom/meicam/effect/sdk/NvsEffectRenderCore;

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public initRenderCore()Z
    .locals 3

    .line 190
    iget-object v0, p0, Lcom/android/camera/meishecam/engine/EffectEngine;->mNvsEffectRenderCore:Lcom/meicam/effect/sdk/NvsEffectRenderCore;

    const-string v1, "EffectEngine"

    if-nez v0, :cond_0

    const-string p0, "[MEISHE_FILTER_PREVIEW]_nitRenderCore_mRenderCorePtr is null"

    .line 191
    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    return p0

    :cond_0
    const/4 v2, 0x2

    .line 194
    invoke-virtual {v0, v2}, Lcom/meicam/effect/sdk/NvsEffectRenderCore;->initialize(I)Z

    const/4 v0, 0x1

    .line 195
    iput-boolean v0, p0, Lcom/android/camera/meishecam/engine/EffectEngine;->mPreviewRendorCoreInited:Z

    const-string p0, "[MEISHE_FILTER_PREVIEW]_initRenderCore()"

    .line 196
    invoke-static {v1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return v0
.end method

.method public installAssetPackage(Ljava/lang/String;Ljava/lang/String;I)Ljava/lang/String;
    .locals 8

    .line 130
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    .line 131
    iget-object p0, p0, Lcom/android/camera/meishecam/engine/EffectEngine;->mNvsEffectSdkContext:Lcom/meicam/effect/sdk/NvsEffectSdkContext;

    const/4 v6, 0x0

    const-string v7, "EffectEngine"

    if-nez p0, :cond_0

    const-string p0, "[MEISHE_FILTER_COMMON]_installAssetPackage_NvsEffectSdkContext is null"

    .line 132
    invoke-static {v7, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-object v6

    .line 136
    :cond_0
    invoke-virtual {p0}, Lcom/meicam/effect/sdk/NvsEffectSdkContext;->getAssetPackageManager()Lcom/meicam/effect/sdk/NvsAssetPackageManager;

    move-result-object v0

    const/4 v3, 0x0

    const/4 v4, 0x1

    move-object v1, p1

    move-object v2, p2

    move-object v5, p3

    invoke-virtual/range {v0 .. v5}, Lcom/meicam/effect/sdk/NvsAssetPackageManager;->installAssetPackage(Ljava/lang/String;Ljava/lang/String;IZLjava/lang/StringBuilder;)I

    move-result p0

    .line 137
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "[MEISHE_FILTER_COMMON]_ installAssetPackage error  = "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v7, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    if-eqz p0, :cond_2

    const/4 p1, 0x2

    if-ne p0, p1, :cond_1

    goto :goto_0

    :cond_1
    return-object v6

    .line 141
    :cond_2
    :goto_0
    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public releaseTextureEffect(Lcom/meicam/effect/sdk/NvsEffect;)V
    .locals 2

    .line 272
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "[MEISHE_FILTER_UNINIT]_releaseTextureEffect = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "EffectEngine"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 273
    iget-object p0, p0, Lcom/android/camera/meishecam/engine/EffectEngine;->mNvsEffectRenderCore:Lcom/meicam/effect/sdk/NvsEffectRenderCore;

    invoke-virtual {p0, p1}, Lcom/meicam/effect/sdk/NvsEffectRenderCore;->clearEffectResources(Lcom/meicam/effect/sdk/NvsEffect;)V

    .line 274
    invoke-virtual {p1}, Lcom/meicam/effect/sdk/NvsEffect;->release()V

    const-string p0, "[MEISHE_FILTER_UNINIT]_releaseTextureEffect down"

    .line 275
    invoke-static {v1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public renderEffect(Lcom/meicam/effect/sdk/NvsEffect;IIIJI)Z
    .locals 10

    move-object v0, p0

    move-object v1, p1

    .line 160
    iget-object v2, v0, Lcom/android/camera/meishecam/engine/EffectEngine;->mNvsEffectRenderCore:Lcom/meicam/effect/sdk/NvsEffectRenderCore;

    const/4 v9, 0x0

    const-string v3, "EffectEngine"

    if-eqz v2, :cond_2

    if-nez v1, :cond_0

    goto :goto_0

    .line 164
    :cond_0
    new-instance v4, Lcom/meicam/effect/sdk/NvsVideoResolution;

    invoke-direct {v4}, Lcom/meicam/effect/sdk/NvsVideoResolution;-><init>()V

    move v2, p3

    .line 165
    iput v2, v4, Lcom/meicam/effect/sdk/NvsVideoResolution;->imageWidth:I

    move v2, p4

    .line 166
    iput v2, v4, Lcom/meicam/effect/sdk/NvsVideoResolution;->imageHeight:I

    .line 167
    new-instance v2, Lcom/meicam/effect/sdk/NvsRational;

    iget v5, v0, Lcom/android/camera/meishecam/engine/EffectEngine;->mNum:I

    iget v6, v0, Lcom/android/camera/meishecam/engine/EffectEngine;->mDen:I

    invoke-direct {v2, v5, v6}, Lcom/meicam/effect/sdk/NvsRational;-><init>(II)V

    iput-object v2, v4, Lcom/meicam/effect/sdk/NvsVideoResolution;->imagePAR:Lcom/meicam/effect/sdk/NvsRational;

    .line 168
    filled-new-array {p2}, [I

    move-result-object v2

    .line 169
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "[MEISHE_FILTER_PREVIEW]_renderEffect effectObject = "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v6, "   videoResolution = "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v6, v4, Lcom/meicam/effect/sdk/NvsVideoResolution;->imageWidth:I

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, " x "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v6, v4, Lcom/meicam/effect/sdk/NvsVideoResolution;->imageHeight:I

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, "  mNum = "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v6, v0, Lcom/android/camera/meishecam/engine/EffectEngine;->mNum:I

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, "   mDen = "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v6, v0, Lcom/android/camera/meishecam/engine/EffectEngine;->mDen:I

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, "   inputTexture = "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move v6, p2

    invoke-virtual {v5, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v3, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 172
    iget-object v0, v0, Lcom/android/camera/meishecam/engine/EffectEngine;->mNvsEffectRenderCore:Lcom/meicam/effect/sdk/NvsEffectRenderCore;

    const/4 v3, 0x1

    const/4 v8, 0x0

    move-object v1, p1

    move/from16 v5, p7

    move-wide v6, p5

    invoke-virtual/range {v0 .. v8}, Lcom/meicam/effect/sdk/NvsEffectRenderCore;->renderEffect(Lcom/meicam/effect/sdk/NvsEffect;[IILcom/meicam/effect/sdk/NvsVideoResolution;IJI)I

    move-result v0

    if-eqz v0, :cond_1

    return v9

    :cond_1
    const/4 v0, 0x1

    return v0

    :cond_2
    :goto_0
    const-string v0, "[MEISHE_FILTER_PREVIEW]_renderEffect_mRenderCorePtr or effectObject is null"

    .line 161
    invoke-static {v3, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v9
.end method

.method public setCaptureRenderCoreInit(Z)V
    .locals 0

    .line 211
    iput-boolean p1, p0, Lcom/android/camera/meishecam/engine/EffectEngine;->mCaptureRendorCoreInited:Z

    return-void
.end method

.method public setEffectIntensity(Lcom/meicam/effect/sdk/NvsEffect;F)V
    .locals 0

    if-eqz p1, :cond_0

    .line 202
    invoke-virtual {p1, p2}, Lcom/meicam/effect/sdk/NvsEffect;->setFilterIntensity(F)V

    :cond_0
    return-void
.end method

.method public setNvsEffectList(Ljava/util/ArrayList;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Lcom/meicam/effect/sdk/NvsEffect;",
            ">;)V"
        }
    .end annotation

    .line 207
    iput-object p1, p0, Lcom/android/camera/meishecam/engine/EffectEngine;->mNvsList:Ljava/util/ArrayList;

    return-void
.end method

.method public uninitPreview(I)V
    .locals 2

    .line 80
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "[MEISHE_FILTER_UNINIT]_uninitPreview()++ currentEffectIndex = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "EffectEngine"

    invoke-static {v0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 81
    iget-object p1, p0, Lcom/android/camera/meishecam/engine/EffectEngine;->mNvsEffectRenderCore:Lcom/meicam/effect/sdk/NvsEffectRenderCore;

    if-eqz p1, :cond_1

    .line 82
    iget-boolean v1, p0, Lcom/android/camera/meishecam/engine/EffectEngine;->mPreviewRendorCoreInited:Z

    if-eqz v1, :cond_0

    .line 83
    invoke-virtual {p1}, Lcom/meicam/effect/sdk/NvsEffectRenderCore;->clearCacheResources()V

    .line 84
    iget-object p1, p0, Lcom/android/camera/meishecam/engine/EffectEngine;->mNvsEffectRenderCore:Lcom/meicam/effect/sdk/NvsEffectRenderCore;

    invoke-virtual {p1}, Lcom/meicam/effect/sdk/NvsEffectRenderCore;->cleanUp()V

    .line 85
    iget-object p1, p0, Lcom/android/camera/meishecam/engine/EffectEngine;->mNvsEffectRenderCore:Lcom/meicam/effect/sdk/NvsEffectRenderCore;

    invoke-virtual {p1}, Lcom/meicam/effect/sdk/NvsEffectRenderCore;->release()V

    const/4 p1, 0x0

    .line 86
    iput-boolean p1, p0, Lcom/android/camera/meishecam/engine/EffectEngine;->mPreviewRendorCoreInited:Z

    :cond_0
    const/4 p1, 0x0

    .line 88
    iput-object p1, p0, Lcom/android/camera/meishecam/engine/EffectEngine;->mNvsEffectRenderCore:Lcom/meicam/effect/sdk/NvsEffectRenderCore;

    :cond_1
    const-string p0, "[MEISHE_FILTER_UNINIT]_uninitPreview()---"

    .line 90
    invoke-static {v0, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public uninitSmall()V
    .locals 5

    const-string v0, "[MEISHE_FILTER_UNINIT]_uninitSmall()++"

    const-string v1, "EffectEngine"

    .line 93
    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 94
    iget-object v0, p0, Lcom/android/camera/meishecam/engine/EffectEngine;->mCaptureNvsEffectRenderCore:Lcom/meicam/effect/sdk/NvsEffectRenderCore;

    const/4 v2, 0x0

    const/4 v3, 0x0

    if-eqz v0, :cond_1

    .line 95
    iget-boolean v4, p0, Lcom/android/camera/meishecam/engine/EffectEngine;->mCaptureRendorCoreInited:Z

    if-eqz v4, :cond_0

    .line 96
    invoke-virtual {v0}, Lcom/meicam/effect/sdk/NvsEffectRenderCore;->clearCacheResources()V

    .line 97
    iget-object v0, p0, Lcom/android/camera/meishecam/engine/EffectEngine;->mCaptureNvsEffectRenderCore:Lcom/meicam/effect/sdk/NvsEffectRenderCore;

    invoke-virtual {v0}, Lcom/meicam/effect/sdk/NvsEffectRenderCore;->cleanUp()V

    .line 98
    iget-object v0, p0, Lcom/android/camera/meishecam/engine/EffectEngine;->mCaptureNvsEffectRenderCore:Lcom/meicam/effect/sdk/NvsEffectRenderCore;

    invoke-virtual {v0}, Lcom/meicam/effect/sdk/NvsEffectRenderCore;->release()V

    .line 99
    iput-boolean v2, p0, Lcom/android/camera/meishecam/engine/EffectEngine;->mCaptureRendorCoreInited:Z

    .line 101
    :cond_0
    iput-object v3, p0, Lcom/android/camera/meishecam/engine/EffectEngine;->mCaptureNvsEffectRenderCore:Lcom/meicam/effect/sdk/NvsEffectRenderCore;

    .line 104
    :cond_1
    iget-object v0, p0, Lcom/android/camera/meishecam/engine/EffectEngine;->mSmallNvsEffectRenderCore:Lcom/meicam/effect/sdk/NvsEffectRenderCore;

    if-eqz v0, :cond_3

    .line 105
    iget-object v0, p0, Lcom/android/camera/meishecam/engine/EffectEngine;->mNvsList:Ljava/util/ArrayList;

    if-eqz v0, :cond_2

    .line 106
    :goto_0
    iget-object v0, p0, Lcom/android/camera/meishecam/engine/EffectEngine;->mNvsList:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-ge v2, v0, :cond_2

    .line 107
    iget-object v0, p0, Lcom/android/camera/meishecam/engine/EffectEngine;->mSmallNvsEffectRenderCore:Lcom/meicam/effect/sdk/NvsEffectRenderCore;

    iget-object v4, p0, Lcom/android/camera/meishecam/engine/EffectEngine;->mNvsList:Ljava/util/ArrayList;

    invoke-virtual {v4, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/meicam/effect/sdk/NvsEffect;

    invoke-virtual {v0, v4}, Lcom/meicam/effect/sdk/NvsEffectRenderCore;->clearEffectResources(Lcom/meicam/effect/sdk/NvsEffect;)V

    .line 108
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "[MEISHE_FILTER_UNINIT]_uninitSmall()  clearEffectResources  i = "

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, "   mNvsList.size() = "

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p0, Lcom/android/camera/meishecam/engine/EffectEngine;->mNvsList:Ljava/util/ArrayList;

    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 111
    :cond_2
    iget-object v0, p0, Lcom/android/camera/meishecam/engine/EffectEngine;->mSmallNvsEffectRenderCore:Lcom/meicam/effect/sdk/NvsEffectRenderCore;

    invoke-virtual {v0}, Lcom/meicam/effect/sdk/NvsEffectRenderCore;->clearCacheResources()V

    .line 112
    iget-object v0, p0, Lcom/android/camera/meishecam/engine/EffectEngine;->mSmallNvsEffectRenderCore:Lcom/meicam/effect/sdk/NvsEffectRenderCore;

    invoke-virtual {v0}, Lcom/meicam/effect/sdk/NvsEffectRenderCore;->cleanUp()V

    .line 113
    iget-object v0, p0, Lcom/android/camera/meishecam/engine/EffectEngine;->mSmallNvsEffectRenderCore:Lcom/meicam/effect/sdk/NvsEffectRenderCore;

    invoke-virtual {v0}, Lcom/meicam/effect/sdk/NvsEffectRenderCore;->release()V

    const-string v0, "[MEISHE_FILTER_UNINIT]_uninitSmall()---"

    .line 114
    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 115
    iput-object v3, p0, Lcom/android/camera/meishecam/engine/EffectEngine;->mSmallNvsEffectRenderCore:Lcom/meicam/effect/sdk/NvsEffectRenderCore;

    :cond_3
    return-void
.end method
