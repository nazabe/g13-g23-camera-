.class public Lcom/android/camera/panorama/UvPanoProcessResult;
.super Ljava/lang/Object;
.source "UvPanoProcessResult.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "UvPanoProcessResult"


# instance fields
.field public ShakeY:I

.field public bottom:I

.field public direction:I

.field public height:I

.field public imageData:[B

.field public isThumb:I

.field public left:I

.field public right:I

.field public shakeStatus:I

.field public shakeX:I

.field public top:I

.field public width:I


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 23
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 11
    iput v0, p0, Lcom/android/camera/panorama/UvPanoProcessResult;->isThumb:I

    .line 12
    iput v0, p0, Lcom/android/camera/panorama/UvPanoProcessResult;->width:I

    .line 13
    iput v0, p0, Lcom/android/camera/panorama/UvPanoProcessResult;->height:I

    .line 14
    iput v0, p0, Lcom/android/camera/panorama/UvPanoProcessResult;->left:I

    .line 15
    iput v0, p0, Lcom/android/camera/panorama/UvPanoProcessResult;->top:I

    .line 16
    iput v0, p0, Lcom/android/camera/panorama/UvPanoProcessResult;->right:I

    .line 17
    iput v0, p0, Lcom/android/camera/panorama/UvPanoProcessResult;->bottom:I

    .line 18
    iput v0, p0, Lcom/android/camera/panorama/UvPanoProcessResult;->direction:I

    .line 19
    iput v0, p0, Lcom/android/camera/panorama/UvPanoProcessResult;->shakeStatus:I

    .line 20
    iput v0, p0, Lcom/android/camera/panorama/UvPanoProcessResult;->shakeX:I

    .line 21
    iput v0, p0, Lcom/android/camera/panorama/UvPanoProcessResult;->ShakeY:I

    return-void
.end method
