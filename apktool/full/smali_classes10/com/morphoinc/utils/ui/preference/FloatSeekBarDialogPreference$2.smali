.class Lcom/morphoinc/utils/ui/preference/FloatSeekBarDialogPreference$2;
.super Ljava/lang/Object;
.source "FloatSeekBarDialogPreference.java"

# interfaces
.implements Landroid/widget/TextView$OnEditorActionListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/morphoinc/utils/ui/preference/FloatSeekBarDialogPreference;->onCreateDialogView()Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/morphoinc/utils/ui/preference/FloatSeekBarDialogPreference;


# direct methods
.method constructor <init>(Lcom/morphoinc/utils/ui/preference/FloatSeekBarDialogPreference;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            "this$0"
        }
    .end annotation

    .line 110
    iput-object p1, p0, Lcom/morphoinc/utils/ui/preference/FloatSeekBarDialogPreference$2;->this$0:Lcom/morphoinc/utils/ui/preference/FloatSeekBarDialogPreference;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onEditorAction(Landroid/widget/TextView;ILandroid/view/KeyEvent;)Z
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "view",
            "actionId",
            "event"
        }
    .end annotation

    .line 113
    iget-object p1, p0, Lcom/morphoinc/utils/ui/preference/FloatSeekBarDialogPreference$2;->this$0:Lcom/morphoinc/utils/ui/preference/FloatSeekBarDialogPreference;

    invoke-static {p1}, Lcom/morphoinc/utils/ui/preference/FloatSeekBarDialogPreference;->access$000(Lcom/morphoinc/utils/ui/preference/FloatSeekBarDialogPreference;)V

    .line 114
    iget-object p1, p0, Lcom/morphoinc/utils/ui/preference/FloatSeekBarDialogPreference$2;->this$0:Lcom/morphoinc/utils/ui/preference/FloatSeekBarDialogPreference;

    iget-object p2, p1, Lcom/morphoinc/utils/ui/preference/FloatSeekBarDialogPreference;->mEditText:Landroid/widget/EditText;

    invoke-static {p1}, Lcom/morphoinc/utils/ui/preference/FloatSeekBarDialogPreference;->access$400(Lcom/morphoinc/utils/ui/preference/FloatSeekBarDialogPreference;)Ljava/lang/String;

    move-result-object p1

    iget-object p0, p0, Lcom/morphoinc/utils/ui/preference/FloatSeekBarDialogPreference$2;->this$0:Lcom/morphoinc/utils/ui/preference/FloatSeekBarDialogPreference;

    iget p0, p0, Lcom/morphoinc/utils/ui/preference/FloatSeekBarDialogPreference;->mValue:F

    invoke-static {p0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    invoke-static {p1, p0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p2, p0}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    const/4 p0, 0x0

    return p0
.end method
