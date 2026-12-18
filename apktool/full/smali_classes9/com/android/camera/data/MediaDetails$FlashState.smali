.class public Lcom/android/camera/data/MediaDetails$FlashState;
.super Ljava/lang/Object;
.source "MediaDetails.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/camera/data/MediaDetails;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "FlashState"
.end annotation


# static fields
.field private static FLASH_FIRED_MASK:I = 0x1

.field private static FLASH_FUNCTION_MASK:I = 0x20

.field private static FLASH_MODE_MASK:I = 0x18

.field private static FLASH_RED_EYE_MASK:I = 0x40

.field private static FLASH_RETURN_MASK:I = 0x6


# instance fields
.field private mState:I


# direct methods
.method static constructor <clinit>()V
    .locals 0

    .line 0
    return-void
.end method

.method public constructor <init>(I)V
    .locals 0

    .line 73
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 74
    iput p1, p0, Lcom/android/camera/data/MediaDetails$FlashState;->mState:I

    return-void
.end method


# virtual methods
.method public isFlashFired()Z
    .locals 1

    .line 78
    iget p0, p0, Lcom/android/camera/data/MediaDetails$FlashState;->mState:I

    sget v0, Lcom/android/camera/data/MediaDetails$FlashState;->FLASH_FIRED_MASK:I

    and-int/2addr p0, v0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method
