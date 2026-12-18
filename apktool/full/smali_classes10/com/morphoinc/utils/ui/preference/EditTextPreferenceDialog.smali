.class public abstract Lcom/morphoinc/utils/ui/preference/EditTextPreferenceDialog;
.super Landroid/preference/DialogPreference;
.source "EditTextPreferenceDialog.java"


# instance fields
.field private final mContext:Landroid/content/Context;

.field private mDefValue:Ljava/lang/String;

.field private mEditText:Landroid/widget/EditText;

.field private mValue:Ljava/lang/String;


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0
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

    .line 26
    invoke-direct {p0, p1, p2}, Landroid/preference/DialogPreference;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 27
    iput-object p1, p0, Lcom/morphoinc/utils/ui/preference/EditTextPreferenceDialog;->mContext:Landroid/content/Context;

    const-string p1, ""

    .line 28
    iput-object p1, p0, Lcom/morphoinc/utils/ui/preference/EditTextPreferenceDialog;->mValue:Ljava/lang/String;

    .line 29
    iput-object p1, p0, Lcom/morphoinc/utils/ui/preference/EditTextPreferenceDialog;->mDefValue:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "context",
            "attrs",
            "def"
        }
    .end annotation

    .line 33
    invoke-direct {p0, p1, p2}, Lcom/morphoinc/utils/ui/preference/EditTextPreferenceDialog;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 34
    invoke-virtual {p0, p3}, Lcom/morphoinc/utils/ui/preference/EditTextPreferenceDialog;->setDefValue(Ljava/lang/String;)V

    return-void
.end method

.method private save()V
    .locals 2

    .line 89
    iget-object v0, p0, Lcom/morphoinc/utils/ui/preference/EditTextPreferenceDialog;->mContext:Landroid/content/Context;

    invoke-static {v0}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 90
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 91
    invoke-virtual {p0}, Landroid/preference/DialogPreference;->getKey()Ljava/lang/String;

    move-result-object v1

    iget-object p0, p0, Lcom/morphoinc/utils/ui/preference/EditTextPreferenceDialog;->mValue:Ljava/lang/String;

    invoke-interface {v0, v1, p0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 92
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method


# virtual methods
.method protected abstract getInputType()I
.end method

.method protected abstract isValidInputText(Ljava/lang/String;)Z
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "text"
        }
    .end annotation
.end method

.method protected onCreateDialogView()Landroid/view/View;
    .locals 4

    .line 49
    iget-object v0, p0, Lcom/morphoinc/utils/ui/preference/EditTextPreferenceDialog;->mContext:Landroid/content/Context;

    const-string v1, "edittext_preference_dialog"

    const-string v2, "layout"

    invoke-static {v0, v1, v2}, Lcom/morphoinc/utils/ui/UiUtility;->getResourceIdByName(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Landroid/view/View;->inflate(Landroid/content/Context;ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    .line 51
    iget-object v1, p0, Lcom/morphoinc/utils/ui/preference/EditTextPreferenceDialog;->mContext:Landroid/content/Context;

    invoke-static {v1}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v1

    .line 52
    invoke-virtual {p0}, Landroid/preference/DialogPreference;->getKey()Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lcom/morphoinc/utils/ui/preference/EditTextPreferenceDialog;->mDefValue:Ljava/lang/String;

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/morphoinc/utils/ui/preference/EditTextPreferenceDialog;->mValue:Ljava/lang/String;

    .line 54
    iget-object v1, p0, Lcom/morphoinc/utils/ui/preference/EditTextPreferenceDialog;->mContext:Landroid/content/Context;

    const-string v2, "edittext_dialog"

    const-string v3, "id"

    invoke-static {v1, v2, v3}, Lcom/morphoinc/utils/ui/UiUtility;->getResourceIdByName(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/EditText;

    iput-object v1, p0, Lcom/morphoinc/utils/ui/preference/EditTextPreferenceDialog;->mEditText:Landroid/widget/EditText;

    .line 55
    iget-object v2, p0, Lcom/morphoinc/utils/ui/preference/EditTextPreferenceDialog;->mValue:Ljava/lang/String;

    invoke-virtual {v1, v2}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 56
    iget-object v1, p0, Lcom/morphoinc/utils/ui/preference/EditTextPreferenceDialog;->mEditText:Landroid/widget/EditText;

    invoke-virtual {p0}, Lcom/morphoinc/utils/ui/preference/EditTextPreferenceDialog;->getInputType()I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/widget/EditText;->setInputType(I)V

    .line 57
    iget-object v1, p0, Lcom/morphoinc/utils/ui/preference/EditTextPreferenceDialog;->mEditText:Landroid/widget/EditText;

    invoke-virtual {v1}, Landroid/widget/EditText;->selectAll()V

    .line 59
    iget-object v1, p0, Lcom/morphoinc/utils/ui/preference/EditTextPreferenceDialog;->mDefValue:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_0

    .line 60
    iget-object p0, p0, Lcom/morphoinc/utils/ui/preference/EditTextPreferenceDialog;->mContext:Landroid/content/Context;

    const-string v1, "Clearing the text, return to the initial value."

    const/4 v2, 0x1

    invoke-static {p0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    :cond_0
    return-object v0
.end method

.method protected onDialogClosed(Z)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "positiveResult"
        }
    .end annotation

    if-nez p1, :cond_0

    return-void

    .line 70
    :cond_0
    iget-object p1, p0, Lcom/morphoinc/utils/ui/preference/EditTextPreferenceDialog;->mEditText:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    .line 71
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 72
    iget-object p1, p0, Lcom/morphoinc/utils/ui/preference/EditTextPreferenceDialog;->mDefValue:Ljava/lang/String;

    iput-object p1, p0, Lcom/morphoinc/utils/ui/preference/EditTextPreferenceDialog;->mValue:Ljava/lang/String;

    goto :goto_0

    .line 74
    :cond_1
    invoke-virtual {p0, p1}, Lcom/morphoinc/utils/ui/preference/EditTextPreferenceDialog;->isValidInputText(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_2

    .line 75
    iget-object p0, p0, Lcom/morphoinc/utils/ui/preference/EditTextPreferenceDialog;->mContext:Landroid/content/Context;

    const-string p1, "Out of range."

    const/4 v0, 0x1

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    return-void

    .line 78
    :cond_2
    iput-object p1, p0, Lcom/morphoinc/utils/ui/preference/EditTextPreferenceDialog;->mValue:Ljava/lang/String;

    .line 80
    :goto_0
    invoke-direct {p0}, Lcom/morphoinc/utils/ui/preference/EditTextPreferenceDialog;->save()V

    return-void
.end method

.method public setDefValue(Ljava/lang/String;)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "val"
        }
    .end annotation

    .line 38
    iput-object p1, p0, Lcom/morphoinc/utils/ui/preference/EditTextPreferenceDialog;->mDefValue:Ljava/lang/String;

    .line 39
    iget-object p1, p0, Lcom/morphoinc/utils/ui/preference/EditTextPreferenceDialog;->mContext:Landroid/content/Context;

    invoke-static {p1}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p1

    .line 40
    invoke-virtual {p0}, Landroid/preference/DialogPreference;->getKey()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/morphoinc/utils/ui/preference/EditTextPreferenceDialog;->mDefValue:Ljava/lang/String;

    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/morphoinc/utils/ui/preference/EditTextPreferenceDialog;->mValue:Ljava/lang/String;

    return-void
.end method

.method public setSummary()V
    .locals 1

    .line 44
    iget-object v0, p0, Lcom/morphoinc/utils/ui/preference/EditTextPreferenceDialog;->mValue:Ljava/lang/String;

    invoke-super {p0, v0}, Landroid/preference/DialogPreference;->setSummary(Ljava/lang/CharSequence;)V

    return-void
.end method

.method public setValue(Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "val"
        }
    .end annotation

    .line 84
    iput-object p1, p0, Lcom/morphoinc/utils/ui/preference/EditTextPreferenceDialog;->mValue:Ljava/lang/String;

    .line 85
    invoke-direct {p0}, Lcom/morphoinc/utils/ui/preference/EditTextPreferenceDialog;->save()V

    return-void
.end method
