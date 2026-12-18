.class Lcom/android/camera/motosetting/setting/WaterMarkActivity$3;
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

    .line 147
    iput-object p1, p0, Lcom/android/camera/motosetting/setting/WaterMarkActivity$3;->this$0:Lcom/android/camera/motosetting/setting/WaterMarkActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 151
    iget-object p1, p0, Lcom/android/camera/motosetting/setting/WaterMarkActivity$3;->this$0:Lcom/android/camera/motosetting/setting/WaterMarkActivity;

    invoke-static {p1}, Lcom/android/camera/motosetting/setting/WaterMarkActivity;->access$700(Lcom/android/camera/motosetting/setting/WaterMarkActivity;)Landroid/widget/Switch;

    move-result-object p1

    iget-object v0, p0, Lcom/android/camera/motosetting/setting/WaterMarkActivity$3;->this$0:Lcom/android/camera/motosetting/setting/WaterMarkActivity;

    invoke-static {v0}, Lcom/android/camera/motosetting/setting/WaterMarkActivity;->access$700(Lcom/android/camera/motosetting/setting/WaterMarkActivity;)Landroid/widget/Switch;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Switch;->isChecked()Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    invoke-virtual {p1, v0}, Landroid/widget/Switch;->setChecked(Z)V

    .line 152
    iget-object p1, p0, Lcom/android/camera/motosetting/setting/WaterMarkActivity$3;->this$0:Lcom/android/camera/motosetting/setting/WaterMarkActivity;

    invoke-static {p1}, Lcom/android/camera/motosetting/setting/WaterMarkActivity;->access$700(Lcom/android/camera/motosetting/setting/WaterMarkActivity;)Landroid/widget/Switch;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Switch;->isChecked()Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/android/camera/motosetting/setting/WaterMarkActivity;->access$802(Lcom/android/camera/motosetting/setting/WaterMarkActivity;Ljava/lang/Boolean;)Ljava/lang/Boolean;

    .line 153
    iget-object p1, p0, Lcom/android/camera/motosetting/setting/WaterMarkActivity$3;->this$0:Lcom/android/camera/motosetting/setting/WaterMarkActivity;

    invoke-static {p1}, Lcom/android/camera/motosetting/setting/WaterMarkActivity;->access$000(Lcom/android/camera/motosetting/setting/WaterMarkActivity;)Lcom/android/camera/motosetting/entity/ImageSlideshow;

    move-result-object p1

    iget-object v0, p0, Lcom/android/camera/motosetting/setting/WaterMarkActivity$3;->this$0:Lcom/android/camera/motosetting/setting/WaterMarkActivity;

    invoke-static {v0}, Lcom/android/camera/motosetting/setting/WaterMarkActivity;->access$800(Lcom/android/camera/motosetting/setting/WaterMarkActivity;)Ljava/lang/Boolean;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/android/camera/motosetting/entity/ImageSlideshow;->setTimeStampTvShow(Ljava/lang/Boolean;)V

    .line 154
    iget-object p1, p0, Lcom/android/camera/motosetting/setting/WaterMarkActivity$3;->this$0:Lcom/android/camera/motosetting/setting/WaterMarkActivity;

    invoke-static {p1}, Lcom/android/camera/motosetting/setting/WaterMarkActivity;->access$000(Lcom/android/camera/motosetting/setting/WaterMarkActivity;)Lcom/android/camera/motosetting/entity/ImageSlideshow;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/camera/motosetting/entity/ImageSlideshow;->commit()V

    .line 155
    iget-object p0, p0, Lcom/android/camera/motosetting/setting/WaterMarkActivity$3;->this$0:Lcom/android/camera/motosetting/setting/WaterMarkActivity;

    .line 156
    invoke-static {p0}, Lcom/android/camera/motosetting/setting/WaterMarkActivity;->access$800(Lcom/android/camera/motosetting/setting/WaterMarkActivity;)Ljava/lang/Boolean;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    if-eqz p1, :cond_0

    const-string p1, "on"

    goto :goto_0

    :cond_0
    const-string p1, "off"

    :goto_0
    const/16 v0, 0x2be

    .line 155
    invoke-static {p0, v0, p1}, Lcom/android/camera/motosetting/utils/SettingUtils;->setSettingValueByItemID(Landroid/content/Context;ILjava/lang/String;)V

    return-void
.end method
