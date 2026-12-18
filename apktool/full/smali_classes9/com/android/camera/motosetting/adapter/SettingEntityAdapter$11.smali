.class Lcom/android/camera/motosetting/adapter/SettingEntityAdapter$11;
.super Ljava/lang/Object;
.source "SettingEntityAdapter.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/motosetting/adapter/SettingEntityAdapter;->requestLocationDialog()V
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

    .line 487
    iput-object p1, p0, Lcom/android/camera/motosetting/adapter/SettingEntityAdapter$11;->this$0:Lcom/android/camera/motosetting/adapter/SettingEntityAdapter;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 1

    .line 490
    iget-object p1, p0, Lcom/android/camera/motosetting/adapter/SettingEntityAdapter$11;->this$0:Lcom/android/camera/motosetting/adapter/SettingEntityAdapter;

    invoke-static {p1}, Lcom/android/camera/motosetting/adapter/SettingEntityAdapter;->access$300(Lcom/android/camera/motosetting/adapter/SettingEntityAdapter;)Landroid/content/Context;

    move-result-object p1

    check-cast p1, Lcom/android/camera/motosetting/setting/SettingActivity;

    iget-object p2, p0, Lcom/android/camera/motosetting/adapter/SettingEntityAdapter$11;->this$0:Lcom/android/camera/motosetting/adapter/SettingEntityAdapter;

    invoke-static {p2}, Lcom/android/camera/motosetting/adapter/SettingEntityAdapter;->access$300(Lcom/android/camera/motosetting/adapter/SettingEntityAdapter;)Landroid/content/Context;

    move-result-object p2

    const/4 v0, 0x2

    invoke-virtual {p1, p2, v0}, Lcom/android/camera/motosetting/setting/SettingActivity;->OpenAppSetting(Landroid/content/Context;I)V

    .line 491
    iget-object p0, p0, Lcom/android/camera/motosetting/adapter/SettingEntityAdapter$11;->this$0:Lcom/android/camera/motosetting/adapter/SettingEntityAdapter;

    invoke-virtual {p0}, Lcom/android/camera/motosetting/adapter/SettingEntityAdapter;->notifyChanged()V

    return-void
.end method
