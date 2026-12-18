.class public Lcom/android/camera/ui/dragrecycleview/base/adapter/type/ItemTypeManager;
.super Ljava/lang/Object;
.source "ItemTypeManager.java"


# instance fields
.field protected itemTypeNameGroupMap:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/android/camera/ui/dragrecycleview/base/adapter/holder/ViewHolderManagerGroup;",
            ">;"
        }
    .end annotation
.end field

.field protected itemTypeNames:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field protected viewHolderManagers:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/android/camera/ui/dragrecycleview/base/adapter/holder/ViewHolderManager;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 22
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 23
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/android/camera/ui/dragrecycleview/base/adapter/type/ItemTypeManager;->itemTypeNameGroupMap:Ljava/util/Map;

    .line 24
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/android/camera/ui/dragrecycleview/base/adapter/type/ItemTypeManager;->itemTypeNames:Ljava/util/List;

    .line 25
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/android/camera/ui/dragrecycleview/base/adapter/type/ItemTypeManager;->viewHolderManagers:Ljava/util/List;

    return-void
.end method

.method private getClassNameFromGroup(Ljava/lang/Class;Lcom/android/camera/ui/dragrecycleview/base/adapter/holder/ViewHolderManagerGroup;Lcom/android/camera/ui/dragrecycleview/base/adapter/holder/ViewHolderManager;)Ljava/lang/String;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;",
            "Lcom/android/camera/ui/dragrecycleview/base/adapter/holder/ViewHolderManagerGroup;",
            "Lcom/android/camera/ui/dragrecycleview/base/adapter/holder/ViewHolderManager;",
            ")",
            "Ljava/lang/String;"
        }
    .end annotation

    .line 133
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-direct {p0, p1}, Lcom/android/camera/ui/dragrecycleview/base/adapter/type/ItemTypeManager;->getTypeName(Ljava/lang/Class;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p3}, Lcom/android/camera/ui/dragrecycleview/base/adapter/holder/ViewHolderManagerGroup;->getViewHolderManagerTag(Lcom/android/camera/ui/dragrecycleview/base/adapter/holder/ViewHolderManager;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private getItemTypeFromItemManager(Lcom/android/camera/ui/dragrecycleview/base/item/ItemManager;)I
    .locals 2

    .line 89
    invoke-interface {p1}, Lcom/android/camera/ui/dragrecycleview/base/item/ItemManager;->getItemTypeName()Ljava/lang/String;

    move-result-object v0

    .line 90
    iget-object v1, p0, Lcom/android/camera/ui/dragrecycleview/base/adapter/type/ItemTypeManager;->itemTypeNames:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result v1

    if-gez v1, :cond_0

    .line 92
    invoke-interface {p1}, Lcom/android/camera/ui/dragrecycleview/base/item/ItemManager;->getViewHolderManager()Lcom/android/camera/ui/dragrecycleview/base/adapter/holder/ViewHolderManager;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 95
    invoke-direct {p0, v0, p1}, Lcom/android/camera/ui/dragrecycleview/base/adapter/type/ItemTypeManager;->register(Ljava/lang/String;Lcom/android/camera/ui/dragrecycleview/base/adapter/holder/ViewHolderManager;)V

    .line 96
    iget-object p0, p0, Lcom/android/camera/ui/dragrecycleview/base/adapter/type/ItemTypeManager;->itemTypeNames:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result p0

    add-int/lit8 v1, p0, -0x1

    :cond_0
    return v1
.end method

.method private getTypeName(Ljava/lang/Class;)Ljava/lang/String;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;)",
            "Ljava/lang/String;"
        }
    .end annotation

    .line 129
    invoke-virtual {p1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private register(Ljava/lang/String;Lcom/android/camera/ui/dragrecycleview/base/adapter/holder/ViewHolderManager;)V
    .locals 1

    .line 55
    iget-object v0, p0, Lcom/android/camera/ui/dragrecycleview/base/adapter/type/ItemTypeManager;->itemTypeNames:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 56
    iget-object v0, p0, Lcom/android/camera/ui/dragrecycleview/base/adapter/type/ItemTypeManager;->viewHolderManagers:Ljava/util/List;

    iget-object p0, p0, Lcom/android/camera/ui/dragrecycleview/base/adapter/type/ItemTypeManager;->itemTypeNames:Ljava/util/List;

    invoke-interface {p0, p1}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result p0

    invoke-interface {v0, p0, p2}, Ljava/util/List;->set(ILjava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    .line 58
    :cond_0
    iget-object v0, p0, Lcom/android/camera/ui/dragrecycleview/base/adapter/type/ItemTypeManager;->itemTypeNames:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 59
    iget-object p0, p0, Lcom/android/camera/ui/dragrecycleview/base/adapter/type/ItemTypeManager;->viewHolderManagers:Ljava/util/List;

    invoke-interface {p0, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :goto_0
    return-void
.end method


# virtual methods
.method public getItemType(Ljava/lang/Object;)I
    .locals 3
    .param p1    # Ljava/lang/Object;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param

    .line 70
    instance-of v0, p1, Lcom/android/camera/ui/dragrecycleview/base/item/ItemManager;

    if-eqz v0, :cond_0

    .line 71
    move-object v0, p1

    check-cast v0, Lcom/android/camera/ui/dragrecycleview/base/item/ItemManager;

    invoke-direct {p0, v0}, Lcom/android/camera/ui/dragrecycleview/base/adapter/type/ItemTypeManager;->getItemTypeFromItemManager(Lcom/android/camera/ui/dragrecycleview/base/item/ItemManager;)I

    move-result v0

    if-ltz v0, :cond_0

    return v0

    .line 77
    :cond_0
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/camera/ui/dragrecycleview/base/adapter/type/ItemTypeManager;->getTypeName(Ljava/lang/Class;)Ljava/lang/String;

    move-result-object v0

    .line 80
    iget-object v1, p0, Lcom/android/camera/ui/dragrecycleview/base/adapter/type/ItemTypeManager;->itemTypeNameGroupMap:Ljava/util/Map;

    invoke-interface {v1, v0}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 81
    iget-object v1, p0, Lcom/android/camera/ui/dragrecycleview/base/adapter/type/ItemTypeManager;->itemTypeNameGroupMap:Ljava/util/Map;

    invoke-interface {v1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/camera/ui/dragrecycleview/base/adapter/holder/ViewHolderManagerGroup;

    invoke-virtual {v1, p1}, Lcom/android/camera/ui/dragrecycleview/base/adapter/holder/ViewHolderManagerGroup;->getViewHolderManager(Ljava/lang/Object;)Lcom/android/camera/ui/dragrecycleview/base/adapter/holder/ViewHolderManager;

    move-result-object v1

    .line 82
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    iget-object v2, p0, Lcom/android/camera/ui/dragrecycleview/base/adapter/type/ItemTypeManager;->itemTypeNameGroupMap:Ljava/util/Map;

    invoke-interface {v2, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/camera/ui/dragrecycleview/base/adapter/holder/ViewHolderManagerGroup;

    invoke-direct {p0, p1, v0, v1}, Lcom/android/camera/ui/dragrecycleview/base/adapter/type/ItemTypeManager;->getClassNameFromGroup(Ljava/lang/Class;Lcom/android/camera/ui/dragrecycleview/base/adapter/holder/ViewHolderManagerGroup;Lcom/android/camera/ui/dragrecycleview/base/adapter/holder/ViewHolderManager;)Ljava/lang/String;

    move-result-object v0

    .line 85
    :cond_1
    iget-object p0, p0, Lcom/android/camera/ui/dragrecycleview/base/adapter/type/ItemTypeManager;->itemTypeNames:Ljava/util/List;

    invoke-interface {p0, v0}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result p0

    return p0
.end method

.method public getItemTypeNames()Ljava/util/List;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 125
    iget-object p0, p0, Lcom/android/camera/ui/dragrecycleview/base/adapter/type/ItemTypeManager;->itemTypeNames:Ljava/util/List;

    return-object p0
.end method

.method public getViewHolderManager(I)Lcom/android/camera/ui/dragrecycleview/base/adapter/holder/ViewHolderManager;
    .locals 1

    if-ltz p1, :cond_1

    .line 109
    iget-object v0, p0, Lcom/android/camera/ui/dragrecycleview/base/adapter/type/ItemTypeManager;->viewHolderManagers:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    if-le p1, v0, :cond_0

    goto :goto_0

    .line 113
    :cond_0
    iget-object p0, p0, Lcom/android/camera/ui/dragrecycleview/base/adapter/type/ItemTypeManager;->viewHolderManagers:Ljava/util/List;

    invoke-interface {p0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/camera/ui/dragrecycleview/base/adapter/holder/ViewHolderManager;

    return-object p0

    :cond_1
    :goto_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public getViewHolderManager(Ljava/lang/Object;)Lcom/android/camera/ui/dragrecycleview/base/adapter/holder/ViewHolderManager;
    .locals 0

    .line 117
    invoke-virtual {p0, p1}, Lcom/android/camera/ui/dragrecycleview/base/adapter/type/ItemTypeManager;->getItemType(Ljava/lang/Object;)I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/android/camera/ui/dragrecycleview/base/adapter/type/ItemTypeManager;->getViewHolderManager(I)Lcom/android/camera/ui/dragrecycleview/base/adapter/holder/ViewHolderManager;

    move-result-object p0

    return-object p0
.end method

.method public getViewHolderManagers()Ljava/util/List;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/android/camera/ui/dragrecycleview/base/adapter/holder/ViewHolderManager;",
            ">;"
        }
    .end annotation

    .line 121
    iget-object p0, p0, Lcom/android/camera/ui/dragrecycleview/base/adapter/type/ItemTypeManager;->viewHolderManagers:Ljava/util/List;

    return-object p0
.end method

.method public register(Ljava/lang/Class;Lcom/android/camera/ui/dragrecycleview/base/adapter/holder/ViewHolderManager;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;",
            "Lcom/android/camera/ui/dragrecycleview/base/adapter/holder/ViewHolderManager;",
            ")V"
        }
    .end annotation

    .line 35
    invoke-direct {p0, p1}, Lcom/android/camera/ui/dragrecycleview/base/adapter/type/ItemTypeManager;->getTypeName(Ljava/lang/Class;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1, p2}, Lcom/android/camera/ui/dragrecycleview/base/adapter/type/ItemTypeManager;->register(Ljava/lang/String;Lcom/android/camera/ui/dragrecycleview/base/adapter/holder/ViewHolderManager;)V

    return-void
.end method

.method public register(Ljava/lang/Class;Lcom/android/camera/ui/dragrecycleview/base/adapter/holder/ViewHolderManagerGroup;)V
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;",
            "Lcom/android/camera/ui/dragrecycleview/base/adapter/holder/ViewHolderManagerGroup;",
            ")V"
        }
    .end annotation

    .line 47
    invoke-virtual {p2}, Lcom/android/camera/ui/dragrecycleview/base/adapter/holder/ViewHolderManagerGroup;->getViewHolderManagers()[Lcom/android/camera/ui/dragrecycleview/base/adapter/holder/ViewHolderManager;

    move-result-object v0

    .line 48
    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_0

    .line 49
    aget-object v3, v0, v2

    invoke-direct {p0, p1, p2, v3}, Lcom/android/camera/ui/dragrecycleview/base/adapter/type/ItemTypeManager;->getClassNameFromGroup(Ljava/lang/Class;Lcom/android/camera/ui/dragrecycleview/base/adapter/holder/ViewHolderManagerGroup;Lcom/android/camera/ui/dragrecycleview/base/adapter/holder/ViewHolderManager;)Ljava/lang/String;

    move-result-object v3

    aget-object v4, v0, v2

    invoke-direct {p0, v3, v4}, Lcom/android/camera/ui/dragrecycleview/base/adapter/type/ItemTypeManager;->register(Ljava/lang/String;Lcom/android/camera/ui/dragrecycleview/base/adapter/holder/ViewHolderManager;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 51
    :cond_0
    iget-object v0, p0, Lcom/android/camera/ui/dragrecycleview/base/adapter/type/ItemTypeManager;->itemTypeNameGroupMap:Ljava/util/Map;

    invoke-direct {p0, p1}, Lcom/android/camera/ui/dragrecycleview/base/adapter/type/ItemTypeManager;->getTypeName(Ljava/lang/Class;)Ljava/lang/String;

    move-result-object p0

    invoke-interface {v0, p0, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method
