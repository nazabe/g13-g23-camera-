.class public Lcom/android/camera/motosetting/AniDialog/BokehDialog;
.super Landroid/app/Dialog;
.source "BokehDialog.java"


# static fields
.field private static TAG:Ljava/lang/String; = "CAM_BokehDialog"


# instance fields
.field private mBtClose:Landroid/widget/ImageView;

.field private final mCloseListener:Landroid/view/View$OnClickListener;

.field private mContent:Landroid/widget/TextView;

.field private final mContentListener:Landroid/view/View$OnClickListener;

.field private mListener:Landroid/view/View$OnClickListener;

.field private mStrContent:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    .line 0
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;ILjava/lang/String;)V
    .locals 0

    .line 36
    invoke-direct {p0, p1, p2}, Landroid/app/Dialog;-><init>(Landroid/content/Context;I)V

    .line 56
    new-instance p1, Lcom/android/camera/motosetting/AniDialog/BokehDialog$1;

    invoke-direct {p1, p0}, Lcom/android/camera/motosetting/AniDialog/BokehDialog$1;-><init>(Lcom/android/camera/motosetting/AniDialog/BokehDialog;)V

    iput-object p1, p0, Lcom/android/camera/motosetting/AniDialog/BokehDialog;->mCloseListener:Landroid/view/View$OnClickListener;

    .line 63
    new-instance p1, Lcom/android/camera/motosetting/AniDialog/BokehDialog$2;

    invoke-direct {p1, p0}, Lcom/android/camera/motosetting/AniDialog/BokehDialog$2;-><init>(Lcom/android/camera/motosetting/AniDialog/BokehDialog;)V

    iput-object p1, p0, Lcom/android/camera/motosetting/AniDialog/BokehDialog;->mContentListener:Landroid/view/View$OnClickListener;

    .line 37
    iput-object p3, p0, Lcom/android/camera/motosetting/AniDialog/BokehDialog;->mStrContent:Ljava/lang/String;

    return-void
.end method

.method private initView()V
    .locals 2

    const v0, 0x7f090363

    .line 47
    invoke-virtual {p0, v0}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/android/camera/motosetting/AniDialog/BokehDialog;->mContent:Landroid/widget/TextView;

    const v0, 0x7f0901a1

    .line 48
    invoke-virtual {p0, v0}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/android/camera/motosetting/AniDialog/BokehDialog;->mBtClose:Landroid/widget/ImageView;

    .line 49
    iget-object v1, p0, Lcom/android/camera/motosetting/AniDialog/BokehDialog;->mCloseListener:Landroid/view/View$OnClickListener;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 50
    iget-object v0, p0, Lcom/android/camera/motosetting/AniDialog/BokehDialog;->mContent:Landroid/widget/TextView;

    iget-object p0, p0, Lcom/android/camera/motosetting/AniDialog/BokehDialog;->mContentListener:Landroid/view/View$OnClickListener;

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method private setValue(Ljava/lang/String;)V
    .locals 0

    .line 53
    iget-object p0, p0, Lcom/android/camera/motosetting/AniDialog/BokehDialog;->mContent:Landroid/widget/TextView;

    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .locals 0

    .line 41
    invoke-super {p0, p1}, Landroid/app/Dialog;->onCreate(Landroid/os/Bundle;)V

    const p1, 0x7f0c0024

    .line 42
    invoke-virtual {p0, p1}, Landroid/app/Dialog;->setContentView(I)V

    .line 43
    invoke-direct {p0}, Lcom/android/camera/motosetting/AniDialog/BokehDialog;->initView()V

    .line 44
    iget-object p1, p0, Lcom/android/camera/motosetting/AniDialog/BokehDialog;->mStrContent:Ljava/lang/String;

    invoke-direct {p0, p1}, Lcom/android/camera/motosetting/AniDialog/BokehDialog;->setValue(Ljava/lang/String;)V

    return-void
.end method
