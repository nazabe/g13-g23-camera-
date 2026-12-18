.class public Lcom/android/camera/app/PanoramaStitchingManager;
.super Ljava/lang/Object;
.source "PanoramaStitchingManager.java"

# interfaces
.implements Lcom/android/camera/ImageTaskManager;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 26
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public addTaskListener(Lcom/android/camera/ImageTaskManager$TaskListener;)V
    .locals 0

    .line 0
    return-void
.end method

.method public getTaskProgress(Landroid/net/Uri;)I
    .locals 0

    .line 0
    const/4 p0, -0x1

    return p0
.end method

.method public removeTaskListener(Lcom/android/camera/ImageTaskManager$TaskListener;)V
    .locals 0

    .line 0
    return-void
.end method
