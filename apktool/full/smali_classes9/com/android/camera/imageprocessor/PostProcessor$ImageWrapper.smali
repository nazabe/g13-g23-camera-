.class Lcom/android/camera/imageprocessor/PostProcessor$ImageWrapper;
.super Ljava/lang/Object;
.source "PostProcessor.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/camera/imageprocessor/PostProcessor;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "ImageWrapper"
.end annotation


# instance fields
.field mImage:Landroid/media/Image;

.field mIsTaken:Z

.field mRawImage:Landroid/media/Image;

.field final synthetic this$0:Lcom/android/camera/imageprocessor/PostProcessor;


# direct methods
.method public constructor <init>(Lcom/android/camera/imageprocessor/PostProcessor;Landroid/media/Image;)V
    .locals 0

    .line 177
    iput-object p1, p0, Lcom/android/camera/imageprocessor/PostProcessor$ImageWrapper;->this$0:Lcom/android/camera/imageprocessor/PostProcessor;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 178
    iput-object p2, p0, Lcom/android/camera/imageprocessor/PostProcessor$ImageWrapper;->mImage:Landroid/media/Image;

    const/4 p1, 0x0

    .line 179
    iput-object p1, p0, Lcom/android/camera/imageprocessor/PostProcessor$ImageWrapper;->mRawImage:Landroid/media/Image;

    const/4 p1, 0x0

    .line 180
    iput-boolean p1, p0, Lcom/android/camera/imageprocessor/PostProcessor$ImageWrapper;->mIsTaken:Z

    return-void
.end method

.method public constructor <init>(Lcom/android/camera/imageprocessor/PostProcessor;Landroid/media/Image;Landroid/media/Image;)V
    .locals 0

    .line 183
    iput-object p1, p0, Lcom/android/camera/imageprocessor/PostProcessor$ImageWrapper;->this$0:Lcom/android/camera/imageprocessor/PostProcessor;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 184
    iput-object p2, p0, Lcom/android/camera/imageprocessor/PostProcessor$ImageWrapper;->mImage:Landroid/media/Image;

    .line 185
    iput-object p3, p0, Lcom/android/camera/imageprocessor/PostProcessor$ImageWrapper;->mRawImage:Landroid/media/Image;

    const/4 p1, 0x0

    .line 186
    iput-boolean p1, p0, Lcom/android/camera/imageprocessor/PostProcessor$ImageWrapper;->mIsTaken:Z

    return-void
.end method


# virtual methods
.method public getImage()Landroid/media/Image;
    .locals 1

    const/4 v0, 0x1

    .line 194
    iput-boolean v0, p0, Lcom/android/camera/imageprocessor/PostProcessor$ImageWrapper;->mIsTaken:Z

    .line 195
    iget-object p0, p0, Lcom/android/camera/imageprocessor/PostProcessor$ImageWrapper;->mImage:Landroid/media/Image;

    return-object p0
.end method

.method public getRawImage()Landroid/media/Image;
    .locals 0

    .line 199
    iget-object p0, p0, Lcom/android/camera/imageprocessor/PostProcessor$ImageWrapper;->mRawImage:Landroid/media/Image;

    return-object p0
.end method

.method public isTaken()Z
    .locals 0

    .line 190
    iget-boolean p0, p0, Lcom/android/camera/imageprocessor/PostProcessor$ImageWrapper;->mIsTaken:Z

    return p0
.end method
