.class public Lcom/android/camera/ui/SettingMutualContainer;
.super Ljava/lang/Object;
.source "SettingMutualContainer.java"


# instance fields
.field TAG:Ljava/lang/String;

.field containerPool:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Lcom/android/camera/ui/MutualContainerStruct;",
            ">;"
        }
    .end annotation
.end field

.field settingStruct:Lcom/android/camera/ui/MutualContainerStruct;

.field settingStructMutual:Lcom/android/camera/ui/MutualContainerStruct;


# direct methods
.method public constructor <init>([I)V
    .locals 1

    .line 19
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, "CAM_SettingMutualContainer"

    .line 18
    iput-object v0, p0, Lcom/android/camera/ui/SettingMutualContainer;->TAG:Ljava/lang/String;

    .line 20
    invoke-direct {p0, p1}, Lcom/android/camera/ui/SettingMutualContainer;->init([I)V

    return-void
.end method

.method private init([I)V
    .locals 1

    .line 24
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/android/camera/ui/SettingMutualContainer;->containerPool:Ljava/util/Map;

    .line 25
    new-instance v0, Lcom/android/camera/ui/MutualContainerStruct;

    invoke-direct {v0}, Lcom/android/camera/ui/MutualContainerStruct;-><init>()V

    iput-object v0, p0, Lcom/android/camera/ui/SettingMutualContainer;->settingStruct:Lcom/android/camera/ui/MutualContainerStruct;

    .line 26
    new-instance v0, Lcom/android/camera/ui/MutualContainerStruct;

    invoke-direct {v0}, Lcom/android/camera/ui/MutualContainerStruct;-><init>()V

    iput-object v0, p0, Lcom/android/camera/ui/SettingMutualContainer;->settingStructMutual:Lcom/android/camera/ui/MutualContainerStruct;

    .line 27
    invoke-direct {p0, p1}, Lcom/android/camera/ui/SettingMutualContainer;->setContainerMap([I)V

    return-void
.end method

.method private printStruct()V
    .locals 0

    .line 79
    iget-object p0, p0, Lcom/android/camera/ui/SettingMutualContainer;->settingStruct:Lcom/android/camera/ui/MutualContainerStruct;

    invoke-virtual {p0}, Lcom/android/camera/ui/MutualContainerStruct;->print()V

    return-void
.end method

.method private setContainerMap([I)V
    .locals 5

    const/4 v0, 0x0

    .line 30
    :goto_0
    array-length v1, p1

    add-int/lit8 v1, v1, -0x1

    if-ge v0, v1, :cond_3

    .line 31
    aget v1, p1, v0

    const/4 v2, -0x1

    if-ne v1, v2, :cond_0

    goto :goto_2

    :cond_0
    add-int/lit8 v1, v0, 0x1

    .line 32
    :goto_1
    array-length v2, p1

    if-ge v1, v2, :cond_2

    .line 33
    aget v2, p1, v0

    aget v3, p1, v1

    if-ne v2, v3, :cond_1

    if-eq v0, v1, :cond_1

    .line 34
    iget-object v2, p0, Lcom/android/camera/ui/SettingMutualContainer;->TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "repeat num = "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget v4, p1, v0

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 35
    iget-object v2, p0, Lcom/android/camera/ui/SettingMutualContainer;->containerPool:Ljava/util/Map;

    aget v3, p1, v0

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_1

    .line 36
    iget-object v2, p0, Lcom/android/camera/ui/SettingMutualContainer;->TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "add key = "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget v4, p1, v0

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 37
    new-instance v2, Lcom/android/camera/ui/MutualContainerStruct;

    invoke-direct {v2}, Lcom/android/camera/ui/MutualContainerStruct;-><init>()V

    iput-object v2, p0, Lcom/android/camera/ui/SettingMutualContainer;->settingStructMutual:Lcom/android/camera/ui/MutualContainerStruct;

    .line 38
    iget-object v2, p0, Lcom/android/camera/ui/SettingMutualContainer;->containerPool:Ljava/util/Map;

    aget v3, p1, v1

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    iget-object v4, p0, Lcom/android/camera/ui/SettingMutualContainer;->settingStructMutual:Lcom/android/camera/ui/MutualContainerStruct;

    invoke-interface {v2, v3, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    :cond_2
    :goto_2
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 43
    :cond_3
    iget-object p1, p0, Lcom/android/camera/ui/SettingMutualContainer;->containerPool:Ljava/util/Map;

    if-eqz p1, :cond_4

    iget-object p1, p0, Lcom/android/camera/ui/SettingMutualContainer;->TAG:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Container size = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lcom/android/camera/ui/SettingMutualContainer;->containerPool:Ljava/util/Map;

    invoke-interface {p0}, Ljava/util/Map;->size()I

    move-result p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_4
    return-void
.end method


# virtual methods
.method public addToMutexContainers(ILcom/android/camera/ListPreference;ILjava/lang/String;)V
    .locals 2

    .line 46
    iget-object v0, p0, Lcom/android/camera/ui/SettingMutualContainer;->containerPool:Ljava/util/Map;

    if-nez v0, :cond_0

    .line 47
    iget-object p3, p0, Lcom/android/camera/ui/SettingMutualContainer;->TAG:Ljava/lang/String;

    const-string v0, "containerPool == null"

    invoke-static {p3, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 48
    new-instance p3, Lcom/android/camera/ui/MutualContainerStruct;

    invoke-direct {p3}, Lcom/android/camera/ui/MutualContainerStruct;-><init>()V

    iput-object p3, p0, Lcom/android/camera/ui/SettingMutualContainer;->settingStruct:Lcom/android/camera/ui/MutualContainerStruct;

    .line 49
    invoke-virtual {p3, p1, p2, p4}, Lcom/android/camera/ui/MutualContainerStruct;->add(ILcom/android/camera/ListPreference;Ljava/lang/String;)V

    return-void

    .line 52
    :cond_0
    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 53
    iget-object v0, p0, Lcom/android/camera/ui/SettingMutualContainer;->containerPool:Ljava/util/Map;

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/camera/ui/MutualContainerStruct;

    iput-object v0, p0, Lcom/android/camera/ui/SettingMutualContainer;->settingStructMutual:Lcom/android/camera/ui/MutualContainerStruct;

    .line 54
    invoke-virtual {v0, p1, p2, p4}, Lcom/android/camera/ui/MutualContainerStruct;->add(ILcom/android/camera/ListPreference;Ljava/lang/String;)V

    .line 55
    iget-object p1, p0, Lcom/android/camera/ui/SettingMutualContainer;->containerPool:Ljava/util/Map;

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    iget-object p4, p0, Lcom/android/camera/ui/SettingMutualContainer;->settingStructMutual:Lcom/android/camera/ui/MutualContainerStruct;

    invoke-interface {p1, p2, p4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 56
    iget-object p1, p0, Lcom/android/camera/ui/SettingMutualContainer;->TAG:Ljava/lang/String;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p4, "Add to container row = "

    invoke-virtual {p2, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p3, ";settingStructMutual len"

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p3, p0, Lcom/android/camera/ui/SettingMutualContainer;->settingStructMutual:Lcom/android/camera/ui/MutualContainerStruct;

    invoke-virtual {p3}, Lcom/android/camera/ui/MutualContainerStruct;->getCurrentPref()Ljava/util/ArrayList;

    move-result-object p3

    invoke-virtual {p3}, Ljava/util/ArrayList;->size()I

    move-result p3

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    .line 58
    :cond_1
    new-instance p3, Lcom/android/camera/ui/MutualContainerStruct;

    invoke-direct {p3}, Lcom/android/camera/ui/MutualContainerStruct;-><init>()V

    iput-object p3, p0, Lcom/android/camera/ui/SettingMutualContainer;->settingStruct:Lcom/android/camera/ui/MutualContainerStruct;

    .line 59
    invoke-virtual {p3, p1, p2, p4}, Lcom/android/camera/ui/MutualContainerStruct;->add(ILcom/android/camera/ListPreference;Ljava/lang/String;)V

    .line 61
    :goto_0
    invoke-direct {p0}, Lcom/android/camera/ui/SettingMutualContainer;->printStruct()V

    return-void
.end method

.method public addToOneItem(ILcom/android/camera/ListPreference;)V
    .locals 1

    .line 64
    new-instance v0, Lcom/android/camera/ui/MutualContainerStruct;

    invoke-direct {v0}, Lcom/android/camera/ui/MutualContainerStruct;-><init>()V

    iput-object v0, p0, Lcom/android/camera/ui/SettingMutualContainer;->settingStruct:Lcom/android/camera/ui/MutualContainerStruct;

    .line 65
    invoke-virtual {v0, p1, p2}, Lcom/android/camera/ui/MutualContainerStruct;->add(ILcom/android/camera/ListPreference;)V

    .line 66
    invoke-direct {p0}, Lcom/android/camera/ui/SettingMutualContainer;->printStruct()V

    return-void
.end method

.method public getSettingStruct(I)Lcom/android/camera/ui/MutualContainerStruct;
    .locals 2

    .line 69
    iget-object v0, p0, Lcom/android/camera/ui/SettingMutualContainer;->containerPool:Ljava/util/Map;

    if-nez v0, :cond_0

    .line 70
    iget-object p1, p0, Lcom/android/camera/ui/SettingMutualContainer;->TAG:Ljava/lang/String;

    const-string v0, "getSettingStruct containerPool == null"

    invoke-static {p1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 71
    iget-object p0, p0, Lcom/android/camera/ui/SettingMutualContainer;->settingStruct:Lcom/android/camera/ui/MutualContainerStruct;

    return-object p0

    .line 73
    :cond_0
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 74
    iget-object v0, p0, Lcom/android/camera/ui/SettingMutualContainer;->containerPool:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/android/camera/ui/MutualContainerStruct;

    iput-object p1, p0, Lcom/android/camera/ui/SettingMutualContainer;->settingStruct:Lcom/android/camera/ui/MutualContainerStruct;

    .line 76
    :cond_1
    iget-object p0, p0, Lcom/android/camera/ui/SettingMutualContainer;->settingStruct:Lcom/android/camera/ui/MutualContainerStruct;

    return-object p0
.end method

.method public unInit()V
    .locals 1

    .line 82
    iget-object v0, p0, Lcom/android/camera/ui/SettingMutualContainer;->containerPool:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 83
    iget-object p0, p0, Lcom/android/camera/ui/SettingMutualContainer;->settingStruct:Lcom/android/camera/ui/MutualContainerStruct;

    invoke-virtual {p0}, Lcom/android/camera/ui/MutualContainerStruct;->clear()V

    return-void
.end method
