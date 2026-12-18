.class public Lcom/android/camera/data/FixedLastDataAdapter;
.super Lcom/android/camera/data/AbstractLocalDataAdapterWrapper;
.source "FixedLastDataAdapter.java"


# instance fields
.field private mLastData:Lcom/android/camera/data/LocalData;

.field private mListener:Lcom/android/camera/ui/FilmStripView$DataAdapter$Listener;


# direct methods
.method public constructor <init>(Lcom/android/camera/data/LocalDataAdapter;Lcom/android/camera/data/LocalData;)V
    .locals 0

    .line 45
    invoke-direct {p0, p1}, Lcom/android/camera/data/AbstractLocalDataAdapterWrapper;-><init>(Lcom/android/camera/data/LocalDataAdapter;)V

    if-eqz p2, :cond_0

    .line 49
    iput-object p2, p0, Lcom/android/camera/data/FixedLastDataAdapter;->mLastData:Lcom/android/camera/data/LocalData;

    return-void

    .line 47
    :cond_0
    new-instance p0, Ljava/lang/AssertionError;

    const-string p1, "data is null"

    invoke-direct {p0, p1}, Ljava/lang/AssertionError;-><init>(Ljava/lang/Object;)V

    throw p0
.end method


# virtual methods
.method public canSwipeInFullScreen(I)Z
    .locals 1

    .line 139
    iget-object v0, p0, Lcom/android/camera/data/AbstractLocalDataAdapterWrapper;->mAdapter:Lcom/android/camera/data/LocalDataAdapter;

    invoke-interface {v0}, Lcom/android/camera/ui/FilmStripView$DataAdapter;->getTotalNumber()I

    move-result v0

    if-ge p1, v0, :cond_0

    .line 142
    iget-object p0, p0, Lcom/android/camera/data/AbstractLocalDataAdapterWrapper;->mAdapter:Lcom/android/camera/data/LocalDataAdapter;

    invoke-interface {p0, p1}, Lcom/android/camera/ui/FilmStripView$DataAdapter;->canSwipeInFullScreen(I)Z

    move-result p0

    return p0

    :cond_0
    if-ne p1, v0, :cond_1

    .line 144
    iget-object p0, p0, Lcom/android/camera/data/FixedLastDataAdapter;->mLastData:Lcom/android/camera/data/LocalData;

    invoke-interface {p0}, Lcom/android/camera/data/LocalData;->canSwipeInFullScreen()Z

    move-result p0

    return p0

    :cond_1
    const/4 p0, 0x0

    return p0
.end method

.method public findDataByContentUri(Landroid/net/Uri;)I
    .locals 0

    .line 79
    iget-object p0, p0, Lcom/android/camera/data/AbstractLocalDataAdapterWrapper;->mAdapter:Lcom/android/camera/data/LocalDataAdapter;

    invoke-interface {p0, p1}, Lcom/android/camera/data/LocalDataAdapter;->findDataByContentUri(Landroid/net/Uri;)I

    move-result p0

    return p0
.end method

.method public getImageData(I)Lcom/android/camera/ui/FilmStripView$ImageData;
    .locals 1

    .line 127
    iget-object v0, p0, Lcom/android/camera/data/AbstractLocalDataAdapterWrapper;->mAdapter:Lcom/android/camera/data/LocalDataAdapter;

    invoke-interface {v0}, Lcom/android/camera/ui/FilmStripView$DataAdapter;->getTotalNumber()I

    move-result v0

    if-ge p1, v0, :cond_0

    .line 130
    iget-object p0, p0, Lcom/android/camera/data/AbstractLocalDataAdapterWrapper;->mAdapter:Lcom/android/camera/data/LocalDataAdapter;

    invoke-interface {p0, p1}, Lcom/android/camera/ui/FilmStripView$DataAdapter;->getImageData(I)Lcom/android/camera/ui/FilmStripView$ImageData;

    move-result-object p0

    return-object p0

    :cond_0
    if-ne p1, v0, :cond_1

    .line 132
    iget-object p0, p0, Lcom/android/camera/data/FixedLastDataAdapter;->mLastData:Lcom/android/camera/data/LocalData;

    return-object p0

    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method public getLocalData(I)Lcom/android/camera/data/LocalData;
    .locals 1

    .line 60
    iget-object v0, p0, Lcom/android/camera/data/AbstractLocalDataAdapterWrapper;->mAdapter:Lcom/android/camera/data/LocalDataAdapter;

    invoke-interface {v0}, Lcom/android/camera/ui/FilmStripView$DataAdapter;->getTotalNumber()I

    move-result v0

    if-ge p1, v0, :cond_0

    .line 63
    iget-object p0, p0, Lcom/android/camera/data/AbstractLocalDataAdapterWrapper;->mAdapter:Lcom/android/camera/data/LocalDataAdapter;

    invoke-interface {p0, p1}, Lcom/android/camera/data/LocalDataAdapter;->getLocalData(I)Lcom/android/camera/data/LocalData;

    move-result-object p0

    return-object p0

    :cond_0
    if-ne p1, v0, :cond_1

    .line 65
    iget-object p0, p0, Lcom/android/camera/data/FixedLastDataAdapter;->mLastData:Lcom/android/camera/data/LocalData;

    return-object p0

    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method public getTotalNumber()I
    .locals 0

    .line 108
    iget-object p0, p0, Lcom/android/camera/data/AbstractLocalDataAdapterWrapper;->mAdapter:Lcom/android/camera/data/LocalDataAdapter;

    invoke-interface {p0}, Lcom/android/camera/ui/FilmStripView$DataAdapter;->getTotalNumber()I

    move-result p0

    add-int/lit8 p0, p0, 0x1

    return p0
.end method

.method public getView(Landroid/app/Activity;I)Landroid/view/View;
    .locals 6

    .line 113
    iget-object v0, p0, Lcom/android/camera/data/AbstractLocalDataAdapterWrapper;->mAdapter:Lcom/android/camera/data/LocalDataAdapter;

    invoke-interface {v0}, Lcom/android/camera/ui/FilmStripView$DataAdapter;->getTotalNumber()I

    move-result v0

    if-ge p2, v0, :cond_0

    .line 116
    iget-object p0, p0, Lcom/android/camera/data/AbstractLocalDataAdapterWrapper;->mAdapter:Lcom/android/camera/data/LocalDataAdapter;

    invoke-interface {p0, p1, p2}, Lcom/android/camera/ui/FilmStripView$DataAdapter;->getView(Landroid/app/Activity;I)Landroid/view/View;

    move-result-object p0

    return-object p0

    :cond_0
    if-ne p2, v0, :cond_1

    .line 118
    iget-object v0, p0, Lcom/android/camera/data/FixedLastDataAdapter;->mLastData:Lcom/android/camera/data/LocalData;

    iget v2, p0, Lcom/android/camera/data/AbstractLocalDataAdapterWrapper;->mSuggestedWidth:I

    iget v3, p0, Lcom/android/camera/data/AbstractLocalDataAdapterWrapper;->mSuggestedHeight:I

    const/4 v4, 0x0

    const/4 v5, 0x0

    move-object v1, p1

    invoke-interface/range {v0 .. v5}, Lcom/android/camera/data/LocalData;->getView(Landroid/app/Activity;IILandroid/graphics/drawable/Drawable;Lcom/android/camera/data/LocalDataAdapter;)Landroid/view/View;

    move-result-object p0

    return-object p0

    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method public removeData(Landroid/content/Context;I)V
    .locals 1

    .line 73
    iget-object v0, p0, Lcom/android/camera/data/AbstractLocalDataAdapterWrapper;->mAdapter:Lcom/android/camera/data/LocalDataAdapter;

    invoke-interface {v0}, Lcom/android/camera/ui/FilmStripView$DataAdapter;->getTotalNumber()I

    move-result v0

    if-ge p2, v0, :cond_0

    .line 74
    iget-object p0, p0, Lcom/android/camera/data/AbstractLocalDataAdapterWrapper;->mAdapter:Lcom/android/camera/data/LocalDataAdapter;

    invoke-interface {p0, p1, p2}, Lcom/android/camera/data/LocalDataAdapter;->removeData(Landroid/content/Context;I)V

    :cond_0
    return-void
.end method

.method public setListener(Lcom/android/camera/ui/FilmStripView$DataAdapter$Listener;)V
    .locals 0

    .line 54
    invoke-super {p0, p1}, Lcom/android/camera/data/AbstractLocalDataAdapterWrapper;->setListener(Lcom/android/camera/ui/FilmStripView$DataAdapter$Listener;)V

    .line 55
    iput-object p1, p0, Lcom/android/camera/data/FixedLastDataAdapter;->mListener:Lcom/android/camera/ui/FilmStripView$DataAdapter$Listener;

    return-void
.end method

.method public updateData(ILcom/android/camera/data/LocalData;)V
    .locals 1

    .line 84
    iget-object v0, p0, Lcom/android/camera/data/AbstractLocalDataAdapterWrapper;->mAdapter:Lcom/android/camera/data/LocalDataAdapter;

    invoke-interface {v0}, Lcom/android/camera/ui/FilmStripView$DataAdapter;->getTotalNumber()I

    move-result v0

    if-ge p1, v0, :cond_0

    .line 87
    iget-object p0, p0, Lcom/android/camera/data/AbstractLocalDataAdapterWrapper;->mAdapter:Lcom/android/camera/data/LocalDataAdapter;

    invoke-interface {p0, p1, p2}, Lcom/android/camera/data/LocalDataAdapter;->updateData(ILcom/android/camera/data/LocalData;)V

    goto :goto_0

    :cond_0
    if-ne p1, v0, :cond_1

    .line 89
    iput-object p2, p0, Lcom/android/camera/data/FixedLastDataAdapter;->mLastData:Lcom/android/camera/data/LocalData;

    .line 90
    iget-object p2, p0, Lcom/android/camera/data/FixedLastDataAdapter;->mListener:Lcom/android/camera/ui/FilmStripView$DataAdapter$Listener;

    if-eqz p2, :cond_1

    .line 91
    new-instance v0, Lcom/android/camera/data/FixedLastDataAdapter$1;

    invoke-direct {v0, p0, p1}, Lcom/android/camera/data/FixedLastDataAdapter$1;-><init>(Lcom/android/camera/data/FixedLastDataAdapter;I)V

    invoke-interface {p2, v0}, Lcom/android/camera/ui/FilmStripView$DataAdapter$Listener;->onDataUpdated(Lcom/android/camera/ui/FilmStripView$DataAdapter$UpdateReporter;)V

    :cond_1
    :goto_0
    return-void
.end method
