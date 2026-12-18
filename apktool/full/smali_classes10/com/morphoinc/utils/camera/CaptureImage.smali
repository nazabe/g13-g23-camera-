.class public Lcom/morphoinc/utils/camera/CaptureImage;
.super Ljava/lang/Object;
.source "CaptureImage.java"


# instance fields
.field private _image:Landroid/media/Image;

.field private mCaptureTimeStamp:J

.field private mDoMatchingTimestamp:Z

.field private mExposureTime:J

.field private final mHeight:I

.field private final mImageTimeStamp:J

.field private mIsoSpeed:I

.field private mLensApertureSize:Ljava/lang/Float;

.field private mLensFocusDistance:Ljava/lang/Float;

.field private mRaw:[B

.field private mRollingShutterSkew:J

.field private final mWidth:I


# virtual methods
.method getHeight()I
    .locals 0

    .line 137
    iget p0, p0, Lcom/morphoinc/utils/camera/CaptureImage;->mHeight:I

    return p0
.end method

.method getWidth()I
    .locals 0

    .line 133
    iget p0, p0, Lcom/morphoinc/utils/camera/CaptureImage;->mWidth:I

    return p0
.end method

.method protected image()Landroid/media/Image;
    .locals 0

    .line 59
    iget-object p0, p0, Lcom/morphoinc/utils/camera/CaptureImage;->_image:Landroid/media/Image;

    return-object p0
.end method

.method public raw()[B
    .locals 0

    .line 63
    iget-object p0, p0, Lcom/morphoinc/utils/camera/CaptureImage;->mRaw:[B

    return-object p0
.end method

.method public toString()Ljava/lang/String;
    .locals 3

    .line 146
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "CaptureImage{mCaptureTimeStamp="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcom/morphoinc/utils/camera/CaptureImage;->mCaptureTimeStamp:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ", mIsoSpeed="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/morphoinc/utils/camera/CaptureImage;->mIsoSpeed:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", mExposureTime="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcom/morphoinc/utils/camera/CaptureImage;->mExposureTime:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ", mRollingShutterSkew="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcom/morphoinc/utils/camera/CaptureImage;->mRollingShutterSkew:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ", mLensApertureSize="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/morphoinc/utils/camera/CaptureImage;->mLensApertureSize:Ljava/lang/Float;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", mLensFocusDistance="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/morphoinc/utils/camera/CaptureImage;->mLensFocusDistance:Ljava/lang/Float;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", mImageTimeStamp="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcom/morphoinc/utils/camera/CaptureImage;->mImageTimeStamp:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ", mWidth="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/morphoinc/utils/camera/CaptureImage;->mWidth:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", mHeight="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/morphoinc/utils/camera/CaptureImage;->mHeight:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", mDoMatchingTimestamp="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean p0, p0, Lcom/morphoinc/utils/camera/CaptureImage;->mDoMatchingTimestamp:Z

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const/16 p0, 0x7d

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
