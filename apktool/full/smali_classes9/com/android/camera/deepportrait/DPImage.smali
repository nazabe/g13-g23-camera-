.class public Lcom/android/camera/deepportrait/DPImage;
.super Ljava/lang/Object;
.source "DPImage.java"


# instance fields
.field public mImage:Landroid/media/Image;

.field public mMask:Ljava/nio/ByteBuffer;

.field public mMaskHeight:I

.field public mMaskWidth:I

.field public mOrientation:I

.field public mSeqNumber:I


# direct methods
.method public constructor <init>(Landroid/media/Image;I)V
    .locals 1

    .line 52
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 40
    iput v0, p0, Lcom/android/camera/deepportrait/DPImage;->mMaskWidth:I

    .line 41
    iput v0, p0, Lcom/android/camera/deepportrait/DPImage;->mMaskHeight:I

    .line 42
    iput v0, p0, Lcom/android/camera/deepportrait/DPImage;->mSeqNumber:I

    .line 53
    iput-object p1, p0, Lcom/android/camera/deepportrait/DPImage;->mImage:Landroid/media/Image;

    const/4 p1, 0x0

    .line 54
    iput-object p1, p0, Lcom/android/camera/deepportrait/DPImage;->mMask:Ljava/nio/ByteBuffer;

    .line 55
    iput p2, p0, Lcom/android/camera/deepportrait/DPImage;->mOrientation:I

    return-void
.end method

.method public constructor <init>(Landroid/media/Image;Ljava/nio/ByteBuffer;I)V
    .locals 1

    .line 45
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 40
    iput v0, p0, Lcom/android/camera/deepportrait/DPImage;->mMaskWidth:I

    .line 41
    iput v0, p0, Lcom/android/camera/deepportrait/DPImage;->mMaskHeight:I

    .line 42
    iput v0, p0, Lcom/android/camera/deepportrait/DPImage;->mSeqNumber:I

    .line 46
    iput-object p1, p0, Lcom/android/camera/deepportrait/DPImage;->mImage:Landroid/media/Image;

    .line 47
    iput-object p2, p0, Lcom/android/camera/deepportrait/DPImage;->mMask:Ljava/nio/ByteBuffer;

    .line 48
    iput p3, p0, Lcom/android/camera/deepportrait/DPImage;->mOrientation:I

    return-void
.end method
