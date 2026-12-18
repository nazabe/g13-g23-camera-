.class Lcom/android/camera/motosetting/AniDialog/AniDialog$3;
.super Ljava/lang/Object;
.source "AniDialog.java"

# interfaces
.implements Landroid/content/DialogInterface$OnKeyListener;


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

    .line 187
    iput-object p1, p0, Lcom/android/camera/motosetting/AniDialog/AniDialog$3;->this$0:Lcom/android/camera/motosetting/AniDialog/AniDialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onKey(Landroid/content/DialogInterface;ILandroid/view/KeyEvent;)Z
    .locals 6

    const/4 p1, 0x4

    if-ne p2, p1, :cond_0

    .line 190
    invoke-virtual {p3}, Landroid/view/KeyEvent;->getAction()I

    move-result p1

    if-nez p1, :cond_0

    .line 191
    iget-object p1, p0, Lcom/android/camera/motosetting/AniDialog/AniDialog$3;->this$0:Lcom/android/camera/motosetting/AniDialog/AniDialog;

    invoke-virtual {p1}, Landroid/app/Dialog;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-virtual {p2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    const p3, 0x7f12096e

    invoke-virtual {p2, p3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x1

    iget-object p0, p0, Lcom/android/camera/motosetting/AniDialog/AniDialog$3;->this$0:Lcom/android/camera/motosetting/AniDialog/AniDialog;

    .line 192
    invoke-virtual {p0}, Landroid/app/Dialog;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    const p2, 0x7f12096c

    invoke-virtual {p0, p2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v3

    const/high16 v4, 0x43200000    # 160.0f

    const/high16 v5, 0x439f0000    # 318.0f

    move-object v0, p1

    .line 191
    invoke-virtual/range {v0 .. v5}, Lcom/android/camera/motosetting/AniDialog/AniDialog;->buildTourStep(Ljava/lang/String;ILjava/lang/String;FF)Lcom/android/camera/motosetting/AniDialog/AniBean;

    move-result-object p0

    invoke-virtual {p1, p0}, Lcom/android/camera/motosetting/AniDialog/AniDialog;->dialogAnimation1(Lcom/android/camera/motosetting/AniDialog/AniBean;)V

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method
