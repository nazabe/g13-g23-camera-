.class Lcom/android/camera/motosetting/setting/QuickDrawActivity$1;
.super Ljava/lang/Object;
.source "QuickDrawActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/motosetting/setting/QuickDrawActivity;->initView()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/camera/motosetting/setting/QuickDrawActivity;


# direct methods
.method constructor <init>(Lcom/android/camera/motosetting/setting/QuickDrawActivity;)V
    .locals 0

    .line 99
    iput-object p1, p0, Lcom/android/camera/motosetting/setting/QuickDrawActivity$1;->this$0:Lcom/android/camera/motosetting/setting/QuickDrawActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 102
    iget-object p1, p0, Lcom/android/camera/motosetting/setting/QuickDrawActivity$1;->this$0:Lcom/android/camera/motosetting/setting/QuickDrawActivity;

    invoke-static {p1}, Lcom/android/camera/motosetting/setting/QuickDrawActivity;->access$000(Lcom/android/camera/motosetting/setting/QuickDrawActivity;)Landroid/widget/Switch;

    move-result-object p1

    iget-object v0, p0, Lcom/android/camera/motosetting/setting/QuickDrawActivity$1;->this$0:Lcom/android/camera/motosetting/setting/QuickDrawActivity;

    invoke-static {v0}, Lcom/android/camera/motosetting/setting/QuickDrawActivity;->access$000(Lcom/android/camera/motosetting/setting/QuickDrawActivity;)Landroid/widget/Switch;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Switch;->isChecked()Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    invoke-virtual {p1, v0}, Landroid/widget/Switch;->setChecked(Z)V

    .line 103
    iget-object p1, p0, Lcom/android/camera/motosetting/setting/QuickDrawActivity$1;->this$0:Lcom/android/camera/motosetting/setting/QuickDrawActivity;

    invoke-static {p1}, Lcom/android/camera/motosetting/setting/QuickDrawActivity;->access$100(Lcom/android/camera/motosetting/setting/QuickDrawActivity;)Landroid/widget/TextView;

    move-result-object p1

    iget-object v0, p0, Lcom/android/camera/motosetting/setting/QuickDrawActivity$1;->this$0:Lcom/android/camera/motosetting/setting/QuickDrawActivity;

    invoke-static {v0}, Lcom/android/camera/motosetting/setting/QuickDrawActivity;->access$000(Lcom/android/camera/motosetting/setting/QuickDrawActivity;)Landroid/widget/Switch;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Switch;->isChecked()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 104
    iget-object v0, p0, Lcom/android/camera/motosetting/setting/QuickDrawActivity$1;->this$0:Lcom/android/camera/motosetting/setting/QuickDrawActivity;

    invoke-virtual {v0}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f120869

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    .line 105
    :cond_0
    iget-object v0, p0, Lcom/android/camera/motosetting/setting/QuickDrawActivity$1;->this$0:Lcom/android/camera/motosetting/setting/QuickDrawActivity;

    invoke-virtual {v0}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f120868

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v0

    .line 103
    :goto_0
    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 106
    iget-object p1, p0, Lcom/android/camera/motosetting/setting/QuickDrawActivity$1;->this$0:Lcom/android/camera/motosetting/setting/QuickDrawActivity;

    .line 107
    invoke-static {p1}, Lcom/android/camera/motosetting/setting/QuickDrawActivity;->access$000(Lcom/android/camera/motosetting/setting/QuickDrawActivity;)Landroid/widget/Switch;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Switch;->isChecked()Z

    move-result v0

    if-eqz v0, :cond_1

    const-string v0, "on"

    goto :goto_1

    :cond_1
    const-string v0, "off"

    :goto_1
    const/16 v1, 0xa

    .line 106
    invoke-static {p1, v1, v0}, Lcom/android/camera/motosetting/utils/SettingUtils;->setSettingValueByItemID(Landroid/content/Context;ILjava/lang/String;)V

    .line 109
    iget-object p1, p0, Lcom/android/camera/motosetting/setting/QuickDrawActivity$1;->this$0:Lcom/android/camera/motosetting/setting/QuickDrawActivity;

    invoke-static {p1}, Lcom/android/camera/motosetting/setting/QuickDrawActivity;->access$000(Lcom/android/camera/motosetting/setting/QuickDrawActivity;)Landroid/widget/Switch;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Switch;->isChecked()Z

    move-result p1

    if-eqz p1, :cond_2

    .line 110
    iget-object p0, p0, Lcom/android/camera/motosetting/setting/QuickDrawActivity$1;->this$0:Lcom/android/camera/motosetting/setting/QuickDrawActivity;

    invoke-static {p0}, Lcom/android/camera/motosetting/setting/QuickDrawActivity;->access$200(Lcom/android/camera/motosetting/setting/QuickDrawActivity;)Landroid/widget/RadioGroup;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/android/camera/motosetting/setting/QuickDrawActivity;->enableRadioGroup(Landroid/widget/RadioGroup;)V

    goto :goto_2

    .line 112
    :cond_2
    iget-object p0, p0, Lcom/android/camera/motosetting/setting/QuickDrawActivity$1;->this$0:Lcom/android/camera/motosetting/setting/QuickDrawActivity;

    invoke-static {p0}, Lcom/android/camera/motosetting/setting/QuickDrawActivity;->access$200(Lcom/android/camera/motosetting/setting/QuickDrawActivity;)Landroid/widget/RadioGroup;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/android/camera/motosetting/setting/QuickDrawActivity;->disableRadioGroup(Landroid/widget/RadioGroup;)V

    :goto_2
    return-void
.end method
