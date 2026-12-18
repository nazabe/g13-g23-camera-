.class public Lcom/android/camera/data/CameraPreviewData;
.super Lcom/android/camera/data/SimpleViewData;
.source "CameraPreviewData.java"


# instance fields
.field private mPreviewLocked:Z


# direct methods
.method public constructor <init>(Landroid/view/View;II)V
    .locals 7

    const/4 v4, -0x1

    const/4 v5, -0x1

    const/4 v6, -0x1

    move-object v0, p0

    move-object v1, p1

    move v2, p2

    move v3, p3

    .line 38
    invoke-direct/range {v0 .. v6}, Lcom/android/camera/data/SimpleViewData;-><init>(Landroid/view/View;IIIII)V

    const/4 p1, 0x1

    .line 39
    iput-boolean p1, p0, Lcom/android/camera/data/CameraPreviewData;->mPreviewLocked:Z

    return-void
.end method


# virtual methods
.method public canSwipeInFullScreen()Z
    .locals 0

    .line 54
    iget-boolean p0, p0, Lcom/android/camera/data/CameraPreviewData;->mPreviewLocked:Z

    xor-int/lit8 p0, p0, 0x1

    return p0
.end method

.method public getLocalDataType()I
    .locals 0

    .line 0
    const/4 p0, 0x1

    return p0
.end method

.method public getViewType()I
    .locals 0

    .line 0
    const/4 p0, 0x1

    return p0
.end method

.method public lockPreview(Z)V
    .locals 0

    .line 66
    iput-boolean p1, p0, Lcom/android/camera/data/CameraPreviewData;->mPreviewLocked:Z

    return-void
.end method
