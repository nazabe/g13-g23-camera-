.class public Lcom/android/camera/imageprocessor/ZSLQueue;
.super Ljava/lang/Object;
.source "ZSLQueue.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/camera/imageprocessor/ZSLQueue$ImageItem;
    }
.end annotation


# static fields
.field private static final DEBUG_QUEUE:Z = true

.field private static final TAG:Ljava/lang/String; = "CAM_ZSLQueue"


# instance fields
.field private mBuffer:[Lcom/android/camera/imageprocessor/ZSLQueue$ImageItem;

.field private mCircularBufferSize:I

.field private mImageHead:I

.field private mLock:Ljava/lang/Object;

.field private mMetaHead:I

.field private mModule:Lcom/android/camera/CaptureModule;


# direct methods
.method public constructor <init>(Lcom/android/camera/CaptureModule;)V
    .locals 2

    .line 54
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 49
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/android/camera/imageprocessor/ZSLQueue;->mLock:Ljava/lang/Object;

    .line 55
    invoke-static {}, Lcom/android/camera/util/PersistUtil;->getCircularBufferSize()I

    move-result v0

    iput v0, p0, Lcom/android/camera/imageprocessor/ZSLQueue;->mCircularBufferSize:I

    .line 56
    iget-object v0, p0, Lcom/android/camera/imageprocessor/ZSLQueue;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 57
    :try_start_0
    iget v1, p0, Lcom/android/camera/imageprocessor/ZSLQueue;->mCircularBufferSize:I

    new-array v1, v1, [Lcom/android/camera/imageprocessor/ZSLQueue$ImageItem;

    iput-object v1, p0, Lcom/android/camera/imageprocessor/ZSLQueue;->mBuffer:[Lcom/android/camera/imageprocessor/ZSLQueue$ImageItem;

    const/4 v1, 0x0

    .line 58
    iput v1, p0, Lcom/android/camera/imageprocessor/ZSLQueue;->mImageHead:I

    .line 59
    iput v1, p0, Lcom/android/camera/imageprocessor/ZSLQueue;->mMetaHead:I

    .line 60
    iput-object p1, p0, Lcom/android/camera/imageprocessor/ZSLQueue;->mModule:Lcom/android/camera/CaptureModule;

    .line 61
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method

.method private checkImageRequirement(Landroid/hardware/camera2/TotalCaptureResult;)Z
    .locals 3

    .line 209
    sget-object p0, Landroid/hardware/camera2/CaptureResult;->LENS_STATE:Landroid/hardware/camera2/CaptureResult$Key;

    invoke-virtual {p1, p0}, Landroid/hardware/camera2/TotalCaptureResult;->get(Landroid/hardware/camera2/CaptureResult$Key;)Ljava/lang/Object;

    move-result-object p0

    const/4 v0, 0x0

    const/4 v1, 0x1

    if-eqz p0, :cond_0

    sget-object p0, Landroid/hardware/camera2/CaptureResult;->LENS_STATE:Landroid/hardware/camera2/CaptureResult$Key;

    .line 210
    invoke-virtual {p1, p0}, Landroid/hardware/camera2/TotalCaptureResult;->get(Landroid/hardware/camera2/CaptureResult$Key;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    if-eq p0, v1, :cond_2

    :cond_0
    sget-object p0, Landroid/hardware/camera2/CaptureResult;->CONTROL_AE_STATE:Landroid/hardware/camera2/CaptureResult$Key;

    .line 212
    invoke-virtual {p1, p0}, Landroid/hardware/camera2/TotalCaptureResult;->get(Landroid/hardware/camera2/CaptureResult$Key;)Ljava/lang/Object;

    move-result-object p0

    if-eqz p0, :cond_1

    sget-object p0, Landroid/hardware/camera2/CaptureResult;->CONTROL_AE_STATE:Landroid/hardware/camera2/CaptureResult$Key;

    .line 213
    invoke-virtual {p1, p0}, Landroid/hardware/camera2/TotalCaptureResult;->get(Landroid/hardware/camera2/CaptureResult$Key;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    if-eq p0, v1, :cond_2

    sget-object p0, Landroid/hardware/camera2/CaptureResult;->CONTROL_AE_STATE:Landroid/hardware/camera2/CaptureResult$Key;

    .line 214
    invoke-virtual {p1, p0}, Landroid/hardware/camera2/TotalCaptureResult;->get(Landroid/hardware/camera2/CaptureResult$Key;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    const/4 v2, 0x5

    if-eq p0, v2, :cond_2

    :cond_1
    sget-object p0, Landroid/hardware/camera2/CaptureResult;->CONTROL_AF_STATE:Landroid/hardware/camera2/CaptureResult$Key;

    .line 216
    invoke-virtual {p1, p0}, Landroid/hardware/camera2/TotalCaptureResult;->get(Landroid/hardware/camera2/CaptureResult$Key;)Ljava/lang/Object;

    move-result-object p0

    if-eqz p0, :cond_3

    sget-object p0, Landroid/hardware/camera2/CaptureResult;->CONTROL_AF_STATE:Landroid/hardware/camera2/CaptureResult$Key;

    .line 217
    invoke-virtual {p1, p0}, Landroid/hardware/camera2/TotalCaptureResult;->get(Landroid/hardware/camera2/CaptureResult$Key;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    const/4 v2, 0x3

    if-eq p0, v2, :cond_2

    sget-object p0, Landroid/hardware/camera2/CaptureResult;->CONTROL_AF_STATE:Landroid/hardware/camera2/CaptureResult$Key;

    .line 218
    invoke-virtual {p1, p0}, Landroid/hardware/camera2/TotalCaptureResult;->get(Landroid/hardware/camera2/CaptureResult$Key;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    if-ne p0, v1, :cond_3

    :cond_2
    return v0

    .line 222
    :cond_3
    sget-object p0, Landroid/hardware/camera2/CaptureResult;->CONTROL_AE_STATE:Landroid/hardware/camera2/CaptureResult$Key;

    invoke-virtual {p1, p0}, Landroid/hardware/camera2/TotalCaptureResult;->get(Landroid/hardware/camera2/CaptureResult$Key;)Ljava/lang/Object;

    move-result-object p0

    if-eqz p0, :cond_4

    sget-object p0, Landroid/hardware/camera2/CaptureResult;->FLASH_MODE:Landroid/hardware/camera2/CaptureResult$Key;

    .line 223
    invoke-virtual {p1, p0}, Landroid/hardware/camera2/TotalCaptureResult;->get(Landroid/hardware/camera2/CaptureResult$Key;)Ljava/lang/Object;

    move-result-object p0

    if-eqz p0, :cond_4

    sget-object p0, Landroid/hardware/camera2/CaptureResult;->CONTROL_AE_STATE:Landroid/hardware/camera2/CaptureResult$Key;

    .line 224
    invoke-virtual {p1, p0}, Landroid/hardware/camera2/TotalCaptureResult;->get(Landroid/hardware/camera2/CaptureResult$Key;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    const/4 v2, 0x4

    if-ne p0, v2, :cond_4

    sget-object p0, Landroid/hardware/camera2/CaptureResult;->FLASH_MODE:Landroid/hardware/camera2/CaptureResult$Key;

    .line 225
    invoke-virtual {p1, p0}, Landroid/hardware/camera2/TotalCaptureResult;->get(Landroid/hardware/camera2/CaptureResult$Key;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    if-eqz p0, :cond_4

    return v1

    .line 229
    :cond_4
    sget-object p0, Landroid/hardware/camera2/CaptureResult;->CONTROL_AWB_STATE:Landroid/hardware/camera2/CaptureResult$Key;

    invoke-virtual {p1, p0}, Landroid/hardware/camera2/TotalCaptureResult;->get(Landroid/hardware/camera2/CaptureResult$Key;)Ljava/lang/Object;

    move-result-object p0

    if-eqz p0, :cond_5

    sget-object p0, Landroid/hardware/camera2/CaptureResult;->CONTROL_AWB_STATE:Landroid/hardware/camera2/CaptureResult$Key;

    .line 230
    invoke-virtual {p1, p0}, Landroid/hardware/camera2/TotalCaptureResult;->get(Landroid/hardware/camera2/CaptureResult$Key;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    if-ne p0, v1, :cond_5

    return v0

    :cond_5
    return v1
.end method

.method private findImage(JI)I
    .locals 3

    move v0, p3

    .line 79
    :cond_0
    iget-object v1, p0, Lcom/android/camera/imageprocessor/ZSLQueue;->mBuffer:[Lcom/android/camera/imageprocessor/ZSLQueue$ImageItem;

    aget-object v1, v1, v0

    if-eqz v1, :cond_1

    invoke-virtual {v1}, Lcom/android/camera/imageprocessor/ZSLQueue$ImageItem;->getImage()Landroid/media/Image;

    move-result-object v1

    if-eqz v1, :cond_1

    iget-object v1, p0, Lcom/android/camera/imageprocessor/ZSLQueue;->mBuffer:[Lcom/android/camera/imageprocessor/ZSLQueue$ImageItem;

    aget-object v1, v1, v0

    .line 80
    invoke-virtual {v1}, Lcom/android/camera/imageprocessor/ZSLQueue$ImageItem;->getImage()Landroid/media/Image;

    move-result-object v1

    invoke-virtual {v1}, Landroid/media/Image;->getTimestamp()J

    move-result-wide v1

    cmp-long v1, v1, p1

    if-nez v1, :cond_1

    return v0

    :cond_1
    add-int/lit8 v0, v0, 0x1

    .line 83
    iget-object v1, p0, Lcom/android/camera/imageprocessor/ZSLQueue;->mBuffer:[Lcom/android/camera/imageprocessor/ZSLQueue$ImageItem;

    array-length v1, v1

    rem-int/2addr v0, v1

    if-ne v0, p3, :cond_0

    const/4 p0, -0x1

    return p0
.end method

.method private findMeta(JI)I
    .locals 3

    move v0, p3

    .line 67
    :cond_0
    iget-object v1, p0, Lcom/android/camera/imageprocessor/ZSLQueue;->mBuffer:[Lcom/android/camera/imageprocessor/ZSLQueue$ImageItem;

    aget-object v1, v1, v0

    if-eqz v1, :cond_1

    invoke-virtual {v1}, Lcom/android/camera/imageprocessor/ZSLQueue$ImageItem;->getMetadata()Landroid/hardware/camera2/TotalCaptureResult;

    move-result-object v1

    if-eqz v1, :cond_1

    iget-object v1, p0, Lcom/android/camera/imageprocessor/ZSLQueue;->mBuffer:[Lcom/android/camera/imageprocessor/ZSLQueue$ImageItem;

    aget-object v1, v1, v0

    .line 68
    invoke-virtual {v1}, Lcom/android/camera/imageprocessor/ZSLQueue$ImageItem;->getMetadata()Landroid/hardware/camera2/TotalCaptureResult;

    move-result-object v1

    sget-object v2, Landroid/hardware/camera2/CaptureResult;->SENSOR_TIMESTAMP:Landroid/hardware/camera2/CaptureResult$Key;

    invoke-virtual {v1, v2}, Landroid/hardware/camera2/TotalCaptureResult;->get(Landroid/hardware/camera2/CaptureResult$Key;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Long;

    invoke-virtual {v1}, Ljava/lang/Long;->longValue()J

    move-result-wide v1

    cmp-long v1, v1, p1

    if-nez v1, :cond_1

    return v0

    :cond_1
    add-int/lit8 v0, v0, 0x1

    .line 71
    iget-object v1, p0, Lcom/android/camera/imageprocessor/ZSLQueue;->mBuffer:[Lcom/android/camera/imageprocessor/ZSLQueue$ImageItem;

    array-length v1, v1

    rem-int/2addr v0, v1

    if-ne v0, p3, :cond_0

    const/4 p0, -0x1

    return p0
.end method


# virtual methods
.method public add(Landroid/hardware/camera2/TotalCaptureResult;)V
    .locals 6

    .line 129
    iget-object v0, p0, Lcom/android/camera/imageprocessor/ZSLQueue;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 130
    :try_start_0
    iget-object v1, p0, Lcom/android/camera/imageprocessor/ZSLQueue;->mBuffer:[Lcom/android/camera/imageprocessor/ZSLQueue$ImageItem;

    if-nez v1, :cond_0

    .line 131
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    .line 134
    :cond_0
    :try_start_1
    sget-object v1, Landroid/hardware/camera2/CaptureResult;->SENSOR_TIMESTAMP:Landroid/hardware/camera2/CaptureResult$Key;

    invoke-virtual {p1, v1}, Landroid/hardware/camera2/TotalCaptureResult;->get(Landroid/hardware/camera2/CaptureResult$Key;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Long;

    invoke-virtual {v1}, Ljava/lang/Long;->longValue()J

    move-result-wide v1
    :try_end_1
    .catch Ljava/lang/IllegalStateException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    const-wide/16 v3, -0x1

    cmp-long v3, v1, v3

    if-nez v3, :cond_1

    .line 140
    :try_start_2
    monitor-exit v0

    return-void

    .line 142
    :cond_1
    iget-object v3, p0, Lcom/android/camera/imageprocessor/ZSLQueue;->mBuffer:[Lcom/android/camera/imageprocessor/ZSLQueue$ImageItem;

    iget v4, p0, Lcom/android/camera/imageprocessor/ZSLQueue;->mMetaHead:I

    aget-object v5, v3, v4

    if-nez v5, :cond_2

    .line 143
    new-instance v5, Lcom/android/camera/imageprocessor/ZSLQueue$ImageItem;

    invoke-direct {v5}, Lcom/android/camera/imageprocessor/ZSLQueue$ImageItem;-><init>()V

    aput-object v5, v3, v4

    goto :goto_0

    .line 145
    :cond_2
    invoke-virtual {v5}, Lcom/android/camera/imageprocessor/ZSLQueue$ImageItem;->closeMeta()V

    .line 147
    :goto_0
    iget-object v3, p0, Lcom/android/camera/imageprocessor/ZSLQueue;->mBuffer:[Lcom/android/camera/imageprocessor/ZSLQueue$ImageItem;

    iget v4, p0, Lcom/android/camera/imageprocessor/ZSLQueue;->mMetaHead:I

    aget-object v3, v3, v4

    invoke-virtual {v3}, Lcom/android/camera/imageprocessor/ZSLQueue$ImageItem;->getImage()Landroid/media/Image;

    move-result-object v3

    if-eqz v3, :cond_6

    .line 148
    iget-object v3, p0, Lcom/android/camera/imageprocessor/ZSLQueue;->mBuffer:[Lcom/android/camera/imageprocessor/ZSLQueue$ImageItem;

    iget v4, p0, Lcom/android/camera/imageprocessor/ZSLQueue;->mMetaHead:I

    aget-object v3, v3, v4

    invoke-virtual {v3}, Lcom/android/camera/imageprocessor/ZSLQueue$ImageItem;->getImage()Landroid/media/Image;

    move-result-object v3

    invoke-virtual {v3}, Landroid/media/Image;->getTimestamp()J

    move-result-wide v3

    cmp-long v3, v3, v1

    if-nez v3, :cond_3

    .line 149
    iget-object v1, p0, Lcom/android/camera/imageprocessor/ZSLQueue;->mBuffer:[Lcom/android/camera/imageprocessor/ZSLQueue$ImageItem;

    iget v2, p0, Lcom/android/camera/imageprocessor/ZSLQueue;->mMetaHead:I

    aget-object v1, v1, v2

    invoke-virtual {v1, p1}, Lcom/android/camera/imageprocessor/ZSLQueue$ImageItem;->setMetadata(Landroid/hardware/camera2/TotalCaptureResult;)V

    .line 150
    iget p1, p0, Lcom/android/camera/imageprocessor/ZSLQueue;->mMetaHead:I

    add-int/lit8 p1, p1, 0x1

    .line 151
    iget-object v1, p0, Lcom/android/camera/imageprocessor/ZSLQueue;->mBuffer:[Lcom/android/camera/imageprocessor/ZSLQueue$ImageItem;

    array-length v1, v1

    rem-int/2addr p1, v1

    iput p1, p0, Lcom/android/camera/imageprocessor/ZSLQueue;->mMetaHead:I

    goto :goto_1

    .line 152
    :cond_3
    iget-object v3, p0, Lcom/android/camera/imageprocessor/ZSLQueue;->mBuffer:[Lcom/android/camera/imageprocessor/ZSLQueue$ImageItem;

    iget v4, p0, Lcom/android/camera/imageprocessor/ZSLQueue;->mMetaHead:I

    aget-object v3, v3, v4

    invoke-virtual {v3}, Lcom/android/camera/imageprocessor/ZSLQueue$ImageItem;->getImage()Landroid/media/Image;

    move-result-object v3

    invoke-virtual {v3}, Landroid/media/Image;->getTimestamp()J

    move-result-wide v3

    cmp-long v3, v3, v1

    if-lez v3, :cond_4

    goto :goto_1

    .line 155
    :cond_4
    iget v3, p0, Lcom/android/camera/imageprocessor/ZSLQueue;->mMetaHead:I

    invoke-direct {p0, v1, v2, v3}, Lcom/android/camera/imageprocessor/ZSLQueue;->findImage(JI)I

    move-result v1

    const/4 v2, -0x1

    if-ne v1, v2, :cond_5

    .line 157
    iget-object v1, p0, Lcom/android/camera/imageprocessor/ZSLQueue;->mBuffer:[Lcom/android/camera/imageprocessor/ZSLQueue$ImageItem;

    iget v2, p0, Lcom/android/camera/imageprocessor/ZSLQueue;->mMetaHead:I

    aget-object v1, v1, v2

    const/4 v2, 0x0

    invoke-virtual {v1, v2, v2}, Lcom/android/camera/imageprocessor/ZSLQueue$ImageItem;->setImage(Landroid/media/Image;Landroid/media/Image;)V

    .line 158
    iget-object v1, p0, Lcom/android/camera/imageprocessor/ZSLQueue;->mBuffer:[Lcom/android/camera/imageprocessor/ZSLQueue$ImageItem;

    iget v2, p0, Lcom/android/camera/imageprocessor/ZSLQueue;->mMetaHead:I

    aget-object v1, v1, v2

    invoke-virtual {v1, p1}, Lcom/android/camera/imageprocessor/ZSLQueue$ImageItem;->setMetadata(Landroid/hardware/camera2/TotalCaptureResult;)V

    .line 159
    iget p1, p0, Lcom/android/camera/imageprocessor/ZSLQueue;->mMetaHead:I

    add-int/lit8 p1, p1, 0x1

    iget-object v1, p0, Lcom/android/camera/imageprocessor/ZSLQueue;->mBuffer:[Lcom/android/camera/imageprocessor/ZSLQueue$ImageItem;

    array-length v1, v1

    rem-int/2addr p1, v1

    iput p1, p0, Lcom/android/camera/imageprocessor/ZSLQueue;->mMetaHead:I

    goto :goto_1

    .line 161
    :cond_5
    iput v1, p0, Lcom/android/camera/imageprocessor/ZSLQueue;->mMetaHead:I

    .line 162
    iget-object v2, p0, Lcom/android/camera/imageprocessor/ZSLQueue;->mBuffer:[Lcom/android/camera/imageprocessor/ZSLQueue$ImageItem;

    aget-object v1, v2, v1

    invoke-virtual {v1, p1}, Lcom/android/camera/imageprocessor/ZSLQueue$ImageItem;->setMetadata(Landroid/hardware/camera2/TotalCaptureResult;)V

    .line 163
    iget p1, p0, Lcom/android/camera/imageprocessor/ZSLQueue;->mMetaHead:I

    add-int/lit8 p1, p1, 0x1

    iget-object v1, p0, Lcom/android/camera/imageprocessor/ZSLQueue;->mBuffer:[Lcom/android/camera/imageprocessor/ZSLQueue$ImageItem;

    array-length v1, v1

    rem-int/2addr p1, v1

    iput p1, p0, Lcom/android/camera/imageprocessor/ZSLQueue;->mMetaHead:I

    goto :goto_1

    .line 167
    :cond_6
    iget-object v1, p0, Lcom/android/camera/imageprocessor/ZSLQueue;->mBuffer:[Lcom/android/camera/imageprocessor/ZSLQueue$ImageItem;

    iget v2, p0, Lcom/android/camera/imageprocessor/ZSLQueue;->mMetaHead:I

    aget-object v1, v1, v2

    invoke-virtual {v1, p1}, Lcom/android/camera/imageprocessor/ZSLQueue$ImageItem;->setMetadata(Landroid/hardware/camera2/TotalCaptureResult;)V

    .line 169
    iget p1, p0, Lcom/android/camera/imageprocessor/ZSLQueue;->mMetaHead:I

    add-int/lit8 p1, p1, 0x1

    iget-object v1, p0, Lcom/android/camera/imageprocessor/ZSLQueue;->mBuffer:[Lcom/android/camera/imageprocessor/ZSLQueue$ImageItem;

    array-length v1, v1

    rem-int/2addr p1, v1

    iput p1, p0, Lcom/android/camera/imageprocessor/ZSLQueue;->mMetaHead:I

    .line 171
    :goto_1
    monitor-exit v0

    return-void

    .line 137
    :catch_0
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p0

    .line 171
    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw p0
.end method

.method public add(Landroid/media/Image;Landroid/media/Image;)V
    .locals 5

    .line 90
    iget-object v0, p0, Lcom/android/camera/imageprocessor/ZSLQueue;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 91
    :try_start_0
    iget-object v1, p0, Lcom/android/camera/imageprocessor/ZSLQueue;->mBuffer:[Lcom/android/camera/imageprocessor/ZSLQueue$ImageItem;

    if-nez v1, :cond_0

    .line 92
    monitor-exit v0

    return-void

    .line 93
    :cond_0
    iget v2, p0, Lcom/android/camera/imageprocessor/ZSLQueue;->mImageHead:I

    aget-object v3, v1, v2

    if-eqz v3, :cond_1

    .line 94
    invoke-virtual {v3}, Lcom/android/camera/imageprocessor/ZSLQueue$ImageItem;->closeImage()V

    goto :goto_0

    .line 96
    :cond_1
    new-instance v3, Lcom/android/camera/imageprocessor/ZSLQueue$ImageItem;

    invoke-direct {v3}, Lcom/android/camera/imageprocessor/ZSLQueue$ImageItem;-><init>()V

    aput-object v3, v1, v2

    .line 98
    :goto_0
    iget-object v1, p0, Lcom/android/camera/imageprocessor/ZSLQueue;->mBuffer:[Lcom/android/camera/imageprocessor/ZSLQueue$ImageItem;

    iget v2, p0, Lcom/android/camera/imageprocessor/ZSLQueue;->mImageHead:I

    aget-object v1, v1, v2

    invoke-virtual {v1}, Lcom/android/camera/imageprocessor/ZSLQueue$ImageItem;->getMetadata()Landroid/hardware/camera2/TotalCaptureResult;

    move-result-object v1

    if-eqz v1, :cond_5

    .line 99
    iget-object v1, p0, Lcom/android/camera/imageprocessor/ZSLQueue;->mBuffer:[Lcom/android/camera/imageprocessor/ZSLQueue$ImageItem;

    iget v2, p0, Lcom/android/camera/imageprocessor/ZSLQueue;->mImageHead:I

    aget-object v1, v1, v2

    invoke-virtual {v1}, Lcom/android/camera/imageprocessor/ZSLQueue$ImageItem;->getMetadata()Landroid/hardware/camera2/TotalCaptureResult;

    move-result-object v1

    sget-object v2, Landroid/hardware/camera2/CaptureResult;->SENSOR_TIMESTAMP:Landroid/hardware/camera2/CaptureResult$Key;

    invoke-virtual {v1, v2}, Landroid/hardware/camera2/TotalCaptureResult;->get(Landroid/hardware/camera2/CaptureResult$Key;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Long;

    invoke-virtual {v1}, Ljava/lang/Long;->longValue()J

    move-result-wide v1

    invoke-virtual {p1}, Landroid/media/Image;->getTimestamp()J

    move-result-wide v3

    cmp-long v1, v1, v3

    if-nez v1, :cond_2

    .line 100
    iget-object v1, p0, Lcom/android/camera/imageprocessor/ZSLQueue;->mBuffer:[Lcom/android/camera/imageprocessor/ZSLQueue$ImageItem;

    iget v2, p0, Lcom/android/camera/imageprocessor/ZSLQueue;->mImageHead:I

    aget-object v1, v1, v2

    invoke-virtual {v1, p1, p2}, Lcom/android/camera/imageprocessor/ZSLQueue$ImageItem;->setImage(Landroid/media/Image;Landroid/media/Image;)V

    .line 101
    iget p2, p0, Lcom/android/camera/imageprocessor/ZSLQueue;->mImageHead:I

    add-int/lit8 v1, p2, 0x1

    .line 102
    iget-object v2, p0, Lcom/android/camera/imageprocessor/ZSLQueue;->mBuffer:[Lcom/android/camera/imageprocessor/ZSLQueue$ImageItem;

    array-length v2, v2

    rem-int/2addr v1, v2

    iput v1, p0, Lcom/android/camera/imageprocessor/ZSLQueue;->mImageHead:I

    goto/16 :goto_2

    .line 103
    :cond_2
    iget-object v1, p0, Lcom/android/camera/imageprocessor/ZSLQueue;->mBuffer:[Lcom/android/camera/imageprocessor/ZSLQueue$ImageItem;

    iget v2, p0, Lcom/android/camera/imageprocessor/ZSLQueue;->mImageHead:I

    aget-object v1, v1, v2

    invoke-virtual {v1}, Lcom/android/camera/imageprocessor/ZSLQueue$ImageItem;->getMetadata()Landroid/hardware/camera2/TotalCaptureResult;

    move-result-object v1

    sget-object v2, Landroid/hardware/camera2/CaptureResult;->SENSOR_TIMESTAMP:Landroid/hardware/camera2/CaptureResult$Key;

    invoke-virtual {v1, v2}, Landroid/hardware/camera2/TotalCaptureResult;->get(Landroid/hardware/camera2/CaptureResult$Key;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Long;

    invoke-virtual {v1}, Ljava/lang/Long;->longValue()J

    move-result-wide v1

    invoke-virtual {p1}, Landroid/media/Image;->getTimestamp()J

    move-result-wide v3

    cmp-long v1, v1, v3

    const/4 v2, -0x1

    if-lez v1, :cond_3

    .line 104
    invoke-virtual {p1}, Landroid/media/Image;->close()V

    :goto_1
    move p2, v2

    goto :goto_2

    .line 106
    :cond_3
    invoke-virtual {p1}, Landroid/media/Image;->getTimestamp()J

    move-result-wide v3

    iget v1, p0, Lcom/android/camera/imageprocessor/ZSLQueue;->mImageHead:I

    invoke-direct {p0, v3, v4, v1}, Lcom/android/camera/imageprocessor/ZSLQueue;->findMeta(JI)I

    move-result v1

    if-ne v1, v2, :cond_4

    .line 108
    iget-object v1, p0, Lcom/android/camera/imageprocessor/ZSLQueue;->mBuffer:[Lcom/android/camera/imageprocessor/ZSLQueue$ImageItem;

    iget v3, p0, Lcom/android/camera/imageprocessor/ZSLQueue;->mImageHead:I

    aget-object v1, v1, v3

    invoke-virtual {v1, p1, p2}, Lcom/android/camera/imageprocessor/ZSLQueue$ImageItem;->setImage(Landroid/media/Image;Landroid/media/Image;)V

    .line 109
    iget-object p2, p0, Lcom/android/camera/imageprocessor/ZSLQueue;->mBuffer:[Lcom/android/camera/imageprocessor/ZSLQueue$ImageItem;

    iget v1, p0, Lcom/android/camera/imageprocessor/ZSLQueue;->mImageHead:I

    aget-object p2, p2, v1

    const/4 v1, 0x0

    invoke-virtual {p2, v1}, Lcom/android/camera/imageprocessor/ZSLQueue$ImageItem;->setMetadata(Landroid/hardware/camera2/TotalCaptureResult;)V

    .line 110
    iget p2, p0, Lcom/android/camera/imageprocessor/ZSLQueue;->mImageHead:I

    add-int/lit8 p2, p2, 0x1

    iget-object v1, p0, Lcom/android/camera/imageprocessor/ZSLQueue;->mBuffer:[Lcom/android/camera/imageprocessor/ZSLQueue$ImageItem;

    array-length v1, v1

    rem-int/2addr p2, v1

    iput p2, p0, Lcom/android/camera/imageprocessor/ZSLQueue;->mImageHead:I

    goto :goto_1

    .line 112
    :cond_4
    iput v1, p0, Lcom/android/camera/imageprocessor/ZSLQueue;->mImageHead:I

    .line 113
    iget-object v2, p0, Lcom/android/camera/imageprocessor/ZSLQueue;->mBuffer:[Lcom/android/camera/imageprocessor/ZSLQueue$ImageItem;

    aget-object v2, v2, v1

    invoke-virtual {v2, p1, p2}, Lcom/android/camera/imageprocessor/ZSLQueue$ImageItem;->setImage(Landroid/media/Image;Landroid/media/Image;)V

    .line 114
    iget p2, p0, Lcom/android/camera/imageprocessor/ZSLQueue;->mImageHead:I

    add-int/lit8 p2, p2, 0x1

    iget-object v2, p0, Lcom/android/camera/imageprocessor/ZSLQueue;->mBuffer:[Lcom/android/camera/imageprocessor/ZSLQueue$ImageItem;

    array-length v2, v2

    rem-int/2addr p2, v2

    iput p2, p0, Lcom/android/camera/imageprocessor/ZSLQueue;->mImageHead:I

    move p2, v1

    goto :goto_2

    .line 118
    :cond_5
    iget-object v1, p0, Lcom/android/camera/imageprocessor/ZSLQueue;->mBuffer:[Lcom/android/camera/imageprocessor/ZSLQueue$ImageItem;

    iget v2, p0, Lcom/android/camera/imageprocessor/ZSLQueue;->mImageHead:I

    aget-object v1, v1, v2

    invoke-virtual {v1, p1, p2}, Lcom/android/camera/imageprocessor/ZSLQueue$ImageItem;->setImage(Landroid/media/Image;Landroid/media/Image;)V

    .line 119
    iget p2, p0, Lcom/android/camera/imageprocessor/ZSLQueue;->mImageHead:I

    add-int/lit8 v1, p2, 0x1

    .line 120
    iget-object v2, p0, Lcom/android/camera/imageprocessor/ZSLQueue;->mBuffer:[Lcom/android/camera/imageprocessor/ZSLQueue$ImageItem;

    array-length v2, v2

    rem-int/2addr v1, v2

    iput v1, p0, Lcom/android/camera/imageprocessor/ZSLQueue;->mImageHead:I

    .line 122
    :goto_2
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const-string p0, "CAM_ZSLQueue"

    .line 124
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "imageIndex: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, " "

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Landroid/media/Image;->getTimestamp()J

    move-result-wide p1

    invoke-virtual {v0, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :catchall_0
    move-exception p0

    .line 122
    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0
.end method

.method public onClose()V
    .locals 6

    .line 194
    iget-object v0, p0, Lcom/android/camera/imageprocessor/ZSLQueue;->mLock:Ljava/lang/Object;

    monitor-enter v0

    const/4 v1, 0x0

    move v2, v1

    .line 195
    :goto_0
    :try_start_0
    iget-object v3, p0, Lcom/android/camera/imageprocessor/ZSLQueue;->mBuffer:[Lcom/android/camera/imageprocessor/ZSLQueue$ImageItem;

    array-length v4, v3

    const/4 v5, 0x0

    if-ge v2, v4, :cond_1

    .line 196
    aget-object v3, v3, v2

    if-eqz v3, :cond_0

    .line 197
    invoke-virtual {v3}, Lcom/android/camera/imageprocessor/ZSLQueue$ImageItem;->closeImage()V

    .line 198
    iget-object v3, p0, Lcom/android/camera/imageprocessor/ZSLQueue;->mBuffer:[Lcom/android/camera/imageprocessor/ZSLQueue$ImageItem;

    aget-object v3, v3, v2

    invoke-virtual {v3}, Lcom/android/camera/imageprocessor/ZSLQueue$ImageItem;->closeMeta()V

    .line 199
    iget-object v3, p0, Lcom/android/camera/imageprocessor/ZSLQueue;->mBuffer:[Lcom/android/camera/imageprocessor/ZSLQueue$ImageItem;

    aput-object v5, v3, v2

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 202
    :cond_1
    iput-object v5, p0, Lcom/android/camera/imageprocessor/ZSLQueue;->mBuffer:[Lcom/android/camera/imageprocessor/ZSLQueue$ImageItem;

    .line 203
    iput v1, p0, Lcom/android/camera/imageprocessor/ZSLQueue;->mImageHead:I

    .line 204
    iput v1, p0, Lcom/android/camera/imageprocessor/ZSLQueue;->mMetaHead:I

    .line 205
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method

.method public tryToGetMatchingItem()Lcom/android/camera/imageprocessor/ZSLQueue$ImageItem;
    .locals 6

    .line 176
    iget-object v0, p0, Lcom/android/camera/imageprocessor/ZSLQueue;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 177
    :try_start_0
    iget v1, p0, Lcom/android/camera/imageprocessor/ZSLQueue;->mImageHead:I

    .line 180
    :cond_0
    iget-object v2, p0, Lcom/android/camera/imageprocessor/ZSLQueue;->mBuffer:[Lcom/android/camera/imageprocessor/ZSLQueue$ImageItem;

    aget-object v2, v2, v1

    const-string v3, "CAM_ZSLQueue"

    .line 181
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "index = "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, ", item = "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v3, 0x0

    if-eqz v2, :cond_1

    .line 182
    invoke-virtual {v2}, Lcom/android/camera/imageprocessor/ZSLQueue$ImageItem;->isValid()Z

    move-result v4

    if-eqz v4, :cond_1

    invoke-virtual {v2}, Lcom/android/camera/imageprocessor/ZSLQueue$ImageItem;->getMetadata()Landroid/hardware/camera2/TotalCaptureResult;

    move-result-object v4

    invoke-direct {p0, v4}, Lcom/android/camera/imageprocessor/ZSLQueue;->checkImageRequirement(Landroid/hardware/camera2/TotalCaptureResult;)Z

    move-result v4

    if-eqz v4, :cond_1

    .line 183
    iget-object p0, p0, Lcom/android/camera/imageprocessor/ZSLQueue;->mBuffer:[Lcom/android/camera/imageprocessor/ZSLQueue$ImageItem;

    aput-object v3, p0, v1

    .line 184
    monitor-exit v0

    return-object v2

    :cond_1
    add-int/lit8 v1, v1, -0x1

    if-gez v1, :cond_2

    .line 187
    iget-object v1, p0, Lcom/android/camera/imageprocessor/ZSLQueue;->mBuffer:[Lcom/android/camera/imageprocessor/ZSLQueue$ImageItem;

    array-length v1, v1

    add-int/lit8 v1, v1, -0x1

    .line 188
    :cond_2
    iget v2, p0, Lcom/android/camera/imageprocessor/ZSLQueue;->mImageHead:I

    if-ne v1, v2, :cond_0

    .line 189
    monitor-exit v0

    return-object v3

    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method
