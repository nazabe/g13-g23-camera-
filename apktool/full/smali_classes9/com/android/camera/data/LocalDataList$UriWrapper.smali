.class Lcom/android/camera/data/LocalDataList$UriWrapper;
.super Ljava/lang/Object;
.source "LocalDataList.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/camera/data/LocalDataList;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "UriWrapper"
.end annotation


# instance fields
.field private final mUri:Landroid/net/Uri;


# direct methods
.method public constructor <init>(Landroid/net/Uri;)V
    .locals 0

    .line 37
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 38
    iput-object p1, p0, Lcom/android/camera/data/LocalDataList$UriWrapper;->mUri:Landroid/net/Uri;

    return-void
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .locals 1

    .line 43
    instance-of v0, p1, Lcom/android/camera/data/LocalData;

    if-nez v0, :cond_0

    const/4 p0, 0x0

    return p0

    .line 46
    :cond_0
    iget-object p0, p0, Lcom/android/camera/data/LocalDataList$UriWrapper;->mUri:Landroid/net/Uri;

    check-cast p1, Lcom/android/camera/data/LocalData;

    invoke-interface {p1}, Lcom/android/camera/ui/FilmStripView$ImageData;->getContentUri()Landroid/net/Uri;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/net/Uri;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method
