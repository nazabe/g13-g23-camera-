.class public Lcom/android/camera/data/LocalDataList;
.super Ljava/lang/Object;
.source "LocalDataList.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/camera/data/LocalDataList$UriWrapper;
    }
.end annotation


# instance fields
.field private mList:Ljava/util/LinkedList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/LinkedList<",
            "Lcom/android/camera/data/LocalData;",
            ">;"
        }
    .end annotation
.end field

.field private mUriMap:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Landroid/net/Uri;",
            "Lcom/android/camera/data/LocalData;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 29
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 50
    new-instance v0, Ljava/util/LinkedList;

    invoke-direct {v0}, Ljava/util/LinkedList;-><init>()V

    iput-object v0, p0, Lcom/android/camera/data/LocalDataList;->mList:Ljava/util/LinkedList;

    .line 51
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/android/camera/data/LocalDataList;->mUriMap:Ljava/util/HashMap;

    return-void
.end method


# virtual methods
.method public add(ILcom/android/camera/data/LocalData;)V
    .locals 1

    .line 87
    iget-object v0, p0, Lcom/android/camera/data/LocalDataList;->mList:Ljava/util/LinkedList;

    invoke-virtual {v0, p1, p2}, Ljava/util/LinkedList;->add(ILjava/lang/Object;)V

    .line 88
    iget-object p0, p0, Lcom/android/camera/data/LocalDataList;->mUriMap:Ljava/util/HashMap;

    invoke-interface {p2}, Lcom/android/camera/ui/FilmStripView$ImageData;->getContentUri()Landroid/net/Uri;

    move-result-object p1

    invoke-virtual {p0, p1, p2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public add(Lcom/android/camera/data/LocalData;)V
    .locals 1

    .line 82
    iget-object v0, p0, Lcom/android/camera/data/LocalDataList;->mList:Ljava/util/LinkedList;

    invoke-virtual {v0, p1}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    .line 83
    iget-object p0, p0, Lcom/android/camera/data/LocalDataList;->mUriMap:Ljava/util/HashMap;

    invoke-interface {p1}, Lcom/android/camera/ui/FilmStripView$ImageData;->getContentUri()Landroid/net/Uri;

    move-result-object v0

    invoke-virtual {p0, v0, p1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public get(I)Lcom/android/camera/data/LocalData;
    .locals 1

    .line 54
    invoke-virtual {p0}, Lcom/android/camera/data/LocalDataList;->size()I

    move-result v0

    if-lt p1, v0, :cond_0

    if-lez v0, :cond_0

    .line 56
    iget-object p0, p0, Lcom/android/camera/data/LocalDataList;->mList:Ljava/util/LinkedList;

    add-int/lit8 v0, v0, -0x1

    invoke-virtual {p0, v0}, Ljava/util/LinkedList;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/camera/data/LocalData;

    return-object p0

    .line 58
    :cond_0
    iget-object p0, p0, Lcom/android/camera/data/LocalDataList;->mList:Ljava/util/LinkedList;

    invoke-virtual {p0, p1}, Ljava/util/LinkedList;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/camera/data/LocalData;

    return-object p0
.end method

.method public get(Landroid/net/Uri;)Lcom/android/camera/data/LocalData;
    .locals 0

    .line 69
    iget-object p0, p0, Lcom/android/camera/data/LocalDataList;->mUriMap:Ljava/util/HashMap;

    invoke-virtual {p0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/camera/data/LocalData;

    return-object p0
.end method

.method public indexOf(Landroid/net/Uri;)I
    .locals 1

    .line 105
    iget-object v0, p0, Lcom/android/camera/data/LocalDataList;->mUriMap:Ljava/util/HashMap;

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    const/4 p0, -0x1

    return p0

    .line 108
    :cond_0
    iget-object p0, p0, Lcom/android/camera/data/LocalDataList;->mList:Ljava/util/LinkedList;

    new-instance v0, Lcom/android/camera/data/LocalDataList$UriWrapper;

    invoke-direct {v0, p1}, Lcom/android/camera/data/LocalDataList$UriWrapper;-><init>(Landroid/net/Uri;)V

    invoke-virtual {p0, v0}, Ljava/util/LinkedList;->indexOf(Ljava/lang/Object;)I

    move-result p0

    return p0
.end method

.method public remove(I)Lcom/android/camera/data/LocalData;
    .locals 1

    .line 63
    iget-object v0, p0, Lcom/android/camera/data/LocalDataList;->mList:Ljava/util/LinkedList;

    invoke-virtual {v0, p1}, Ljava/util/LinkedList;->remove(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/android/camera/data/LocalData;

    .line 64
    iget-object p0, p0, Lcom/android/camera/data/LocalDataList;->mUriMap:Ljava/util/HashMap;

    invoke-virtual {p0, p1}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    return-object p1
.end method

.method public set(ILcom/android/camera/data/LocalData;)V
    .locals 1

    .line 74
    :try_start_0
    iget-object v0, p0, Lcom/android/camera/data/LocalDataList;->mList:Ljava/util/LinkedList;

    invoke-virtual {v0, p1, p2}, Ljava/util/LinkedList;->set(ILjava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 78
    :catch_0
    iget-object p0, p0, Lcom/android/camera/data/LocalDataList;->mUriMap:Ljava/util/HashMap;

    invoke-interface {p2}, Lcom/android/camera/ui/FilmStripView$ImageData;->getContentUri()Landroid/net/Uri;

    move-result-object p1

    invoke-virtual {p0, p1, p2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public size()I
    .locals 0

    .line 92
    iget-object p0, p0, Lcom/android/camera/data/LocalDataList;->mList:Ljava/util/LinkedList;

    invoke-virtual {p0}, Ljava/util/LinkedList;->size()I

    move-result p0

    return p0
.end method

.method public sort(Ljava/util/Comparator;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Comparator<",
            "Lcom/android/camera/data/LocalData;",
            ">;)V"
        }
    .end annotation

    .line 96
    iget-object p0, p0, Lcom/android/camera/data/LocalDataList;->mList:Ljava/util/LinkedList;

    invoke-static {p0, p1}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    return-void
.end method
