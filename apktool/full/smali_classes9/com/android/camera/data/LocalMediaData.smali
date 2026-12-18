.class public abstract Lcom/android/camera/data/LocalMediaData;
.super Ljava/lang/Object;
.source "LocalMediaData.java"

# interfaces
.implements Lcom/android/camera/data/LocalData;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/camera/data/LocalMediaData$BitmapLoadTask;,
        Lcom/android/camera/data/LocalMediaData$VideoData;,
        Lcom/android/camera/data/LocalMediaData$PhotoData;
    }
.end annotation


# instance fields
.field protected final mContentId:J

.field protected final mDateAddedInSeconds:J

.field protected final mDateModifiedInSeconds:J

.field protected final mDateTakenInSeconds:J

.field protected mHeight:I

.field protected final mLatitude:D

.field protected final mLongitude:D

.field protected final mMimeType:Ljava/lang/String;

.field protected mPanoramaMetadata:Lcom/android/camera/util/PhotoSphereHelper$PanoramaMetadata;

.field protected mPanoramaMetadataLoader:Lcom/android/camera/data/PanoramaMetadataLoader;

.field protected final mPath:Ljava/lang/String;

.field protected mPathDisplay:Ljava/lang/String;

.field protected final mSizeInBytes:J

.field protected final mTitle:Ljava/lang/String;

.field protected mUsing:Ljava/lang/Boolean;

.field protected mWidth:I

.field protected final misVoicePicture:Z


# direct methods
.method public constructor <init>(JLjava/lang/String;Ljava/lang/String;JJJLjava/lang/String;IIJDDZ)V
    .locals 4

    move-object v0, p0

    move-object v1, p11

    .line 92
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v2, 0x0

    .line 81
    iput-object v2, v0, Lcom/android/camera/data/LocalMediaData;->mPanoramaMetadataLoader:Lcom/android/camera/data/PanoramaMetadataLoader;

    .line 87
    sget-object v2, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    iput-object v2, v0, Lcom/android/camera/data/LocalMediaData;->mUsing:Ljava/lang/Boolean;

    move-wide v2, p1

    .line 93
    iput-wide v2, v0, Lcom/android/camera/data/LocalMediaData;->mContentId:J

    .line 94
    new-instance v2, Ljava/lang/String;

    move-object v3, p3

    invoke-direct {v2, p3}, Ljava/lang/String;-><init>(Ljava/lang/String;)V

    iput-object v2, v0, Lcom/android/camera/data/LocalMediaData;->mTitle:Ljava/lang/String;

    .line 95
    new-instance v2, Ljava/lang/String;

    move-object v3, p4

    invoke-direct {v2, p4}, Ljava/lang/String;-><init>(Ljava/lang/String;)V

    iput-object v2, v0, Lcom/android/camera/data/LocalMediaData;->mMimeType:Ljava/lang/String;

    move-wide v2, p5

    .line 96
    iput-wide v2, v0, Lcom/android/camera/data/LocalMediaData;->mDateTakenInSeconds:J

    move-wide v2, p7

    .line 97
    iput-wide v2, v0, Lcom/android/camera/data/LocalMediaData;->mDateAddedInSeconds:J

    move-wide v2, p9

    .line 98
    iput-wide v2, v0, Lcom/android/camera/data/LocalMediaData;->mDateModifiedInSeconds:J

    .line 99
    new-instance v2, Ljava/lang/String;

    invoke-direct {v2, p11}, Ljava/lang/String;-><init>(Ljava/lang/String;)V

    iput-object v2, v0, Lcom/android/camera/data/LocalMediaData;->mPath:Ljava/lang/String;

    move/from16 v2, p12

    .line 100
    iput v2, v0, Lcom/android/camera/data/LocalMediaData;->mWidth:I

    move/from16 v2, p13

    .line 101
    iput v2, v0, Lcom/android/camera/data/LocalMediaData;->mHeight:I

    move-wide/from16 v2, p14

    .line 102
    iput-wide v2, v0, Lcom/android/camera/data/LocalMediaData;->mSizeInBytes:J

    move-wide/from16 v2, p16

    .line 103
    iput-wide v2, v0, Lcom/android/camera/data/LocalMediaData;->mLatitude:D

    move-wide/from16 v2, p18

    .line 104
    iput-wide v2, v0, Lcom/android/camera/data/LocalMediaData;->mLongitude:D

    move/from16 v2, p20

    .line 105
    iput-boolean v2, v0, Lcom/android/camera/data/LocalMediaData;->misVoicePicture:Z

    .line 106
    new-instance v2, Ljava/lang/String;

    invoke-direct {v2, p11}, Ljava/lang/String;-><init>(Ljava/lang/String;)V

    iput-object v2, v0, Lcom/android/camera/data/LocalMediaData;->mPathDisplay:Ljava/lang/String;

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

    .line 172
    new-instance p1, Ljava/io/File;

    iget-object p0, p0, Lcom/android/camera/data/LocalMediaData;->mPath:Ljava/lang/String;

    invoke-direct {p1, p0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 173
    invoke-virtual {p1}, Ljava/io/File;->delete()Z

    move-result p0

    return p0
.end method

.method protected fillImageView(Landroid/content/Context;Landroid/widget/ImageView;IILandroid/graphics/drawable/Drawable;Lcom/android/camera/data/LocalDataAdapter;)Landroid/widget/ImageView;
    .locals 7

    .line 222
    sget-object v0, Landroid/widget/ImageView$ScaleType;->FIT_XY:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {p2, v0}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 223
    invoke-virtual {p2, p5}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 226
    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v5

    move-object v1, p0

    move-object v2, p2

    move v3, p3

    move v4, p4

    move-object v6, p6

    .line 225
    invoke-virtual/range {v1 .. v6}, Lcom/android/camera/data/LocalMediaData;->getBitmapLoadTask(Landroid/widget/ImageView;IILandroid/content/ContentResolver;Lcom/android/camera/data/LocalDataAdapter;)Lcom/android/camera/data/LocalMediaData$BitmapLoadTask;

    move-result-object p0

    const/4 p1, 0x0

    new-array p1, p1, [Ljava/lang/Void;

    .line 227
    invoke-virtual {p0, p1}, Landroid/os/AsyncTask;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;

    return-object p2
.end method

.method protected abstract getBitmapLoadTask(Landroid/widget/ImageView;IILandroid/content/ContentResolver;Lcom/android/camera/data/LocalDataAdapter;)Lcom/android/camera/data/LocalMediaData$BitmapLoadTask;
.end method

.method public getContentId()J
    .locals 2

    .line 127
    iget-wide v0, p0, Lcom/android/camera/data/LocalMediaData;->mContentId:J

    return-wide v0
.end method

.method public getDateAdded()J
    .locals 2

    .line 114
    iget-wide v0, p0, Lcom/android/camera/data/LocalMediaData;->mDateAddedInSeconds:J

    return-wide v0
.end method

.method public getDateModified()J
    .locals 2

    .line 122
    iget-wide v0, p0, Lcom/android/camera/data/LocalMediaData;->mDateModifiedInSeconds:J

    return-wide v0
.end method

.method public getDateTaken()J
    .locals 2

    .line 110
    iget-wide v0, p0, Lcom/android/camera/data/LocalMediaData;->mDateTakenInSeconds:J

    return-wide v0
.end method

.method public getHeight()I
    .locals 0

    .line 142
    iget p0, p0, Lcom/android/camera/data/LocalMediaData;->mHeight:I

    return p0
.end method

.method public getIsVoicePicture()Z
    .locals 0

    .line 118
    iget-boolean p0, p0, Lcom/android/camera/data/LocalMediaData;->misVoicePicture:Z

    return p0
.end method

.method public getLatLong()[D
    .locals 6

    .line 255
    iget-wide v0, p0, Lcom/android/camera/data/LocalMediaData;->mLatitude:D

    const-wide/16 v2, 0x0

    cmpl-double v4, v0, v2

    if-nez v4, :cond_0

    iget-wide v4, p0, Lcom/android/camera/data/LocalMediaData;->mLongitude:D

    cmpl-double v2, v4, v2

    if-nez v2, :cond_0

    const/4 p0, 0x0

    return-object p0

    :cond_0
    const/4 v2, 0x2

    new-array v2, v2, [D

    const/4 v3, 0x0

    aput-wide v0, v2, v3

    const/4 v0, 0x1

    .line 258
    iget-wide v3, p0, Lcom/android/camera/data/LocalMediaData;->mLongitude:D

    aput-wide v3, v2, v0

    return-object v2
.end method

.method public getMediaDetails(Landroid/content/Context;)Lcom/android/camera/data/MediaDetails;
    .locals 6

    .line 276
    invoke-static {}, Ljava/text/DateFormat;->getDateTimeInstance()Ljava/text/DateFormat;

    move-result-object v0

    .line 277
    new-instance v1, Lcom/android/camera/data/MediaDetails;

    invoke-direct {v1}, Lcom/android/camera/data/MediaDetails;-><init>()V

    const/4 v2, 0x1

    .line 278
    iget-object v3, p0, Lcom/android/camera/data/LocalMediaData;->mTitle:Ljava/lang/String;

    invoke-virtual {v1, v2, v3}, Lcom/android/camera/data/MediaDetails;->addDetail(ILjava/lang/Object;)V

    .line 279
    iget v2, p0, Lcom/android/camera/data/LocalMediaData;->mWidth:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/4 v3, 0x5

    invoke-virtual {v1, v3, v2}, Lcom/android/camera/data/MediaDetails;->addDetail(ILjava/lang/Object;)V

    .line 280
    iget v2, p0, Lcom/android/camera/data/LocalMediaData;->mHeight:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/4 v3, 0x6

    invoke-virtual {v1, v3, v2}, Lcom/android/camera/data/MediaDetails;->addDetail(ILjava/lang/Object;)V

    .line 282
    iget-object v2, p0, Lcom/android/camera/data/LocalMediaData;->mPath:Ljava/lang/String;

    invoke-static {}, Lcom/android/camera/EnvironmentApp;->getPhoneStorageDirectory()Ljava/io/File;

    move-result-object v3

    invoke-virtual {v3}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    const-string v3, "/"

    if-eqz v2, :cond_0

    .line 283
    iget-object v2, p0, Lcom/android/camera/data/LocalMediaData;->mPath:Ljava/lang/String;

    invoke-static {}, Lcom/android/camera/EnvironmentApp;->getPhoneStorageDirectory()Ljava/io/File;

    move-result-object v4

    invoke-virtual {v4}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v4

    invoke-virtual {v2, v4}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v2

    .line 284
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const v3, 0x7f120913

    invoke-virtual {p1, v3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/android/camera/data/LocalMediaData;->mPathDisplay:Ljava/lang/String;

    goto :goto_0

    .line 285
    :cond_0
    iget-object v2, p0, Lcom/android/camera/data/LocalMediaData;->mPath:Ljava/lang/String;

    invoke-static {}, Lcom/android/camera/EnvironmentApp;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v4

    invoke-virtual {v4}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 286
    iget-object v2, p0, Lcom/android/camera/data/LocalMediaData;->mPath:Ljava/lang/String;

    invoke-static {}, Lcom/android/camera/EnvironmentApp;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v4

    invoke-virtual {v4}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v4

    invoke-virtual {v2, v4}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v2

    .line 287
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const v3, 0x7f120914

    invoke-virtual {p1, v3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/android/camera/data/LocalMediaData;->mPathDisplay:Ljava/lang/String;

    :cond_1
    :goto_0
    const/16 p1, 0xc8

    .line 290
    iget-object v2, p0, Lcom/android/camera/data/LocalMediaData;->mPathDisplay:Ljava/lang/String;

    invoke-virtual {v1, p1, v2}, Lcom/android/camera/data/MediaDetails;->addDetail(ILjava/lang/Object;)V

    .line 292
    new-instance p1, Ljava/util/Date;

    iget-wide v2, p0, Lcom/android/camera/data/LocalMediaData;->mDateModifiedInSeconds:J

    const-wide/16 v4, 0x3e8

    mul-long/2addr v2, v4

    invoke-direct {p1, v2, v3}, Ljava/util/Date;-><init>(J)V

    .line 293
    invoke-virtual {v0, p1}, Ljava/text/DateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x3

    .line 292
    invoke-virtual {v1, v0, p1}, Lcom/android/camera/data/MediaDetails;->addDetail(ILjava/lang/Object;)V

    .line 294
    iget-wide v2, p0, Lcom/android/camera/data/LocalMediaData;->mSizeInBytes:J

    const-wide/16 v4, 0x0

    cmp-long p1, v2, v4

    if-lez p1, :cond_2

    const/16 p1, 0xa

    .line 295
    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-virtual {v1, p1, v0}, Lcom/android/camera/data/MediaDetails;->addDetail(ILjava/lang/Object;)V

    .line 297
    :cond_2
    iget-wide v2, p0, Lcom/android/camera/data/LocalMediaData;->mLatitude:D

    const-wide/16 v4, 0x0

    cmpl-double p1, v2, v4

    if-eqz p1, :cond_3

    iget-wide v2, p0, Lcom/android/camera/data/LocalMediaData;->mLongitude:D

    cmpl-double p1, v2, v4

    if-eqz p1, :cond_3

    .line 298
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object p1

    iget-wide v2, p0, Lcom/android/camera/data/LocalMediaData;->mLatitude:D

    invoke-static {v2, v3}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v0

    iget-wide v2, p0, Lcom/android/camera/data/LocalMediaData;->mLongitude:D

    .line 299
    invoke-static {v2, v3}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p0

    filled-new-array {v0, p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string v0, "%f, %f"

    .line 298
    invoke-static {p1, v0, p0}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    const/4 p1, 0x4

    .line 300
    invoke-virtual {v1, p1, p0}, Lcom/android/camera/data/MediaDetails;->addDetail(ILjava/lang/Object;)V

    :cond_3
    return-object v1
.end method

.method public getMimeType()Ljava/lang/String;
    .locals 0

    .line 271
    iget-object p0, p0, Lcom/android/camera/data/LocalMediaData;->mMimeType:Ljava/lang/String;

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

    .line 152
    iget-object p0, p0, Lcom/android/camera/data/LocalMediaData;->mPath:Ljava/lang/String;

    return-object p0
.end method

.method public getSizeInBytes()J
    .locals 2

    .line 157
    iget-wide v0, p0, Lcom/android/camera/data/LocalMediaData;->mSizeInBytes:J

    return-wide v0
.end method

.method public getTitle()Ljava/lang/String;
    .locals 1

    .line 132
    new-instance v0, Ljava/lang/String;

    iget-object p0, p0, Lcom/android/camera/data/LocalMediaData;->mTitle:Ljava/lang/String;

    invoke-direct {v0, p0}, Ljava/lang/String;-><init>(Ljava/lang/String;)V

    return-object v0
.end method

.method public getView(Landroid/app/Activity;IILandroid/graphics/drawable/Drawable;Lcom/android/camera/data/LocalDataAdapter;)Landroid/view/View;
    .locals 7

    .line 235
    new-instance v2, Landroid/widget/ImageView;

    invoke-direct {v2, p1}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    move-object v0, p0

    move-object v1, p1

    move v3, p2

    move v4, p3

    move-object v5, p4

    move-object v6, p5

    invoke-virtual/range {v0 .. v6}, Lcom/android/camera/data/LocalMediaData;->fillImageView(Landroid/content/Context;Landroid/widget/ImageView;IILandroid/graphics/drawable/Drawable;Lcom/android/camera/data/LocalDataAdapter;)Landroid/widget/ImageView;

    move-result-object p0

    return-object p0
.end method

.method public abstract getViewType()I
.end method

.method public getWidth()I
    .locals 0

    .line 137
    iget p0, p0, Lcom/android/camera/data/LocalMediaData;->mWidth:I

    return p0
.end method

.method public isDataActionSupported(I)Z
    .locals 0

    .line 0
    const/4 p0, 0x0

    return p0
.end method

.method public isPhotoSphere(Landroid/content/Context;Lcom/android/camera/ui/FilmStripView$ImageData$PanoramaSupportCallback;)V
    .locals 2

    .line 184
    iget-object v0, p0, Lcom/android/camera/data/LocalMediaData;->mPanoramaMetadata:Lcom/android/camera/util/PhotoSphereHelper$PanoramaMetadata;

    if-eqz v0, :cond_0

    .line 185
    iget-boolean v1, v0, Lcom/android/camera/util/PhotoSphereHelper$PanoramaMetadata;->mUsePanoramaViewer:Z

    iget-boolean v0, v0, Lcom/android/camera/util/PhotoSphereHelper$PanoramaMetadata;->mIsPanorama360:Z

    invoke-interface {p2, v1, v0}, Lcom/android/camera/ui/FilmStripView$ImageData$PanoramaSupportCallback;->panoramaInfoAvailable(ZZ)V

    .line 190
    :cond_0
    iget-object v0, p0, Lcom/android/camera/data/LocalMediaData;->mPanoramaMetadataLoader:Lcom/android/camera/data/PanoramaMetadataLoader;

    if-nez v0, :cond_1

    .line 191
    new-instance v0, Lcom/android/camera/data/PanoramaMetadataLoader;

    invoke-interface {p0}, Lcom/android/camera/ui/FilmStripView$ImageData;->getContentUri()Landroid/net/Uri;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/android/camera/data/PanoramaMetadataLoader;-><init>(Landroid/net/Uri;)V

    iput-object v0, p0, Lcom/android/camera/data/LocalMediaData;->mPanoramaMetadataLoader:Lcom/android/camera/data/PanoramaMetadataLoader;

    .line 195
    :cond_1
    iget-object v0, p0, Lcom/android/camera/data/LocalMediaData;->mPanoramaMetadataLoader:Lcom/android/camera/data/PanoramaMetadataLoader;

    new-instance v1, Lcom/android/camera/data/LocalMediaData$1;

    invoke-direct {v1, p0, p2}, Lcom/android/camera/data/LocalMediaData$1;-><init>(Lcom/android/camera/data/LocalMediaData;Lcom/android/camera/ui/FilmStripView$ImageData$PanoramaSupportCallback;)V

    invoke-virtual {v0, p1, v1}, Lcom/android/camera/data/PanoramaMetadataLoader;->getPanoramaMetadata(Landroid/content/Context;Lcom/android/camera/data/PanoramaMetadataLoader$PanoramaMetadataCallback;)V

    return-void
.end method

.method public isUIActionSupported(I)Z
    .locals 0

    .line 0
    const/4 p0, 0x0

    return p0
.end method

.method protected isUsing()Z
    .locals 1

    .line 264
    iget-object v0, p0, Lcom/android/camera/data/LocalMediaData;->mUsing:Ljava/lang/Boolean;

    monitor-enter v0

    .line 265
    :try_start_0
    iget-object p0, p0, Lcom/android/camera/data/LocalMediaData;->mUsing:Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    monitor-exit v0

    return p0

    :catchall_0
    move-exception p0

    .line 266
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method

.method public onFullScreen(Z)V
    .locals 0

    .line 0
    return-void
.end method

.method public prepare()V
    .locals 2

    .line 241
    iget-object v0, p0, Lcom/android/camera/data/LocalMediaData;->mUsing:Ljava/lang/Boolean;

    monitor-enter v0

    .line 242
    :try_start_0
    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    iput-object v1, p0, Lcom/android/camera/data/LocalMediaData;->mUsing:Ljava/lang/Boolean;

    .line 243
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method

.method public recycle()V
    .locals 2

    .line 248
    iget-object v0, p0, Lcom/android/camera/data/LocalMediaData;->mUsing:Ljava/lang/Boolean;

    monitor-enter v0

    .line 249
    :try_start_0
    sget-object v1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    iput-object v1, p0, Lcom/android/camera/data/LocalMediaData;->mUsing:Ljava/lang/Boolean;

    .line 250
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method

.method public viewPhotoSphere(Lcom/android/camera/util/PhotoSphereHelper$PanoramaViewHelper;)V
    .locals 0

    .line 178
    invoke-interface {p0}, Lcom/android/camera/ui/FilmStripView$ImageData;->getContentUri()Landroid/net/Uri;

    move-result-object p0

    invoke-virtual {p1, p0}, Lcom/android/camera/util/PhotoSphereHelper$PanoramaViewHelper;->showPanorama(Landroid/net/Uri;)V

    return-void
.end method
