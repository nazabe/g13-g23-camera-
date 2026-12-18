.class public Lcom/android/camera/meishecam/data/AssetItem;
.super Ljava/lang/Object;
.source "AssetItem.java"


# static fields
.field public static final ASSET_BUILTIN:I = 0x3

.field public static final ASSET_LOCAL:I = 0x2

.field public static final ASSET_NONE:I = 0x1


# instance fields
.field private mAsset:Lcom/android/camera/meishecam/data/NvAsset;

.field private mAssetMode:I

.field private mFilterColor:Ljava/lang/String;

.field private mImageRes:I

.field private mPackageId:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 25
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getAsset()Lcom/android/camera/meishecam/data/NvAsset;
    .locals 0

    .line 44
    iget-object p0, p0, Lcom/android/camera/meishecam/data/AssetItem;->mAsset:Lcom/android/camera/meishecam/data/NvAsset;

    return-object p0
.end method

.method public getAssetMode()I
    .locals 0

    .line 36
    iget p0, p0, Lcom/android/camera/meishecam/data/AssetItem;->mAssetMode:I

    return p0
.end method

.method public getFilterColor()Ljava/lang/String;
    .locals 0

    .line 60
    iget-object p0, p0, Lcom/android/camera/meishecam/data/AssetItem;->mFilterColor:Ljava/lang/String;

    return-object p0
.end method

.method public getImageRes()I
    .locals 0

    .line 28
    iget p0, p0, Lcom/android/camera/meishecam/data/AssetItem;->mImageRes:I

    return p0
.end method

.method public getPackageId()Ljava/lang/String;
    .locals 0

    .line 51
    iget-object p0, p0, Lcom/android/camera/meishecam/data/AssetItem;->mPackageId:Ljava/lang/String;

    return-object p0
.end method

.method public setAsset(Lcom/android/camera/meishecam/data/NvAsset;)V
    .locals 0

    .line 48
    iput-object p1, p0, Lcom/android/camera/meishecam/data/AssetItem;->mAsset:Lcom/android/camera/meishecam/data/NvAsset;

    return-void
.end method

.method public setAssetMode(I)V
    .locals 0

    .line 40
    iput p1, p0, Lcom/android/camera/meishecam/data/AssetItem;->mAssetMode:I

    return-void
.end method

.method public setFilterColor(Ljava/lang/String;)V
    .locals 0

    .line 64
    iput-object p1, p0, Lcom/android/camera/meishecam/data/AssetItem;->mFilterColor:Ljava/lang/String;

    return-void
.end method

.method public setImageRes(I)V
    .locals 0

    .line 32
    iput p1, p0, Lcom/android/camera/meishecam/data/AssetItem;->mImageRes:I

    return-void
.end method

.method public setPackageId(Ljava/lang/String;)V
    .locals 0

    .line 55
    iput-object p1, p0, Lcom/android/camera/meishecam/data/AssetItem;->mPackageId:Ljava/lang/String;

    return-void
.end method
