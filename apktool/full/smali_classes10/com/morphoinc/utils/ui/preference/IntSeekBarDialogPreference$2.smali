.class Lcom/morphoinc/utils/ui/preference/IntSeekBarDialogPreference$2;
.super Ljava/lang/Object;
.source "IntSeekBarDialogPreference.java"

# interfaces
.implements Landroid/widget/TextView$OnEditorActionListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/morphoinc/utils/ui/preference/IntSeekBarDialogPreference;->onCreateDialogView()Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/morphoinc/utils/ui/preference/IntSeekBarDialogPreference;


# direct methods
.method constructor <init>(Lcom/morphoinc/utils/ui/preference/IntSeekBarDialogPreference;)V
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
    iput-object p1, p0, Lcom/morphoinc/utils/ui/preference/IntSeekBarDialogPreference$2;->this$0:Lcom/morphoinc/utils/ui/preference/IntSeekBarDialogPreference;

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
    iget-object p1, p0, Lcom/morphoinc/utils/ui/preference/IntSeekBarDialogPreference$2;->this$0:Lcom/morphoinc/utils/ui/preference/IntSeekBarDialogPreference;

    invoke-static {p1}, Lcom/morphoinc/utils/ui/preference/IntSeekBarDialogPreference;->access$000(Lcom/morphoinc/utils/ui/preference/IntSeekBarDialogPreference;)V

    .line 114
    iget-object p1, p0, Lcom/morphoinc/utils/ui/preference/IntSeekBarDialogPreference$2;->this$0:Lcom/morphoinc/utils/ui/preference/IntSeekBarDialogPreference;

    invoke-static {p1}, Lcom/morphoinc/utils/ui/preference/IntSeekBarDialogPreference;->access$600(Lcom/morphoinc/utils/ui/preference/IntSeekBarDialogPreference;)Landroid/widget/EditText;

    move-result-object p1

    iget-object p2, p0, Lcom/morphoinc/utils/ui/preference/IntSeekBarDialogPreference$2;->this$0:Lcom/morphoinc/utils/ui/preference/IntSeekBarDialogPreference;

    invoke-static {p2}, Lcom/morphoinc/utils/ui/preference/IntSeekBarDialogPreference;->access$500(Lcom/morphoinc/utils/ui/preference/IntSeekBarDialogPreference;)Ljava/lang/String;

    move-result-object p2

    iget-object p0, p0, Lcom/morphoinc/utils/ui/preference/IntSeekBarDialogPreference$2;->this$0:Lcom/morphoinc/utils/ui/preference/IntSeekBarDialogPreference;

    invoke-static {p0}, Lcom/morphoinc/utils/ui/preference/IntSeekBarDialogPreference;->access$100(Lcom/morphoinc/utils/ui/preference/IntSeekBarDialogPreference;)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    invoke-static {p2, p0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    const/4 p0, 0x0

    return p0
.end method
