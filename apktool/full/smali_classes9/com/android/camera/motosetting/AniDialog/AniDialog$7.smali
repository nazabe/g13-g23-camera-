.class Lcom/android/camera/motosetting/AniDialog/AniDialog$7;
.super Ljava/lang/Object;
.source "AniDialog.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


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

    .line 273
    iput-object p1, p0, Lcom/android/camera/motosetting/AniDialog/AniDialog$7;->this$0:Lcom/android/camera/motosetting/AniDialog/AniDialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 6

    .line 276
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result p1

    const/4 v0, 0x1

    sparse-switch p1, :sswitch_data_0

    goto/16 :goto_0

    .line 286
    :sswitch_0
    iget-object p1, p0, Lcom/android/camera/motosetting/AniDialog/AniDialog$7;->this$0:Lcom/android/camera/motosetting/AniDialog/AniDialog;

    invoke-static {p1}, Lcom/android/camera/motosetting/AniDialog/AniDialog;->access$100(Lcom/android/camera/motosetting/AniDialog/AniDialog;)I

    move-result p1

    if-ne v0, p1, :cond_0

    .line 287
    iget-object p0, p0, Lcom/android/camera/motosetting/AniDialog/AniDialog$7;->this$0:Lcom/android/camera/motosetting/AniDialog/AniDialog;

    invoke-virtual {p0}, Landroid/app/Dialog;->dismiss()V

    goto/16 :goto_0

    .line 289
    :cond_0
    iget-object p1, p0, Lcom/android/camera/motosetting/AniDialog/AniDialog$7;->this$0:Lcom/android/camera/motosetting/AniDialog/AniDialog;

    invoke-static {p1}, Lcom/android/camera/motosetting/AniDialog/AniDialog;->access$000(Lcom/android/camera/motosetting/AniDialog/AniDialog;)V

    .line 290
    iget-object p1, p0, Lcom/android/camera/motosetting/AniDialog/AniDialog$7;->this$0:Lcom/android/camera/motosetting/AniDialog/AniDialog;

    invoke-static {p1}, Lcom/android/camera/motosetting/AniDialog/AniDialog;->access$300(Lcom/android/camera/motosetting/AniDialog/AniDialog;)Lcom/android/camera/CameraActivity;

    move-result-object p1

    if-eqz p1, :cond_1

    iget-object p1, p0, Lcom/android/camera/motosetting/AniDialog/AniDialog$7;->this$0:Lcom/android/camera/motosetting/AniDialog/AniDialog;

    invoke-static {p1}, Lcom/android/camera/motosetting/AniDialog/AniDialog;->access$300(Lcom/android/camera/motosetting/AniDialog/AniDialog;)Lcom/android/camera/CameraActivity;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/camera/CameraActivity;->resetToPhotoMode()V

    .line 291
    :cond_1
    iget-object p1, p0, Lcom/android/camera/motosetting/AniDialog/AniDialog$7;->this$0:Lcom/android/camera/motosetting/AniDialog/AniDialog;

    invoke-virtual {p1}, Landroid/app/Dialog;->dismiss()V

    .line 292
    iget-object p1, p0, Lcom/android/camera/motosetting/AniDialog/AniDialog$7;->this$0:Lcom/android/camera/motosetting/AniDialog/AniDialog;

    invoke-virtual {p1}, Landroid/app/Dialog;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f12096e

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x1

    iget-object p0, p0, Lcom/android/camera/motosetting/AniDialog/AniDialog$7;->this$0:Lcom/android/camera/motosetting/AniDialog/AniDialog;

    .line 293
    invoke-virtual {p0}, Landroid/app/Dialog;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    const v0, 0x7f12096c

    invoke-virtual {p0, v0}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v3

    const/high16 v4, 0x43200000    # 160.0f

    const/high16 v5, 0x439f0000    # 318.0f

    move-object v0, p1

    .line 292
    invoke-virtual/range {v0 .. v5}, Lcom/android/camera/motosetting/AniDialog/AniDialog;->buildTourStep(Ljava/lang/String;ILjava/lang/String;FF)Lcom/android/camera/motosetting/AniDialog/AniBean;

    move-result-object p0

    invoke-virtual {p1, p0}, Lcom/android/camera/motosetting/AniDialog/AniDialog;->dialogAnimation1(Lcom/android/camera/motosetting/AniDialog/AniBean;)V

    goto :goto_0

    .line 298
    :sswitch_1
    iget-object p1, p0, Lcom/android/camera/motosetting/AniDialog/AniDialog$7;->this$0:Lcom/android/camera/motosetting/AniDialog/AniDialog;

    invoke-static {p1}, Lcom/android/camera/motosetting/AniDialog/AniDialog;->access$100(Lcom/android/camera/motosetting/AniDialog/AniDialog;)I

    move-result p1

    if-ne v0, p1, :cond_2

    goto :goto_0

    .line 300
    :cond_2
    iget-object p1, p0, Lcom/android/camera/motosetting/AniDialog/AniDialog$7;->this$0:Lcom/android/camera/motosetting/AniDialog/AniDialog;

    invoke-static {p1}, Lcom/android/camera/motosetting/AniDialog/AniDialog;->access$000(Lcom/android/camera/motosetting/AniDialog/AniDialog;)V

    .line 301
    iget-object p0, p0, Lcom/android/camera/motosetting/AniDialog/AniDialog$7;->this$0:Lcom/android/camera/motosetting/AniDialog/AniDialog;

    invoke-virtual {p0}, Landroid/app/Dialog;->cancel()V

    goto :goto_0

    .line 278
    :sswitch_2
    iget-object p1, p0, Lcom/android/camera/motosetting/AniDialog/AniDialog$7;->this$0:Lcom/android/camera/motosetting/AniDialog/AniDialog;

    invoke-static {p1}, Lcom/android/camera/motosetting/AniDialog/AniDialog;->access$100(Lcom/android/camera/motosetting/AniDialog/AniDialog;)I

    move-result p1

    if-ne v0, p1, :cond_3

    .line 279
    iget-object p0, p0, Lcom/android/camera/motosetting/AniDialog/AniDialog$7;->this$0:Lcom/android/camera/motosetting/AniDialog/AniDialog;

    invoke-virtual {p0}, Landroid/app/Dialog;->dismiss()V

    goto :goto_0

    .line 281
    :cond_3
    iget-object p1, p0, Lcom/android/camera/motosetting/AniDialog/AniDialog$7;->this$0:Lcom/android/camera/motosetting/AniDialog/AniDialog;

    invoke-static {p1}, Lcom/android/camera/motosetting/AniDialog/AniDialog;->access$000(Lcom/android/camera/motosetting/AniDialog/AniDialog;)V

    .line 282
    iget-object p0, p0, Lcom/android/camera/motosetting/AniDialog/AniDialog$7;->this$0:Lcom/android/camera/motosetting/AniDialog/AniDialog;

    invoke-virtual {p0}, Landroid/app/Dialog;->cancel()V

    goto :goto_0

    .line 305
    :sswitch_3
    iget-object p1, p0, Lcom/android/camera/motosetting/AniDialog/AniDialog$7;->this$0:Lcom/android/camera/motosetting/AniDialog/AniDialog;

    invoke-static {p1}, Lcom/android/camera/motosetting/AniDialog/AniDialog;->access$100(Lcom/android/camera/motosetting/AniDialog/AniDialog;)I

    move-result p1

    if-ne v0, p1, :cond_4

    .line 306
    iget-object p0, p0, Lcom/android/camera/motosetting/AniDialog/AniDialog$7;->this$0:Lcom/android/camera/motosetting/AniDialog/AniDialog;

    invoke-virtual {p0}, Landroid/app/Dialog;->dismiss()V

    :cond_4
    :goto_0
    return-void

    nop

    :sswitch_data_0
    .sparse-switch
        0x7f090063 -> :sswitch_3
        0x7f0901a1 -> :sswitch_2
        0x7f090396 -> :sswitch_1
        0x7f090397 -> :sswitch_0
    .end sparse-switch
.end method
