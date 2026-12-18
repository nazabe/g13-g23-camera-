.class public Lcom/android/camera/ui/SlideBean;
.super Ljava/lang/Object;
.source "SlideBean.java"


# instance fields
.field key:Ljava/lang/String;

.field mCurrentIndex:I

.field mEnabled:Z

.field mEntries:[Ljava/lang/String;

.field mEntryValues:[Ljava/lang/String;

.field mHideIndex:I

.field mImageIcons:[I

.field mNeedCameraId:Z

.field name:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;[IILjava/lang/String;Z)V
    .locals 1

    .line 16
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, -0x1

    .line 13
    iput v0, p0, Lcom/android/camera/ui/SlideBean;->mHideIndex:I

    const/4 v0, 0x1

    .line 14
    iput-boolean v0, p0, Lcom/android/camera/ui/SlideBean;->mEnabled:Z

    .line 17
    iput-object p1, p0, Lcom/android/camera/ui/SlideBean;->name:Ljava/lang/String;

    .line 18
    iput-object p2, p0, Lcom/android/camera/ui/SlideBean;->mEntries:[Ljava/lang/String;

    .line 19
    iput-object p3, p0, Lcom/android/camera/ui/SlideBean;->mEntryValues:[Ljava/lang/String;

    .line 20
    iput-object p4, p0, Lcom/android/camera/ui/SlideBean;->mImageIcons:[I

    .line 21
    iput p5, p0, Lcom/android/camera/ui/SlideBean;->mCurrentIndex:I

    .line 22
    iput-object p6, p0, Lcom/android/camera/ui/SlideBean;->key:Ljava/lang/String;

    .line 23
    iput-boolean p7, p0, Lcom/android/camera/ui/SlideBean;->mNeedCameraId:Z

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;[IILjava/lang/String;ZZ)V
    .locals 1

    .line 26
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, -0x1

    .line 13
    iput v0, p0, Lcom/android/camera/ui/SlideBean;->mHideIndex:I

    .line 27
    iput-object p1, p0, Lcom/android/camera/ui/SlideBean;->name:Ljava/lang/String;

    .line 28
    iput-object p2, p0, Lcom/android/camera/ui/SlideBean;->mEntries:[Ljava/lang/String;

    .line 29
    iput-object p3, p0, Lcom/android/camera/ui/SlideBean;->mEntryValues:[Ljava/lang/String;

    .line 30
    iput-object p4, p0, Lcom/android/camera/ui/SlideBean;->mImageIcons:[I

    .line 31
    iput p5, p0, Lcom/android/camera/ui/SlideBean;->mCurrentIndex:I

    .line 32
    iput-object p6, p0, Lcom/android/camera/ui/SlideBean;->key:Ljava/lang/String;

    .line 33
    iput-boolean p7, p0, Lcom/android/camera/ui/SlideBean;->mNeedCameraId:Z

    .line 34
    iput-boolean p8, p0, Lcom/android/camera/ui/SlideBean;->mEnabled:Z

    return-void
.end method


# virtual methods
.method public getCurrentIndex()Ljava/lang/Integer;
    .locals 0

    .line 54
    iget p0, p0, Lcom/android/camera/ui/SlideBean;->mCurrentIndex:I

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0
.end method

.method public getEntries()[Ljava/lang/String;
    .locals 0

    .line 86
    iget-object p0, p0, Lcom/android/camera/ui/SlideBean;->mEntries:[Ljava/lang/String;

    return-object p0
.end method

.method public getEntry()Ljava/lang/String;
    .locals 1

    .line 82
    iget-object v0, p0, Lcom/android/camera/ui/SlideBean;->mEntries:[Ljava/lang/String;

    iget p0, p0, Lcom/android/camera/ui/SlideBean;->mCurrentIndex:I

    aget-object p0, v0, p0

    return-object p0
.end method

.method public getEntryValue()Ljava/lang/String;
    .locals 1

    .line 90
    iget-object v0, p0, Lcom/android/camera/ui/SlideBean;->mEntryValues:[Ljava/lang/String;

    iget p0, p0, Lcom/android/camera/ui/SlideBean;->mCurrentIndex:I

    aget-object p0, v0, p0

    return-object p0
.end method

.method public getEntryValues()[Ljava/lang/String;
    .locals 0

    .line 94
    iget-object p0, p0, Lcom/android/camera/ui/SlideBean;->mEntryValues:[Ljava/lang/String;

    return-object p0
.end method

.method public getHideIndex()I
    .locals 0

    .line 102
    iget p0, p0, Lcom/android/camera/ui/SlideBean;->mHideIndex:I

    return p0
.end method

.method public getImageId()Ljava/lang/Integer;
    .locals 1

    .line 62
    iget-object v0, p0, Lcom/android/camera/ui/SlideBean;->mImageIcons:[I

    iget p0, p0, Lcom/android/camera/ui/SlideBean;->mCurrentIndex:I

    aget p0, v0, p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0
.end method

.method public getImages()[I
    .locals 0

    .line 66
    iget-object p0, p0, Lcom/android/camera/ui/SlideBean;->mImageIcons:[I

    return-object p0
.end method

.method public getKey()Ljava/lang/String;
    .locals 0

    .line 38
    iget-object p0, p0, Lcom/android/camera/ui/SlideBean;->key:Ljava/lang/String;

    return-object p0
.end method

.method public getName()Ljava/lang/String;
    .locals 0

    .line 74
    iget-object p0, p0, Lcom/android/camera/ui/SlideBean;->name:Ljava/lang/String;

    return-object p0
.end method

.method public getNeedCameraId()Z
    .locals 0

    .line 46
    iget-boolean p0, p0, Lcom/android/camera/ui/SlideBean;->mNeedCameraId:Z

    return p0
.end method

.method public setCurrentIndex(I)V
    .locals 0

    .line 58
    iput p1, p0, Lcom/android/camera/ui/SlideBean;->mCurrentIndex:I

    return-void
.end method

.method public setHideIndex(I)V
    .locals 0

    .line 98
    iput p1, p0, Lcom/android/camera/ui/SlideBean;->mHideIndex:I

    return-void
.end method

.method public setImages([I)V
    .locals 0

    .line 70
    iput-object p1, p0, Lcom/android/camera/ui/SlideBean;->mImageIcons:[I

    return-void
.end method

.method public setKey(Ljava/lang/String;)V
    .locals 0

    .line 42
    iput-object p1, p0, Lcom/android/camera/ui/SlideBean;->key:Ljava/lang/String;

    return-void
.end method

.method public setName(Ljava/lang/String;)V
    .locals 0

    .line 78
    iput-object p1, p0, Lcom/android/camera/ui/SlideBean;->name:Ljava/lang/String;

    return-void
.end method

.method public setNeedCameraId(Z)V
    .locals 0

    .line 50
    iput-boolean p1, p0, Lcom/android/camera/ui/SlideBean;->mNeedCameraId:Z

    return-void
.end method
