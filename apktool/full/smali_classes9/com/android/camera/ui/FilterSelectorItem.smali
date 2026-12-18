.class public Lcom/android/camera/ui/FilterSelectorItem;
.super Ljava/lang/Object;
.source "FilterSelectorItem.java"


# instance fields
.field public filterModelFile:Ljava/lang/String;

.field public filterName:Ljava/lang/String;

.field public filterNvsEffect:Lcom/meicam/effect/sdk/NvsEffect;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 14
    iput-object p1, p0, Lcom/android/camera/ui/FilterSelectorItem;->filterName:Ljava/lang/String;

    .line 15
    iput-object p2, p0, Lcom/android/camera/ui/FilterSelectorItem;->filterModelFile:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public setFilterNvsEffect(Lcom/meicam/effect/sdk/NvsEffect;)V
    .locals 0

    .line 18
    iput-object p1, p0, Lcom/android/camera/ui/FilterSelectorItem;->filterNvsEffect:Lcom/meicam/effect/sdk/NvsEffect;

    return-void
.end method
