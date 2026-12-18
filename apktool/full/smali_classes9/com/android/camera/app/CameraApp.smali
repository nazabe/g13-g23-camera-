.class public Lcom/android/camera/app/CameraApp;
.super Landroid/app/Application;
.source "CameraApp.java"


# static fields
.field private static final LOW_MEMORY_DEVICE_THRESHOLD:J = 0x80000000L

.field private static mInstance:Lcom/android/camera/app/CameraApp; = null

.field public static mIsLowMemoryDevice:Z = false

.field private static mMaxSystemMemory:J


# direct methods
.method static constructor <clinit>()V
    .locals 0

    .line 0
    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 64
    invoke-direct {p0}, Landroid/app/Application;-><init>()V

    return-void
.end method

.method public static getInstance()Lcom/android/camera/app/CameraApp;
    .locals 1

    .line 289
    sget-object v0, Lcom/android/camera/app/CameraApp;->mInstance:Lcom/android/camera/app/CameraApp;

    return-object v0
.end method


# virtual methods
.method public isLogined()Z
    .locals 0

    .line 0
    const/4 p0, 0x0

    return p0
.end method

.method public onCreate()V
    .locals 4

    .line 141
    invoke-super {p0}, Landroid/app/Application;->onCreate()V

    const-string v0, "activity"

    .line 142
    invoke-virtual {p0, v0}, Landroid/app/Application;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/ActivityManager;

    .line 143
    new-instance v1, Landroid/app/ActivityManager$MemoryInfo;

    invoke-direct {v1}, Landroid/app/ActivityManager$MemoryInfo;-><init>()V

    .line 144
    invoke-virtual {v0, v1}, Landroid/app/ActivityManager;->getMemoryInfo(Landroid/app/ActivityManager$MemoryInfo;)V

    .line 145
    iget-wide v0, v1, Landroid/app/ActivityManager$MemoryInfo;->totalMem:J

    sput-wide v0, Lcom/android/camera/app/CameraApp;->mMaxSystemMemory:J

    const-wide v2, 0x80000000L

    cmp-long v0, v0, v2

    if-gtz v0, :cond_0

    const/4 v0, 0x1

    .line 147
    sput-boolean v0, Lcom/android/camera/app/CameraApp;->mIsLowMemoryDevice:Z

    .line 149
    :cond_0
    invoke-static {p0}, Lcom/android/camera/util/UsageStatistics;->initialize(Landroid/content/Context;)V

    .line 150
    invoke-static {p0}, Lcom/android/camera/util/CameraUtil;->initialize(Landroid/content/Context;)V

    .line 151
    invoke-static {p0}, Lcom/android/camera/SDCard;->initialize(Landroid/content/Context;)V

    .line 152
    sput-object p0, Lcom/android/camera/app/CameraApp;->mInstance:Lcom/android/camera/app/CameraApp;

    return-void
.end method
