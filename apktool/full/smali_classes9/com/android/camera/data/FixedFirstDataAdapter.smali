.class public Lcom/android/camera/data/FixedFirstDataAdapter;
.super Lcom/android/camera/data/AbstractLocalDataAdapterWrapper;
.source "FixedFirstDataAdapter.java"

# interfaces
.implements Lcom/android/camera/ui/FilmStripView$DataAdapter$Listener;


# static fields
.field private static final TAG:Ljava/lang/String; = "CAM_FixedFirstDataAdapter"


# instance fields
.field private mFirstData:Lcom/android/camera/data/LocalData;

.field private mListener:Lcom/android/camera/ui/FilmStripView$DataAdapter$Listener;


# direct methods
.method public constructor <init>(Lcom/android/camera/data/LocalDataAdapter;Lcom/android/camera/data/LocalData;)V
    .locals 0

    .line 51
    invoke-direct {p0, p1}, Lcom/android/camera/data/AbstractLocalDataAdapterWrapper;-><init>(Lcom/android/camera/data/LocalDataAdapter;)V

    if-eqz p2, :cond_0

    .line 55
    iput-object p2, p0, Lcom/android/camera/data/FixedFirstDataAdapter;->mFirstData:Lcom/android/camera/data/LocalData;

    return-void

    .line 53
    :cond_0
    new-instance p0, Ljava/lang/AssertionError;

    const-string p1, "data is null"

    invoke-direct {p0, p1}, Ljava/lang/AssertionError;-><init>(Ljava/lang/Object;)V

    throw p0
.end method


# virtual methods
.method public canSwipeInFullScreen(I)Z
    .locals 0

    if-nez p1, :cond_0

    .line 139
    iget-object p0, p0, Lcom/android/camera/data/FixedFirstDataAdapter;->mFirstData:Lcom/android/camera/data/LocalData;

    invoke-interface {p0}, Lcom/android/camera/data/LocalData;->canSwipeInFullScreen()Z

    move-result p0

    return p0

    .line 141
    :cond_0
    iget-object p0, p0, Lcom/android/camera/data/AbstractLocalDataAdapterWrapper;->mAdapter:Lcom/android/camera/data/LocalDataAdapter;

    add-int/lit8 p1, p1, -0x1

    invoke-interface {p0, p1}, Lcom/android/camera/ui/FilmStripView$DataAdapter;->canSwipeInFullScreen(I)Z

    move-result p0

    return p0
.end method

.method public findDataByContentUri(Landroid/net/Uri;)I
    .locals 0

    .line 74
    iget-object p0, p0, Lcom/android/camera/data/AbstractLocalDataAdapterWrapper;->mAdapter:Lcom/android/camera/data/LocalDataAdapter;

    invoke-interface {p0, p1}, Lcom/android/camera/data/LocalDataAdapter;->findDataByContentUri(Landroid/net/Uri;)I

    move-result p0

    const/4 p1, -0x1

    if-eq p0, p1, :cond_0

    add-int/lit8 p0, p0, 0x1

    return p0

    :cond_0
    return p1
.end method

.method public getImageData(I)Lcom/android/camera/ui/FilmStripView$ImageData;
    .locals 0

    if-nez p1, :cond_0

    .line 120
    iget-object p0, p0, Lcom/android/camera/data/FixedFirstDataAdapter;->mFirstData:Lcom/android/camera/data/LocalData;

    return-object p0

    .line 122
    :cond_0
    iget-object p0, p0, Lcom/android/camera/data/AbstractLocalDataAdapterWrapper;->mAdapter:Lcom/android/camera/data/LocalDataAdapter;

    add-int/lit8 p1, p1, -0x1

    invoke-interface {p0, p1}, Lcom/android/camera/ui/FilmStripView$DataAdapter;->getImageData(I)Lcom/android/camera/ui/FilmStripView$ImageData;

    move-result-object p0

    return-object p0
.end method

.method public getLocalData(I)Lcom/android/camera/data/LocalData;
    .locals 0

    if-nez p1, :cond_0

    .line 61
    iget-object p0, p0, Lcom/android/camera/data/FixedFirstDataAdapter;->mFirstData:Lcom/android/camera/data/LocalData;

    return-object p0

    .line 63
    :cond_0
    iget-object p0, p0, Lcom/android/camera/data/AbstractLocalDataAdapterWrapper;->mAdapter:Lcom/android/camera/data/LocalDataAdapter;

    add-int/lit8 p1, p1, -0x1

    invoke-interface {p0, p1}, Lcom/android/camera/data/LocalDataAdapter;->getLocalData(I)Lcom/android/camera/data/LocalData;

    move-result-object p0

    return-object p0
.end method

.method public getTotalNumber()I
    .locals 0

    .line 105
    iget-object p0, p0, Lcom/android/camera/data/AbstractLocalDataAdapterWrapper;->mAdapter:Lcom/android/camera/data/LocalDataAdapter;

    invoke-interface {p0}, Lcom/android/camera/ui/FilmStripView$DataAdapter;->getTotalNumber()I

    move-result p0

    add-int/lit8 p0, p0, 0x1

    return p0
.end method

.method public getView(Landroid/app/Activity;I)Landroid/view/View;
    .locals 6

    if-nez p2, :cond_0

    .line 111
    iget-object v0, p0, Lcom/android/camera/data/FixedFirstDataAdapter;->mFirstData:Lcom/android/camera/data/LocalData;

    iget v2, p0, Lcom/android/camera/data/AbstractLocalDataAdapterWrapper;->mSuggestedWidth:I

    iget v3, p0, Lcom/android/camera/data/AbstractLocalDataAdapterWrapper;->mSuggestedHeight:I

    const/4 v4, 0x0

    const/4 v5, 0x0

    move-object v1, p1

    invoke-interface/range {v0 .. v5}, Lcom/android/camera/data/LocalData;->getView(Landroid/app/Activity;IILandroid/graphics/drawable/Drawable;Lcom/android/camera/data/LocalDataAdapter;)Landroid/view/View;

    move-result-object p0

    return-object p0

    .line 114
    :cond_0
    iget-object p0, p0, Lcom/android/camera/data/AbstractLocalDataAdapterWrapper;->mAdapter:Lcom/android/camera/data/LocalDataAdapter;

    add-int/lit8 p2, p2, -0x1

    invoke-interface {p0, p1, p2}, Lcom/android/camera/ui/FilmStripView$DataAdapter;->getView(Landroid/app/Activity;I)Landroid/view/View;

    move-result-object p0

    return-object p0
.end method

.method public onDataInserted(ILcom/android/camera/ui/FilmStripView$ImageData;)V
    .locals 0

    .line 169
    iget-object p0, p0, Lcom/android/camera/data/FixedFirstDataAdapter;->mListener:Lcom/android/camera/ui/FilmStripView$DataAdapter$Listener;

    add-int/lit8 p1, p1, 0x1

    invoke-interface {p0, p1, p2}, Lcom/android/camera/ui/FilmStripView$DataAdapter$Listener;->onDataInserted(ILcom/android/camera/ui/FilmStripView$ImageData;)V

    return-void
.end method

.method public onDataLoaded()V
    .locals 0

    .line 146
    iget-object p0, p0, Lcom/android/camera/data/FixedFirstDataAdapter;->mListener:Lcom/android/camera/ui/FilmStripView$DataAdapter$Listener;

    if-nez p0, :cond_0

    return-void

    .line 149
    :cond_0
    invoke-interface {p0}, Lcom/android/camera/ui/FilmStripView$DataAdapter$Listener;->onDataLoaded()V

    return-void
.end method

.method public onDataRemoved(ILcom/android/camera/ui/FilmStripView$ImageData;)V
    .locals 0

    .line 174
    iget-object p0, p0, Lcom/android/camera/data/FixedFirstDataAdapter;->mListener:Lcom/android/camera/ui/FilmStripView$DataAdapter$Listener;

    add-int/lit8 p1, p1, 0x1

    invoke-interface {p0, p1, p2}, Lcom/android/camera/ui/FilmStripView$DataAdapter$Listener;->onDataRemoved(ILcom/android/camera/ui/FilmStripView$ImageData;)V

    return-void
.end method

.method public onDataUpdated(Lcom/android/camera/ui/FilmStripView$DataAdapter$UpdateReporter;)V
    .locals 2

    .line 154
    iget-object v0, p0, Lcom/android/camera/data/FixedFirstDataAdapter;->mListener:Lcom/android/camera/ui/FilmStripView$DataAdapter$Listener;

    new-instance v1, Lcom/android/camera/data/FixedFirstDataAdapter$2;

    invoke-direct {v1, p0, p1}, Lcom/android/camera/data/FixedFirstDataAdapter$2;-><init>(Lcom/android/camera/data/FixedFirstDataAdapter;Lcom/android/camera/ui/FilmStripView$DataAdapter$UpdateReporter;)V

    invoke-interface {v0, v1}, Lcom/android/camera/ui/FilmStripView$DataAdapter$Listener;->onDataUpdated(Lcom/android/camera/ui/FilmStripView$DataAdapter$UpdateReporter;)V

    return-void
.end method

.method public removeData(Landroid/content/Context;I)V
    .locals 0

    if-lez p2, :cond_0

    .line 69
    iget-object p0, p0, Lcom/android/camera/data/AbstractLocalDataAdapterWrapper;->mAdapter:Lcom/android/camera/data/LocalDataAdapter;

    add-int/lit8 p2, p2, -0x1

    invoke-interface {p0, p1, p2}, Lcom/android/camera/data/LocalDataAdapter;->removeData(Landroid/content/Context;I)V

    :cond_0
    return-void
.end method

.method public setListener(Lcom/android/camera/ui/FilmStripView$DataAdapter$Listener;)V
    .locals 1

    .line 127
    iput-object p1, p0, Lcom/android/camera/data/FixedFirstDataAdapter;->mListener:Lcom/android/camera/ui/FilmStripView$DataAdapter$Listener;

    .line 128
    iget-object v0, p0, Lcom/android/camera/data/AbstractLocalDataAdapterWrapper;->mAdapter:Lcom/android/camera/data/LocalDataAdapter;

    if-nez p1, :cond_0

    const/4 p0, 0x0

    :cond_0
    invoke-interface {v0, p0}, Lcom/android/camera/ui/FilmStripView$DataAdapter;->setListener(Lcom/android/camera/ui/FilmStripView$DataAdapter$Listener;)V

    return-void
.end method

.method public updateData(ILcom/android/camera/data/LocalData;)V
    .locals 0

    if-nez p1, :cond_0

    .line 84
    iput-object p2, p0, Lcom/android/camera/data/FixedFirstDataAdapter;->mFirstData:Lcom/android/camera/data/LocalData;

    .line 85
    iget-object p1, p0, Lcom/android/camera/data/FixedFirstDataAdapter;->mListener:Lcom/android/camera/ui/FilmStripView$DataAdapter$Listener;

    if-eqz p1, :cond_1

    .line 86
    new-instance p2, Lcom/android/camera/data/FixedFirstDataAdapter$1;

    invoke-direct {p2, p0}, Lcom/android/camera/data/FixedFirstDataAdapter$1;-><init>(Lcom/android/camera/data/FixedFirstDataAdapter;)V

    invoke-interface {p1, p2}, Lcom/android/camera/ui/FilmStripView$DataAdapter$Listener;->onDataUpdated(Lcom/android/camera/ui/FilmStripView$DataAdapter$UpdateReporter;)V

    goto :goto_0

    .line 99
    :cond_0
    iget-object p0, p0, Lcom/android/camera/data/AbstractLocalDataAdapterWrapper;->mAdapter:Lcom/android/camera/data/LocalDataAdapter;

    add-int/lit8 p1, p1, -0x1

    invoke-interface {p0, p1, p2}, Lcom/android/camera/data/LocalDataAdapter;->updateData(ILcom/android/camera/data/LocalData;)V

    :cond_1
    :goto_0
    return-void
.end method
