.class public Lcom/android/camera/app/PlaceholderManager;
.super Ljava/lang/Object;
.source "PlaceholderManager.java"

# interfaces
.implements Lcom/android/camera/ImageTaskManager;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/camera/app/PlaceholderManager$Session;,
        Lcom/android/camera/app/PlaceholderManager$ListenerIterator;
    }
.end annotation


# static fields
.field public static final PLACEHOLDER_MIME_TYPE:Ljava/lang/String; = "application/placeholder-image"

.field private static final TAG:Ljava/lang/String; = "PlaceholderManager"


# instance fields
.field private final mContext:Landroid/content/Context;

.field private final mListenerRefs:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/ref/WeakReference<",
            "Lcom/android/camera/ImageTaskManager$TaskListener;",
            ">;>;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 53
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 54
    iput-object p1, p0, Lcom/android/camera/app/PlaceholderManager;->mContext:Landroid/content/Context;

    .line 55
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lcom/android/camera/app/PlaceholderManager;->mListenerRefs:Ljava/util/ArrayList;

    return-void
.end method

.method static synthetic access$100(Lcom/android/camera/app/PlaceholderManager;)Ljava/util/ArrayList;
    .locals 0

    .line 33
    iget-object p0, p0, Lcom/android/camera/app/PlaceholderManager;->mListenerRefs:Ljava/util/ArrayList;

    return-object p0
.end method

.method private findTaskListener(Lcom/android/camera/ImageTaskManager$TaskListener;)I
    .locals 2

    const/4 v0, 0x0

    .line 84
    :goto_0
    iget-object v1, p0, Lcom/android/camera/app/PlaceholderManager;->mListenerRefs:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-ge v0, v1, :cond_1

    .line 85
    iget-object v1, p0, Lcom/android/camera/app/PlaceholderManager;->mListenerRefs:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/ref/WeakReference;

    invoke-virtual {v1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/camera/ImageTaskManager$TaskListener;

    if-eqz v1, :cond_0

    if-ne v1, p1, :cond_0

    goto :goto_1

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    const/4 v0, -0x1

    :goto_1
    return v0
.end method

.method private getListeners()Ljava/lang/Iterable;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/lang/Iterable<",
            "Lcom/android/camera/ImageTaskManager$TaskListener;",
            ">;"
        }
    .end annotation

    .line 95
    new-instance v0, Lcom/android/camera/app/PlaceholderManager$1;

    invoke-direct {v0, p0}, Lcom/android/camera/app/PlaceholderManager$1;-><init>(Lcom/android/camera/app/PlaceholderManager;)V

    return-object v0
.end method


# virtual methods
.method public addTaskListener(Lcom/android/camera/ImageTaskManager$TaskListener;)V
    .locals 3

    .line 60
    iget-object v0, p0, Lcom/android/camera/app/PlaceholderManager;->mListenerRefs:Ljava/util/ArrayList;

    monitor-enter v0

    .line 61
    :try_start_0
    invoke-direct {p0, p1}, Lcom/android/camera/app/PlaceholderManager;->findTaskListener(Lcom/android/camera/ImageTaskManager$TaskListener;)I

    move-result v1

    const/4 v2, -0x1

    if-ne v1, v2, :cond_0

    .line 62
    iget-object p0, p0, Lcom/android/camera/app/PlaceholderManager;->mListenerRefs:Ljava/util/ArrayList;

    new-instance v1, Ljava/lang/ref/WeakReference;

    invoke-direct {v1, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    invoke-virtual {p0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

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

.method public getTaskProgress(Landroid/net/Uri;)I
    .locals 0

    .line 0
    const/4 p0, 0x0

    return p0
.end method

.method public insertPlaceholder(Ljava/lang/String;[BJ)Lcom/android/camera/app/PlaceholderManager$Session;
    .locals 13

    move-object v0, p0

    move-object v12, p1

    move-object v8, p2

    if-eqz v12, :cond_3

    if-eqz v8, :cond_3

    .line 139
    new-instance v1, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v1}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    const/4 v2, 0x1

    .line 140
    iput-boolean v2, v1, Landroid/graphics/BitmapFactory$Options;->inJustDecodeBounds:Z

    const/4 v2, 0x0

    .line 141
    array-length v3, v8

    invoke-static {p2, v2, v3, v1}, Landroid/graphics/BitmapFactory;->decodeByteArray([BIILandroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    .line 142
    iget v9, v1, Landroid/graphics/BitmapFactory$Options;->outWidth:I

    .line 143
    iget v10, v1, Landroid/graphics/BitmapFactory$Options;->outHeight:I

    if-lez v9, :cond_2

    if-lez v10, :cond_2

    .line 149
    iget-object v1, v0, Lcom/android/camera/app/PlaceholderManager;->mContext:Landroid/content/Context;

    .line 150
    invoke-virtual {v1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const-string v11, "application/placeholder-image"

    move-object v2, p1

    move-wide/from16 v3, p3

    move-object v8, p2

    invoke-static/range {v1 .. v11}, Lcom/android/camera/Storage;->addImage(Landroid/content/ContentResolver;Ljava/lang/String;JLandroid/location/Location;ILcom/android/camera/exif/ExifInterface;[BIILjava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    if-nez v1, :cond_0

    const/4 v0, 0x0

    return-object v0

    .line 157
    :cond_0
    invoke-virtual {v1}, Landroid/net/Uri;->getPath()Ljava/lang/String;

    move-result-object v2

    .line 158
    iget-object v3, v0, Lcom/android/camera/app/PlaceholderManager;->mListenerRefs:Ljava/util/ArrayList;

    monitor-enter v3

    .line 159
    :try_start_0
    invoke-direct {p0}, Lcom/android/camera/app/PlaceholderManager;->getListeners()Ljava/lang/Iterable;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/android/camera/ImageTaskManager$TaskListener;

    .line 160
    invoke-interface {v4, v2, v1}, Lcom/android/camera/ImageTaskManager$TaskListener;->onTaskQueued(Ljava/lang/String;Landroid/net/Uri;)V

    goto :goto_0

    .line 162
    :cond_1
    monitor-exit v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 164
    new-instance v0, Lcom/android/camera/app/PlaceholderManager$Session;

    move-wide/from16 v2, p3

    invoke-direct {v0, p1, v1, v2, v3}, Lcom/android/camera/app/PlaceholderManager$Session;-><init>(Ljava/lang/String;Landroid/net/Uri;J)V

    return-object v0

    :catchall_0
    move-exception v0

    .line 162
    :try_start_1
    monitor-exit v3
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0

    .line 146
    :cond_2
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Image had bad height/width"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 135
    :cond_3
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Null argument passed to insertPlaceholder"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public removePlaceholder(Lcom/android/camera/app/PlaceholderManager$Session;)V
    .locals 0

    .line 182
    iget-object p0, p0, Lcom/android/camera/app/PlaceholderManager;->mContext:Landroid/content/Context;

    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    iget-object p1, p1, Lcom/android/camera/app/PlaceholderManager$Session;->outputUri:Landroid/net/Uri;

    invoke-static {p0, p1}, Lcom/android/camera/Storage;->deleteImage(Landroid/content/ContentResolver;Landroid/net/Uri;)V

    return-void
.end method

.method public removeTaskListener(Lcom/android/camera/ImageTaskManager$TaskListener;)V
    .locals 2

    .line 69
    iget-object v0, p0, Lcom/android/camera/app/PlaceholderManager;->mListenerRefs:Ljava/util/ArrayList;

    monitor-enter v0

    .line 70
    :try_start_0
    invoke-direct {p0, p1}, Lcom/android/camera/app/PlaceholderManager;->findTaskListener(Lcom/android/camera/ImageTaskManager$TaskListener;)I

    move-result p1

    const/4 v1, -0x1

    if-eq p1, v1, :cond_0

    .line 72
    iget-object p0, p0, Lcom/android/camera/app/PlaceholderManager;->mListenerRefs:Ljava/util/ArrayList;

    invoke-virtual {p0, p1}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    .line 74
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

.method public replacePlaceholder(Lcom/android/camera/app/PlaceholderManager$Session;Landroid/location/Location;ILcom/android/camera/exif/ExifInterface;[BIILjava/lang/String;)V
    .locals 14

    move-object v0, p0

    move-object v1, p1

    .line 170
    iget-object v2, v1, Lcom/android/camera/app/PlaceholderManager$Session;->outputUri:Landroid/net/Uri;

    iget-object v3, v0, Lcom/android/camera/app/PlaceholderManager;->mContext:Landroid/content/Context;

    invoke-virtual {v3}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v3

    iget-object v4, v1, Lcom/android/camera/app/PlaceholderManager$Session;->outputTitle:Ljava/lang/String;

    iget-wide v5, v1, Lcom/android/camera/app/PlaceholderManager$Session;->time:J

    move-object/from16 v7, p2

    move/from16 v8, p3

    move-object/from16 v9, p4

    move-object/from16 v10, p5

    move/from16 v11, p6

    move/from16 v12, p7

    move-object/from16 v13, p8

    invoke-static/range {v2 .. v13}, Lcom/android/camera/Storage;->updateImage(Landroid/net/Uri;Landroid/content/ContentResolver;Ljava/lang/String;JLandroid/location/Location;ILcom/android/camera/exif/ExifInterface;[BIILjava/lang/String;)V

    .line 173
    iget-object v2, v0, Lcom/android/camera/app/PlaceholderManager;->mListenerRefs:Ljava/util/ArrayList;

    monitor-enter v2

    .line 174
    :try_start_0
    invoke-direct {p0}, Lcom/android/camera/app/PlaceholderManager;->getListeners()Ljava/lang/Iterable;

    move-result-object v3

    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_0

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/android/camera/ImageTaskManager$TaskListener;

    .line 175
    iget-object v5, v1, Lcom/android/camera/app/PlaceholderManager$Session;->outputUri:Landroid/net/Uri;

    invoke-virtual {v5}, Landroid/net/Uri;->getPath()Ljava/lang/String;

    move-result-object v5

    iget-object v6, v1, Lcom/android/camera/app/PlaceholderManager$Session;->outputUri:Landroid/net/Uri;

    invoke-interface {v4, v5, v6}, Lcom/android/camera/ImageTaskManager$TaskListener;->onTaskDone(Ljava/lang/String;Landroid/net/Uri;)V

    goto :goto_0

    .line 177
    :cond_0
    monitor-exit v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 178
    iget-object v0, v0, Lcom/android/camera/app/PlaceholderManager;->mContext:Landroid/content/Context;

    iget-object v1, v1, Lcom/android/camera/app/PlaceholderManager$Session;->outputUri:Landroid/net/Uri;

    invoke-static {v0, v1}, Lcom/android/camera/util/CameraUtil;->broadcastNewPicture(Landroid/content/Context;Landroid/net/Uri;)V

    return-void

    :catchall_0
    move-exception v0

    .line 177
    :try_start_1
    monitor-exit v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method
