.class public Lcom/android/camera/panorama/UvPanoNativeEngineer;
.super Ljava/lang/Object;
.source "UvPanoNativeEngineer.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/camera/panorama/UvPanoNativeEngineer$EventHandler;
    }
.end annotation


# static fields
.field private static final MSG_DATA_PROCESS:I = 0x1

.field private static final TAG:Ljava/lang/String; = "UvPanoNativeEngineer"


# instance fields
.field private mEventHandler:Lcom/android/camera/panorama/UvPanoNativeEngineer$EventHandler;

.field private mIntActive:Z

.field private mIsEngeerActive:Z

.field private mPanoProcess:Z

.field private mProcessStop:I

.field private objLocked:Ljava/lang/Object;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    :try_start_0
    const-string v0, "jni_pano_engineer"

    .line 48
    invoke-static {v0}, Ljava/lang/System;->loadLibrary(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/UnsatisfiedLinkError; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    const-string v1, "UvPanoNativeEngineer"

    const-string v2, "load lib fail"

    .line 50
    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 51
    invoke-virtual {v0}, Ljava/lang/UnsatisfiedLinkError;->printStackTrace()V

    :goto_0
    return-void
.end method

.method public constructor <init>(Lcom/android/camera/panorama/IPanoEngineer$PanoListener;)V
    .locals 2

    .line 112
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 39
    iput-boolean v0, p0, Lcom/android/camera/panorama/UvPanoNativeEngineer;->mIsEngeerActive:Z

    .line 40
    iput-boolean v0, p0, Lcom/android/camera/panorama/UvPanoNativeEngineer;->mIntActive:Z

    .line 41
    iput-boolean v0, p0, Lcom/android/camera/panorama/UvPanoNativeEngineer;->mPanoProcess:Z

    .line 42
    new-instance v1, Ljava/lang/Object;

    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    iput-object v1, p0, Lcom/android/camera/panorama/UvPanoNativeEngineer;->objLocked:Ljava/lang/Object;

    const/4 v1, 0x0

    .line 43
    iput-object v1, p0, Lcom/android/camera/panorama/UvPanoNativeEngineer;->mEventHandler:Lcom/android/camera/panorama/UvPanoNativeEngineer$EventHandler;

    .line 45
    iput v0, p0, Lcom/android/camera/panorama/UvPanoNativeEngineer;->mProcessStop:I

    .line 114
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 115
    new-instance v1, Lcom/android/camera/panorama/UvPanoNativeEngineer$EventHandler;

    invoke-direct {v1, p0, p1, v0}, Lcom/android/camera/panorama/UvPanoNativeEngineer$EventHandler;-><init>(Lcom/android/camera/panorama/UvPanoNativeEngineer;Lcom/android/camera/panorama/IPanoEngineer$PanoListener;Landroid/os/Looper;)V

    iput-object v1, p0, Lcom/android/camera/panorama/UvPanoNativeEngineer;->mEventHandler:Lcom/android/camera/panorama/UvPanoNativeEngineer$EventHandler;

    goto :goto_0

    .line 117
    :cond_0
    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 118
    new-instance v1, Lcom/android/camera/panorama/UvPanoNativeEngineer$EventHandler;

    invoke-direct {v1, p0, p1, v0}, Lcom/android/camera/panorama/UvPanoNativeEngineer$EventHandler;-><init>(Lcom/android/camera/panorama/UvPanoNativeEngineer;Lcom/android/camera/panorama/IPanoEngineer$PanoListener;Landroid/os/Looper;)V

    iput-object v1, p0, Lcom/android/camera/panorama/UvPanoNativeEngineer;->mEventHandler:Lcom/android/camera/panorama/UvPanoNativeEngineer$EventHandler;

    goto :goto_0

    .line 121
    :cond_1
    iput-object v1, p0, Lcom/android/camera/panorama/UvPanoNativeEngineer;->mEventHandler:Lcom/android/camera/panorama/UvPanoNativeEngineer$EventHandler;

    :goto_0
    return-void
.end method

.method private native PANO_InitEngineer(I)I
.end method

.method private native PANO_InitEx(IIII)I
.end method

.method private native PANO_ProcessData([BI)I
.end method

.method private native PANO_ProcessUvData([B[BI)I
.end method

.method private native PANO_StopProcessData([BI)I
.end method

.method private native PANO_UninitEngineer()I
.end method

.method private native PANO_UninitEx()I
.end method

.method static synthetic access$000(Lcom/android/camera/panorama/UvPanoNativeEngineer;)Ljava/lang/Object;
    .locals 0

    .line 36
    iget-object p0, p0, Lcom/android/camera/panorama/UvPanoNativeEngineer;->objLocked:Ljava/lang/Object;

    return-object p0
.end method


# virtual methods
.method public Init(IIII)V
    .locals 1

    const/4 v0, 0x0

    .line 57
    iput-boolean v0, p0, Lcom/android/camera/panorama/UvPanoNativeEngineer;->mPanoProcess:Z

    .line 58
    iget-object v0, p0, Lcom/android/camera/panorama/UvPanoNativeEngineer;->objLocked:Ljava/lang/Object;

    monitor-enter v0

    .line 59
    :try_start_0
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/android/camera/panorama/UvPanoNativeEngineer;->PANO_InitEx(IIII)I

    move-result p1

    const/4 p2, 0x1

    if-ne p2, p1, :cond_0

    const-string p1, "UvPanoNativeEngineer"

    const-string p3, "pano native init ok"

    .line 61
    invoke-static {p1, p3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 62
    iput-boolean p2, p0, Lcom/android/camera/panorama/UvPanoNativeEngineer;->mIntActive:Z

    .line 64
    :cond_0
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method

.method public InitEngineer(I)V
    .locals 4

    const/4 v0, 0x0

    .line 127
    iput v0, p0, Lcom/android/camera/panorama/UvPanoNativeEngineer;->mProcessStop:I

    .line 128
    iput-boolean v0, p0, Lcom/android/camera/panorama/UvPanoNativeEngineer;->mPanoProcess:Z

    .line 129
    iget-object v0, p0, Lcom/android/camera/panorama/UvPanoNativeEngineer;->objLocked:Ljava/lang/Object;

    monitor-enter v0

    .line 130
    :try_start_0
    invoke-direct {p0, p1}, Lcom/android/camera/panorama/UvPanoNativeEngineer;->PANO_InitEngineer(I)I

    move-result p1

    const-string v1, "UvPanoNativeEngineer"

    .line 131
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "InitEngineer = "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v1, 0x1

    if-ne v1, p1, :cond_0

    .line 133
    iput-boolean v1, p0, Lcom/android/camera/panorama/UvPanoNativeEngineer;->mIsEngeerActive:Z

    .line 135
    :cond_0
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method

.method public IsInited()Z
    .locals 0

    .line 77
    iget-boolean p0, p0, Lcom/android/camera/panorama/UvPanoNativeEngineer;->mIsEngeerActive:Z

    return p0
.end method

.method public PanoProcess([BI)I
    .locals 4

    .line 150
    iget-object v0, p0, Lcom/android/camera/panorama/UvPanoNativeEngineer;->objLocked:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    const-string v1, "UvPanoNativeEngineer"

    .line 151
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "PanoProcess mIntActive: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v3, p0, Lcom/android/camera/panorama/UvPanoNativeEngineer;->mIntActive:Z

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v3, " mIsEngeerActive "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v3, p0, Lcom/android/camera/panorama/UvPanoNativeEngineer;->mIsEngeerActive:Z

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 152
    iget-boolean v1, p0, Lcom/android/camera/panorama/UvPanoNativeEngineer;->mIntActive:Z

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    iget-boolean v1, p0, Lcom/android/camera/panorama/UvPanoNativeEngineer;->mIsEngeerActive:Z

    if-eqz v1, :cond_0

    if-eqz p1, :cond_0

    const/4 v1, 0x1

    .line 153
    iput-boolean v1, p0, Lcom/android/camera/panorama/UvPanoNativeEngineer;->mPanoProcess:Z

    .line 154
    invoke-direct {p0, p1, p2}, Lcom/android/camera/panorama/UvPanoNativeEngineer;->PANO_ProcessData([BI)I

    move-result p1

    .line 155
    iput-boolean v2, p0, Lcom/android/camera/panorama/UvPanoNativeEngineer;->mPanoProcess:Z

    move v2, p1

    .line 157
    :cond_0
    monitor-exit v0

    return v2

    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method

.method public PanoProcessStop(I)I
    .locals 3

    .line 175
    iget-object v0, p0, Lcom/android/camera/panorama/UvPanoNativeEngineer;->objLocked:Ljava/lang/Object;

    monitor-enter v0

    .line 176
    :try_start_0
    iget-boolean v1, p0, Lcom/android/camera/panorama/UvPanoNativeEngineer;->mIntActive:Z

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    iget-boolean v1, p0, Lcom/android/camera/panorama/UvPanoNativeEngineer;->mIsEngeerActive:Z

    if-eqz v1, :cond_0

    const/4 v1, 0x1

    .line 177
    iput-boolean v1, p0, Lcom/android/camera/panorama/UvPanoNativeEngineer;->mPanoProcess:Z

    const/4 v1, 0x0

    .line 179
    invoke-direct {p0, v1, p1}, Lcom/android/camera/panorama/UvPanoNativeEngineer;->PANO_StopProcessData([BI)I

    move-result p1

    .line 180
    iput-boolean v2, p0, Lcom/android/camera/panorama/UvPanoNativeEngineer;->mPanoProcess:Z

    move v2, p1

    .line 182
    :cond_0
    monitor-exit v0

    return v2

    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method

.method public PanoProcessUvData([B[BI)I
    .locals 3

    .line 163
    iget-object v0, p0, Lcom/android/camera/panorama/UvPanoNativeEngineer;->objLocked:Ljava/lang/Object;

    monitor-enter v0

    .line 164
    :try_start_0
    iget-boolean v1, p0, Lcom/android/camera/panorama/UvPanoNativeEngineer;->mIntActive:Z

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    iget-boolean v1, p0, Lcom/android/camera/panorama/UvPanoNativeEngineer;->mIsEngeerActive:Z

    if-eqz v1, :cond_0

    if-eqz p1, :cond_0

    if-eqz p2, :cond_0

    const/4 v1, 0x1

    .line 165
    iput-boolean v1, p0, Lcom/android/camera/panorama/UvPanoNativeEngineer;->mPanoProcess:Z

    .line 166
    invoke-direct {p0, p1, p2, p3}, Lcom/android/camera/panorama/UvPanoNativeEngineer;->PANO_ProcessUvData([B[BI)I

    move-result p1

    .line 167
    iput-boolean v2, p0, Lcom/android/camera/panorama/UvPanoNativeEngineer;->mPanoProcess:Z

    move v2, p1

    .line 169
    :cond_0
    monitor-exit v0

    return v2

    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method

.method public StartPanoProcess(I)V
    .locals 0

    .line 213
    iput p1, p0, Lcom/android/camera/panorama/UvPanoNativeEngineer;->mProcessStop:I

    return-void
.end method

.method public UnInit()V
    .locals 2

    .line 69
    iget-object v0, p0, Lcom/android/camera/panorama/UvPanoNativeEngineer;->objLocked:Ljava/lang/Object;

    monitor-enter v0

    const/4 v1, 0x0

    .line 70
    :try_start_0
    iput-boolean v1, p0, Lcom/android/camera/panorama/UvPanoNativeEngineer;->mIntActive:Z

    .line 71
    invoke-direct {p0}, Lcom/android/camera/panorama/UvPanoNativeEngineer;->PANO_UninitEx()I

    const/4 v1, 0x0

    .line 72
    iput-object v1, p0, Lcom/android/camera/panorama/UvPanoNativeEngineer;->mEventHandler:Lcom/android/camera/panorama/UvPanoNativeEngineer$EventHandler;

    .line 73
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method

.method public UnitEngineer()V
    .locals 4

    const/4 v0, 0x0

    .line 140
    iput v0, p0, Lcom/android/camera/panorama/UvPanoNativeEngineer;->mProcessStop:I

    .line 141
    iget-object v1, p0, Lcom/android/camera/panorama/UvPanoNativeEngineer;->objLocked:Ljava/lang/Object;

    monitor-enter v1

    .line 142
    :try_start_0
    iput-boolean v0, p0, Lcom/android/camera/panorama/UvPanoNativeEngineer;->mIsEngeerActive:Z

    .line 143
    invoke-direct {p0}, Lcom/android/camera/panorama/UvPanoNativeEngineer;->PANO_UninitEngineer()I

    move-result p0

    const-string v0, "UvPanoNativeEngineer"

    .line 144
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "UnitEngineer = "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 145
    monitor-exit v1

    return-void

    :catchall_0
    move-exception p0

    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method

.method public callbackData([BIIIIIIIIIII)V
    .locals 0

    const-string p0, "UvPanoNativeEngineer"

    const-string p1, "callbackData process"

    .line 83
    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public callbackObjectData(ILcom/android/camera/panorama/UvPanoProcessResult;)V
    .locals 2

    .line 88
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "callbackObjectData what = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "UvPanoNativeEngineer"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v0, 0x0

    .line 89
    iput-boolean v0, p0, Lcom/android/camera/panorama/UvPanoNativeEngineer;->mPanoProcess:Z

    .line 91
    new-instance v0, Landroid/os/Message;

    invoke-direct {v0}, Landroid/os/Message;-><init>()V

    .line 92
    iput p1, v0, Landroid/os/Message;->what:I

    .line 93
    iput-object p2, v0, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 94
    iget-object p0, p0, Lcom/android/camera/panorama/UvPanoNativeEngineer;->mEventHandler:Lcom/android/camera/panorama/UvPanoNativeEngineer$EventHandler;

    invoke-virtual {p0, v0}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    return-void
.end method

.method public getPanoProcessSta()Z
    .locals 0

    .line 217
    iget-boolean p0, p0, Lcom/android/camera/panorama/UvPanoNativeEngineer;->mPanoProcess:Z

    return p0
.end method

.method public setPanoProcess(Z)V
    .locals 0

    .line 221
    iput-boolean p1, p0, Lcom/android/camera/panorama/UvPanoNativeEngineer;->mPanoProcess:Z

    return-void
.end method
