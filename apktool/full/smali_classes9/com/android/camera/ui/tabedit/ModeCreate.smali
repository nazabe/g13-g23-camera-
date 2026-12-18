.class public Lcom/android/camera/ui/tabedit/ModeCreate;
.super Ljava/lang/Object;
.source "ModeCreate.java"


# static fields
.field public static CAMERA_TAB_MODE:Ljava/util/List; = null
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/android/camera/ui/tabedit/CameraTabModeBean;",
            ">;"
        }
    .end annotation
.end field

.field public static CAMERA_TAB_MODE_MAPS:Ljava/util/Map; = null
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Lcom/android/camera/ui/tabedit/CameraTabModeBean;",
            ">;"
        }
    .end annotation
.end field

.field public static CAMERA_TAB_MODE_MORE:Ljava/util/List; = null
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/android/camera/ui/tabedit/CameraTabModeBean;",
            ">;"
        }
    .end annotation
.end field

.field public static CAMERA_TAB_MODE_TAB_NAME:Ljava/util/List; = null
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public static CAMERA_TAB_MODE_TITLE:Ljava/util/List; = null
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static final TAG:Ljava/lang/String; = "CAM_ModeCreate"


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 20
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcom/android/camera/ui/tabedit/ModeCreate;->CAMERA_TAB_MODE_MAPS:Ljava/util/Map;

    .line 22
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Lcom/android/camera/ui/tabedit/ModeCreate;->CAMERA_TAB_MODE:Ljava/util/List;

    .line 23
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Lcom/android/camera/ui/tabedit/ModeCreate;->CAMERA_TAB_MODE_MORE:Ljava/util/List;

    .line 28
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Lcom/android/camera/ui/tabedit/ModeCreate;->CAMERA_TAB_MODE_TITLE:Ljava/util/List;

    .line 30
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Lcom/android/camera/ui/tabedit/ModeCreate;->CAMERA_TAB_MODE_TAB_NAME:Ljava/util/List;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static convertCamEditSort(Ljava/lang/String;)Ljava/util/List;
    .locals 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;>;"
        }
    .end annotation

    .line 316
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    const-string v1, "/"

    const/4 v2, -0x1

    .line 317
    invoke-virtual {p0, v1, v2}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object p0

    .line 318
    array-length v1, p0

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    if-ge v3, v1, :cond_2

    aget-object v4, p0, v3

    .line 319
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    const-string v6, ","

    .line 320
    invoke-virtual {v4, v6}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v4

    .line 321
    array-length v6, v4

    move v7, v2

    :goto_1
    if-ge v7, v6, :cond_1

    aget-object v8, v4, v7

    .line 322
    invoke-virtual {v8}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v9

    const-string v10, ""

    invoke-virtual {v10, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_0

    .line 323
    invoke-virtual {v8}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v8

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v8

    invoke-interface {v5, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_0
    add-int/lit8 v7, v7, 0x1

    goto :goto_1

    .line 326
    :cond_1
    invoke-interface {v0, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_2
    return-object v0
.end method

.method public static createDefaultTabModeDraw(Landroid/content/Context;)V
    .locals 5

    const-string v0, "CAM_ModeCreate"

    const-string v1, "createTabModeDraw"

    .line 261
    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 262
    sget-object v0, Lcom/android/camera/ui/tabedit/ModeCreate;->CAMERA_TAB_MODE_TITLE:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 263
    sget-object v0, Lcom/android/camera/ui/tabedit/ModeCreate;->CAMERA_TAB_MODE_TITLE:Ljava/util/List;

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f120929

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 264
    sget-object v0, Lcom/android/camera/ui/tabedit/ModeCreate;->CAMERA_TAB_MODE_TITLE:Ljava/util/List;

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    const v1, 0x7f12092a

    invoke-virtual {p0, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p0

    invoke-interface {v0, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 266
    sget-object p0, Lcom/android/camera/ui/tabedit/ModeCreate;->CAMERA_TAB_MODE:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->clear()V

    .line 267
    sget-object p0, Lcom/android/camera/ui/tabedit/ModeCreate;->CAMERA_TAB_MODE_MORE:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->clear()V

    .line 272
    invoke-static {}, Lcom/android/camera/ui/tabedit/ModeCreate;->getDefaultSorted()Ljava/lang/String;

    move-result-object p0

    .line 273
    invoke-static {p0}, Lcom/android/camera/ui/tabedit/ModeCreate;->convertCamEditSort(Ljava/lang/String;)Ljava/util/List;

    move-result-object p0

    const/4 v0, 0x0

    .line 274
    :goto_0
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_4

    if-nez v0, :cond_1

    .line 276
    invoke-interface {p0, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_0
    :goto_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    .line 277
    sget-object v3, Lcom/android/camera/ui/tabedit/ModeCreate;->CAMERA_TAB_MODE_MAPS:Ljava/util/Map;

    invoke-interface {v3, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    if-eqz v3, :cond_0

    .line 278
    sget-object v3, Lcom/android/camera/ui/tabedit/ModeCreate;->CAMERA_TAB_MODE:Ljava/util/List;

    sget-object v4, Lcom/android/camera/ui/tabedit/ModeCreate;->CAMERA_TAB_MODE_MAPS:Ljava/util/Map;

    invoke-interface {v4, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/camera/ui/tabedit/CameraTabModeBean;

    invoke-interface {v3, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1

    :cond_1
    const/4 v1, 0x1

    if-ne v0, v1, :cond_3

    .line 282
    invoke-interface {p0, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_2
    :goto_2
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    .line 283
    sget-object v3, Lcom/android/camera/ui/tabedit/ModeCreate;->CAMERA_TAB_MODE_MAPS:Ljava/util/Map;

    invoke-interface {v3, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    if-eqz v3, :cond_2

    .line 284
    sget-object v3, Lcom/android/camera/ui/tabedit/ModeCreate;->CAMERA_TAB_MODE_MORE:Ljava/util/List;

    sget-object v4, Lcom/android/camera/ui/tabedit/ModeCreate;->CAMERA_TAB_MODE_MAPS:Ljava/util/Map;

    invoke-interface {v4, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/camera/ui/tabedit/CameraTabModeBean;

    invoke-interface {v3, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_2

    :cond_3
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_4
    return-void
.end method

.method public static createTabModeDraw(Landroid/content/Context;)V
    .locals 5

    const-string v0, "createTabModeDraw"

    const-string v1, "CAM_ModeCreate"

    .line 204
    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 205
    sget-object v0, Lcom/android/camera/ui/tabedit/ModeCreate;->CAMERA_TAB_MODE_TITLE:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 206
    sget-object v0, Lcom/android/camera/ui/tabedit/ModeCreate;->CAMERA_TAB_MODE_TITLE:Ljava/util/List;

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f120929

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 207
    sget-object v0, Lcom/android/camera/ui/tabedit/ModeCreate;->CAMERA_TAB_MODE_TITLE:Ljava/util/List;

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    const v2, 0x7f12092a

    invoke-virtual {p0, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p0

    invoke-interface {v0, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 209
    sget-object p0, Lcom/android/camera/ui/tabedit/ModeCreate;->CAMERA_TAB_MODE:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->clear()V

    .line 210
    sget-object p0, Lcom/android/camera/ui/tabedit/ModeCreate;->CAMERA_TAB_MODE_MORE:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->clear()V

    .line 216
    invoke-static {}, Lcom/android/camera/ui/tabedit/ModeCreate;->getSortedStr()Ljava/lang/String;

    move-result-object p0

    .line 217
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "sorted = "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 218
    invoke-static {p0}, Lcom/android/camera/ui/tabedit/ModeCreate;->convertCamEditSort(Ljava/lang/String;)Ljava/util/List;

    move-result-object p0

    const/4 v0, 0x0

    .line 219
    :goto_0
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_4

    if-nez v0, :cond_1

    .line 221
    invoke-interface {p0, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_0
    :goto_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    .line 222
    sget-object v3, Lcom/android/camera/ui/tabedit/ModeCreate;->CAMERA_TAB_MODE_MAPS:Ljava/util/Map;

    invoke-interface {v3, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    if-eqz v3, :cond_0

    .line 223
    sget-object v3, Lcom/android/camera/ui/tabedit/ModeCreate;->CAMERA_TAB_MODE:Ljava/util/List;

    sget-object v4, Lcom/android/camera/ui/tabedit/ModeCreate;->CAMERA_TAB_MODE_MAPS:Ljava/util/Map;

    invoke-interface {v4, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/camera/ui/tabedit/CameraTabModeBean;

    invoke-interface {v3, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1

    :cond_1
    const/4 v1, 0x1

    if-ne v0, v1, :cond_3

    .line 227
    invoke-interface {p0, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_2
    :goto_2
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    .line 228
    sget-object v3, Lcom/android/camera/ui/tabedit/ModeCreate;->CAMERA_TAB_MODE_MAPS:Ljava/util/Map;

    invoke-interface {v3, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    if-eqz v3, :cond_2

    .line 229
    sget-object v3, Lcom/android/camera/ui/tabedit/ModeCreate;->CAMERA_TAB_MODE_MORE:Ljava/util/List;

    sget-object v4, Lcom/android/camera/ui/tabedit/ModeCreate;->CAMERA_TAB_MODE_MAPS:Ljava/util/Map;

    invoke-interface {v4, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/camera/ui/tabedit/CameraTabModeBean;

    invoke-interface {v3, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_2

    :cond_3
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_4
    return-void
.end method

.method public static getCameraTabModeList()Ljava/util/List;
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .line 332
    invoke-static {}, Lcom/android/camera/ui/tabedit/ModeCreate;->getSortedStr()Ljava/lang/String;

    move-result-object v0

    const-string v1, "/"

    const/4 v2, -0x1

    .line 333
    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    .line 334
    aget-object v0, v0, v1

    .line 335
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    const-string v4, ","

    .line 336
    invoke-virtual {v0, v4}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    .line 337
    array-length v4, v0

    :goto_0
    if-ge v1, v4, :cond_1

    aget-object v5, v0, v1

    .line 338
    invoke-virtual {v5}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v6

    const-string v7, ""

    invoke-virtual {v7, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_0

    .line 339
    invoke-virtual {v5}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v5

    const/16 v6, 0x33

    if-eq v5, v6, :cond_0

    if-eq v5, v2, :cond_0

    .line 341
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {v3, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return-object v3
.end method

.method public static getDefaultSorted()Ljava/lang/String;
    .locals 1

    .line 0
    const-string v0, "32,30,0,12,8,/50,11,14,21,31,35,/"

    return-object v0
.end method

.method public static getSmallTabModeList(I)Ljava/util/List;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .line 349
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    const/16 v1, 0x1e

    .line 350
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const/4 v1, 0x0

    .line 351
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    if-eqz p0, :cond_0

    const/4 v1, -0x1

    if-eq p0, v1, :cond_0

    const/16 v1, 0x33

    if-eq p0, v1, :cond_0

    .line 353
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-interface {v0, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_0
    return-object v0
.end method

.method public static getSortedStr()Ljava/lang/String;
    .locals 2

    .line 430
    sget-object v0, Lcom/android/camera/ui/tabedit/SharedPreferencesKeys;->KEY_CAM_EDIT_SORT:Ljava/lang/String;

    invoke-static {}, Lcom/android/camera/ui/tabedit/ModeCreate;->getDefaultSorted()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/android/camera/ui/tabedit/SharedPreferencesUtil;->getData(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    return-object v0
.end method

.method public static getTotalPhoto()Ljava/lang/String;
    .locals 1

    .line 0
    const-string v0, "0,50,11,12,8,14,21,/"

    return-object v0
.end method

.method public static getTotalPhotoAndVideo()Ljava/lang/String;
    .locals 2

    .line 387
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Lcom/android/camera/ui/tabedit/ModeCreate;->getTotalPhoto()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lcom/android/camera/ui/tabedit/ModeCreate;->getTotalVideo()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static getTotalVideo()Ljava/lang/String;
    .locals 1

    .line 0
    const-string v0, "30,31,32,37,35,/"

    return-object v0
.end method

.method private init(Landroid/content/Context;)V
    .locals 0

    const-string p0, "CAM_ModeCreate"

    const-string p1, "ModeCreate init"

    .line 200
    invoke-static {p0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public static initTabModeInfo(Landroid/content/Context;)V
    .locals 11

    const-string v0, "com.hmct.semantic.analysis"

    const-string v1, "com.hmct.semantic.analysis.crop.CropImageActivity"

    .line 36
    invoke-static {v0, v1}, Lcom/android/camera/SettingsManager;->isApkExit(Ljava/lang/String;Ljava/lang/String;)Z

    .line 38
    sget-object v0, Lcom/android/camera/ui/tabedit/ModeCreate;->CAMERA_TAB_MODE_MAPS:Ljava/util/Map;

    const/4 v1, 0x0

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    new-instance v8, Lcom/android/camera/ui/tabedit/CameraTabModeBean;

    .line 40
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v9, 0x7f1202f8

    invoke-virtual {v2, v9}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x0

    const v5, 0x7f0802e2

    const/4 v6, 0x0

    const/4 v7, 0x0

    move-object v2, v8

    invoke-direct/range {v2 .. v7}, Lcom/android/camera/ui/tabedit/CameraTabModeBean;-><init>(Ljava/lang/String;IIZZ)V

    .line 38
    invoke-interface {v0, v1, v8}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 44
    sget-object v0, Lcom/android/camera/ui/tabedit/ModeCreate;->CAMERA_TAB_MODE_TAB_NAME:Ljava/util/List;

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1, v9}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 46
    sget-object v0, Lcom/android/camera/ui/tabedit/ModeCreate;->CAMERA_TAB_MODE_MAPS:Ljava/util/Map;

    const/4 v1, 0x2

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    new-instance v8, Lcom/android/camera/ui/tabedit/CameraTabModeBean;

    .line 48
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v9, 0x7f12012e

    invoke-virtual {v2, v9}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x2

    const v5, 0x7f0802b6

    const/4 v7, 0x1

    move-object v2, v8

    invoke-direct/range {v2 .. v7}, Lcom/android/camera/ui/tabedit/CameraTabModeBean;-><init>(Ljava/lang/String;IIZZ)V

    .line 46
    invoke-interface {v0, v1, v8}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 52
    sget-object v0, Lcom/android/camera/ui/tabedit/ModeCreate;->CAMERA_TAB_MODE_TAB_NAME:Ljava/util/List;

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1, v9}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const/16 v0, 0x8

    .line 54
    invoke-static {v0}, Lcom/android/camera/ModuleProxyFactory;->isSupportModuleProxy(I)Z

    move-result v1

    const v2, 0x7f1208f4

    if-eqz v1, :cond_0

    .line 55
    sget-object v1, Lcom/android/camera/ui/tabedit/ModeCreate;->CAMERA_TAB_MODE_MAPS:Ljava/util/Map;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    new-instance v9, Lcom/android/camera/ui/tabedit/CameraTabModeBean;

    .line 57
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v4

    const/16 v5, 0x8

    const v6, 0x7f0802e9

    const/4 v7, 0x0

    const/4 v8, 0x1

    move-object v3, v9

    invoke-direct/range {v3 .. v8}, Lcom/android/camera/ui/tabedit/CameraTabModeBean;-><init>(Ljava/lang/String;IIZZ)V

    .line 55
    invoke-interface {v1, v0, v9}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 62
    :cond_0
    sget-object v0, Lcom/android/camera/ui/tabedit/ModeCreate;->CAMERA_TAB_MODE_TAB_NAME:Ljava/util/List;

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 64
    sget-object v0, Lcom/android/camera/ui/tabedit/ModeCreate;->CAMERA_TAB_MODE_MAPS:Ljava/util/Map;

    const/16 v1, 0x9

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    new-instance v8, Lcom/android/camera/ui/tabedit/CameraTabModeBean;

    .line 66
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v9, 0x7f12025f

    invoke-virtual {v2, v9}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v3

    const/16 v4, 0x9

    const v5, 0x7f0802e2

    const/4 v6, 0x0

    const/4 v7, 0x1

    move-object v2, v8

    invoke-direct/range {v2 .. v7}, Lcom/android/camera/ui/tabedit/CameraTabModeBean;-><init>(Ljava/lang/String;IIZZ)V

    .line 64
    invoke-interface {v0, v1, v8}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 70
    sget-object v0, Lcom/android/camera/ui/tabedit/ModeCreate;->CAMERA_TAB_MODE_TAB_NAME:Ljava/util/List;

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1, v9}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const/16 v0, 0xb

    .line 72
    invoke-static {v0}, Lcom/android/camera/ModuleProxyFactory;->isSupportModuleProxy(I)Z

    move-result v1

    const v2, 0x7f1208ee

    if-eqz v1, :cond_1

    .line 73
    sget-object v1, Lcom/android/camera/ui/tabedit/ModeCreate;->CAMERA_TAB_MODE_MAPS:Ljava/util/Map;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    new-instance v9, Lcom/android/camera/ui/tabedit/CameraTabModeBean;

    .line 75
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v4

    const/16 v5, 0xb

    const v6, 0x7f0802d1

    const/4 v7, 0x0

    const/4 v8, 0x1

    move-object v3, v9

    invoke-direct/range {v3 .. v8}, Lcom/android/camera/ui/tabedit/CameraTabModeBean;-><init>(Ljava/lang/String;IIZZ)V

    .line 73
    invoke-interface {v1, v0, v9}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 80
    :cond_1
    sget-object v0, Lcom/android/camera/ui/tabedit/ModeCreate;->CAMERA_TAB_MODE_TAB_NAME:Ljava/util/List;

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 82
    sget-object v0, Lcom/android/camera/ui/tabedit/ModeCreate;->CAMERA_TAB_MODE_MAPS:Ljava/util/Map;

    const/16 v1, 0x1e

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    new-instance v8, Lcom/android/camera/ui/tabedit/CameraTabModeBean;

    .line 84
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v9, 0x7f1209a7

    invoke-virtual {v2, v9}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v3

    const/16 v4, 0x1e

    const v5, 0x7f0802fa

    const/4 v6, 0x0

    const/4 v7, 0x0

    move-object v2, v8

    invoke-direct/range {v2 .. v7}, Lcom/android/camera/ui/tabedit/CameraTabModeBean;-><init>(Ljava/lang/String;IIZZ)V

    .line 82
    invoke-interface {v0, v1, v8}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 88
    sget-object v0, Lcom/android/camera/ui/tabedit/ModeCreate;->CAMERA_TAB_MODE_TAB_NAME:Ljava/util/List;

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1, v9}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const/16 v0, 0x1f

    .line 90
    invoke-static {v0}, Lcom/android/camera/ModuleProxyFactory;->isSupportModuleProxy(I)Z

    move-result v1

    const v2, 0x7f120264

    if-eqz v1, :cond_2

    .line 91
    sget-object v1, Lcom/android/camera/ui/tabedit/ModeCreate;->CAMERA_TAB_MODE_MAPS:Ljava/util/Map;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    new-instance v9, Lcom/android/camera/ui/tabedit/CameraTabModeBean;

    .line 93
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v4

    const/16 v5, 0x1f

    const v6, 0x7f0802f6

    const/4 v7, 0x0

    const/4 v8, 0x1

    move-object v3, v9

    invoke-direct/range {v3 .. v8}, Lcom/android/camera/ui/tabedit/CameraTabModeBean;-><init>(Ljava/lang/String;IIZZ)V

    .line 91
    invoke-interface {v1, v0, v9}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 98
    :cond_2
    sget-object v0, Lcom/android/camera/ui/tabedit/ModeCreate;->CAMERA_TAB_MODE_TAB_NAME:Ljava/util/List;

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const/16 v0, 0x20

    .line 100
    invoke-static {v0}, Lcom/android/camera/ModuleProxyFactory;->isSupportModuleProxy(I)Z

    move-result v1

    const v2, 0x7f120263

    if-eqz v1, :cond_3

    .line 101
    sget-object v1, Lcom/android/camera/ui/tabedit/ModeCreate;->CAMERA_TAB_MODE_MAPS:Ljava/util/Map;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    new-instance v9, Lcom/android/camera/ui/tabedit/CameraTabModeBean;

    .line 103
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v4

    const/16 v5, 0x20

    const v6, 0x7f0802bd

    const/4 v7, 0x0

    const/4 v8, 0x1

    move-object v3, v9

    invoke-direct/range {v3 .. v8}, Lcom/android/camera/ui/tabedit/CameraTabModeBean;-><init>(Ljava/lang/String;IIZZ)V

    .line 101
    invoke-interface {v1, v0, v9}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 108
    :cond_3
    sget-object v0, Lcom/android/camera/ui/tabedit/ModeCreate;->CAMERA_TAB_MODE_TAB_NAME:Ljava/util/List;

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 110
    sget-object v0, Lcom/android/camera/ui/tabedit/ModeCreate;->CAMERA_TAB_MODE_MAPS:Ljava/util/Map;

    const/16 v1, 0x32

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    new-instance v8, Lcom/android/camera/ui/tabedit/CameraTabModeBean;

    .line 112
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v9, 0x7f1202da

    invoke-virtual {v2, v9}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v3

    const/16 v4, 0x32

    const v5, 0x7f0802d7

    const/4 v6, 0x0

    const/4 v7, 0x1

    move-object v2, v8

    invoke-direct/range {v2 .. v7}, Lcom/android/camera/ui/tabedit/CameraTabModeBean;-><init>(Ljava/lang/String;IIZZ)V

    .line 110
    invoke-interface {v0, v1, v8}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 116
    sget-object v0, Lcom/android/camera/ui/tabedit/ModeCreate;->CAMERA_TAB_MODE_TAB_NAME:Ljava/util/List;

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1, v9}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const/16 v0, 0x14

    .line 118
    invoke-static {v0}, Lcom/android/camera/ModuleProxyFactory;->isSupportModuleProxy(I)Z

    move-result v1

    const v2, 0x7f1208f7

    if-eqz v1, :cond_4

    .line 119
    sget-object v1, Lcom/android/camera/ui/tabedit/ModeCreate;->CAMERA_TAB_MODE_MAPS:Ljava/util/Map;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    new-instance v9, Lcom/android/camera/ui/tabedit/CameraTabModeBean;

    .line 121
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v4

    const/16 v5, 0x14

    const v6, 0x7f0802a3

    const/4 v7, 0x0

    const/4 v8, 0x1

    move-object v3, v9

    invoke-direct/range {v3 .. v8}, Lcom/android/camera/ui/tabedit/CameraTabModeBean;-><init>(Ljava/lang/String;IIZZ)V

    .line 119
    invoke-interface {v1, v0, v9}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 126
    :cond_4
    sget-object v0, Lcom/android/camera/ui/tabedit/ModeCreate;->CAMERA_TAB_MODE_TAB_NAME:Ljava/util/List;

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const/16 v0, 0x26

    .line 128
    invoke-static {v0}, Lcom/android/camera/ModuleProxyFactory;->isSupportModuleProxy(I)Z

    move-result v1

    if-eqz v1, :cond_5

    .line 129
    sget-object v1, Lcom/android/camera/ui/tabedit/ModeCreate;->CAMERA_TAB_MODE_MAPS:Ljava/util/Map;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    new-instance v9, Lcom/android/camera/ui/tabedit/CameraTabModeBean;

    .line 131
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v4

    const/16 v5, 0x26

    const v6, 0x7f0802a3

    const/4 v7, 0x0

    const/4 v8, 0x1

    move-object v3, v9

    invoke-direct/range {v3 .. v8}, Lcom/android/camera/ui/tabedit/CameraTabModeBean;-><init>(Ljava/lang/String;IIZZ)V

    .line 129
    invoke-interface {v1, v0, v9}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 136
    :cond_5
    sget-object v0, Lcom/android/camera/ui/tabedit/ModeCreate;->CAMERA_TAB_MODE_TAB_NAME:Ljava/util/List;

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const/16 v0, 0x13

    .line 138
    invoke-static {v0}, Lcom/android/camera/ModuleProxyFactory;->isSupportModuleProxy(I)Z

    move-result v1

    const v2, 0x7f1208e9

    if-eqz v1, :cond_6

    .line 139
    sget-object v1, Lcom/android/camera/ui/tabedit/ModeCreate;->CAMERA_TAB_MODE_MAPS:Ljava/util/Map;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    new-instance v9, Lcom/android/camera/ui/tabedit/CameraTabModeBean;

    .line 141
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v4

    const/16 v5, 0x13

    const v6, 0x7f0802c9

    const/4 v7, 0x0

    const/4 v8, 0x1

    move-object v3, v9

    invoke-direct/range {v3 .. v8}, Lcom/android/camera/ui/tabedit/CameraTabModeBean;-><init>(Ljava/lang/String;IIZZ)V

    .line 139
    invoke-interface {v1, v0, v9}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 146
    :cond_6
    sget-object v0, Lcom/android/camera/ui/tabedit/ModeCreate;->CAMERA_TAB_MODE_TAB_NAME:Ljava/util/List;

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const/16 v0, 0x25

    .line 148
    invoke-static {v0}, Lcom/android/camera/ModuleProxyFactory;->isSupportModuleProxy(I)Z

    move-result v1

    const v2, 0x7f1208ea

    if-eqz v1, :cond_7

    .line 149
    sget-object v1, Lcom/android/camera/ui/tabedit/ModeCreate;->CAMERA_TAB_MODE_MAPS:Ljava/util/Map;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    new-instance v9, Lcom/android/camera/ui/tabedit/CameraTabModeBean;

    .line 151
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v4

    const/16 v5, 0x25

    const v6, 0x7f0802cd

    const/4 v7, 0x0

    const/4 v8, 0x1

    move-object v3, v9

    invoke-direct/range {v3 .. v8}, Lcom/android/camera/ui/tabedit/CameraTabModeBean;-><init>(Ljava/lang/String;IIZZ)V

    .line 149
    invoke-interface {v1, v0, v9}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 156
    :cond_7
    sget-object v0, Lcom/android/camera/ui/tabedit/ModeCreate;->CAMERA_TAB_MODE_TAB_NAME:Ljava/util/List;

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const/16 v0, 0xe

    .line 158
    invoke-static {v0}, Lcom/android/camera/ModuleProxyFactory;->isSupportModuleProxy(I)Z

    move-result v0

    const v1, 0x7f1208e2

    if-eqz v0, :cond_8

    .line 159
    sget-object v0, Lcom/android/camera/ui/tabedit/ModeCreate;->CAMERA_TAB_MODE_MAPS:Ljava/util/Map;

    const/16 v2, 0xe

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    new-instance v9, Lcom/android/camera/ui/tabedit/CameraTabModeBean;

    .line 161
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v4

    const/16 v5, 0xe

    const v6, 0x7f0802b8

    const/4 v7, 0x0

    const/4 v8, 0x1

    move-object v3, v9

    invoke-direct/range {v3 .. v8}, Lcom/android/camera/ui/tabedit/CameraTabModeBean;-><init>(Ljava/lang/String;IIZZ)V

    .line 159
    invoke-interface {v0, v2, v9}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 166
    :cond_8
    sget-object v0, Lcom/android/camera/ui/tabedit/ModeCreate;->CAMERA_TAB_MODE_TAB_NAME:Ljava/util/List;

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const/16 v0, 0xc

    .line 168
    invoke-static {v0}, Lcom/android/camera/ModuleProxyFactory;->isSupportModuleProxy(I)Z

    move-result v0

    if-eqz v0, :cond_9

    .line 169
    sget-object v0, Lcom/android/camera/ui/tabedit/ModeCreate;->CAMERA_TAB_MODE_MAPS:Ljava/util/Map;

    const/16 v2, 0xc

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    new-instance v9, Lcom/android/camera/ui/tabedit/CameraTabModeBean;

    .line 171
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    const v4, 0x7f1200c4

    invoke-virtual {v3, v4}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v4

    const/16 v5, 0xc

    const v6, 0x7f0802a9

    const/4 v7, 0x0

    const/4 v8, 0x1

    move-object v3, v9

    invoke-direct/range {v3 .. v8}, Lcom/android/camera/ui/tabedit/CameraTabModeBean;-><init>(Ljava/lang/String;IIZZ)V

    .line 169
    invoke-interface {v0, v2, v9}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 176
    :cond_9
    sget-object v0, Lcom/android/camera/ui/tabedit/ModeCreate;->CAMERA_TAB_MODE_TAB_NAME:Ljava/util/List;

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f1200c4

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const/16 v0, 0x15

    .line 178
    invoke-static {v0}, Lcom/android/camera/ModuleProxyFactory;->isSupportModuleProxy(I)Z

    move-result v0

    const v2, 0x7f1208dd

    if-eqz v0, :cond_a

    .line 179
    sget-object v0, Lcom/android/camera/ui/tabedit/ModeCreate;->CAMERA_TAB_MODE_MAPS:Ljava/util/Map;

    const/16 v3, 0x15

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    new-instance v10, Lcom/android/camera/ui/tabedit/CameraTabModeBean;

    .line 181
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    invoke-virtual {v4, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v5

    const/16 v6, 0x15

    const v7, 0x7f0802af

    const/4 v8, 0x0

    const/4 v9, 0x1

    move-object v4, v10

    invoke-direct/range {v4 .. v9}, Lcom/android/camera/ui/tabedit/CameraTabModeBean;-><init>(Ljava/lang/String;IIZZ)V

    .line 179
    invoke-interface {v0, v3, v10}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 185
    sget-object v0, Lcom/android/camera/ui/tabedit/ModeCreate;->CAMERA_TAB_MODE_TAB_NAME:Ljava/util/List;

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_a
    const/16 v0, 0x23

    .line 188
    invoke-static {v0}, Lcom/android/camera/ModuleProxyFactory;->isSupportModuleProxy(I)Z

    move-result v0

    if-eqz v0, :cond_b

    .line 189
    sget-object v0, Lcom/android/camera/ui/tabedit/ModeCreate;->CAMERA_TAB_MODE_MAPS:Ljava/util/Map;

    const/16 v1, 0x23

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    new-instance v9, Lcom/android/camera/ui/tabedit/CameraTabModeBean;

    .line 191
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v4

    const/16 v5, 0x23

    const v6, 0x7f0802b0

    const/4 v7, 0x0

    const/4 v8, 0x1

    move-object v3, v9

    invoke-direct/range {v3 .. v8}, Lcom/android/camera/ui/tabedit/CameraTabModeBean;-><init>(Ljava/lang/String;IIZZ)V

    .line 189
    invoke-interface {v0, v1, v9}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 195
    sget-object v0, Lcom/android/camera/ui/tabedit/ModeCreate;->CAMERA_TAB_MODE_TAB_NAME:Ljava/util/List;

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p0

    invoke-interface {v0, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_b
    return-void
.end method

.method public static saveSorted(Ljava/util/List;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;>;)V"
        }
    .end annotation

    .line 413
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 414
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    .line 415
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    .line 416
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, ","

    .line 417
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_1

    :cond_0
    const-string v1, "/"

    .line 419
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 421
    :cond_1
    sget-object p0, Lcom/android/camera/ui/tabedit/SharedPreferencesKeys;->KEY_CAM_EDIT_SORT:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/android/camera/ui/tabedit/SharedPreferencesUtil;->putData(Ljava/lang/String;Ljava/lang/Object;)Z

    return-void
.end method

.method public static saveSortedStr(Ljava/lang/String;)V
    .locals 1

    if-eqz p0, :cond_0

    .line 425
    sget-object v0, Lcom/android/camera/ui/tabedit/SharedPreferencesKeys;->KEY_CAM_EDIT_SORT:Ljava/lang/String;

    invoke-static {v0, p0}, Lcom/android/camera/ui/tabedit/SharedPreferencesUtil;->putData(Ljava/lang/String;Ljava/lang/Object;)Z

    :cond_0
    return-void
.end method
