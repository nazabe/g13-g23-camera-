.class Lcom/android/camera/motosetting/AniDialog/AniDialog$8;
.super Ljava/lang/Object;
.source "AniDialog.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/motosetting/AniDialog/AniDialog;->dialogAnimation1(Lcom/android/camera/motosetting/AniDialog/AniBean;)V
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

    .line 427
    iput-object p1, p0, Lcom/android/camera/motosetting/AniDialog/AniDialog$8;->this$0:Lcom/android/camera/motosetting/AniDialog/AniDialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 6

    .line 430
    iget-object p1, p0, Lcom/android/camera/motosetting/AniDialog/AniDialog$8;->this$0:Lcom/android/camera/motosetting/AniDialog/AniDialog;

    invoke-virtual {p1}, Landroid/app/Dialog;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f12096f

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x2

    iget-object p0, p0, Lcom/android/camera/motosetting/AniDialog/AniDialog$8;->this$0:Lcom/android/camera/motosetting/AniDialog/AniDialog;

    .line 431
    invoke-virtual {p0}, Landroid/app/Dialog;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    const v0, 0x7f12096c

    invoke-virtual {p0, v0}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x0

    const/high16 v5, -0x3bf90000    # -540.0f

    move-object v0, p1

    .line 430
    invoke-virtual/range {v0 .. v5}, Lcom/android/camera/motosetting/AniDialog/AniDialog;->buildTourStep(Ljava/lang/String;ILjava/lang/String;FF)Lcom/android/camera/motosetting/AniDialog/AniBean;

    move-result-object p0

    invoke-virtual {p1, p0}, Lcom/android/camera/motosetting/AniDialog/AniDialog;->dialogAnimation2(Lcom/android/camera/motosetting/AniDialog/AniBean;)V

    return-void
.end method
