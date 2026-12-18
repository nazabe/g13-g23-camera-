.class Lcom/android/camera/motosetting/AniDialog/AniDialog$11;
.super Ljava/lang/Object;
.source "AniDialog.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/motosetting/AniDialog/AniDialog;->dialogAnimation4(Lcom/android/camera/motosetting/AniDialog/AniBean;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/camera/motosetting/AniDialog/AniDialog;


# direct methods
.method constructor <init>(Lcom/android/camera/motosetting/AniDialog/AniDialog;)V
    .locals 0

    .line 464
    iput-object p1, p0, Lcom/android/camera/motosetting/AniDialog/AniDialog$11;->this$0:Lcom/android/camera/motosetting/AniDialog/AniDialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 467
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 468
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object p0

    const-string p1, "pref_camera2_playtutorial_key"

    const-string v0, "off"

    invoke-virtual {p0, p1, v0}, Lcom/android/camera/SettingsManager;->setValue(Ljava/lang/String;Ljava/lang/String;)Z

    :cond_0
    return-void
.end method
