.class Lcom/android/camera/motosetting/adapter/SettingEntityAdapter$7;
.super Ljava/lang/Object;
.source "SettingEntityAdapter.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/motosetting/adapter/SettingEntityAdapter;->frontResolutionDialog()V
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

    .line 431
    iput-object p1, p0, Lcom/android/camera/motosetting/adapter/SettingEntityAdapter$7;->this$0:Lcom/android/camera/motosetting/adapter/SettingEntityAdapter;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 1

    const/4 p1, 0x5

    if-nez p2, :cond_0

    .line 435
    iget-object p2, p0, Lcom/android/camera/motosetting/adapter/SettingEntityAdapter$7;->this$0:Lcom/android/camera/motosetting/adapter/SettingEntityAdapter;

    invoke-static {p2}, Lcom/android/camera/motosetting/adapter/SettingEntityAdapter;->access$300(Lcom/android/camera/motosetting/adapter/SettingEntityAdapter;)Landroid/content/Context;

    move-result-object p2

    const/4 v0, 0x0

    invoke-static {p2, p1, v0}, Lcom/android/camera/motosetting/utils/SettingUtils;->setSettingValueByItemID(Landroid/content/Context;II)V

    goto :goto_0

    .line 437
    :cond_0
    iget-object p2, p0, Lcom/android/camera/motosetting/adapter/SettingEntityAdapter$7;->this$0:Lcom/android/camera/motosetting/adapter/SettingEntityAdapter;

    invoke-static {p2}, Lcom/android/camera/motosetting/adapter/SettingEntityAdapter;->access$300(Lcom/android/camera/motosetting/adapter/SettingEntityAdapter;)Landroid/content/Context;

    move-result-object p2

    const/4 v0, 0x1

    invoke-static {p2, p1, v0}, Lcom/android/camera/motosetting/utils/SettingUtils;->setSettingValueByItemID(Landroid/content/Context;II)V

    .line 439
    :goto_0
    iget-object p0, p0, Lcom/android/camera/motosetting/adapter/SettingEntityAdapter$7;->this$0:Lcom/android/camera/motosetting/adapter/SettingEntityAdapter;

    invoke-virtual {p0}, Lcom/android/camera/motosetting/adapter/SettingEntityAdapter;->notifyChanged()V

    return-void
.end method
