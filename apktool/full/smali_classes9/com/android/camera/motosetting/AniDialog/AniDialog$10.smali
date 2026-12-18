.class Lcom/android/camera/motosetting/AniDialog/AniDialog$10;
.super Ljava/lang/Object;
.source "AniDialog.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/motosetting/AniDialog/AniDialog;->dialogAnimation3(Lcom/android/camera/motosetting/AniDialog/AniBean;)V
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

    .line 448
    iput-object p1, p0, Lcom/android/camera/motosetting/AniDialog/AniDialog$10;->this$0:Lcom/android/camera/motosetting/AniDialog/AniDialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 8

    .line 451
    iget-object p1, p0, Lcom/android/camera/motosetting/AniDialog/AniDialog$10;->this$0:Lcom/android/camera/motosetting/AniDialog/AniDialog;

    invoke-virtual {p1}, Lcom/android/camera/motosetting/AniDialog/AniDialog;->isRtl()Z

    move-result p1

    const v0, 0x7f120969

    const v1, 0x7f120971

    if-eqz p1, :cond_0

    .line 452
    iget-object p1, p0, Lcom/android/camera/motosetting/AniDialog/AniDialog$10;->this$0:Lcom/android/camera/motosetting/AniDialog/AniDialog;

    invoke-virtual {p1}, Landroid/app/Dialog;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x4

    iget-object p0, p0, Lcom/android/camera/motosetting/AniDialog/AniDialog$10;->this$0:Lcom/android/camera/motosetting/AniDialog/AniDialog;

    .line 453
    invoke-virtual {p0}, Landroid/app/Dialog;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0, v0}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v5

    const/high16 v6, -0x3cd60000    # -170.0f

    const/high16 v7, -0x3c060000    # -500.0f

    move-object v2, p1

    .line 452
    invoke-virtual/range {v2 .. v7}, Lcom/android/camera/motosetting/AniDialog/AniDialog;->buildTourStep(Ljava/lang/String;ILjava/lang/String;FF)Lcom/android/camera/motosetting/AniDialog/AniBean;

    move-result-object p0

    invoke-virtual {p1, p0}, Lcom/android/camera/motosetting/AniDialog/AniDialog;->dialogAnimation4(Lcom/android/camera/motosetting/AniDialog/AniBean;)V

    goto :goto_0

    .line 456
    :cond_0
    iget-object p1, p0, Lcom/android/camera/motosetting/AniDialog/AniDialog$10;->this$0:Lcom/android/camera/motosetting/AniDialog/AniDialog;

    invoke-virtual {p1}, Landroid/app/Dialog;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x4

    iget-object p0, p0, Lcom/android/camera/motosetting/AniDialog/AniDialog$10;->this$0:Lcom/android/camera/motosetting/AniDialog/AniDialog;

    .line 457
    invoke-virtual {p0}, Landroid/app/Dialog;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0, v0}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v3

    const/high16 v4, 0x432a0000    # 170.0f

    const/high16 v5, -0x3c060000    # -500.0f

    move-object v0, p1

    .line 456
    invoke-virtual/range {v0 .. v5}, Lcom/android/camera/motosetting/AniDialog/AniDialog;->buildTourStep(Ljava/lang/String;ILjava/lang/String;FF)Lcom/android/camera/motosetting/AniDialog/AniBean;

    move-result-object p0

    invoke-virtual {p1, p0}, Lcom/android/camera/motosetting/AniDialog/AniDialog;->dialogAnimation4(Lcom/android/camera/motosetting/AniDialog/AniBean;)V

    :goto_0
    return-void
.end method
