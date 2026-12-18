.class public Lcom/android/camera/imageprocessor/filter/ImageFilter$ResultImage;
.super Ljava/lang/Object;
.source "ImageFilter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/camera/imageprocessor/filter/ImageFilter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "ResultImage"
.end annotation


# instance fields
.field public height:I

.field public mData:[B

.field public outBuffer:Ljava/nio/ByteBuffer;

.field public outRoi:Landroid/graphics/Rect;

.field public stride:I

.field public width:I


# direct methods
.method public constructor <init>(Ljava/nio/ByteBuffer;[BLandroid/graphics/Rect;III)V
    .locals 0

    .line 76
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 77
    iput-object p1, p0, Lcom/android/camera/imageprocessor/filter/ImageFilter$ResultImage;->outBuffer:Ljava/nio/ByteBuffer;

    .line 78
    iput-object p2, p0, Lcom/android/camera/imageprocessor/filter/ImageFilter$ResultImage;->mData:[B

    .line 79
    iput-object p3, p0, Lcom/android/camera/imageprocessor/filter/ImageFilter$ResultImage;->outRoi:Landroid/graphics/Rect;

    .line 80
    iput p4, p0, Lcom/android/camera/imageprocessor/filter/ImageFilter$ResultImage;->width:I

    .line 81
    iput p5, p0, Lcom/android/camera/imageprocessor/filter/ImageFilter$ResultImage;->height:I

    .line 82
    iput p6, p0, Lcom/android/camera/imageprocessor/filter/ImageFilter$ResultImage;->stride:I

    return-void
.end method
