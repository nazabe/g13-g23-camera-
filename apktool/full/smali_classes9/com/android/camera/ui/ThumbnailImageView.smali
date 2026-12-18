.class public Lcom/android/camera/ui/ThumbnailImageView;
.super Lcom/android/camera/ui/RoundRotateImageView;
.source "ThumbnailImageView.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "ThumbnailImageView"


# instance fields
.field private isVideoThumbnail:Z

.field private mThumbVideo:Lcom/android/camera/ui/RotateImageView;

.field updaterunnable:Ljava/lang/Runnable;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 17
    invoke-direct {p0, p1}, Lcom/android/camera/ui/RoundRotateImageView;-><init>(Landroid/content/Context;)V

    const/4 p1, 0x0

    .line 9
    iput-boolean p1, p0, Lcom/android/camera/ui/ThumbnailImageView;->isVideoThumbnail:Z

    .line 43
    new-instance p1, Lcom/android/camera/ui/ThumbnailImageView$1;

    invoke-direct {p1, p0}, Lcom/android/camera/ui/ThumbnailImageView$1;-><init>(Lcom/android/camera/ui/ThumbnailImageView;)V

    iput-object p1, p0, Lcom/android/camera/ui/ThumbnailImageView;->updaterunnable:Ljava/lang/Runnable;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    .line 13
    invoke-direct {p0, p1, p2}, Lcom/android/camera/ui/RoundRotateImageView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/4 p1, 0x0

    .line 9
    iput-boolean p1, p0, Lcom/android/camera/ui/ThumbnailImageView;->isVideoThumbnail:Z

    .line 43
    new-instance p1, Lcom/android/camera/ui/ThumbnailImageView$1;

    invoke-direct {p1, p0}, Lcom/android/camera/ui/ThumbnailImageView$1;-><init>(Lcom/android/camera/ui/ThumbnailImageView;)V

    iput-object p1, p0, Lcom/android/camera/ui/ThumbnailImageView;->updaterunnable:Ljava/lang/Runnable;

    return-void
.end method

.method private updateVisibility()V
    .locals 1

    .line 31
    iget-object v0, p0, Lcom/android/camera/ui/ThumbnailImageView;->updaterunnable:Ljava/lang/Runnable;

    invoke-virtual {p0, v0}, Landroid/widget/ImageView;->post(Ljava/lang/Runnable;)Z

    return-void
.end method


# virtual methods
.method public getThumbVideo()Lcom/android/camera/ui/RotateImageView;
    .locals 0

    .line 35
    iget-object p0, p0, Lcom/android/camera/ui/ThumbnailImageView;->mThumbVideo:Lcom/android/camera/ui/RotateImageView;

    return-object p0
.end method

.method public isVideoThumbnail()Z
    .locals 0

    .line 21
    iget-boolean p0, p0, Lcom/android/camera/ui/ThumbnailImageView;->isVideoThumbnail:Z

    return p0
.end method

.method public setThumbVideo(Lcom/android/camera/ui/RotateImageView;)V
    .locals 0

    .line 39
    iput-object p1, p0, Lcom/android/camera/ui/ThumbnailImageView;->mThumbVideo:Lcom/android/camera/ui/RotateImageView;

    .line 40
    invoke-direct {p0}, Lcom/android/camera/ui/ThumbnailImageView;->updateVisibility()V

    return-void
.end method

.method public setVideoThumbnail(Z)V
    .locals 2

    .line 25
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "setVideoThumbnail: videoThumbnail="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "ThumbnailImageView"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 26
    iput-boolean p1, p0, Lcom/android/camera/ui/ThumbnailImageView;->isVideoThumbnail:Z

    .line 27
    invoke-direct {p0}, Lcom/android/camera/ui/ThumbnailImageView;->updateVisibility()V

    return-void
.end method

.method public setVisibility(I)V
    .locals 2

    .line 52
    invoke-super {p0, p1}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 53
    iget-object v0, p0, Lcom/android/camera/ui/ThumbnailImageView;->mThumbVideo:Lcom/android/camera/ui/RotateImageView;

    if-eqz v0, :cond_1

    const-string v1, "ThumbnailImageView"

    if-nez p1, :cond_0

    .line 54
    iget-boolean p0, p0, Lcom/android/camera/ui/ThumbnailImageView;->isVideoThumbnail:Z

    if-eqz p0, :cond_0

    const/4 p0, 0x0

    .line 55
    invoke-virtual {v0, p0}, Landroid/widget/ImageView;->setVisibility(I)V

    const-string p0, "setVisibility: mThumbVideo VISIBLE"

    .line 56
    invoke-static {v1, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    :cond_0
    const/16 p0, 0x8

    .line 58
    invoke-virtual {v0, p0}, Landroid/widget/ImageView;->setVisibility(I)V

    const-string p0, "setVisibility: mThumbVideo GONE"

    .line 59
    invoke-static {v1, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1
    :goto_0
    return-void
.end method
