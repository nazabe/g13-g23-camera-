.class Lcom/android/camera/qrcode/widget/BottomPopupDialog$1;
.super Ljava/lang/Object;
.source "BottomPopupDialog.java"

# interfaces
.implements Landroid/view/View$OnTouchListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/qrcode/widget/BottomPopupDialog;-><init>(Landroid/content/Context;Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/camera/qrcode/widget/BottomPopupDialog;


# direct methods
.method constructor <init>(Lcom/android/camera/qrcode/widget/BottomPopupDialog;)V
    .locals 0

    .line 37
    iput-object p1, p0, Lcom/android/camera/qrcode/widget/BottomPopupDialog$1;->this$0:Lcom/android/camera/qrcode/widget/BottomPopupDialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 0

    .line 41
    iget-object p1, p0, Lcom/android/camera/qrcode/widget/BottomPopupDialog$1;->this$0:Lcom/android/camera/qrcode/widget/BottomPopupDialog;

    iget-object p1, p1, Lcom/android/camera/qrcode/widget/BottomPopupDialog;->mPopupWindow:Landroid/widget/PopupWindow;

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Landroid/widget/PopupWindow;->setFocusable(Z)V

    .line 42
    iget-object p0, p0, Lcom/android/camera/qrcode/widget/BottomPopupDialog$1;->this$0:Lcom/android/camera/qrcode/widget/BottomPopupDialog;

    iget-object p0, p0, Lcom/android/camera/qrcode/widget/BottomPopupDialog;->mPopupWindow:Landroid/widget/PopupWindow;

    invoke-virtual {p0}, Landroid/widget/PopupWindow;->dismiss()V

    const-string p0, "BottomPopupDialog"

    const-string p1, "onTouch dismiss"

    .line 43
    invoke-static {p0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x1

    return p0
.end method
