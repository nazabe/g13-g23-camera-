.class Lcom/android/camera/ui/SettingAdapter$ViewHolder;
.super Ljava/lang/Object;
.source "SettingAdapter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/camera/ui/SettingAdapter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "ViewHolder"
.end annotation


# instance fields
.field public settingImage:Landroid/widget/ImageView;

.field public settingText:[Landroid/widget/TextView;

.field final synthetic this$0:Lcom/android/camera/ui/SettingAdapter;


# direct methods
.method constructor <init>(Lcom/android/camera/ui/SettingAdapter;)V
    .locals 5

    .line 122
    iput-object p1, p0, Lcom/android/camera/ui/SettingAdapter$ViewHolder;->this$0:Lcom/android/camera/ui/SettingAdapter;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 120
    new-instance v0, Landroid/widget/ImageView;

    invoke-static {p1}, Lcom/android/camera/ui/SettingAdapter;->access$000(Lcom/android/camera/ui/SettingAdapter;)Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/android/camera/ui/SettingAdapter$ViewHolder;->settingImage:Landroid/widget/ImageView;

    const/4 v0, 0x4

    new-array v1, v0, [Landroid/widget/TextView;

    .line 121
    iput-object v1, p0, Lcom/android/camera/ui/SettingAdapter$ViewHolder;->settingText:[Landroid/widget/TextView;

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_0

    .line 124
    iget-object v2, p0, Lcom/android/camera/ui/SettingAdapter$ViewHolder;->settingText:[Landroid/widget/TextView;

    new-instance v3, Landroid/widget/TextView;

    invoke-static {p1}, Lcom/android/camera/ui/SettingAdapter;->access$000(Lcom/android/camera/ui/SettingAdapter;)Landroid/content/Context;

    move-result-object v4

    invoke-direct {v3, v4}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    aput-object v3, v2, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method
