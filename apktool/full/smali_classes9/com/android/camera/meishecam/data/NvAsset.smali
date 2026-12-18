.class public Lcom/android/camera/meishecam/data/NvAsset;
.super Ljava/lang/Object;
.source "NvAsset.java"


# static fields
.field public static final ASSET_ANIMATED_STICKER:I = 0x4

.field public static final ASSET_ANIMATION_COMPANY:I = 0x1a

.field public static final ASSET_ANIMATION_IN:I = 0x18

.field public static final ASSET_ANIMATION_OUT:I = 0x19

.field public static final ASSET_ARSCENE_FACE:I = 0xf

.field public static final ASSET_CAPTION_ANIMATION:I = 0x14

.field public static final ASSET_CAPTION_BUBBLE:I = 0x13

.field public static final ASSET_CAPTION_IN_ANIMATION:I = 0x15

.field public static final ASSET_CAPTION_OUT_ANIMATION:I = 0x16

.field public static final ASSET_CAPTION_RICH_WORD:I = 0x12

.field public static final ASSET_CAPTION_STYLE:I = 0x3

.field public static final ASSET_CAPTURE_SCENE:I = 0x8

.field public static final ASSET_CHANGE_SPEED_CURVE:I = 0x1b

.field public static final ASSET_COMPOUND_CAPTION:I = 0x10

.field public static final ASSET_CUSTOM_ANIMATED_STICKER:I = 0xc

.field public static final ASSET_FACE1_STICKER:I = 0xb

.field public static final ASSET_FACE_BUNDLE_STICKER:I = 0xe

.field public static final ASSET_FACE_STICKER:I = 0xa

.field public static final ASSET_FILTER:I = 0x2

.field public static final ASSET_FONT:I = 0x6

.field public static final ASSET_MIMO:I = 0x17

.field public static final ASSET_PARTICLE:I = 0x9

.field public static final ASSET_PHOTO_ALBUM:I = 0x11

.field public static final ASSET_SUPER_ZOOM:I = 0xd

.field public static final ASSET_THEME:I = 0x1

.field public static final ASSET_VIDEO_TRANSITION:I = 0x5

.field public static final AspectRatio_16v9:I = 0x1

.field public static final AspectRatio_18v9:I = 0x20

.field public static final AspectRatio_1v1:I = 0x2

.field public static final AspectRatio_21v9:I = 0x200

.field public static final AspectRatio_3v4:I = 0x10

.field public static final AspectRatio_4v3:I = 0x8

.field public static final AspectRatio_9v16:I = 0x4

.field public static final AspectRatio_9v18:I = 0x40

.field public static final AspectRatio_9v21:I = 0x400

.field public static final AspectRatio_All:I = 0x67f

.field public static final AspectRatio_NoFitRatio:I = 0x0

.field public static final DownloadStatusDecompressing:I = 0x3

.field public static final DownloadStatusDecompressingFailed:I = 0x6

.field public static final DownloadStatusFailed:I = 0x5

.field public static final DownloadStatusFinished:I = 0x4

.field public static final DownloadStatusInProgress:I = 0x2

.field public static final DownloadStatusNone:I = 0x0

.field public static final DownloadStatusPending:I = 0x1

.field public static final NV_CATEGORY_ID_ALL:I = 0x0

.field public static final NV_CATEGORY_ID_ANIMATION_COMPANY:I = 0xa

.field public static final NV_CATEGORY_ID_ANIMATION_IN:I = 0x8

.field public static final NV_CATEGORY_ID_ANIMATION_OUT:I = 0x9

.field public static final NV_CATEGORY_ID_CUSTOM:I = 0x4e20

.field public static final NV_CATEGORY_ID_DOUYINFILTER:I = 0x7

.field public static final NV_CATEGORY_ID_PARTICLE_TOUCH_TYPE:I = 0x2

.field public static final RatioArray:[I

.field public static final RatioStringArray:[Ljava/lang/String;


# instance fields
.field public aspectRatio:I

.field public assetDescription:Ljava/lang/String;

.field public assetType:I

.field public bundledLocalDirPath:Ljava/lang/String;

.field public categoryId:I

.field public coverUrl:Ljava/lang/String;

.field public desc:Ljava/lang/String;

.field public downloadProgress:I

.field public downloadStatus:I

.field public fxFileName:Ljava/lang/String;

.field public isReserved:Z

.field public localDirPath:Ljava/lang/String;

.field public minAppVersion:Ljava/lang/String;

.field public name:Ljava/lang/String;

.field public remotePackageSize:I

.field public remotePackageUrl:Ljava/lang/String;

.field public remoteVersion:I

.field public tags:Ljava/lang/String;

.field public uuid:Ljava/lang/String;

.field public version:I


# direct methods
.method static constructor <clinit>()V
    .locals 11

    const/16 v0, 0xa

    new-array v0, v0, [I

    .line 53
    fill-array-data v0, :array_0

    sput-object v0, Lcom/android/camera/meishecam/data/NvAsset;->RatioArray:[I

    const-string v1, "16:9"

    const-string v2, "1:1"

    const-string v3, "9:16"

    const-string v4, "3:4"

    const-string v5, "4:3"

    const-string v6, "21:9"

    const-string v7, "9:21"

    const-string v8, "18:9"

    const-string v9, "9:18"

    const-string v10, "\u901a\u7528"

    .line 66
    filled-new-array/range {v1 .. v10}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/android/camera/meishecam/data/NvAsset;->RatioStringArray:[Ljava/lang/String;

    return-void

    :array_0
    .array-data 4
        0x1
        0x2
        0x4
        0x10
        0x8
        0x200
        0x400
        0x20
        0x40
        0x67f
    .end array-data
.end method

.method public constructor <init>()V
    .locals 3

    .line 8
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, ""

    .line 130
    iput-object v0, p0, Lcom/android/camera/meishecam/data/NvAsset;->uuid:Ljava/lang/String;

    const/4 v1, 0x1

    .line 131
    iput v1, p0, Lcom/android/camera/meishecam/data/NvAsset;->categoryId:I

    .line 132
    iput v1, p0, Lcom/android/camera/meishecam/data/NvAsset;->version:I

    const/4 v2, 0x0

    .line 133
    iput v2, p0, Lcom/android/camera/meishecam/data/NvAsset;->aspectRatio:I

    .line 134
    iput-object v0, p0, Lcom/android/camera/meishecam/data/NvAsset;->name:Ljava/lang/String;

    .line 135
    iput-object v0, p0, Lcom/android/camera/meishecam/data/NvAsset;->coverUrl:Ljava/lang/String;

    .line 136
    iput-object v0, p0, Lcom/android/camera/meishecam/data/NvAsset;->desc:Ljava/lang/String;

    .line 137
    iput-object v0, p0, Lcom/android/camera/meishecam/data/NvAsset;->tags:Ljava/lang/String;

    .line 138
    iput-object v0, p0, Lcom/android/camera/meishecam/data/NvAsset;->minAppVersion:Ljava/lang/String;

    .line 139
    iput-object v0, p0, Lcom/android/camera/meishecam/data/NvAsset;->localDirPath:Ljava/lang/String;

    .line 140
    iput-object v0, p0, Lcom/android/camera/meishecam/data/NvAsset;->bundledLocalDirPath:Ljava/lang/String;

    .line 141
    iput-boolean v2, p0, Lcom/android/camera/meishecam/data/NvAsset;->isReserved:Z

    .line 142
    iput-object v0, p0, Lcom/android/camera/meishecam/data/NvAsset;->remotePackageUrl:Ljava/lang/String;

    .line 143
    iput v1, p0, Lcom/android/camera/meishecam/data/NvAsset;->remoteVersion:I

    .line 144
    iput v2, p0, Lcom/android/camera/meishecam/data/NvAsset;->downloadProgress:I

    .line 145
    iput v2, p0, Lcom/android/camera/meishecam/data/NvAsset;->remotePackageSize:I

    .line 146
    iput v2, p0, Lcom/android/camera/meishecam/data/NvAsset;->downloadStatus:I

    .line 147
    iput v2, p0, Lcom/android/camera/meishecam/data/NvAsset;->assetType:I

    .line 148
    iput-object v0, p0, Lcom/android/camera/meishecam/data/NvAsset;->assetDescription:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public copyAsset(Lcom/android/camera/meishecam/data/NvAsset;)V
    .locals 1

    .line 259
    iget-object v0, p1, Lcom/android/camera/meishecam/data/NvAsset;->uuid:Ljava/lang/String;

    iput-object v0, p0, Lcom/android/camera/meishecam/data/NvAsset;->uuid:Ljava/lang/String;

    .line 260
    iget v0, p1, Lcom/android/camera/meishecam/data/NvAsset;->categoryId:I

    iput v0, p0, Lcom/android/camera/meishecam/data/NvAsset;->categoryId:I

    .line 261
    iget v0, p1, Lcom/android/camera/meishecam/data/NvAsset;->version:I

    iput v0, p0, Lcom/android/camera/meishecam/data/NvAsset;->version:I

    .line 262
    iget v0, p1, Lcom/android/camera/meishecam/data/NvAsset;->aspectRatio:I

    iput v0, p0, Lcom/android/camera/meishecam/data/NvAsset;->aspectRatio:I

    .line 263
    iget-object v0, p1, Lcom/android/camera/meishecam/data/NvAsset;->name:Ljava/lang/String;

    iput-object v0, p0, Lcom/android/camera/meishecam/data/NvAsset;->name:Ljava/lang/String;

    .line 264
    iget-object v0, p1, Lcom/android/camera/meishecam/data/NvAsset;->coverUrl:Ljava/lang/String;

    iput-object v0, p0, Lcom/android/camera/meishecam/data/NvAsset;->coverUrl:Ljava/lang/String;

    .line 265
    iget-object v0, p1, Lcom/android/camera/meishecam/data/NvAsset;->desc:Ljava/lang/String;

    iput-object v0, p0, Lcom/android/camera/meishecam/data/NvAsset;->desc:Ljava/lang/String;

    .line 266
    iget-object v0, p1, Lcom/android/camera/meishecam/data/NvAsset;->tags:Ljava/lang/String;

    iput-object v0, p0, Lcom/android/camera/meishecam/data/NvAsset;->tags:Ljava/lang/String;

    .line 267
    iget-object v0, p1, Lcom/android/camera/meishecam/data/NvAsset;->minAppVersion:Ljava/lang/String;

    iput-object v0, p0, Lcom/android/camera/meishecam/data/NvAsset;->minAppVersion:Ljava/lang/String;

    .line 268
    iget-object v0, p1, Lcom/android/camera/meishecam/data/NvAsset;->localDirPath:Ljava/lang/String;

    iput-object v0, p0, Lcom/android/camera/meishecam/data/NvAsset;->localDirPath:Ljava/lang/String;

    .line 269
    iget-object v0, p1, Lcom/android/camera/meishecam/data/NvAsset;->bundledLocalDirPath:Ljava/lang/String;

    iput-object v0, p0, Lcom/android/camera/meishecam/data/NvAsset;->bundledLocalDirPath:Ljava/lang/String;

    .line 270
    iget-boolean v0, p1, Lcom/android/camera/meishecam/data/NvAsset;->isReserved:Z

    iput-boolean v0, p0, Lcom/android/camera/meishecam/data/NvAsset;->isReserved:Z

    .line 271
    iget-object v0, p1, Lcom/android/camera/meishecam/data/NvAsset;->remotePackageUrl:Ljava/lang/String;

    iput-object v0, p0, Lcom/android/camera/meishecam/data/NvAsset;->remotePackageUrl:Ljava/lang/String;

    .line 272
    iget v0, p1, Lcom/android/camera/meishecam/data/NvAsset;->remoteVersion:I

    iput v0, p0, Lcom/android/camera/meishecam/data/NvAsset;->remoteVersion:I

    .line 273
    iget v0, p1, Lcom/android/camera/meishecam/data/NvAsset;->downloadProgress:I

    iput v0, p0, Lcom/android/camera/meishecam/data/NvAsset;->downloadProgress:I

    .line 274
    iget v0, p1, Lcom/android/camera/meishecam/data/NvAsset;->remotePackageSize:I

    iput v0, p0, Lcom/android/camera/meishecam/data/NvAsset;->remotePackageSize:I

    .line 275
    iget v0, p1, Lcom/android/camera/meishecam/data/NvAsset;->downloadStatus:I

    iput v0, p0, Lcom/android/camera/meishecam/data/NvAsset;->downloadStatus:I

    .line 276
    iget v0, p1, Lcom/android/camera/meishecam/data/NvAsset;->assetType:I

    iput v0, p0, Lcom/android/camera/meishecam/data/NvAsset;->assetType:I

    .line 277
    iget-object p1, p1, Lcom/android/camera/meishecam/data/NvAsset;->assetDescription:Ljava/lang/String;

    iput-object p1, p0, Lcom/android/camera/meishecam/data/NvAsset;->assetDescription:Ljava/lang/String;

    return-void
.end method

.method public getPackageType()I
    .locals 0

    .line 0
    const/4 p0, 0x0

    return p0
.end method

.method public hasRemoteAsset()Z
    .locals 0

    .line 173
    iget-object p0, p0, Lcom/android/camera/meishecam/data/NvAsset;->remotePackageUrl:Ljava/lang/String;

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result p0

    xor-int/lit8 p0, p0, 0x1

    return p0
.end method

.method public hasUpdate()Z
    .locals 2

    .line 181
    invoke-virtual {p0}, Lcom/android/camera/meishecam/data/NvAsset;->isUsable()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Lcom/android/camera/meishecam/data/NvAsset;->hasRemoteAsset()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 184
    :cond_0
    iget v0, p0, Lcom/android/camera/meishecam/data/NvAsset;->remoteVersion:I

    iget p0, p0, Lcom/android/camera/meishecam/data/NvAsset;->version:I

    if-le v0, p0, :cond_1

    const/4 v1, 0x1

    :cond_1
    :goto_0
    return v1
.end method

.method public isInstalling()Z
    .locals 1

    .line 192
    iget p0, p0, Lcom/android/camera/meishecam/data/NvAsset;->downloadStatus:I

    const/4 v0, 0x3

    if-ne p0, v0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public isInstallingFailed()Z
    .locals 1

    .line 200
    iget p0, p0, Lcom/android/camera/meishecam/data/NvAsset;->downloadStatus:I

    const/4 v0, 0x6

    if-ne p0, v0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public isInstallingFinished()Z
    .locals 1

    .line 208
    iget p0, p0, Lcom/android/camera/meishecam/data/NvAsset;->downloadStatus:I

    const/4 v0, 0x4

    if-ne p0, v0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public isReserved()Z
    .locals 0

    .line 156
    iget-boolean p0, p0, Lcom/android/camera/meishecam/data/NvAsset;->isReserved:Z

    return p0
.end method

.method public isUsable()Z
    .locals 1

    .line 165
    iget-object v0, p0, Lcom/android/camera/meishecam/data/NvAsset;->localDirPath:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object p0, p0, Lcom/android/camera/meishecam/data/NvAsset;->bundledLocalDirPath:Ljava/lang/String;

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result p0

    if-nez p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p0, 0x1

    :goto_1
    return p0
.end method
