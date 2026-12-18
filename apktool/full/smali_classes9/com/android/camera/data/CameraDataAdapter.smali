.class public Lcom/android/camera/data/CameraDataAdapter;
.super Ljava/lang/Object;
.source "CameraDataAdapter.java"

# interfaces
.implements Lcom/android/camera/data/LocalDataAdapter;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/camera/data/CameraDataAdapter$QueryTask;,
        Lcom/android/camera/data/CameraDataAdapter$DeletionTask;
    }
.end annotation


# static fields
.field private static final DEFAULT_DECODE_SIZE:I = 0x640

.field private static final TAG:Ljava/lang/String; = "CAM_CameraDataAdapter"


# instance fields
.field private mContext:Landroid/content/Context;

.field private mImages:Lcom/android/camera/data/LocalDataList;

.field private mListener:Lcom/android/camera/ui/FilmStripView$DataAdapter$Listener;

.field private mLocalDataToDelete:Lcom/android/camera/data/LocalData;

.field private mPlaceHolder:Landroid/graphics/drawable/Drawable;

.field private mSuggestedHeight:I

.field private mSuggestedWidth:I


# direct methods
.method public constructor <init>(Landroid/graphics/drawable/Drawable;)V
    .locals 1

    .line 62
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 v0, 0x640

    .line 55
    iput v0, p0, Lcom/android/camera/data/CameraDataAdapter;->mSuggestedWidth:I

    .line 56
    iput v0, p0, Lcom/android/camera/data/CameraDataAdapter;->mSuggestedHeight:I

    .line 63
    new-instance v0, Lcom/android/camera/data/LocalDataList;

    invoke-direct {v0}, Lcom/android/camera/data/LocalDataList;-><init>()V

    iput-object v0, p0, Lcom/android/camera/data/CameraDataAdapter;->mImages:Lcom/android/camera/data/LocalDataList;

    .line 64
    iput-object p1, p0, Lcom/android/camera/data/CameraDataAdapter;->mPlaceHolder:Landroid/graphics/drawable/Drawable;

    return-void
.end method

.method static synthetic access$100(Lcom/android/camera/data/CameraDataAdapter;)Landroid/content/Context;
    .locals 0

    .line 45
    iget-object p0, p0, Lcom/android/camera/data/CameraDataAdapter;->mContext:Landroid/content/Context;

    return-object p0
.end method

.method static synthetic access$200(Lcom/android/camera/data/CameraDataAdapter;Lcom/android/camera/data/LocalDataList;)V
    .locals 0

    .line 45
    invoke-direct {p0, p1}, Lcom/android/camera/data/CameraDataAdapter;->replaceData(Lcom/android/camera/data/LocalDataList;)V

    return-void
.end method

.method private static getCameraPath()[Ljava/lang/String;
    .locals 4

    .line 311
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 313
    invoke-static {}, Lcom/android/camera/Storage;->getPhoneDirectory()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "/%"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Lcom/android/camera/Storage;->getExternalDbDirectory()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static getCameraSavePath()[Ljava/lang/String;
    .locals 1

    .line 318
    invoke-static {}, Lcom/android/camera/data/CameraDataAdapter;->getCameraPath()[Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private replaceData(Lcom/android/camera/data/LocalDataList;)V
    .locals 4

    .line 290
    invoke-virtual {p1}, Lcom/android/camera/data/LocalDataList;->size()I

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/android/camera/data/CameraDataAdapter;->mImages:Lcom/android/camera/data/LocalDataList;

    invoke-virtual {v0}, Lcom/android/camera/data/LocalDataList;->size()I

    move-result v0

    if-nez v0, :cond_0

    const-string v0, "CameraDataAdapter"

    const-string v1, "replaceData mImages.Size = 0"

    .line 291
    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 294
    :cond_0
    iget-object v0, p0, Lcom/android/camera/data/CameraDataAdapter;->mContext:Landroid/content/Context;

    if-eqz v0, :cond_2

    check-cast v0, Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->isSecureCamera()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-virtual {p1}, Lcom/android/camera/data/LocalDataList;->size()I

    move-result v0

    if-lez v0, :cond_2

    .line 295
    iget-object v0, p0, Lcom/android/camera/data/CameraDataAdapter;->mContext:Landroid/content/Context;

    check-cast v0, Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getDataIdList()Ljava/util/List;

    move-result-object v0

    const/4 v1, 0x0

    .line 296
    invoke-virtual {p1, v1}, Lcom/android/camera/data/LocalDataList;->get(I)Lcom/android/camera/data/LocalData;

    move-result-object v2

    .line 297
    invoke-interface {v2}, Lcom/android/camera/ui/FilmStripView$ImageData;->getContentUri()Landroid/net/Uri;

    move-result-object v2

    .line 298
    invoke-static {v2}, Landroid/content/ContentUris;->parseId(Landroid/net/Uri;)J

    move-result-wide v2

    if-eqz v0, :cond_1

    .line 299
    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    goto :goto_0

    .line 301
    :cond_1
    invoke-virtual {p1, v1}, Lcom/android/camera/data/LocalDataList;->remove(I)Lcom/android/camera/data/LocalData;

    .line 304
    :cond_2
    :goto_0
    iput-object p1, p0, Lcom/android/camera/data/CameraDataAdapter;->mImages:Lcom/android/camera/data/LocalDataList;

    .line 305
    iget-object p0, p0, Lcom/android/camera/data/CameraDataAdapter;->mListener:Lcom/android/camera/ui/FilmStripView$DataAdapter$Listener;

    if-eqz p0, :cond_3

    .line 306
    invoke-interface {p0}, Lcom/android/camera/ui/FilmStripView$DataAdapter$Listener;->onDataLoaded()V

    :cond_3
    return-void
.end method


# virtual methods
.method public addNewPhoto(Landroid/content/ContentResolver;Landroid/net/Uri;)V
    .locals 6

    .line 189
    sget-object v2, Lcom/android/camera/data/LocalMediaData$PhotoData;->QUERY_PROJECTION:[Ljava/lang/String;

    const-string v3, "_data like ? or _data like ? "

    .line 192
    invoke-static {}, Lcom/android/camera/data/CameraDataAdapter;->getCameraPath()[Ljava/lang/String;

    move-result-object v4

    const-string v5, "date_added DESC, _id DESC"

    move-object v0, p1

    move-object v1, p2

    .line 189
    invoke-virtual/range {v0 .. v5}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p1

    if-eqz p1, :cond_2

    .line 194
    invoke-interface {p1}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_1

    .line 197
    :cond_0
    invoke-virtual {p0, p2}, Lcom/android/camera/data/CameraDataAdapter;->findDataByContentUri(Landroid/net/Uri;)I

    move-result p2

    .line 198
    invoke-static {p1}, Lcom/android/camera/data/LocalMediaData$PhotoData;->buildFromCursor(Landroid/database/Cursor;)Lcom/android/camera/data/LocalMediaData$PhotoData;

    move-result-object v0

    const/4 v1, -0x1

    if-eq p2, v1, :cond_1

    const-string v1, "CAM_CameraDataAdapter"

    const-string v2, "found duplicate photo"

    .line 201
    invoke-static {v1, v2}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 202
    invoke-virtual {p0, p2, v0}, Lcom/android/camera/data/CameraDataAdapter;->updateData(ILcom/android/camera/data/LocalData;)V

    goto :goto_0

    .line 205
    :cond_1
    invoke-virtual {p0, v0}, Lcom/android/camera/data/CameraDataAdapter;->insertData(Lcom/android/camera/data/LocalData;)V

    .line 207
    :goto_0
    invoke-interface {p1}, Landroid/database/Cursor;->close()V

    :cond_2
    :goto_1
    return-void
.end method

.method public addNewVideo(Landroid/content/ContentResolver;Landroid/net/Uri;)V
    .locals 6

    .line 162
    sget-object v2, Lcom/android/camera/data/LocalMediaData$VideoData;->QUERY_PROJECTION:[Ljava/lang/String;

    const-string v3, "_data like ? or _data like ? "

    .line 165
    invoke-static {}, Lcom/android/camera/data/CameraDataAdapter;->getCameraPath()[Ljava/lang/String;

    move-result-object v4

    const-string v5, "datetaken DESC, _id DESC"

    move-object v0, p1

    move-object v1, p2

    .line 162
    invoke-virtual/range {v0 .. v5}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p1

    if-eqz p1, :cond_3

    .line 167
    invoke-interface {p1}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_1

    .line 170
    :cond_0
    invoke-virtual {p0, p2}, Lcom/android/camera/data/CameraDataAdapter;->findDataByContentUri(Landroid/net/Uri;)I

    move-result p2

    .line 171
    invoke-static {p1}, Lcom/android/camera/data/LocalMediaData$VideoData;->buildFromCursor(Landroid/database/Cursor;)Lcom/android/camera/data/LocalMediaData$VideoData;

    move-result-object v0

    if-eqz v0, :cond_2

    const/4 v1, -0x1

    if-eq p2, v1, :cond_1

    .line 175
    invoke-virtual {p0, p2, v0}, Lcom/android/camera/data/CameraDataAdapter;->updateData(ILcom/android/camera/data/LocalData;)V

    goto :goto_0

    .line 178
    :cond_1
    invoke-virtual {p0, v0}, Lcom/android/camera/data/CameraDataAdapter;->insertData(Lcom/android/camera/data/LocalData;)V

    goto :goto_0

    :cond_2
    const-string p0, "CAM_CameraDataAdapter"

    const-string p2, "video data not found"

    .line 181
    invoke-static {p0, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 183
    :goto_0
    invoke-interface {p1}, Landroid/database/Cursor;->close()V

    :cond_3
    :goto_1
    return-void
.end method

.method public canSwipeInFullScreen(I)Z
    .locals 1

    .line 143
    iget-object v0, p0, Lcom/android/camera/data/CameraDataAdapter;->mImages:Lcom/android/camera/data/LocalDataList;

    invoke-virtual {v0}, Lcom/android/camera/data/LocalDataList;->size()I

    move-result v0

    if-ge p1, v0, :cond_0

    if-lez p1, :cond_0

    .line 144
    iget-object p0, p0, Lcom/android/camera/data/CameraDataAdapter;->mImages:Lcom/android/camera/data/LocalDataList;

    invoke-virtual {p0, p1}, Lcom/android/camera/data/LocalDataList;->get(I)Lcom/android/camera/data/LocalData;

    move-result-object p0

    invoke-interface {p0}, Lcom/android/camera/data/LocalData;->canSwipeInFullScreen()Z

    move-result p0

    return p0

    :cond_0
    const/4 p0, 0x1

    return p0
.end method

.method public executeDeletion(Landroid/content/Context;)Z
    .locals 1

    .line 228
    iget-object v0, p0, Lcom/android/camera/data/CameraDataAdapter;->mLocalDataToDelete:Lcom/android/camera/data/LocalData;

    if-nez v0, :cond_0

    const/4 p0, 0x0

    return p0

    .line 230
    :cond_0
    new-instance v0, Lcom/android/camera/data/CameraDataAdapter$DeletionTask;

    invoke-direct {v0, p0, p1}, Lcom/android/camera/data/CameraDataAdapter$DeletionTask;-><init>(Lcom/android/camera/data/CameraDataAdapter;Landroid/content/Context;)V

    .line 231
    iget-object p1, p0, Lcom/android/camera/data/CameraDataAdapter;->mLocalDataToDelete:Lcom/android/camera/data/LocalData;

    filled-new-array {p1}, [Lcom/android/camera/data/LocalData;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/os/AsyncTask;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;

    const/4 p1, 0x0

    .line 232
    iput-object p1, p0, Lcom/android/camera/data/CameraDataAdapter;->mLocalDataToDelete:Lcom/android/camera/data/LocalData;

    const/4 p0, 0x1

    return p0
.end method

.method public findDataByContentUri(Landroid/net/Uri;)I
    .locals 0

    .line 214
    iget-object p0, p0, Lcom/android/camera/data/CameraDataAdapter;->mImages:Lcom/android/camera/data/LocalDataList;

    invoke-virtual {p0, p1}, Lcom/android/camera/data/LocalDataList;->indexOf(Landroid/net/Uri;)I

    move-result p0

    return p0
.end method

.method public flush()V
    .locals 1

    .line 238
    new-instance v0, Lcom/android/camera/data/LocalDataList;

    invoke-direct {v0}, Lcom/android/camera/data/LocalDataList;-><init>()V

    invoke-direct {p0, v0}, Lcom/android/camera/data/CameraDataAdapter;->replaceData(Lcom/android/camera/data/LocalDataList;)V

    return-void
.end method

.method public getBucketId(Ljava/lang/String;)I
    .locals 1

    .line 520
    invoke-static {p1}, Ljava/util/Objects;->isNull(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, -0x1

    return p0

    :cond_0
    const-string p0, "/mnt/media_rw/"

    .line 524
    invoke-virtual {p1, p0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    const-string v0, "/storage/"

    .line 525
    invoke-virtual {p1, p0, v0}, Ljava/lang/String;->replaceFirst(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 528
    :cond_1
    invoke-virtual {p1}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result p0

    return p0
.end method

.method public getImageData(I)Lcom/android/camera/ui/FilmStripView$ImageData;
    .locals 0

    .line 109
    invoke-virtual {p0, p1}, Lcom/android/camera/data/CameraDataAdapter;->getLocalData(I)Lcom/android/camera/data/LocalData;

    move-result-object p0

    return-object p0
.end method

.method public getLocalData(I)Lcom/android/camera/data/LocalData;
    .locals 1

    if-ltz p1, :cond_1

    .line 92
    iget-object v0, p0, Lcom/android/camera/data/CameraDataAdapter;->mImages:Lcom/android/camera/data/LocalDataList;

    invoke-virtual {v0}, Lcom/android/camera/data/LocalDataList;->size()I

    move-result v0

    if-lt p1, v0, :cond_0

    goto :goto_0

    .line 98
    :cond_0
    iget-object p0, p0, Lcom/android/camera/data/CameraDataAdapter;->mImages:Lcom/android/camera/data/LocalDataList;

    invoke-virtual {p0, p1}, Lcom/android/camera/data/LocalDataList;->get(I)Lcom/android/camera/data/LocalData;

    move-result-object p0

    return-object p0

    :cond_1
    :goto_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public getTotalNumber()I
    .locals 0

    .line 103
    iget-object p0, p0, Lcom/android/camera/data/CameraDataAdapter;->mImages:Lcom/android/camera/data/LocalDataList;

    invoke-virtual {p0}, Lcom/android/camera/data/LocalDataList;->size()I

    move-result p0

    return p0
.end method

.method public getView(Landroid/app/Activity;I)Landroid/view/View;
    .locals 7

    .line 124
    iget-object v0, p0, Lcom/android/camera/data/CameraDataAdapter;->mImages:Lcom/android/camera/data/LocalDataList;

    invoke-virtual {v0}, Lcom/android/camera/data/LocalDataList;->size()I

    move-result v0

    if-ge p2, v0, :cond_1

    if-gez p2, :cond_0

    goto :goto_0

    .line 128
    :cond_0
    iget-object v0, p0, Lcom/android/camera/data/CameraDataAdapter;->mImages:Lcom/android/camera/data/LocalDataList;

    invoke-virtual {v0, p2}, Lcom/android/camera/data/LocalDataList;->get(I)Lcom/android/camera/data/LocalData;

    move-result-object v1

    iget v3, p0, Lcom/android/camera/data/CameraDataAdapter;->mSuggestedWidth:I

    iget v4, p0, Lcom/android/camera/data/CameraDataAdapter;->mSuggestedHeight:I

    iget-object p2, p0, Lcom/android/camera/data/CameraDataAdapter;->mPlaceHolder:Landroid/graphics/drawable/Drawable;

    .line 130
    invoke-virtual {p2}, Landroid/graphics/drawable/Drawable;->getConstantState()Landroid/graphics/drawable/Drawable$ConstantState;

    move-result-object p2

    invoke-virtual {p2}, Landroid/graphics/drawable/Drawable$ConstantState;->newDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v5

    move-object v2, p1

    move-object v6, p0

    .line 128
    invoke-interface/range {v1 .. v6}, Lcom/android/camera/data/LocalData;->getView(Landroid/app/Activity;IILandroid/graphics/drawable/Drawable;Lcom/android/camera/data/LocalDataAdapter;)Landroid/view/View;

    move-result-object p0

    return-object p0

    :cond_1
    :goto_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public insertData(Lcom/android/camera/data/LocalData;)V
    .locals 3

    .line 279
    new-instance v0, Lcom/android/camera/data/LocalData$NewestFirstComparator;

    invoke-direct {v0}, Lcom/android/camera/data/LocalData$NewestFirstComparator;-><init>()V

    const/4 v1, 0x0

    .line 281
    :goto_0
    iget-object v2, p0, Lcom/android/camera/data/CameraDataAdapter;->mImages:Lcom/android/camera/data/LocalDataList;

    .line 280
    invoke-virtual {v2}, Lcom/android/camera/data/LocalDataList;->size()I

    move-result v2

    if-ge v1, v2, :cond_0

    iget-object v2, p0, Lcom/android/camera/data/CameraDataAdapter;->mImages:Lcom/android/camera/data/LocalDataList;

    .line 281
    invoke-virtual {v2, v1}, Lcom/android/camera/data/LocalDataList;->get(I)Lcom/android/camera/data/LocalData;

    move-result-object v2

    invoke-interface {v0, p1, v2}, Ljava/util/Comparator;->compare(Ljava/lang/Object;Ljava/lang/Object;)I

    move-result v2

    if-lez v2, :cond_0

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 282
    :cond_0
    iget-object v0, p0, Lcom/android/camera/data/CameraDataAdapter;->mImages:Lcom/android/camera/data/LocalDataList;

    invoke-virtual {v0, v1, p1}, Lcom/android/camera/data/LocalDataList;->add(ILcom/android/camera/data/LocalData;)V

    .line 283
    iget-object p0, p0, Lcom/android/camera/data/CameraDataAdapter;->mListener:Lcom/android/camera/ui/FilmStripView$DataAdapter$Listener;

    if-eqz p0, :cond_1

    .line 284
    invoke-interface {p0, v1, p1}, Lcom/android/camera/ui/FilmStripView$DataAdapter$Listener;->onDataInserted(ILcom/android/camera/ui/FilmStripView$ImageData;)V

    :cond_1
    return-void
.end method

.method public refresh(Landroid/content/ContentResolver;Landroid/net/Uri;)V
    .locals 1

    .line 243
    invoke-virtual {p0, p2}, Lcom/android/camera/data/CameraDataAdapter;->findDataByContentUri(Landroid/net/Uri;)I

    move-result p2

    const/4 v0, -0x1

    if-ne p2, v0, :cond_0

    return-void

    .line 248
    :cond_0
    iget-object v0, p0, Lcom/android/camera/data/CameraDataAdapter;->mImages:Lcom/android/camera/data/LocalDataList;

    invoke-virtual {v0, p2}, Lcom/android/camera/data/LocalDataList;->get(I)Lcom/android/camera/data/LocalData;

    move-result-object v0

    .line 249
    invoke-interface {v0, p1}, Lcom/android/camera/data/LocalData;->refresh(Landroid/content/ContentResolver;)Lcom/android/camera/data/LocalData;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 251
    invoke-virtual {p0, p2, p1}, Lcom/android/camera/data/CameraDataAdapter;->updateData(ILcom/android/camera/data/LocalData;)V

    :cond_1
    return-void
.end method

.method public removeData(Landroid/content/Context;I)V
    .locals 1

    .line 151
    iget-object v0, p0, Lcom/android/camera/data/CameraDataAdapter;->mImages:Lcom/android/camera/data/LocalDataList;

    invoke-virtual {v0}, Lcom/android/camera/data/LocalDataList;->size()I

    move-result v0

    if-lt p2, v0, :cond_0

    return-void

    .line 152
    :cond_0
    iget-object v0, p0, Lcom/android/camera/data/CameraDataAdapter;->mImages:Lcom/android/camera/data/LocalDataList;

    invoke-virtual {v0, p2}, Lcom/android/camera/data/LocalDataList;->remove(I)Lcom/android/camera/data/LocalData;

    move-result-object v0

    .line 154
    invoke-virtual {p0, p1}, Lcom/android/camera/data/CameraDataAdapter;->executeDeletion(Landroid/content/Context;)Z

    .line 155
    iput-object v0, p0, Lcom/android/camera/data/CameraDataAdapter;->mLocalDataToDelete:Lcom/android/camera/data/LocalData;

    .line 156
    iget-object p0, p0, Lcom/android/camera/data/CameraDataAdapter;->mListener:Lcom/android/camera/ui/FilmStripView$DataAdapter$Listener;

    invoke-interface {p0, p2, v0}, Lcom/android/camera/ui/FilmStripView$DataAdapter$Listener;->onDataRemoved(ILcom/android/camera/ui/FilmStripView$ImageData;)V

    return-void
.end method

.method public requestLoad(Landroid/content/ContentResolver;)V
    .locals 2

    .line 69
    new-instance v0, Lcom/android/camera/data/CameraDataAdapter$QueryTask;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/android/camera/data/CameraDataAdapter$QueryTask;-><init>(Lcom/android/camera/data/CameraDataAdapter;Lcom/android/camera/data/CameraDataAdapter$1;)V

    .line 70
    sget-object p0, Lcom/android/camera/CameraActivity;->THREAD_POOL_EXECUTOR:Ljava/util/concurrent/Executor;

    if-eqz p0, :cond_0

    .line 71
    filled-new-array {p1}, [Landroid/content/ContentResolver;

    move-result-object p1

    invoke-virtual {v0, p0, p1}, Landroid/os/AsyncTask;->executeOnExecutor(Ljava/util/concurrent/Executor;[Ljava/lang/Object;)Landroid/os/AsyncTask;

    goto :goto_0

    .line 73
    :cond_0
    filled-new-array {p1}, [Landroid/content/ContentResolver;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroid/os/AsyncTask;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;

    :goto_0
    return-void
.end method

.method public requestLoad(Landroid/content/ContentResolver;Landroid/content/Context;)V
    .locals 1

    .line 80
    iput-object p2, p0, Lcom/android/camera/data/CameraDataAdapter;->mContext:Landroid/content/Context;

    .line 81
    new-instance p2, Lcom/android/camera/data/CameraDataAdapter$QueryTask;

    const/4 v0, 0x0

    invoke-direct {p2, p0, v0}, Lcom/android/camera/data/CameraDataAdapter$QueryTask;-><init>(Lcom/android/camera/data/CameraDataAdapter;Lcom/android/camera/data/CameraDataAdapter$1;)V

    .line 82
    sget-object p0, Lcom/android/camera/CameraActivity;->THREAD_POOL_EXECUTOR:Ljava/util/concurrent/Executor;

    if-eqz p0, :cond_0

    .line 83
    filled-new-array {p1}, [Landroid/content/ContentResolver;

    move-result-object p1

    invoke-virtual {p2, p0, p1}, Landroid/os/AsyncTask;->executeOnExecutor(Ljava/util/concurrent/Executor;[Ljava/lang/Object;)Landroid/os/AsyncTask;

    goto :goto_0

    .line 85
    :cond_0
    filled-new-array {p1}, [Landroid/content/ContentResolver;

    move-result-object p0

    invoke-virtual {p2, p0}, Landroid/os/AsyncTask;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;

    :goto_0
    return-void
.end method

.method public setListener(Lcom/android/camera/ui/FilmStripView$DataAdapter$Listener;)V
    .locals 0

    .line 135
    iput-object p1, p0, Lcom/android/camera/data/CameraDataAdapter;->mListener:Lcom/android/camera/ui/FilmStripView$DataAdapter$Listener;

    .line 136
    iget-object p0, p0, Lcom/android/camera/data/CameraDataAdapter;->mImages:Lcom/android/camera/data/LocalDataList;

    if-eqz p0, :cond_0

    .line 137
    invoke-interface {p1}, Lcom/android/camera/ui/FilmStripView$DataAdapter$Listener;->onDataLoaded()V

    :cond_0
    return-void
.end method

.method public suggestViewSizeBound(II)V
    .locals 1

    const/16 v0, 0x640

    if-lez p1, :cond_3

    if-gtz p2, :cond_0

    goto :goto_2

    :cond_0
    if-ge p1, v0, :cond_1

    goto :goto_0

    :cond_1
    move p1, v0

    .line 117
    :goto_0
    iput p1, p0, Lcom/android/camera/data/CameraDataAdapter;->mSuggestedWidth:I

    if-ge p2, v0, :cond_2

    goto :goto_1

    :cond_2
    move p2, v0

    .line 118
    :goto_1
    iput p2, p0, Lcom/android/camera/data/CameraDataAdapter;->mSuggestedHeight:I

    goto :goto_3

    .line 115
    :cond_3
    :goto_2
    iput v0, p0, Lcom/android/camera/data/CameraDataAdapter;->mSuggestedHeight:I

    iput v0, p0, Lcom/android/camera/data/CameraDataAdapter;->mSuggestedWidth:I

    :goto_3
    return-void
.end method

.method public undoDataRemoval()Z
    .locals 2

    .line 219
    iget-object v0, p0, Lcom/android/camera/data/CameraDataAdapter;->mLocalDataToDelete:Lcom/android/camera/data/LocalData;

    if-nez v0, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    const/4 v1, 0x0

    .line 221
    iput-object v1, p0, Lcom/android/camera/data/CameraDataAdapter;->mLocalDataToDelete:Lcom/android/camera/data/LocalData;

    .line 222
    invoke-virtual {p0, v0}, Lcom/android/camera/data/CameraDataAdapter;->insertData(Lcom/android/camera/data/LocalData;)V

    const/4 p0, 0x1

    return p0
.end method

.method public updateData(ILcom/android/camera/data/LocalData;)V
    .locals 1

    .line 257
    iget-object v0, p0, Lcom/android/camera/data/CameraDataAdapter;->mImages:Lcom/android/camera/data/LocalDataList;

    invoke-virtual {v0, p1, p2}, Lcom/android/camera/data/LocalDataList;->set(ILcom/android/camera/data/LocalData;)V

    .line 258
    iget-object p2, p0, Lcom/android/camera/data/CameraDataAdapter;->mListener:Lcom/android/camera/ui/FilmStripView$DataAdapter$Listener;

    if-eqz p2, :cond_0

    .line 259
    new-instance v0, Lcom/android/camera/data/CameraDataAdapter$1;

    invoke-direct {v0, p0, p1}, Lcom/android/camera/data/CameraDataAdapter$1;-><init>(Lcom/android/camera/data/CameraDataAdapter;I)V

    invoke-interface {p2, v0}, Lcom/android/camera/ui/FilmStripView$DataAdapter$Listener;->onDataUpdated(Lcom/android/camera/ui/FilmStripView$DataAdapter$UpdateReporter;)V

    :cond_0
    return-void
.end method
