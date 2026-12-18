.class public Lcom/android/camera/motosetting/AniDialog/StepDialog;
.super Landroid/app/Dialog;
.source "StepDialog.java"


# static fields
.field private static TAG:Ljava/lang/String; = "CAM_StepDialog"


# instance fields
.field private mBtCancel:Landroid/widget/TextView;

.field private mBtOk:Landroid/widget/TextView;

.field private final mCancelListener:Landroid/view/View$OnClickListener;

.field private mContent:Landroid/widget/TextView;

.field private mListener:Landroid/view/View$OnClickListener;

.field private final mOkListener:Landroid/view/View$OnClickListener;

.field private mStrCancel:Ljava/lang/String;

.field private mStrContent:Ljava/lang/String;

.field private mStrOk:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    .line 0
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;)V
    .locals 0

    .line 35
    invoke-direct {p0, p1, p2}, Landroid/app/Dialog;-><init>(Landroid/content/Context;I)V

    .line 62
    new-instance p1, Lcom/android/camera/motosetting/AniDialog/StepDialog$1;

    invoke-direct {p1, p0}, Lcom/android/camera/motosetting/AniDialog/StepDialog$1;-><init>(Lcom/android/camera/motosetting/AniDialog/StepDialog;)V

    iput-object p1, p0, Lcom/android/camera/motosetting/AniDialog/StepDialog;->mOkListener:Landroid/view/View$OnClickListener;

    .line 71
    new-instance p1, Lcom/android/camera/motosetting/AniDialog/StepDialog$2;

    invoke-direct {p1, p0}, Lcom/android/camera/motosetting/AniDialog/StepDialog$2;-><init>(Lcom/android/camera/motosetting/AniDialog/StepDialog;)V

    iput-object p1, p0, Lcom/android/camera/motosetting/AniDialog/StepDialog;->mCancelListener:Landroid/view/View$OnClickListener;

    .line 36
    iput-object p3, p0, Lcom/android/camera/motosetting/AniDialog/StepDialog;->mStrContent:Ljava/lang/String;

    .line 37
    iput-object p4, p0, Lcom/android/camera/motosetting/AniDialog/StepDialog;->mStrOk:Ljava/lang/String;

    .line 38
    iput-object p5, p0, Lcom/android/camera/motosetting/AniDialog/StepDialog;->mStrCancel:Ljava/lang/String;

    .line 39
    iput-object p6, p0, Lcom/android/camera/motosetting/AniDialog/StepDialog;->mListener:Landroid/view/View$OnClickListener;

    return-void
.end method

.method static synthetic access$000(Lcom/android/camera/motosetting/AniDialog/StepDialog;)Landroid/view/View$OnClickListener;
    .locals 0

    .line 27
    iget-object p0, p0, Lcom/android/camera/motosetting/AniDialog/StepDialog;->mListener:Landroid/view/View$OnClickListener;

    return-object p0
.end method

.method private initView()V
    .locals 2

    const v0, 0x7f090384

    .line 49
    invoke-virtual {p0, v0}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/android/camera/motosetting/AniDialog/StepDialog;->mContent:Landroid/widget/TextView;

    const v0, 0x7f090089

    .line 50
    invoke-virtual {p0, v0}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/android/camera/motosetting/AniDialog/StepDialog;->mBtOk:Landroid/widget/TextView;

    const v0, 0x7f090088

    .line 51
    invoke-virtual {p0, v0}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/android/camera/motosetting/AniDialog/StepDialog;->mBtCancel:Landroid/widget/TextView;

    .line 52
    iget-object v1, p0, Lcom/android/camera/motosetting/AniDialog/StepDialog;->mCancelListener:Landroid/view/View$OnClickListener;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 54
    iget-object v0, p0, Lcom/android/camera/motosetting/AniDialog/StepDialog;->mBtOk:Landroid/widget/TextView;

    iget-object p0, p0, Lcom/android/camera/motosetting/AniDialog/StepDialog;->mOkListener:Landroid/view/View$OnClickListener;

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method private setValue(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 57
    iget-object v0, p0, Lcom/android/camera/motosetting/AniDialog/StepDialog;->mContent:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 58
    iget-object p1, p0, Lcom/android/camera/motosetting/AniDialog/StepDialog;->mBtOk:Landroid/widget/TextView;

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 59
    iget-object p0, p0, Lcom/android/camera/motosetting/AniDialog/StepDialog;->mBtCancel:Landroid/widget/TextView;

    invoke-virtual {p0, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .locals 2

    .line 43
    invoke-super {p0, p1}, Landroid/app/Dialog;->onCreate(Landroid/os/Bundle;)V

    const p1, 0x7f0c00e6

    .line 44
    invoke-virtual {p0, p1}, Landroid/app/Dialog;->setContentView(I)V

    .line 45
    invoke-direct {p0}, Lcom/android/camera/motosetting/AniDialog/StepDialog;->initView()V

    .line 46
    iget-object p1, p0, Lcom/android/camera/motosetting/AniDialog/StepDialog;->mStrContent:Ljava/lang/String;

    iget-object v0, p0, Lcom/android/camera/motosetting/AniDialog/StepDialog;->mStrOk:Ljava/lang/String;

    iget-object v1, p0, Lcom/android/camera/motosetting/AniDialog/StepDialog;->mStrCancel:Ljava/lang/String;

    invoke-direct {p0, p1, v0, v1}, Lcom/android/camera/motosetting/AniDialog/StepDialog;->setValue(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
