.class public final Lcom/android/camera/ui/Settings;
.super Ljava/lang/Object;
.source "Settings.java"


# instance fields
.field private clickable:Z

.field private currentPreference:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/android/camera/ListPreference;",
            ">;"
        }
    .end annotation
.end field

.field private currentPreferenceIndex:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private defaultValueList:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private imageId:I

.field private isThisSettingContinued:I

.field private listSequenceIn:I

.field private mutual:Z

.field private setting:[Ljava/lang/String;

.field private setting1_enable:Z

.field private setting2_enable:Z

.field private setting3_enable:Z

.field private setting4_enable:Z

.field private settingListLen:I


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x4

    new-array v0, v0, [Ljava/lang/String;

    .line 15
    iput-object v0, p0, Lcom/android/camera/ui/Settings;->setting:[Ljava/lang/String;

    const/4 v0, 0x1

    .line 25
    iput-boolean v0, p0, Lcom/android/camera/ui/Settings;->clickable:Z

    const/4 v0, 0x0

    .line 27
    iput v0, p0, Lcom/android/camera/ui/Settings;->settingListLen:I

    return-void
.end method


# virtual methods
.method public getClickable()Z
    .locals 0

    .line 93
    iget-boolean p0, p0, Lcom/android/camera/ui/Settings;->clickable:Z

    return p0
.end method

.method public getCurrentPreference()Ljava/util/ArrayList;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/ArrayList<",
            "Lcom/android/camera/ListPreference;",
            ">;"
        }
    .end annotation

    .line 82
    iget-object p0, p0, Lcom/android/camera/ui/Settings;->currentPreference:Ljava/util/ArrayList;

    return-object p0
.end method

.method public getImageId()I
    .locals 0

    .line 41
    iget p0, p0, Lcom/android/camera/ui/Settings;->imageId:I

    return p0
.end method

.method public getIsRemoved()I
    .locals 0

    .line 35
    iget p0, p0, Lcom/android/camera/ui/Settings;->isThisSettingContinued:I

    return p0
.end method

.method public getListSequence()I
    .locals 0

    .line 29
    iget p0, p0, Lcom/android/camera/ui/Settings;->listSequenceIn:I

    return p0
.end method

.method public getMutual()Z
    .locals 0

    .line 86
    iget-boolean p0, p0, Lcom/android/camera/ui/Settings;->mutual:Z

    return p0
.end method

.method public getPreferenceDefault()Ljava/util/ArrayList;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 76
    iget-object p0, p0, Lcom/android/camera/ui/Settings;->defaultValueList:Ljava/util/ArrayList;

    return-object p0
.end method

.method public getPreferenceIndex()Ljava/util/ArrayList;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 69
    iget-object p0, p0, Lcom/android/camera/ui/Settings;->currentPreferenceIndex:Ljava/util/ArrayList;

    return-object p0
.end method

.method public getSetting(I)Ljava/lang/String;
    .locals 0

    .line 53
    iget-object p0, p0, Lcom/android/camera/ui/Settings;->setting:[Ljava/lang/String;

    aget-object p0, p0, p1

    return-object p0
.end method

.method public getValidTextViewNum()I
    .locals 3

    const/4 v0, 0x0

    :goto_0
    const/4 v1, 0x4

    if-ge v0, v1, :cond_1

    .line 58
    iget-object v1, p0, Lcom/android/camera/ui/Settings;->setting:[Ljava/lang/String;

    aget-object v1, v1, v0

    const-string v2, ""

    if-eq v1, v2, :cond_2

    if-nez v1, :cond_0

    goto :goto_1

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    move v0, v1

    :cond_2
    :goto_1
    return v0
.end method

.method public setClickable(Z)V
    .locals 0

    .line 97
    iput-boolean p1, p0, Lcom/android/camera/ui/Settings;->clickable:Z

    return-void
.end method

.method public setCurrentPreference(Ljava/util/ArrayList;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Lcom/android/camera/ListPreference;",
            ">;)V"
        }
    .end annotation

    .line 79
    iput-object p1, p0, Lcom/android/camera/ui/Settings;->currentPreference:Ljava/util/ArrayList;

    return-void
.end method

.method public setImageId(I)V
    .locals 0

    .line 44
    iput p1, p0, Lcom/android/camera/ui/Settings;->imageId:I

    return-void
.end method

.method public setIsRemoved(I)V
    .locals 0

    .line 38
    iput p1, p0, Lcom/android/camera/ui/Settings;->isThisSettingContinued:I

    return-void
.end method

.method public setListSequence(I)V
    .locals 0

    .line 32
    iput p1, p0, Lcom/android/camera/ui/Settings;->listSequenceIn:I

    return-void
.end method

.method public setMutual(Z)V
    .locals 0

    .line 90
    iput-boolean p1, p0, Lcom/android/camera/ui/Settings;->mutual:Z

    return-void
.end method

.method public setPreferenceDefault(Ljava/util/ArrayList;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 72
    iput-object p1, p0, Lcom/android/camera/ui/Settings;->defaultValueList:Ljava/util/ArrayList;

    return-void
.end method

.method public setPreferenceIndex(Ljava/util/ArrayList;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 66
    iput-object p1, p0, Lcom/android/camera/ui/Settings;->currentPreferenceIndex:Ljava/util/ArrayList;

    return-void
.end method

.method public setSetting([Ljava/lang/String;)V
    .locals 2

    .line 47
    iget-object p0, p0, Lcom/android/camera/ui/Settings;->setting:[Ljava/lang/String;

    const/4 v0, 0x0

    aget-object v1, p1, v0

    aput-object v1, p0, v0

    const/4 v0, 0x1

    .line 48
    aget-object v1, p1, v0

    aput-object v1, p0, v0

    const/4 v0, 0x2

    .line 49
    aget-object v1, p1, v0

    aput-object v1, p0, v0

    const/4 v0, 0x3

    .line 50
    aget-object p1, p1, v0

    aput-object p1, p0, v0

    return-void
.end method
