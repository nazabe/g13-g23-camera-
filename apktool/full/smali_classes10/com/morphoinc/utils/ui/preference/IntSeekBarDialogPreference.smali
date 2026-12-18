.class public Lcom/morphoinc/utils/ui/preference/IntSeekBarDialogPreference;
.super Landroid/preference/DialogPreference;
.source "IntSeekBarDialogPreference.java"

# interfaces
.implements Landroid/widget/SeekBar$OnSeekBarChangeListener;


# instance fields
.field private mContext:Landroid/content/Context;

.field private mDefValue:I

.field private mEditText:Landroid/widget/EditText;

.field private mFormat:Ljava/lang/String;

.field private mMaxValue:I

.field private mMinValue:I

.field private mSeekBar:Landroid/widget/SeekBar;

.field private mSp:Landroid/content/SharedPreferences;

.field private mStepValue:I

.field private mValue:I


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 11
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

    .line 37
    invoke-direct {p0, p1, p2}, Landroid/preference/DialogPreference;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const-string v0, "UtilsIntSeekBarDialog"

    .line 44
    invoke-static {p1, v0}, Lcom/morphoinc/utils/ui/UiUtility;->getResourceDeclareStyleableIntArray(Landroid/content/Context;Ljava/lang/String;)[I

    move-result-object v0

    .line 45
    invoke-virtual {p0}, Landroid/preference/DialogPreference;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1, p2, v0}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object p2

    const/4 v1, 0x0

    const-string v2, ""

    if-eqz v0, :cond_6

    move v3, v1

    move v4, v3

    move v5, v4

    move v6, v5

    move v7, v6

    .line 48
    :goto_0
    array-length v8, v0

    if-ge v3, v8, :cond_5

    .line 49
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v9, ":utils_int_seek_bar_dialog_min"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    const-string v9, "attr"

    invoke-static {p1, v8, v9}, Lcom/morphoinc/utils/ui/UiUtility;->getResourceIdByName(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result v8

    aget v10, v0, v3

    if-ne v8, v10, :cond_0

    .line 50
    invoke-virtual {p2, v3, v1}, Landroid/content/res/TypedArray;->getInteger(II)I

    move-result v4

    goto/16 :goto_1

    .line 52
    :cond_0
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v8, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v10, ":utils_int_seek_bar_dialog_max"

    invoke-virtual {v8, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {p1, v8, v9}, Lcom/morphoinc/utils/ui/UiUtility;->getResourceIdByName(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result v8

    aget v10, v0, v3

    if-ne v8, v10, :cond_1

    .line 53
    invoke-virtual {p2, v3, v1}, Landroid/content/res/TypedArray;->getInteger(II)I

    move-result v5

    goto :goto_1

    .line 55
    :cond_1
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v8, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v10, ":utils_int_seek_bar_dialog_def"

    invoke-virtual {v8, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {p1, v8, v9}, Lcom/morphoinc/utils/ui/UiUtility;->getResourceIdByName(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result v8

    aget v10, v0, v3

    if-ne v8, v10, :cond_2

    .line 56
    invoke-virtual {p2, v3, v1}, Landroid/content/res/TypedArray;->getInteger(II)I

    move-result v6

    goto :goto_1

    .line 58
    :cond_2
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v8, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v10, ":utils_int_seek_bar_dialog_step"

    invoke-virtual {v8, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {p1, v8, v9}, Lcom/morphoinc/utils/ui/UiUtility;->getResourceIdByName(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result v8

    aget v10, v0, v3

    if-ne v8, v10, :cond_3

    .line 59
    invoke-virtual {p2, v3, v1}, Landroid/content/res/TypedArray;->getInteger(II)I

    move-result v7

    goto :goto_1

    .line 61
    :cond_3
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v8, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v10, ":utils_int_seek_bar_dialog_fmt"

    invoke-virtual {v8, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {p1, v8, v9}, Lcom/morphoinc/utils/ui/UiUtility;->getResourceIdByName(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result v8

    aget v9, v0, v3

    if-ne v8, v9, :cond_4

    .line 62
    invoke-virtual {p2, v3}, Landroid/content/res/TypedArray;->getString(I)Ljava/lang/String;

    move-result-object v2

    :cond_4
    :goto_1
    add-int/lit8 v3, v3, 0x1

    goto/16 :goto_0

    :cond_5
    move v1, v4

    goto :goto_2

    :cond_6
    move v5, v1

    move v6, v5

    move v7, v6

    .line 66
    :goto_2
    iput v1, p0, Lcom/morphoinc/utils/ui/preference/IntSeekBarDialogPreference;->mMinValue:I

    .line 67
    iput v5, p0, Lcom/morphoinc/utils/ui/preference/IntSeekBarDialogPreference;->mMaxValue:I

    .line 68
    iput v6, p0, Lcom/morphoinc/utils/ui/preference/IntSeekBarDialogPreference;->mDefValue:I

    .line 69
    iput v7, p0, Lcom/morphoinc/utils/ui/preference/IntSeekBarDialogPreference;->mStepValue:I

    .line 70
    iput-object v2, p0, Lcom/morphoinc/utils/ui/preference/IntSeekBarDialogPreference;->mFormat:Ljava/lang/String;

    if-nez v2, :cond_7

    const-string v0, "%d"

    .line 73
    iput-object v0, p0, Lcom/morphoinc/utils/ui/preference/IntSeekBarDialogPreference;->mFormat:Ljava/lang/String;

    .line 76
    :cond_7
    iput-object p1, p0, Lcom/morphoinc/utils/ui/preference/IntSeekBarDialogPreference;->mContext:Landroid/content/Context;

    .line 77
    invoke-static {p1}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p1

    iput-object p1, p0, Lcom/morphoinc/utils/ui/preference/IntSeekBarDialogPreference;->mSp:Landroid/content/SharedPreferences;

    .line 78
    invoke-virtual {p0}, Landroid/preference/DialogPreference;->getKey()Ljava/lang/String;

    move-result-object v0

    iget v1, p0, Lcom/morphoinc/utils/ui/preference/IntSeekBarDialogPreference;->mDefValue:I

    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p1

    iput p1, p0, Lcom/morphoinc/utils/ui/preference/IntSeekBarDialogPreference;->mValue:I

    .line 79
    invoke-virtual {p2}, Landroid/content/res/TypedArray;->recycle()V

    return-void
.end method

.method static synthetic access$000(Lcom/morphoinc/utils/ui/preference/IntSeekBarDialogPreference;)V
    .locals 0

    .line 23
    invoke-direct {p0}, Lcom/morphoinc/utils/ui/preference/IntSeekBarDialogPreference;->updateValue()V

    return-void
.end method

.method static synthetic access$100(Lcom/morphoinc/utils/ui/preference/IntSeekBarDialogPreference;)I
    .locals 0

    .line 23
    iget p0, p0, Lcom/morphoinc/utils/ui/preference/IntSeekBarDialogPreference;->mValue:I

    return p0
.end method

.method static synthetic access$200(Lcom/morphoinc/utils/ui/preference/IntSeekBarDialogPreference;)I
    .locals 0

    .line 23
    iget p0, p0, Lcom/morphoinc/utils/ui/preference/IntSeekBarDialogPreference;->mMinValue:I

    return p0
.end method

.method static synthetic access$300(Lcom/morphoinc/utils/ui/preference/IntSeekBarDialogPreference;)I
    .locals 0

    .line 23
    iget p0, p0, Lcom/morphoinc/utils/ui/preference/IntSeekBarDialogPreference;->mStepValue:I

    return p0
.end method

.method static synthetic access$400(Lcom/morphoinc/utils/ui/preference/IntSeekBarDialogPreference;)Landroid/widget/SeekBar;
    .locals 0

    .line 23
    iget-object p0, p0, Lcom/morphoinc/utils/ui/preference/IntSeekBarDialogPreference;->mSeekBar:Landroid/widget/SeekBar;

    return-object p0
.end method

.method static synthetic access$500(Lcom/morphoinc/utils/ui/preference/IntSeekBarDialogPreference;)Ljava/lang/String;
    .locals 0

    .line 23
    iget-object p0, p0, Lcom/morphoinc/utils/ui/preference/IntSeekBarDialogPreference;->mFormat:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$600(Lcom/morphoinc/utils/ui/preference/IntSeekBarDialogPreference;)Landroid/widget/EditText;
    .locals 0

    .line 23
    iget-object p0, p0, Lcom/morphoinc/utils/ui/preference/IntSeekBarDialogPreference;->mEditText:Landroid/widget/EditText;

    return-object p0
.end method

.method private saveValue()V
    .locals 2

    .line 170
    iget-object v0, p0, Lcom/morphoinc/utils/ui/preference/IntSeekBarDialogPreference;->mSp:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 171
    invoke-virtual {p0}, Landroid/preference/DialogPreference;->getKey()Ljava/lang/String;

    move-result-object v1

    iget p0, p0, Lcom/morphoinc/utils/ui/preference/IntSeekBarDialogPreference;->mValue:I

    invoke-interface {v0, v1, p0}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 172
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method private updateValue()V
    .locals 2

    .line 149
    iget-object v0, p0, Lcom/morphoinc/utils/ui/preference/IntSeekBarDialogPreference;->mEditText:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    .line 151
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_0

    .line 152
    iget v0, p0, Lcom/morphoinc/utils/ui/preference/IntSeekBarDialogPreference;->mValue:I

    goto :goto_2

    .line 155
    :cond_0
    :try_start_0
    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 157
    :catch_0
    iget v0, p0, Lcom/morphoinc/utils/ui/preference/IntSeekBarDialogPreference;->mValue:I

    .line 159
    :goto_0
    iget v1, p0, Lcom/morphoinc/utils/ui/preference/IntSeekBarDialogPreference;->mStepValue:I

    div-int/2addr v0, v1

    int-to-float v0, v0

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    iget v1, p0, Lcom/morphoinc/utils/ui/preference/IntSeekBarDialogPreference;->mStepValue:I

    mul-int/2addr v0, v1

    .line 160
    iget v1, p0, Lcom/morphoinc/utils/ui/preference/IntSeekBarDialogPreference;->mMinValue:I

    if-ge v0, v1, :cond_1

    :goto_1
    move v0, v1

    goto :goto_2

    .line 162
    :cond_1
    iget v1, p0, Lcom/morphoinc/utils/ui/preference/IntSeekBarDialogPreference;->mMaxValue:I

    if-le v0, v1, :cond_2

    goto :goto_1

    .line 166
    :cond_2
    :goto_2
    iput v0, p0, Lcom/morphoinc/utils/ui/preference/IntSeekBarDialogPreference;->mValue:I

    return-void
.end method


# virtual methods
.method public getFormat()Ljava/lang/String;
    .locals 0

    .line 185
    iget-object p0, p0, Lcom/morphoinc/utils/ui/preference/IntSeekBarDialogPreference;->mFormat:Ljava/lang/String;

    return-object p0
.end method

.method public getValue()I
    .locals 0

    .line 176
    iget p0, p0, Lcom/morphoinc/utils/ui/preference/IntSeekBarDialogPreference;->mValue:I

    return p0
.end method

.method protected onCreateDialogView()Landroid/view/View;
    .locals 5

    .line 84
    iget-object v0, p0, Lcom/morphoinc/utils/ui/preference/IntSeekBarDialogPreference;->mContext:Landroid/content/Context;

    const-string v1, "dialog_seek_bar"

    const-string v2, "layout"

    invoke-static {v0, v1, v2}, Lcom/morphoinc/utils/ui/UiUtility;->getResourceIdByName(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Landroid/view/View;->inflate(Landroid/content/Context;ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    .line 86
    iget-object v1, p0, Lcom/morphoinc/utils/ui/preference/IntSeekBarDialogPreference;->mSp:Landroid/content/SharedPreferences;

    invoke-virtual {p0}, Landroid/preference/DialogPreference;->getKey()Ljava/lang/String;

    move-result-object v2

    iget v3, p0, Lcom/morphoinc/utils/ui/preference/IntSeekBarDialogPreference;->mDefValue:I

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v1

    iput v1, p0, Lcom/morphoinc/utils/ui/preference/IntSeekBarDialogPreference;->mValue:I

    .line 87
    iget-object v1, p0, Lcom/morphoinc/utils/ui/preference/IntSeekBarDialogPreference;->mContext:Landroid/content/Context;

    const-string v2, "SeekBar"

    const-string v3, "id"

    invoke-static {v1, v2, v3}, Lcom/morphoinc/utils/ui/UiUtility;->getResourceIdByName(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/SeekBar;

    iput-object v1, p0, Lcom/morphoinc/utils/ui/preference/IntSeekBarDialogPreference;->mSeekBar:Landroid/widget/SeekBar;

    .line 88
    iget v2, p0, Lcom/morphoinc/utils/ui/preference/IntSeekBarDialogPreference;->mMaxValue:I

    iget v4, p0, Lcom/morphoinc/utils/ui/preference/IntSeekBarDialogPreference;->mMinValue:I

    sub-int/2addr v2, v4

    iget v4, p0, Lcom/morphoinc/utils/ui/preference/IntSeekBarDialogPreference;->mStepValue:I

    div-int/2addr v2, v4

    int-to-float v2, v2

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/widget/SeekBar;->setMax(I)V

    .line 89
    iget-object v1, p0, Lcom/morphoinc/utils/ui/preference/IntSeekBarDialogPreference;->mSeekBar:Landroid/widget/SeekBar;

    invoke-virtual {v1, p0}, Landroid/widget/SeekBar;->setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V

    .line 90
    iget-object v1, p0, Lcom/morphoinc/utils/ui/preference/IntSeekBarDialogPreference;->mSeekBar:Landroid/widget/SeekBar;

    iget v2, p0, Lcom/morphoinc/utils/ui/preference/IntSeekBarDialogPreference;->mValue:I

    iget v4, p0, Lcom/morphoinc/utils/ui/preference/IntSeekBarDialogPreference;->mMinValue:I

    sub-int/2addr v2, v4

    iget v4, p0, Lcom/morphoinc/utils/ui/preference/IntSeekBarDialogPreference;->mStepValue:I

    div-int/2addr v2, v4

    int-to-float v2, v2

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/widget/SeekBar;->setProgress(I)V

    .line 92
    iget-object v1, p0, Lcom/morphoinc/utils/ui/preference/IntSeekBarDialogPreference;->mContext:Landroid/content/Context;

    const-string v2, "EditText"

    invoke-static {v1, v2, v3}, Lcom/morphoinc/utils/ui/UiUtility;->getResourceIdByName(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/EditText;

    iput-object v1, p0, Lcom/morphoinc/utils/ui/preference/IntSeekBarDialogPreference;->mEditText:Landroid/widget/EditText;

    .line 93
    iget-object v2, p0, Lcom/morphoinc/utils/ui/preference/IntSeekBarDialogPreference;->mFormat:Ljava/lang/String;

    iget v3, p0, Lcom/morphoinc/utils/ui/preference/IntSeekBarDialogPreference;->mValue:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v3

    invoke-static {v2, v3}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 94
    iget-object v1, p0, Lcom/morphoinc/utils/ui/preference/IntSeekBarDialogPreference;->mEditText:Landroid/widget/EditText;

    new-instance v2, Lcom/morphoinc/utils/ui/preference/IntSeekBarDialogPreference$1;

    invoke-direct {v2, p0}, Lcom/morphoinc/utils/ui/preference/IntSeekBarDialogPreference$1;-><init>(Lcom/morphoinc/utils/ui/preference/IntSeekBarDialogPreference;)V

    invoke-virtual {v1, v2}, Landroid/widget/EditText;->addTextChangedListener(Landroid/text/TextWatcher;)V

    .line 110
    iget-object v1, p0, Lcom/morphoinc/utils/ui/preference/IntSeekBarDialogPreference;->mEditText:Landroid/widget/EditText;

    new-instance v2, Lcom/morphoinc/utils/ui/preference/IntSeekBarDialogPreference$2;

    invoke-direct {v2, p0}, Lcom/morphoinc/utils/ui/preference/IntSeekBarDialogPreference$2;-><init>(Lcom/morphoinc/utils/ui/preference/IntSeekBarDialogPreference;)V

    invoke-virtual {v1, v2}, Landroid/widget/EditText;->setOnEditorActionListener(Landroid/widget/TextView$OnEditorActionListener;)V

    return-object v0
.end method

.method protected onDialogClosed(Z)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "positiveResult"
        }
    .end annotation

    if-eqz p1, :cond_0

    .line 126
    invoke-direct {p0}, Lcom/morphoinc/utils/ui/preference/IntSeekBarDialogPreference;->saveValue()V

    :cond_0
    return-void
.end method

.method public onProgressChanged(Landroid/widget/SeekBar;IZ)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "arg0",
            "value",
            "fromUser"
        }
    .end annotation

    if-eqz p3, :cond_0

    .line 133
    iget p1, p0, Lcom/morphoinc/utils/ui/preference/IntSeekBarDialogPreference;->mStepValue:I

    mul-int/2addr p2, p1

    iget p1, p0, Lcom/morphoinc/utils/ui/preference/IntSeekBarDialogPreference;->mMinValue:I

    add-int/2addr p2, p1

    iput p2, p0, Lcom/morphoinc/utils/ui/preference/IntSeekBarDialogPreference;->mValue:I

    .line 134
    iget-object p1, p0, Lcom/morphoinc/utils/ui/preference/IntSeekBarDialogPreference;->mEditText:Landroid/widget/EditText;

    iget-object p0, p0, Lcom/morphoinc/utils/ui/preference/IntSeekBarDialogPreference;->mFormat:Ljava/lang/String;

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    filled-new-array {p2}, [Ljava/lang/Object;

    move-result-object p2

    invoke-static {p0, p2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    :cond_0
    return-void
.end method

.method public onStartTrackingTouch(Landroid/widget/SeekBar;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "arg0"
        }
    .end annotation

    .line 0
    return-void
.end method

.method public onStopTrackingTouch(Landroid/widget/SeekBar;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "arg0"
        }
    .end annotation

    .line 144
    iget-object p1, p0, Lcom/morphoinc/utils/ui/preference/IntSeekBarDialogPreference;->mSeekBar:Landroid/widget/SeekBar;

    invoke-virtual {p1}, Landroid/widget/SeekBar;->getProgress()I

    move-result p1

    iget v0, p0, Lcom/morphoinc/utils/ui/preference/IntSeekBarDialogPreference;->mStepValue:I

    mul-int/2addr p1, v0

    iget v0, p0, Lcom/morphoinc/utils/ui/preference/IntSeekBarDialogPreference;->mMinValue:I

    add-int/2addr p1, v0

    iput p1, p0, Lcom/morphoinc/utils/ui/preference/IntSeekBarDialogPreference;->mValue:I

    .line 145
    iget-object v0, p0, Lcom/morphoinc/utils/ui/preference/IntSeekBarDialogPreference;->mEditText:Landroid/widget/EditText;

    iget-object p0, p0, Lcom/morphoinc/utils/ui/preference/IntSeekBarDialogPreference;->mFormat:Ljava/lang/String;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-static {p0, p1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method public setValue(I)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "value"
        }
    .end annotation

    .line 180
    iput p1, p0, Lcom/morphoinc/utils/ui/preference/IntSeekBarDialogPreference;->mValue:I

    .line 181
    invoke-direct {p0}, Lcom/morphoinc/utils/ui/preference/IntSeekBarDialogPreference;->saveValue()V

    return-void
.end method
