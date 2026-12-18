.class Lcom/android/camera/motosetting/setting/WaterMarkActivity$2;
.super Ljava/lang/Object;
.source "WaterMarkActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/motosetting/setting/WaterMarkActivity;->initView()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/camera/motosetting/setting/WaterMarkActivity;


# direct methods
.method constructor <init>(Lcom/android/camera/motosetting/setting/WaterMarkActivity;)V
    .locals 0

    .line 126
    iput-object p1, p0, Lcom/android/camera/motosetting/setting/WaterMarkActivity$2;->this$0:Lcom/android/camera/motosetting/setting/WaterMarkActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 5

    .line 130
    iget-object p1, p0, Lcom/android/camera/motosetting/setting/WaterMarkActivity$2;->this$0:Lcom/android/camera/motosetting/setting/WaterMarkActivity;

    invoke-static {p1}, Lcom/android/camera/motosetting/setting/WaterMarkActivity;->access$200(Lcom/android/camera/motosetting/setting/WaterMarkActivity;)Landroid/widget/Switch;

    move-result-object p1

    iget-object v0, p0, Lcom/android/camera/motosetting/setting/WaterMarkActivity$2;->this$0:Lcom/android/camera/motosetting/setting/WaterMarkActivity;

    invoke-static {v0}, Lcom/android/camera/motosetting/setting/WaterMarkActivity;->access$200(Lcom/android/camera/motosetting/setting/WaterMarkActivity;)Landroid/widget/Switch;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Switch;->isChecked()Z

    move-result v0

    const/4 v1, 0x1

    xor-int/2addr v0, v1

    invoke-virtual {p1, v0}, Landroid/widget/Switch;->setChecked(Z)V

    .line 131
    iget-object p1, p0, Lcom/android/camera/motosetting/setting/WaterMarkActivity$2;->this$0:Lcom/android/camera/motosetting/setting/WaterMarkActivity;

    invoke-static {p1}, Lcom/android/camera/motosetting/setting/WaterMarkActivity;->access$200(Lcom/android/camera/motosetting/setting/WaterMarkActivity;)Landroid/widget/Switch;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Switch;->isChecked()Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/android/camera/motosetting/setting/WaterMarkActivity;->access$302(Lcom/android/camera/motosetting/setting/WaterMarkActivity;Ljava/lang/Boolean;)Ljava/lang/Boolean;

    .line 132
    iget-object p1, p0, Lcom/android/camera/motosetting/setting/WaterMarkActivity$2;->this$0:Lcom/android/camera/motosetting/setting/WaterMarkActivity;

    invoke-static {p1}, Lcom/android/camera/motosetting/setting/WaterMarkActivity;->access$300(Lcom/android/camera/motosetting/setting/WaterMarkActivity;)Ljava/lang/Boolean;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 133
    iget-object p1, p0, Lcom/android/camera/motosetting/setting/WaterMarkActivity$2;->this$0:Lcom/android/camera/motosetting/setting/WaterMarkActivity;

    invoke-static {p1}, Lcom/android/camera/motosetting/setting/WaterMarkActivity;->access$000(Lcom/android/camera/motosetting/setting/WaterMarkActivity;)Lcom/android/camera/motosetting/entity/ImageSlideshow;

    move-result-object p1

    iget-object v0, p0, Lcom/android/camera/motosetting/setting/WaterMarkActivity$2;->this$0:Lcom/android/camera/motosetting/setting/WaterMarkActivity;

    iget-object v2, v0, Lcom/android/camera/motosetting/setting/WaterMarkActivity;->imageDraws:[I

    aget v2, v2, v1

    invoke-static {v0}, Lcom/android/camera/motosetting/setting/WaterMarkActivity;->access$400(Lcom/android/camera/motosetting/setting/WaterMarkActivity;)Ljava/lang/String;

    move-result-object v0

    iget-object v3, p0, Lcom/android/camera/motosetting/setting/WaterMarkActivity$2;->this$0:Lcom/android/camera/motosetting/setting/WaterMarkActivity;

    invoke-static {v3}, Lcom/android/camera/motosetting/setting/WaterMarkActivity;->access$500(Lcom/android/camera/motosetting/setting/WaterMarkActivity;)Lcom/android/camera/motosetting/entity/DeplayInputCharacterLenghtEditText;

    move-result-object v3

    invoke-virtual {v3}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    iget-object v4, p0, Lcom/android/camera/motosetting/setting/WaterMarkActivity$2;->this$0:Lcom/android/camera/motosetting/setting/WaterMarkActivity;

    invoke-static {v4}, Lcom/android/camera/motosetting/setting/WaterMarkActivity;->access$600(Lcom/android/camera/motosetting/setting/WaterMarkActivity;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p1, v2, v0, v3, v4}, Lcom/android/camera/motosetting/entity/ImageSlideshow;->addImageBeanInfo(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 134
    iget-object p1, p0, Lcom/android/camera/motosetting/setting/WaterMarkActivity$2;->this$0:Lcom/android/camera/motosetting/setting/WaterMarkActivity;

    invoke-static {p1}, Lcom/android/camera/motosetting/setting/WaterMarkActivity;->access$500(Lcom/android/camera/motosetting/setting/WaterMarkActivity;)Lcom/android/camera/motosetting/entity/DeplayInputCharacterLenghtEditText;

    move-result-object p1

    invoke-virtual {p1, v1}, Landroid/widget/EditText;->setEnabled(Z)V

    goto :goto_0

    .line 136
    :cond_0
    iget-object p1, p0, Lcom/android/camera/motosetting/setting/WaterMarkActivity$2;->this$0:Lcom/android/camera/motosetting/setting/WaterMarkActivity;

    invoke-static {p1}, Lcom/android/camera/motosetting/setting/WaterMarkActivity;->access$000(Lcom/android/camera/motosetting/setting/WaterMarkActivity;)Lcom/android/camera/motosetting/entity/ImageSlideshow;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/camera/motosetting/entity/ImageSlideshow;->removeLastImage()V

    .line 137
    iget-object p1, p0, Lcom/android/camera/motosetting/setting/WaterMarkActivity$2;->this$0:Lcom/android/camera/motosetting/setting/WaterMarkActivity;

    invoke-static {p1}, Lcom/android/camera/motosetting/setting/WaterMarkActivity;->access$500(Lcom/android/camera/motosetting/setting/WaterMarkActivity;)Lcom/android/camera/motosetting/entity/DeplayInputCharacterLenghtEditText;

    move-result-object p1

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/widget/EditText;->setEnabled(Z)V

    .line 139
    :goto_0
    iget-object p1, p0, Lcom/android/camera/motosetting/setting/WaterMarkActivity$2;->this$0:Lcom/android/camera/motosetting/setting/WaterMarkActivity;

    .line 140
    invoke-static {p1}, Lcom/android/camera/motosetting/setting/WaterMarkActivity;->access$300(Lcom/android/camera/motosetting/setting/WaterMarkActivity;)Ljava/lang/Boolean;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_1

    const-string v0, "on"

    goto :goto_1

    :cond_1
    const-string v0, "off"

    :goto_1
    const/16 v1, 0x2bd

    .line 139
    invoke-static {p1, v1, v0}, Lcom/android/camera/motosetting/utils/SettingUtils;->setSettingValueByItemID(Landroid/content/Context;ILjava/lang/String;)V

    .line 141
    iget-object p1, p0, Lcom/android/camera/motosetting/setting/WaterMarkActivity$2;->this$0:Lcom/android/camera/motosetting/setting/WaterMarkActivity;

    invoke-static {p1}, Lcom/android/camera/motosetting/setting/WaterMarkActivity;->access$000(Lcom/android/camera/motosetting/setting/WaterMarkActivity;)Lcom/android/camera/motosetting/entity/ImageSlideshow;

    move-result-object p1

    iget-object v0, p0, Lcom/android/camera/motosetting/setting/WaterMarkActivity$2;->this$0:Lcom/android/camera/motosetting/setting/WaterMarkActivity;

    invoke-static {v0}, Lcom/android/camera/motosetting/setting/WaterMarkActivity;->access$300(Lcom/android/camera/motosetting/setting/WaterMarkActivity;)Ljava/lang/Boolean;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/android/camera/motosetting/entity/ImageSlideshow;->setDeviceTvShow(Ljava/lang/Boolean;)V

    .line 142
    iget-object p0, p0, Lcom/android/camera/motosetting/setting/WaterMarkActivity$2;->this$0:Lcom/android/camera/motosetting/setting/WaterMarkActivity;

    invoke-static {p0}, Lcom/android/camera/motosetting/setting/WaterMarkActivity;->access$000(Lcom/android/camera/motosetting/setting/WaterMarkActivity;)Lcom/android/camera/motosetting/entity/ImageSlideshow;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/camera/motosetting/entity/ImageSlideshow;->commit()V

    return-void
.end method
