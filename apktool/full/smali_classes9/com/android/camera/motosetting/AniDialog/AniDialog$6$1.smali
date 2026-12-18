.class Lcom/android/camera/motosetting/AniDialog/AniDialog$6$1;
.super Ljava/lang/Object;
.source "AniDialog.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/motosetting/AniDialog/AniDialog$6;->onCancel(Landroid/content/DialogInterface;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/android/camera/motosetting/AniDialog/AniDialog$6;


# direct methods
.method constructor <init>(Lcom/android/camera/motosetting/AniDialog/AniDialog$6;)V
    .locals 0

    .line 261
    iput-object p1, p0, Lcom/android/camera/motosetting/AniDialog/AniDialog$6$1;->this$1:Lcom/android/camera/motosetting/AniDialog/AniDialog$6;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 8

    .line 264
    iget-object v0, p0, Lcom/android/camera/motosetting/AniDialog/AniDialog$6$1;->this$1:Lcom/android/camera/motosetting/AniDialog/AniDialog$6;

    iget-object v0, v0, Lcom/android/camera/motosetting/AniDialog/AniDialog$6;->this$0:Lcom/android/camera/motosetting/AniDialog/AniDialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f120971

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x4

    iget-object p0, p0, Lcom/android/camera/motosetting/AniDialog/AniDialog$6$1;->this$1:Lcom/android/camera/motosetting/AniDialog/AniDialog$6;

    iget-object p0, p0, Lcom/android/camera/motosetting/AniDialog/AniDialog$6;->this$0:Lcom/android/camera/motosetting/AniDialog/AniDialog;

    .line 265
    invoke-virtual {p0}, Landroid/app/Dialog;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    const v1, 0x7f120969

    invoke-virtual {p0, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v4

    const/high16 v5, 0x43330000    # 179.0f

    const/high16 v6, -0x3bf90000    # -540.0f

    const/4 v7, 0x1

    move-object v1, v0

    .line 264
    invoke-virtual/range {v1 .. v7}, Lcom/android/camera/motosetting/AniDialog/AniDialog;->buildTourStep(Ljava/lang/String;ILjava/lang/String;FFZ)Lcom/android/camera/motosetting/AniDialog/AniBean;

    move-result-object p0

    invoke-virtual {v0, p0}, Lcom/android/camera/motosetting/AniDialog/AniDialog;->dialogAnimationNotNow(Lcom/android/camera/motosetting/AniDialog/AniBean;)V

    return-void
.end method
