.class public Lcom/android/camera/smiledetection/SmileDetectionAnalyzer;
.super Ljava/lang/Object;
.source "SmileDetectionAnalyzer.java"

# interfaces
.implements Lcom/android/camera/ui/FaceView$OnFaceDetectionListener;


# static fields
.field private static TAG:Ljava/lang/String; = "SmileDetectionAnalyzer"


# instance fields
.field private final INPUT_HEIGHT:I

.field private final INPUT_WIDTH:I

.field private activity:Lcom/android/camera/CameraActivity;

.field private mFaceRect:Landroid/graphics/Rect;

.field private mMainHandler:Landroid/os/Handler;

.field private sThreadSmileDetection:Ljava/util/concurrent/ScheduledExecutorService;

.field private smileDetector:Lcom/motorola/aismiledetection/SmileDetector;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    .line 0
    return-void
.end method

.method public constructor <init>(Lcom/android/camera/CameraActivity;)V
    .locals 2

    .line 59
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 v0, 0x40

    .line 40
    iput v0, p0, Lcom/android/camera/smiledetection/SmileDetectionAnalyzer;->INPUT_WIDTH:I

    .line 41
    iput v0, p0, Lcom/android/camera/smiledetection/SmileDetectionAnalyzer;->INPUT_HEIGHT:I

    .line 42
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/android/camera/smiledetection/SmileDetectionAnalyzer;->mMainHandler:Landroid/os/Handler;

    .line 60
    sget-object v0, Lcom/android/camera/smiledetection/SmileDetectionAnalyzer;->TAG:Ljava/lang/String;

    const-string v1, "SmileDetectionAnalyzer"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 61
    iput-object p1, p0, Lcom/android/camera/smiledetection/SmileDetectionAnalyzer;->activity:Lcom/android/camera/CameraActivity;

    return-void
.end method

.method static synthetic access$000()Ljava/lang/String;
    .locals 1

    .line 33
    sget-object v0, Lcom/android/camera/smiledetection/SmileDetectionAnalyzer;->TAG:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$100(Lcom/android/camera/smiledetection/SmileDetectionAnalyzer;)Lcom/motorola/aismiledetection/SmileDetector;
    .locals 0

    .line 33
    iget-object p0, p0, Lcom/android/camera/smiledetection/SmileDetectionAnalyzer;->smileDetector:Lcom/motorola/aismiledetection/SmileDetector;

    return-object p0
.end method

.method static synthetic access$102(Lcom/android/camera/smiledetection/SmileDetectionAnalyzer;Lcom/motorola/aismiledetection/SmileDetector;)Lcom/motorola/aismiledetection/SmileDetector;
    .locals 0

    .line 33
    iput-object p1, p0, Lcom/android/camera/smiledetection/SmileDetectionAnalyzer;->smileDetector:Lcom/motorola/aismiledetection/SmileDetector;

    return-object p1
.end method

.method static synthetic access$200(Lcom/android/camera/smiledetection/SmileDetectionAnalyzer;)Lcom/android/camera/CameraActivity;
    .locals 0

    .line 33
    iget-object p0, p0, Lcom/android/camera/smiledetection/SmileDetectionAnalyzer;->activity:Lcom/android/camera/CameraActivity;

    return-object p0
.end method

.method static synthetic access$300(Lcom/android/camera/smiledetection/SmileDetectionAnalyzer;)V
    .locals 0

    .line 33
    invoke-direct {p0}, Lcom/android/camera/smiledetection/SmileDetectionAnalyzer;->scheduleSmileDetectionTask()V

    return-void
.end method

.method private isInPhotoAutoMode()Z
    .locals 2

    .line 146
    iget-object v0, p0, Lcom/android/camera/smiledetection/SmileDetectionAnalyzer;->activity:Lcom/android/camera/CameraActivity;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 147
    sget-object p0, Lcom/android/camera/smiledetection/SmileDetectionAnalyzer;->TAG:Ljava/lang/String;

    const-string v0, "activity is null, return"

    invoke-static {p0, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return v1

    .line 150
    :cond_0
    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result v0

    if-eqz v0, :cond_2

    iget-object p0, p0, Lcom/android/camera/smiledetection/SmileDetectionAnalyzer;->activity:Lcom/android/camera/CameraActivity;

    .line 151
    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result p0

    const/16 v0, 0xc

    if-ne p0, v0, :cond_1

    goto :goto_0

    :cond_1
    return v1

    :cond_2
    :goto_0
    const/4 p0, 0x1

    return p0
.end method

.method private isSmileDetectionEnabled()Z
    .locals 1

    .line 137
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object p0

    const-string v0, "pref_camera2_smile_capture_key"

    invoke-virtual {p0, v0}, Lcom/android/camera/SettingsManager;->getValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "on"

    .line 138
    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method private scheduleSmileDetectionTask()V
    .locals 5

    const/4 v0, 0x0

    .line 191
    :try_start_0
    iget-object v1, p0, Lcom/android/camera/smiledetection/SmileDetectionAnalyzer;->activity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v1}, Lcom/android/camera/CameraActivity;->getCurrentModule()Lcom/android/camera/CaptureModule;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/camera/CaptureModule;->getTextureViewContent()Landroid/graphics/Bitmap;

    move-result-object v1

    .line 192
    iget-object v2, p0, Lcom/android/camera/smiledetection/SmileDetectionAnalyzer;->mFaceRect:Landroid/graphics/Rect;

    if-nez v2, :cond_0

    .line 193
    sget-object v1, Lcom/android/camera/smiledetection/SmileDetectionAnalyzer;->TAG:Ljava/lang/String;

    const-string v2, "mFaceRect is null"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_0
    if-nez v1, :cond_1

    .line 197
    sget-object v1, Lcom/android/camera/smiledetection/SmileDetectionAnalyzer;->TAG:Ljava/lang/String;

    const-string v2, "bitmapData is null"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 200
    :cond_1
    invoke-static {v1, v2}, Lcom/android/camera/smiledetection/BitmapProcessor;->cropFromBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;)Landroid/graphics/Bitmap;

    move-result-object v1

    const/16 v2, 0x40

    .line 201
    invoke-static {v1, v2, v2}, Lcom/android/camera/smiledetection/BitmapProcessor;->resizeBitmap(Landroid/graphics/Bitmap;II)Landroid/graphics/Bitmap;

    move-result-object v1

    .line 202
    invoke-static {v1}, Lcom/android/camera/smiledetection/BitmapProcessor;->getGrayScaleBitmap(Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;

    move-result-object v1

    const/high16 v2, 0x437f0000    # 255.0f

    .line 203
    invoke-static {v1, v2}, Lcom/android/camera/smiledetection/BitmapProcessor;->grayBitmapToFloatArray(Landroid/graphics/Bitmap;F)[F

    move-result-object v1

    .line 204
    iget-object v2, p0, Lcom/android/camera/smiledetection/SmileDetectionAnalyzer;->smileDetector:Lcom/motorola/aismiledetection/SmileDetector;

    if-eqz v2, :cond_2

    .line 205
    invoke-virtual {v2, v1}, Lcom/motorola/aismiledetection/SmileDetector;->classify([F)F

    move-result v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v1

    .line 208
    sget-object v2, Lcom/android/camera/smiledetection/SmileDetectionAnalyzer;->TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "smileDetector, E: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 210
    :cond_2
    :goto_0
    sget-object v1, Lcom/android/camera/smiledetection/SmileDetectionAnalyzer;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "processFrame, confidence: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    float-to-double v0, v0

    const-wide v2, 0x3fe999999999999aL    # 0.8

    cmpl-double v0, v0, v2

    if-lez v0, :cond_3

    .line 212
    sget-object v0, Lcom/android/camera/smiledetection/SmileDetectionAnalyzer;->TAG:Ljava/lang/String;

    const-string v1, "Take camera now..."

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 213
    iget-object v0, p0, Lcom/android/camera/smiledetection/SmileDetectionAnalyzer;->mMainHandler:Landroid/os/Handler;

    new-instance v1, Lcom/android/camera/smiledetection/SmileDetectionAnalyzer$4;

    invoke-direct {v1, p0}, Lcom/android/camera/smiledetection/SmileDetectionAnalyzer$4;-><init>(Lcom/android/camera/smiledetection/SmileDetectionAnalyzer;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_3
    return-void
.end method

.method private startSmileDetection()V
    .locals 8

    .line 159
    sget-object v0, Lcom/android/camera/smiledetection/SmileDetectionAnalyzer;->TAG:Ljava/lang/String;

    const-string v1, "startSmileDetection"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 160
    iget-object v0, p0, Lcom/android/camera/smiledetection/SmileDetectionAnalyzer;->sThreadSmileDetection:Ljava/util/concurrent/ScheduledExecutorService;

    if-eqz v0, :cond_0

    .line 161
    sget-object p0, Lcom/android/camera/smiledetection/SmileDetectionAnalyzer;->TAG:Ljava/lang/String;

    const-string v0, "sThreadSmileDetection is running"

    invoke-static {p0, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 164
    :cond_0
    invoke-direct {p0}, Lcom/android/camera/smiledetection/SmileDetectionAnalyzer;->isSmileDetectionEnabled()Z

    move-result v0

    if-nez v0, :cond_1

    .line 165
    sget-object p0, Lcom/android/camera/smiledetection/SmileDetectionAnalyzer;->TAG:Ljava/lang/String;

    const-string v0, "smile detection disabled"

    invoke-static {p0, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 168
    :cond_1
    invoke-direct {p0}, Lcom/android/camera/smiledetection/SmileDetectionAnalyzer;->isInPhotoAutoMode()Z

    move-result v0

    if-nez v0, :cond_2

    .line 169
    sget-object p0, Lcom/android/camera/smiledetection/SmileDetectionAnalyzer;->TAG:Ljava/lang/String;

    const-string v0, "smile detection not in photo auto mode"

    invoke-static {p0, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 172
    :cond_2
    iget-object v0, p0, Lcom/android/camera/smiledetection/SmileDetectionAnalyzer;->sThreadSmileDetection:Ljava/util/concurrent/ScheduledExecutorService;

    if-nez v0, :cond_3

    .line 173
    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadScheduledExecutor()Ljava/util/concurrent/ScheduledExecutorService;

    move-result-object v0

    iput-object v0, p0, Lcom/android/camera/smiledetection/SmileDetectionAnalyzer;->sThreadSmileDetection:Ljava/util/concurrent/ScheduledExecutorService;

    .line 176
    :cond_3
    iget-object v1, p0, Lcom/android/camera/smiledetection/SmileDetectionAnalyzer;->sThreadSmileDetection:Ljava/util/concurrent/ScheduledExecutorService;

    new-instance v2, Lcom/android/camera/smiledetection/SmileDetectionAnalyzer$3;

    invoke-direct {v2, p0}, Lcom/android/camera/smiledetection/SmileDetectionAnalyzer$3;-><init>(Lcom/android/camera/smiledetection/SmileDetectionAnalyzer;)V

    const-wide/16 v3, 0x1f4

    const-wide/16 v5, 0xbb8

    sget-object v7, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-interface/range {v1 .. v7}, Ljava/util/concurrent/ScheduledExecutorService;->scheduleAtFixedRate(Ljava/lang/Runnable;JJLjava/util/concurrent/TimeUnit;)Ljava/util/concurrent/ScheduledFuture;

    return-void
.end method

.method private stopSmileDetection()V
    .locals 1

    .line 228
    iget-object v0, p0, Lcom/android/camera/smiledetection/SmileDetectionAnalyzer;->sThreadSmileDetection:Ljava/util/concurrent/ScheduledExecutorService;

    if-eqz v0, :cond_0

    .line 229
    invoke-interface {v0}, Ljava/util/concurrent/ScheduledExecutorService;->shutdownNow()Ljava/util/List;

    const/4 v0, 0x0

    .line 230
    iput-object v0, p0, Lcom/android/camera/smiledetection/SmileDetectionAnalyzer;->sThreadSmileDetection:Ljava/util/concurrent/ScheduledExecutorService;

    :cond_0
    return-void
.end method


# virtual methods
.method public disable()V
    .locals 2

    .line 132
    sget-object v0, Lcom/android/camera/smiledetection/SmileDetectionAnalyzer;->TAG:Ljava/lang/String;

    const-string v1, "disable"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 133
    invoke-direct {p0}, Lcom/android/camera/smiledetection/SmileDetectionAnalyzer;->stopSmileDetection()V

    return-void
.end method

.method public enable()V
    .locals 2

    .line 127
    sget-object v0, Lcom/android/camera/smiledetection/SmileDetectionAnalyzer;->TAG:Ljava/lang/String;

    const-string v1, "enable"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 128
    invoke-direct {p0}, Lcom/android/camera/smiledetection/SmileDetectionAnalyzer;->startSmileDetection()V

    return-void
.end method

.method public onCreate()V
    .locals 2

    .line 65
    sget-object v0, Lcom/android/camera/smiledetection/SmileDetectionAnalyzer;->TAG:Ljava/lang/String;

    const-string v1, "onCreate"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 66
    new-instance v0, Lcom/android/camera/smiledetection/SmileDetectionAnalyzer$1;

    invoke-direct {v0, p0}, Lcom/android/camera/smiledetection/SmileDetectionAnalyzer$1;-><init>(Lcom/android/camera/smiledetection/SmileDetectionAnalyzer;)V

    const/4 p0, 0x0

    new-array p0, p0, [Ljava/lang/Void;

    .line 80
    invoke-virtual {v0, p0}, Landroid/os/AsyncTask;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;

    return-void
.end method

.method public onDestroy()V
    .locals 2

    .line 84
    sget-object v0, Lcom/android/camera/smiledetection/SmileDetectionAnalyzer;->TAG:Ljava/lang/String;

    const-string v1, "onDestroy"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 85
    invoke-direct {p0}, Lcom/android/camera/smiledetection/SmileDetectionAnalyzer;->stopSmileDetection()V

    .line 86
    new-instance v0, Lcom/android/camera/smiledetection/SmileDetectionAnalyzer$2;

    invoke-direct {v0, p0}, Lcom/android/camera/smiledetection/SmileDetectionAnalyzer$2;-><init>(Lcom/android/camera/smiledetection/SmileDetectionAnalyzer;)V

    const/4 p0, 0x0

    new-array p0, p0, [Ljava/lang/Void;

    .line 100
    invoke-virtual {v0, p0}, Landroid/os/AsyncTask;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;

    return-void
.end method

.method public onFaceDetected(Landroid/graphics/Rect;)V
    .locals 0

    .line 46
    iput-object p1, p0, Lcom/android/camera/smiledetection/SmileDetectionAnalyzer;->mFaceRect:Landroid/graphics/Rect;

    .line 47
    iget-object p1, p0, Lcom/android/camera/smiledetection/SmileDetectionAnalyzer;->sThreadSmileDetection:Ljava/util/concurrent/ScheduledExecutorService;

    if-eqz p1, :cond_0

    return-void

    .line 50
    :cond_0
    invoke-direct {p0}, Lcom/android/camera/smiledetection/SmileDetectionAnalyzer;->isSmileDetectionEnabled()Z

    move-result p1

    if-nez p1, :cond_1

    return-void

    .line 53
    :cond_1
    invoke-direct {p0}, Lcom/android/camera/smiledetection/SmileDetectionAnalyzer;->isInPhotoAutoMode()Z

    move-result p1

    if-nez p1, :cond_2

    return-void

    .line 56
    :cond_2
    invoke-direct {p0}, Lcom/android/camera/smiledetection/SmileDetectionAnalyzer;->startSmileDetection()V

    return-void
.end method

.method public onPause()V
    .locals 2

    .line 109
    sget-object v0, Lcom/android/camera/smiledetection/SmileDetectionAnalyzer;->TAG:Ljava/lang/String;

    const-string v1, "onPause"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 110
    invoke-direct {p0}, Lcom/android/camera/smiledetection/SmileDetectionAnalyzer;->stopSmileDetection()V

    return-void
.end method

.method public onResume()V
    .locals 2

    .line 104
    sget-object v0, Lcom/android/camera/smiledetection/SmileDetectionAnalyzer;->TAG:Ljava/lang/String;

    const-string v1, "onResume"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 105
    invoke-direct {p0}, Lcom/android/camera/smiledetection/SmileDetectionAnalyzer;->startSmileDetection()V

    return-void
.end method

.method public updateEnabled()V
    .locals 2

    .line 114
    iget-object v0, p0, Lcom/android/camera/smiledetection/SmileDetectionAnalyzer;->activity:Lcom/android/camera/CameraActivity;

    if-nez v0, :cond_0

    .line 115
    sget-object p0, Lcom/android/camera/smiledetection/SmileDetectionAnalyzer;->TAG:Ljava/lang/String;

    const-string v0, "updateEnabled, activity is null, return"

    invoke-static {p0, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 118
    :cond_0
    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result v0

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/android/camera/smiledetection/SmileDetectionAnalyzer;->activity:Lcom/android/camera/CameraActivity;

    .line 119
    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result v0

    const/16 v1, 0xc

    if-ne v0, v1, :cond_1

    goto :goto_0

    .line 122
    :cond_1
    invoke-virtual {p0}, Lcom/android/camera/smiledetection/SmileDetectionAnalyzer;->disable()V

    goto :goto_1

    .line 120
    :cond_2
    :goto_0
    invoke-virtual {p0}, Lcom/android/camera/smiledetection/SmileDetectionAnalyzer;->enable()V

    :goto_1
    return-void
.end method
