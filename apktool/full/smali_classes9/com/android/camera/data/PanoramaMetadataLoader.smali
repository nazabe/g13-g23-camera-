.class public Lcom/android/camera/data/PanoramaMetadataLoader;
.super Ljava/lang/Object;
.source "PanoramaMetadataLoader.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/camera/data/PanoramaMetadataLoader$PanoramaMetadataCallback;
    }
.end annotation


# instance fields
.field private mCallbacksWaiting:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/android/camera/data/PanoramaMetadataLoader$PanoramaMetadataCallback;",
            ">;"
        }
    .end annotation
.end field

.field private mMediaUri:Landroid/net/Uri;

.field private mPanoramaMetadata:Lcom/android/camera/util/PhotoSphereHelper$PanoramaMetadata;


# direct methods
.method public constructor <init>(Landroid/net/Uri;)V
    .locals 0

    .line 50
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 51
    iput-object p1, p0, Lcom/android/camera/data/PanoramaMetadataLoader;->mMediaUri:Landroid/net/Uri;

    return-void
.end method

.method static synthetic access$000(Lcom/android/camera/data/PanoramaMetadataLoader;)Landroid/net/Uri;
    .locals 0

    .line 30
    iget-object p0, p0, Lcom/android/camera/data/PanoramaMetadataLoader;->mMediaUri:Landroid/net/Uri;

    return-object p0
.end method

.method static synthetic access$100(Lcom/android/camera/data/PanoramaMetadataLoader;Lcom/android/camera/util/PhotoSphereHelper$PanoramaMetadata;)V
    .locals 0

    .line 30
    invoke-direct {p0, p1}, Lcom/android/camera/data/PanoramaMetadataLoader;->onLoadingDone(Lcom/android/camera/util/PhotoSphereHelper$PanoramaMetadata;)V

    return-void
.end method

.method private declared-synchronized onLoadingDone(Lcom/android/camera/util/PhotoSphereHelper$PanoramaMetadata;)V
    .locals 2

    monitor-enter p0

    .line 96
    :try_start_0
    iput-object p1, p0, Lcom/android/camera/data/PanoramaMetadataLoader;->mPanoramaMetadata:Lcom/android/camera/util/PhotoSphereHelper$PanoramaMetadata;

    if-nez p1, :cond_0

    .line 99
    sget-object p1, Lcom/android/camera/util/PhotoSphereHelper;->NOT_PANORAMA:Lcom/android/camera/util/PhotoSphereHelper$PanoramaMetadata;

    iput-object p1, p0, Lcom/android/camera/data/PanoramaMetadataLoader;->mPanoramaMetadata:Lcom/android/camera/util/PhotoSphereHelper$PanoramaMetadata;

    .line 101
    :cond_0
    iget-object p1, p0, Lcom/android/camera/data/PanoramaMetadataLoader;->mCallbacksWaiting:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/camera/data/PanoramaMetadataLoader$PanoramaMetadataCallback;

    .line 102
    iget-object v1, p0, Lcom/android/camera/data/PanoramaMetadataLoader;->mPanoramaMetadata:Lcom/android/camera/util/PhotoSphereHelper$PanoramaMetadata;

    invoke-interface {v0, v1}, Lcom/android/camera/data/PanoramaMetadataLoader$PanoramaMetadataCallback;->onPanoramaMetadataLoaded(Lcom/android/camera/util/PhotoSphereHelper$PanoramaMetadata;)V

    goto :goto_0

    :cond_1
    const/4 p1, 0x0

    .line 104
    iput-object p1, p0, Lcom/android/camera/data/PanoramaMetadataLoader;->mCallbacksWaiting:Ljava/util/ArrayList;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 105
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method


# virtual methods
.method public declared-synchronized clearCachedValues()V
    .locals 1

    monitor-enter p0

    .line 88
    :try_start_0
    iget-object v0, p0, Lcom/android/camera/data/PanoramaMetadataLoader;->mPanoramaMetadata:Lcom/android/camera/util/PhotoSphereHelper$PanoramaMetadata;

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    .line 89
    iput-object v0, p0, Lcom/android/camera/data/PanoramaMetadataLoader;->mPanoramaMetadata:Lcom/android/camera/util/PhotoSphereHelper$PanoramaMetadata;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 93
    :cond_0
    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public declared-synchronized getPanoramaMetadata(Landroid/content/Context;Lcom/android/camera/data/PanoramaMetadataLoader$PanoramaMetadataCallback;)V
    .locals 1

    monitor-enter p0

    .line 63
    :try_start_0
    iget-object v0, p0, Lcom/android/camera/data/PanoramaMetadataLoader;->mPanoramaMetadata:Lcom/android/camera/util/PhotoSphereHelper$PanoramaMetadata;

    if-eqz v0, :cond_0

    .line 65
    invoke-interface {p2, v0}, Lcom/android/camera/data/PanoramaMetadataLoader$PanoramaMetadataCallback;->onPanoramaMetadataLoaded(Lcom/android/camera/util/PhotoSphereHelper$PanoramaMetadata;)V

    goto :goto_0

    .line 67
    :cond_0
    iget-object v0, p0, Lcom/android/camera/data/PanoramaMetadataLoader;->mCallbacksWaiting:Ljava/util/ArrayList;

    if-nez v0, :cond_1

    .line 68
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/android/camera/data/PanoramaMetadataLoader;->mCallbacksWaiting:Ljava/util/ArrayList;

    .line 72
    new-instance v0, Lcom/android/camera/data/PanoramaMetadataLoader$1;

    invoke-direct {v0, p0, p1}, Lcom/android/camera/data/PanoramaMetadataLoader$1;-><init>(Lcom/android/camera/data/PanoramaMetadataLoader;Landroid/content/Context;)V

    .line 78
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 80
    :cond_1
    iget-object p1, p0, Lcom/android/camera/data/PanoramaMetadataLoader;->mCallbacksWaiting:Ljava/util/ArrayList;

    invoke-virtual {p1, p2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 82
    :goto_0
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method
