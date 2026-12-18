.class public Lcom/android/camera/IconListPreference;
.super Lcom/android/camera/ListPreference;
.source "IconListPreference.java"


# instance fields
.field private mIconIds:[I

.field private mImageIds:[I

.field private mLargeIconIds:[I

.field private mSingleIconId:I

.field private mThumbnailIds:[I

.field private mUseSingleIcon:Z


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 2

    .line 38
    invoke-direct {p0, p1, p2}, Lcom/android/camera/ListPreference;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 39
    sget-object v0, Lcom/motorola/odm/camera3/R$styleable;->IconListPreference:[I

    const/4 v1, 0x0

    invoke-virtual {p1, p2, v0, v1, v1}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[III)Landroid/content/res/TypedArray;

    move-result-object p2

    .line 41
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const/4 v0, 0x3

    .line 42
    invoke-virtual {p2, v0, v1}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result v0

    iput v0, p0, Lcom/android/camera/IconListPreference;->mSingleIconId:I

    .line 44
    invoke-virtual {p2, v1, v1}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result v0

    invoke-direct {p0, p1, v0}, Lcom/android/camera/IconListPreference;->getIds(Landroid/content/res/Resources;I)[I

    move-result-object v0

    iput-object v0, p0, Lcom/android/camera/IconListPreference;->mIconIds:[I

    const/4 v0, 0x2

    .line 46
    invoke-virtual {p2, v0, v1}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result v0

    invoke-direct {p0, p1, v0}, Lcom/android/camera/IconListPreference;->getIds(Landroid/content/res/Resources;I)[I

    move-result-object v0

    iput-object v0, p0, Lcom/android/camera/IconListPreference;->mLargeIconIds:[I

    const/4 v0, 0x1

    .line 48
    invoke-virtual {p2, v0, v1}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result v0

    invoke-direct {p0, p1, v0}, Lcom/android/camera/IconListPreference;->getIds(Landroid/content/res/Resources;I)[I

    move-result-object v0

    iput-object v0, p0, Lcom/android/camera/IconListPreference;->mImageIds:[I

    const/4 v0, 0x4

    .line 50
    invoke-virtual {p2, v0, v1}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result v0

    invoke-direct {p0, p1, v0}, Lcom/android/camera/IconListPreference;->getIds(Landroid/content/res/Resources;I)[I

    move-result-object p1

    iput-object p1, p0, Lcom/android/camera/IconListPreference;->mThumbnailIds:[I

    .line 52
    invoke-virtual {p2}, Landroid/content/res/TypedArray;->recycle()V

    return-void
.end method

.method private getIds(Landroid/content/res/Resources;I)[I
    .locals 3

    if-nez p2, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 97
    :cond_0
    invoke-virtual {p1, p2}, Landroid/content/res/Resources;->obtainTypedArray(I)Landroid/content/res/TypedArray;

    move-result-object p0

    .line 98
    invoke-virtual {p0}, Landroid/content/res/TypedArray;->length()I

    move-result p1

    .line 99
    new-array p2, p1, [I

    const/4 v0, 0x0

    move v1, v0

    :goto_0
    if-ge v1, p1, :cond_1

    .line 101
    invoke-virtual {p0, v1, v0}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result v2

    aput v2, p2, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 103
    :cond_1
    invoke-virtual {p0}, Landroid/content/res/TypedArray;->recycle()V

    return-object p2
.end method


# virtual methods
.method public filterUnsupported(Ljava/util/List;)V
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 109
    invoke-virtual {p0}, Lcom/android/camera/ListPreference;->getEntryValues()[Ljava/lang/CharSequence;

    move-result-object v0

    .line 110
    new-instance v1, Lcom/android/camera/IntArray;

    invoke-direct {v1}, Lcom/android/camera/IntArray;-><init>()V

    .line 111
    new-instance v2, Lcom/android/camera/IntArray;

    invoke-direct {v2}, Lcom/android/camera/IntArray;-><init>()V

    .line 112
    new-instance v3, Lcom/android/camera/IntArray;

    invoke-direct {v3}, Lcom/android/camera/IntArray;-><init>()V

    .line 113
    new-instance v4, Lcom/android/camera/IntArray;

    invoke-direct {v4}, Lcom/android/camera/IntArray;-><init>()V

    .line 115
    array-length v5, v0

    const/4 v6, 0x0

    :goto_0
    if-ge v6, v5, :cond_4

    .line 116
    aget-object v7, v0, v6

    invoke-interface {v7}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-interface {p1, v7}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result v7

    if-ltz v7, :cond_3

    .line 117
    iget-object v7, p0, Lcom/android/camera/IconListPreference;->mIconIds:[I

    if-eqz v7, :cond_0

    aget v7, v7, v6

    invoke-virtual {v1, v7}, Lcom/android/camera/IntArray;->add(I)V

    .line 118
    :cond_0
    iget-object v7, p0, Lcom/android/camera/IconListPreference;->mLargeIconIds:[I

    if-eqz v7, :cond_1

    aget v7, v7, v6

    invoke-virtual {v2, v7}, Lcom/android/camera/IntArray;->add(I)V

    .line 119
    :cond_1
    iget-object v7, p0, Lcom/android/camera/IconListPreference;->mImageIds:[I

    if-eqz v7, :cond_2

    aget v7, v7, v6

    invoke-virtual {v3, v7}, Lcom/android/camera/IntArray;->add(I)V

    .line 120
    :cond_2
    iget-object v7, p0, Lcom/android/camera/IconListPreference;->mThumbnailIds:[I

    if-eqz v7, :cond_3

    aget v7, v7, v6

    invoke-virtual {v4, v7}, Lcom/android/camera/IntArray;->add(I)V

    :cond_3
    add-int/lit8 v6, v6, 0x1

    goto :goto_0

    .line 123
    :cond_4
    iget-object v0, p0, Lcom/android/camera/IconListPreference;->mIconIds:[I

    if-eqz v0, :cond_5

    invoke-virtual {v1}, Lcom/android/camera/IntArray;->size()I

    move-result v0

    new-array v0, v0, [I

    invoke-virtual {v1, v0}, Lcom/android/camera/IntArray;->toArray([I)[I

    move-result-object v0

    iput-object v0, p0, Lcom/android/camera/IconListPreference;->mIconIds:[I

    .line 124
    :cond_5
    iget-object v0, p0, Lcom/android/camera/IconListPreference;->mLargeIconIds:[I

    if-eqz v0, :cond_6

    .line 125
    invoke-virtual {v2}, Lcom/android/camera/IntArray;->size()I

    move-result v0

    new-array v0, v0, [I

    invoke-virtual {v2, v0}, Lcom/android/camera/IntArray;->toArray([I)[I

    move-result-object v0

    iput-object v0, p0, Lcom/android/camera/IconListPreference;->mLargeIconIds:[I

    .line 127
    :cond_6
    iget-object v0, p0, Lcom/android/camera/IconListPreference;->mImageIds:[I

    if-eqz v0, :cond_7

    invoke-virtual {v3}, Lcom/android/camera/IntArray;->size()I

    move-result v0

    new-array v0, v0, [I

    invoke-virtual {v3, v0}, Lcom/android/camera/IntArray;->toArray([I)[I

    move-result-object v0

    iput-object v0, p0, Lcom/android/camera/IconListPreference;->mImageIds:[I

    .line 128
    :cond_7
    iget-object v0, p0, Lcom/android/camera/IconListPreference;->mThumbnailIds:[I

    if-eqz v0, :cond_8

    invoke-virtual {v4}, Lcom/android/camera/IntArray;->size()I

    move-result v0

    new-array v0, v0, [I

    invoke-virtual {v4, v0}, Lcom/android/camera/IntArray;->toArray([I)[I

    move-result-object v0

    iput-object v0, p0, Lcom/android/camera/IconListPreference;->mThumbnailIds:[I

    .line 129
    :cond_8
    invoke-super {p0, p1}, Lcom/android/camera/ListPreference;->filterUnsupported(Ljava/util/List;)V

    return-void
.end method

.method public getIconIds()[I
    .locals 0

    .line 60
    iget-object p0, p0, Lcom/android/camera/IconListPreference;->mIconIds:[I

    return-object p0
.end method

.method public getImageIds()[I
    .locals 0

    .line 72
    iget-object p0, p0, Lcom/android/camera/IconListPreference;->mImageIds:[I

    return-object p0
.end method

.method public getLargeIconIds()[I
    .locals 0

    .line 64
    iget-object p0, p0, Lcom/android/camera/IconListPreference;->mLargeIconIds:[I

    return-object p0
.end method

.method public getSingleIcon()I
    .locals 0

    .line 56
    iget p0, p0, Lcom/android/camera/IconListPreference;->mSingleIconId:I

    return p0
.end method

.method public getThumbnailIds()[I
    .locals 0

    .line 68
    iget-object p0, p0, Lcom/android/camera/IconListPreference;->mThumbnailIds:[I

    return-object p0
.end method

.method public getUseSingleIcon()Z
    .locals 0

    .line 76
    iget-boolean p0, p0, Lcom/android/camera/IconListPreference;->mUseSingleIcon:Z

    return p0
.end method

.method public setIconIds([I)V
    .locals 0

    .line 80
    iput-object p1, p0, Lcom/android/camera/IconListPreference;->mIconIds:[I

    return-void
.end method

.method public setLargeIconIds([I)V
    .locals 0

    .line 84
    iput-object p1, p0, Lcom/android/camera/IconListPreference;->mLargeIconIds:[I

    return-void
.end method

.method public setThumbnailIds([I)V
    .locals 0

    .line 88
    iput-object p1, p0, Lcom/android/camera/IconListPreference;->mThumbnailIds:[I

    return-void
.end method

.method public setUseSingleIcon(Z)V
    .locals 0

    .line 92
    iput-boolean p1, p0, Lcom/android/camera/IconListPreference;->mUseSingleIcon:Z

    return-void
.end method
