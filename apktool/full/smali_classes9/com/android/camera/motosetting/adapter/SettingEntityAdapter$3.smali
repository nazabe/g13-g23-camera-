.class Lcom/android/camera/motosetting/adapter/SettingEntityAdapter$3;
.super Ljava/lang/Object;
.source "SettingEntityAdapter.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/motosetting/adapter/SettingEntityAdapter;->onBindItemViewHolder(Lcom/android/camera/motosetting/adapter/DescHolder;II)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/camera/motosetting/adapter/SettingEntityAdapter;

.field final synthetic val$holder:Lcom/android/camera/motosetting/adapter/DescHolder;

.field final synthetic val$tag:Lcom/android/camera/motosetting/entity/SettingEntity$TagsEntity$TagInfo;


# direct methods
.method constructor <init>(Lcom/android/camera/motosetting/adapter/SettingEntityAdapter;Lcom/android/camera/motosetting/adapter/DescHolder;Lcom/android/camera/motosetting/entity/SettingEntity$TagsEntity$TagInfo;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 192
    iput-object p1, p0, Lcom/android/camera/motosetting/adapter/SettingEntityAdapter$3;->this$0:Lcom/android/camera/motosetting/adapter/SettingEntityAdapter;

    iput-object p2, p0, Lcom/android/camera/motosetting/adapter/SettingEntityAdapter$3;->val$holder:Lcom/android/camera/motosetting/adapter/DescHolder;

    iput-object p3, p0, Lcom/android/camera/motosetting/adapter/SettingEntityAdapter$3;->val$tag:Lcom/android/camera/motosetting/entity/SettingEntity$TagsEntity$TagInfo;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 195
    iget-object p1, p0, Lcom/android/camera/motosetting/adapter/SettingEntityAdapter$3;->val$holder:Lcom/android/camera/motosetting/adapter/DescHolder;

    iget-object p1, p1, Lcom/android/camera/motosetting/adapter/DescHolder;->toggleButton:Landroid/widget/Switch;

    invoke-virtual {p1}, Landroid/widget/Switch;->getVisibility()I

    move-result p1

    if-nez p1, :cond_2

    .line 196
    iget-object p1, p0, Lcom/android/camera/motosetting/adapter/SettingEntityAdapter$3;->val$tag:Lcom/android/camera/motosetting/entity/SettingEntity$TagsEntity$TagInfo;

    iget p1, p1, Lcom/android/camera/motosetting/entity/SettingEntity$TagsEntity$TagInfo;->tagId:I

    const/16 v0, 0x11

    if-ne p1, v0, :cond_0

    iget-object p1, p0, Lcom/android/camera/motosetting/adapter/SettingEntityAdapter$3;->this$0:Lcom/android/camera/motosetting/adapter/SettingEntityAdapter;

    .line 197
    invoke-static {p1}, Lcom/android/camera/motosetting/adapter/SettingEntityAdapter;->access$300(Lcom/android/camera/motosetting/adapter/SettingEntityAdapter;)Landroid/content/Context;

    move-result-object p1

    check-cast p1, Lcom/android/camera/motosetting/setting/SettingActivity;

    invoke-virtual {p1}, Lcom/android/camera/motosetting/setting/SettingActivity;->hasLocationPermission()Z

    move-result p1

    if-nez p1, :cond_0

    .line 198
    iget-object p0, p0, Lcom/android/camera/motosetting/adapter/SettingEntityAdapter$3;->this$0:Lcom/android/camera/motosetting/adapter/SettingEntityAdapter;

    invoke-static {p0}, Lcom/android/camera/motosetting/adapter/SettingEntityAdapter;->access$300(Lcom/android/camera/motosetting/adapter/SettingEntityAdapter;)Landroid/content/Context;

    move-result-object p0

    check-cast p0, Lcom/android/camera/motosetting/setting/SettingActivity;

    invoke-virtual {p0}, Lcom/android/camera/motosetting/setting/SettingActivity;->requestLocationPermission()V

    goto :goto_1

    .line 200
    :cond_0
    iget-object p1, p0, Lcom/android/camera/motosetting/adapter/SettingEntityAdapter$3;->val$holder:Lcom/android/camera/motosetting/adapter/DescHolder;

    iget-object p1, p1, Lcom/android/camera/motosetting/adapter/DescHolder;->toggleButton:Landroid/widget/Switch;

    invoke-virtual {p1}, Landroid/widget/Switch;->isChecked()Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    invoke-virtual {p1, v0}, Landroid/widget/Switch;->setChecked(Z)V

    .line 201
    iget-object p1, p0, Lcom/android/camera/motosetting/adapter/SettingEntityAdapter$3;->this$0:Lcom/android/camera/motosetting/adapter/SettingEntityAdapter;

    invoke-static {p1}, Lcom/android/camera/motosetting/adapter/SettingEntityAdapter;->access$300(Lcom/android/camera/motosetting/adapter/SettingEntityAdapter;)Landroid/content/Context;

    move-result-object p1

    iget-object v0, p0, Lcom/android/camera/motosetting/adapter/SettingEntityAdapter$3;->val$tag:Lcom/android/camera/motosetting/entity/SettingEntity$TagsEntity$TagInfo;

    iget v0, v0, Lcom/android/camera/motosetting/entity/SettingEntity$TagsEntity$TagInfo;->tagId:I

    iget-object p0, p0, Lcom/android/camera/motosetting/adapter/SettingEntityAdapter$3;->val$holder:Lcom/android/camera/motosetting/adapter/DescHolder;

    iget-object p0, p0, Lcom/android/camera/motosetting/adapter/DescHolder;->toggleButton:Landroid/widget/Switch;

    invoke-virtual {p0}, Landroid/widget/Switch;->isChecked()Z

    move-result p0

    if-eqz p0, :cond_1

    const-string p0, "on"

    goto :goto_0

    :cond_1
    const-string p0, "off"

    :goto_0
    invoke-static {p1, v0, p0}, Lcom/android/camera/motosetting/utils/SettingUtils;->setSettingValueByItemID(Landroid/content/Context;ILjava/lang/String;)V

    goto :goto_1

    .line 204
    :cond_2
    iget-object p1, p0, Lcom/android/camera/motosetting/adapter/SettingEntityAdapter$3;->this$0:Lcom/android/camera/motosetting/adapter/SettingEntityAdapter;

    iget-object p0, p0, Lcom/android/camera/motosetting/adapter/SettingEntityAdapter$3;->val$tag:Lcom/android/camera/motosetting/entity/SettingEntity$TagsEntity$TagInfo;

    iget p0, p0, Lcom/android/camera/motosetting/entity/SettingEntity$TagsEntity$TagInfo;->tagId:I

    invoke-static {p1, p0}, Lcom/android/camera/motosetting/adapter/SettingEntityAdapter;->access$400(Lcom/android/camera/motosetting/adapter/SettingEntityAdapter;I)V

    :goto_1
    return-void
.end method
