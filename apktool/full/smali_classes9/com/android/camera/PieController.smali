.class public Lcom/android/camera/PieController;
.super Ljava/lang/Object;
.source "PieController.java"


# static fields
.field private static TAG:Ljava/lang/String; = "CAM_piecontrol"


# instance fields
.field protected mActivity:Landroid/app/Activity;

.field protected mListener:Lcom/android/camera/CameraPreference$OnPreferenceChangedListener;

.field private mOverrides:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Lcom/android/camera/IconListPreference;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field protected mPreferenceGroup:Lcom/android/camera/PreferenceGroup;

.field private mPreferenceMap:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Lcom/android/camera/IconListPreference;",
            "Lcom/android/camera/ui/PieItem;",
            ">;"
        }
    .end annotation
.end field

.field private mPreferences:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/android/camera/IconListPreference;",
            ">;"
        }
    .end annotation
.end field

.field protected mRenderer:Lcom/android/camera/ui/PieRenderer;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    .line 0
    return-void
.end method

.method public constructor <init>(Landroid/app/Activity;Lcom/android/camera/ui/PieRenderer;)V
    .locals 0

    .line 59
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 60
    iput-object p1, p0, Lcom/android/camera/PieController;->mActivity:Landroid/app/Activity;

    .line 61
    iput-object p2, p0, Lcom/android/camera/PieController;->mRenderer:Lcom/android/camera/ui/PieRenderer;

    .line 62
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lcom/android/camera/PieController;->mPreferences:Ljava/util/List;

    .line 63
    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    iput-object p1, p0, Lcom/android/camera/PieController;->mPreferenceMap:Ljava/util/Map;

    .line 64
    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    iput-object p1, p0, Lcom/android/camera/PieController;->mOverrides:Ljava/util/Map;

    return-void
.end method

.method static synthetic access$000(Lcom/android/camera/PieController;Lcom/android/camera/IconListPreference;)V
    .locals 0

    .line 37
    invoke-direct {p0, p1}, Lcom/android/camera/PieController;->reloadPreference(Lcom/android/camera/IconListPreference;)V

    return-void
.end method

.method private varargs override(Lcom/android/camera/IconListPreference;[Ljava/lang/String;)V
    .locals 5

    .line 258
    iget-object v0, p0, Lcom/android/camera/PieController;->mOverrides:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    const/4 v0, 0x0

    move v1, v0

    .line 259
    :goto_0
    array-length v2, p2

    if-ge v1, v2, :cond_2

    .line 260
    aget-object v2, p2, v1

    add-int/lit8 v3, v1, 0x1

    .line 261
    aget-object v3, p2, v3

    .line 262
    invoke-virtual {p1}, Lcom/android/camera/ListPreference;->getKey()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 263
    iget-object p2, p0, Lcom/android/camera/PieController;->mOverrides:Ljava/util/Map;

    invoke-interface {p2, p1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 264
    iget-object p2, p0, Lcom/android/camera/PieController;->mPreferenceMap:Ljava/util/Map;

    invoke-interface {p2, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/android/camera/ui/PieItem;

    if-nez v3, :cond_0

    const/4 v0, 0x1

    .line 265
    :cond_0
    invoke-virtual {p2, v0}, Lcom/android/camera/ui/PieItem;->setEnabled(Z)V

    goto :goto_1

    :cond_1
    add-int/lit8 v1, v1, 0x2

    goto :goto_0

    .line 269
    :cond_2
    :goto_1
    invoke-direct {p0, p1}, Lcom/android/camera/PieController;->reloadPreference(Lcom/android/camera/IconListPreference;)V

    return-void
.end method

.method private reloadPreference(Lcom/android/camera/IconListPreference;)V
    .locals 5

    .line 222
    invoke-virtual {p1}, Lcom/android/camera/IconListPreference;->getUseSingleIcon()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 223
    :cond_0
    iget-object v0, p0, Lcom/android/camera/PieController;->mPreferenceMap:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/camera/ui/PieItem;

    .line 224
    iget-object v1, p0, Lcom/android/camera/PieController;->mOverrides:Ljava/util/Map;

    invoke-interface {v1, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 225
    invoke-virtual {p1}, Lcom/android/camera/IconListPreference;->getLargeIconIds()[I

    move-result-object v2

    if-eqz v2, :cond_3

    if-nez v1, :cond_1

    .line 230
    invoke-virtual {p1}, Lcom/android/camera/ListPreference;->getValue()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Lcom/android/camera/ListPreference;->findIndexOfValue(Ljava/lang/String;)I

    move-result p1

    goto :goto_0

    .line 232
    :cond_1
    invoke-virtual {p1, v1}, Lcom/android/camera/ListPreference;->findIndexOfValue(Ljava/lang/String;)I

    move-result v3

    const/4 v4, -0x1

    if-ne v3, v4, :cond_2

    .line 235
    sget-object p0, Lcom/android/camera/PieController;->TAG:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Fail to find override value="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 236
    invoke-virtual {p1}, Lcom/android/camera/ListPreference;->print()V

    return-void

    :cond_2
    move p1, v3

    .line 240
    :goto_0
    iget-object p0, p0, Lcom/android/camera/PieController;->mActivity:Landroid/app/Activity;

    aget p1, v2, p1

    invoke-virtual {v0, p0, p1}, Lcom/android/camera/ui/PieItem;->setImageResource(Landroid/content/Context;I)V

    goto :goto_1

    .line 243
    :cond_3
    iget-object p0, p0, Lcom/android/camera/PieController;->mActivity:Landroid/app/Activity;

    invoke-virtual {p1}, Lcom/android/camera/IconListPreference;->getSingleIcon()I

    move-result p1

    invoke-virtual {v0, p0, p1}, Lcom/android/camera/ui/PieItem;->setImageResource(Landroid/content/Context;I)V

    :goto_1
    return-void
.end method


# virtual methods
.method public addItem(Ljava/lang/String;)V
    .locals 0

    .line 0
    return-void
.end method

.method public initialize(Lcom/android/camera/PreferenceGroup;)V
    .locals 1

    .line 68
    iget-object v0, p0, Lcom/android/camera/PieController;->mPreferenceMap:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 69
    invoke-virtual {p0, p1}, Lcom/android/camera/PieController;->setPreferenceGroup(Lcom/android/camera/PreferenceGroup;)V

    .line 70
    iget-object p1, p0, Lcom/android/camera/PieController;->mPreferences:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->clear()V

    .line 71
    iget-object p0, p0, Lcom/android/camera/PieController;->mOverrides:Ljava/util/Map;

    invoke-interface {p0}, Ljava/util/Map;->clear()V

    return-void
.end method

.method public makeDialItem(Lcom/android/camera/ListPreference;IFF)Lcom/android/camera/ui/PieItem;
    .locals 0

    .line 191
    invoke-virtual {p0, p2}, Lcom/android/camera/PieController;->makeItem(I)Lcom/android/camera/ui/PieItem;

    move-result-object p0

    return-object p0
.end method

.method protected makeItem(I)Lcom/android/camera/ui/PieItem;
    .locals 1

    .line 87
    iget-object p0, p0, Lcom/android/camera/PieController;->mActivity:Landroid/app/Activity;

    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0, p1}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object p0

    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->mutate()Landroid/graphics/drawable/Drawable;

    move-result-object p0

    .line 88
    new-instance p1, Lcom/android/camera/ui/PieItem;

    const/4 v0, 0x0

    invoke-direct {p1, p0, v0}, Lcom/android/camera/ui/PieItem;-><init>(Landroid/graphics/drawable/Drawable;I)V

    return-object p1
.end method

.method protected makeItem(Ljava/lang/CharSequence;)Lcom/android/camera/ui/PieItem;
    .locals 1

    .line 92
    new-instance v0, Lcom/android/camera/drawable/TextDrawable;

    iget-object p0, p0, Lcom/android/camera/PieController;->mActivity:Landroid/app/Activity;

    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-direct {v0, p0, p1}, Lcom/android/camera/drawable/TextDrawable;-><init>(Landroid/content/res/Resources;Ljava/lang/CharSequence;)V

    .line 93
    new-instance p0, Lcom/android/camera/ui/PieItem;

    const/4 p1, 0x0

    invoke-direct {p0, v0, p1}, Lcom/android/camera/ui/PieItem;-><init>(Landroid/graphics/drawable/Drawable;I)V

    return-object p0
.end method

.method public makeItem(Ljava/lang/String;)Lcom/android/camera/ui/PieItem;
    .locals 6

    .line 97
    iget-object v0, p0, Lcom/android/camera/PieController;->mPreferenceGroup:Lcom/android/camera/PreferenceGroup;

    .line 98
    invoke-virtual {v0, p1}, Lcom/android/camera/PreferenceGroup;->findPreference(Ljava/lang/String;)Lcom/android/camera/ListPreference;

    move-result-object p1

    check-cast p1, Lcom/android/camera/IconListPreference;

    if-nez p1, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 100
    :cond_0
    invoke-virtual {p1}, Lcom/android/camera/IconListPreference;->getLargeIconIds()[I

    move-result-object v0

    .line 102
    invoke-virtual {p1}, Lcom/android/camera/IconListPreference;->getUseSingleIcon()Z

    move-result v1

    if-nez v1, :cond_1

    if-eqz v0, :cond_1

    .line 104
    invoke-virtual {p1}, Lcom/android/camera/ListPreference;->getValue()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Lcom/android/camera/ListPreference;->findIndexOfValue(Ljava/lang/String;)I

    move-result v1

    .line 105
    aget v1, v0, v1

    goto :goto_0

    .line 108
    :cond_1
    invoke-virtual {p1}, Lcom/android/camera/IconListPreference;->getSingleIcon()I

    move-result v1

    .line 110
    :goto_0
    invoke-virtual {p0, v1}, Lcom/android/camera/PieController;->makeItem(I)Lcom/android/camera/ui/PieItem;

    move-result-object v1

    .line 111
    invoke-virtual {p1}, Lcom/android/camera/CameraPreference;->getTitle()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/android/camera/ui/PieItem;->setLabel(Ljava/lang/CharSequence;)V

    .line 112
    iget-object v2, p0, Lcom/android/camera/PieController;->mPreferences:Ljava/util/List;

    invoke-interface {v2, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 113
    iget-object v2, p0, Lcom/android/camera/PieController;->mPreferenceMap:Ljava/util/Map;

    invoke-interface {v2, p1, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 114
    invoke-virtual {p1}, Lcom/android/camera/ListPreference;->getEntries()[Ljava/lang/CharSequence;

    move-result-object v2

    array-length v2, v2

    const/4 v3, 0x1

    if-le v2, v3, :cond_3

    const/4 v3, 0x0

    :goto_1
    if-ge v3, v2, :cond_3

    if-eqz v0, :cond_2

    .line 119
    aget v4, v0, v3

    invoke-virtual {p0, v4}, Lcom/android/camera/PieController;->makeItem(I)Lcom/android/camera/ui/PieItem;

    move-result-object v4

    goto :goto_2

    .line 121
    :cond_2
    invoke-virtual {p1}, Lcom/android/camera/ListPreference;->getEntries()[Ljava/lang/CharSequence;

    move-result-object v4

    aget-object v4, v4, v3

    invoke-virtual {p0, v4}, Lcom/android/camera/PieController;->makeItem(Ljava/lang/CharSequence;)Lcom/android/camera/ui/PieItem;

    move-result-object v4

    .line 123
    :goto_2
    invoke-virtual {p1}, Lcom/android/camera/ListPreference;->getLabels()[Ljava/lang/CharSequence;

    move-result-object v5

    aget-object v5, v5, v3

    invoke-virtual {v4, v5}, Lcom/android/camera/ui/PieItem;->setLabel(Ljava/lang/CharSequence;)V

    .line 124
    invoke-virtual {v1, v4}, Lcom/android/camera/ui/PieItem;->addItem(Lcom/android/camera/ui/PieItem;)V

    .line 126
    new-instance v5, Lcom/android/camera/PieController$1;

    invoke-direct {v5, p0, p1, v3}, Lcom/android/camera/PieController$1;-><init>(Lcom/android/camera/PieController;Lcom/android/camera/IconListPreference;I)V

    invoke-virtual {v4, v5}, Lcom/android/camera/ui/PieItem;->setOnClickListener(Lcom/android/camera/ui/PieItem$OnClickListener;)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    :cond_3
    return-object v1
.end method

.method public makeSwitchItem(Ljava/lang/String;Z)Lcom/android/camera/ui/PieItem;
    .locals 5

    .line 140
    iget-object v0, p0, Lcom/android/camera/PieController;->mPreferenceGroup:Lcom/android/camera/PreferenceGroup;

    .line 141
    invoke-virtual {v0, p1}, Lcom/android/camera/PreferenceGroup;->findPreference(Ljava/lang/String;)Lcom/android/camera/ListPreference;

    move-result-object v0

    check-cast v0, Lcom/android/camera/IconListPreference;

    if-nez v0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 143
    :cond_0
    invoke-virtual {v0}, Lcom/android/camera/IconListPreference;->getLargeIconIds()[I

    move-result-object v1

    .line 145
    invoke-virtual {v0}, Lcom/android/camera/ListPreference;->getValue()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/android/camera/ListPreference;->findIndexOfValue(Ljava/lang/String;)I

    move-result v2

    .line 146
    invoke-virtual {v0}, Lcom/android/camera/IconListPreference;->getUseSingleIcon()Z

    move-result v3

    if-nez v3, :cond_1

    if-eqz v1, :cond_1

    .line 148
    aget v1, v1, v2

    goto :goto_0

    .line 151
    :cond_1
    invoke-virtual {v0}, Lcom/android/camera/IconListPreference;->getSingleIcon()I

    move-result v1

    .line 153
    :goto_0
    invoke-virtual {p0, v1}, Lcom/android/camera/PieController;->makeItem(I)Lcom/android/camera/ui/PieItem;

    move-result-object v3

    .line 154
    invoke-virtual {v0}, Lcom/android/camera/ListPreference;->getLabels()[Ljava/lang/CharSequence;

    move-result-object v4

    aget-object v2, v4, v2

    invoke-virtual {v3, v2}, Lcom/android/camera/ui/PieItem;->setLabel(Ljava/lang/CharSequence;)V

    .line 155
    iget-object v2, p0, Lcom/android/camera/PieController;->mActivity:Landroid/app/Activity;

    invoke-virtual {v3, v2, v1}, Lcom/android/camera/ui/PieItem;->setImageResource(Landroid/content/Context;I)V

    .line 156
    iget-object v1, p0, Lcom/android/camera/PieController;->mPreferences:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 157
    iget-object v1, p0, Lcom/android/camera/PieController;->mPreferenceMap:Ljava/util/Map;

    invoke-interface {v1, v0, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    if-eqz p2, :cond_2

    .line 160
    new-instance p2, Lcom/android/camera/PieController$2;

    invoke-direct {p2, p0, p1, v3}, Lcom/android/camera/PieController$2;-><init>(Lcom/android/camera/PieController;Ljava/lang/String;Lcom/android/camera/ui/PieItem;)V

    invoke-virtual {v3, p2}, Lcom/android/camera/ui/PieItem;->setOnClickListener(Lcom/android/camera/ui/PieItem$OnClickListener;)V

    :cond_2
    return-object v3
.end method

.method public onSettingChanged(Lcom/android/camera/ListPreference;)V
    .locals 0

    .line 75
    iget-object p0, p0, Lcom/android/camera/PieController;->mListener:Lcom/android/camera/CameraPreference$OnPreferenceChangedListener;

    if-eqz p0, :cond_0

    .line 76
    invoke-interface {p0, p1}, Lcom/android/camera/CameraPreference$OnPreferenceChangedListener;->onSharedPreferenceChanged(Lcom/android/camera/ListPreference;)V

    :cond_0
    return-void
.end method

.method public varargs overrideSettings([Ljava/lang/String;)V
    .locals 2

    .line 249
    array-length v0, p1

    rem-int/lit8 v0, v0, 0x2

    if-nez v0, :cond_1

    .line 252
    iget-object v0, p0, Lcom/android/camera/PieController;->mPreferenceMap:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/camera/IconListPreference;

    .line 253
    invoke-direct {p0, v1, p1}, Lcom/android/camera/PieController;->override(Lcom/android/camera/IconListPreference;[Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    return-void

    .line 250
    :cond_1
    new-instance p0, Ljava/lang/IllegalArgumentException;

    invoke-direct {p0}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw p0
.end method

.method public reloadPreferences()V
    .locals 2

    .line 215
    iget-object v0, p0, Lcom/android/camera/PieController;->mPreferenceGroup:Lcom/android/camera/PreferenceGroup;

    invoke-virtual {v0}, Lcom/android/camera/PreferenceGroup;->reloadValue()V

    .line 216
    iget-object v0, p0, Lcom/android/camera/PieController;->mPreferenceMap:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/camera/IconListPreference;

    .line 217
    invoke-direct {p0, v1}, Lcom/android/camera/PieController;->reloadPreference(Lcom/android/camera/IconListPreference;)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public setListener(Lcom/android/camera/CameraPreference$OnPreferenceChangedListener;)V
    .locals 0

    .line 56
    iput-object p1, p0, Lcom/android/camera/PieController;->mListener:Lcom/android/camera/CameraPreference$OnPreferenceChangedListener;

    return-void
.end method

.method public setPreferenceGroup(Lcom/android/camera/PreferenceGroup;)V
    .locals 0

    .line 211
    iput-object p1, p0, Lcom/android/camera/PieController;->mPreferenceGroup:Lcom/android/camera/PreferenceGroup;

    return-void
.end method

.method public updateItem(Lcom/android/camera/ui/PieItem;Ljava/lang/String;)V
    .locals 2

    .line 200
    iget-object v0, p0, Lcom/android/camera/PieController;->mPreferenceGroup:Lcom/android/camera/PreferenceGroup;

    .line 201
    invoke-virtual {v0, p2}, Lcom/android/camera/PreferenceGroup;->findPreference(Ljava/lang/String;)Lcom/android/camera/ListPreference;

    move-result-object p2

    check-cast p2, Lcom/android/camera/IconListPreference;

    if-eqz p2, :cond_0

    .line 203
    invoke-virtual {p2}, Lcom/android/camera/ListPreference;->getValue()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Lcom/android/camera/ListPreference;->findIndexOfValue(Ljava/lang/String;)I

    move-result v0

    .line 204
    invoke-virtual {p2}, Lcom/android/camera/ListPreference;->getLabels()[Ljava/lang/CharSequence;

    move-result-object v1

    aget-object v1, v1, v0

    invoke-virtual {p1, v1}, Lcom/android/camera/ui/PieItem;->setLabel(Ljava/lang/CharSequence;)V

    .line 205
    iget-object p0, p0, Lcom/android/camera/PieController;->mActivity:Landroid/app/Activity;

    .line 206
    invoke-virtual {p2}, Lcom/android/camera/IconListPreference;->getLargeIconIds()[I

    move-result-object p2

    aget p2, p2, v0

    .line 205
    invoke-virtual {p1, p0, p2}, Lcom/android/camera/ui/PieItem;->setImageResource(Landroid/content/Context;I)V

    :cond_0
    return-void
.end method
