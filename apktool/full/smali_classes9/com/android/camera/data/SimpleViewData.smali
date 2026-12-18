.class public Lcom/android/camera/data/SimpleViewData;
.super Ljava/lang/Object;
.source "SimpleViewData.java"

# interfaces
.implements Lcom/android/camera/data/LocalData;


# static fields
.field private static final TAG:Ljava/lang/String; = "CAM_SimpleViewData"


# instance fields
.field private final mDateAdded:J

.field private final mDateModified:J

.field private final mDateTaken:J

.field private final mHeight:I

.field private final mView:Landroid/view/View;

.field private final mVoicePicture:Z

.field private final mWidth:I


# direct methods
.method public constructor <init>(Landroid/view/View;IIIII)V
    .locals 0

    .line 45
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 46
    iput-object p1, p0, Lcom/android/camera/data/SimpleViewData;->mView:Landroid/view/View;

    .line 47
    iput p2, p0, Lcom/android/camera/data/SimpleViewData;->mWidth:I

    .line 48
    iput p3, p0, Lcom/android/camera/data/SimpleViewData;->mHeight:I

    int-to-long p1, p4

    .line 49
    iput-wide p1, p0, Lcom/android/camera/data/SimpleViewData;->mDateTaken:J

    int-to-long p1, p5

    .line 50
    iput-wide p1, p0, Lcom/android/camera/data/SimpleViewData;->mDateAdded:J

    int-to-long p1, p6

    .line 51
    iput-wide p1, p0, Lcom/android/camera/data/SimpleViewData;->mDateModified:J

    const/4 p1, 0x0

    .line 52
    iput-boolean p1, p0, Lcom/android/camera/data/SimpleViewData;->mVoicePicture:Z

    return-void
.end method


# virtual methods
.method public canSwipeInFullScreen()Z
    .locals 0

    .line 0
    const/4 p0, 0x1

    return p0
.end method

.method public delete(Landroid/content/Context;)Z
    .locals 0

    .line 0
    const/4 p0, 0x0

    return p0
.end method

.method public getContentId()J
    .locals 2

    .line 0
    const-wide/16 v0, -0x1

    return-wide v0
.end method

.method public getContentUri()Landroid/net/Uri;
    .locals 0

    .line 102
    sget-object p0, Landroid/net/Uri;->EMPTY:Landroid/net/Uri;

    return-object p0
.end method

.method public getDateAdded()J
    .locals 2

    .line 62
    iget-wide v0, p0, Lcom/android/camera/data/SimpleViewData;->mDateAdded:J

    return-wide v0
.end method

.method public getDateModified()J
    .locals 2

    .line 67
    iget-wide v0, p0, Lcom/android/camera/data/SimpleViewData;->mDateModified:J

    return-wide v0
.end method

.method public getDateTaken()J
    .locals 2

    .line 57
    iget-wide v0, p0, Lcom/android/camera/data/SimpleViewData;->mDateTaken:J

    return-wide v0
.end method

.method public getHeight()I
    .locals 0

    .line 82
    iget p0, p0, Lcom/android/camera/data/SimpleViewData;->mHeight:I

    return p0
.end method

.method public getIsVoicePicture()Z
    .locals 0

    .line 212
    iget-boolean p0, p0, Lcom/android/camera/data/SimpleViewData;->mVoicePicture:Z

    return p0
.end method

.method public getLatLong()[D
    .locals 0

    .line 0
    const/4 p0, 0x0

    return-object p0
.end method

.method public getLocalDataType()I
    .locals 0

    .line 0
    const/4 p0, 0x2

    return p0
.end method

.method public getMediaDetails(Landroid/content/Context;)Lcom/android/camera/data/MediaDetails;
    .locals 0

    .line 0
    const/4 p0, 0x0

    return-object p0
.end method

.method public getMimeType()Ljava/lang/String;
    .locals 0

    .line 0
    const/4 p0, 0x0

    return-object p0
.end method

.method public getOrientation()I
    .locals 0

    .line 0
    const/4 p0, 0x0

    return p0
.end method

.method public getPath()Ljava/lang/String;
    .locals 0

    .line 0
    const-string p0, ""

    return-object p0
.end method

.method public getSizeInBytes()J
    .locals 2

    .line 0
    const-wide/16 v0, 0x0

    return-wide v0
.end method

.method public getTitle()Ljava/lang/String;
    .locals 0

    .line 0
    const-string p0, ""

    return-object p0
.end method

.method public getView(Landroid/app/Activity;IILandroid/graphics/drawable/Drawable;Lcom/android/camera/data/LocalDataAdapter;)Landroid/view/View;
    .locals 0

    .line 133
    iget-object p0, p0, Lcom/android/camera/data/SimpleViewData;->mView:Landroid/view/View;

    return-object p0
.end method

.method public getViewType()I
    .locals 0

    .line 0
    const/4 p0, 0x2

    return p0
.end method

.method public getWidth()I
    .locals 0

    .line 77
    iget p0, p0, Lcom/android/camera/data/SimpleViewData;->mWidth:I

    return p0
.end method

.method public isDataActionSupported(I)Z
    .locals 0

    .line 0
    const/4 p0, 0x0

    return p0
.end method

.method public isGifPhoto()Z
    .locals 0

    .line 0
    const/4 p0, 0x0

    return p0
.end method

.method public isPhoto()Z
    .locals 0

    .line 0
    const/4 p0, 0x0

    return p0
.end method

.method public isPhotoSphere(Landroid/content/Context;Lcom/android/camera/ui/FilmStripView$ImageData$PanoramaSupportCallback;)V
    .locals 0

    const/4 p0, 0x0

    .line 149
    invoke-interface {p2, p0, p0}, Lcom/android/camera/ui/FilmStripView$ImageData$PanoramaSupportCallback;->panoramaInfoAvailable(ZZ)V

    return-void
.end method

.method public isUIActionSupported(I)Z
    .locals 0

    .line 0
    const/4 p0, 0x0

    return p0
.end method

.method public onFullScreen(Z)V
    .locals 0

    .line 0
    return-void
.end method

.method public prepare()V
    .locals 0

    .line 0
    return-void
.end method

.method public recycle()V
    .locals 0

    .line 0
    return-void
.end method

.method public refresh(Landroid/content/ContentResolver;)Lcom/android/camera/data/LocalData;
    .locals 0

    .line 0
    const/4 p0, 0x0

    return-object p0
.end method

.method public rotate90Degrees(Landroid/content/Context;Lcom/android/camera/data/LocalDataAdapter;IZ)Z
    .locals 0

    const-string p0, "CAM_SimpleViewData"

    const-string p1, "Unexpected call in rotate90Degrees()"

    .line 196
    invoke-static {p0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    return p0
.end method

.method public viewPhotoSphere(Lcom/android/camera/util/PhotoSphereHelper$PanoramaViewHelper;)V
    .locals 0

    .line 0
    return-void
.end method
