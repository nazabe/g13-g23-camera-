.class public Lcom/android/camera/panorama/UvSHPanoEngineer;
.super Ljava/lang/Object;
.source "UvSHPanoEngineer.java"

# interfaces
.implements Lcom/android/camera/panorama/IPanoEngineer;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/camera/panorama/UvSHPanoEngineer$EventHandler;,
        Lcom/android/camera/panorama/UvSHPanoEngineer$PanoStitchThread;
    }
.end annotation


# static fields
.field private static final PROCESS_BACKWARD:I = 0x1

.field private static final PROCESS_DOWNWARD:I = 0x3

.field private static final PROCESS_MOVE_FAST:I = 0x4

.field private static final PROCESS_NORMAL:I = 0x0

.field private static final PROCESS_UPWARD:I = 0x2

.field private static final TAG:Ljava/lang/String; = "CAM_UvSHPanoModule"


# instance fields
.field private final DEFAULT_HEIGHT:I

.field private final DEFAULT_WIDTH:I

.field private IsInit:Z

.field private WidhtStride:I

.field private debug:Z

.field private dump:Z

.field private dumpPreview:Z

.field private heightStide:I

.field iProcessState:I

.field iStitchFlag:I

.field inputIndex:I

.field private isProcessing:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private mCallback:Lcom/android/camera/panorama/IPanoEventCallback;

.field mEventHandler:Lcom/android/camera/panorama/UvSHPanoEngineer$EventHandler;

.field private mHightQuality:Z

.field private mPanoStitcher:Lcom/camera/panorama/PanoStitcher;

.field private mPiexlStride:Z

.field mPreviewIndex:I

.field private final mProcessLock:Ljava/lang/Object;

.field private mSensorEnable:Z

.field private mSensorFusion:Lcom/android/camera/panorama/SensorFusion;

.field private final mShPreviewLock:Ljava/lang/Object;

.field private mStrides:[I

.field private mUserSensor:Z

.field private orientateDegreeData:[F

.field outputIndex:I

.field private previewHeightL:I

.field private previewWidthL:I

.field rotateAxisY:F

.field stopManual:Z

.field private yuvCache:Ljava/util/LinkedList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/LinkedList<",
            "Lcom/camera/panorama/YuvObject;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 48
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 52
    iput-boolean v0, p0, Lcom/android/camera/panorama/UvSHPanoEngineer;->IsInit:Z

    .line 53
    iput-boolean v0, p0, Lcom/android/camera/panorama/UvSHPanoEngineer;->mSensorEnable:Z

    .line 64
    new-instance v1, Ljava/lang/Object;

    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    iput-object v1, p0, Lcom/android/camera/panorama/UvSHPanoEngineer;->mProcessLock:Ljava/lang/Object;

    const/4 v1, 0x0

    .line 85
    iput-object v1, p0, Lcom/android/camera/panorama/UvSHPanoEngineer;->mEventHandler:Lcom/android/camera/panorama/UvSHPanoEngineer$EventHandler;

    const/16 v1, 0xa20

    .line 88
    iput v1, p0, Lcom/android/camera/panorama/UvSHPanoEngineer;->DEFAULT_WIDTH:I

    const/16 v1, 0x798

    .line 89
    iput v1, p0, Lcom/android/camera/panorama/UvSHPanoEngineer;->DEFAULT_HEIGHT:I

    .line 94
    new-instance v1, Ljava/lang/Object;

    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    iput-object v1, p0, Lcom/android/camera/panorama/UvSHPanoEngineer;->mShPreviewLock:Ljava/lang/Object;

    const/4 v1, 0x1

    .line 99
    iput-boolean v1, p0, Lcom/android/camera/panorama/UvSHPanoEngineer;->debug:Z

    .line 100
    iput v0, p0, Lcom/android/camera/panorama/UvSHPanoEngineer;->inputIndex:I

    .line 101
    iput v0, p0, Lcom/android/camera/panorama/UvSHPanoEngineer;->outputIndex:I

    .line 102
    iput-boolean v1, p0, Lcom/android/camera/panorama/UvSHPanoEngineer;->dump:Z

    .line 103
    iput-boolean v1, p0, Lcom/android/camera/panorama/UvSHPanoEngineer;->dumpPreview:Z

    .line 104
    iput v0, p0, Lcom/android/camera/panorama/UvSHPanoEngineer;->mPreviewIndex:I

    .line 108
    iput-boolean v0, p0, Lcom/android/camera/panorama/UvSHPanoEngineer;->mHightQuality:Z

    .line 109
    iput-boolean v0, p0, Lcom/android/camera/panorama/UvSHPanoEngineer;->mUserSensor:Z

    .line 110
    iput-boolean v0, p0, Lcom/android/camera/panorama/UvSHPanoEngineer;->mPiexlStride:Z

    return-void
.end method

.method static synthetic access$100(Lcom/android/camera/panorama/UvSHPanoEngineer;)Ljava/util/concurrent/atomic/AtomicBoolean;
    .locals 0

    .line 48
    iget-object p0, p0, Lcom/android/camera/panorama/UvSHPanoEngineer;->isProcessing:Ljava/util/concurrent/atomic/AtomicBoolean;

    return-object p0
.end method

.method static synthetic access$200(Lcom/android/camera/panorama/UvSHPanoEngineer;)Ljava/util/LinkedList;
    .locals 0

    .line 48
    iget-object p0, p0, Lcom/android/camera/panorama/UvSHPanoEngineer;->yuvCache:Ljava/util/LinkedList;

    return-object p0
.end method

.method static synthetic access$300(Lcom/android/camera/panorama/UvSHPanoEngineer;)Ljava/lang/Object;
    .locals 0

    .line 48
    iget-object p0, p0, Lcom/android/camera/panorama/UvSHPanoEngineer;->mShPreviewLock:Ljava/lang/Object;

    return-object p0
.end method

.method static synthetic access$400(Lcom/android/camera/panorama/UvSHPanoEngineer;)Lcom/camera/panorama/PanoStitcher;
    .locals 0

    .line 48
    iget-object p0, p0, Lcom/android/camera/panorama/UvSHPanoEngineer;->mPanoStitcher:Lcom/camera/panorama/PanoStitcher;

    return-object p0
.end method

.method static synthetic access$500(Lcom/android/camera/panorama/UvSHPanoEngineer;)Z
    .locals 0

    .line 48
    invoke-direct {p0}, Lcom/android/camera/panorama/UvSHPanoEngineer;->getResultImage()Z

    move-result p0

    return p0
.end method

.method static synthetic access$600(Lcom/android/camera/panorama/UvSHPanoEngineer;I)V
    .locals 0

    .line 48
    invoke-direct {p0, p1}, Lcom/android/camera/panorama/UvSHPanoEngineer;->finishWithCode(I)V

    return-void
.end method

.method static synthetic access$700(Lcom/android/camera/panorama/UvSHPanoEngineer;)Lcom/android/camera/panorama/IPanoEventCallback;
    .locals 0

    .line 48
    iget-object p0, p0, Lcom/android/camera/panorama/UvSHPanoEngineer;->mCallback:Lcom/android/camera/panorama/IPanoEventCallback;

    return-object p0
.end method

.method private dumpdataTest(Ljava/lang/String;[B)V
    .locals 1

    if-nez p1, :cond_0

    return-void

    .line 512
    :cond_0
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "get path="

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "CAM_UvSHPanoModule"

    invoke-static {v0, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 513
    invoke-static {p1, p2}, Lcom/android/camera/Storage;->writeFile(Ljava/lang/String;[B)V

    return-void
.end method

.method private finishWithCode(I)V
    .locals 0

    const/4 p1, 0x0

    .line 367
    iput p1, p0, Lcom/android/camera/panorama/UvSHPanoEngineer;->iProcessState:I

    .line 368
    iget-object p1, p0, Lcom/android/camera/panorama/UvSHPanoEngineer;->mShPreviewLock:Ljava/lang/Object;

    monitor-enter p1

    .line 369
    :try_start_0
    iget-object p0, p0, Lcom/android/camera/panorama/UvSHPanoEngineer;->mPanoStitcher:Lcom/camera/panorama/PanoStitcher;

    if-eqz p0, :cond_0

    .line 370
    invoke-virtual {p0}, Lcom/camera/panorama/PanoStitcher;->stopStitcher()V

    .line 372
    :cond_0
    monitor-exit p1

    return-void

    :catchall_0
    move-exception p0

    monitor-exit p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method

.method private getResultImage()Z
    .locals 3

    const-string v0, "CAM_UvSHPanoModule"

    const-string v1, "Before GetFullImg"

    .line 376
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 378
    iget-object v0, p0, Lcom/android/camera/panorama/UvSHPanoEngineer;->mShPreviewLock:Ljava/lang/Object;

    monitor-enter v0

    .line 379
    :try_start_0
    iget-object v1, p0, Lcom/android/camera/panorama/UvSHPanoEngineer;->mPanoStitcher:Lcom/camera/panorama/PanoStitcher;

    if-eqz v1, :cond_0

    .line 380
    invoke-virtual {v1}, Lcom/camera/panorama/PanoStitcher;->getPanoResultImg()Lcom/camera/panorama/YuvObject;

    move-result-object v1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    .line 382
    :goto_0
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v1, :cond_1

    .line 384
    new-instance v0, Landroid/os/Message;

    invoke-direct {v0}, Landroid/os/Message;-><init>()V

    const/16 v2, 0x65

    .line 385
    iput v2, v0, Landroid/os/Message;->what:I

    .line 386
    iput-object v1, v0, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 387
    iget-object p0, p0, Lcom/android/camera/panorama/UvSHPanoEngineer;->mEventHandler:Lcom/android/camera/panorama/UvSHPanoEngineer$EventHandler;

    invoke-virtual {p0, v0}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    :cond_1
    const-string p0, "CAM_UvSHPanoModule"

    const-string v0, "After GetFullImg"

    .line 390
    invoke-static {p0, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    return p0

    :catchall_0
    move-exception p0

    .line 382
    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0
.end method

.method private resetState()V
    .locals 1

    const/4 v0, 0x0

    .line 359
    iput v0, p0, Lcom/android/camera/panorama/UvSHPanoEngineer;->iProcessState:I

    return-void
.end method


# virtual methods
.method public Init(Landroid/content/Context;)V
    .locals 0

    .line 0
    return-void
.end method

.method public Init(Landroid/content/Context;Lcom/android/camera/panorama/IPanoEngineer$PanoListener;IIIIZ)V
    .locals 5

    const-string p5, "Init +"

    const-string p6, "CAM_UvSHPanoModule"

    .line 118
    invoke-static {p6, p5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 119
    iput p3, p0, Lcom/android/camera/panorama/UvSHPanoEngineer;->previewWidthL:I

    .line 121
    iput p3, p0, Lcom/android/camera/panorama/UvSHPanoEngineer;->WidhtStride:I

    .line 122
    iput p4, p0, Lcom/android/camera/panorama/UvSHPanoEngineer;->previewHeightL:I

    .line 123
    iput-boolean p7, p0, Lcom/android/camera/panorama/UvSHPanoEngineer;->mHightQuality:Z

    .line 124
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p3

    const p4, 0x7f050021

    invoke-virtual {p3, p4}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result p3

    iput-boolean p3, p0, Lcom/android/camera/panorama/UvSHPanoEngineer;->mUserSensor:Z

    .line 125
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p3

    const p4, 0x7f050020

    invoke-virtual {p3, p4}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result p3

    iput-boolean p3, p0, Lcom/android/camera/panorama/UvSHPanoEngineer;->mPiexlStride:Z

    .line 127
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string p4, "init width = "

    invoke-virtual {p3, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p4, p0, Lcom/android/camera/panorama/UvSHPanoEngineer;->previewWidthL:I

    invoke-virtual {p3, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p4, " height = "

    invoke-virtual {p3, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p4, p0, Lcom/android/camera/panorama/UvSHPanoEngineer;->previewHeightL:I

    invoke-virtual {p3, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p4, " stride = "

    invoke-virtual {p3, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p4, p0, Lcom/android/camera/panorama/UvSHPanoEngineer;->WidhtStride:I

    invoke-virtual {p3, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p4, " mHightQuality = "

    invoke-virtual {p3, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean p4, p0, Lcom/android/camera/panorama/UvSHPanoEngineer;->mHightQuality:Z

    invoke-virtual {p3, p4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-static {p6, p3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 130
    new-instance p3, Ljava/util/LinkedList;

    invoke-direct {p3}, Ljava/util/LinkedList;-><init>()V

    iput-object p3, p0, Lcom/android/camera/panorama/UvSHPanoEngineer;->yuvCache:Ljava/util/LinkedList;

    .line 131
    new-instance p3, Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 p4, 0x0

    invoke-direct {p3, p4}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    iput-object p3, p0, Lcom/android/camera/panorama/UvSHPanoEngineer;->isProcessing:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 p3, 0x3

    new-array p5, p3, [F

    .line 132
    iput-object p5, p0, Lcom/android/camera/panorama/UvSHPanoEngineer;->orientateDegreeData:[F

    .line 133
    new-instance p5, Lcom/camera/panorama/PanoStitcher;

    check-cast p1, Landroid/app/Activity;

    invoke-direct {p5, p1}, Lcom/camera/panorama/PanoStitcher;-><init>(Landroid/app/Activity;)V

    iput-object p5, p0, Lcom/android/camera/panorama/UvSHPanoEngineer;->mPanoStitcher:Lcom/camera/panorama/PanoStitcher;

    const/4 p1, 0x7

    new-array p1, p1, [I

    .line 135
    iput-object p1, p0, Lcom/android/camera/panorama/UvSHPanoEngineer;->mStrides:[I

    .line 137
    iget-boolean p5, p0, Lcom/android/camera/panorama/UvSHPanoEngineer;->mPiexlStride:Z

    const/4 p7, 0x6

    const/4 v0, 0x5

    const/4 v1, 0x4

    const/4 v2, 0x2

    const/4 v3, 0x1

    if-eqz p5, :cond_0

    .line 138
    iget p5, p0, Lcom/android/camera/panorama/UvSHPanoEngineer;->WidhtStride:I

    aput p5, p1, p4

    aput p5, p1, v3

    aput p5, p1, v2

    aput v3, p1, p3

    aput v2, p1, v1

    aput v2, p1, v0

    aput p4, p1, p7

    goto :goto_0

    .line 146
    :cond_0
    iget p5, p0, Lcom/android/camera/panorama/UvSHPanoEngineer;->WidhtStride:I

    aput p5, p1, p4

    .line 147
    div-int/lit8 v4, p5, 0x2

    aput v4, p1, v3

    .line 148
    div-int/2addr p5, v2

    aput p5, p1, v2

    aput v3, p1, p3

    aput v3, p1, v1

    aput v3, p1, v0

    aput p4, p1, p7

    .line 155
    :goto_0
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 156
    new-instance p3, Lcom/android/camera/panorama/UvSHPanoEngineer$EventHandler;

    invoke-direct {p3, p0, p2, p1}, Lcom/android/camera/panorama/UvSHPanoEngineer$EventHandler;-><init>(Lcom/android/camera/panorama/UvSHPanoEngineer;Lcom/android/camera/panorama/IPanoEngineer$PanoListener;Landroid/os/Looper;)V

    iput-object p3, p0, Lcom/android/camera/panorama/UvSHPanoEngineer;->mEventHandler:Lcom/android/camera/panorama/UvSHPanoEngineer$EventHandler;

    goto :goto_1

    .line 157
    :cond_1
    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object p1

    if-eqz p1, :cond_2

    .line 158
    new-instance p3, Lcom/android/camera/panorama/UvSHPanoEngineer$EventHandler;

    invoke-direct {p3, p0, p2, p1}, Lcom/android/camera/panorama/UvSHPanoEngineer$EventHandler;-><init>(Lcom/android/camera/panorama/UvSHPanoEngineer;Lcom/android/camera/panorama/IPanoEngineer$PanoListener;Landroid/os/Looper;)V

    iput-object p3, p0, Lcom/android/camera/panorama/UvSHPanoEngineer;->mEventHandler:Lcom/android/camera/panorama/UvSHPanoEngineer$EventHandler;

    goto :goto_1

    :cond_2
    const/4 p1, 0x0

    .line 160
    iput-object p1, p0, Lcom/android/camera/panorama/UvSHPanoEngineer;->mEventHandler:Lcom/android/camera/panorama/UvSHPanoEngineer$EventHandler;

    :goto_1
    const-string p0, "Init -"

    .line 162
    invoke-static {p6, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public InitEngineer(III)V
    .locals 15

    move-object v0, p0

    move/from16 v1, p1

    const-string v2, "CAM_UvSHPanoModule"

    const-string v3, "InitEngineer +"

    .line 190
    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v2, 0x1

    .line 193
    iput-boolean v2, v0, Lcom/android/camera/panorama/UvSHPanoEngineer;->IsInit:Z

    const/4 v3, 0x0

    .line 194
    iput-boolean v3, v0, Lcom/android/camera/panorama/UvSHPanoEngineer;->stopManual:Z

    .line 195
    iget-object v4, v0, Lcom/android/camera/panorama/UvSHPanoEngineer;->yuvCache:Ljava/util/LinkedList;

    if-nez v4, :cond_0

    .line 196
    new-instance v4, Ljava/util/LinkedList;

    invoke-direct {v4}, Ljava/util/LinkedList;-><init>()V

    iput-object v4, v0, Lcom/android/camera/panorama/UvSHPanoEngineer;->yuvCache:Ljava/util/LinkedList;

    .line 198
    :cond_0
    iget-object v4, v0, Lcom/android/camera/panorama/UvSHPanoEngineer;->yuvCache:Ljava/util/LinkedList;

    invoke-virtual {v4}, Ljava/util/LinkedList;->clear()V

    .line 200
    iput v3, v0, Lcom/android/camera/panorama/UvSHPanoEngineer;->iProcessState:I

    const/4 v4, 0x0

    .line 201
    iput v4, v0, Lcom/android/camera/panorama/UvSHPanoEngineer;->rotateAxisY:F

    if-eqz v1, :cond_2

    if-ne v2, v1, :cond_1

    goto :goto_0

    :cond_1
    const/16 v4, 0x5a

    move v10, v4

    goto :goto_1

    :cond_2
    :goto_0
    move v10, v3

    :goto_1
    if-eq v2, v1, :cond_4

    const/4 v4, 0x2

    if-ne v4, v1, :cond_3

    goto :goto_2

    :cond_3
    move v4, v3

    goto :goto_3

    :cond_4
    :goto_2
    move v4, v2

    :goto_3
    const-string v5, "CAM_UvSHPanoModule"

    .line 222
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "Before InitStitch H = "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move/from16 v12, p3

    invoke-virtual {v6, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v7, " W = "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move/from16 v11, p2

    invoke-virtual {v6, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v7, " direction = "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "user sensor = "

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, v0, Lcom/android/camera/panorama/UvSHPanoEngineer;->mUserSensor:Z

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v5, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const-string v1, "CAM_UvSHPanoModule"

    .line 223
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Before InitStitch PRIVEW  W = "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v6, v0, Lcom/android/camera/panorama/UvSHPanoEngineer;->previewWidthL:I

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, " H = "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v6, v0, Lcom/android/camera/panorama/UvSHPanoEngineer;->previewHeightL:I

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, " mDirection = "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v1, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 224
    iget-object v1, v0, Lcom/android/camera/panorama/UvSHPanoEngineer;->mShPreviewLock:Ljava/lang/Object;

    monitor-enter v1

    .line 225
    :try_start_0
    iget-object v5, v0, Lcom/android/camera/panorama/UvSHPanoEngineer;->mPanoStitcher:Lcom/camera/panorama/PanoStitcher;

    if-eqz v5, :cond_5

    .line 230
    iget v6, v0, Lcom/android/camera/panorama/UvSHPanoEngineer;->previewWidthL:I

    iget v7, v0, Lcom/android/camera/panorama/UvSHPanoEngineer;->previewHeightL:I

    const/4 v8, 0x1

    iget-object v9, v0, Lcom/android/camera/panorama/UvSHPanoEngineer;->mStrides:[I

    const/4 v13, 0x1

    iget-boolean v14, v0, Lcom/android/camera/panorama/UvSHPanoEngineer;->mUserSensor:Z

    move/from16 v11, p2

    move/from16 v12, p3

    invoke-virtual/range {v5 .. v14}, Lcom/camera/panorama/PanoStitcher;->startStitcher(III[IIIIIZ)Z

    .line 234
    iget-object v5, v0, Lcom/android/camera/panorama/UvSHPanoEngineer;->mPanoStitcher:Lcom/camera/panorama/PanoStitcher;

    invoke-virtual {v5, v4}, Lcom/camera/panorama/PanoStitcher;->setDirection(I)V

    .line 236
    :cond_5
    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 238
    iput v3, v0, Lcom/android/camera/panorama/UvSHPanoEngineer;->iStitchFlag:I

    .line 239
    iget-object v1, v0, Lcom/android/camera/panorama/UvSHPanoEngineer;->isProcessing:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v1, v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 241
    iput v3, v0, Lcom/android/camera/panorama/UvSHPanoEngineer;->inputIndex:I

    .line 242
    iput v3, v0, Lcom/android/camera/panorama/UvSHPanoEngineer;->outputIndex:I

    .line 250
    new-instance v1, Lcom/android/camera/panorama/UvSHPanoEngineer$PanoStitchThread;

    const/4 v2, 0x0

    invoke-direct {v1, p0, v2}, Lcom/android/camera/panorama/UvSHPanoEngineer$PanoStitchThread;-><init>(Lcom/android/camera/panorama/UvSHPanoEngineer;Lcom/android/camera/panorama/UvSHPanoEngineer$1;)V

    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    .line 251
    iget-object v0, v0, Lcom/android/camera/panorama/UvSHPanoEngineer;->mCallback:Lcom/android/camera/panorama/IPanoEventCallback;

    if-eqz v0, :cond_6

    .line 252
    invoke-interface {v0}, Lcom/android/camera/panorama/IPanoEventCallback;->onPanoStarted()V

    :cond_6
    const-string v0, "CAM_UvSHPanoModule"

    const-string v1, "InitEngineer -"

    .line 254
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :catchall_0
    move-exception v0

    .line 236
    :try_start_1
    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method

.method public IsInited()Z
    .locals 0

    .line 179
    iget-boolean p0, p0, Lcom/android/camera/panorama/UvSHPanoEngineer;->IsInit:Z

    return p0
.end method

.method public Process([BI)I
    .locals 7

    .line 271
    iget p2, p0, Lcom/android/camera/panorama/UvSHPanoEngineer;->previewHeightL:I

    if-eqz p2, :cond_0

    iget p2, p0, Lcom/android/camera/panorama/UvSHPanoEngineer;->previewWidthL:I

    if-nez p2, :cond_1

    :cond_0
    const/16 p2, 0xa20

    .line 272
    iput p2, p0, Lcom/android/camera/panorama/UvSHPanoEngineer;->previewHeightL:I

    const/16 p2, 0x798

    .line 273
    iput p2, p0, Lcom/android/camera/panorama/UvSHPanoEngineer;->previewWidthL:I

    .line 275
    :cond_1
    iget-object p2, p0, Lcom/android/camera/panorama/UvSHPanoEngineer;->isProcessing:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {p2}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result p2

    const/4 v0, 0x1

    if-eqz p2, :cond_5

    .line 281
    iget-boolean p2, p0, Lcom/android/camera/panorama/UvSHPanoEngineer;->stopManual:Z

    const/4 v1, 0x2

    if-eqz p2, :cond_2

    .line 282
    iput v1, p0, Lcom/android/camera/panorama/UvSHPanoEngineer;->iStitchFlag:I

    .line 285
    :cond_2
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Befor process height "

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/android/camera/panorama/UvSHPanoEngineer;->previewHeightL:I

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, "width = "

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/android/camera/panorama/UvSHPanoEngineer;->previewWidthL:I

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " iStitchFlag = "

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/android/camera/panorama/UvSHPanoEngineer;->iStitchFlag:I

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " inputIndex = "

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/android/camera/panorama/UvSHPanoEngineer;->inputIndex:I

    add-int/lit8 v3, v2, 0x1

    iput v3, p0, Lcom/android/camera/panorama/UvSHPanoEngineer;->inputIndex:I

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    const-string v2, "CAM_UvSHPanoModule"

    invoke-static {v2, p2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 300
    iget-object p2, p0, Lcom/android/camera/panorama/UvSHPanoEngineer;->mPanoStitcher:Lcom/camera/panorama/PanoStitcher;

    if-eqz p2, :cond_3

    iget-object p2, p0, Lcom/android/camera/panorama/UvSHPanoEngineer;->yuvCache:Ljava/util/LinkedList;

    invoke-virtual {p2}, Ljava/util/LinkedList;->size()I

    move-result p2

    if-gt p2, v1, :cond_3

    .line 301
    iget-object p2, p0, Lcom/android/camera/panorama/UvSHPanoEngineer;->yuvCache:Ljava/util/LinkedList;

    iget-object v3, p0, Lcom/android/camera/panorama/UvSHPanoEngineer;->mPanoStitcher:Lcom/camera/panorama/PanoStitcher;

    iget v4, p0, Lcom/android/camera/panorama/UvSHPanoEngineer;->previewWidthL:I

    iget v5, p0, Lcom/android/camera/panorama/UvSHPanoEngineer;->previewHeightL:I

    iget v6, p0, Lcom/android/camera/panorama/UvSHPanoEngineer;->iStitchFlag:I

    invoke-virtual {v3, p1, v4, v5, v6}, Lcom/camera/panorama/PanoStitcher;->assembleYuvObject([BIII)Lcom/camera/panorama/YuvObject;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/util/LinkedList;->addLast(Ljava/lang/Object;)V

    :cond_3
    const-string p1, "After process"

    .line 304
    invoke-static {v2, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 305
    iget p1, p0, Lcom/android/camera/panorama/UvSHPanoEngineer;->iStitchFlag:I

    if-nez p1, :cond_4

    .line 306
    iput v0, p0, Lcom/android/camera/panorama/UvSHPanoEngineer;->iStitchFlag:I

    .line 308
    :cond_4
    iget p1, p0, Lcom/android/camera/panorama/UvSHPanoEngineer;->iStitchFlag:I

    if-ne p1, v1, :cond_5

    .line 309
    iget-object p0, p0, Lcom/android/camera/panorama/UvSHPanoEngineer;->isProcessing:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    :cond_5
    return v0
.end method

.method public UnInit()V
    .locals 2

    const-string v0, "unInit +"

    const-string v1, "CAM_UvSHPanoModule"

    .line 166
    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 167
    iget-object v0, p0, Lcom/android/camera/panorama/UvSHPanoEngineer;->mPanoStitcher:Lcom/camera/panorama/PanoStitcher;

    if-eqz v0, :cond_0

    .line 168
    invoke-virtual {v0}, Lcom/camera/panorama/PanoStitcher;->release()V

    :cond_0
    const/4 v0, 0x0

    .line 170
    iput-object v0, p0, Lcom/android/camera/panorama/UvSHPanoEngineer;->mPanoStitcher:Lcom/camera/panorama/PanoStitcher;

    .line 171
    iget-object p0, p0, Lcom/android/camera/panorama/UvSHPanoEngineer;->yuvCache:Ljava/util/LinkedList;

    if-eqz p0, :cond_1

    .line 172
    invoke-virtual {p0}, Ljava/util/LinkedList;->clear()V

    :cond_1
    const-string p0, "unInit -"

    .line 175
    invoke-static {v1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public UnitEngineer()V
    .locals 2

    const-string v0, "UnitEngineer +"

    const-string v1, "CAM_UvSHPanoModule"

    .line 258
    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 259
    invoke-direct {p0}, Lcom/android/camera/panorama/UvSHPanoEngineer;->resetState()V

    const/4 v0, 0x0

    .line 260
    iput-boolean v0, p0, Lcom/android/camera/panorama/UvSHPanoEngineer;->IsInit:Z

    const-string p0, "unitEngineer -"

    .line 261
    invoke-static {v1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public getProcessSta()Z
    .locals 0

    .line 0
    const/4 p0, 0x0

    return p0
.end method

.method public isProcessing()Z
    .locals 0

    .line 363
    iget-object p0, p0, Lcom/android/camera/panorama/UvSHPanoEngineer;->isProcessing:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {p0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result p0

    return p0
.end method

.method public onPause()V
    .locals 1

    const-string p0, "Onpause +"

    const-string v0, "CAM_UvSHPanoModule"

    .line 338
    invoke-static {v0, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const-string p0, "Onpause -"

    .line 345
    invoke-static {v0, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public onResume()V
    .locals 1

    const-string p0, "onResume +"

    const-string v0, "CAM_UvSHPanoModule"

    .line 327
    invoke-static {v0, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const-string p0, "onResume -"

    .line 334
    invoke-static {v0, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public setCameraId(I)V
    .locals 1

    const/4 v0, 0x6

    if-nez p1, :cond_0

    .line 184
    iget-object p0, p0, Lcom/android/camera/panorama/UvSHPanoEngineer;->mStrides:[I

    const/4 p1, 0x0

    aput p1, p0, v0

    goto :goto_0

    .line 186
    :cond_0
    iget-object p0, p0, Lcom/android/camera/panorama/UvSHPanoEngineer;->mStrides:[I

    const/4 p1, 0x1

    aput p1, p0, v0

    :goto_0
    return-void
.end method

.method public setOnPanoActionCallback(Lcom/android/camera/panorama/IPanoEventCallback;)V
    .locals 0

    .line 349
    iput-object p1, p0, Lcom/android/camera/panorama/UvSHPanoEngineer;->mCallback:Lcom/android/camera/panorama/IPanoEventCallback;

    return-void
.end method

.method public setPreviewStride([I)V
    .locals 0

    .line 353
    iput-object p1, p0, Lcom/android/camera/panorama/UvSHPanoEngineer;->mStrides:[I

    return-void
.end method

.method public stopProcess(I)V
    .locals 2

    .line 316
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "stopProcess  + stop = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "CAM_UvSHPanoModule"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v0, 0x1

    if-ne v0, p1, :cond_0

    .line 317
    invoke-virtual {p0}, Lcom/android/camera/panorama/UvSHPanoEngineer;->isProcessing()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 318
    invoke-direct {p0}, Lcom/android/camera/panorama/UvSHPanoEngineer;->getResultImage()Z

    .line 320
    :cond_0
    iput-boolean v0, p0, Lcom/android/camera/panorama/UvSHPanoEngineer;->stopManual:Z

    const/4 p1, 0x2

    .line 321
    iput p1, p0, Lcom/android/camera/panorama/UvSHPanoEngineer;->iStitchFlag:I

    .line 322
    iget-object p0, p0, Lcom/android/camera/panorama/UvSHPanoEngineer;->isProcessing:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    const-string p0, "stopProcess -"

    .line 323
    invoke-static {v1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method
