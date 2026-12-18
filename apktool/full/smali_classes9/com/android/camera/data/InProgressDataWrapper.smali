.class public Lcom/android/camera/data/InProgressDataWrapper;
.super Ljava/lang/Object;
.source "InProgressDataWrapper.java"

# interfaces
.implements Lcom/android/camera/data/LocalData;


# instance fields
.field private mHasProgressBar:Z

.field final mLocalData:Lcom/android/camera/data/LocalData;


# direct methods
.method public constructor <init>(Lcom/android/camera/data/LocalData;)V
    .locals 0

    .line 41
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 42
    iput-object p1, p0, Lcom/android/camera/data/InProgressDataWrapper;->mLocalData:Lcom/android/camera/data/LocalData;

    return-void
.end method

.method public constructor <init>(Lcom/android/camera/data/LocalData;Z)V
    .locals 0

    .line 46
    invoke-direct {p0, p1}, Lcom/android/camera/data/InProgressDataWrapper;-><init>(Lcom/android/camera/data/LocalData;)V

    .line 47
    iput-boolean p2, p0, Lcom/android/camera/data/InProgressDataWrapper;->mHasProgressBar:Z

    return-void
.end method


# virtual methods
.method public canSwipeInFullScreen()Z
    .locals 0

    .line 115
    iget-object p0, p0, Lcom/android/camera/data/InProgressDataWrapper;->mLocalData:Lcom/android/camera/data/LocalData;

    invoke-interface {p0}, Lcom/android/camera/data/LocalData;->canSwipeInFullScreen()Z

    move-result p0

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

    .line 151
    iget-object p0, p0, Lcom/android/camera/data/InProgressDataWrapper;->mLocalData:Lcom/android/camera/data/LocalData;

    invoke-interface {p0}, Lcom/android/camera/data/LocalData;->getContentId()J

    move-result-wide v0

    return-wide v0
.end method

.method public getContentUri()Landroid/net/Uri;
    .locals 0

    .line 216
    iget-object p0, p0, Lcom/android/camera/data/InProgressDataWrapper;->mLocalData:Lcom/android/camera/data/LocalData;

    invoke-interface {p0}, Lcom/android/camera/ui/FilmStripView$ImageData;->getContentUri()Landroid/net/Uri;

    move-result-object p0

    return-object p0
.end method

.method public getDateAdded()J
    .locals 2

    .line 76
    iget-object p0, p0, Lcom/android/camera/data/InProgressDataWrapper;->mLocalData:Lcom/android/camera/data/LocalData;

    invoke-interface {p0}, Lcom/android/camera/data/LocalData;->getDateAdded()J

    move-result-wide v0

    return-wide v0
.end method

.method public getDateModified()J
    .locals 2

    .line 81
    iget-object p0, p0, Lcom/android/camera/data/InProgressDataWrapper;->mLocalData:Lcom/android/camera/data/LocalData;

    invoke-interface {p0}, Lcom/android/camera/data/LocalData;->getLocalDataType()I

    move-result p0

    int-to-long v0, p0

    return-wide v0
.end method

.method public getDateTaken()J
    .locals 2

    .line 71
    iget-object p0, p0, Lcom/android/camera/data/InProgressDataWrapper;->mLocalData:Lcom/android/camera/data/LocalData;

    invoke-interface {p0}, Lcom/android/camera/data/LocalData;->getDateTaken()J

    move-result-wide v0

    return-wide v0
.end method

.method public getHeight()I
    .locals 0

    .line 161
    iget-object p0, p0, Lcom/android/camera/data/InProgressDataWrapper;->mLocalData:Lcom/android/camera/data/LocalData;

    invoke-interface {p0}, Lcom/android/camera/ui/FilmStripView$ImageData;->getHeight()I

    move-result p0

    return p0
.end method

.method public getIsVoicePicture()Z
    .locals 0

    .line 221
    iget-object p0, p0, Lcom/android/camera/data/InProgressDataWrapper;->mLocalData:Lcom/android/camera/data/LocalData;

    invoke-interface {p0}, Lcom/android/camera/data/LocalData;->getIsVoicePicture()Z

    move-result p0

    return p0
.end method

.method public getLatLong()[D
    .locals 0

    .line 176
    iget-object p0, p0, Lcom/android/camera/data/InProgressDataWrapper;->mLocalData:Lcom/android/camera/data/LocalData;

    invoke-interface {p0}, Lcom/android/camera/ui/FilmStripView$ImageData;->getLatLong()[D

    move-result-object p0

    return-object p0
.end method

.method public getLocalDataType()I
    .locals 0

    .line 0
    const/4 p0, 0x7

    return p0
.end method

.method public getMediaDetails(Landroid/content/Context;)Lcom/android/camera/data/MediaDetails;
    .locals 0

    .line 130
    iget-object p0, p0, Lcom/android/camera/data/InProgressDataWrapper;->mLocalData:Lcom/android/camera/data/LocalData;

    invoke-interface {p0, p1}, Lcom/android/camera/data/LocalData;->getMediaDetails(Landroid/content/Context;)Lcom/android/camera/data/MediaDetails;

    move-result-object p0

    return-object p0
.end method

.method public getMimeType()Ljava/lang/String;
    .locals 0

    .line 125
    iget-object p0, p0, Lcom/android/camera/data/InProgressDataWrapper;->mLocalData:Lcom/android/camera/data/LocalData;

    invoke-interface {p0}, Lcom/android/camera/data/LocalData;->getMimeType()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getOrientation()I
    .locals 0

    .line 166
    iget-object p0, p0, Lcom/android/camera/data/InProgressDataWrapper;->mLocalData:Lcom/android/camera/data/LocalData;

    invoke-interface {p0}, Lcom/android/camera/ui/FilmStripView$ImageData;->getOrientation()I

    move-result p0

    return p0
.end method

.method public getPath()Ljava/lang/String;
    .locals 0

    .line 120
    iget-object p0, p0, Lcom/android/camera/data/InProgressDataWrapper;->mLocalData:Lcom/android/camera/data/LocalData;

    invoke-interface {p0}, Lcom/android/camera/data/LocalData;->getPath()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getSizeInBytes()J
    .locals 2

    .line 141
    iget-object p0, p0, Lcom/android/camera/data/InProgressDataWrapper;->mLocalData:Lcom/android/camera/data/LocalData;

    invoke-interface {p0}, Lcom/android/camera/data/LocalData;->getSizeInBytes()J

    move-result-wide v0

    return-wide v0
.end method

.method public getTitle()Ljava/lang/String;
    .locals 0

    .line 86
    iget-object p0, p0, Lcom/android/camera/data/InProgressDataWrapper;->mLocalData:Lcom/android/camera/data/LocalData;

    invoke-interface {p0}, Lcom/android/camera/data/LocalData;->getTitle()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getView(Landroid/app/Activity;IILandroid/graphics/drawable/Drawable;Lcom/android/camera/data/LocalDataAdapter;)Landroid/view/View;
    .locals 6

    .line 54
    iget-object v0, p0, Lcom/android/camera/data/InProgressDataWrapper;->mLocalData:Lcom/android/camera/data/LocalData;

    move-object v1, p1

    move v2, p2

    move v3, p3

    move-object v4, p4

    move-object v5, p5

    invoke-interface/range {v0 .. v5}, Lcom/android/camera/data/LocalData;->getView(Landroid/app/Activity;IILandroid/graphics/drawable/Drawable;Lcom/android/camera/data/LocalDataAdapter;)Landroid/view/View;

    move-result-object p4

    .line 56
    iget-boolean p0, p0, Lcom/android/camera/data/InProgressDataWrapper;->mHasProgressBar:Z

    if-eqz p0, :cond_0

    .line 58
    new-instance p0, Landroid/widget/FrameLayout;

    invoke-direct {p0, p1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 59
    new-instance p5, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {p5, p2, p3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p0, p5}, Landroid/widget/FrameLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 60
    invoke-virtual {p0, p4}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V

    .line 61
    invoke-virtual {p1}, Landroid/app/Activity;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object p1

    const p2, 0x7f0c00bd

    .line 62
    invoke-virtual {p1, p2, p0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    return-object p0

    :cond_0
    return-object p4
.end method

.method public getViewType()I
    .locals 0

    .line 171
    iget-object p0, p0, Lcom/android/camera/data/InProgressDataWrapper;->mLocalData:Lcom/android/camera/data/LocalData;

    invoke-interface {p0}, Lcom/android/camera/ui/FilmStripView$ImageData;->getViewType()I

    move-result p0

    return p0
.end method

.method public getWidth()I
    .locals 0

    .line 156
    iget-object p0, p0, Lcom/android/camera/data/InProgressDataWrapper;->mLocalData:Lcom/android/camera/data/LocalData;

    invoke-interface {p0}, Lcom/android/camera/ui/FilmStripView$ImageData;->getWidth()I

    move-result p0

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

    .line 211
    iget-object p0, p0, Lcom/android/camera/data/InProgressDataWrapper;->mLocalData:Lcom/android/camera/data/LocalData;

    invoke-interface {p0}, Lcom/android/camera/ui/FilmStripView$ImageData;->isGifPhoto()Z

    move-result p0

    return p0
.end method

.method public isPhoto()Z
    .locals 0

    .line 206
    iget-object p0, p0, Lcom/android/camera/data/InProgressDataWrapper;->mLocalData:Lcom/android/camera/data/LocalData;

    invoke-interface {p0}, Lcom/android/camera/ui/FilmStripView$ImageData;->isPhoto()Z

    move-result p0

    return p0
.end method

.method public isPhotoSphere(Landroid/content/Context;Lcom/android/camera/ui/FilmStripView$ImageData$PanoramaSupportCallback;)V
    .locals 0

    .line 196
    iget-object p0, p0, Lcom/android/camera/data/InProgressDataWrapper;->mLocalData:Lcom/android/camera/data/LocalData;

    invoke-interface {p0, p1, p2}, Lcom/android/camera/ui/FilmStripView$ImageData;->isPhotoSphere(Landroid/content/Context;Lcom/android/camera/ui/FilmStripView$ImageData$PanoramaSupportCallback;)V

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

    .line 110
    iget-object p0, p0, Lcom/android/camera/data/InProgressDataWrapper;->mLocalData:Lcom/android/camera/data/LocalData;

    invoke-interface {p0, p1}, Lcom/android/camera/data/LocalData;->onFullScreen(Z)V

    return-void
.end method

.method public prepare()V
    .locals 0

    .line 186
    iget-object p0, p0, Lcom/android/camera/data/InProgressDataWrapper;->mLocalData:Lcom/android/camera/data/LocalData;

    invoke-interface {p0}, Lcom/android/camera/ui/FilmStripView$ImageData;->prepare()V

    return-void
.end method

.method public recycle()V
    .locals 0

    .line 191
    iget-object p0, p0, Lcom/android/camera/data/InProgressDataWrapper;->mLocalData:Lcom/android/camera/data/LocalData;

    invoke-interface {p0}, Lcom/android/camera/ui/FilmStripView$ImageData;->recycle()V

    return-void
.end method

.method public refresh(Landroid/content/ContentResolver;)Lcom/android/camera/data/LocalData;
    .locals 0

    .line 146
    iget-object p0, p0, Lcom/android/camera/data/InProgressDataWrapper;->mLocalData:Lcom/android/camera/data/LocalData;

    invoke-interface {p0, p1}, Lcom/android/camera/data/LocalData;->refresh(Landroid/content/ContentResolver;)Lcom/android/camera/data/LocalData;

    move-result-object p0

    return-object p0
.end method

.method public rotate90Degrees(Landroid/content/Context;Lcom/android/camera/data/LocalDataAdapter;IZ)Z
    .locals 0

    .line 0
    const/4 p0, 0x0

    return p0
.end method

.method public viewPhotoSphere(Lcom/android/camera/util/PhotoSphereHelper$PanoramaViewHelper;)V
    .locals 0

    .line 201
    iget-object p0, p0, Lcom/android/camera/data/InProgressDataWrapper;->mLocalData:Lcom/android/camera/data/LocalData;

    invoke-interface {p0, p1}, Lcom/android/camera/ui/FilmStripView$ImageData;->viewPhotoSphere(Lcom/android/camera/util/PhotoSphereHelper$PanoramaViewHelper;)V

    return-void
.end method
