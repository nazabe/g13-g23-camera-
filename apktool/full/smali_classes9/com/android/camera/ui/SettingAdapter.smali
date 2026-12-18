.class public Lcom/android/camera/ui/SettingAdapter;
.super Landroid/widget/BaseAdapter;
.source "SettingAdapter.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/camera/ui/SettingAdapter$Listener;,
        Lcom/android/camera/ui/SettingAdapter$ViewHolder;,
        Lcom/android/camera/ui/SettingAdapter$SettingListener;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "CAM_SettingAdapter"

.field private static final VALID_COLUE_NUBER_ONE:I = 0x1

.field private static final VALID_COLUE_NUBER_THREE:I = 0x3

.field private static final VALID_COLUE_NUBER_TWO:I = 0x2


# instance fields
.field private aBoolean:Z

.field private mContext:Landroid/content/Context;

.field private mListener:Lcom/android/camera/ui/SettingAdapter$Listener;

.field private mPreference:Lcom/android/camera/ListPreference;

.field mapArray:[Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "[",
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field mapArrayClickable:[Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "[",
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field private refreshFlag:Z

.field private settingsData:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/android/camera/ui/Settings;",
            ">;"
        }
    .end annotation
.end field

.field public viewHolder:Lcom/android/camera/ui/SettingAdapter$ViewHolder;


# direct methods
.method public constructor <init>(Ljava/util/List;Landroid/content/Context;)V
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/android/camera/ui/Settings;",
            ">;",
            "Landroid/content/Context;",
            ")V"
        }
    .end annotation

    .line 47
    invoke-direct {p0}, Landroid/widget/BaseAdapter;-><init>()V

    const/4 v0, 0x1

    .line 43
    iput-boolean v0, p0, Lcom/android/camera/ui/SettingAdapter;->refreshFlag:Z

    const/4 v1, 0x0

    .line 44
    iput-boolean v1, p0, Lcom/android/camera/ui/SettingAdapter;->aBoolean:Z

    const/4 v2, 0x4

    new-array v3, v2, [Ljava/util/Map;

    .line 45
    iput-object v3, p0, Lcom/android/camera/ui/SettingAdapter;->mapArray:[Ljava/util/Map;

    new-array v3, v2, [Ljava/util/Map;

    .line 46
    iput-object v3, p0, Lcom/android/camera/ui/SettingAdapter;->mapArrayClickable:[Ljava/util/Map;

    .line 48
    iput-object p1, p0, Lcom/android/camera/ui/SettingAdapter;->settingsData:Ljava/util/List;

    .line 49
    iput-object p2, p0, Lcom/android/camera/ui/SettingAdapter;->mContext:Landroid/content/Context;

    .line 50
    new-instance p2, Lcom/android/camera/ui/SettingAdapter$ViewHolder;

    invoke-direct {p2, p0}, Lcom/android/camera/ui/SettingAdapter$ViewHolder;-><init>(Lcom/android/camera/ui/SettingAdapter;)V

    iput-object p2, p0, Lcom/android/camera/ui/SettingAdapter;->viewHolder:Lcom/android/camera/ui/SettingAdapter$ViewHolder;

    .line 51
    iget-object p2, p0, Lcom/android/camera/ui/SettingAdapter;->mapArray:[Ljava/util/Map;

    new-instance v3, Ljava/util/HashMap;

    invoke-direct {v3}, Ljava/util/HashMap;-><init>()V

    aput-object v3, p2, v1

    .line 52
    iget-object p2, p0, Lcom/android/camera/ui/SettingAdapter;->mapArray:[Ljava/util/Map;

    new-instance v3, Ljava/util/HashMap;

    invoke-direct {v3}, Ljava/util/HashMap;-><init>()V

    aput-object v3, p2, v0

    .line 53
    iget-object p2, p0, Lcom/android/camera/ui/SettingAdapter;->mapArray:[Ljava/util/Map;

    new-instance v3, Ljava/util/HashMap;

    invoke-direct {v3}, Ljava/util/HashMap;-><init>()V

    const/4 v4, 0x2

    aput-object v3, p2, v4

    .line 54
    iget-object p2, p0, Lcom/android/camera/ui/SettingAdapter;->mapArray:[Ljava/util/Map;

    new-instance v3, Ljava/util/HashMap;

    invoke-direct {v3}, Ljava/util/HashMap;-><init>()V

    const/4 v5, 0x3

    aput-object v3, p2, v5

    .line 55
    iget-object p2, p0, Lcom/android/camera/ui/SettingAdapter;->mapArrayClickable:[Ljava/util/Map;

    new-instance v3, Ljava/util/HashMap;

    invoke-direct {v3}, Ljava/util/HashMap;-><init>()V

    aput-object v3, p2, v1

    .line 56
    iget-object p2, p0, Lcom/android/camera/ui/SettingAdapter;->mapArrayClickable:[Ljava/util/Map;

    new-instance v3, Ljava/util/HashMap;

    invoke-direct {v3}, Ljava/util/HashMap;-><init>()V

    aput-object v3, p2, v0

    .line 57
    iget-object p2, p0, Lcom/android/camera/ui/SettingAdapter;->mapArrayClickable:[Ljava/util/Map;

    new-instance v3, Ljava/util/HashMap;

    invoke-direct {v3}, Ljava/util/HashMap;-><init>()V

    aput-object v3, p2, v4

    .line 58
    iget-object p2, p0, Lcom/android/camera/ui/SettingAdapter;->mapArrayClickable:[Ljava/util/Map;

    new-instance v3, Ljava/util/HashMap;

    invoke-direct {v3}, Ljava/util/HashMap;-><init>()V

    aput-object v3, p2, v5

    move p2, v1

    .line 59
    :goto_0
    invoke-virtual {p0}, Lcom/android/camera/ui/SettingAdapter;->getCount()I

    move-result v3

    if-ge p2, v3, :cond_0

    .line 60
    iget-object v3, p0, Lcom/android/camera/ui/SettingAdapter;->mapArray:[Ljava/util/Map;

    aget-object v3, v3, v1

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    sget-object v7, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-interface {v3, v6, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 61
    iget-object v3, p0, Lcom/android/camera/ui/SettingAdapter;->mapArray:[Ljava/util/Map;

    aget-object v3, v3, v0

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-interface {v3, v6, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 62
    iget-object v3, p0, Lcom/android/camera/ui/SettingAdapter;->mapArray:[Ljava/util/Map;

    aget-object v3, v3, v4

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-interface {v3, v6, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 63
    iget-object v3, p0, Lcom/android/camera/ui/SettingAdapter;->mapArray:[Ljava/util/Map;

    aget-object v3, v3, v5

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-interface {v3, v6, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 64
    iget-object v3, p0, Lcom/android/camera/ui/SettingAdapter;->mapArrayClickable:[Ljava/util/Map;

    aget-object v3, v3, v1

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    sget-object v7, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-interface {v3, v6, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 65
    iget-object v3, p0, Lcom/android/camera/ui/SettingAdapter;->mapArrayClickable:[Ljava/util/Map;

    aget-object v3, v3, v0

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-interface {v3, v6, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 66
    iget-object v3, p0, Lcom/android/camera/ui/SettingAdapter;->mapArrayClickable:[Ljava/util/Map;

    aget-object v3, v3, v4

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-interface {v3, v6, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 67
    iget-object v3, p0, Lcom/android/camera/ui/SettingAdapter;->mapArrayClickable:[Ljava/util/Map;

    aget-object v3, v3, v5

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-interface {v3, v6, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 p2, p2, 0x1

    goto :goto_0

    :cond_0
    move p2, v1

    .line 69
    :goto_1
    invoke-virtual {p0}, Lcom/android/camera/ui/SettingAdapter;->getCount()I

    move-result v3

    if-ge p2, v3, :cond_5

    .line 72
    invoke-interface {p1, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/camera/ui/Settings;

    invoke-virtual {v3}, Lcom/android/camera/ui/Settings;->getClickable()Z

    move-result v3

    if-nez v3, :cond_1

    move v3, v1

    :goto_2
    if-ge v3, v2, :cond_1

    const-string v4, "CAM_SettingAdapter"

    const-string v5, "SettingAdapter=======>>huihua"

    .line 74
    invoke-static {v4, v5}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 75
    iget-object v4, p0, Lcom/android/camera/ui/SettingAdapter;->mapArrayClickable:[Ljava/util/Map;

    aget-object v4, v4, v3

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    sget-object v6, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-interface {v4, v5, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v3, v3, 0x1

    goto :goto_2

    .line 78
    :cond_1
    invoke-interface {p1, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/camera/ui/Settings;

    invoke-virtual {v3}, Lcom/android/camera/ui/Settings;->getMutual()Z

    move-result v3

    if-eqz v3, :cond_3

    move v3, v1

    .line 79
    :goto_3
    invoke-interface {p1, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/android/camera/ui/Settings;

    invoke-virtual {v4}, Lcom/android/camera/ui/Settings;->getPreferenceDefault()Ljava/util/ArrayList;

    move-result-object v4

    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v4

    if-ge v3, v4, :cond_4

    .line 81
    invoke-interface {p1, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/android/camera/ui/Settings;

    invoke-virtual {v4}, Lcom/android/camera/ui/Settings;->getPreferenceDefault()Ljava/util/ArrayList;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-static {v4}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v4

    if-ne v4, v0, :cond_2

    .line 82
    iget-object v4, p0, Lcom/android/camera/ui/SettingAdapter;->mapArray:[Ljava/util/Map;

    aget-object v4, v4, v3

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    sget-object v6, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-interface {v4, v5, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_4

    .line 85
    :cond_2
    iget-object v4, p0, Lcom/android/camera/ui/SettingAdapter;->mapArray:[Ljava/util/Map;

    aget-object v4, v4, v3

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    sget-object v6, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-interface {v4, v5, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :goto_4
    add-int/lit8 v3, v3, 0x1

    goto :goto_3

    .line 90
    :cond_3
    invoke-interface {p1, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/camera/ui/Settings;

    invoke-virtual {v3}, Lcom/android/camera/ui/Settings;->getPreferenceDefault()Ljava/util/ArrayList;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-static {v3}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v3

    .line 91
    iget-object v4, p0, Lcom/android/camera/ui/SettingAdapter;->mapArray:[Ljava/util/Map;

    aget-object v3, v4, v3

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    sget-object v5, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-interface {v3, v4, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_4
    add-int/lit8 p2, p2, 0x1

    goto/16 :goto_1

    :cond_5
    return-void
.end method

.method static synthetic access$000(Lcom/android/camera/ui/SettingAdapter;)Landroid/content/Context;
    .locals 0

    .line 33
    iget-object p0, p0, Lcom/android/camera/ui/SettingAdapter;->mContext:Landroid/content/Context;

    return-object p0
.end method

.method static synthetic access$102(Lcom/android/camera/ui/SettingAdapter;Z)Z
    .locals 0

    .line 33
    iput-boolean p1, p0, Lcom/android/camera/ui/SettingAdapter;->refreshFlag:Z

    return p1
.end method

.method static synthetic access$200(Lcom/android/camera/ui/SettingAdapter;Landroid/view/View;)I
    .locals 0

    .line 33
    invoke-direct {p0, p1}, Lcom/android/camera/ui/SettingAdapter;->getCurrenColNum(Landroid/view/View;)I

    move-result p0

    return p0
.end method

.method static synthetic access$300(Lcom/android/camera/ui/SettingAdapter;)Ljava/util/List;
    .locals 0

    .line 33
    iget-object p0, p0, Lcom/android/camera/ui/SettingAdapter;->settingsData:Ljava/util/List;

    return-object p0
.end method

.method static synthetic access$400(Lcom/android/camera/ui/SettingAdapter;)Lcom/android/camera/ListPreference;
    .locals 0

    .line 33
    iget-object p0, p0, Lcom/android/camera/ui/SettingAdapter;->mPreference:Lcom/android/camera/ListPreference;

    return-object p0
.end method

.method static synthetic access$402(Lcom/android/camera/ui/SettingAdapter;Lcom/android/camera/ListPreference;)Lcom/android/camera/ListPreference;
    .locals 0

    .line 33
    iput-object p1, p0, Lcom/android/camera/ui/SettingAdapter;->mPreference:Lcom/android/camera/ListPreference;

    return-object p1
.end method

.method static synthetic access$500(Lcom/android/camera/ui/SettingAdapter;)Lcom/android/camera/ui/SettingAdapter$Listener;
    .locals 0

    .line 33
    iget-object p0, p0, Lcom/android/camera/ui/SettingAdapter;->mListener:Lcom/android/camera/ui/SettingAdapter$Listener;

    return-object p0
.end method

.method private getCurrenColNum(Landroid/view/View;)I
    .locals 0

    .line 280
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result p0

    const/4 p1, 0x0

    packed-switch p0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    const/4 p1, 0x3

    goto :goto_0

    :pswitch_1
    const/4 p1, 0x2

    goto :goto_0

    :pswitch_2
    const/4 p1, 0x1

    :goto_0
    :pswitch_3
    return p1

    nop

    :pswitch_data_0
    .packed-switch 0x7f0902f7
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private refresh(I)V
    .locals 4

    const/4 v0, 0x0

    move v1, v0

    :goto_0
    const/4 v2, 0x4

    if-ge v1, v2, :cond_2

    .line 221
    iget-object v2, p0, Lcom/android/camera/ui/SettingAdapter;->mapArray:[Ljava/util/Map;

    aget-object v2, v2, v1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Boolean;

    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 222
    iget-object v2, p0, Lcom/android/camera/ui/SettingAdapter;->viewHolder:Lcom/android/camera/ui/SettingAdapter$ViewHolder;

    iget-object v2, v2, Lcom/android/camera/ui/SettingAdapter$ViewHolder;->settingText:[Landroid/widget/TextView;

    aget-object v2, v2, v1

    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setSelected(Z)V

    goto :goto_1

    .line 225
    :cond_0
    iget-object v2, p0, Lcom/android/camera/ui/SettingAdapter;->viewHolder:Lcom/android/camera/ui/SettingAdapter$ViewHolder;

    iget-object v2, v2, Lcom/android/camera/ui/SettingAdapter$ViewHolder;->settingText:[Landroid/widget/TextView;

    aget-object v2, v2, v1

    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setSelected(Z)V

    .line 227
    :goto_1
    iget-object v2, p0, Lcom/android/camera/ui/SettingAdapter;->mapArrayClickable:[Ljava/util/Map;

    aget-object v2, v2, v1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Boolean;

    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    if-nez v2, :cond_1

    .line 228
    iget-object v2, p0, Lcom/android/camera/ui/SettingAdapter;->viewHolder:Lcom/android/camera/ui/SettingAdapter$ViewHolder;

    iget-object v2, v2, Lcom/android/camera/ui/SettingAdapter$ViewHolder;->settingText:[Landroid/widget/TextView;

    aget-object v2, v2, v1

    const-string v3, "#99DDDDDD"

    invoke-static {v3}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 229
    iget-object v2, p0, Lcom/android/camera/ui/SettingAdapter;->viewHolder:Lcom/android/camera/ui/SettingAdapter$ViewHolder;

    iget-object v2, v2, Lcom/android/camera/ui/SettingAdapter$ViewHolder;->settingText:[Landroid/widget/TextView;

    aget-object v2, v2, v1

    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setClickable(Z)V

    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_2
    return-void
.end method


# virtual methods
.method public getCount()I
    .locals 0

    .line 106
    iget-object p0, p0, Lcom/android/camera/ui/SettingAdapter;->settingsData:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result p0

    return p0
.end method

.method public getItem(I)Ljava/lang/Object;
    .locals 0

    .line 0
    const/4 p0, 0x0

    return-object p0
.end method

.method public getItemId(I)J
    .locals 0

    .line 0
    int-to-long p0, p1

    return-wide p0
.end method

.method public getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 18

    move-object/from16 v0, p0

    move/from16 v1, p1

    move-object/from16 v2, p3

    .line 130
    new-instance v3, Lcom/android/camera/ui/SettingAdapter$SettingListener;

    invoke-direct {v3, v0, v1}, Lcom/android/camera/ui/SettingAdapter$SettingListener;-><init>(Lcom/android/camera/ui/SettingAdapter;I)V

    if-nez p2, :cond_9

    .line 133
    iget-object v4, v0, Lcom/android/camera/ui/SettingAdapter;->mContext:Landroid/content/Context;

    check-cast v4, Lcom/android/camera/CameraActivity;

    invoke-virtual {v4}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result v4

    const/16 v5, 0x1e

    const/4 v6, 0x0

    if-lt v4, v5, :cond_0

    .line 134
    iget-object v4, v0, Lcom/android/camera/ui/SettingAdapter;->mContext:Landroid/content/Context;

    invoke-static {v4}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v4

    const v5, 0x7f0c0069

    invoke-virtual {v4, v5, v2, v6}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v2

    goto :goto_0

    .line 136
    :cond_0
    iget-object v4, v0, Lcom/android/camera/ui/SettingAdapter;->mContext:Landroid/content/Context;

    invoke-static {v4}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v4

    const v5, 0x7f0c0068

    invoke-virtual {v4, v5, v2, v6}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v2

    .line 138
    :goto_0
    iget-object v4, v0, Lcom/android/camera/ui/SettingAdapter;->viewHolder:Lcom/android/camera/ui/SettingAdapter$ViewHolder;

    const v5, 0x7f0902fc

    invoke-virtual {v2, v5}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v7

    check-cast v7, Landroid/widget/ImageView;

    iput-object v7, v4, Lcom/android/camera/ui/SettingAdapter$ViewHolder;->settingImage:Landroid/widget/ImageView;

    .line 139
    iget-object v4, v0, Lcom/android/camera/ui/SettingAdapter;->viewHolder:Lcom/android/camera/ui/SettingAdapter$ViewHolder;

    iget-object v4, v4, Lcom/android/camera/ui/SettingAdapter$ViewHolder;->settingText:[Landroid/widget/TextView;

    const v7, 0x7f0902f7

    invoke-virtual {v2, v7}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v8

    check-cast v8, Landroid/widget/TextView;

    aput-object v8, v4, v6

    .line 140
    iget-object v4, v0, Lcom/android/camera/ui/SettingAdapter;->viewHolder:Lcom/android/camera/ui/SettingAdapter$ViewHolder;

    iget-object v4, v4, Lcom/android/camera/ui/SettingAdapter$ViewHolder;->settingText:[Landroid/widget/TextView;

    const v8, 0x7f0902f8

    invoke-virtual {v2, v8}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v9

    check-cast v9, Landroid/widget/TextView;

    const/4 v10, 0x1

    aput-object v9, v4, v10

    .line 141
    iget-object v4, v0, Lcom/android/camera/ui/SettingAdapter;->viewHolder:Lcom/android/camera/ui/SettingAdapter$ViewHolder;

    iget-object v4, v4, Lcom/android/camera/ui/SettingAdapter$ViewHolder;->settingText:[Landroid/widget/TextView;

    const v9, 0x7f0902f9

    invoke-virtual {v2, v9}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v11

    check-cast v11, Landroid/widget/TextView;

    const/4 v12, 0x2

    aput-object v11, v4, v12

    .line 142
    iget-object v4, v0, Lcom/android/camera/ui/SettingAdapter;->viewHolder:Lcom/android/camera/ui/SettingAdapter$ViewHolder;

    iget-object v4, v4, Lcom/android/camera/ui/SettingAdapter$ViewHolder;->settingText:[Landroid/widget/TextView;

    const v11, 0x7f0902fa

    invoke-virtual {v2, v11}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v13

    check-cast v13, Landroid/widget/TextView;

    const/4 v14, 0x3

    aput-object v13, v4, v14

    .line 143
    iget-object v4, v0, Lcom/android/camera/ui/SettingAdapter;->settingsData:Ljava/util/List;

    invoke-interface {v4, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/android/camera/ui/Settings;

    invoke-virtual {v4}, Lcom/android/camera/ui/Settings;->getValidTextViewNum()I

    move-result v4

    const/high16 v9, 0x41a80000    # 21.0f

    const/4 v12, -0x1

    if-ne v4, v10, :cond_2

    .line 145
    invoke-virtual {v2, v11}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v11

    check-cast v11, Landroid/widget/TextView;

    .line 148
    invoke-static {}, Lcom/android/camera/util/CameraUtil;->isLanguageRtl()Z

    move-result v17

    if-eqz v17, :cond_1

    const v17, 0x3f333333    # 0.7f

    move/from16 v13, v17

    const/high16 v10, 0x40200000    # 2.5f

    goto :goto_1

    :cond_1
    const/high16 v16, 0x41600000    # 14.0f

    const v17, 0x40033333    # 2.05f

    move/from16 v10, v16

    move/from16 v13, v17

    .line 152
    :goto_1
    new-instance v15, Landroid/widget/LinearLayout$LayoutParams;

    iget-object v8, v0, Lcom/android/camera/ui/SettingAdapter;->mContext:Landroid/content/Context;

    const/high16 v5, 0x41f00000    # 30.0f

    invoke-static {v8, v5}, Lcom/android/camera/util/CameraUtil;->dip2px(Landroid/content/Context;F)I

    move-result v5

    invoke-direct {v15, v5, v12, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 153
    iget-object v5, v0, Lcom/android/camera/ui/SettingAdapter;->mContext:Landroid/content/Context;

    invoke-static {v5, v9}, Lcom/android/camera/util/CameraUtil;->dip2px(Landroid/content/Context;F)I

    move-result v5

    invoke-virtual {v15, v6, v6, v5, v6}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 154
    invoke-virtual {v11, v15}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 155
    iget-object v5, v0, Lcom/android/camera/ui/SettingAdapter;->viewHolder:Lcom/android/camera/ui/SettingAdapter$ViewHolder;

    iget-object v5, v5, Lcom/android/camera/ui/SettingAdapter$ViewHolder;->settingText:[Landroid/widget/TextView;

    aput-object v11, v5, v6

    .line 157
    invoke-virtual {v2, v7}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v7

    check-cast v7, Landroid/widget/TextView;

    aput-object v7, v5, v14

    const v5, 0x7f0902fc

    .line 159
    invoke-virtual {v2, v5}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v5

    check-cast v5, Landroid/widget/ImageView;

    .line 160
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v8, -0x2

    invoke-direct {v7, v8, v8, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 161
    iget-object v8, v0, Lcom/android/camera/ui/SettingAdapter;->mContext:Landroid/content/Context;

    const/high16 v9, 0x40a00000    # 5.0f

    invoke-static {v8, v9}, Lcom/android/camera/util/CameraUtil;->dip2px(Landroid/content/Context;F)I

    move-result v8

    invoke-virtual {v7, v8, v6, v6, v6}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    const/16 v8, 0x10

    .line 162
    iput v8, v7, Landroid/widget/LinearLayout$LayoutParams;->gravity:I

    .line 163
    invoke-virtual {v5, v7}, Landroid/widget/ImageView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 164
    iget-object v7, v0, Lcom/android/camera/ui/SettingAdapter;->viewHolder:Lcom/android/camera/ui/SettingAdapter$ViewHolder;

    iput-object v5, v7, Lcom/android/camera/ui/SettingAdapter$ViewHolder;->settingImage:Landroid/widget/ImageView;

    goto/16 :goto_2

    :cond_2
    const/4 v5, 0x2

    if-ne v4, v5, :cond_3

    .line 167
    iget-object v5, v0, Lcom/android/camera/ui/SettingAdapter;->viewHolder:Lcom/android/camera/ui/SettingAdapter$ViewHolder;

    iget-object v5, v5, Lcom/android/camera/ui/SettingAdapter$ViewHolder;->settingText:[Landroid/widget/TextView;

    invoke-virtual {v2, v11}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v8

    check-cast v8, Landroid/widget/TextView;

    const/4 v10, 0x1

    aput-object v8, v5, v10

    .line 168
    iget-object v5, v0, Lcom/android/camera/ui/SettingAdapter;->viewHolder:Lcom/android/camera/ui/SettingAdapter$ViewHolder;

    iget-object v5, v5, Lcom/android/camera/ui/SettingAdapter$ViewHolder;->settingText:[Landroid/widget/TextView;

    const v8, 0x7f0902f8

    invoke-virtual {v2, v8}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v8

    check-cast v8, Landroid/widget/TextView;

    aput-object v8, v5, v14

    .line 169
    invoke-virtual {v2, v11}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v5

    check-cast v5, Landroid/widget/TextView;

    .line 170
    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    iget-object v10, v0, Lcom/android/camera/ui/SettingAdapter;->mContext:Landroid/content/Context;

    const/high16 v11, 0x42100000    # 36.0f

    invoke-static {v10, v11}, Lcom/android/camera/util/CameraUtil;->dip2px(Landroid/content/Context;F)I

    move-result v10

    const/high16 v13, 0x40200000    # 2.5f

    invoke-direct {v8, v10, v12, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 171
    iget-object v10, v0, Lcom/android/camera/ui/SettingAdapter;->mContext:Landroid/content/Context;

    invoke-static {v10, v9}, Lcom/android/camera/util/CameraUtil;->dip2px(Landroid/content/Context;F)I

    move-result v9

    invoke-virtual {v8, v6, v6, v9, v6}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 172
    invoke-virtual {v5, v8}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 173
    iget-object v8, v0, Lcom/android/camera/ui/SettingAdapter;->viewHolder:Lcom/android/camera/ui/SettingAdapter$ViewHolder;

    iget-object v8, v8, Lcom/android/camera/ui/SettingAdapter$ViewHolder;->settingText:[Landroid/widget/TextView;

    const/4 v9, 0x1

    aput-object v5, v8, v9

    .line 175
    invoke-virtual {v2, v7}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v5

    check-cast v5, Landroid/widget/TextView;

    .line 176
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    iget-object v8, v0, Lcom/android/camera/ui/SettingAdapter;->mContext:Landroid/content/Context;

    invoke-static {v8, v11}, Lcom/android/camera/util/CameraUtil;->dip2px(Landroid/content/Context;F)I

    move-result v8

    const/high16 v9, 0x40200000    # 2.5f

    invoke-direct {v7, v8, v12, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 177
    iget-object v8, v0, Lcom/android/camera/ui/SettingAdapter;->mContext:Landroid/content/Context;

    const/high16 v9, 0x41000000    # 8.0f

    invoke-static {v8, v9}, Lcom/android/camera/util/CameraUtil;->dip2px(Landroid/content/Context;F)I

    move-result v8

    invoke-virtual {v7, v8, v6, v6, v6}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 178
    invoke-virtual {v5, v7}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 179
    iget-object v7, v0, Lcom/android/camera/ui/SettingAdapter;->viewHolder:Lcom/android/camera/ui/SettingAdapter$ViewHolder;

    iget-object v7, v7, Lcom/android/camera/ui/SettingAdapter$ViewHolder;->settingText:[Landroid/widget/TextView;

    aput-object v5, v7, v6

    const v5, 0x7f0902fc

    .line 181
    invoke-virtual {v2, v5}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v5

    check-cast v5, Landroid/widget/ImageView;

    .line 182
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    const v8, 0x3f666666    # 0.9f

    const/4 v9, -0x2

    invoke-direct {v7, v9, v9, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 183
    iget-object v8, v0, Lcom/android/camera/ui/SettingAdapter;->mContext:Landroid/content/Context;

    const/high16 v9, 0x40a00000    # 5.0f

    invoke-static {v8, v9}, Lcom/android/camera/util/CameraUtil;->dip2px(Landroid/content/Context;F)I

    move-result v8

    invoke-virtual {v7, v8, v6, v6, v6}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    const/16 v8, 0x10

    .line 184
    iput v8, v7, Landroid/widget/LinearLayout$LayoutParams;->gravity:I

    .line 185
    invoke-virtual {v5, v7}, Landroid/widget/ImageView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 186
    iget-object v7, v0, Lcom/android/camera/ui/SettingAdapter;->viewHolder:Lcom/android/camera/ui/SettingAdapter$ViewHolder;

    iput-object v5, v7, Lcom/android/camera/ui/SettingAdapter$ViewHolder;->settingImage:Landroid/widget/ImageView;

    goto :goto_2

    :cond_3
    if-ne v4, v14, :cond_4

    .line 189
    iget-object v5, v0, Lcom/android/camera/ui/SettingAdapter;->viewHolder:Lcom/android/camera/ui/SettingAdapter$ViewHolder;

    iget-object v5, v5, Lcom/android/camera/ui/SettingAdapter$ViewHolder;->settingText:[Landroid/widget/TextView;

    invoke-virtual {v2, v11}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v7

    check-cast v7, Landroid/widget/TextView;

    const/4 v8, 0x2

    aput-object v7, v5, v8

    .line 190
    iget-object v5, v0, Lcom/android/camera/ui/SettingAdapter;->viewHolder:Lcom/android/camera/ui/SettingAdapter$ViewHolder;

    iget-object v5, v5, Lcom/android/camera/ui/SettingAdapter$ViewHolder;->settingText:[Landroid/widget/TextView;

    const v7, 0x7f0902f9

    invoke-virtual {v2, v7}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v7

    check-cast v7, Landroid/widget/TextView;

    aput-object v7, v5, v14

    .line 191
    invoke-virtual {v2, v11}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v5

    check-cast v5, Landroid/widget/TextView;

    .line 192
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    iget-object v8, v0, Lcom/android/camera/ui/SettingAdapter;->mContext:Landroid/content/Context;

    const/high16 v10, 0x41d80000    # 27.0f

    invoke-static {v8, v10}, Lcom/android/camera/util/CameraUtil;->dip2px(Landroid/content/Context;F)I

    move-result v8

    const v10, 0x3fa66666    # 1.3f

    invoke-direct {v7, v8, v12, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 193
    iget-object v8, v0, Lcom/android/camera/ui/SettingAdapter;->mContext:Landroid/content/Context;

    invoke-static {v8, v9}, Lcom/android/camera/util/CameraUtil;->dip2px(Landroid/content/Context;F)I

    move-result v8

    invoke-virtual {v7, v6, v6, v8, v6}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 194
    invoke-virtual {v5, v7}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 195
    iget-object v7, v0, Lcom/android/camera/ui/SettingAdapter;->viewHolder:Lcom/android/camera/ui/SettingAdapter$ViewHolder;

    iget-object v7, v7, Lcom/android/camera/ui/SettingAdapter$ViewHolder;->settingText:[Landroid/widget/TextView;

    const/4 v8, 0x2

    aput-object v5, v7, v8

    .line 197
    :cond_4
    :goto_2
    iget-object v5, v0, Lcom/android/camera/ui/SettingAdapter;->viewHolder:Lcom/android/camera/ui/SettingAdapter$ViewHolder;

    iget-object v5, v5, Lcom/android/camera/ui/SettingAdapter$ViewHolder;->settingImage:Landroid/widget/ImageView;

    iget-object v7, v0, Lcom/android/camera/ui/SettingAdapter;->settingsData:Ljava/util/List;

    invoke-interface {v7, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/android/camera/ui/Settings;

    invoke-virtual {v7}, Lcom/android/camera/ui/Settings;->getImageId()I

    move-result v7

    invoke-virtual {v5, v7}, Landroid/widget/ImageView;->setImageResource(I)V

    :goto_3
    const/4 v5, 0x4

    if-ge v6, v5, :cond_8

    .line 199
    iget-object v7, v0, Lcom/android/camera/ui/SettingAdapter;->settingsData:Ljava/util/List;

    invoke-interface {v7, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/android/camera/ui/Settings;

    invoke-virtual {v7, v6}, Lcom/android/camera/ui/Settings;->getSetting(I)Ljava/lang/String;

    move-result-object v7

    const-string v8, ""

    if-eq v7, v8, :cond_6

    iget-object v7, v0, Lcom/android/camera/ui/SettingAdapter;->settingsData:Ljava/util/List;

    invoke-interface {v7, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/android/camera/ui/Settings;

    invoke-virtual {v7, v6}, Lcom/android/camera/ui/Settings;->getSetting(I)Ljava/lang/String;

    move-result-object v7

    if-nez v7, :cond_5

    goto :goto_4

    .line 207
    :cond_5
    iget-object v5, v0, Lcom/android/camera/ui/SettingAdapter;->viewHolder:Lcom/android/camera/ui/SettingAdapter$ViewHolder;

    iget-object v5, v5, Lcom/android/camera/ui/SettingAdapter$ViewHolder;->settingText:[Landroid/widget/TextView;

    aget-object v5, v5, v6

    iget-object v7, v0, Lcom/android/camera/ui/SettingAdapter;->settingsData:Ljava/util/List;

    invoke-interface {v7, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/android/camera/ui/Settings;

    invoke-virtual {v7, v6}, Lcom/android/camera/ui/Settings;->getSetting(I)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v5, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_5

    .line 200
    :cond_6
    :goto_4
    iget-object v7, v0, Lcom/android/camera/ui/SettingAdapter;->viewHolder:Lcom/android/camera/ui/SettingAdapter$ViewHolder;

    iget-object v7, v7, Lcom/android/camera/ui/SettingAdapter$ViewHolder;->settingText:[Landroid/widget/TextView;

    aget-object v7, v7, v6

    invoke-virtual {v7, v5}, Landroid/widget/TextView;->setVisibility(I)V

    if-ne v4, v14, :cond_7

    .line 202
    iget-object v5, v0, Lcom/android/camera/ui/SettingAdapter;->viewHolder:Lcom/android/camera/ui/SettingAdapter$ViewHolder;

    iget-object v5, v5, Lcom/android/camera/ui/SettingAdapter$ViewHolder;->settingText:[Landroid/widget/TextView;

    aget-object v5, v5, v14

    const/16 v7, 0x8

    invoke-virtual {v5, v7}, Landroid/widget/TextView;->setVisibility(I)V

    .line 203
    iget-object v5, v0, Lcom/android/camera/ui/SettingAdapter;->viewHolder:Lcom/android/camera/ui/SettingAdapter$ViewHolder;

    iget-object v5, v5, Lcom/android/camera/ui/SettingAdapter$ViewHolder;->settingText:[Landroid/widget/TextView;

    const/4 v7, 0x1

    aget-object v5, v5, v7

    const/16 v8, 0x11

    invoke-virtual {v5, v8}, Landroid/widget/TextView;->setGravity(I)V

    goto :goto_6

    :cond_7
    :goto_5
    const/4 v7, 0x1

    .line 209
    :goto_6
    iget-object v5, v0, Lcom/android/camera/ui/SettingAdapter;->viewHolder:Lcom/android/camera/ui/SettingAdapter$ViewHolder;

    iget-object v5, v5, Lcom/android/camera/ui/SettingAdapter$ViewHolder;->settingText:[Landroid/widget/TextView;

    aget-object v5, v5, v6

    invoke-virtual {v5, v3}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    add-int/lit8 v6, v6, 0x1

    goto :goto_3

    .line 211
    :cond_8
    iget-object v3, v0, Lcom/android/camera/ui/SettingAdapter;->viewHolder:Lcom/android/camera/ui/SettingAdapter$ViewHolder;

    invoke-virtual {v2, v3}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    .line 212
    invoke-direct/range {p0 .. p1}, Lcom/android/camera/ui/SettingAdapter;->refresh(I)V

    goto :goto_7

    .line 215
    :cond_9
    invoke-virtual/range {p2 .. p2}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/camera/ui/SettingAdapter$ViewHolder;

    iput-object v1, v0, Lcom/android/camera/ui/SettingAdapter;->viewHolder:Lcom/android/camera/ui/SettingAdapter$ViewHolder;

    move-object/from16 v2, p2

    :goto_7
    return-object v2
.end method

.method public setSettingChangedListener(Lcom/android/camera/ui/SettingAdapter$Listener;)V
    .locals 0

    .line 100
    iput-object p1, p0, Lcom/android/camera/ui/SettingAdapter;->mListener:Lcom/android/camera/ui/SettingAdapter$Listener;

    return-void
.end method
