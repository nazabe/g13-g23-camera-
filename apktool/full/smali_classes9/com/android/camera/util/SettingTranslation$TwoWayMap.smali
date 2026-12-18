.class Lcom/android/camera/util/SettingTranslation$TwoWayMap;
.super Ljava/lang/Object;
.source "SettingTranslation.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/camera/util/SettingTranslation;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "TwoWayMap"
.end annotation


# instance fields
.field private intToStr:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private strToInt:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method private constructor <init>()V
    .locals 1

    .line 113
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 114
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/android/camera/util/SettingTranslation$TwoWayMap;->strToInt:Ljava/util/Map;

    .line 115
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/android/camera/util/SettingTranslation$TwoWayMap;->intToStr:Ljava/util/Map;

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/camera/util/SettingTranslation$1;)V
    .locals 0

    .line 113
    invoke-direct {p0}, Lcom/android/camera/util/SettingTranslation$TwoWayMap;-><init>()V

    return-void
.end method


# virtual methods
.method public get(Ljava/lang/String;)I
    .locals 0

    .line 123
    iget-object p0, p0, Lcom/android/camera/util/SettingTranslation$TwoWayMap;->strToInt:Ljava/util/Map;

    invoke-interface {p0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    if-eqz p0, :cond_0

    .line 124
    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    return p0

    :cond_0
    const/4 p0, -0x1

    return p0
.end method

.method public get(I)Ljava/lang/String;
    .locals 0

    .line 129
    iget-object p0, p0, Lcom/android/camera/util/SettingTranslation$TwoWayMap;->intToStr:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {p0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    return-object p0
.end method

.method public put(Ljava/lang/String;I)V
    .locals 2

    .line 118
    iget-object v0, p0, Lcom/android/camera/util/SettingTranslation$TwoWayMap;->strToInt:Ljava/util/Map;

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, p1, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 119
    iget-object p0, p0, Lcom/android/camera/util/SettingTranslation$TwoWayMap;->intToStr:Ljava/util/Map;

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-interface {p0, p2, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method
