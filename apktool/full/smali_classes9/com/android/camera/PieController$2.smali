.class Lcom/android/camera/PieController$2;
.super Ljava/lang/Object;
.source "PieController.java"

# interfaces
.implements Lcom/android/camera/ui/PieItem$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/PieController;->makeSwitchItem(Ljava/lang/String;Z)Lcom/android/camera/ui/PieItem;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/camera/PieController;

.field final synthetic val$fitem:Lcom/android/camera/ui/PieItem;

.field final synthetic val$prefKey:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/android/camera/PieController;Ljava/lang/String;Lcom/android/camera/ui/PieItem;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 160
    iput-object p1, p0, Lcom/android/camera/PieController$2;->this$0:Lcom/android/camera/PieController;

    iput-object p2, p0, Lcom/android/camera/PieController$2;->val$prefKey:Ljava/lang/String;

    iput-object p3, p0, Lcom/android/camera/PieController$2;->val$fitem:Lcom/android/camera/ui/PieItem;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Lcom/android/camera/ui/PieItem;)V
    .locals 4

    .line 163
    invoke-virtual {p1}, Lcom/android/camera/ui/PieItem;->isEnabled()Z

    move-result p1

    if-nez p1, :cond_0

    return-void

    .line 166
    :cond_0
    iget-object p1, p0, Lcom/android/camera/PieController$2;->this$0:Lcom/android/camera/PieController;

    iget-object p1, p1, Lcom/android/camera/PieController;->mPreferenceGroup:Lcom/android/camera/PreferenceGroup;

    iget-object v0, p0, Lcom/android/camera/PieController$2;->val$prefKey:Ljava/lang/String;

    .line 167
    invoke-virtual {p1, v0}, Lcom/android/camera/PreferenceGroup;->findPreference(Ljava/lang/String;)Lcom/android/camera/ListPreference;

    move-result-object p1

    check-cast p1, Lcom/android/camera/IconListPreference;

    .line 168
    invoke-virtual {p1}, Lcom/android/camera/ListPreference;->getValue()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/android/camera/ListPreference;->findIndexOfValue(Ljava/lang/String;)I

    move-result v0

    .line 169
    invoke-virtual {p1}, Lcom/android/camera/ListPreference;->getEntryValues()[Ljava/lang/CharSequence;

    move-result-object v1

    add-int/lit8 v0, v0, 0x1

    .line 170
    array-length v1, v1

    rem-int/2addr v0, v1

    .line 171
    invoke-virtual {p1, v0}, Lcom/android/camera/ListPreference;->setValueIndex(I)V

    .line 178
    iget-object v1, p0, Lcom/android/camera/PieController$2;->val$fitem:Lcom/android/camera/ui/PieItem;

    invoke-virtual {p1}, Lcom/android/camera/ListPreference;->getLabels()[Ljava/lang/CharSequence;

    move-result-object v2

    aget-object v2, v2, v0

    invoke-virtual {v1, v2}, Lcom/android/camera/ui/PieItem;->setLabel(Ljava/lang/CharSequence;)V

    .line 179
    iget-object v1, p0, Lcom/android/camera/PieController$2;->val$fitem:Lcom/android/camera/ui/PieItem;

    iget-object v2, p0, Lcom/android/camera/PieController$2;->this$0:Lcom/android/camera/PieController;

    iget-object v2, v2, Lcom/android/camera/PieController;->mActivity:Landroid/app/Activity;

    .line 180
    invoke-virtual {p1}, Lcom/android/camera/IconListPreference;->getLargeIconIds()[I

    move-result-object v3

    aget v0, v3, v0

    .line 179
    invoke-virtual {v1, v2, v0}, Lcom/android/camera/ui/PieItem;->setImageResource(Landroid/content/Context;I)V

    .line 181
    iget-object v0, p0, Lcom/android/camera/PieController$2;->this$0:Lcom/android/camera/PieController;

    invoke-static {v0, p1}, Lcom/android/camera/PieController;->access$000(Lcom/android/camera/PieController;Lcom/android/camera/IconListPreference;)V

    .line 182
    iget-object p0, p0, Lcom/android/camera/PieController$2;->this$0:Lcom/android/camera/PieController;

    invoke-virtual {p0, p1}, Lcom/android/camera/PieController;->onSettingChanged(Lcom/android/camera/ListPreference;)V

    return-void
.end method
