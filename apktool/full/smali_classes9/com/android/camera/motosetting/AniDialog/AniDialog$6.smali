.class Lcom/android/camera/motosetting/AniDialog/AniDialog$6;
.super Ljava/lang/Object;
.source "AniDialog.java"

# interfaces
.implements Landroid/content/DialogInterface$OnCancelListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/camera/motosetting/AniDialog/AniDialog;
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

    .line 253
    iput-object p1, p0, Lcom/android/camera/motosetting/AniDialog/AniDialog$6;->this$0:Lcom/android/camera/motosetting/AniDialog/AniDialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCancel(Landroid/content/DialogInterface;)V
    .locals 3

    .line 256
    iget-object p1, p0, Lcom/android/camera/motosetting/AniDialog/AniDialog$6;->this$0:Lcom/android/camera/motosetting/AniDialog/AniDialog;

    invoke-static {p1}, Lcom/android/camera/motosetting/AniDialog/AniDialog;->access$100(Lcom/android/camera/motosetting/AniDialog/AniDialog;)I

    move-result p1

    const/4 v0, 0x1

    if-ne v0, p1, :cond_0

    goto :goto_0

    .line 258
    :cond_0
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 259
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object p1

    const-string v0, "pref_camera2_playtutorial_key"

    const-string v1, "off"

    invoke-virtual {p1, v0, v1}, Lcom/android/camera/SettingsManager;->setValue(Ljava/lang/String;Ljava/lang/String;)Z

    .line 261
    :cond_1
    iget-object p1, p0, Lcom/android/camera/motosetting/AniDialog/AniDialog$6;->this$0:Lcom/android/camera/motosetting/AniDialog/AniDialog;

    invoke-static {p1}, Lcom/android/camera/motosetting/AniDialog/AniDialog;->access$200(Lcom/android/camera/motosetting/AniDialog/AniDialog;)Landroid/os/Handler;

    move-result-object p1

    new-instance v0, Lcom/android/camera/motosetting/AniDialog/AniDialog$6$1;

    invoke-direct {v0, p0}, Lcom/android/camera/motosetting/AniDialog/AniDialog$6$1;-><init>(Lcom/android/camera/motosetting/AniDialog/AniDialog$6;)V

    const-wide/16 v1, 0x64

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :goto_0
    return-void
.end method
