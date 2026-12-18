.class public Lcom/android/camera/ExtendedFace;
.super Ljava/lang/Object;
.source "ExtendedFace.java"


# instance fields
.field private mBlinkDetected:I

.field private mGazeAngle:I

.field private mGazeDirection:I

.field private mId:I

.field private mLeftrightGaze:I

.field private mLeyeBlink:I

.field private mReyeBlink:I

.field private mRollDirection:I

.field private mSmileConfidence:I

.field private mSmileDegree:I

.field private mTopbottomGaze:I


# direct methods
.method public constructor <init>(I)V
    .locals 1

    .line 47
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 35
    iput v0, p0, Lcom/android/camera/ExtendedFace;->mSmileDegree:I

    .line 36
    iput v0, p0, Lcom/android/camera/ExtendedFace;->mSmileConfidence:I

    .line 37
    iput v0, p0, Lcom/android/camera/ExtendedFace;->mBlinkDetected:I

    .line 38
    iput v0, p0, Lcom/android/camera/ExtendedFace;->mLeyeBlink:I

    .line 39
    iput v0, p0, Lcom/android/camera/ExtendedFace;->mReyeBlink:I

    .line 40
    iput v0, p0, Lcom/android/camera/ExtendedFace;->mGazeAngle:I

    .line 41
    iput v0, p0, Lcom/android/camera/ExtendedFace;->mLeftrightGaze:I

    .line 42
    iput v0, p0, Lcom/android/camera/ExtendedFace;->mTopbottomGaze:I

    .line 43
    iput v0, p0, Lcom/android/camera/ExtendedFace;->mGazeDirection:I

    .line 44
    iput v0, p0, Lcom/android/camera/ExtendedFace;->mRollDirection:I

    .line 48
    iput p1, p0, Lcom/android/camera/ExtendedFace;->mId:I

    return-void
.end method


# virtual methods
.method public getBlinkDetected()I
    .locals 0

    .line 52
    iget p0, p0, Lcom/android/camera/ExtendedFace;->mBlinkDetected:I

    return p0
.end method

.method public getGazeDirection()I
    .locals 0

    .line 80
    iget p0, p0, Lcom/android/camera/ExtendedFace;->mGazeDirection:I

    return p0
.end method

.method public getLeftrightGaze()I
    .locals 0

    .line 72
    iget p0, p0, Lcom/android/camera/ExtendedFace;->mLeftrightGaze:I

    return p0
.end method

.method public getLeyeBlink()I
    .locals 0

    .line 56
    iget p0, p0, Lcom/android/camera/ExtendedFace;->mLeyeBlink:I

    return p0
.end method

.method public getReyeBlink()I
    .locals 0

    .line 60
    iget p0, p0, Lcom/android/camera/ExtendedFace;->mReyeBlink:I

    return p0
.end method

.method public getRollDirection()I
    .locals 0

    .line 84
    iget p0, p0, Lcom/android/camera/ExtendedFace;->mRollDirection:I

    return p0
.end method

.method public getSmileConfidence()I
    .locals 0

    .line 68
    iget p0, p0, Lcom/android/camera/ExtendedFace;->mSmileConfidence:I

    return p0
.end method

.method public getSmileDegree()I
    .locals 0

    .line 64
    iget p0, p0, Lcom/android/camera/ExtendedFace;->mSmileDegree:I

    return p0
.end method

.method public getTopbottomGaze()I
    .locals 0

    .line 76
    iget p0, p0, Lcom/android/camera/ExtendedFace;->mTopbottomGaze:I

    return p0
.end method

.method public setBlinkDegree(BB)V
    .locals 0

    .line 92
    iput p1, p0, Lcom/android/camera/ExtendedFace;->mLeyeBlink:I

    .line 93
    iput p2, p0, Lcom/android/camera/ExtendedFace;->mReyeBlink:I

    return-void
.end method

.method public setBlinkDetected(I)V
    .locals 0

    .line 88
    iput p1, p0, Lcom/android/camera/ExtendedFace;->mBlinkDetected:I

    return-void
.end method

.method public setGazeAngle(B)V
    .locals 0

    .line 107
    iput p1, p0, Lcom/android/camera/ExtendedFace;->mGazeAngle:I

    return-void
.end method

.method public setGazeDirection(III)V
    .locals 0

    .line 101
    iput p1, p0, Lcom/android/camera/ExtendedFace;->mTopbottomGaze:I

    .line 102
    iput p2, p0, Lcom/android/camera/ExtendedFace;->mLeftrightGaze:I

    .line 103
    iput p3, p0, Lcom/android/camera/ExtendedFace;->mRollDirection:I

    return-void
.end method

.method public setSmileConfidence(I)V
    .locals 0

    .line 111
    iput p1, p0, Lcom/android/camera/ExtendedFace;->mSmileConfidence:I

    return-void
.end method

.method public setSmileDegree(B)V
    .locals 0

    .line 97
    iput p1, p0, Lcom/android/camera/ExtendedFace;->mSmileDegree:I

    return-void
.end method
