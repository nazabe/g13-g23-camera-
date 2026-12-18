.class public Lcom/morphoinc/utils/camera/CaptureInfo;
.super Ljava/lang/Object;
.source "CaptureInfo.java"


# instance fields
.field private mCaptureTimeStamp:J

.field private mExposureTime:J

.field private mImageTimeStamp:J

.field private mIsoSpeed:I

.field private mLensFocusDistance:F

.field private mRollingShutterSkew:J


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 7
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getCaptureTimeStamp()J
    .locals 2

    .line 63
    iget-wide v0, p0, Lcom/morphoinc/utils/camera/CaptureInfo;->mCaptureTimeStamp:J

    return-wide v0
.end method

.method public getExposureTime()J
    .locals 2

    .line 71
    iget-wide v0, p0, Lcom/morphoinc/utils/camera/CaptureInfo;->mExposureTime:J

    return-wide v0
.end method

.method public getImageTimeStamp()J
    .locals 2

    .line 59
    iget-wide v0, p0, Lcom/morphoinc/utils/camera/CaptureInfo;->mImageTimeStamp:J

    return-wide v0
.end method

.method public getIsoSpeed()I
    .locals 0

    .line 67
    iget p0, p0, Lcom/morphoinc/utils/camera/CaptureInfo;->mIsoSpeed:I

    return p0
.end method

.method public getLensFocusDistance()F
    .locals 0

    .line 79
    iget p0, p0, Lcom/morphoinc/utils/camera/CaptureInfo;->mLensFocusDistance:F

    return p0
.end method

.method public getRollingShutterSkew()J
    .locals 2

    .line 75
    iget-wide v0, p0, Lcom/morphoinc/utils/camera/CaptureInfo;->mRollingShutterSkew:J

    return-wide v0
.end method

.method public setCaptureTimeStamp(J)Lcom/morphoinc/utils/camera/CaptureInfo;
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "captureTimeStamp"
        }
    .end annotation

    .line 34
    iput-wide p1, p0, Lcom/morphoinc/utils/camera/CaptureInfo;->mCaptureTimeStamp:J

    return-object p0
.end method

.method public setExposureTime(J)Lcom/morphoinc/utils/camera/CaptureInfo;
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "exposureTime"
        }
    .end annotation

    .line 44
    iput-wide p1, p0, Lcom/morphoinc/utils/camera/CaptureInfo;->mExposureTime:J

    return-object p0
.end method

.method public setImageTimeStamp(J)Lcom/morphoinc/utils/camera/CaptureInfo;
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "imageTimeStamp"
        }
    .end annotation

    .line 29
    iput-wide p1, p0, Lcom/morphoinc/utils/camera/CaptureInfo;->mImageTimeStamp:J

    return-object p0
.end method

.method public setIsoSpeed(I)Lcom/morphoinc/utils/camera/CaptureInfo;
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "isoSpeed"
        }
    .end annotation

    .line 39
    iput p1, p0, Lcom/morphoinc/utils/camera/CaptureInfo;->mIsoSpeed:I

    return-object p0
.end method

.method public setLensFocusDistance(F)Lcom/morphoinc/utils/camera/CaptureInfo;
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "lensFocusDistance"
        }
    .end annotation

    .line 54
    iput p1, p0, Lcom/morphoinc/utils/camera/CaptureInfo;->mLensFocusDistance:F

    return-object p0
.end method

.method public setRollingShutterSkew(J)Lcom/morphoinc/utils/camera/CaptureInfo;
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "rollingShutterSkew"
        }
    .end annotation

    .line 49
    iput-wide p1, p0, Lcom/morphoinc/utils/camera/CaptureInfo;->mRollingShutterSkew:J

    return-object p0
.end method

.method public toString()Ljava/lang/String;
    .locals 5

    .line 17
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "CaptureInfo{mImageTimeStamp="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcom/morphoinc/utils/camera/CaptureInfo;->mImageTimeStamp:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ", mCaptureTimeStamp="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcom/morphoinc/utils/camera/CaptureInfo;->mCaptureTimeStamp:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ", TimeStamp is "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 20
    iget-wide v1, p0, Lcom/morphoinc/utils/camera/CaptureInfo;->mImageTimeStamp:J

    iget-wide v3, p0, Lcom/morphoinc/utils/camera/CaptureInfo;->mCaptureTimeStamp:J

    cmp-long v1, v1, v3

    if-nez v1, :cond_0

    const-string v1, "match"

    goto :goto_0

    :cond_0
    const-string v1, "mismatch"

    :goto_0
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", mIsoSpeed="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/morphoinc/utils/camera/CaptureInfo;->mIsoSpeed:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", mExposureTime="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcom/morphoinc/utils/camera/CaptureInfo;->mExposureTime:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ", mRollingShutterSkew="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcom/morphoinc/utils/camera/CaptureInfo;->mRollingShutterSkew:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ", mLensFocusDistance="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p0, p0, Lcom/morphoinc/utils/camera/CaptureInfo;->mLensFocusDistance:F

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const/16 p0, 0x7d

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
