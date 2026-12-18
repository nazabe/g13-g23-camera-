.class public abstract Lcom/android/camera/data/AbstractLocalDataAdapterWrapper;
.super Ljava/lang/Object;
.source "AbstractLocalDataAdapterWrapper.java"

# interfaces
.implements Lcom/android/camera/data/LocalDataAdapter;


# instance fields
.field protected final mAdapter:Lcom/android/camera/data/LocalDataAdapter;

.field protected mSuggestedHeight:I

.field protected mSuggestedWidth:I


# direct methods
.method constructor <init>(Lcom/android/camera/data/LocalDataAdapter;)V
    .locals 0

    .line 43
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    if-eqz p1, :cond_0

    .line 47
    iput-object p1, p0, Lcom/android/camera/data/AbstractLocalDataAdapterWrapper;->mAdapter:Lcom/android/camera/data/LocalDataAdapter;

    return-void

    .line 45
    :cond_0
    new-instance p0, Ljava/lang/AssertionError;

    const-string p1, "data adapter is null"

    invoke-direct {p0, p1}, Ljava/lang/AssertionError;-><init>(Ljava/lang/Object;)V

    throw p0
.end method


# virtual methods
.method public addNewPhoto(Landroid/content/ContentResolver;Landroid/net/Uri;)V
    .locals 0

    .line 78
    iget-object p0, p0, Lcom/android/camera/data/AbstractLocalDataAdapterWrapper;->mAdapter:Lcom/android/camera/data/LocalDataAdapter;

    invoke-interface {p0, p1, p2}, Lcom/android/camera/data/LocalDataAdapter;->addNewPhoto(Landroid/content/ContentResolver;Landroid/net/Uri;)V

    return-void
.end method

.method public addNewVideo(Landroid/content/ContentResolver;Landroid/net/Uri;)V
    .locals 0

    .line 73
    iget-object p0, p0, Lcom/android/camera/data/AbstractLocalDataAdapterWrapper;->mAdapter:Lcom/android/camera/data/LocalDataAdapter;

    invoke-interface {p0, p1, p2}, Lcom/android/camera/data/LocalDataAdapter;->addNewVideo(Landroid/content/ContentResolver;Landroid/net/Uri;)V

    return-void
.end method

.method public executeDeletion(Landroid/content/Context;)Z
    .locals 0

    .line 93
    iget-object p0, p0, Lcom/android/camera/data/AbstractLocalDataAdapterWrapper;->mAdapter:Lcom/android/camera/data/LocalDataAdapter;

    invoke-interface {p0, p1}, Lcom/android/camera/data/LocalDataAdapter;->executeDeletion(Landroid/content/Context;)Z

    move-result p0

    return p0
.end method

.method public flush()V
    .locals 0

    .line 88
    iget-object p0, p0, Lcom/android/camera/data/AbstractLocalDataAdapterWrapper;->mAdapter:Lcom/android/camera/data/LocalDataAdapter;

    invoke-interface {p0}, Lcom/android/camera/data/LocalDataAdapter;->flush()V

    return-void
.end method

.method public insertData(Lcom/android/camera/data/LocalData;)V
    .locals 0

    .line 83
    iget-object p0, p0, Lcom/android/camera/data/AbstractLocalDataAdapterWrapper;->mAdapter:Lcom/android/camera/data/LocalDataAdapter;

    invoke-interface {p0, p1}, Lcom/android/camera/data/LocalDataAdapter;->insertData(Lcom/android/camera/data/LocalData;)V

    return-void
.end method

.method public refresh(Landroid/content/ContentResolver;Landroid/net/Uri;)V
    .locals 0

    .line 103
    iget-object p0, p0, Lcom/android/camera/data/AbstractLocalDataAdapterWrapper;->mAdapter:Lcom/android/camera/data/LocalDataAdapter;

    invoke-interface {p0, p1, p2}, Lcom/android/camera/data/LocalDataAdapter;->refresh(Landroid/content/ContentResolver;Landroid/net/Uri;)V

    return-void
.end method

.method public requestLoad(Landroid/content/ContentResolver;)V
    .locals 0

    .line 63
    iget-object p0, p0, Lcom/android/camera/data/AbstractLocalDataAdapterWrapper;->mAdapter:Lcom/android/camera/data/LocalDataAdapter;

    invoke-interface {p0, p1}, Lcom/android/camera/data/LocalDataAdapter;->requestLoad(Landroid/content/ContentResolver;)V

    return-void
.end method

.method public requestLoad(Landroid/content/ContentResolver;Landroid/content/Context;)V
    .locals 0

    .line 68
    iget-object p0, p0, Lcom/android/camera/data/AbstractLocalDataAdapterWrapper;->mAdapter:Lcom/android/camera/data/LocalDataAdapter;

    invoke-interface {p0, p1, p2}, Lcom/android/camera/data/LocalDataAdapter;->requestLoad(Landroid/content/ContentResolver;Landroid/content/Context;)V

    return-void
.end method

.method public setListener(Lcom/android/camera/ui/FilmStripView$DataAdapter$Listener;)V
    .locals 0

    .line 58
    iget-object p0, p0, Lcom/android/camera/data/AbstractLocalDataAdapterWrapper;->mAdapter:Lcom/android/camera/data/LocalDataAdapter;

    invoke-interface {p0, p1}, Lcom/android/camera/ui/FilmStripView$DataAdapter;->setListener(Lcom/android/camera/ui/FilmStripView$DataAdapter$Listener;)V

    return-void
.end method

.method public suggestViewSizeBound(II)V
    .locals 0

    .line 51
    iput p1, p0, Lcom/android/camera/data/AbstractLocalDataAdapterWrapper;->mSuggestedWidth:I

    .line 52
    iput p2, p0, Lcom/android/camera/data/AbstractLocalDataAdapterWrapper;->mSuggestedHeight:I

    .line 53
    iget-object p0, p0, Lcom/android/camera/data/AbstractLocalDataAdapterWrapper;->mAdapter:Lcom/android/camera/data/LocalDataAdapter;

    invoke-interface {p0, p1, p2}, Lcom/android/camera/ui/FilmStripView$DataAdapter;->suggestViewSizeBound(II)V

    return-void
.end method

.method public undoDataRemoval()Z
    .locals 0

    .line 98
    iget-object p0, p0, Lcom/android/camera/data/AbstractLocalDataAdapterWrapper;->mAdapter:Lcom/android/camera/data/LocalDataAdapter;

    invoke-interface {p0}, Lcom/android/camera/data/LocalDataAdapter;->undoDataRemoval()Z

    move-result p0

    return p0
.end method
