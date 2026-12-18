.class public Lcom/morphoinc/utils/ui/preference/LongEditPreference;
.super Lcom/morphoinc/utils/ui/preference/EditTextPreferenceDialog;
.source "LongEditPreference.java"


# instance fields
.field private final mIsCheckMax:Z

.field private final mIsCheckMin:Z

.field private final mMax:J

.field private final mMin:J


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 16
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "context",
            "attrs"
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    .line 33
    invoke-direct/range {p0 .. p2}, Lcom/morphoinc/utils/ui/preference/EditTextPreferenceDialog;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const-string v2, "UtilsLongEditPreference"

    .line 40
    invoke-static {v1, v2}, Lcom/morphoinc/utils/ui/UiUtility;->getResourceDeclareStyleableIntArray(Landroid/content/Context;Ljava/lang/String;)[I

    move-result-object v2

    move-object/from16 v3, p2

    .line 41
    invoke-virtual {v1, v3, v2}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object v3

    const-wide/16 v4, 0x0

    if-eqz v2, :cond_6

    move-wide v7, v4

    move-wide v9, v7

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    .line 44
    :goto_0
    array-length v14, v2

    if-ge v11, v14, :cond_5

    .line 45
    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual/range {p1 .. p1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v15

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v15, ":utils_long_edit_preference_min"

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v14

    const-string v15, "attr"

    invoke-static {v1, v14, v15}, Lcom/morphoinc/utils/ui/UiUtility;->getResourceIdByName(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result v14

    aget v6, v2, v11

    if-ne v14, v6, :cond_1

    .line 47
    :try_start_0
    invoke-virtual {v3, v11}, Landroid/content/res/TypedArray;->getString(I)Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v4
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_0
    :goto_1
    const/4 v6, 0x0

    goto/16 :goto_2

    .line 51
    :cond_1
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual/range {p1 .. p1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v6, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v14, ":utils_long_edit_preference_max"

    invoke-virtual {v6, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v1, v6, v15}, Lcom/morphoinc/utils/ui/UiUtility;->getResourceIdByName(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result v6

    aget v14, v2, v11

    if-ne v6, v14, :cond_2

    .line 53
    :try_start_1
    invoke-virtual {v3, v11}, Landroid/content/res/TypedArray;->getString(I)Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v7
    :try_end_1
    .catch Ljava/lang/NumberFormatException; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_1

    .line 57
    :cond_2
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual/range {p1 .. p1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v6, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v14, ":utils_long_edit_preference_def"

    invoke-virtual {v6, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v1, v6, v15}, Lcom/morphoinc/utils/ui/UiUtility;->getResourceIdByName(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result v6

    aget v14, v2, v11

    if-ne v6, v14, :cond_3

    .line 59
    :try_start_2
    invoke-virtual {v3, v11}, Landroid/content/res/TypedArray;->getString(I)Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v9
    :try_end_2
    .catch Ljava/lang/NumberFormatException; {:try_start_2 .. :try_end_2} :catch_0

    goto :goto_1

    .line 63
    :cond_3
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual/range {p1 .. p1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v6, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v14, ":utils_long_edit_preference_chk_min"

    invoke-virtual {v6, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v1, v6, v15}, Lcom/morphoinc/utils/ui/UiUtility;->getResourceIdByName(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result v6

    aget v14, v2, v11

    if-ne v6, v14, :cond_4

    const/4 v6, 0x0

    .line 64
    invoke-virtual {v3, v11, v6}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result v12

    goto :goto_2

    .line 66
    :cond_4
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual/range {p1 .. p1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v6, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v14, ":utils_long_edit_preference_chk_max"

    invoke-virtual {v6, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v1, v6, v15}, Lcom/morphoinc/utils/ui/UiUtility;->getResourceIdByName(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result v6

    aget v14, v2, v11

    if-ne v6, v14, :cond_0

    const/4 v6, 0x0

    .line 67
    invoke-virtual {v3, v11, v6}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result v13

    :goto_2
    add-int/lit8 v11, v11, 0x1

    goto/16 :goto_0

    :cond_5
    move v6, v12

    goto :goto_3

    :cond_6
    const/4 v6, 0x0

    move-wide v7, v4

    move-wide v9, v7

    move v13, v6

    .line 71
    :goto_3
    iput-wide v4, v0, Lcom/morphoinc/utils/ui/preference/LongEditPreference;->mMin:J

    .line 72
    iput-wide v7, v0, Lcom/morphoinc/utils/ui/preference/LongEditPreference;->mMax:J

    .line 73
    iput-boolean v6, v0, Lcom/morphoinc/utils/ui/preference/LongEditPreference;->mIsCheckMin:Z

    .line 74
    iput-boolean v13, v0, Lcom/morphoinc/utils/ui/preference/LongEditPreference;->mIsCheckMax:Z

    .line 76
    invoke-virtual {v3}, Landroid/content/res/TypedArray;->recycle()V

    .line 77
    invoke-static {v9, v10}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/morphoinc/utils/ui/preference/EditTextPreferenceDialog;->setDefValue(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method protected getInputType()I
    .locals 0

    .line 0
    const/16 p0, 0x1002

    return p0
.end method

.method protected isValidInputText(Ljava/lang/String;)Z
    .locals 5
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "text"
        }
    .end annotation

    const/4 v0, 0x0

    .line 19
    :try_start_0
    invoke-static {p1}, Ljava/lang/Long;->valueOf(Ljava/lang/String;)Ljava/lang/Long;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Long;->longValue()J

    move-result-wide v1

    .line 20
    iget-boolean p1, p0, Lcom/morphoinc/utils/ui/preference/LongEditPreference;->mIsCheckMin:Z

    if-eqz p1, :cond_0

    iget-wide v3, p0, Lcom/morphoinc/utils/ui/preference/LongEditPreference;->mMin:J

    cmp-long p1, v1, v3

    if-ltz p1, :cond_1

    :cond_0
    iget-boolean p1, p0, Lcom/morphoinc/utils/ui/preference/LongEditPreference;->mIsCheckMax:Z

    if-eqz p1, :cond_2

    iget-wide p0, p0, Lcom/morphoinc/utils/ui/preference/LongEditPreference;->mMax:J
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    cmp-long p0, v1, p0

    if-lez p0, :cond_2

    :cond_1
    return v0

    :cond_2
    const/4 p0, 0x1

    return p0

    :catch_0
    return v0
.end method
