.class Lcom/android/camera/motosetting/AniDialog/StepDialog$1;
.super Ljava/lang/Object;
.source "StepDialog.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/camera/motosetting/AniDialog/StepDialog;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/camera/motosetting/AniDialog/StepDialog;


# direct methods
.method constructor <init>(Lcom/android/camera/motosetting/AniDialog/StepDialog;)V
    .locals 0

    .line 62
    iput-object p1, p0, Lcom/android/camera/motosetting/AniDialog/StepDialog$1;->this$0:Lcom/android/camera/motosetting/AniDialog/StepDialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 65
    iget-object v0, p0, Lcom/android/camera/motosetting/AniDialog/StepDialog$1;->this$0:Lcom/android/camera/motosetting/AniDialog/StepDialog;

    invoke-static {v0}, Lcom/android/camera/motosetting/AniDialog/StepDialog;->access$000(Lcom/android/camera/motosetting/AniDialog/StepDialog;)Landroid/view/View$OnClickListener;

    move-result-object v0

    invoke-interface {v0, p1}, Landroid/view/View$OnClickListener;->onClick(Landroid/view/View;)V

    .line 66
    iget-object p0, p0, Lcom/android/camera/motosetting/AniDialog/StepDialog$1;->this$0:Lcom/android/camera/motosetting/AniDialog/StepDialog;

    invoke-virtual {p0}, Landroid/app/Dialog;->dismiss()V

    return-void
.end method
