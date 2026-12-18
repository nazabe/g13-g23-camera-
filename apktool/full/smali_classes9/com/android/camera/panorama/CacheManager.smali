.class public Lcom/android/camera/panorama/CacheManager;
.super Ljava/lang/Object;
.source "CacheManager.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/camera/panorama/CacheManager$CacheAchieveListener;,
        Lcom/android/camera/panorama/CacheManager$CacheProcessRunnableThumb;,
        Lcom/android/camera/panorama/CacheManager$CacheProcessRunnablePreview;,
        Lcom/android/camera/panorama/CacheManager$CacheProcessRunnablePreviewLand;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "CacheManager"

.field public static final THREAD_PANO_ALL:I = 0x3

.field public static final THREAD_PANO_PREVIEW:I = 0x0

.field public static final THREAD_PANO_PREVIEWLAND:I = 0x2

.field public static final THREAD_PANO_THUMB:I = 0x1


# instance fields
.field private ISDebug:Z

.field private dropPacket:I

.field private mCacheListener:Lcom/android/camera/panorama/CacheManager$CacheAchieveListener;

.field private mCacheProcessRunnablePreview:Lcom/android/camera/panorama/CacheManager$CacheProcessRunnablePreview;

.field private mCacheProcessRunnablePreviewLand:Lcom/android/camera/panorama/CacheManager$CacheProcessRunnablePreviewLand;

.field private mCacheProcessRunnableThumb:Lcom/android/camera/panorama/CacheManager$CacheProcessRunnableThumb;

.field private mDataPreview:Landroid/view/TextureView;

.field private mDataPreviewBuffer:Landroid/view/TextureView;

.field private mDataPreviewBufferLand:Landroid/view/TextureView;

.field private mDataPreviewLand:Landroid/view/TextureView;

.field private mDataThumb:Ljava/lang/Object;

.field private mDataThumbBuffer:Ljava/lang/Object;

.field private mKeyData:Ljava/lang/Object;

.field private mPanoLandPreviewHeight:I

.field private mPanoLandPreviewWidth:I

.field private mPanoPreviewHeight:I

.field private mPanoPreviewWidth:I

.field private final mPanoThumbLock:Ljava/lang/Object;

.field private final mPreviewLock:Ljava/lang/Object;

.field private final mPreviewLockLand:Ljava/lang/Object;

.field private mThreadPreview:Ljava/lang/Thread;

.field private mThreadPreviewLand:Ljava/lang/Thread;

.field private mThreadThumb:Ljava/lang/Thread;

.field private mThumbnailHeight:I

.field private mThumbnailWidth:I


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .locals 1

    .line 25
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 p1, 0x0

    .line 19
    iput p1, p0, Lcom/android/camera/panorama/CacheManager;->dropPacket:I

    const/16 p1, 0xa0

    .line 20
    iput p1, p0, Lcom/android/camera/panorama/CacheManager;->mPanoPreviewHeight:I

    const/16 v0, 0x78

    .line 21
    iput v0, p0, Lcom/android/camera/panorama/CacheManager;->mPanoPreviewWidth:I

    .line 22
    iput p1, p0, Lcom/android/camera/panorama/CacheManager;->mPanoLandPreviewHeight:I

    const/16 p1, 0xd4

    .line 23
    iput p1, p0, Lcom/android/camera/panorama/CacheManager;->mPanoLandPreviewWidth:I

    const/4 p1, 0x1

    .line 24
    iput-boolean p1, p0, Lcom/android/camera/panorama/CacheManager;->ISDebug:Z

    const/4 p1, 0x0

    .line 88
    iput-object p1, p0, Lcom/android/camera/panorama/CacheManager;->mThreadPreview:Ljava/lang/Thread;

    .line 89
    iput-object p1, p0, Lcom/android/camera/panorama/CacheManager;->mThreadThumb:Ljava/lang/Thread;

    .line 90
    iput-object p1, p0, Lcom/android/camera/panorama/CacheManager;->mThreadPreviewLand:Ljava/lang/Thread;

    .line 142
    iput-object p1, p0, Lcom/android/camera/panorama/CacheManager;->mKeyData:Ljava/lang/Object;

    .line 144
    new-instance p1, Ljava/lang/Object;

    invoke-direct {p1}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/camera/panorama/CacheManager;->mPanoThumbLock:Ljava/lang/Object;

    .line 148
    new-instance p1, Ljava/lang/Object;

    invoke-direct {p1}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/camera/panorama/CacheManager;->mPreviewLock:Ljava/lang/Object;

    .line 153
    new-instance p1, Ljava/lang/Object;

    invoke-direct {p1}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/camera/panorama/CacheManager;->mPreviewLockLand:Ljava/lang/Object;

    const/16 p1, 0xf0

    .line 154
    iput p1, p0, Lcom/android/camera/panorama/CacheManager;->mThumbnailWidth:I

    const/16 p1, 0xb4

    .line 155
    iput p1, p0, Lcom/android/camera/panorama/CacheManager;->mThumbnailHeight:I

    .line 157
    new-instance p1, Lcom/android/camera/panorama/CacheManager$CacheProcessRunnableThumb;

    invoke-direct {p1, p0}, Lcom/android/camera/panorama/CacheManager$CacheProcessRunnableThumb;-><init>(Lcom/android/camera/panorama/CacheManager;)V

    iput-object p1, p0, Lcom/android/camera/panorama/CacheManager;->mCacheProcessRunnableThumb:Lcom/android/camera/panorama/CacheManager$CacheProcessRunnableThumb;

    .line 221
    new-instance p1, Lcom/android/camera/panorama/CacheManager$CacheProcessRunnablePreview;

    invoke-direct {p1, p0}, Lcom/android/camera/panorama/CacheManager$CacheProcessRunnablePreview;-><init>(Lcom/android/camera/panorama/CacheManager;)V

    iput-object p1, p0, Lcom/android/camera/panorama/CacheManager;->mCacheProcessRunnablePreview:Lcom/android/camera/panorama/CacheManager$CacheProcessRunnablePreview;

    .line 273
    new-instance p1, Lcom/android/camera/panorama/CacheManager$CacheProcessRunnablePreviewLand;

    invoke-direct {p1, p0}, Lcom/android/camera/panorama/CacheManager$CacheProcessRunnablePreviewLand;-><init>(Lcom/android/camera/panorama/CacheManager;)V

    iput-object p1, p0, Lcom/android/camera/panorama/CacheManager;->mCacheProcessRunnablePreviewLand:Lcom/android/camera/panorama/CacheManager$CacheProcessRunnablePreviewLand;

    return-void
.end method

.method static synthetic access$000(Lcom/android/camera/panorama/CacheManager;)Ljava/lang/Object;
    .locals 0

    .line 17
    iget-object p0, p0, Lcom/android/camera/panorama/CacheManager;->mDataThumb:Ljava/lang/Object;

    return-object p0
.end method

.method static synthetic access$002(Lcom/android/camera/panorama/CacheManager;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 17
    iput-object p1, p0, Lcom/android/camera/panorama/CacheManager;->mDataThumb:Ljava/lang/Object;

    return-object p1
.end method

.method static synthetic access$100(Lcom/android/camera/panorama/CacheManager;)Ljava/lang/Object;
    .locals 0

    .line 17
    iget-object p0, p0, Lcom/android/camera/panorama/CacheManager;->mDataThumbBuffer:Ljava/lang/Object;

    return-object p0
.end method

.method static synthetic access$1000(Lcom/android/camera/panorama/CacheManager;)I
    .locals 0

    .line 17
    iget p0, p0, Lcom/android/camera/panorama/CacheManager;->mPanoPreviewHeight:I

    return p0
.end method

.method static synthetic access$102(Lcom/android/camera/panorama/CacheManager;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 17
    iput-object p1, p0, Lcom/android/camera/panorama/CacheManager;->mDataThumbBuffer:Ljava/lang/Object;

    return-object p1
.end method

.method static synthetic access$1100(Lcom/android/camera/panorama/CacheManager;)Landroid/view/TextureView;
    .locals 0

    .line 17
    iget-object p0, p0, Lcom/android/camera/panorama/CacheManager;->mDataPreviewBufferLand:Landroid/view/TextureView;

    return-object p0
.end method

.method static synthetic access$1102(Lcom/android/camera/panorama/CacheManager;Landroid/view/TextureView;)Landroid/view/TextureView;
    .locals 0

    .line 17
    iput-object p1, p0, Lcom/android/camera/panorama/CacheManager;->mDataPreviewBufferLand:Landroid/view/TextureView;

    return-object p1
.end method

.method static synthetic access$1200(Lcom/android/camera/panorama/CacheManager;)Ljava/lang/Object;
    .locals 0

    .line 17
    iget-object p0, p0, Lcom/android/camera/panorama/CacheManager;->mPreviewLockLand:Ljava/lang/Object;

    return-object p0
.end method

.method static synthetic access$1300(Lcom/android/camera/panorama/CacheManager;)Landroid/view/TextureView;
    .locals 0

    .line 17
    iget-object p0, p0, Lcom/android/camera/panorama/CacheManager;->mDataPreviewLand:Landroid/view/TextureView;

    return-object p0
.end method

.method static synthetic access$1302(Lcom/android/camera/panorama/CacheManager;Landroid/view/TextureView;)Landroid/view/TextureView;
    .locals 0

    .line 17
    iput-object p1, p0, Lcom/android/camera/panorama/CacheManager;->mDataPreviewLand:Landroid/view/TextureView;

    return-object p1
.end method

.method static synthetic access$1400(Lcom/android/camera/panorama/CacheManager;)I
    .locals 0

    .line 17
    iget p0, p0, Lcom/android/camera/panorama/CacheManager;->mPanoLandPreviewHeight:I

    return p0
.end method

.method static synthetic access$1500(Lcom/android/camera/panorama/CacheManager;)I
    .locals 0

    .line 17
    iget p0, p0, Lcom/android/camera/panorama/CacheManager;->mPanoLandPreviewWidth:I

    return p0
.end method

.method static synthetic access$200(Lcom/android/camera/panorama/CacheManager;)Ljava/lang/Object;
    .locals 0

    .line 17
    iget-object p0, p0, Lcom/android/camera/panorama/CacheManager;->mKeyData:Ljava/lang/Object;

    return-object p0
.end method

.method static synthetic access$202(Lcom/android/camera/panorama/CacheManager;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 17
    iput-object p1, p0, Lcom/android/camera/panorama/CacheManager;->mKeyData:Ljava/lang/Object;

    return-object p1
.end method

.method static synthetic access$302(Lcom/android/camera/panorama/CacheManager;I)I
    .locals 0

    .line 17
    iput p1, p0, Lcom/android/camera/panorama/CacheManager;->dropPacket:I

    return p1
.end method

.method static synthetic access$400(Lcom/android/camera/panorama/CacheManager;)Ljava/lang/Object;
    .locals 0

    .line 17
    iget-object p0, p0, Lcom/android/camera/panorama/CacheManager;->mPanoThumbLock:Ljava/lang/Object;

    return-object p0
.end method

.method static synthetic access$500(Lcom/android/camera/panorama/CacheManager;)Lcom/android/camera/panorama/CacheManager$CacheAchieveListener;
    .locals 0

    .line 17
    iget-object p0, p0, Lcom/android/camera/panorama/CacheManager;->mCacheListener:Lcom/android/camera/panorama/CacheManager$CacheAchieveListener;

    return-object p0
.end method

.method static synthetic access$600(Lcom/android/camera/panorama/CacheManager;)Landroid/view/TextureView;
    .locals 0

    .line 17
    iget-object p0, p0, Lcom/android/camera/panorama/CacheManager;->mDataPreviewBuffer:Landroid/view/TextureView;

    return-object p0
.end method

.method static synthetic access$602(Lcom/android/camera/panorama/CacheManager;Landroid/view/TextureView;)Landroid/view/TextureView;
    .locals 0

    .line 17
    iput-object p1, p0, Lcom/android/camera/panorama/CacheManager;->mDataPreviewBuffer:Landroid/view/TextureView;

    return-object p1
.end method

.method static synthetic access$700(Lcom/android/camera/panorama/CacheManager;)Ljava/lang/Object;
    .locals 0

    .line 17
    iget-object p0, p0, Lcom/android/camera/panorama/CacheManager;->mPreviewLock:Ljava/lang/Object;

    return-object p0
.end method

.method static synthetic access$800(Lcom/android/camera/panorama/CacheManager;)Landroid/view/TextureView;
    .locals 0

    .line 17
    iget-object p0, p0, Lcom/android/camera/panorama/CacheManager;->mDataPreview:Landroid/view/TextureView;

    return-object p0
.end method

.method static synthetic access$802(Lcom/android/camera/panorama/CacheManager;Landroid/view/TextureView;)Landroid/view/TextureView;
    .locals 0

    .line 17
    iput-object p1, p0, Lcom/android/camera/panorama/CacheManager;->mDataPreview:Landroid/view/TextureView;

    return-object p1
.end method

.method static synthetic access$900(Lcom/android/camera/panorama/CacheManager;)I
    .locals 0

    .line 17
    iget p0, p0, Lcom/android/camera/panorama/CacheManager;->mPanoPreviewWidth:I

    return p0
.end method


# virtual methods
.method public addLandToCache(Landroid/view/TextureView;)V
    .locals 2

    .line 57
    iget-object v0, p0, Lcom/android/camera/panorama/CacheManager;->mPreviewLockLand:Ljava/lang/Object;

    monitor-enter v0

    .line 58
    :try_start_0
    iget-object v1, p0, Lcom/android/camera/panorama/CacheManager;->mDataPreviewBufferLand:Landroid/view/TextureView;

    if-nez v1, :cond_0

    .line 59
    iput-object p1, p0, Lcom/android/camera/panorama/CacheManager;->mDataPreviewBufferLand:Landroid/view/TextureView;

    .line 61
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

.method public addToCache(Landroid/view/TextureView;)V
    .locals 2

    .line 49
    iget-object v0, p0, Lcom/android/camera/panorama/CacheManager;->mPreviewLock:Ljava/lang/Object;

    monitor-enter v0

    .line 50
    :try_start_0
    iget-object v1, p0, Lcom/android/camera/panorama/CacheManager;->mDataPreviewBuffer:Landroid/view/TextureView;

    if-nez v1, :cond_0

    .line 51
    iput-object p1, p0, Lcom/android/camera/panorama/CacheManager;->mDataPreviewBuffer:Landroid/view/TextureView;

    .line 53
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

.method public addToCache(Ljava/lang/Object;Z)V
    .locals 1

    .line 37
    iget-object v0, p0, Lcom/android/camera/panorama/CacheManager;->mPanoThumbLock:Ljava/lang/Object;

    monitor-enter v0

    if-eqz p2, :cond_0

    .line 39
    :try_start_0
    iput-object p1, p0, Lcom/android/camera/panorama/CacheManager;->mKeyData:Ljava/lang/Object;

    goto :goto_0

    .line 40
    :cond_0
    iget-object p2, p0, Lcom/android/camera/panorama/CacheManager;->mDataThumbBuffer:Ljava/lang/Object;

    if-nez p2, :cond_1

    .line 41
    iput-object p1, p0, Lcom/android/camera/panorama/CacheManager;->mDataThumbBuffer:Ljava/lang/Object;

    goto :goto_0

    .line 43
    :cond_1
    iget p1, p0, Lcom/android/camera/panorama/CacheManager;->dropPacket:I

    add-int/lit8 p1, p1, 0x1

    iput p1, p0, Lcom/android/camera/panorama/CacheManager;->dropPacket:I

    .line 45
    :goto_0
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method

.method public createCache(I)V
    .locals 4

    const-string v0, "the prior thread is still alive"

    const/4 v1, 0x1

    const-string v2, "CacheManager"

    if-eqz p1, :cond_6

    if-eq p1, v1, :cond_3

    const/4 v3, 0x2

    if-eq p1, v3, :cond_0

    const-string p0, "error pano thread type"

    .line 126
    invoke-static {v2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_3

    .line 115
    :cond_0
    iget-object p1, p0, Lcom/android/camera/panorama/CacheManager;->mThreadPreviewLand:Ljava/lang/Thread;

    if-eqz p1, :cond_2

    invoke-virtual {p1}, Ljava/lang/Thread;->isAlive()Z

    move-result p1

    if-nez p1, :cond_1

    goto :goto_0

    .line 122
    :cond_1
    invoke-static {v2, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_3

    .line 116
    :cond_2
    :goto_0
    iget-object p1, p0, Lcom/android/camera/panorama/CacheManager;->mCacheProcessRunnablePreviewLand:Lcom/android/camera/panorama/CacheManager$CacheProcessRunnablePreviewLand;

    invoke-virtual {p1, v1}, Lcom/android/camera/panorama/CacheManager$CacheProcessRunnablePreviewLand;->destroy(Z)V

    .line 117
    iget-object p1, p0, Lcom/android/camera/panorama/CacheManager;->mCacheProcessRunnablePreviewLand:Lcom/android/camera/panorama/CacheManager$CacheProcessRunnablePreviewLand;

    invoke-virtual {p1}, Lcom/android/camera/panorama/CacheManager$CacheProcessRunnablePreviewLand;->ready()V

    const-string p1, "THREAD_PANO_PREVIEWLAND create"

    .line 118
    invoke-static {v2, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 119
    new-instance p1, Ljava/lang/Thread;

    iget-object v0, p0, Lcom/android/camera/panorama/CacheManager;->mCacheProcessRunnablePreviewLand:Lcom/android/camera/panorama/CacheManager$CacheProcessRunnablePreviewLand;

    invoke-direct {p1, v0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    iput-object p1, p0, Lcom/android/camera/panorama/CacheManager;->mThreadPreviewLand:Ljava/lang/Thread;

    .line 120
    invoke-virtual {p1}, Ljava/lang/Thread;->start()V

    goto :goto_3

    .line 104
    :cond_3
    iget-object p1, p0, Lcom/android/camera/panorama/CacheManager;->mThreadThumb:Ljava/lang/Thread;

    if-eqz p1, :cond_5

    invoke-virtual {p1}, Ljava/lang/Thread;->isAlive()Z

    move-result p1

    if-nez p1, :cond_4

    goto :goto_1

    .line 111
    :cond_4
    invoke-static {v2, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_3

    :cond_5
    :goto_1
    const-string p1, "createCache() THREAD_PANO_THUMB"

    .line 105
    invoke-static {v2, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 106
    iget-object p1, p0, Lcom/android/camera/panorama/CacheManager;->mCacheProcessRunnableThumb:Lcom/android/camera/panorama/CacheManager$CacheProcessRunnableThumb;

    invoke-virtual {p1, v1}, Lcom/android/camera/panorama/CacheManager$CacheProcessRunnableThumb;->destroy(Z)V

    .line 107
    iget-object p1, p0, Lcom/android/camera/panorama/CacheManager;->mCacheProcessRunnableThumb:Lcom/android/camera/panorama/CacheManager$CacheProcessRunnableThumb;

    invoke-virtual {p1}, Lcom/android/camera/panorama/CacheManager$CacheProcessRunnableThumb;->ready()V

    .line 108
    new-instance p1, Ljava/lang/Thread;

    iget-object v0, p0, Lcom/android/camera/panorama/CacheManager;->mCacheProcessRunnableThumb:Lcom/android/camera/panorama/CacheManager$CacheProcessRunnableThumb;

    invoke-direct {p1, v0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    iput-object p1, p0, Lcom/android/camera/panorama/CacheManager;->mThreadThumb:Ljava/lang/Thread;

    .line 109
    invoke-virtual {p1}, Ljava/lang/Thread;->start()V

    goto :goto_3

    .line 94
    :cond_6
    iget-object p1, p0, Lcom/android/camera/panorama/CacheManager;->mThreadPreview:Ljava/lang/Thread;

    if-eqz p1, :cond_8

    invoke-virtual {p1}, Ljava/lang/Thread;->isAlive()Z

    move-result p1

    if-nez p1, :cond_7

    goto :goto_2

    .line 100
    :cond_7
    invoke-static {v2, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_3

    .line 95
    :cond_8
    :goto_2
    iget-object p1, p0, Lcom/android/camera/panorama/CacheManager;->mCacheProcessRunnablePreview:Lcom/android/camera/panorama/CacheManager$CacheProcessRunnablePreview;

    invoke-virtual {p1, v1}, Lcom/android/camera/panorama/CacheManager$CacheProcessRunnablePreview;->destroy(Z)V

    .line 96
    iget-object p1, p0, Lcom/android/camera/panorama/CacheManager;->mCacheProcessRunnablePreview:Lcom/android/camera/panorama/CacheManager$CacheProcessRunnablePreview;

    invoke-virtual {p1}, Lcom/android/camera/panorama/CacheManager$CacheProcessRunnablePreview;->ready()V

    .line 97
    new-instance p1, Ljava/lang/Thread;

    iget-object v0, p0, Lcom/android/camera/panorama/CacheManager;->mCacheProcessRunnablePreview:Lcom/android/camera/panorama/CacheManager$CacheProcessRunnablePreview;

    invoke-direct {p1, v0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    iput-object p1, p0, Lcom/android/camera/panorama/CacheManager;->mThreadPreview:Ljava/lang/Thread;

    .line 98
    invoke-virtual {p1}, Ljava/lang/Thread;->start()V

    :goto_3
    return-void
.end method

.method public destroyCache(I)V
    .locals 2

    const/4 v0, 0x1

    if-eqz p1, :cond_3

    if-eq p1, v0, :cond_2

    const/4 v1, 0x2

    if-eq p1, v1, :cond_1

    const/4 v1, 0x3

    if-eq p1, v1, :cond_0

    goto :goto_0

    .line 80
    :cond_0
    iget-object p1, p0, Lcom/android/camera/panorama/CacheManager;->mCacheProcessRunnableThumb:Lcom/android/camera/panorama/CacheManager$CacheProcessRunnableThumb;

    invoke-virtual {p1, v0}, Lcom/android/camera/panorama/CacheManager$CacheProcessRunnableThumb;->destroy(Z)V

    .line 81
    iget-object p1, p0, Lcom/android/camera/panorama/CacheManager;->mCacheProcessRunnablePreview:Lcom/android/camera/panorama/CacheManager$CacheProcessRunnablePreview;

    invoke-virtual {p1, v0}, Lcom/android/camera/panorama/CacheManager$CacheProcessRunnablePreview;->destroy(Z)V

    .line 82
    iget-object p0, p0, Lcom/android/camera/panorama/CacheManager;->mCacheProcessRunnablePreviewLand:Lcom/android/camera/panorama/CacheManager$CacheProcessRunnablePreviewLand;

    invoke-virtual {p0, v0}, Lcom/android/camera/panorama/CacheManager$CacheProcessRunnablePreviewLand;->destroy(Z)V

    goto :goto_0

    .line 77
    :cond_1
    iget-object p0, p0, Lcom/android/camera/panorama/CacheManager;->mCacheProcessRunnablePreviewLand:Lcom/android/camera/panorama/CacheManager$CacheProcessRunnablePreviewLand;

    invoke-virtual {p0, v0}, Lcom/android/camera/panorama/CacheManager$CacheProcessRunnablePreviewLand;->destroy(Z)V

    goto :goto_0

    .line 74
    :cond_2
    iget-object p0, p0, Lcom/android/camera/panorama/CacheManager;->mCacheProcessRunnableThumb:Lcom/android/camera/panorama/CacheManager$CacheProcessRunnableThumb;

    invoke-virtual {p0, v0}, Lcom/android/camera/panorama/CacheManager$CacheProcessRunnableThumb;->destroy(Z)V

    goto :goto_0

    .line 71
    :cond_3
    iget-object p0, p0, Lcom/android/camera/panorama/CacheManager;->mCacheProcessRunnablePreview:Lcom/android/camera/panorama/CacheManager$CacheProcessRunnablePreview;

    invoke-virtual {p0, v0}, Lcom/android/camera/panorama/CacheManager$CacheProcessRunnablePreview;->destroy(Z)V

    :goto_0
    return-void
.end method

.method public setCacheListener(Lcom/android/camera/panorama/CacheManager$CacheAchieveListener;)V
    .locals 0

    .line 133
    iput-object p1, p0, Lcom/android/camera/panorama/CacheManager;->mCacheListener:Lcom/android/camera/panorama/CacheManager$CacheAchieveListener;

    return-void
.end method

.method public setSmallPreviewSize(IIII)V
    .locals 0

    .line 30
    iput p1, p0, Lcom/android/camera/panorama/CacheManager;->mPanoPreviewHeight:I

    .line 31
    iput p2, p0, Lcom/android/camera/panorama/CacheManager;->mPanoPreviewWidth:I

    .line 32
    iput p3, p0, Lcom/android/camera/panorama/CacheManager;->mPanoLandPreviewHeight:I

    .line 33
    iput p4, p0, Lcom/android/camera/panorama/CacheManager;->mPanoLandPreviewWidth:I

    return-void
.end method
