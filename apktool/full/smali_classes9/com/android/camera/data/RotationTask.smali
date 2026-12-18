.class public Lcom/android/camera/data/RotationTask;
.super Landroid/os/AsyncTask;
.source "RotationTask.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/os/AsyncTask<",
        "Lcom/android/camera/data/LocalData;",
        "Ljava/lang/Void;",
        "Lcom/android/camera/data/LocalData;",
        ">;"
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "CAM_RotationTask"


# instance fields
.field private final mAdapter:Lcom/android/camera/data/LocalDataAdapter;

.field private final mClockwise:Z

.field private final mContext:Landroid/content/Context;

.field private final mCurrentDataId:I

.field private mProgress:Landroid/app/ProgressDialog;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/android/camera/data/LocalDataAdapter;IZ)V
    .locals 0

    .line 48
    invoke-direct {p0}, Landroid/os/AsyncTask;-><init>()V

    .line 49
    iput-object p1, p0, Lcom/android/camera/data/RotationTask;->mContext:Landroid/content/Context;

    .line 50
    iput-object p2, p0, Lcom/android/camera/data/RotationTask;->mAdapter:Lcom/android/camera/data/LocalDataAdapter;

    .line 51
    iput p3, p0, Lcom/android/camera/data/RotationTask;->mCurrentDataId:I

    .line 52
    iput-boolean p4, p0, Lcom/android/camera/data/RotationTask;->mClockwise:Z

    return-void
.end method

.method private rotateInJpegExif(Lcom/android/camera/data/LocalData;)Lcom/android/camera/data/LocalData;
    .locals 33

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    .line 79
    instance-of v2, v1, Lcom/android/camera/data/LocalMediaData$PhotoData;

    const/4 v3, 0x0

    const-string v4, "CAM_RotationTask"

    if-nez v2, :cond_0

    const-string v0, "Rotation can only happen on PhotoData."

    .line 80
    invoke-static {v4, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-object v3

    .line 84
    :cond_0
    move-object v2, v1

    check-cast v2, Lcom/android/camera/data/LocalMediaData$PhotoData;

    .line 85
    invoke-virtual {v2}, Lcom/android/camera/data/LocalMediaData$PhotoData;->getOrientation()I

    move-result v5

    .line 87
    iget-boolean v6, v0, Lcom/android/camera/data/RotationTask;->mClockwise:Z

    if-eqz v6, :cond_1

    add-int/lit8 v5, v5, 0x5a

    .line 88
    rem-int/lit16 v5, v5, 0x168

    goto :goto_0

    :cond_1
    add-int/lit16 v5, v5, 0x10e

    .line 90
    rem-int/lit16 v5, v5, 0x168

    .line 93
    :goto_0
    invoke-virtual {v2}, Lcom/android/camera/data/LocalMediaData;->getPath()Ljava/lang/String;

    move-result-object v6

    .line 94
    new-instance v7, Landroid/content/ContentValues;

    invoke-direct {v7}, Landroid/content/ContentValues;-><init>()V

    .line 97
    invoke-virtual {v2}, Lcom/android/camera/data/LocalMediaData;->getMimeType()Ljava/lang/String;

    move-result-object v8

    const-string v9, "image/jpeg"

    invoke-virtual {v8, v9}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v8

    const/4 v9, 0x1

    const/4 v10, 0x0

    if-eqz v8, :cond_3

    .line 98
    new-instance v8, Lcom/android/camera/exif/ExifInterface;

    invoke-direct {v8}, Lcom/android/camera/exif/ExifInterface;-><init>()V

    .line 99
    sget v11, Lcom/android/camera/exif/ExifInterface;->TAG_ORIENTATION:I

    .line 101
    invoke-static {v5}, Lcom/android/camera/exif/ExifInterface;->getOrientationValueForRotation(I)S

    move-result v12

    invoke-static {v12}, Ljava/lang/Short;->valueOf(S)Ljava/lang/Short;

    move-result-object v12

    .line 99
    invoke-virtual {v8, v11, v12}, Lcom/android/camera/exif/ExifInterface;->buildTag(ILjava/lang/Object;)Lcom/android/camera/exif/ExifTag;

    move-result-object v12

    if-eqz v12, :cond_2

    .line 104
    invoke-virtual {v8, v12}, Lcom/android/camera/exif/ExifInterface;->setTag(Lcom/android/camera/exif/ExifTag;)Lcom/android/camera/exif/ExifTag;

    .line 107
    :try_start_0
    invoke-virtual {v8, v6}, Lcom/android/camera/exif/ExifInterface;->forceRewriteExif(Ljava/lang/String;)V

    .line 108
    new-instance v8, Ljava/io/File;

    invoke-direct {v8, v6}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8}, Ljava/io/File;->length()J

    move-result-wide v11

    const-string v8, "_size"

    .line 109
    invoke-static {v11, v12}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v11

    invoke-virtual {v7, v8, v11}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V
    :try_end_0
    .catch Ljava/io/FileNotFoundException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    move/from16 v23, v5

    move v4, v9

    goto :goto_2

    .line 115
    :catch_0
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "Cannot set exif data: "

    invoke-virtual {v8, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v4, v6}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_1

    .line 113
    :catch_1
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "Cannot find file to set exif: "

    invoke-virtual {v8, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v4, v6}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_1

    .line 118
    :cond_2
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "Cannot build tag: "

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v4, v6}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :cond_3
    :goto_1
    move v4, v10

    move/from16 v23, v4

    :goto_2
    if-eqz v4, :cond_5

    const-string v4, "orientation"

    .line 125
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v7, v4, v5}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 126
    iget-object v0, v0, Lcom/android/camera/data/RotationTask;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    invoke-virtual {v2}, Lcom/android/camera/data/LocalMediaData$PhotoData;->getContentUri()Landroid/net/Uri;

    move-result-object v4

    invoke-virtual {v0, v4, v7, v3, v3}, Landroid/content/ContentResolver;->update(Landroid/net/Uri;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    .line 128
    invoke-interface/range {p1 .. p1}, Lcom/android/camera/ui/FilmStripView$ImageData;->getLatLong()[D

    move-result-object v0

    if-eqz v0, :cond_4

    .line 132
    aget-wide v3, v0, v10

    .line 133
    aget-wide v5, v0, v9

    move-wide/from16 v28, v3

    move-wide/from16 v30, v5

    goto :goto_3

    :cond_4
    const-wide/16 v3, 0x0

    move-wide/from16 v28, v3

    move-wide/from16 v30, v28

    .line 136
    :goto_3
    new-instance v3, Lcom/android/camera/data/LocalMediaData$PhotoData;

    move-object v11, v3

    invoke-interface/range {p1 .. p1}, Lcom/android/camera/data/LocalData;->getContentId()J

    move-result-wide v12

    invoke-interface/range {p1 .. p1}, Lcom/android/camera/data/LocalData;->getTitle()Ljava/lang/String;

    move-result-object v14

    .line 137
    invoke-interface/range {p1 .. p1}, Lcom/android/camera/data/LocalData;->getMimeType()Ljava/lang/String;

    move-result-object v15

    invoke-interface/range {p1 .. p1}, Lcom/android/camera/data/LocalData;->getDateTaken()J

    move-result-wide v16

    invoke-interface/range {p1 .. p1}, Lcom/android/camera/data/LocalData;->getDateAdded()J

    move-result-wide v18

    invoke-interface/range {p1 .. p1}, Lcom/android/camera/data/LocalData;->getDateModified()J

    move-result-wide v20

    .line 138
    invoke-interface/range {p1 .. p1}, Lcom/android/camera/data/LocalData;->getPath()Ljava/lang/String;

    move-result-object v22

    invoke-virtual {v2}, Lcom/android/camera/data/LocalMediaData;->getWidth()I

    move-result v24

    .line 139
    invoke-virtual {v2}, Lcom/android/camera/data/LocalMediaData;->getHeight()I

    move-result v25

    invoke-interface/range {p1 .. p1}, Lcom/android/camera/data/LocalData;->getSizeInBytes()J

    move-result-wide v26

    invoke-interface/range {p1 .. p1}, Lcom/android/camera/data/LocalData;->getIsVoicePicture()Z

    move-result v32

    invoke-direct/range {v11 .. v32}, Lcom/android/camera/data/LocalMediaData$PhotoData;-><init>(JLjava/lang/String;Ljava/lang/String;JJJLjava/lang/String;IIIJDDZ)V

    :cond_5
    return-object v3
.end method


# virtual methods
.method protected varargs doInBackground([Lcom/android/camera/data/LocalData;)Lcom/android/camera/data/LocalData;
    .locals 1

    const/4 v0, 0x0

    .line 68
    aget-object p1, p1, v0

    invoke-direct {p0, p1}, Lcom/android/camera/data/RotationTask;->rotateInJpegExif(Lcom/android/camera/data/LocalData;)Lcom/android/camera/data/LocalData;

    move-result-object p0

    return-object p0
.end method

.method protected bridge synthetic doInBackground([Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 39
    check-cast p1, [Lcom/android/camera/data/LocalData;

    invoke-virtual {p0, p1}, Lcom/android/camera/data/RotationTask;->doInBackground([Lcom/android/camera/data/LocalData;)Lcom/android/camera/data/LocalData;

    move-result-object p0

    return-object p0
.end method

.method protected onPostExecute(Lcom/android/camera/data/LocalData;)V
    .locals 1

    .line 147
    iget-object v0, p0, Lcom/android/camera/data/RotationTask;->mProgress:Landroid/app/ProgressDialog;

    invoke-virtual {v0}, Landroid/app/ProgressDialog;->dismiss()V

    if-eqz p1, :cond_0

    .line 149
    iget-object v0, p0, Lcom/android/camera/data/RotationTask;->mAdapter:Lcom/android/camera/data/LocalDataAdapter;

    iget p0, p0, Lcom/android/camera/data/RotationTask;->mCurrentDataId:I

    invoke-interface {v0, p0, p1}, Lcom/android/camera/data/LocalDataAdapter;->updateData(ILcom/android/camera/data/LocalData;)V

    :cond_0
    return-void
.end method

.method protected bridge synthetic onPostExecute(Ljava/lang/Object;)V
    .locals 0

    .line 39
    check-cast p1, Lcom/android/camera/data/LocalData;

    invoke-virtual {p0, p1}, Lcom/android/camera/data/RotationTask;->onPostExecute(Lcom/android/camera/data/LocalData;)V

    return-void
.end method

.method protected onPreExecute()V
    .locals 3

    .line 58
    new-instance v0, Landroid/app/ProgressDialog;

    iget-object v1, p0, Lcom/android/camera/data/RotationTask;->mContext:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/app/ProgressDialog;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/android/camera/data/RotationTask;->mProgress:Landroid/app/ProgressDialog;

    .line 59
    iget-boolean v1, p0, Lcom/android/camera/data/RotationTask;->mClockwise:Z

    if-eqz v1, :cond_0

    const v1, 0x7f1207ff

    goto :goto_0

    :cond_0
    const v1, 0x7f1207fe

    .line 60
    :goto_0
    iget-object v2, p0, Lcom/android/camera/data/RotationTask;->mContext:Landroid/content/Context;

    invoke-virtual {v2, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/ProgressDialog;->setTitle(Ljava/lang/CharSequence;)V

    .line 61
    iget-object v0, p0, Lcom/android/camera/data/RotationTask;->mProgress:Landroid/app/ProgressDialog;

    iget-object v1, p0, Lcom/android/camera/data/RotationTask;->mContext:Landroid/content/Context;

    const v2, 0x7f12030e

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/ProgressDialog;->setMessage(Ljava/lang/CharSequence;)V

    .line 62
    iget-object v0, p0, Lcom/android/camera/data/RotationTask;->mProgress:Landroid/app/ProgressDialog;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/app/ProgressDialog;->setCancelable(Z)V

    .line 63
    iget-object p0, p0, Lcom/android/camera/data/RotationTask;->mProgress:Landroid/app/ProgressDialog;

    invoke-virtual {p0}, Landroid/app/ProgressDialog;->show()V

    return-void
.end method
