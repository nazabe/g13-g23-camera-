.class Lcom/android/camera/ui/DetailsDialog$DetailsAdapter;
.super Landroid/widget/BaseAdapter;
.source "DetailsDialog.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/camera/ui/DetailsDialog;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "DetailsAdapter"
.end annotation


# instance fields
.field private final mContext:Landroid/content/Context;

.field private final mDecimalFormat:Ljava/text/DecimalFormat;

.field private final mDefaultLocale:Ljava/util/Locale;

.field private mHeightIndex:I

.field private final mItems:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final mMediaDetails:Lcom/android/camera/data/MediaDetails;

.field private mWidthIndex:I


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/android/camera/data/MediaDetails;)V
    .locals 2

    .line 83
    invoke-direct {p0}, Landroid/widget/BaseAdapter;-><init>()V

    .line 78
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v0

    iput-object v0, p0, Lcom/android/camera/ui/DetailsDialog$DetailsAdapter;->mDefaultLocale:Ljava/util/Locale;

    .line 79
    new-instance v0, Ljava/text/DecimalFormat;

    const-string v1, ".####"

    invoke-direct {v0, v1}, Ljava/text/DecimalFormat;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/android/camera/ui/DetailsDialog$DetailsAdapter;->mDecimalFormat:Ljava/text/DecimalFormat;

    const/4 v0, -0x1

    .line 80
    iput v0, p0, Lcom/android/camera/ui/DetailsDialog$DetailsAdapter;->mWidthIndex:I

    .line 81
    iput v0, p0, Lcom/android/camera/ui/DetailsDialog$DetailsAdapter;->mHeightIndex:I

    .line 84
    iput-object p1, p0, Lcom/android/camera/ui/DetailsDialog$DetailsAdapter;->mContext:Landroid/content/Context;

    .line 85
    iput-object p2, p0, Lcom/android/camera/ui/DetailsDialog$DetailsAdapter;->mMediaDetails:Lcom/android/camera/data/MediaDetails;

    .line 86
    new-instance v0, Ljava/util/ArrayList;

    invoke-virtual {p2}, Lcom/android/camera/data/MediaDetails;->size()I

    move-result v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    iput-object v0, p0, Lcom/android/camera/ui/DetailsDialog$DetailsAdapter;->mItems:Ljava/util/ArrayList;

    .line 87
    invoke-direct {p0, p1, p2}, Lcom/android/camera/ui/DetailsDialog$DetailsAdapter;->setDetails(Landroid/content/Context;Lcom/android/camera/data/MediaDetails;)V

    return-void
.end method

.method private setDetails(Landroid/content/Context;Lcom/android/camera/data/MediaDetails;)V
    .locals 15

    move-object v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    .line 93
    invoke-virtual/range {p2 .. p2}, Lcom/android/camera/data/MediaDetails;->iterator()Ljava/util/Iterator;

    move-result-object v3

    const/4 v4, 0x1

    .line 123
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    const/4 v6, 0x0

    .line 93
    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_f

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/util/Map$Entry;

    .line 95
    invoke-interface {v7}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/Integer;

    invoke-virtual {v8}, Ljava/lang/Integer;->intValue()I

    move-result v8

    const/4 v9, 0x5

    const/4 v10, 0x0

    const v11, 0x7f12097a

    const-string v12, "0"

    if-eq v8, v9, :cond_c

    const/4 v9, 0x6

    if-eq v8, v9, :cond_a

    const/4 v9, 0x7

    if-eq v8, v9, :cond_9

    const/16 v9, 0xa

    if-eq v8, v9, :cond_8

    const/16 v9, 0xc8

    if-eq v8, v9, :cond_7

    const/16 v9, 0x6b

    if-eq v8, v9, :cond_4

    const/16 v9, 0x6c

    if-eq v8, v9, :cond_3

    packed-switch v8, :pswitch_data_0

    .line 175
    invoke-interface {v7}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v8

    if-nez v8, :cond_0

    .line 181
    invoke-interface {v7}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/Integer;

    invoke-virtual {v9}, Ljava/lang/Integer;->intValue()I

    move-result v9

    .line 180
    invoke-static {v1, v9}, Lcom/android/camera/ui/DetailsDialog;->getDetailsName(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object v9

    filled-new-array {v9}, [Ljava/lang/Object;

    move-result-object v9

    const-string v10, "%s\'s value is Null"

    .line 179
    invoke-static {v10, v9}, Lcom/android/camera/ui/DetailsDialog;->access$000(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 183
    :cond_0
    invoke-virtual {v8}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v8

    goto/16 :goto_2

    :pswitch_0
    const-string v8, "1"

    .line 102
    invoke-interface {v7}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_1

    const v8, 0x7f120226

    .line 103
    invoke-virtual {v1, v8}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v8

    goto/16 :goto_2

    :cond_1
    const v8, 0x7f120066

    .line 104
    invoke-virtual {v1, v8}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v8

    goto/16 :goto_2

    .line 171
    :pswitch_1
    invoke-interface {v7}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v8}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v8

    .line 172
    invoke-direct {p0, v8, v9}, Lcom/android/camera/ui/DetailsDialog$DetailsAdapter;->toLocalNumber(D)Ljava/lang/String;

    move-result-object v8

    goto/16 :goto_2

    .line 109
    :pswitch_2
    invoke-interface {v7}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/android/camera/data/MediaDetails$FlashState;

    .line 112
    invoke-virtual {v8}, Lcom/android/camera/data/MediaDetails$FlashState;->isFlashFired()Z

    move-result v8

    if-eqz v8, :cond_2

    const v8, 0x7f1201c5

    .line 113
    invoke-virtual {v1, v8}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v8

    goto/16 :goto_2

    :cond_2
    const v8, 0x7f1201c4

    .line 115
    invoke-virtual {v1, v8}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v8

    goto/16 :goto_2

    .line 168
    :cond_3
    invoke-interface {v7}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/String;

    invoke-static {v8}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v8

    invoke-direct {p0, v8}, Lcom/android/camera/ui/DetailsDialog$DetailsAdapter;->toLocalNumber(I)Ljava/lang/String;

    move-result-object v8

    goto/16 :goto_2

    .line 120
    :cond_4
    invoke-interface {v7}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/String;

    .line 121
    invoke-static {v8}, Ljava/lang/Double;->valueOf(Ljava/lang/String;)Ljava/lang/Double;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v8

    const-wide/high16 v10, 0x3ff0000000000000L    # 1.0

    cmpg-double v12, v8, v10

    const-wide/high16 v13, 0x3fe0000000000000L    # 0.5

    if-gez v12, :cond_5

    .line 123
    iget-object v12, v0, Lcom/android/camera/ui/DetailsDialog$DetailsAdapter;->mDefaultLocale:Ljava/util/Locale;

    div-double/2addr v10, v8

    add-double/2addr v10, v13

    double-to-int v8, v10

    .line 124
    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    filled-new-array {v5, v8}, [Ljava/lang/Object;

    move-result-object v8

    const-string v9, "%d/%d"

    .line 123
    invoke-static {v12, v9, v8}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v8

    goto/16 :goto_2

    :cond_5
    double-to-int v12, v8

    int-to-double v13, v12

    sub-double/2addr v8, v13

    .line 128
    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {v12}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v13, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v12, "\'\'"

    invoke-virtual {v13, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    const-wide v13, 0x3f1a36e2eb1c432dL    # 1.0E-4

    cmpl-double v13, v8, v13

    if-lez v13, :cond_6

    .line 130
    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v13, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v12, v0, Lcom/android/camera/ui/DetailsDialog$DetailsAdapter;->mDefaultLocale:Ljava/util/Locale;

    div-double/2addr v10, v8

    const-wide/high16 v8, 0x3fe0000000000000L    # 0.5

    add-double/2addr v10, v8

    double-to-int v8, v10

    .line 131
    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    filled-new-array {v5, v8}, [Ljava/lang/Object;

    move-result-object v8

    const-string v9, " %d/%d"

    .line 130
    invoke-static {v12, v9, v8}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v13, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    goto/16 :goto_2

    :cond_6
    move-object v8, v12

    goto/16 :goto_2

    .line 161
    :cond_7
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "\n"

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {v7}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    .line 162
    invoke-interface {v7}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v6

    goto :goto_2

    .line 98
    :cond_8
    invoke-interface {v7}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/Long;

    invoke-virtual {v8}, Ljava/lang/Long;->longValue()J

    move-result-wide v8

    .line 97
    invoke-static {v1, v8, v9}, Landroid/text/format/Formatter;->formatFileSize(Landroid/content/Context;J)Ljava/lang/String;

    move-result-object v8

    goto :goto_2

    .line 165
    :cond_9
    invoke-interface {v7}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v8

    invoke-direct {p0, v8}, Lcom/android/camera/ui/DetailsDialog$DetailsAdapter;->toLocalInteger(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v8

    goto :goto_2

    .line 146
    :cond_a
    iget-object v8, v0, Lcom/android/camera/ui/DetailsDialog$DetailsAdapter;->mItems:Ljava/util/ArrayList;

    invoke-virtual {v8}, Ljava/util/ArrayList;->size()I

    move-result v8

    iput v8, v0, Lcom/android/camera/ui/DetailsDialog$DetailsAdapter;->mHeightIndex:I

    .line 147
    invoke-interface {v7}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v8, v12}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_b

    .line 148
    invoke-virtual {v1, v11}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v8

    goto :goto_1

    .line 151
    :cond_b
    invoke-interface {v7}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v8

    invoke-direct {p0, v8}, Lcom/android/camera/ui/DetailsDialog$DetailsAdapter;->toLocalInteger(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v8

    goto :goto_2

    .line 137
    :cond_c
    iget-object v8, v0, Lcom/android/camera/ui/DetailsDialog$DetailsAdapter;->mItems:Ljava/util/ArrayList;

    invoke-virtual {v8}, Ljava/util/ArrayList;->size()I

    move-result v8

    iput v8, v0, Lcom/android/camera/ui/DetailsDialog$DetailsAdapter;->mWidthIndex:I

    .line 138
    invoke-interface {v7}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v8, v12}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_d

    .line 139
    invoke-virtual {v1, v11}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v8

    :goto_1
    move v4, v10

    goto :goto_2

    .line 142
    :cond_d
    invoke-interface {v7}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v8

    invoke-direct {p0, v8}, Lcom/android/camera/ui/DetailsDialog$DetailsAdapter;->toLocalInteger(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v8

    .line 186
    :goto_2
    invoke-interface {v7}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/Integer;

    invoke-virtual {v7}, Ljava/lang/Integer;->intValue()I

    move-result v7

    .line 187
    invoke-virtual {v2, v7}, Lcom/android/camera/data/MediaDetails;->hasUnit(I)Z

    move-result v9

    if-eqz v9, :cond_e

    .line 188
    invoke-static {v1, v7}, Lcom/android/camera/ui/DetailsDialog;->getDetailsName(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object v9

    .line 189
    invoke-virtual {v2, v7}, Lcom/android/camera/data/MediaDetails;->getUnit(I)I

    move-result v7

    invoke-virtual {v1, v7}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v7

    filled-new-array {v9, v8, v7}, [Ljava/lang/Object;

    move-result-object v7

    const-string v8, "%s: %s %s"

    .line 188
    invoke-static {v8, v7}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    goto :goto_3

    .line 191
    :cond_e
    invoke-static {v1, v7}, Lcom/android/camera/ui/DetailsDialog;->getDetailsName(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object v7

    filled-new-array {v7, v8}, [Ljava/lang/Object;

    move-result-object v7

    const-string v8, "%s: %s"

    invoke-static {v8, v7}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    .line 194
    :goto_3
    iget-object v8, v0, Lcom/android/camera/ui/DetailsDialog$DetailsAdapter;->mItems:Ljava/util/ArrayList;

    invoke-virtual {v8, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto/16 :goto_0

    :cond_f
    if-nez v4, :cond_10

    .line 197
    invoke-virtual {p0, v6}, Lcom/android/camera/ui/DetailsDialog$DetailsAdapter;->resolveResolution(Ljava/lang/String;)V

    :cond_10
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x66
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private toLocalInteger(Ljava/lang/Object;)Ljava/lang/String;
    .locals 1

    .line 266
    instance-of v0, p1, Ljava/lang/Integer;

    if-eqz v0, :cond_0

    .line 267
    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    invoke-direct {p0, p1}, Lcom/android/camera/ui/DetailsDialog$DetailsAdapter;->toLocalNumber(I)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 269
    :cond_0
    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    .line 271
    :try_start_0
    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    invoke-direct {p0, v0}, Lcom/android/camera/ui/DetailsDialog$DetailsAdapter;->toLocalNumber(I)Ljava/lang/String;

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-object p1
.end method

.method private toLocalNumber(D)Ljava/lang/String;
    .locals 0

    .line 287
    iget-object p0, p0, Lcom/android/camera/ui/DetailsDialog$DetailsAdapter;->mDecimalFormat:Ljava/text/DecimalFormat;

    invoke-virtual {p0, p1, p2}, Ljava/text/DecimalFormat;->format(D)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private toLocalNumber(I)Ljava/lang/String;
    .locals 1

    .line 282
    iget-object p0, p0, Lcom/android/camera/ui/DetailsDialog$DetailsAdapter;->mDefaultLocale:Ljava/util/Locale;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    const-string v0, "%d"

    invoke-static {p0, v0, p1}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public areAllItemsEnabled()Z
    .locals 0

    .line 0
    const/4 p0, 0x0

    return p0
.end method

.method public getCount()I
    .locals 0

    .line 220
    iget-object p0, p0, Lcom/android/camera/ui/DetailsDialog$DetailsAdapter;->mItems:Ljava/util/ArrayList;

    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    move-result p0

    return p0
.end method

.method public getItem(I)Ljava/lang/Object;
    .locals 0

    .line 225
    iget-object p0, p0, Lcom/android/camera/ui/DetailsDialog$DetailsAdapter;->mMediaDetails:Lcom/android/camera/data/MediaDetails;

    invoke-virtual {p0, p1}, Lcom/android/camera/data/MediaDetails;->getDetail(I)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public getItemId(I)J
    .locals 0

    .line 0
    int-to-long p0, p1

    return-wide p0
.end method

.method public getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 2

    if-nez p2, :cond_0

    .line 237
    iget-object p2, p0, Lcom/android/camera/ui/DetailsDialog$DetailsAdapter;->mContext:Landroid/content/Context;

    invoke-static {p2}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p2

    const v0, 0x7f0c0046

    const/4 v1, 0x0

    invoke-virtual {p2, v0, p3, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/TextView;

    goto :goto_0

    .line 240
    :cond_0
    check-cast p2, Landroid/widget/TextView;

    .line 242
    :goto_0
    iget-object p0, p0, Lcom/android/camera/ui/DetailsDialog$DetailsAdapter;->mItems:Ljava/util/ArrayList;

    invoke-virtual {p0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/CharSequence;

    invoke-virtual {p2, p0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-object p2
.end method

.method public isEnabled(I)Z
    .locals 0

    .line 0
    const/4 p0, 0x0

    return p0
.end method

.method public onResolutionAvailable(II)V
    .locals 4

    if-eqz p1, :cond_1

    if-nez p2, :cond_0

    goto :goto_0

    .line 250
    :cond_0
    iget-object v0, p0, Lcom/android/camera/ui/DetailsDialog$DetailsAdapter;->mDefaultLocale:Ljava/util/Locale;

    iget-object v1, p0, Lcom/android/camera/ui/DetailsDialog$DetailsAdapter;->mContext:Landroid/content/Context;

    const/4 v2, 0x5

    .line 251
    invoke-static {v1, v2}, Lcom/android/camera/ui/DetailsDialog;->getDetailsName(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object v1

    .line 252
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    filled-new-array {v1, p1}, [Ljava/lang/Object;

    move-result-object p1

    const-string v1, "%s: %d"

    .line 250
    invoke-static {v0, v1, p1}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    .line 253
    iget-object v0, p0, Lcom/android/camera/ui/DetailsDialog$DetailsAdapter;->mDefaultLocale:Ljava/util/Locale;

    iget-object v2, p0, Lcom/android/camera/ui/DetailsDialog$DetailsAdapter;->mContext:Landroid/content/Context;

    const/4 v3, 0x6

    .line 254
    invoke-static {v2, v3}, Lcom/android/camera/ui/DetailsDialog;->getDetailsName(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object v2

    .line 255
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    filled-new-array {v2, p2}, [Ljava/lang/Object;

    move-result-object p2

    .line 253
    invoke-static {v0, v1, p2}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    .line 256
    iget-object v0, p0, Lcom/android/camera/ui/DetailsDialog$DetailsAdapter;->mItems:Ljava/util/ArrayList;

    iget v1, p0, Lcom/android/camera/ui/DetailsDialog$DetailsAdapter;->mWidthIndex:I

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, v1, p1}, Ljava/util/ArrayList;->set(ILjava/lang/Object;)Ljava/lang/Object;

    .line 257
    iget-object p1, p0, Lcom/android/camera/ui/DetailsDialog$DetailsAdapter;->mItems:Ljava/util/ArrayList;

    iget v0, p0, Lcom/android/camera/ui/DetailsDialog$DetailsAdapter;->mHeightIndex:I

    invoke-static {p2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, v0, p2}, Ljava/util/ArrayList;->set(ILjava/lang/Object;)Ljava/lang/Object;

    .line 258
    invoke-virtual {p0}, Landroid/widget/BaseAdapter;->notifyDataSetChanged()V

    :cond_1
    :goto_0
    return-void
.end method

.method public resolveResolution(Ljava/lang/String;)V
    .locals 1

    .line 202
    invoke-static {p1}, Landroid/graphics/BitmapFactory;->decodeFile(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object p1

    if-nez p1, :cond_0

    return-void

    .line 205
    :cond_0
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result p1

    invoke-virtual {p0, v0, p1}, Lcom/android/camera/ui/DetailsDialog$DetailsAdapter;->onResolutionAvailable(II)V

    return-void
.end method
