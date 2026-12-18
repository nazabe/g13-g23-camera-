.class Lcom/android/camera/motosetting/setting/SettingActivity$1;
.super Ljava/lang/Object;
.source "SettingActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/camera/motosetting/setting/SettingActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/camera/motosetting/setting/SettingActivity;


# direct methods
.method constructor <init>(Lcom/android/camera/motosetting/setting/SettingActivity;)V
    .locals 0

    .line 168
    iput-object p1, p0, Lcom/android/camera/motosetting/setting/SettingActivity$1;->this$0:Lcom/android/camera/motosetting/setting/SettingActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 171
    iget-object v0, p0, Lcom/android/camera/motosetting/setting/SettingActivity$1;->this$0:Lcom/android/camera/motosetting/setting/SettingActivity;

    invoke-static {v0}, Lcom/android/camera/motosetting/setting/SettingActivity;->access$000(Lcom/android/camera/motosetting/setting/SettingActivity;)Landroid/widget/TextView;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 172
    iget-object p0, p0, Lcom/android/camera/motosetting/setting/SettingActivity$1;->this$0:Lcom/android/camera/motosetting/setting/SettingActivity;

    invoke-static {p0}, Lcom/android/camera/motosetting/setting/SettingActivity;->access$000(Lcom/android/camera/motosetting/setting/SettingActivity;)Landroid/widget/TextView;

    move-result-object p0

    const/16 v0, 0x8

    invoke-virtual {p0, v0}, Landroid/widget/TextView;->setVisibility(I)V

    :cond_0
    return-void
.end method
