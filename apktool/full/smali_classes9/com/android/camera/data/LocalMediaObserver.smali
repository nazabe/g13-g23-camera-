.class public Lcom/android/camera/data/LocalMediaObserver;
.super Landroid/database/ContentObserver;
.source "LocalMediaObserver.java"


# instance fields
.field private mActivityPaused:Z

.field private mMediaDataChangedDuringPause:Z


# direct methods
.method public constructor <init>()V
    .locals 1

    const/4 v0, 0x0

    .line 31
    invoke-direct {p0, v0}, Landroid/database/ContentObserver;-><init>(Landroid/os/Handler;)V

    const/4 v0, 0x0

    .line 27
    iput-boolean v0, p0, Lcom/android/camera/data/LocalMediaObserver;->mActivityPaused:Z

    .line 28
    iput-boolean v0, p0, Lcom/android/camera/data/LocalMediaObserver;->mMediaDataChangedDuringPause:Z

    return-void
.end method


# virtual methods
.method public isMediaDataChangedDuringPause()Z
    .locals 0

    .line 53
    iget-boolean p0, p0, Lcom/android/camera/data/LocalMediaObserver;->mMediaDataChangedDuringPause:Z

    return p0
.end method

.method public onChange(Z)V
    .locals 0

    .line 40
    iget-boolean p1, p0, Lcom/android/camera/data/LocalMediaObserver;->mActivityPaused:Z

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    .line 41
    iput-boolean p1, p0, Lcom/android/camera/data/LocalMediaObserver;->mMediaDataChangedDuringPause:Z

    :cond_0
    return-void
.end method

.method public setActivityPaused(Z)V
    .locals 0

    .line 46
    iput-boolean p1, p0, Lcom/android/camera/data/LocalMediaObserver;->mActivityPaused:Z

    if-nez p1, :cond_0

    const/4 p1, 0x0

    .line 48
    iput-boolean p1, p0, Lcom/android/camera/data/LocalMediaObserver;->mMediaDataChangedDuringPause:Z

    :cond_0
    return-void
.end method
