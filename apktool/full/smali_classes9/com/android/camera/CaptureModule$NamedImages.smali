.class public Lcom/android/camera/CaptureModule$NamedImages;
.super Ljava/lang/Object;
.source "CaptureModule.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/camera/CaptureModule;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "NamedImages"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/camera/CaptureModule$NamedImages$NamedEntity;
    }
.end annotation


# instance fields
.field private mQueue:Ljava/util/Vector;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Vector<",
            "Lcom/android/camera/CaptureModule$NamedImages$NamedEntity;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 10321
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 10322
    new-instance v0, Ljava/util/Vector;

    invoke-direct {v0}, Ljava/util/Vector;-><init>()V

    iput-object v0, p0, Lcom/android/camera/CaptureModule$NamedImages;->mQueue:Ljava/util/Vector;

    return-void
.end method


# virtual methods
.method public clear()V
    .locals 2

    .line 10342
    iget-object v0, p0, Lcom/android/camera/CaptureModule$NamedImages;->mQueue:Ljava/util/Vector;

    monitor-enter v0

    .line 10343
    :try_start_0
    iget-object v1, p0, Lcom/android/camera/CaptureModule$NamedImages;->mQueue:Ljava/util/Vector;

    invoke-virtual {v1}, Ljava/util/Vector;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_0

    .line 10344
    iget-object p0, p0, Lcom/android/camera/CaptureModule$NamedImages;->mQueue:Ljava/util/Vector;

    invoke-virtual {p0}, Ljava/util/Vector;->clear()V

    .line 10346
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

.method public getNextNameEntity()Lcom/android/camera/CaptureModule$NamedImages$NamedEntity;
    .locals 2

    .line 10333
    iget-object v0, p0, Lcom/android/camera/CaptureModule$NamedImages;->mQueue:Ljava/util/Vector;

    monitor-enter v0

    .line 10334
    :try_start_0
    iget-object v1, p0, Lcom/android/camera/CaptureModule$NamedImages;->mQueue:Ljava/util/Vector;

    invoke-virtual {v1}, Ljava/util/Vector;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_0

    .line 10335
    iget-object p0, p0, Lcom/android/camera/CaptureModule$NamedImages;->mQueue:Ljava/util/Vector;

    const/4 v1, 0x0

    invoke-virtual {p0, v1}, Ljava/util/Vector;->remove(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/camera/CaptureModule$NamedImages$NamedEntity;

    monitor-exit v0

    return-object p0

    .line 10337
    :cond_0
    monitor-exit v0

    const/4 p0, 0x0

    return-object p0

    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method

.method public nameNewImage(J)V
    .locals 2

    .line 10326
    new-instance v0, Lcom/android/camera/CaptureModule$NamedImages$NamedEntity;

    invoke-direct {v0}, Lcom/android/camera/CaptureModule$NamedImages$NamedEntity;-><init>()V

    .line 10327
    invoke-static {p1, p2}, Lcom/android/camera/util/CameraUtil;->createJpegName(J)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/android/camera/CaptureModule$NamedImages$NamedEntity;->title:Ljava/lang/String;

    .line 10328
    iput-wide p1, v0, Lcom/android/camera/CaptureModule$NamedImages$NamedEntity;->date:J

    .line 10329
    iget-object p0, p0, Lcom/android/camera/CaptureModule$NamedImages;->mQueue:Ljava/util/Vector;

    invoke-virtual {p0, v0}, Ljava/util/Vector;->add(Ljava/lang/Object;)Z

    return-void
.end method
