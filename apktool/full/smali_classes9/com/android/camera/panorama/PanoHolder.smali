.class public Lcom/android/camera/panorama/PanoHolder;
.super Ljava/lang/Object;
.source "PanoHolder.java"


# static fields
.field public static final BOTTOM_TO_TOP_ERROR:I = 0x1

.field public static final LEFT_TO_RIGHT:I = 0x3

.field public static final RIGHT_TO_LEFT:I = 0x2

.field public static final STATUS_LITTLE_QUICK:I = 0x4

.field public static final TOP_TO_BOTTOM_ERROR:I


# instance fields
.field private mBottom:I

.field private mDirection:I

.field private mHeight:I

.field private mIsThumb:I

.field private mLeft:I

.field private mRight:I

.field private mShakeStatus:I

.field private mShakeX:I

.field private mShakeY:I

.field private mThumbnail:Landroid/graphics/Bitmap;

.field private mTop:I

.field private mWidth:I


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 11
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, -0x1

    .line 12
    iput v0, p0, Lcom/android/camera/panorama/PanoHolder;->mIsThumb:I

    .line 28
    iput v0, p0, Lcom/android/camera/panorama/PanoHolder;->mDirection:I

    .line 29
    iput v0, p0, Lcom/android/camera/panorama/PanoHolder;->mShakeStatus:I

    const/4 v0, 0x0

    .line 30
    iput v0, p0, Lcom/android/camera/panorama/PanoHolder;->mShakeX:I

    .line 31
    iput v0, p0, Lcom/android/camera/panorama/PanoHolder;->mShakeY:I

    const/4 v0, 0x0

    .line 32
    iput-object v0, p0, Lcom/android/camera/panorama/PanoHolder;->mThumbnail:Landroid/graphics/Bitmap;

    return-void
.end method


# virtual methods
.method public getBottom()I
    .locals 0

    .line 88
    iget p0, p0, Lcom/android/camera/panorama/PanoHolder;->mBottom:I

    return p0
.end method

.method public getDirection()I
    .locals 0

    .line 96
    iget p0, p0, Lcom/android/camera/panorama/PanoHolder;->mDirection:I

    return p0
.end method

.method public getHeight()I
    .locals 0

    .line 56
    iget p0, p0, Lcom/android/camera/panorama/PanoHolder;->mHeight:I

    return p0
.end method

.method public getIsThumb()I
    .locals 0

    .line 40
    iget p0, p0, Lcom/android/camera/panorama/PanoHolder;->mIsThumb:I

    return p0
.end method

.method public getLeft()I
    .locals 0

    .line 64
    iget p0, p0, Lcom/android/camera/panorama/PanoHolder;->mLeft:I

    return p0
.end method

.method public getRight()I
    .locals 0

    .line 80
    iget p0, p0, Lcom/android/camera/panorama/PanoHolder;->mRight:I

    return p0
.end method

.method public getShakeStatus()I
    .locals 0

    .line 104
    iget p0, p0, Lcom/android/camera/panorama/PanoHolder;->mShakeStatus:I

    return p0
.end method

.method public getShakeX()I
    .locals 0

    .line 112
    iget p0, p0, Lcom/android/camera/panorama/PanoHolder;->mShakeX:I

    return p0
.end method

.method public getShakeY()I
    .locals 0

    .line 120
    iget p0, p0, Lcom/android/camera/panorama/PanoHolder;->mShakeY:I

    return p0
.end method

.method public getThumbnail()Landroid/graphics/Bitmap;
    .locals 0

    .line 128
    iget-object p0, p0, Lcom/android/camera/panorama/PanoHolder;->mThumbnail:Landroid/graphics/Bitmap;

    return-object p0
.end method

.method public getTop()I
    .locals 0

    .line 72
    iget p0, p0, Lcom/android/camera/panorama/PanoHolder;->mTop:I

    return p0
.end method

.method public getWidth()I
    .locals 0

    .line 48
    iget p0, p0, Lcom/android/camera/panorama/PanoHolder;->mWidth:I

    return p0
.end method

.method public isBigImage()Z
    .locals 1

    .line 140
    iget p0, p0, Lcom/android/camera/panorama/PanoHolder;->mIsThumb:I

    const/4 v0, 0x1

    if-ne p0, v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public isDirection(I)Z
    .locals 0

    .line 132
    iget p0, p0, Lcom/android/camera/panorama/PanoHolder;->mDirection:I

    if-ne p0, p1, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public isThumb()Z
    .locals 0

    .line 136
    iget p0, p0, Lcom/android/camera/panorama/PanoHolder;->mIsThumb:I

    if-nez p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public setBottom(I)V
    .locals 0

    .line 84
    iput p1, p0, Lcom/android/camera/panorama/PanoHolder;->mBottom:I

    return-void
.end method

.method public setDirection(I)V
    .locals 0

    .line 92
    iput p1, p0, Lcom/android/camera/panorama/PanoHolder;->mDirection:I

    return-void
.end method

.method public setHeight(I)V
    .locals 0

    .line 52
    iput p1, p0, Lcom/android/camera/panorama/PanoHolder;->mHeight:I

    return-void
.end method

.method public setIsThumb(I)V
    .locals 0

    .line 36
    iput p1, p0, Lcom/android/camera/panorama/PanoHolder;->mIsThumb:I

    return-void
.end method

.method public setLeft(I)V
    .locals 0

    .line 60
    iput p1, p0, Lcom/android/camera/panorama/PanoHolder;->mLeft:I

    return-void
.end method

.method public setRight(I)V
    .locals 0

    .line 76
    iput p1, p0, Lcom/android/camera/panorama/PanoHolder;->mRight:I

    return-void
.end method

.method public setShakeStatus(I)V
    .locals 0

    .line 100
    iput p1, p0, Lcom/android/camera/panorama/PanoHolder;->mShakeStatus:I

    return-void
.end method

.method public setShakeX(I)V
    .locals 0

    .line 108
    iput p1, p0, Lcom/android/camera/panorama/PanoHolder;->mShakeX:I

    return-void
.end method

.method public setShakeY(I)V
    .locals 0

    .line 116
    iput p1, p0, Lcom/android/camera/panorama/PanoHolder;->mShakeY:I

    return-void
.end method

.method public setThumbnail(Landroid/graphics/Bitmap;)V
    .locals 0

    .line 124
    iput-object p1, p0, Lcom/android/camera/panorama/PanoHolder;->mThumbnail:Landroid/graphics/Bitmap;

    return-void
.end method

.method public setTop(I)V
    .locals 0

    .line 68
    iput p1, p0, Lcom/android/camera/panorama/PanoHolder;->mTop:I

    return-void
.end method

.method public setWidth(I)V
    .locals 0

    .line 44
    iput p1, p0, Lcom/android/camera/panorama/PanoHolder;->mWidth:I

    return-void
.end method
