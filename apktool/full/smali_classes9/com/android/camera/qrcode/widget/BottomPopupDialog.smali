.class public Lcom/android/camera/qrcode/widget/BottomPopupDialog;
.super Ljava/lang/Object;
.source "BottomPopupDialog.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "BottomPopupDialog"


# instance fields
.field private mContext:Landroid/content/Context;

.field public mPopupWindow:Landroid/widget/PopupWindow;


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/view/View;)V
    .locals 1

    .line 25
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 26
    iput-object p1, p0, Lcom/android/camera/qrcode/widget/BottomPopupDialog;->mContext:Landroid/content/Context;

    .line 27
    new-instance v0, Landroid/widget/PopupWindow;

    invoke-direct {v0, p1}, Landroid/widget/PopupWindow;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/android/camera/qrcode/widget/BottomPopupDialog;->mPopupWindow:Landroid/widget/PopupWindow;

    .line 28
    new-instance p1, Landroid/graphics/drawable/BitmapDrawable;

    invoke-direct {p1}, Landroid/graphics/drawable/BitmapDrawable;-><init>()V

    invoke-virtual {v0, p1}, Landroid/widget/PopupWindow;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 29
    iget-object p1, p0, Lcom/android/camera/qrcode/widget/BottomPopupDialog;->mPopupWindow:Landroid/widget/PopupWindow;

    const/4 v0, -0x1

    invoke-virtual {p1, v0}, Landroid/widget/PopupWindow;->setWidth(I)V

    .line 30
    iget-object p1, p0, Lcom/android/camera/qrcode/widget/BottomPopupDialog;->mPopupWindow:Landroid/widget/PopupWindow;

    invoke-virtual {p1, v0}, Landroid/widget/PopupWindow;->setHeight(I)V

    .line 31
    iget-object p1, p0, Lcom/android/camera/qrcode/widget/BottomPopupDialog;->mPopupWindow:Landroid/widget/PopupWindow;

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Landroid/widget/PopupWindow;->setTouchable(Z)V

    .line 32
    iget-object p1, p0, Lcom/android/camera/qrcode/widget/BottomPopupDialog;->mPopupWindow:Landroid/widget/PopupWindow;

    invoke-virtual {p1, v0}, Landroid/widget/PopupWindow;->setFocusable(Z)V

    .line 33
    iget-object p1, p0, Lcom/android/camera/qrcode/widget/BottomPopupDialog;->mPopupWindow:Landroid/widget/PopupWindow;

    invoke-virtual {p1, v0}, Landroid/widget/PopupWindow;->setOutsideTouchable(Z)V

    .line 34
    iget-object p1, p0, Lcom/android/camera/qrcode/widget/BottomPopupDialog;->mPopupWindow:Landroid/widget/PopupWindow;

    const v0, 0x7f130005

    invoke-virtual {p1, v0}, Landroid/widget/PopupWindow;->setAnimationStyle(I)V

    .line 35
    iget-object p1, p0, Lcom/android/camera/qrcode/widget/BottomPopupDialog;->mPopupWindow:Landroid/widget/PopupWindow;

    invoke-virtual {p1, p2}, Landroid/widget/PopupWindow;->setContentView(Landroid/view/View;)V

    .line 37
    iget-object p1, p0, Lcom/android/camera/qrcode/widget/BottomPopupDialog;->mPopupWindow:Landroid/widget/PopupWindow;

    invoke-virtual {p1}, Landroid/widget/PopupWindow;->getContentView()Landroid/view/View;

    move-result-object p1

    new-instance p2, Lcom/android/camera/qrcode/widget/BottomPopupDialog$1;

    invoke-direct {p2, p0}, Lcom/android/camera/qrcode/widget/BottomPopupDialog$1;-><init>(Lcom/android/camera/qrcode/widget/BottomPopupDialog;)V

    invoke-virtual {p1, p2}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    return-void
.end method


# virtual methods
.method public dismiss()V
    .locals 1

    .line 54
    iget-object v0, p0, Lcom/android/camera/qrcode/widget/BottomPopupDialog;->mPopupWindow:Landroid/widget/PopupWindow;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/widget/PopupWindow;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 55
    iget-object p0, p0, Lcom/android/camera/qrcode/widget/BottomPopupDialog;->mPopupWindow:Landroid/widget/PopupWindow;

    invoke-virtual {p0}, Landroid/widget/PopupWindow;->dismiss()V

    :cond_0
    return-void
.end method

.method public getmPopupWindow()Landroid/widget/PopupWindow;
    .locals 0

    .line 18
    iget-object p0, p0, Lcom/android/camera/qrcode/widget/BottomPopupDialog;->mPopupWindow:Landroid/widget/PopupWindow;

    return-object p0
.end method

.method public setOnDismissListener(Landroid/widget/PopupWindow$OnDismissListener;)V
    .locals 0

    .line 50
    iget-object p0, p0, Lcom/android/camera/qrcode/widget/BottomPopupDialog;->mPopupWindow:Landroid/widget/PopupWindow;

    invoke-virtual {p0, p1}, Landroid/widget/PopupWindow;->setOnDismissListener(Landroid/widget/PopupWindow$OnDismissListener;)V

    return-void
.end method

.method public showPopup(Landroid/view/View;)V
    .locals 2

    .line 61
    iget-object p0, p0, Lcom/android/camera/qrcode/widget/BottomPopupDialog;->mPopupWindow:Landroid/widget/PopupWindow;

    const/16 v0, 0x50

    const/4 v1, 0x0

    invoke-virtual {p0, p1, v0, v1, v1}, Landroid/widget/PopupWindow;->showAtLocation(Landroid/view/View;III)V

    return-void
.end method
