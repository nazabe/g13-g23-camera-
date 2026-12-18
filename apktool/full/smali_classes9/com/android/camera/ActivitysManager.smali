.class public Lcom/android/camera/ActivitysManager;
.super Ljava/lang/Object;
.source "ActivitysManager.java"


# static fields
.field private static mAM:Lcom/android/camera/ActivitysManager;

.field private static mActivityHashMap:Ljava/util/concurrent/ConcurrentHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ConcurrentHashMap<",
            "Landroid/app/Activity;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private static object:Ljava/lang/Object;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 12
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/android/camera/ActivitysManager;->object:Ljava/lang/Object;

    .line 13
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    sput-object v0, Lcom/android/camera/ActivitysManager;->mActivityHashMap:Ljava/util/concurrent/ConcurrentHashMap;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getInstance()Lcom/android/camera/ActivitysManager;
    .locals 2

    .line 20
    sget-object v0, Lcom/android/camera/ActivitysManager;->mAM:Lcom/android/camera/ActivitysManager;

    if-nez v0, :cond_1

    .line 21
    sget-object v0, Lcom/android/camera/ActivitysManager;->object:Ljava/lang/Object;

    monitor-enter v0

    .line 22
    :try_start_0
    sget-object v1, Lcom/android/camera/ActivitysManager;->mAM:Lcom/android/camera/ActivitysManager;

    if-nez v1, :cond_0

    .line 23
    new-instance v1, Lcom/android/camera/ActivitysManager;

    invoke-direct {v1}, Lcom/android/camera/ActivitysManager;-><init>()V

    sput-object v1, Lcom/android/camera/ActivitysManager;->mAM:Lcom/android/camera/ActivitysManager;

    .line 24
    :cond_0
    monitor-exit v0

    goto :goto_0

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1

    .line 26
    :cond_1
    :goto_0
    sget-object v0, Lcom/android/camera/ActivitysManager;->mAM:Lcom/android/camera/ActivitysManager;

    return-object v0
.end method


# virtual methods
.method public addActivity(ILandroid/app/Activity;)V
    .locals 0

    .line 30
    sget-object p0, Lcom/android/camera/ActivitysManager;->mActivityHashMap:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p0, p2, p1}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public clearActivitys()V
    .locals 0

    .line 47
    sget-object p0, Lcom/android/camera/ActivitysManager;->mActivityHashMap:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {p0}, Ljava/util/concurrent/ConcurrentHashMap;->clear()V

    return-void
.end method

.method public getActivitys()Ljava/util/List;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Landroid/app/Activity;",
            ">;"
        }
    .end annotation

    .line 55
    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    .line 56
    sget-object v0, Lcom/android/camera/ActivitysManager;->mActivityHashMap:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v0}, Ljava/util/concurrent/ConcurrentHashMap;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    .line 57
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 58
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/app/Activity;

    invoke-virtual {p0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_0
    return-object p0
.end method

.method public getIndex(Landroid/app/Activity;)I
    .locals 0

    .line 40
    invoke-virtual {p0, p1}, Lcom/android/camera/ActivitysManager;->hasActivity(Landroid/app/Activity;)Z

    move-result p0

    if-eqz p0, :cond_0

    .line 41
    sget-object p0, Lcom/android/camera/ActivitysManager;->mActivityHashMap:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {p0, p1}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    return p0

    :cond_0
    const/4 p0, -0x1

    return p0
.end method

.method public getSize()I
    .locals 0

    .line 51
    sget-object p0, Lcom/android/camera/ActivitysManager;->mActivityHashMap:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {p0}, Ljava/util/concurrent/ConcurrentHashMap;->keySet()Ljava/util/Set;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Set;->size()I

    move-result p0

    return p0
.end method

.method public hasActivity(Landroid/app/Activity;)Z
    .locals 0

    .line 64
    sget-object p0, Lcom/android/camera/ActivitysManager;->mActivityHashMap:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {p0, p1}, Ljava/util/concurrent/ConcurrentHashMap;->containsKey(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public hasIndex(I)Z
    .locals 0

    .line 68
    sget-object p0, Lcom/android/camera/ActivitysManager;->mActivityHashMap:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/util/concurrent/ConcurrentHashMap;->contains(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public removeActivity(Landroid/app/Activity;)V
    .locals 0

    .line 34
    invoke-virtual {p0, p1}, Lcom/android/camera/ActivitysManager;->hasActivity(Landroid/app/Activity;)Z

    move-result p0

    if-eqz p0, :cond_0

    .line 35
    sget-object p0, Lcom/android/camera/ActivitysManager;->mActivityHashMap:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {p0, p1}, Ljava/util/concurrent/ConcurrentHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_0
    return-void
.end method
