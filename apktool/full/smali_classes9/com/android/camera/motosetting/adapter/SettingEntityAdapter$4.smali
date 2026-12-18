.class Lcom/android/camera/motosetting/adapter/SettingEntityAdapter$4;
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


# direct methods
.method constructor <init>(Lcom/android/camera/motosetting/adapter/SettingEntityAdapter;)V
    .locals 0

    .line 288
    iput-object p1, p0, Lcom/android/camera/motosetting/adapter/SettingEntityAdapter$4;->this$0:Lcom/android/camera/motosetting/adapter/SettingEntityAdapter;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 291
    iget-object p0, p0, Lcom/android/camera/motosetting/adapter/SettingEntityAdapter$4;->this$0:Lcom/android/camera/motosetting/adapter/SettingEntityAdapter;

    invoke-static {p0}, Lcom/android/camera/motosetting/adapter/SettingEntityAdapter;->access$300(Lcom/android/camera/motosetting/adapter/SettingEntityAdapter;)Landroid/content/Context;

    move-result-object p0

    check-cast p0, Lcom/android/camera/motosetting/setting/SettingActivity;

    invoke-virtual {p0}, Lcom/android/camera/motosetting/setting/SettingActivity;->showSecureStorageDeniedToast()V

    return-void
.end method
