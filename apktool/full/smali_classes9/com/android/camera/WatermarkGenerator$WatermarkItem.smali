.class public Lcom/android/camera/WatermarkGenerator$WatermarkItem;
.super Ljava/lang/Object;
.source "WatermarkGenerator.java"

# interfaces
.implements Landroid/os/Parcelable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/camera/WatermarkGenerator;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "WatermarkItem"
.end annotation


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Lcom/android/camera/WatermarkGenerator$WatermarkItem;",
            ">;"
        }
    .end annotation
.end field

.field private static final TAG:Ljava/lang/String;


# instance fields
.field public mFacing:Ljava/lang/String;

.field public mIsRtl:Z

.field public mLayoutDirection:Ljava/lang/String;

.field public mLineHeight:I

.field public mLineYStart:I

.field public mLogoHeight:I

.field public mLogoMargin:I

.field public mLogoWidth:I

.field public mPictureSize:Landroid/util/Size;

.field public mShotByBaseline:I

.field public mShotOnBaseline:I

.field public mShotOnSecondBaseline:I

.field public mTextSizeBy:I

.field public mTextSizeShotOn:I

.field public mWatermarkHeight:I

.field public mWatermarkWidth:I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 722
    const-class v0, Lcom/android/camera/WatermarkGenerator$WatermarkItem;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/android/camera/WatermarkGenerator$WatermarkItem;->TAG:Ljava/lang/String;

    .line 723
    new-instance v0, Lcom/android/camera/WatermarkGenerator$WatermarkItem$1;

    invoke-direct {v0}, Lcom/android/camera/WatermarkGenerator$WatermarkItem$1;-><init>()V

    sput-object v0, Lcom/android/camera/WatermarkGenerator$WatermarkItem;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 735
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method protected constructor <init>(Landroid/os/Parcel;)V
    .locals 2

    .line 738
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 739
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/android/camera/WatermarkGenerator$WatermarkItem;->mLayoutDirection:Ljava/lang/String;

    .line 740
    invoke-virtual {p1}, Landroid/os/Parcel;->readByte()B

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    iput-boolean v0, p0, Lcom/android/camera/WatermarkGenerator$WatermarkItem;->mIsRtl:Z

    .line 741
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lcom/android/camera/WatermarkGenerator$WatermarkItem;->mWatermarkWidth:I

    .line 742
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lcom/android/camera/WatermarkGenerator$WatermarkItem;->mWatermarkHeight:I

    .line 743
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lcom/android/camera/WatermarkGenerator$WatermarkItem;->mLogoWidth:I

    .line 744
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lcom/android/camera/WatermarkGenerator$WatermarkItem;->mLogoHeight:I

    .line 745
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lcom/android/camera/WatermarkGenerator$WatermarkItem;->mLineHeight:I

    .line 746
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lcom/android/camera/WatermarkGenerator$WatermarkItem;->mTextSizeShotOn:I

    .line 747
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lcom/android/camera/WatermarkGenerator$WatermarkItem;->mTextSizeBy:I

    .line 748
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lcom/android/camera/WatermarkGenerator$WatermarkItem;->mLogoMargin:I

    .line 749
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lcom/android/camera/WatermarkGenerator$WatermarkItem;->mLineYStart:I

    .line 750
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lcom/android/camera/WatermarkGenerator$WatermarkItem;->mShotOnBaseline:I

    .line 751
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lcom/android/camera/WatermarkGenerator$WatermarkItem;->mShotOnSecondBaseline:I

    .line 752
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lcom/android/camera/WatermarkGenerator$WatermarkItem;->mShotByBaseline:I

    .line 753
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/android/camera/WatermarkGenerator$WatermarkItem;->mFacing:Ljava/lang/String;

    .line 754
    new-instance v0, Landroid/util/Size;

    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v1

    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result p1

    invoke-direct {v0, v1, p1}, Landroid/util/Size;-><init>(II)V

    iput-object v0, p0, Lcom/android/camera/WatermarkGenerator$WatermarkItem;->mPictureSize:Landroid/util/Size;

    return-void
.end method


# virtual methods
.method public describeContents()I
    .locals 0

    .line 0
    const/4 p0, 0x0

    return p0
.end method

.method public populateData(Landroid/util/Size;Landroid/util/Size;Ljava/lang/String;)V
    .locals 1

    .line 763
    invoke-static {}, Lcom/android/camera/Util;->isRtlLayout()Z

    move-result v0

    .line 764
    iput-boolean v0, p0, Lcom/android/camera/WatermarkGenerator$WatermarkItem;->mIsRtl:Z

    .line 765
    invoke-static {v0}, Lcom/android/camera/WatermarkGenerator;->getLayoutDirection(Z)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/android/camera/WatermarkGenerator$WatermarkItem;->mLayoutDirection:Ljava/lang/String;

    .line 766
    iput-object p2, p0, Lcom/android/camera/WatermarkGenerator$WatermarkItem;->mPictureSize:Landroid/util/Size;

    .line 767
    iput-object p3, p0, Lcom/android/camera/WatermarkGenerator$WatermarkItem;->mFacing:Ljava/lang/String;

    .line 768
    invoke-virtual {p1}, Landroid/util/Size;->getHeight()I

    move-result p1

    int-to-float p1, p1

    const p3, 0x3e2aaaab

    mul-float/2addr p1, p3

    float-to-int p1, p1

    .line 769
    invoke-static {p1}, Lcom/android/camera/Util;->roundToFour(I)I

    move-result p3

    iput p3, p0, Lcom/android/camera/WatermarkGenerator$WatermarkItem;->mWatermarkHeight:I

    int-to-float p1, p1

    .line 770
    sget p3, Lcom/android/camera/WatermarkGenerator;->AREA_RATIO:F

    mul-float/2addr p3, p1

    float-to-int p3, p3

    iput p3, p0, Lcom/android/camera/WatermarkGenerator$WatermarkItem;->mWatermarkWidth:I

    .line 771
    sget p3, Lcom/android/camera/WatermarkGenerator;->SCALE_LOGO:F

    mul-float/2addr p3, p1

    float-to-int p3, p3

    .line 772
    invoke-static {p3}, Lcom/android/camera/Util;->roundToFour(I)I

    move-result v0

    iput v0, p0, Lcom/android/camera/WatermarkGenerator$WatermarkItem;->mLogoWidth:I

    .line 773
    invoke-static {p3}, Lcom/android/camera/Util;->roundToFour(I)I

    move-result p3

    iput p3, p0, Lcom/android/camera/WatermarkGenerator$WatermarkItem;->mLogoHeight:I

    .line 774
    sget p3, Lcom/android/camera/WatermarkGenerator;->SCALE_LINE:F

    mul-float/2addr p3, p1

    float-to-int p3, p3

    invoke-static {p3}, Lcom/android/camera/Util;->roundToFour(I)I

    move-result p3

    iput p3, p0, Lcom/android/camera/WatermarkGenerator$WatermarkItem;->mLineHeight:I

    .line 775
    sget v0, Lcom/android/camera/WatermarkGenerator;->SCALE_SHOT_ON:F

    mul-float/2addr v0, p1

    float-to-int v0, v0

    iput v0, p0, Lcom/android/camera/WatermarkGenerator$WatermarkItem;->mTextSizeShotOn:I

    .line 776
    sget v0, Lcom/android/camera/WatermarkGenerator;->SCALE_SHOT_BY:F

    mul-float/2addr v0, p1

    float-to-int v0, v0

    iput v0, p0, Lcom/android/camera/WatermarkGenerator$WatermarkItem;->mTextSizeBy:I

    .line 777
    sget v0, Lcom/android/camera/WatermarkGenerator;->SCALE_SHOT_ON_BASELINE:F

    mul-float/2addr v0, p1

    float-to-int v0, v0

    iput v0, p0, Lcom/android/camera/WatermarkGenerator$WatermarkItem;->mShotOnBaseline:I

    .line 778
    sget v0, Lcom/android/camera/WatermarkGenerator;->SCALE_SHOT_ON_SECOND_BASELINE:F

    mul-float/2addr v0, p1

    float-to-int v0, v0

    iput v0, p0, Lcom/android/camera/WatermarkGenerator$WatermarkItem;->mShotOnSecondBaseline:I

    .line 779
    sget v0, Lcom/android/camera/WatermarkGenerator;->SCALE_SHOT_BY_BASELINE:F

    mul-float/2addr p1, v0

    float-to-int p1, p1

    iput p1, p0, Lcom/android/camera/WatermarkGenerator$WatermarkItem;->mShotByBaseline:I

    .line 780
    iget p1, p0, Lcom/android/camera/WatermarkGenerator$WatermarkItem;->mWatermarkHeight:I

    .line 781
    iget v0, p0, Lcom/android/camera/WatermarkGenerator$WatermarkItem;->mLogoHeight:I

    sub-int v0, p1, v0

    div-int/lit8 v0, v0, 0x2

    iput v0, p0, Lcom/android/camera/WatermarkGenerator$WatermarkItem;->mLogoMargin:I

    sub-int/2addr p1, p3

    .line 782
    div-int/lit8 p1, p1, 0x2

    iput p1, p0, Lcom/android/camera/WatermarkGenerator$WatermarkItem;->mLineYStart:I

    .line 783
    iget p1, p0, Lcom/android/camera/WatermarkGenerator$WatermarkItem;->mWatermarkWidth:I

    invoke-virtual {p2}, Landroid/util/Size;->getWidth()I

    move-result p3

    add-int/lit8 p3, p3, -0x4

    if-le p1, p3, :cond_0

    .line 784
    invoke-virtual {p2}, Landroid/util/Size;->getWidth()I

    move-result p1

    add-int/lit8 p1, p1, -0x4

    iput p1, p0, Lcom/android/camera/WatermarkGenerator$WatermarkItem;->mWatermarkWidth:I

    .line 785
    sget-object p1, Lcom/android/camera/WatermarkGenerator$WatermarkItem;->TAG:Ljava/lang/String;

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "watermark warning: watermark size out of range"

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v0, p0, Lcom/android/camera/WatermarkGenerator$WatermarkItem;->mWatermarkWidth:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {p2}, Landroid/util/Size;->getWidth()I

    move-result p2

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    filled-new-array {v0, p2}, [Ljava/lang/Object;

    move-result-object p2

    const-string v0, " watermark_width=%d picture_width=%d"

    invoke-static {v0, p2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 787
    :cond_0
    iget p1, p0, Lcom/android/camera/WatermarkGenerator$WatermarkItem;->mWatermarkWidth:I

    invoke-static {p1}, Lcom/android/camera/Util;->roundToFour(I)I

    move-result p1

    iput p1, p0, Lcom/android/camera/WatermarkGenerator$WatermarkItem;->mWatermarkWidth:I

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 3

    .line 813
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "WatermarkItem{mFacing=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/camera/WatermarkGenerator$WatermarkItem;->mFacing:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v1, 0x27

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v2, ", mIsRtl="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v2, p0, Lcom/android/camera/WatermarkGenerator$WatermarkItem;->mIsRtl:Z

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v2, ", mLayoutDirection=\'"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/android/camera/WatermarkGenerator$WatermarkItem;->mLayoutDirection:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v1, ", mLineHeight="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/camera/WatermarkGenerator$WatermarkItem;->mLineHeight:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", mLineYStart="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/camera/WatermarkGenerator$WatermarkItem;->mLineYStart:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", mLogoHeight="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/camera/WatermarkGenerator$WatermarkItem;->mLogoHeight:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", mLogoMargin="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/camera/WatermarkGenerator$WatermarkItem;->mLogoMargin:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", mLogoWidth="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/camera/WatermarkGenerator$WatermarkItem;->mLogoWidth:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", mPictureSize="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/camera/WatermarkGenerator$WatermarkItem;->mPictureSize:Landroid/util/Size;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", mShotByBaseline="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/camera/WatermarkGenerator$WatermarkItem;->mShotByBaseline:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", mShotOnBaseline="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/camera/WatermarkGenerator$WatermarkItem;->mShotOnBaseline:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", mShotOnSecondBaseline="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/camera/WatermarkGenerator$WatermarkItem;->mShotOnSecondBaseline:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", mTextSizeBy="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/camera/WatermarkGenerator$WatermarkItem;->mTextSizeBy:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", mTextSizeShotOn="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/camera/WatermarkGenerator$WatermarkItem;->mTextSizeShotOn:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", mWatermarkHeight="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/camera/WatermarkGenerator$WatermarkItem;->mWatermarkHeight:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", mWatermarkWidth="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p0, p0, Lcom/android/camera/WatermarkGenerator$WatermarkItem;->mWatermarkWidth:I

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const/16 p0, 0x7d

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public writeToParcel(Landroid/os/Parcel;I)V
    .locals 0

    .line 792
    iget-object p2, p0, Lcom/android/camera/WatermarkGenerator$WatermarkItem;->mLayoutDirection:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 793
    iget-boolean p2, p0, Lcom/android/camera/WatermarkGenerator$WatermarkItem;->mIsRtl:Z

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeByte(B)V

    .line 794
    iget p2, p0, Lcom/android/camera/WatermarkGenerator$WatermarkItem;->mWatermarkWidth:I

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 795
    iget p2, p0, Lcom/android/camera/WatermarkGenerator$WatermarkItem;->mWatermarkHeight:I

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 796
    iget p2, p0, Lcom/android/camera/WatermarkGenerator$WatermarkItem;->mLogoWidth:I

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 797
    iget p2, p0, Lcom/android/camera/WatermarkGenerator$WatermarkItem;->mLogoHeight:I

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 798
    iget p2, p0, Lcom/android/camera/WatermarkGenerator$WatermarkItem;->mLineHeight:I

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 799
    iget p2, p0, Lcom/android/camera/WatermarkGenerator$WatermarkItem;->mTextSizeShotOn:I

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 800
    iget p2, p0, Lcom/android/camera/WatermarkGenerator$WatermarkItem;->mTextSizeBy:I

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 801
    iget p2, p0, Lcom/android/camera/WatermarkGenerator$WatermarkItem;->mLogoMargin:I

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 802
    iget p2, p0, Lcom/android/camera/WatermarkGenerator$WatermarkItem;->mLineYStart:I

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 803
    iget p2, p0, Lcom/android/camera/WatermarkGenerator$WatermarkItem;->mShotOnBaseline:I

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 804
    iget p2, p0, Lcom/android/camera/WatermarkGenerator$WatermarkItem;->mShotOnSecondBaseline:I

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 805
    iget p2, p0, Lcom/android/camera/WatermarkGenerator$WatermarkItem;->mShotByBaseline:I

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 806
    iget-object p2, p0, Lcom/android/camera/WatermarkGenerator$WatermarkItem;->mFacing:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 807
    iget-object p2, p0, Lcom/android/camera/WatermarkGenerator$WatermarkItem;->mPictureSize:Landroid/util/Size;

    invoke-virtual {p2}, Landroid/util/Size;->getWidth()I

    move-result p2

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 808
    iget-object p0, p0, Lcom/android/camera/WatermarkGenerator$WatermarkItem;->mPictureSize:Landroid/util/Size;

    invoke-virtual {p0}, Landroid/util/Size;->getHeight()I

    move-result p0

    invoke-virtual {p1, p0}, Landroid/os/Parcel;->writeInt(I)V

    return-void
.end method
