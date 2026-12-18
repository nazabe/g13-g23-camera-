.class Lcom/morphoinc/utils/ui/preference/IntSeekBarDialogPreference$1;
.super Ljava/lang/Object;
.source "IntSeekBarDialogPreference.java"

# interfaces
.implements Landroid/text/TextWatcher;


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

    .line 94
    iput-object p1, p0, Lcom/morphoinc/utils/ui/preference/IntSeekBarDialogPreference$1;->this$0:Lcom/morphoinc/utils/ui/preference/IntSeekBarDialogPreference;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public afterTextChanged(Landroid/text/Editable;)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "s"
        }
    .end annotation

    .line 105
    iget-object p1, p0, Lcom/morphoinc/utils/ui/preference/IntSeekBarDialogPreference$1;->this$0:Lcom/morphoinc/utils/ui/preference/IntSeekBarDialogPreference;

    invoke-static {p1}, Lcom/morphoinc/utils/ui/preference/IntSeekBarDialogPreference;->access$000(Lcom/morphoinc/utils/ui/preference/IntSeekBarDialogPreference;)V

    .line 106
    iget-object p1, p0, Lcom/morphoinc/utils/ui/preference/IntSeekBarDialogPreference$1;->this$0:Lcom/morphoinc/utils/ui/preference/IntSeekBarDialogPreference;

    invoke-static {p1}, Lcom/morphoinc/utils/ui/preference/IntSeekBarDialogPreference;->access$400(Lcom/morphoinc/utils/ui/preference/IntSeekBarDialogPreference;)Landroid/widget/SeekBar;

    move-result-object p1

    iget-object v0, p0, Lcom/morphoinc/utils/ui/preference/IntSeekBarDialogPreference$1;->this$0:Lcom/morphoinc/utils/ui/preference/IntSeekBarDialogPreference;

    invoke-static {v0}, Lcom/morphoinc/utils/ui/preference/IntSeekBarDialogPreference;->access$100(Lcom/morphoinc/utils/ui/preference/IntSeekBarDialogPreference;)I

    move-result v0

    iget-object v1, p0, Lcom/morphoinc/utils/ui/preference/IntSeekBarDialogPreference$1;->this$0:Lcom/morphoinc/utils/ui/preference/IntSeekBarDialogPreference;

    invoke-static {v1}, Lcom/morphoinc/utils/ui/preference/IntSeekBarDialogPreference;->access$200(Lcom/morphoinc/utils/ui/preference/IntSeekBarDialogPreference;)I

    move-result v1

    sub-int/2addr v0, v1

    iget-object p0, p0, Lcom/morphoinc/utils/ui/preference/IntSeekBarDialogPreference$1;->this$0:Lcom/morphoinc/utils/ui/preference/IntSeekBarDialogPreference;

    invoke-static {p0}, Lcom/morphoinc/utils/ui/preference/IntSeekBarDialogPreference;->access$300(Lcom/morphoinc/utils/ui/preference/IntSeekBarDialogPreference;)I

    move-result p0

    div-int/2addr v0, p0

    int-to-float p0, v0

    invoke-static {p0}, Ljava/lang/Math;->round(F)I

    move-result p0

    invoke-virtual {p1, p0}, Landroid/widget/SeekBar;->setProgress(I)V

    return-void
.end method

.method public beforeTextChanged(Ljava/lang/CharSequence;III)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "s",
            "start",
            "count",
            "after"
        }
    .end annotation

    .line 0
    return-void
.end method

.method public onTextChanged(Ljava/lang/CharSequence;III)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "s",
            "start",
            "before",
            "count"
        }
    .end annotation

    .line 0
    return-void
.end method
