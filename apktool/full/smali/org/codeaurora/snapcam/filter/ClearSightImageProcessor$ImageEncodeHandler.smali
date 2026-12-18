.class Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor$ImageEncodeHandler;
.super Landroid/os/Handler;
.source "ClearSightImageProcessor.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "ImageEncodeHandler"
.end annotation


# instance fields
.field private CLEAR_SIGHT_IMAGE_SAVE_DELAY:J

.field private mBayerImage:Landroid/media/Image;

.field private mClearSightImage:Landroid/media/Image;

.field private mClearSightReady:Z

.field private mDepthMap:Lorg/codeaurora/snapcam/filter/GDepth$DepthMap;

.field private mDepthMapReady:Z

.field private mEncodeRequest:S

.field private mEncodeResults:S

.field private mGImage:Lorg/codeaurora/snapcam/filter/GImage;

.field private mHasFailure:Z

.field private mMonoImage:Landroid/media/Image;

.field private mNamedEntity:Lcom/android/camera/CaptureModule$NamedImages$NamedEntity;

.field final synthetic this$0:Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor;


# direct methods
.method public constructor <init>(Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor;Landroid/os/Looper;)V
    .locals 0

    .line 1157
    iput-object p1, p0, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor$ImageEncodeHandler;->this$0:Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor;

    .line 1158
    invoke-direct {p0, p2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    const-wide/16 p1, 0x1f4

    .line 1155
    iput-wide p1, p0, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor$ImageEncodeHandler;->CLEAR_SIGHT_IMAGE_SAVE_DELAY:J

    return-void
.end method

.method private isReadyToSave()Z
    .locals 1

    .line 1288
    iget-boolean v0, p0, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor$ImageEncodeHandler;->mDepthMapReady:Z

    if-eqz v0, :cond_0

    iget-boolean p0, p0, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor$ImageEncodeHandler;->mClearSightReady:Z

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private processNewEvent(Landroid/os/Message;)V
    .locals 5

    .line 1191
    iget v0, p1, Landroid/os/Message;->what:I

    const-string v1, "ClearSightImageProcessor"

    const/4 v2, 0x2

    const/4 v3, 0x1

    if-ne v0, v3, :cond_2

    .line 1192
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "processNewEncodeEvent - newImg: "

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v4, p1, Landroid/os/Message;->arg1:I

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1193
    iget v0, p1, Landroid/os/Message;->arg1:I

    const-string v1, "jpg"

    if-ne v0, v3, :cond_0

    .line 1194
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Landroid/media/Image;

    iput-object p1, p0, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor$ImageEncodeHandler;->mMonoImage:Landroid/media/Image;

    .line 1195
    iget-short p1, p0, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor$ImageEncodeHandler;->mEncodeResults:S

    or-int/lit8 p1, p1, 0x4

    int-to-short p1, p1

    iput-short p1, p0, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor$ImageEncodeHandler;->mEncodeResults:S

    .line 1196
    iget-object p1, p0, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor$ImageEncodeHandler;->this$0:Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor;

    invoke-static {p1}, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor;->access$2300(Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor;)Z

    move-result p1

    if-eqz p1, :cond_6

    .line 1197
    iget-object p1, p0, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor$ImageEncodeHandler;->this$0:Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor;

    iget-object p0, p0, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor$ImageEncodeHandler;->mMonoImage:Landroid/media/Image;

    invoke-virtual {p1, p0}, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor;->getJpegData(Landroid/media/Image;)[B

    move-result-object p0

    const-string v0, "mono"

    invoke-static {p1, p0, v0, v1}, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor;->access$2400(Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor;[BLjava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_0

    .line 1199
    :cond_0
    iget-object v0, p0, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor$ImageEncodeHandler;->mBayerImage:Landroid/media/Image;

    if-nez v0, :cond_1

    .line 1200
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Landroid/media/Image;

    iput-object p1, p0, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor$ImageEncodeHandler;->mBayerImage:Landroid/media/Image;

    .line 1201
    iget-short p1, p0, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor$ImageEncodeHandler;->mEncodeResults:S

    or-int/2addr p1, v2

    int-to-short p1, p1

    iput-short p1, p0, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor$ImageEncodeHandler;->mEncodeResults:S

    .line 1202
    new-instance p1, Lorg/codeaurora/snapcam/filter/GImage;

    iget-object v0, p0, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor$ImageEncodeHandler;->this$0:Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor;

    iget-object v2, p0, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor$ImageEncodeHandler;->mBayerImage:Landroid/media/Image;

    invoke-virtual {v0, v2}, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor;->getJpegData(Landroid/media/Image;)[B

    move-result-object v0

    const-string v2, "image/jpeg"

    invoke-direct {p1, v0, v2}, Lorg/codeaurora/snapcam/filter/GImage;-><init>([BLjava/lang/String;)V

    iput-object p1, p0, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor$ImageEncodeHandler;->mGImage:Lorg/codeaurora/snapcam/filter/GImage;

    .line 1203
    iget-object p1, p0, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor$ImageEncodeHandler;->this$0:Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor;

    invoke-static {p1}, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor;->access$2300(Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor;)Z

    move-result p1

    if-eqz p1, :cond_6

    .line 1204
    iget-object p1, p0, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor$ImageEncodeHandler;->this$0:Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor;

    iget-object p0, p0, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor$ImageEncodeHandler;->mBayerImage:Landroid/media/Image;

    invoke-virtual {p1, p0}, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor;->getJpegData(Landroid/media/Image;)[B

    move-result-object p0

    const-string v0, "bayer"

    invoke-static {p1, p0, v0, v1}, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor;->access$2400(Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor;[BLjava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 1207
    :cond_1
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Landroid/media/Image;

    iput-object p1, p0, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor$ImageEncodeHandler;->mClearSightImage:Landroid/media/Image;

    .line 1208
    iget-short p1, p0, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor$ImageEncodeHandler;->mEncodeResults:S

    or-int/2addr p1, v3

    int-to-short p1, p1

    iput-short p1, p0, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor$ImageEncodeHandler;->mEncodeResults:S

    goto :goto_0

    :cond_2
    if-ne v0, v2, :cond_3

    .line 1212
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "processNewEncodeEvent - newResult: "

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p1, p1, Landroid/os/Message;->arg1:I

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    .line 1214
    :cond_3
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "processNewEncodeEvent - newFailure: "

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v4, p1, Landroid/os/Message;->arg1:I

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1215
    iput-boolean v3, p0, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor$ImageEncodeHandler;->mHasFailure:Z

    .line 1216
    iget v0, p1, Landroid/os/Message;->arg1:I

    if-ne v0, v3, :cond_4

    .line 1217
    iget-short p1, p0, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor$ImageEncodeHandler;->mEncodeResults:S

    or-int/lit8 p1, p1, 0x4

    int-to-short p1, p1

    iput-short p1, p0, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor$ImageEncodeHandler;->mEncodeResults:S

    goto :goto_0

    .line 1219
    :cond_4
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Landroid/hardware/camera2/CaptureFailure;

    .line 1220
    invoke-virtual {p1}, Landroid/hardware/camera2/CaptureFailure;->getRequest()Landroid/hardware/camera2/CaptureRequest;

    move-result-object p1

    invoke-virtual {p1}, Landroid/hardware/camera2/CaptureRequest;->getTag()Ljava/lang/Object;

    move-result-object p1

    if-eqz p1, :cond_5

    .line 1221
    iget-short p1, p0, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor$ImageEncodeHandler;->mEncodeResults:S

    or-int/2addr p1, v3

    int-to-short p1, p1

    iput-short p1, p0, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor$ImageEncodeHandler;->mEncodeResults:S

    goto :goto_0

    .line 1223
    :cond_5
    iget-short p1, p0, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor$ImageEncodeHandler;->mEncodeResults:S

    or-int/2addr p1, v2

    int-to-short p1, p1

    iput-short p1, p0, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor$ImageEncodeHandler;->mEncodeResults:S

    :cond_6
    :goto_0
    return-void
.end method

.method private processNewGDepth(Landroid/os/Message;)V
    .locals 0

    .line 1229
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Lorg/codeaurora/snapcam/filter/GDepth$DepthMap;

    iput-object p1, p0, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor$ImageEncodeHandler;->mDepthMap:Lorg/codeaurora/snapcam/filter/GDepth$DepthMap;

    const/4 p1, 0x1

    .line 1230
    iput-boolean p1, p0, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor$ImageEncodeHandler;->mDepthMapReady:Z

    return-void
.end method

.method private saveClearSightImage()V
    .locals 19

    move-object/from16 v0, p0

    .line 1234
    invoke-direct/range {p0 .. p0}, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor$ImageEncodeHandler;->isReadyToSave()Z

    move-result v1

    const-string v2, "ClearSightImageProcessor"

    if-eqz v1, :cond_b

    iget-short v1, v0, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor$ImageEncodeHandler;->mEncodeRequest:S

    iget-short v3, v0, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor$ImageEncodeHandler;->mEncodeResults:S

    if-eq v1, v3, :cond_0

    goto/16 :goto_5

    .line 1239
    :cond_0
    iget-boolean v1, v0, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor$ImageEncodeHandler;->mHasFailure:Z

    const/4 v3, 0x0

    if-eqz v1, :cond_2

    const-string v1, "saveClearSightImage has failure - aborting."

    .line 1241
    invoke-static {v2, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1242
    iget-object v1, v0, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor$ImageEncodeHandler;->this$0:Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor;

    invoke-static {v1}, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor;->access$1400(Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor;)Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor$Callback;

    move-result-object v1

    if-eqz v1, :cond_1

    iget-object v1, v0, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor$ImageEncodeHandler;->this$0:Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor;

    invoke-static {v1}, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor;->access$1400(Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor;)Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor$Callback;

    move-result-object v1

    invoke-interface {v1, v3}, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor$Callback;->onClearSightFailure([B)V

    .line 1243
    :cond_1
    invoke-virtual/range {p0 .. p0}, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor$ImageEncodeHandler;->resetParams()V

    return-void

    :cond_2
    const-string v1, "saveClearSightImage"

    .line 1247
    invoke-static {v2, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1248
    iget-object v1, v0, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor$ImageEncodeHandler;->this$0:Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor;

    iget-object v2, v0, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor$ImageEncodeHandler;->mClearSightImage:Landroid/media/Image;

    invoke-virtual {v1, v2}, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor;->getJpegData(Landroid/media/Image;)[B

    move-result-object v1

    .line 1250
    iget-object v2, v0, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor$ImageEncodeHandler;->mNamedEntity:Lcom/android/camera/CaptureModule$NamedImages$NamedEntity;

    if-nez v2, :cond_3

    goto :goto_0

    :cond_3
    iget-object v3, v2, Lcom/android/camera/CaptureModule$NamedImages$NamedEntity;->title:Ljava/lang/String;

    :goto_0
    move-object v8, v3

    if-nez v2, :cond_4

    const-wide/16 v2, -0x1

    goto :goto_1

    .line 1251
    :cond_4
    iget-wide v2, v2, Lcom/android/camera/CaptureModule$NamedImages$NamedEntity;->date:J

    :goto_1
    move-wide v9, v2

    .line 1255
    iget-object v2, v0, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor$ImageEncodeHandler;->mBayerImage:Landroid/media/Image;

    if-eqz v2, :cond_5

    .line 1256
    invoke-virtual {v2}, Landroid/media/Image;->getWidth()I

    .line 1257
    iget-object v2, v0, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor$ImageEncodeHandler;->mBayerImage:Landroid/media/Image;

    invoke-virtual {v2}, Landroid/media/Image;->getHeight()I

    .line 1259
    :cond_5
    iget-object v2, v0, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor$ImageEncodeHandler;->mClearSightImage:Landroid/media/Image;

    if-eqz v2, :cond_6

    .line 1260
    invoke-virtual {v2}, Landroid/media/Image;->getWidth()I

    move-result v2

    .line 1261
    iget-object v3, v0, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor$ImageEncodeHandler;->mClearSightImage:Landroid/media/Image;

    invoke-virtual {v3}, Landroid/media/Image;->getHeight()I

    move-result v3

    move v12, v2

    move v13, v3

    goto :goto_2

    :cond_6
    const/4 v2, 0x0

    move v12, v2

    move v13, v12

    .line 1264
    :goto_2
    iget-object v2, v0, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor$ImageEncodeHandler;->this$0:Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor;

    iget-object v3, v0, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor$ImageEncodeHandler;->mBayerImage:Landroid/media/Image;

    invoke-virtual {v2, v3}, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor;->getJpegData(Landroid/media/Image;)[B

    move-result-object v2

    if-eqz v2, :cond_a

    .line 1266
    invoke-static {v2}, Lcom/android/camera/Exif;->getExif([B)Lcom/android/camera/exif/ExifInterface;

    move-result-object v15

    .line 1267
    invoke-static {v15}, Lcom/android/camera/Exif;->getOrientation(Lcom/android/camera/exif/ExifInterface;)I

    move-result v14

    if-eqz v1, :cond_7

    .line 1270
    iget-object v3, v0, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor$ImageEncodeHandler;->this$0:Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor;

    invoke-static {v3}, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor;->access$1400(Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor;)Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor$Callback;

    move-result-object v3

    if-eqz v3, :cond_8

    iget-object v3, v0, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor$ImageEncodeHandler;->this$0:Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor;

    invoke-static {v3}, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor;->access$1400(Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor;)Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor$Callback;

    move-result-object v3

    invoke-interface {v3, v1}, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor$Callback;->onClearSightSuccess([B)V

    goto :goto_3

    .line 1272
    :cond_7
    iget-object v3, v0, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor$ImageEncodeHandler;->this$0:Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor;

    invoke-static {v3}, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor;->access$1400(Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor;)Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor$Callback;

    move-result-object v3

    if-eqz v3, :cond_8

    iget-object v3, v0, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor$ImageEncodeHandler;->this$0:Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor;

    invoke-static {v3}, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor;->access$1400(Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor;)Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor$Callback;

    move-result-object v3

    invoke-interface {v3, v2}, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor$Callback;->onClearSightFailure([B)V

    .line 1277
    :cond_8
    :goto_3
    iget-object v3, v0, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor$ImageEncodeHandler;->this$0:Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor;

    invoke-static {v3}, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor;->access$1600(Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor;)Lcom/android/camera/MediaSaveService;

    move-result-object v4

    if-eqz v1, :cond_9

    move-object v5, v1

    goto :goto_4

    :cond_9
    move-object v5, v2

    .line 1278
    :goto_4
    iget-object v6, v0, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor$ImageEncodeHandler;->mGImage:Lorg/codeaurora/snapcam/filter/GImage;

    iget-object v7, v0, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor$ImageEncodeHandler;->mDepthMap:Lorg/codeaurora/snapcam/filter/GDepth$DepthMap;

    const/4 v11, 0x0

    iget-object v1, v0, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor$ImageEncodeHandler;->this$0:Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor;

    .line 1281
    invoke-static {v1}, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor;->access$2500(Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor;)Lcom/android/camera/MediaSaveService$OnMediaSavedListener;

    move-result-object v16

    iget-object v1, v0, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor$ImageEncodeHandler;->this$0:Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor;

    .line 1282
    invoke-static {v1}, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor;->access$1600(Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor;)Lcom/android/camera/MediaSaveService;

    move-result-object v1

    invoke-virtual {v1}, Landroid/app/Service;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v17

    const-string v18, "jpeg"

    .line 1277
    invoke-virtual/range {v4 .. v18}, Lcom/android/camera/MediaSaveService;->addClearsightImage([BLorg/codeaurora/snapcam/filter/GImage;Lorg/codeaurora/snapcam/filter/GDepth$DepthMap;Ljava/lang/String;JLandroid/location/Location;IIILcom/android/camera/exif/ExifInterface;Lcom/android/camera/MediaSaveService$OnMediaSavedListener;Landroid/content/ContentResolver;Ljava/lang/String;)V

    .line 1284
    :cond_a
    invoke-virtual/range {p0 .. p0}, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor$ImageEncodeHandler;->resetParams()V

    return-void

    :cond_b
    :goto_5
    const-string v0, "saveClearSightImage - not yet ready to save"

    .line 1235
    invoke-static {v2, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .locals 4

    .line 1163
    iget-object v0, p0, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor$ImageEncodeHandler;->this$0:Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor;

    invoke-static {v0}, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor;->access$000(Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 1165
    :cond_0
    iget v0, p1, Landroid/os/Message;->what:I

    const-string v1, "ClearSightImageProcessor"

    if-eqz v0, :cond_4

    const/4 v2, 0x1

    if-eq v0, v2, :cond_3

    const/4 v3, 0x2

    if-eq v0, v3, :cond_3

    const/4 v3, 0x3

    if-eq v0, v3, :cond_3

    const/4 v3, 0x6

    if-eq v0, v3, :cond_2

    const/16 v1, 0x9

    if-eq v0, v1, :cond_1

    goto :goto_0

    .line 1184
    :cond_1
    invoke-direct {p0, p1}, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor$ImageEncodeHandler;->processNewGDepth(Landroid/os/Message;)V

    .line 1185
    invoke-direct {p0}, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor$ImageEncodeHandler;->saveClearSightImage()V

    goto :goto_0

    :cond_2
    const-string v0, "ImageEncodeEvent - END_CAPTURE"

    .line 1171
    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1172
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lcom/android/camera/CaptureModule$NamedImages$NamedEntity;

    iput-object v0, p0, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor$ImageEncodeHandler;->mNamedEntity:Lcom/android/camera/CaptureModule$NamedImages$NamedEntity;

    .line 1173
    iget p1, p1, Landroid/os/Message;->arg1:I

    int-to-short p1, p1

    iput-short p1, p0, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor$ImageEncodeHandler;->mEncodeRequest:S

    .line 1174
    iput-boolean v2, p0, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor$ImageEncodeHandler;->mClearSightReady:Z

    .line 1175
    invoke-direct {p0}, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor$ImageEncodeHandler;->saveClearSightImage()V

    goto :goto_0

    .line 1180
    :cond_3
    invoke-direct {p0, p1}, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor$ImageEncodeHandler;->processNewEvent(Landroid/os/Message;)V

    .line 1181
    invoke-direct {p0}, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor$ImageEncodeHandler;->saveClearSightImage()V

    goto :goto_0

    :cond_4
    const-string p1, "ImageEncodeEvent - START_CAPTURE"

    .line 1167
    invoke-static {v1, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1168
    invoke-virtual {p0}, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor$ImageEncodeHandler;->resetParams()V

    :goto_0
    return-void
.end method

.method resetParams()V
    .locals 2

    .line 1292
    iget-object v0, p0, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor$ImageEncodeHandler;->mBayerImage:Landroid/media/Image;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 1293
    invoke-virtual {v0}, Landroid/media/Image;->close()V

    .line 1294
    iput-object v1, p0, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor$ImageEncodeHandler;->mBayerImage:Landroid/media/Image;

    .line 1296
    :cond_0
    iget-object v0, p0, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor$ImageEncodeHandler;->mMonoImage:Landroid/media/Image;

    if-eqz v0, :cond_1

    .line 1297
    invoke-virtual {v0}, Landroid/media/Image;->close()V

    .line 1298
    iput-object v1, p0, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor$ImageEncodeHandler;->mMonoImage:Landroid/media/Image;

    .line 1300
    :cond_1
    iget-object v0, p0, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor$ImageEncodeHandler;->mClearSightImage:Landroid/media/Image;

    if-eqz v0, :cond_2

    .line 1301
    invoke-virtual {v0}, Landroid/media/Image;->close()V

    .line 1302
    iput-object v1, p0, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor$ImageEncodeHandler;->mClearSightImage:Landroid/media/Image;

    .line 1304
    :cond_2
    iput-object v1, p0, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor$ImageEncodeHandler;->mNamedEntity:Lcom/android/camera/CaptureModule$NamedImages$NamedEntity;

    const/4 v0, 0x0

    .line 1305
    iput-boolean v0, p0, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor$ImageEncodeHandler;->mHasFailure:Z

    .line 1306
    iput-short v0, p0, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor$ImageEncodeHandler;->mEncodeRequest:S

    .line 1307
    iput-short v0, p0, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor$ImageEncodeHandler;->mEncodeResults:S

    .line 1308
    iput-object v1, p0, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor$ImageEncodeHandler;->mGImage:Lorg/codeaurora/snapcam/filter/GImage;

    .line 1309
    iput-boolean v0, p0, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor$ImageEncodeHandler;->mDepthMapReady:Z

    .line 1310
    iput-boolean v0, p0, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor$ImageEncodeHandler;->mClearSightReady:Z

    return-void
.end method
