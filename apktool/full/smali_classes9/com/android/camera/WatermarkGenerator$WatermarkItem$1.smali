.class Lcom/android/camera/WatermarkGenerator$WatermarkItem$1;
.super Ljava/lang/Object;
.source "WatermarkGenerator.java"

# interfaces
.implements Landroid/os/Parcelable$Creator;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/camera/WatermarkGenerator$WatermarkItem;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Landroid/os/Parcelable$Creator<",
        "Lcom/android/camera/WatermarkGenerator$WatermarkItem;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 723
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public createFromParcel(Landroid/os/Parcel;)Lcom/android/camera/WatermarkGenerator$WatermarkItem;
    .locals 0

    .line 726
    new-instance p0, Lcom/android/camera/WatermarkGenerator$WatermarkItem;

    invoke-direct {p0, p1}, Lcom/android/camera/WatermarkGenerator$WatermarkItem;-><init>(Landroid/os/Parcel;)V

    return-object p0
.end method

.method public bridge synthetic createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;
    .locals 0

    .line 723
    invoke-virtual {p0, p1}, Lcom/android/camera/WatermarkGenerator$WatermarkItem$1;->createFromParcel(Landroid/os/Parcel;)Lcom/android/camera/WatermarkGenerator$WatermarkItem;

    move-result-object p0

    return-object p0
.end method

.method public newArray(I)[Lcom/android/camera/WatermarkGenerator$WatermarkItem;
    .locals 0

    .line 731
    new-array p0, p1, [Lcom/android/camera/WatermarkGenerator$WatermarkItem;

    return-object p0
.end method

.method public bridge synthetic newArray(I)[Ljava/lang/Object;
    .locals 0

    .line 723
    invoke-virtual {p0, p1}, Lcom/android/camera/WatermarkGenerator$WatermarkItem$1;->newArray(I)[Lcom/android/camera/WatermarkGenerator$WatermarkItem;

    move-result-object p0

    return-object p0
.end method
