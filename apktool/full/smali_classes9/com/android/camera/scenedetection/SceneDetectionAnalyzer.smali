.class public Lcom/android/camera/scenedetection/SceneDetectionAnalyzer;
.super Ljava/lang/Object;
.source "SceneDetectionAnalyzer.java"


# static fields
.field private static TAG:Ljava/lang/String; = "SceneDetectionAnalyzer"


# instance fields
.field private final SCENE_BACKGROUND:Ljava/lang/String;

.field private final SCENE_BARCODE:Ljava/lang/String;

.field private final SCENE_FIREWORK:Ljava/lang/String;

.field private final SCENE_FLOWER:Ljava/lang/String;

.field private final SCENE_FOOD:Ljava/lang/String;

.field private final SCENE_GREENERY:Ljava/lang/String;

.field private final SCENE_HOLIDAY_LIGHT:Ljava/lang/String;

.field private final SCENE_MOON:Ljava/lang/String;

.field private final SCENE_QRRCODE:Ljava/lang/String;

.field private final SCENE_SKY:Ljava/lang/String;

.field private final SCENE_STAGE:Ljava/lang/String;

.field private final SCENE_SUNRISE_SUNSET:Ljava/lang/String;

.field private final SCENE_TEXT:Ljava/lang/String;

.field private activity:Lcom/android/camera/CameraActivity;

.field private mMainHandler:Landroid/os/Handler;

.field private mPicautoIcon:Landroid/widget/ImageView;

.field private sThreadSceneDetection:Ljava/util/concurrent/ScheduledExecutorService;

.field private sceneLayout:Landroid/widget/LinearLayout;

.field private sceneRecognitionClassifier:Lcom/motorola/ai/scenerecognition/SceneRecognitionClassifier;

.field private sceneRecognitionResult:Lcom/motorola/ai/scenerecognition/model/SceneResult;

.field private sceneResult:Ljava/lang/String;

.field private sceneText:Landroid/widget/TextView;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    .line 0
    return-void
.end method

.method public constructor <init>(Lcom/android/camera/CameraActivity;)V
    .locals 2

    .line 58
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 38
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/android/camera/scenedetection/SceneDetectionAnalyzer;->mMainHandler:Landroid/os/Handler;

    const-string v0, "barcode"

    .line 44
    iput-object v0, p0, Lcom/android/camera/scenedetection/SceneDetectionAnalyzer;->SCENE_BARCODE:Ljava/lang/String;

    const-string v0, "qrcode"

    .line 45
    iput-object v0, p0, Lcom/android/camera/scenedetection/SceneDetectionAnalyzer;->SCENE_QRRCODE:Ljava/lang/String;

    const-string v0, "fireworks"

    .line 46
    iput-object v0, p0, Lcom/android/camera/scenedetection/SceneDetectionAnalyzer;->SCENE_FIREWORK:Ljava/lang/String;

    const-string v0, "flower"

    .line 47
    iput-object v0, p0, Lcom/android/camera/scenedetection/SceneDetectionAnalyzer;->SCENE_FLOWER:Ljava/lang/String;

    const-string v0, "food"

    .line 48
    iput-object v0, p0, Lcom/android/camera/scenedetection/SceneDetectionAnalyzer;->SCENE_FOOD:Ljava/lang/String;

    const-string v0, "holiday lights"

    .line 49
    iput-object v0, p0, Lcom/android/camera/scenedetection/SceneDetectionAnalyzer;->SCENE_HOLIDAY_LIGHT:Ljava/lang/String;

    const-string v0, "moon"

    .line 50
    iput-object v0, p0, Lcom/android/camera/scenedetection/SceneDetectionAnalyzer;->SCENE_MOON:Ljava/lang/String;

    const-string v0, "sky"

    .line 51
    iput-object v0, p0, Lcom/android/camera/scenedetection/SceneDetectionAnalyzer;->SCENE_SKY:Ljava/lang/String;

    const-string v0, "stage"

    .line 52
    iput-object v0, p0, Lcom/android/camera/scenedetection/SceneDetectionAnalyzer;->SCENE_STAGE:Ljava/lang/String;

    const-string v0, "sunrise/sunset"

    .line 53
    iput-object v0, p0, Lcom/android/camera/scenedetection/SceneDetectionAnalyzer;->SCENE_SUNRISE_SUNSET:Ljava/lang/String;

    const-string v0, "text"

    .line 54
    iput-object v0, p0, Lcom/android/camera/scenedetection/SceneDetectionAnalyzer;->SCENE_TEXT:Ljava/lang/String;

    const-string v0, "greenery"

    .line 55
    iput-object v0, p0, Lcom/android/camera/scenedetection/SceneDetectionAnalyzer;->SCENE_GREENERY:Ljava/lang/String;

    const-string v0, "background"

    .line 56
    iput-object v0, p0, Lcom/android/camera/scenedetection/SceneDetectionAnalyzer;->SCENE_BACKGROUND:Ljava/lang/String;

    .line 59
    sget-object v0, Lcom/android/camera/scenedetection/SceneDetectionAnalyzer;->TAG:Ljava/lang/String;

    const-string v1, "SceneDetectionAnalyzer"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 60
    iput-object p1, p0, Lcom/android/camera/scenedetection/SceneDetectionAnalyzer;->activity:Lcom/android/camera/CameraActivity;

    return-void
.end method

.method static synthetic access$000()Ljava/lang/String;
    .locals 1

    .line 30
    sget-object v0, Lcom/android/camera/scenedetection/SceneDetectionAnalyzer;->TAG:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$100(Lcom/android/camera/scenedetection/SceneDetectionAnalyzer;)Lcom/motorola/ai/scenerecognition/SceneRecognitionClassifier;
    .locals 0

    .line 30
    iget-object p0, p0, Lcom/android/camera/scenedetection/SceneDetectionAnalyzer;->sceneRecognitionClassifier:Lcom/motorola/ai/scenerecognition/SceneRecognitionClassifier;

    return-object p0
.end method

.method static synthetic access$102(Lcom/android/camera/scenedetection/SceneDetectionAnalyzer;Lcom/motorola/ai/scenerecognition/SceneRecognitionClassifier;)Lcom/motorola/ai/scenerecognition/SceneRecognitionClassifier;
    .locals 0

    .line 30
    iput-object p1, p0, Lcom/android/camera/scenedetection/SceneDetectionAnalyzer;->sceneRecognitionClassifier:Lcom/motorola/ai/scenerecognition/SceneRecognitionClassifier;

    return-object p1
.end method

.method static synthetic access$200(Lcom/android/camera/scenedetection/SceneDetectionAnalyzer;)V
    .locals 0

    .line 30
    invoke-direct {p0}, Lcom/android/camera/scenedetection/SceneDetectionAnalyzer;->scheduleSceneDetectionTask()V

    return-void
.end method

.method static synthetic access$300(Lcom/android/camera/scenedetection/SceneDetectionAnalyzer;)Ljava/lang/String;
    .locals 0

    .line 30
    iget-object p0, p0, Lcom/android/camera/scenedetection/SceneDetectionAnalyzer;->sceneResult:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$302(Lcom/android/camera/scenedetection/SceneDetectionAnalyzer;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 30
    iput-object p1, p0, Lcom/android/camera/scenedetection/SceneDetectionAnalyzer;->sceneResult:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$400(Lcom/android/camera/scenedetection/SceneDetectionAnalyzer;)Landroid/widget/TextView;
    .locals 0

    .line 30
    iget-object p0, p0, Lcom/android/camera/scenedetection/SceneDetectionAnalyzer;->sceneText:Landroid/widget/TextView;

    return-object p0
.end method

.method private isInPhotoAutoMode()Z
    .locals 2

    .line 148
    iget-object p0, p0, Lcom/android/camera/scenedetection/SceneDetectionAnalyzer;->activity:Lcom/android/camera/CameraActivity;

    const/4 v0, 0x0

    if-nez p0, :cond_0

    .line 149
    sget-object p0, Lcom/android/camera/scenedetection/SceneDetectionAnalyzer;->TAG:Ljava/lang/String;

    const-string v1, "activity is null, return"

    invoke-static {p0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return v0

    .line 152
    :cond_0
    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result p0

    if-nez p0, :cond_1

    const/4 p0, 0x1

    return p0

    :cond_1
    return v0
.end method

.method private isSceneDetectionEnabled()Z
    .locals 1

    .line 139
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object p0

    const-string v0, "pref_camera2_scene_recognition_key"

    invoke-virtual {p0, v0}, Lcom/android/camera/SettingsManager;->getValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "on"

    .line 140
    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method private scheduleSceneDetectionTask()V
    .locals 1

    .line 199
    iget-object v0, p0, Lcom/android/camera/scenedetection/SceneDetectionAnalyzer;->activity:Lcom/android/camera/CameraActivity;

    if-nez v0, :cond_0

    .line 200
    sget-object p0, Lcom/android/camera/scenedetection/SceneDetectionAnalyzer;->TAG:Ljava/lang/String;

    const-string v0, "scheduleSceneDetectionTask,activity is null, return"

    invoke-static {p0, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 203
    :cond_0
    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCurrentModule()Lcom/android/camera/CaptureModule;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/CaptureModule;->getTextureViewContent()Landroid/graphics/Bitmap;

    move-result-object v0

    if-nez v0, :cond_1

    .line 205
    sget-object p0, Lcom/android/camera/scenedetection/SceneDetectionAnalyzer;->TAG:Ljava/lang/String;

    const-string v0, "sceneDetection, no texture content now"

    invoke-static {p0, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 208
    :cond_1
    invoke-virtual {p0, v0}, Lcom/android/camera/scenedetection/SceneDetectionAnalyzer;->processFrame(Landroid/graphics/Bitmap;)V

    return-void
.end method

.method private setSceneViewVisible(Z)V
    .locals 3

    .line 344
    sget-object v0, Lcom/android/camera/scenedetection/SceneDetectionAnalyzer;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "setSceneViewVisible, visible: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 345
    iget-object v0, p0, Lcom/android/camera/scenedetection/SceneDetectionAnalyzer;->sceneText:Landroid/widget/TextView;

    if-nez v0, :cond_0

    .line 346
    sget-object p0, Lcom/android/camera/scenedetection/SceneDetectionAnalyzer;->TAG:Ljava/lang/String;

    const-string p1, "setSceneViewVisible, no scene layout,return"

    invoke-static {p0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 349
    :cond_0
    iget-object v0, p0, Lcom/android/camera/scenedetection/SceneDetectionAnalyzer;->mMainHandler:Landroid/os/Handler;

    new-instance v1, Lcom/android/camera/scenedetection/SceneDetectionAnalyzer$5;

    invoke-direct {v1, p0, p1}, Lcom/android/camera/scenedetection/SceneDetectionAnalyzer$5;-><init>(Lcom/android/camera/scenedetection/SceneDetectionAnalyzer;Z)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method private startSceneDetection()V
    .locals 8

    .line 160
    sget-object v0, Lcom/android/camera/scenedetection/SceneDetectionAnalyzer;->TAG:Ljava/lang/String;

    const-string v1, "startSceneDetection"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 161
    iget-object v0, p0, Lcom/android/camera/scenedetection/SceneDetectionAnalyzer;->sThreadSceneDetection:Ljava/util/concurrent/ScheduledExecutorService;

    if-eqz v0, :cond_0

    .line 162
    sget-object p0, Lcom/android/camera/scenedetection/SceneDetectionAnalyzer;->TAG:Ljava/lang/String;

    const-string v0, "sThreadSceneDetection is running"

    invoke-static {p0, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 165
    :cond_0
    invoke-direct {p0}, Lcom/android/camera/scenedetection/SceneDetectionAnalyzer;->isSceneDetectionEnabled()Z

    move-result v0

    if-nez v0, :cond_1

    .line 166
    sget-object p0, Lcom/android/camera/scenedetection/SceneDetectionAnalyzer;->TAG:Ljava/lang/String;

    const-string v0, "scene detection disabled"

    invoke-static {p0, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 169
    :cond_1
    invoke-direct {p0}, Lcom/android/camera/scenedetection/SceneDetectionAnalyzer;->isInPhotoAutoMode()Z

    move-result v0

    if-nez v0, :cond_2

    .line 170
    sget-object p0, Lcom/android/camera/scenedetection/SceneDetectionAnalyzer;->TAG:Ljava/lang/String;

    const-string v0, "scene detection not in photo auto mode"

    invoke-static {p0, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 173
    :cond_2
    iget-object v0, p0, Lcom/android/camera/scenedetection/SceneDetectionAnalyzer;->sThreadSceneDetection:Ljava/util/concurrent/ScheduledExecutorService;

    if-nez v0, :cond_3

    .line 174
    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadScheduledExecutor()Ljava/util/concurrent/ScheduledExecutorService;

    move-result-object v0

    iput-object v0, p0, Lcom/android/camera/scenedetection/SceneDetectionAnalyzer;->sThreadSceneDetection:Ljava/util/concurrent/ScheduledExecutorService;

    .line 177
    :cond_3
    iget-object v1, p0, Lcom/android/camera/scenedetection/SceneDetectionAnalyzer;->sThreadSceneDetection:Ljava/util/concurrent/ScheduledExecutorService;

    new-instance v2, Lcom/android/camera/scenedetection/SceneDetectionAnalyzer$3;

    invoke-direct {v2, p0}, Lcom/android/camera/scenedetection/SceneDetectionAnalyzer$3;-><init>(Lcom/android/camera/scenedetection/SceneDetectionAnalyzer;)V

    const-wide/16 v3, 0x1f4

    const-wide/16 v5, 0x5dc

    sget-object v7, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-interface/range {v1 .. v7}, Ljava/util/concurrent/ScheduledExecutorService;->scheduleAtFixedRate(Ljava/lang/Runnable;JJLjava/util/concurrent/TimeUnit;)Ljava/util/concurrent/ScheduledFuture;

    return-void
.end method

.method private stopSceneDetection()V
    .locals 2

    .line 190
    sget-object v0, Lcom/android/camera/scenedetection/SceneDetectionAnalyzer;->TAG:Ljava/lang/String;

    const-string v1, "stopSceneDetection"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 191
    iget-object v0, p0, Lcom/android/camera/scenedetection/SceneDetectionAnalyzer;->sThreadSceneDetection:Ljava/util/concurrent/ScheduledExecutorService;

    if-eqz v0, :cond_0

    .line 192
    invoke-interface {v0}, Ljava/util/concurrent/ScheduledExecutorService;->shutdownNow()Ljava/util/List;

    :cond_0
    const/4 v0, 0x0

    .line 194
    iput-object v0, p0, Lcom/android/camera/scenedetection/SceneDetectionAnalyzer;->sThreadSceneDetection:Ljava/util/concurrent/ScheduledExecutorService;

    const-string v0, ""

    .line 195
    iput-object v0, p0, Lcom/android/camera/scenedetection/SceneDetectionAnalyzer;->sceneResult:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public disable()V
    .locals 2

    .line 133
    sget-object v0, Lcom/android/camera/scenedetection/SceneDetectionAnalyzer;->TAG:Ljava/lang/String;

    const-string v1, "disable"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 134
    invoke-direct {p0}, Lcom/android/camera/scenedetection/SceneDetectionAnalyzer;->stopSceneDetection()V

    const/4 v0, 0x0

    .line 135
    invoke-direct {p0, v0}, Lcom/android/camera/scenedetection/SceneDetectionAnalyzer;->setSceneViewVisible(Z)V

    return-void
.end method

.method public enable()V
    .locals 2

    .line 128
    sget-object v0, Lcom/android/camera/scenedetection/SceneDetectionAnalyzer;->TAG:Ljava/lang/String;

    const-string v1, "enable"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 129
    invoke-direct {p0}, Lcom/android/camera/scenedetection/SceneDetectionAnalyzer;->startSceneDetection()V

    return-void
.end method

.method public initSceneDetectionUI()V
    .locals 1

    .line 238
    iget-object p0, p0, Lcom/android/camera/scenedetection/SceneDetectionAnalyzer;->activity:Lcom/android/camera/CameraActivity;

    if-nez p0, :cond_0

    .line 239
    sget-object p0, Lcom/android/camera/scenedetection/SceneDetectionAnalyzer;->TAG:Ljava/lang/String;

    const-string v0, "initSceneDetectionUI,activity is null, return"

    invoke-static {p0, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 242
    :cond_0
    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getRootView()Landroid/widget/FrameLayout;

    move-result-object p0

    if-nez p0, :cond_1

    .line 244
    sget-object p0, Lcom/android/camera/scenedetection/SceneDetectionAnalyzer;->TAG:Ljava/lang/String;

    const-string v0, "initSceneDetectionUI,rootView is null, return"

    invoke-static {p0, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1
    return-void
.end method

.method public onCreate()V
    .locals 2

    .line 64
    sget-object v0, Lcom/android/camera/scenedetection/SceneDetectionAnalyzer;->TAG:Ljava/lang/String;

    const-string v1, "onCreate"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 65
    iget-object v0, p0, Lcom/android/camera/scenedetection/SceneDetectionAnalyzer;->sceneRecognitionClassifier:Lcom/motorola/ai/scenerecognition/SceneRecognitionClassifier;

    if-nez v0, :cond_0

    .line 66
    new-instance v0, Lcom/motorola/ai/scenerecognition/SceneRecognitionClassifier;

    iget-object v1, p0, Lcom/android/camera/scenedetection/SceneDetectionAnalyzer;->activity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v1}, Landroid/app/Activity;->getApplication()Landroid/app/Application;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/motorola/ai/scenerecognition/SceneRecognitionClassifier;-><init>(Landroid/app/Application;)V

    iput-object v0, p0, Lcom/android/camera/scenedetection/SceneDetectionAnalyzer;->sceneRecognitionClassifier:Lcom/motorola/ai/scenerecognition/SceneRecognitionClassifier;

    .line 67
    new-instance v0, Lcom/android/camera/scenedetection/SceneDetectionAnalyzer$1;

    invoke-direct {v0, p0}, Lcom/android/camera/scenedetection/SceneDetectionAnalyzer$1;-><init>(Lcom/android/camera/scenedetection/SceneDetectionAnalyzer;)V

    const/4 p0, 0x0

    new-array p0, p0, [Ljava/lang/Void;

    .line 80
    invoke-virtual {v0, p0}, Landroid/os/AsyncTask;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;

    :cond_0
    return-void
.end method

.method public onDestroy()V
    .locals 2

    .line 85
    sget-object v0, Lcom/android/camera/scenedetection/SceneDetectionAnalyzer;->TAG:Ljava/lang/String;

    const-string v1, "onDestroy"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 86
    invoke-direct {p0}, Lcom/android/camera/scenedetection/SceneDetectionAnalyzer;->stopSceneDetection()V

    .line 87
    new-instance v0, Lcom/android/camera/scenedetection/SceneDetectionAnalyzer$2;

    invoke-direct {v0, p0}, Lcom/android/camera/scenedetection/SceneDetectionAnalyzer$2;-><init>(Lcom/android/camera/scenedetection/SceneDetectionAnalyzer;)V

    const/4 p0, 0x0

    new-array p0, p0, [Ljava/lang/Void;

    .line 101
    invoke-virtual {v0, p0}, Landroid/os/AsyncTask;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;

    return-void
.end method

.method public onPause()V
    .locals 2

    .line 110
    sget-object v0, Lcom/android/camera/scenedetection/SceneDetectionAnalyzer;->TAG:Ljava/lang/String;

    const-string v1, "onPause"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 111
    invoke-direct {p0}, Lcom/android/camera/scenedetection/SceneDetectionAnalyzer;->stopSceneDetection()V

    const/4 v0, 0x0

    .line 112
    invoke-direct {p0, v0}, Lcom/android/camera/scenedetection/SceneDetectionAnalyzer;->setSceneViewVisible(Z)V

    return-void
.end method

.method public onResume()V
    .locals 2

    .line 105
    sget-object v0, Lcom/android/camera/scenedetection/SceneDetectionAnalyzer;->TAG:Ljava/lang/String;

    const-string v1, "onResume"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 106
    invoke-direct {p0}, Lcom/android/camera/scenedetection/SceneDetectionAnalyzer;->startSceneDetection()V

    return-void
.end method

.method public processFrame(Landroid/graphics/Bitmap;)V
    .locals 3

    if-eqz p1, :cond_1

    .line 214
    :try_start_0
    iget-object v0, p0, Lcom/android/camera/scenedetection/SceneDetectionAnalyzer;->sceneRecognitionClassifier:Lcom/motorola/ai/scenerecognition/SceneRecognitionClassifier;

    invoke-virtual {v0, p1}, Lcom/motorola/ai/scenerecognition/SceneRecognitionClassifier;->classify(Landroid/graphics/Bitmap;)Lcom/motorola/ai/scenerecognition/model/SceneResult;

    move-result-object p1

    iput-object p1, p0, Lcom/android/camera/scenedetection/SceneDetectionAnalyzer;->sceneRecognitionResult:Lcom/motorola/ai/scenerecognition/model/SceneResult;

    .line 215
    invoke-virtual {p1}, Lcom/motorola/ai/scenerecognition/model/SceneResult;->getResultClass()Ljava/lang/String;

    move-result-object p1

    .line 216
    sget-object v0, Lcom/android/camera/scenedetection/SceneDetectionAnalyzer;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "sceneResult: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/android/camera/scenedetection/SceneDetectionAnalyzer;->sceneResult:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 217
    sget-object v0, Lcom/android/camera/scenedetection/SceneDetectionAnalyzer;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "result: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 218
    iget-object v0, p0, Lcom/android/camera/scenedetection/SceneDetectionAnalyzer;->sceneResult:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 221
    :cond_0
    iput-object p1, p0, Lcom/android/camera/scenedetection/SceneDetectionAnalyzer;->sceneResult:Ljava/lang/String;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 224
    sget-object v0, Lcom/android/camera/scenedetection/SceneDetectionAnalyzer;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "sceneDetector, E: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 226
    :goto_0
    iget-object p1, p0, Lcom/android/camera/scenedetection/SceneDetectionAnalyzer;->mMainHandler:Landroid/os/Handler;

    new-instance v0, Lcom/android/camera/scenedetection/SceneDetectionAnalyzer$4;

    invoke-direct {v0, p0}, Lcom/android/camera/scenedetection/SceneDetectionAnalyzer$4;-><init>(Lcom/android/camera/scenedetection/SceneDetectionAnalyzer;)V

    invoke-virtual {p1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_1

    .line 233
    :cond_1
    sget-object p0, Lcom/android/camera/scenedetection/SceneDetectionAnalyzer;->TAG:Ljava/lang/String;

    const-string p1, "NO scene now..."

    invoke-static {p0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :goto_1
    return-void
.end method

.method public updateEnabled()V
    .locals 1

    .line 116
    iget-object v0, p0, Lcom/android/camera/scenedetection/SceneDetectionAnalyzer;->activity:Lcom/android/camera/CameraActivity;

    if-nez v0, :cond_0

    .line 117
    sget-object p0, Lcom/android/camera/scenedetection/SceneDetectionAnalyzer;->TAG:Ljava/lang/String;

    const-string v0, "updateEnabled, activity is null, return"

    invoke-static {p0, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 120
    :cond_0
    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result v0

    if-nez v0, :cond_1

    .line 121
    invoke-virtual {p0}, Lcom/android/camera/scenedetection/SceneDetectionAnalyzer;->enable()V

    goto :goto_0

    .line 123
    :cond_1
    invoke-virtual {p0}, Lcom/android/camera/scenedetection/SceneDetectionAnalyzer;->disable()V

    :goto_0
    return-void
.end method

.method public updateSceneView(Ljava/lang/String;)V
    .locals 0

    if-nez p1, :cond_0

    .line 253
    sget-object p0, Lcom/android/camera/scenedetection/SceneDetectionAnalyzer;->TAG:Ljava/lang/String;

    const-string p1, "NO scene result,return"

    invoke-static {p0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 256
    :cond_0
    invoke-virtual {p0}, Lcom/android/camera/scenedetection/SceneDetectionAnalyzer;->initSceneDetectionUI()V

    .line 257
    iget-object p0, p0, Lcom/android/camera/scenedetection/SceneDetectionAnalyzer;->sceneText:Landroid/widget/TextView;

    if-nez p0, :cond_1

    .line 258
    sget-object p0, Lcom/android/camera/scenedetection/SceneDetectionAnalyzer;->TAG:Ljava/lang/String;

    const-string p1, "NO scene layout,return"

    invoke-static {p0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 262
    :cond_1
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object p0

    const-string p1, "pref_camera2_scenemode_value_key"

    invoke-virtual {p0, p1}, Lcom/android/camera/SettingsManager;->getValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const-string p1, "on"

    .line 263
    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    return-void
.end method
