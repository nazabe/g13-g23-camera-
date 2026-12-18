.class Lcom/android/camera/motosetting/adapter/SettingEntityAdapter$5;
.super Ljava/lang/Object;
.source "SettingEntityAdapter.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/motosetting/adapter/SettingEntityAdapter;->resetSettingsDialog()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/camera/motosetting/adapter/SettingEntityAdapter;


# direct methods
.method constructor <init>(Lcom/android/camera/motosetting/adapter/SettingEntityAdapter;)V
    .locals 0

    .line 382
    iput-object p1, p0, Lcom/android/camera/motosetting/adapter/SettingEntityAdapter$5;->this$0:Lcom/android/camera/motosetting/adapter/SettingEntityAdapter;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 385
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 386
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/camera/SettingsManager;->restoreSettings()V

    .line 387
    iget-object p1, p0, Lcom/android/camera/motosetting/adapter/SettingEntityAdapter$5;->this$0:Lcom/android/camera/motosetting/adapter/SettingEntityAdapter;

    invoke-static {p1}, Lcom/android/camera/motosetting/adapter/SettingEntityAdapter;->access$500(Lcom/android/camera/motosetting/adapter/SettingEntityAdapter;)V

    .line 389
    iget-object p1, p0, Lcom/android/camera/motosetting/adapter/SettingEntityAdapter$5;->this$0:Lcom/android/camera/motosetting/adapter/SettingEntityAdapter;

    invoke-static {p1}, Lcom/android/camera/motosetting/adapter/SettingEntityAdapter;->access$300(Lcom/android/camera/motosetting/adapter/SettingEntityAdapter;)Landroid/content/Context;

    move-result-object p1

    check-cast p1, Lcom/android/camera/motosetting/setting/SettingActivity;

    invoke-virtual {p1}, Lcom/android/camera/motosetting/setting/SettingActivity;->sendResetBroadcast()V

    .line 391
    :cond_0
    iget-object p0, p0, Lcom/android/camera/motosetting/adapter/SettingEntityAdapter$5;->this$0:Lcom/android/camera/motosetting/adapter/SettingEntityAdapter;

    invoke-virtual {p0}, Lcom/android/camera/motosetting/adapter/SettingEntityAdapter;->notifyChanged()V

    return-void
.end method
