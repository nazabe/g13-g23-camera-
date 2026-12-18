.class public Lcom/android/camera/motosetting/AniDialog/AniDialog;
.super Landroid/app/Dialog;
.source "AniDialog.java"


# static fields
.field public static final DIALOG_TYPE_PORTRAIT:I = 0x1

.field public static final DIALOG_TYPE_TOTURIAL:I = 0x0

.field private static final TAG:Ljava/lang/String; = "CAM_AniDialog"


# instance fields
.field private alertDialog:Landroid/app/AlertDialog;

.field d:Landroid/util/DisplayMetrics;

.field private detail:Ljava/lang/String;

.field private display:I

.field private item:Ljava/lang/String;

.field private ivClose:Landroid/widget/ImageView;

.field private ivDisplay:Landroid/widget/ImageView;

.field private ivHint:Landroid/widget/ImageView;

.field private mActivity:Lcom/android/camera/CameraActivity;

.field private mBokehDialog:Lcom/android/camera/motosetting/AniDialog/BokehDialog;

.field private mDialog:Landroid/app/AlertDialog;

.field private mHandler:Landroid/os/Handler;

.field private mHint:I

.field private mLayout:Landroid/widget/LinearLayout;

.field private final mOnCancellistener:Landroid/content/DialogInterface$OnCancelListener;

.field private final mOnClickListener:Landroid/view/View$OnClickListener;

.field private final mStep2BackListener:Landroid/content/DialogInterface$OnKeyListener;

.field private final mStep3BackListener:Landroid/content/DialogInterface$OnKeyListener;

.field private final mStep4BackListener:Landroid/content/DialogInterface$OnKeyListener;

.field private mStepDialog:Lcom/android/camera/motosetting/AniDialog/StepDialog;

.field private final mTourMainListener:Landroid/content/DialogInterface$OnKeyListener;

.field private mType:I

.field private no:Ljava/lang/String;

.field private ok:Ljava/lang/String;

.field private title:Ljava/lang/String;

.field private tvDetail:Landroid/widget/TextView;

.field private tvItem:Landroid/widget/TextView;

.field private tvNo:Landroid/widget/TextView;

.field private tvOK:Landroid/widget/TextView;

.field private tvTitle:Landroid/widget/TextView;


# direct methods
.method public constructor <init>(Landroid/content/Context;I)V
    .locals 0

    .line 75
    invoke-direct {p0, p1, p2}, Landroid/app/Dialog;-><init>(Landroid/content/Context;I)V

    const/4 p1, 0x0

    .line 53
    iput p1, p0, Lcom/android/camera/motosetting/AniDialog/AniDialog;->mType:I

    .line 176
    new-instance p1, Lcom/android/camera/motosetting/AniDialog/AniDialog$2;

    invoke-direct {p1, p0}, Lcom/android/camera/motosetting/AniDialog/AniDialog$2;-><init>(Lcom/android/camera/motosetting/AniDialog/AniDialog;)V

    iput-object p1, p0, Lcom/android/camera/motosetting/AniDialog/AniDialog;->mTourMainListener:Landroid/content/DialogInterface$OnKeyListener;

    .line 187
    new-instance p1, Lcom/android/camera/motosetting/AniDialog/AniDialog$3;

    invoke-direct {p1, p0}, Lcom/android/camera/motosetting/AniDialog/AniDialog$3;-><init>(Lcom/android/camera/motosetting/AniDialog/AniDialog;)V

    iput-object p1, p0, Lcom/android/camera/motosetting/AniDialog/AniDialog;->mStep2BackListener:Landroid/content/DialogInterface$OnKeyListener;

    .line 200
    new-instance p1, Lcom/android/camera/motosetting/AniDialog/AniDialog$4;

    invoke-direct {p1, p0}, Lcom/android/camera/motosetting/AniDialog/AniDialog$4;-><init>(Lcom/android/camera/motosetting/AniDialog/AniDialog;)V

    iput-object p1, p0, Lcom/android/camera/motosetting/AniDialog/AniDialog;->mStep3BackListener:Landroid/content/DialogInterface$OnKeyListener;

    .line 213
    new-instance p1, Lcom/android/camera/motosetting/AniDialog/AniDialog$5;

    invoke-direct {p1, p0}, Lcom/android/camera/motosetting/AniDialog/AniDialog$5;-><init>(Lcom/android/camera/motosetting/AniDialog/AniDialog;)V

    iput-object p1, p0, Lcom/android/camera/motosetting/AniDialog/AniDialog;->mStep4BackListener:Landroid/content/DialogInterface$OnKeyListener;

    .line 253
    new-instance p1, Lcom/android/camera/motosetting/AniDialog/AniDialog$6;

    invoke-direct {p1, p0}, Lcom/android/camera/motosetting/AniDialog/AniDialog$6;-><init>(Lcom/android/camera/motosetting/AniDialog/AniDialog;)V

    iput-object p1, p0, Lcom/android/camera/motosetting/AniDialog/AniDialog;->mOnCancellistener:Landroid/content/DialogInterface$OnCancelListener;

    .line 273
    new-instance p1, Lcom/android/camera/motosetting/AniDialog/AniDialog$7;

    invoke-direct {p1, p0}, Lcom/android/camera/motosetting/AniDialog/AniDialog$7;-><init>(Lcom/android/camera/motosetting/AniDialog/AniDialog;)V

    iput-object p1, p0, Lcom/android/camera/motosetting/AniDialog/AniDialog;->mOnClickListener:Landroid/view/View$OnClickListener;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;IIILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 63
    invoke-direct {p0, p1, p2}, Landroid/app/Dialog;-><init>(Landroid/content/Context;I)V

    const/4 p2, 0x0

    .line 53
    iput p2, p0, Lcom/android/camera/motosetting/AniDialog/AniDialog;->mType:I

    .line 176
    new-instance p2, Lcom/android/camera/motosetting/AniDialog/AniDialog$2;

    invoke-direct {p2, p0}, Lcom/android/camera/motosetting/AniDialog/AniDialog$2;-><init>(Lcom/android/camera/motosetting/AniDialog/AniDialog;)V

    iput-object p2, p0, Lcom/android/camera/motosetting/AniDialog/AniDialog;->mTourMainListener:Landroid/content/DialogInterface$OnKeyListener;

    .line 187
    new-instance p2, Lcom/android/camera/motosetting/AniDialog/AniDialog$3;

    invoke-direct {p2, p0}, Lcom/android/camera/motosetting/AniDialog/AniDialog$3;-><init>(Lcom/android/camera/motosetting/AniDialog/AniDialog;)V

    iput-object p2, p0, Lcom/android/camera/motosetting/AniDialog/AniDialog;->mStep2BackListener:Landroid/content/DialogInterface$OnKeyListener;

    .line 200
    new-instance p2, Lcom/android/camera/motosetting/AniDialog/AniDialog$4;

    invoke-direct {p2, p0}, Lcom/android/camera/motosetting/AniDialog/AniDialog$4;-><init>(Lcom/android/camera/motosetting/AniDialog/AniDialog;)V

    iput-object p2, p0, Lcom/android/camera/motosetting/AniDialog/AniDialog;->mStep3BackListener:Landroid/content/DialogInterface$OnKeyListener;

    .line 213
    new-instance p2, Lcom/android/camera/motosetting/AniDialog/AniDialog$5;

    invoke-direct {p2, p0}, Lcom/android/camera/motosetting/AniDialog/AniDialog$5;-><init>(Lcom/android/camera/motosetting/AniDialog/AniDialog;)V

    iput-object p2, p0, Lcom/android/camera/motosetting/AniDialog/AniDialog;->mStep4BackListener:Landroid/content/DialogInterface$OnKeyListener;

    .line 253
    new-instance p2, Lcom/android/camera/motosetting/AniDialog/AniDialog$6;

    invoke-direct {p2, p0}, Lcom/android/camera/motosetting/AniDialog/AniDialog$6;-><init>(Lcom/android/camera/motosetting/AniDialog/AniDialog;)V

    iput-object p2, p0, Lcom/android/camera/motosetting/AniDialog/AniDialog;->mOnCancellistener:Landroid/content/DialogInterface$OnCancelListener;

    .line 273
    new-instance p2, Lcom/android/camera/motosetting/AniDialog/AniDialog$7;

    invoke-direct {p2, p0}, Lcom/android/camera/motosetting/AniDialog/AniDialog$7;-><init>(Lcom/android/camera/motosetting/AniDialog/AniDialog;)V

    iput-object p2, p0, Lcom/android/camera/motosetting/AniDialog/AniDialog;->mOnClickListener:Landroid/view/View$OnClickListener;

    .line 64
    check-cast p1, Lcom/android/camera/CameraActivity;

    iput-object p1, p0, Lcom/android/camera/motosetting/AniDialog/AniDialog;->mActivity:Lcom/android/camera/CameraActivity;

    .line 65
    iput p3, p0, Lcom/android/camera/motosetting/AniDialog/AniDialog;->display:I

    .line 66
    iput-object p5, p0, Lcom/android/camera/motosetting/AniDialog/AniDialog;->title:Ljava/lang/String;

    .line 67
    iput-object p6, p0, Lcom/android/camera/motosetting/AniDialog/AniDialog;->item:Ljava/lang/String;

    .line 68
    iput-object p7, p0, Lcom/android/camera/motosetting/AniDialog/AniDialog;->detail:Ljava/lang/String;

    .line 69
    iput-object p8, p0, Lcom/android/camera/motosetting/AniDialog/AniDialog;->ok:Ljava/lang/String;

    .line 70
    iput-object p9, p0, Lcom/android/camera/motosetting/AniDialog/AniDialog;->no:Ljava/lang/String;

    .line 71
    iput p4, p0, Lcom/android/camera/motosetting/AniDialog/AniDialog;->mHint:I

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;IILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 10

    const/4 v4, 0x0

    move-object v0, p0

    move-object v1, p1

    move v2, p2

    move v3, p3

    move-object v5, p4

    move-object v6, p5

    move-object/from16 v7, p6

    move-object/from16 v8, p7

    move-object/from16 v9, p8

    .line 59
    invoke-direct/range {v0 .. v9}, Lcom/android/camera/motosetting/AniDialog/AniDialog;-><init>(Landroid/content/Context;IIILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$000(Lcom/android/camera/motosetting/AniDialog/AniDialog;)V
    .locals 0

    .line 39
    invoke-direct {p0}, Lcom/android/camera/motosetting/AniDialog/AniDialog;->showComponents()V

    return-void
.end method

.method static synthetic access$100(Lcom/android/camera/motosetting/AniDialog/AniDialog;)I
    .locals 0

    .line 39
    iget p0, p0, Lcom/android/camera/motosetting/AniDialog/AniDialog;->mType:I

    return p0
.end method

.method static synthetic access$200(Lcom/android/camera/motosetting/AniDialog/AniDialog;)Landroid/os/Handler;
    .locals 0

    .line 39
    iget-object p0, p0, Lcom/android/camera/motosetting/AniDialog/AniDialog;->mHandler:Landroid/os/Handler;

    return-object p0
.end method

.method static synthetic access$300(Lcom/android/camera/motosetting/AniDialog/AniDialog;)Lcom/android/camera/CameraActivity;
    .locals 0

    .line 39
    iget-object p0, p0, Lcom/android/camera/motosetting/AniDialog/AniDialog;->mActivity:Lcom/android/camera/CameraActivity;

    return-object p0
.end method

.method private formatBokehDialogStyle(Lcom/android/camera/motosetting/AniDialog/AniBean;)V
    .locals 4

    .line 526
    invoke-virtual {p1}, Lcom/android/camera/motosetting/AniDialog/AniBean;->getDisplayContent()Ljava/lang/String;

    move-result-object v0

    .line 528
    iget-object v1, p0, Lcom/android/camera/motosetting/AniDialog/AniDialog;->mBokehDialog:Lcom/android/camera/motosetting/AniDialog/BokehDialog;

    if-eqz v1, :cond_0

    .line 529
    invoke-virtual {v1}, Landroid/app/Dialog;->dismiss()V

    .line 531
    :cond_0
    new-instance v1, Lcom/android/camera/motosetting/AniDialog/BokehDialog;

    invoke-virtual {p0}, Landroid/app/Dialog;->getContext()Landroid/content/Context;

    move-result-object v2

    const v3, 0x7f130004

    invoke-direct {v1, v2, v3, v0}, Lcom/android/camera/motosetting/AniDialog/BokehDialog;-><init>(Landroid/content/Context;ILjava/lang/String;)V

    iput-object v1, p0, Lcom/android/camera/motosetting/AniDialog/AniDialog;->mBokehDialog:Lcom/android/camera/motosetting/AniDialog/BokehDialog;

    const/4 v0, 0x0

    .line 533
    invoke-virtual {v1, v0}, Landroid/app/Dialog;->setCancelable(Z)V

    .line 534
    iget-object v0, p0, Lcom/android/camera/motosetting/AniDialog/AniDialog;->mBokehDialog:Lcom/android/camera/motosetting/AniDialog/BokehDialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    .line 535
    invoke-virtual {v0}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v1

    .line 536
    iget-object v2, p0, Lcom/android/camera/motosetting/AniDialog/AniDialog;->mBokehDialog:Lcom/android/camera/motosetting/AniDialog/BokehDialog;

    invoke-virtual {v2}, Landroid/app/Dialog;->show()V

    .line 538
    iget-object v2, p0, Lcom/android/camera/motosetting/AniDialog/AniDialog;->mBokehDialog:Lcom/android/camera/motosetting/AniDialog/BokehDialog;

    invoke-virtual {v2}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v2

    const/16 v3, 0x8

    invoke-virtual {v2, v3, v3}, Landroid/view/Window;->setFlags(II)V

    .line 540
    iget-object v2, p0, Lcom/android/camera/motosetting/AniDialog/AniDialog;->mBokehDialog:Lcom/android/camera/motosetting/AniDialog/BokehDialog;

    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Landroid/app/Dialog;->setCanceledOnTouchOutside(Z)V

    .line 542
    invoke-virtual {p1}, Lcom/android/camera/motosetting/AniDialog/AniBean;->getDialogX()Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    iput v2, v1, Landroid/view/WindowManager$LayoutParams;->x:I

    .line 543
    invoke-virtual {p1}, Lcom/android/camera/motosetting/AniDialog/AniBean;->getDialogY()Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    iput v2, v1, Landroid/view/WindowManager$LayoutParams;->y:I

    .line 544
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "BokehDialog x = "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v3, v1, Landroid/view/WindowManager$LayoutParams;->x:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, ", y = "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v3, v1, Landroid/view/WindowManager$LayoutParams;->y:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "CAM_AniDialog"

    invoke-static {v3, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 546
    invoke-virtual {v0, v1}, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V

    .line 547
    iget-object p0, p0, Lcom/android/camera/motosetting/AniDialog/AniDialog;->mBokehDialog:Lcom/android/camera/motosetting/AniDialog/BokehDialog;

    invoke-virtual {p0}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object p0

    invoke-virtual {p1}, Lcom/android/camera/motosetting/AniDialog/AniBean;->getDialogWidth()Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    invoke-virtual {p1}, Lcom/android/camera/motosetting/AniDialog/AniBean;->getDialogHeight()Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    invoke-virtual {p0, v0, p1}, Landroid/view/Window;->setLayout(II)V

    return-void
.end method

.method private formatDialogStyle(Lcom/android/camera/motosetting/AniDialog/AniBean;ILandroid/view/View$OnClickListener;)V
    .locals 8

    .line 384
    invoke-virtual {p1}, Lcom/android/camera/motosetting/AniDialog/AniBean;->getDisplayContent()Ljava/lang/String;

    move-result-object v3

    .line 385
    invoke-virtual {p1}, Lcom/android/camera/motosetting/AniDialog/AniBean;->getNegativeButtonContent()Ljava/lang/String;

    move-result-object v5

    .line 386
    invoke-virtual {p1}, Lcom/android/camera/motosetting/AniDialog/AniBean;->getPositiveButtonContent()Ljava/lang/String;

    move-result-object v4

    .line 388
    iget-object v0, p0, Lcom/android/camera/motosetting/AniDialog/AniDialog;->mStepDialog:Lcom/android/camera/motosetting/AniDialog/StepDialog;

    if-eqz v0, :cond_0

    .line 389
    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V

    .line 391
    :cond_0
    new-instance v7, Lcom/android/camera/motosetting/AniDialog/StepDialog;

    invoke-virtual {p0}, Landroid/app/Dialog;->getContext()Landroid/content/Context;

    move-result-object v1

    const v2, 0x7f130004

    move-object v0, v7

    move-object v6, p3

    invoke-direct/range {v0 .. v6}, Lcom/android/camera/motosetting/AniDialog/StepDialog;-><init>(Landroid/content/Context;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;)V

    iput-object v7, p0, Lcom/android/camera/motosetting/AniDialog/AniDialog;->mStepDialog:Lcom/android/camera/motosetting/AniDialog/StepDialog;

    const/4 p3, 0x0

    .line 396
    invoke-virtual {v7, p3}, Landroid/app/Dialog;->setCancelable(Z)V

    .line 397
    iget-object p3, p0, Lcom/android/camera/motosetting/AniDialog/AniDialog;->mStepDialog:Lcom/android/camera/motosetting/AniDialog/StepDialog;

    invoke-virtual {p3}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object p3

    .line 398
    invoke-virtual {p3}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v0

    .line 399
    iget-object v1, p0, Lcom/android/camera/motosetting/AniDialog/AniDialog;->mStepDialog:Lcom/android/camera/motosetting/AniDialog/StepDialog;

    invoke-virtual {v1}, Landroid/app/Dialog;->show()V

    .line 401
    iget-object v1, p0, Lcom/android/camera/motosetting/AniDialog/AniDialog;->mStepDialog:Lcom/android/camera/motosetting/AniDialog/StepDialog;

    invoke-virtual {v1}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v1

    const/16 v2, 0x8

    invoke-virtual {v1, v2, v2}, Landroid/view/Window;->setFlags(II)V

    .line 403
    iget-object v1, p0, Lcom/android/camera/motosetting/AniDialog/AniDialog;->mStepDialog:Lcom/android/camera/motosetting/AniDialog/StepDialog;

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/app/Dialog;->setCanceledOnTouchOutside(Z)V

    const/4 v1, 0x2

    if-ne v1, p2, :cond_1

    .line 406
    iget-object p2, p0, Lcom/android/camera/motosetting/AniDialog/AniDialog;->mStepDialog:Lcom/android/camera/motosetting/AniDialog/StepDialog;

    iget-object v1, p0, Lcom/android/camera/motosetting/AniDialog/AniDialog;->mStep2BackListener:Landroid/content/DialogInterface$OnKeyListener;

    invoke-virtual {p2, v1}, Landroid/app/Dialog;->setOnKeyListener(Landroid/content/DialogInterface$OnKeyListener;)V

    goto :goto_0

    :cond_1
    const/4 v1, 0x3

    if-ne v1, p2, :cond_2

    .line 409
    iget-object p2, p0, Lcom/android/camera/motosetting/AniDialog/AniDialog;->mStepDialog:Lcom/android/camera/motosetting/AniDialog/StepDialog;

    iget-object v1, p0, Lcom/android/camera/motosetting/AniDialog/AniDialog;->mStep3BackListener:Landroid/content/DialogInterface$OnKeyListener;

    invoke-virtual {p2, v1}, Landroid/app/Dialog;->setOnKeyListener(Landroid/content/DialogInterface$OnKeyListener;)V

    goto :goto_0

    :cond_2
    const/4 v1, 0x4

    if-ne v1, p2, :cond_3

    .line 412
    iget-object p2, p0, Lcom/android/camera/motosetting/AniDialog/AniDialog;->mStepDialog:Lcom/android/camera/motosetting/AniDialog/StepDialog;

    iget-object v1, p0, Lcom/android/camera/motosetting/AniDialog/AniDialog;->mStep4BackListener:Landroid/content/DialogInterface$OnKeyListener;

    invoke-virtual {p2, v1}, Landroid/app/Dialog;->setOnKeyListener(Landroid/content/DialogInterface$OnKeyListener;)V

    .line 418
    :cond_3
    :goto_0
    invoke-virtual {p1}, Lcom/android/camera/motosetting/AniDialog/AniBean;->getDialogX()Ljava/lang/Integer;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result p2

    iput p2, v0, Landroid/view/WindowManager$LayoutParams;->x:I

    .line 419
    invoke-virtual {p1}, Lcom/android/camera/motosetting/AniDialog/AniBean;->getDialogY()Ljava/lang/Integer;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result p2

    iput p2, v0, Landroid/view/WindowManager$LayoutParams;->y:I

    .line 420
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "x = "

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, v0, Landroid/view/WindowManager$LayoutParams;->x:I

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", y = "

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, v0, Landroid/view/WindowManager$LayoutParams;->y:I

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    const-string v1, "CAM_AniDialog"

    invoke-static {v1, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 422
    invoke-virtual {p3, v0}, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V

    .line 423
    iget-object p0, p0, Lcom/android/camera/motosetting/AniDialog/AniDialog;->mStepDialog:Lcom/android/camera/motosetting/AniDialog/StepDialog;

    invoke-virtual {p0}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object p0

    invoke-virtual {p1}, Lcom/android/camera/motosetting/AniDialog/AniBean;->getDialogWidth()Ljava/lang/Integer;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result p2

    invoke-virtual {p1}, Lcom/android/camera/motosetting/AniDialog/AniBean;->getDialogHeight()Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    invoke-virtual {p0, p2, p1}, Landroid/view/Window;->setLayout(II)V

    return-void
.end method

.method private initView()V
    .locals 7

    const v0, 0x7f090063

    .line 119
    invoke-virtual {p0, v0}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lcom/android/camera/motosetting/AniDialog/AniDialog;->mLayout:Landroid/widget/LinearLayout;

    const v0, 0x7f0901a3

    .line 120
    invoke-virtual {p0, v0}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/android/camera/motosetting/AniDialog/AniDialog;->ivHint:Landroid/widget/ImageView;

    const v0, 0x7f0901a1

    .line 121
    invoke-virtual {p0, v0}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/android/camera/motosetting/AniDialog/AniDialog;->ivClose:Landroid/widget/ImageView;

    const v0, 0x7f0901a2

    .line 122
    invoke-virtual {p0, v0}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/android/camera/motosetting/AniDialog/AniDialog;->ivDisplay:Landroid/widget/ImageView;

    const v0, 0x7f09039e

    .line 123
    invoke-virtual {p0, v0}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/android/camera/motosetting/AniDialog/AniDialog;->tvTitle:Landroid/widget/TextView;

    const v0, 0x7f090393

    .line 124
    invoke-virtual {p0, v0}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/android/camera/motosetting/AniDialog/AniDialog;->tvItem:Landroid/widget/TextView;

    const v0, 0x7f090392

    .line 125
    invoke-virtual {p0, v0}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/android/camera/motosetting/AniDialog/AniDialog;->tvDetail:Landroid/widget/TextView;

    const v0, 0x7f090397

    .line 126
    invoke-virtual {p0, v0}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/android/camera/motosetting/AniDialog/AniDialog;->tvOK:Landroid/widget/TextView;

    const v0, 0x7f090396

    .line 127
    invoke-virtual {p0, v0}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/android/camera/motosetting/AniDialog/AniDialog;->tvNo:Landroid/widget/TextView;

    .line 128
    iget-object v0, p0, Lcom/android/camera/motosetting/AniDialog/AniDialog;->mLayout:Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/android/camera/motosetting/AniDialog/AniDialog;->mOnClickListener:Landroid/view/View$OnClickListener;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 129
    iget-object v0, p0, Lcom/android/camera/motosetting/AniDialog/AniDialog;->ivClose:Landroid/widget/ImageView;

    iget-object v1, p0, Lcom/android/camera/motosetting/AniDialog/AniDialog;->mOnClickListener:Landroid/view/View$OnClickListener;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 130
    iget-object v0, p0, Lcom/android/camera/motosetting/AniDialog/AniDialog;->tvOK:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/android/camera/motosetting/AniDialog/AniDialog;->mOnClickListener:Landroid/view/View$OnClickListener;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 131
    iget-object v0, p0, Lcom/android/camera/motosetting/AniDialog/AniDialog;->tvNo:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/android/camera/motosetting/AniDialog/AniDialog;->mOnClickListener:Landroid/view/View$OnClickListener;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 133
    iget-object v0, p0, Lcom/android/camera/motosetting/AniDialog/AniDialog;->mOnCancellistener:Landroid/content/DialogInterface$OnCancelListener;

    invoke-virtual {p0, v0}, Landroid/app/Dialog;->setOnCancelListener(Landroid/content/DialogInterface$OnCancelListener;)V

    .line 134
    invoke-virtual {p0}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    .line 135
    invoke-virtual {v0}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v1

    .line 136
    invoke-virtual {p0}, Landroid/app/Dialog;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v2

    iput-object v2, p0, Lcom/android/camera/motosetting/AniDialog/AniDialog;->d:Landroid/util/DisplayMetrics;

    .line 137
    iget v3, v2, Landroid/util/DisplayMetrics;->widthPixels:I

    int-to-double v3, v3

    const-wide v5, 0x3fe999999999999aL    # 0.8

    mul-double/2addr v3, v5

    double-to-int v3, v3

    iput v3, v1, Landroid/view/WindowManager$LayoutParams;->width:I

    .line 138
    iget v2, v2, Landroid/util/DisplayMetrics;->heightPixels:I

    int-to-double v2, v2

    const-wide v4, 0x3fe0a3d70a3d70a4L    # 0.52

    mul-double/2addr v2, v4

    double-to-int v2, v2

    iput v2, v1, Landroid/view/WindowManager$LayoutParams;->height:I

    .line 139
    invoke-virtual {v0, v1}, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V

    .line 140
    new-instance v0, Landroid/os/Handler;

    invoke-direct {v0}, Landroid/os/Handler;-><init>()V

    iput-object v0, p0, Lcom/android/camera/motosetting/AniDialog/AniDialog;->mHandler:Landroid/os/Handler;

    .line 141
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "width = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/camera/motosetting/AniDialog/AniDialog;->d:Landroid/util/DisplayMetrics;

    iget v1, v1, Landroid/util/DisplayMetrics;->widthPixels:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", height = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lcom/android/camera/motosetting/AniDialog/AniDialog;->d:Landroid/util/DisplayMetrics;

    iget p0, p0, Landroid/util/DisplayMetrics;->heightPixels:I

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "CAM_AniDialog"

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method private setValue(IILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 149
    iget-object v0, p0, Lcom/android/camera/motosetting/AniDialog/AniDialog;->ivDisplay:Landroid/widget/ImageView;

    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setImageResource(I)V

    const/4 p1, 0x0

    if-eqz p2, :cond_0

    .line 151
    iget-object v0, p0, Lcom/android/camera/motosetting/AniDialog/AniDialog;->ivHint:Landroid/widget/ImageView;

    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 152
    iget-object p1, p0, Lcom/android/camera/motosetting/AniDialog/AniDialog;->ivHint:Landroid/widget/ImageView;

    invoke-virtual {p1, p2}, Landroid/widget/ImageView;->setImageResource(I)V

    goto :goto_0

    .line 153
    :cond_0
    iget p2, p0, Lcom/android/camera/motosetting/AniDialog/AniDialog;->mHint:I

    if-eqz p2, :cond_1

    .line 154
    iget-object p2, p0, Lcom/android/camera/motosetting/AniDialog/AniDialog;->ivHint:Landroid/widget/ImageView;

    invoke-virtual {p2, p1}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 155
    iget-object p1, p0, Lcom/android/camera/motosetting/AniDialog/AniDialog;->ivHint:Landroid/widget/ImageView;

    iget p2, p0, Lcom/android/camera/motosetting/AniDialog/AniDialog;->mHint:I

    invoke-virtual {p1, p2}, Landroid/widget/ImageView;->setImageResource(I)V

    goto :goto_0

    .line 157
    :cond_1
    iget-object p1, p0, Lcom/android/camera/motosetting/AniDialog/AniDialog;->ivHint:Landroid/widget/ImageView;

    const/16 p2, 0x8

    invoke-virtual {p1, p2}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 159
    :goto_0
    iget-object p1, p0, Lcom/android/camera/motosetting/AniDialog/AniDialog;->tvTitle:Landroid/widget/TextView;

    invoke-virtual {p1, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 160
    iget-object p1, p0, Lcom/android/camera/motosetting/AniDialog/AniDialog;->tvItem:Landroid/widget/TextView;

    invoke-virtual {p1, p4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 161
    iget-object p1, p0, Lcom/android/camera/motosetting/AniDialog/AniDialog;->tvDetail:Landroid/widget/TextView;

    invoke-virtual {p1, p5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 162
    iget-object p1, p0, Lcom/android/camera/motosetting/AniDialog/AniDialog;->tvOK:Landroid/widget/TextView;

    invoke-virtual {p1, p6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const-string p1, ""

    if-eqz p7, :cond_2

    .line 163
    invoke-virtual {p1, p7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_2

    .line 164
    iget-object p0, p0, Lcom/android/camera/motosetting/AniDialog/AniDialog;->tvNo:Landroid/widget/TextView;

    invoke-virtual {p0, p7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_1

    .line 166
    :cond_2
    iget-object p0, p0, Lcom/android/camera/motosetting/AniDialog/AniDialog;->tvNo:Landroid/widget/TextView;

    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :goto_1
    return-void
.end method

.method private setValue(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 8

    const/4 v2, 0x0

    move-object v0, p0

    move v1, p1

    move-object v3, p2

    move-object v4, p3

    move-object v5, p4

    move-object v6, p5

    move-object v7, p6

    .line 145
    invoke-direct/range {v0 .. v7}, Lcom/android/camera/motosetting/AniDialog/AniDialog;->setValue(IILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private showComponents()V
    .locals 3

    .line 317
    iget-object v0, p0, Lcom/android/camera/motosetting/AniDialog/AniDialog;->mActivity:Lcom/android/camera/CameraActivity;

    if-eqz v0, :cond_3

    const v1, 0x7f09016a

    .line 319
    invoke-virtual {v0, v1}, Landroidx/appcompat/app/AppCompatActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 321
    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 324
    :cond_0
    iget-object v0, p0, Lcom/android/camera/motosetting/AniDialog/AniDialog;->mActivity:Lcom/android/camera/CameraActivity;

    const v2, 0x7f090144

    invoke-virtual {v0, v2}, Landroidx/appcompat/app/AppCompatActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 326
    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 329
    :cond_1
    iget-object v0, p0, Lcom/android/camera/motosetting/AniDialog/AniDialog;->mActivity:Lcom/android/camera/CameraActivity;

    const v2, 0x7f0903d3

    invoke-virtual {v0, v2}, Landroidx/appcompat/app/AppCompatActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 331
    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 334
    :cond_2
    iget-object v0, p0, Lcom/android/camera/motosetting/AniDialog/AniDialog;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCurrentModule()Lcom/android/camera/CaptureModule;

    move-result-object v0

    if-eqz v0, :cond_3

    .line 335
    iget-object p0, p0, Lcom/android/camera/motosetting/AniDialog/AniDialog;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getCurrentModule()Lcom/android/camera/CaptureModule;

    move-result-object p0

    invoke-virtual {p0, v1}, Lcom/android/camera/CaptureModule;->setIsOpenDialog(Z)V

    :cond_3
    return-void
.end method


# virtual methods
.method public buildBokeh(Ljava/lang/String;FF)Lcom/android/camera/motosetting/AniDialog/AniBean;
    .locals 3

    .line 551
    new-instance v0, Lcom/android/camera/motosetting/AniDialog/AniBean;

    invoke-direct {v0}, Lcom/android/camera/motosetting/AniDialog/AniBean;-><init>()V

    .line 552
    invoke-virtual {v0, p1}, Lcom/android/camera/motosetting/AniDialog/AniBean;->setDisplayContent(Ljava/lang/String;)V

    .line 553
    invoke-virtual {p0}, Landroid/app/Dialog;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f070434

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v1

    int-to-float v1, v1

    .line 554
    invoke-static {p1, v1}, Lcom/android/camera/util/CameraUtil;->measureTextFormStr(Ljava/lang/String;F)I

    move-result p1

    add-int/lit8 p1, p1, 0xc

    .line 555
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/android/camera/motosetting/AniDialog/AniBean;->setDialogWidth(Ljava/lang/Integer;)V

    .line 556
    iget-object p0, p0, Lcom/android/camera/motosetting/AniDialog/AniDialog;->d:Landroid/util/DisplayMetrics;

    iget p0, p0, Landroid/util/DisplayMetrics;->heightPixels:I

    int-to-double p0, p0

    const-wide v1, 0x3fa70a3d70a3d70aL    # 0.045

    mul-double/2addr p0, v1

    double-to-int p0, p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-virtual {v0, p0}, Lcom/android/camera/motosetting/AniDialog/AniBean;->setDialogHeight(Ljava/lang/Integer;)V

    float-to-int p0, p2

    .line 558
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-virtual {v0, p0}, Lcom/android/camera/motosetting/AniDialog/AniBean;->setDialogX(Ljava/lang/Integer;)V

    float-to-int p0, p3

    .line 559
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-virtual {v0, p0}, Lcom/android/camera/motosetting/AniDialog/AniBean;->setDialogY(Ljava/lang/Integer;)V

    return-object v0
.end method

.method public buildTourStep(Ljava/lang/String;ILjava/lang/String;FF)Lcom/android/camera/motosetting/AniDialog/AniBean;
    .locals 7

    const/4 v6, 0x0

    move-object v0, p0

    move-object v1, p1

    move v2, p2

    move-object v3, p3

    move v4, p4

    move v5, p5

    .line 342
    invoke-virtual/range {v0 .. v6}, Lcom/android/camera/motosetting/AniDialog/AniDialog;->buildTourStep(Ljava/lang/String;ILjava/lang/String;FFZ)Lcom/android/camera/motosetting/AniDialog/AniBean;

    move-result-object p0

    return-object p0
.end method

.method public buildTourStep(Ljava/lang/String;ILjava/lang/String;FFZ)Lcom/android/camera/motosetting/AniDialog/AniBean;
    .locals 7

    .line 346
    new-instance v0, Lcom/android/camera/motosetting/AniDialog/AniBean;

    invoke-direct {v0}, Lcom/android/camera/motosetting/AniDialog/AniBean;-><init>()V

    .line 347
    invoke-virtual {v0, p1}, Lcom/android/camera/motosetting/AniDialog/AniBean;->setDisplayContent(Ljava/lang/String;)V

    const/16 p1, 0x14

    .line 348
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/android/camera/motosetting/AniDialog/AniBean;->setContentLeft(Ljava/lang/Integer;)V

    .line 349
    invoke-virtual {v0, p1}, Lcom/android/camera/motosetting/AniDialog/AniBean;->setContentRight(Ljava/lang/Integer;)V

    const/16 p1, 0xf

    .line 350
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/android/camera/motosetting/AniDialog/AniBean;->setContentTop(Ljava/lang/Integer;)V

    const/4 p1, 0x0

    .line 351
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/android/camera/motosetting/AniDialog/AniBean;->setContentBottom(Ljava/lang/Integer;)V

    const/16 v1, 0xa

    .line 352
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/camera/motosetting/AniDialog/AniBean;->setContentSize(Ljava/lang/Integer;)V

    const/high16 v2, -0x1000000

    .line 353
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/android/camera/motosetting/AniDialog/AniBean;->setContentColor(Ljava/lang/Integer;)V

    .line 355
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, "/4"

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Lcom/android/camera/motosetting/AniDialog/AniBean;->setNegativeButtonContent(Ljava/lang/String;)V

    .line 356
    invoke-virtual {v0, v2}, Lcom/android/camera/motosetting/AniDialog/AniBean;->setNegativeBtnColor(Ljava/lang/Integer;)V

    .line 357
    invoke-virtual {v0, v1}, Lcom/android/camera/motosetting/AniDialog/AniBean;->setNegativeBtnSize(Ljava/lang/Integer;)V

    .line 358
    iget-object p2, p0, Lcom/android/camera/motosetting/AniDialog/AniDialog;->d:Landroid/util/DisplayMetrics;

    iget p2, p2, Landroid/util/DisplayMetrics;->widthPixels:I

    int-to-double v3, p2

    const-wide v5, 0x3fa999999999999aL    # 0.05

    mul-double/2addr v3, v5

    double-to-int p2, v3

    neg-int p2, p2

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-virtual {v0, p2}, Lcom/android/camera/motosetting/AniDialog/AniBean;->setNegativeBtnParaMarginLeft(Ljava/lang/Integer;)V

    .line 359
    iget-object p2, p0, Lcom/android/camera/motosetting/AniDialog/AniDialog;->d:Landroid/util/DisplayMetrics;

    iget p2, p2, Landroid/util/DisplayMetrics;->widthPixels:I

    int-to-double v3, p2

    const-wide v5, 0x3fb999999999999aL    # 0.1

    mul-double/2addr v3, v5

    double-to-int p2, v3

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-virtual {v0, p2}, Lcom/android/camera/motosetting/AniDialog/AniBean;->setNegativeBtnParaMarginRight(Ljava/lang/Integer;)V

    .line 360
    invoke-virtual {v0, p1}, Lcom/android/camera/motosetting/AniDialog/AniBean;->setNegativeBtnParaMarginTop(Ljava/lang/Integer;)V

    .line 361
    invoke-virtual {v0, p1}, Lcom/android/camera/motosetting/AniDialog/AniBean;->setNegativeBtnParaMarginBottom(Ljava/lang/Integer;)V

    .line 363
    invoke-virtual {v0, p3}, Lcom/android/camera/motosetting/AniDialog/AniBean;->setPositiveButtonContent(Ljava/lang/String;)V

    .line 364
    invoke-virtual {v0, v2}, Lcom/android/camera/motosetting/AniDialog/AniBean;->setPositiveBtnColor(Ljava/lang/Integer;)V

    const/16 p2, 0xc

    .line 365
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-virtual {v0, p2}, Lcom/android/camera/motosetting/AniDialog/AniBean;->setPositiveBtnSize(Ljava/lang/Integer;)V

    .line 366
    invoke-virtual {v0, p1}, Lcom/android/camera/motosetting/AniDialog/AniBean;->setPositiveBtnParaMarginLeft(Ljava/lang/Integer;)V

    .line 367
    iget-object p2, p0, Lcom/android/camera/motosetting/AniDialog/AniDialog;->d:Landroid/util/DisplayMetrics;

    iget p2, p2, Landroid/util/DisplayMetrics;->widthPixels:I

    int-to-double p2, p2

    const-wide/16 v1, 0x0

    mul-double/2addr p2, v1

    double-to-int p2, p2

    neg-int p2, p2

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-virtual {v0, p2}, Lcom/android/camera/motosetting/AniDialog/AniBean;->setPositiveBtnParaMarginRight(Ljava/lang/Integer;)V

    .line 368
    invoke-virtual {v0, p1}, Lcom/android/camera/motosetting/AniDialog/AniBean;->setPositiveBtnParaMarginTop(Ljava/lang/Integer;)V

    .line 369
    invoke-virtual {v0, p1}, Lcom/android/camera/motosetting/AniDialog/AniBean;->setPositiveBtnParaMarginBottom(Ljava/lang/Integer;)V

    if-eqz p6, :cond_0

    .line 371
    iget-object p1, p0, Lcom/android/camera/motosetting/AniDialog/AniDialog;->d:Landroid/util/DisplayMetrics;

    iget p1, p1, Landroid/util/DisplayMetrics;->widthPixels:I

    int-to-double p1, p1

    const-wide v1, 0x3fdeb851eb851eb8L    # 0.48

    mul-double/2addr p1, v1

    double-to-int p1, p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/android/camera/motosetting/AniDialog/AniBean;->setDialogWidth(Ljava/lang/Integer;)V

    .line 372
    iget-object p0, p0, Lcom/android/camera/motosetting/AniDialog/AniDialog;->d:Landroid/util/DisplayMetrics;

    iget p0, p0, Landroid/util/DisplayMetrics;->heightPixels:I

    int-to-double p0, p0

    const-wide p2, 0x3fb1eb851eb851ecL    # 0.07

    mul-double/2addr p0, p2

    double-to-int p0, p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-virtual {v0, p0}, Lcom/android/camera/motosetting/AniDialog/AniBean;->setDialogHeight(Ljava/lang/Integer;)V

    goto :goto_0

    .line 374
    :cond_0
    iget-object p1, p0, Lcom/android/camera/motosetting/AniDialog/AniDialog;->d:Landroid/util/DisplayMetrics;

    iget p1, p1, Landroid/util/DisplayMetrics;->widthPixels:I

    int-to-double p1, p1

    const-wide v1, 0x3fdd70a3d70a3d71L    # 0.46

    mul-double/2addr p1, v1

    double-to-int p1, p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/android/camera/motosetting/AniDialog/AniBean;->setDialogWidth(Ljava/lang/Integer;)V

    .line 375
    iget-object p0, p0, Lcom/android/camera/motosetting/AniDialog/AniDialog;->d:Landroid/util/DisplayMetrics;

    iget p0, p0, Landroid/util/DisplayMetrics;->heightPixels:I

    int-to-double p0, p0

    const-wide p2, 0x3fbc28f5c28f5c29L    # 0.11

    mul-double/2addr p0, p2

    double-to-int p0, p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-virtual {v0, p0}, Lcom/android/camera/motosetting/AniDialog/AniBean;->setDialogHeight(Ljava/lang/Integer;)V

    :goto_0
    float-to-int p0, p4

    .line 378
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-virtual {v0, p0}, Lcom/android/camera/motosetting/AniDialog/AniBean;->setDialogX(Ljava/lang/Integer;)V

    float-to-int p0, p5

    .line 379
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-virtual {v0, p0}, Lcom/android/camera/motosetting/AniDialog/AniBean;->setDialogY(Ljava/lang/Integer;)V

    return-object v0
.end method

.method public closeBokehDialog()V
    .locals 2

    const-string v0, "CAM_AniDialog"

    .line 567
    :try_start_0
    iget-object v1, p0, Lcom/android/camera/motosetting/AniDialog/AniDialog;->mBokehDialog:Lcom/android/camera/motosetting/AniDialog/BokehDialog;

    if-eqz v1, :cond_0

    const-string v1, "closeBokehDialog"

    .line 568
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 569
    iget-object p0, p0, Lcom/android/camera/motosetting/AniDialog/AniDialog;->mBokehDialog:Lcom/android/camera/motosetting/AniDialog/BokehDialog;

    invoke-virtual {p0}, Landroid/app/Dialog;->dismiss()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    const-string v1, "closeBokehDialog, systemerr:"

    .line 572
    invoke-static {v0, v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_0
    :goto_0
    return-void
.end method

.method public closeDialog()V
    .locals 3

    const-string v0, "CAM_AniDialog"

    .line 506
    :try_start_0
    iget-object v1, p0, Lcom/android/camera/motosetting/AniDialog/AniDialog;->alertDialog:Landroid/app/AlertDialog;

    if-eqz v1, :cond_0

    const-string v1, "closeNotNowDialog"

    .line 507
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 508
    iget-object v1, p0, Lcom/android/camera/motosetting/AniDialog/AniDialog;->alertDialog:Landroid/app/AlertDialog;

    invoke-virtual {v1}, Landroid/app/AlertDialog;->dismiss()V

    .line 510
    :cond_0
    iget-object p0, p0, Lcom/android/camera/motosetting/AniDialog/AniDialog;->mStepDialog:Lcom/android/camera/motosetting/AniDialog/StepDialog;

    if-eqz p0, :cond_1

    .line 511
    invoke-virtual {p0}, Landroid/app/Dialog;->dismiss()V

    .line 512
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object p0

    if-eqz p0, :cond_1

    .line 513
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object p0

    const-string v1, "pref_camera2_playtutorial_key"

    const-string v2, "off"

    invoke-virtual {p0, v1, v2}, Lcom/android/camera/SettingsManager;->setValue(Ljava/lang/String;Ljava/lang/String;)Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    const-string v1, "closeDialog, systemerr:"

    .line 517
    invoke-static {v0, v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_1
    :goto_0
    return-void
.end method

.method public dialogAnimation1(Lcom/android/camera/motosetting/AniDialog/AniBean;)V
    .locals 2

    .line 427
    new-instance v0, Lcom/android/camera/motosetting/AniDialog/AniDialog$8;

    invoke-direct {v0, p0}, Lcom/android/camera/motosetting/AniDialog/AniDialog$8;-><init>(Lcom/android/camera/motosetting/AniDialog/AniDialog;)V

    const/4 v1, 0x1

    invoke-direct {p0, p1, v1, v0}, Lcom/android/camera/motosetting/AniDialog/AniDialog;->formatDialogStyle(Lcom/android/camera/motosetting/AniDialog/AniBean;ILandroid/view/View$OnClickListener;)V

    return-void
.end method

.method public dialogAnimation2(Lcom/android/camera/motosetting/AniDialog/AniBean;)V
    .locals 2

    .line 438
    new-instance v0, Lcom/android/camera/motosetting/AniDialog/AniDialog$9;

    invoke-direct {v0, p0}, Lcom/android/camera/motosetting/AniDialog/AniDialog$9;-><init>(Lcom/android/camera/motosetting/AniDialog/AniDialog;)V

    const/4 v1, 0x2

    invoke-direct {p0, p1, v1, v0}, Lcom/android/camera/motosetting/AniDialog/AniDialog;->formatDialogStyle(Lcom/android/camera/motosetting/AniDialog/AniBean;ILandroid/view/View$OnClickListener;)V

    return-void
.end method

.method public dialogAnimation3(Lcom/android/camera/motosetting/AniDialog/AniBean;)V
    .locals 2

    .line 448
    new-instance v0, Lcom/android/camera/motosetting/AniDialog/AniDialog$10;

    invoke-direct {v0, p0}, Lcom/android/camera/motosetting/AniDialog/AniDialog$10;-><init>(Lcom/android/camera/motosetting/AniDialog/AniDialog;)V

    const/4 v1, 0x3

    invoke-direct {p0, p1, v1, v0}, Lcom/android/camera/motosetting/AniDialog/AniDialog;->formatDialogStyle(Lcom/android/camera/motosetting/AniDialog/AniBean;ILandroid/view/View$OnClickListener;)V

    return-void
.end method

.method public dialogAnimation4(Lcom/android/camera/motosetting/AniDialog/AniBean;)V
    .locals 2

    .line 464
    new-instance v0, Lcom/android/camera/motosetting/AniDialog/AniDialog$11;

    invoke-direct {v0, p0}, Lcom/android/camera/motosetting/AniDialog/AniDialog$11;-><init>(Lcom/android/camera/motosetting/AniDialog/AniDialog;)V

    const/4 v1, 0x4

    invoke-direct {p0, p1, v1, v0}, Lcom/android/camera/motosetting/AniDialog/AniDialog;->formatDialogStyle(Lcom/android/camera/motosetting/AniDialog/AniBean;ILandroid/view/View$OnClickListener;)V

    return-void
.end method

.method public dialogAnimationNotNow(Lcom/android/camera/motosetting/AniDialog/AniBean;)V
    .locals 5

    .line 476
    invoke-virtual {p1}, Lcom/android/camera/motosetting/AniDialog/AniBean;->getDisplayContent()Ljava/lang/String;

    move-result-object v0

    .line 477
    new-instance v1, Landroid/widget/TextView;

    invoke-virtual {p0}, Landroid/app/Dialog;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 478
    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 479
    invoke-virtual {p1}, Lcom/android/camera/motosetting/AniDialog/AniBean;->getContentLeft()Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    invoke-virtual {p1}, Lcom/android/camera/motosetting/AniDialog/AniBean;->getContentRight()Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    invoke-virtual {p1}, Lcom/android/camera/motosetting/AniDialog/AniBean;->getContentTop()Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    invoke-virtual {p1}, Lcom/android/camera/motosetting/AniDialog/AniBean;->getContentBottom()Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    invoke-virtual {v1, v0, v2, v3, v4}, Landroid/widget/TextView;->setPadding(IIII)V

    const/4 v0, 0x3

    .line 480
    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setGravity(I)V

    .line 482
    iget-object v0, p0, Lcom/android/camera/motosetting/AniDialog/AniDialog;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v2, 0x7f0700c2

    invoke-virtual {v0, v2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v0

    int-to-float v0, v0

    const/4 v2, 0x1

    invoke-virtual {v1, v2, v0}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 483
    invoke-virtual {p1}, Lcom/android/camera/motosetting/AniDialog/AniBean;->getContentColor()Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 485
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-virtual {p0}, Landroid/app/Dialog;->getContext()Landroid/content/Context;

    move-result-object v3

    const v4, 0x7f130004

    invoke-direct {v0, v3, v4}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;I)V

    const-string v3, ""

    .line 486
    invoke-virtual {v0, v3}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    .line 487
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v0

    iput-object v0, p0, Lcom/android/camera/motosetting/AniDialog/AniDialog;->alertDialog:Landroid/app/AlertDialog;

    .line 488
    invoke-virtual {v0}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    .line 489
    invoke-virtual {v0}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v3

    .line 490
    iget-object v4, p0, Lcom/android/camera/motosetting/AniDialog/AniDialog;->alertDialog:Landroid/app/AlertDialog;

    invoke-virtual {v4, v1}, Landroid/app/AlertDialog;->setCustomTitle(Landroid/view/View;)V

    .line 491
    iget-object v1, p0, Lcom/android/camera/motosetting/AniDialog/AniDialog;->alertDialog:Landroid/app/AlertDialog;

    invoke-virtual {v1, v2}, Landroid/app/AlertDialog;->setCancelable(Z)V

    .line 492
    iget-object v1, p0, Lcom/android/camera/motosetting/AniDialog/AniDialog;->alertDialog:Landroid/app/AlertDialog;

    invoke-virtual {v1}, Landroid/app/AlertDialog;->show()V

    .line 494
    iget-object v1, p0, Lcom/android/camera/motosetting/AniDialog/AniDialog;->alertDialog:Landroid/app/AlertDialog;

    invoke-virtual {v1}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object v1

    const/16 v4, 0x8

    invoke-virtual {v1, v4, v4}, Landroid/view/Window;->setFlags(II)V

    .line 496
    iget-object v1, p0, Lcom/android/camera/motosetting/AniDialog/AniDialog;->alertDialog:Landroid/app/AlertDialog;

    invoke-virtual {v1, v2}, Landroid/app/AlertDialog;->setCanceledOnTouchOutside(Z)V

    .line 497
    invoke-virtual {p1}, Lcom/android/camera/motosetting/AniDialog/AniBean;->getDialogX()Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    iput v1, v3, Landroid/view/WindowManager$LayoutParams;->x:I

    .line 498
    invoke-virtual {p1}, Lcom/android/camera/motosetting/AniDialog/AniBean;->getDialogY()Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    iput v1, v3, Landroid/view/WindowManager$LayoutParams;->y:I

    .line 500
    invoke-virtual {v0, v3}, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V

    .line 501
    iget-object p0, p0, Lcom/android/camera/motosetting/AniDialog/AniDialog;->alertDialog:Landroid/app/AlertDialog;

    invoke-virtual {p0}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object p0

    invoke-virtual {p1}, Lcom/android/camera/motosetting/AniDialog/AniBean;->getDialogWidth()Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    invoke-virtual {p1}, Lcom/android/camera/motosetting/AniDialog/AniBean;->getDialogHeight()Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    invoke-virtual {p0, v0, p1}, Landroid/view/Window;->setLayout(II)V

    return-void
.end method

.method public isRtl()Z
    .locals 1

    .line 172
    invoke-virtual {p0}, Landroid/app/Dialog;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Configuration;->getLayoutDirection()I

    move-result p0

    const/4 v0, 0x1

    if-ne p0, v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public isStepDialogShowing()Z
    .locals 1

    .line 522
    iget-object v0, p0, Lcom/android/camera/motosetting/AniDialog/AniDialog;->alertDialog:Landroid/app/AlertDialog;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/app/AlertDialog;->isShowing()Z

    move-result v0

    if-nez v0, :cond_1

    :cond_0
    iget-object p0, p0, Lcom/android/camera/motosetting/AniDialog/AniDialog;->mStepDialog:Lcom/android/camera/motosetting/AniDialog/StepDialog;

    if-eqz p0, :cond_2

    invoke-virtual {p0}, Landroid/app/Dialog;->isShowing()Z

    move-result p0

    if-eqz p0, :cond_2

    :cond_1
    const/4 p0, 0x1

    goto :goto_0

    :cond_2
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 7

    .line 84
    invoke-super {p0, p1}, Landroid/app/Dialog;->onCreate(Landroid/os/Bundle;)V

    const p1, 0x7f0c0021

    .line 85
    invoke-virtual {p0, p1}, Landroid/app/Dialog;->setContentView(I)V

    .line 87
    invoke-direct {p0}, Lcom/android/camera/motosetting/AniDialog/AniDialog;->initView()V

    .line 88
    iget v1, p0, Lcom/android/camera/motosetting/AniDialog/AniDialog;->display:I

    iget-object v2, p0, Lcom/android/camera/motosetting/AniDialog/AniDialog;->title:Ljava/lang/String;

    iget-object v3, p0, Lcom/android/camera/motosetting/AniDialog/AniDialog;->item:Ljava/lang/String;

    iget-object v4, p0, Lcom/android/camera/motosetting/AniDialog/AniDialog;->detail:Ljava/lang/String;

    iget-object v5, p0, Lcom/android/camera/motosetting/AniDialog/AniDialog;->ok:Ljava/lang/String;

    iget-object v6, p0, Lcom/android/camera/motosetting/AniDialog/AniDialog;->no:Ljava/lang/String;

    move-object v0, p0

    invoke-direct/range {v0 .. v6}, Lcom/android/camera/motosetting/AniDialog/AniDialog;->setValue(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const/4 p1, 0x1

    .line 89
    iget v0, p0, Lcom/android/camera/motosetting/AniDialog/AniDialog;->mType:I

    if-ne p1, v0, :cond_0

    goto :goto_0

    .line 92
    :cond_0
    iget-object p1, p0, Lcom/android/camera/motosetting/AniDialog/AniDialog;->mTourMainListener:Landroid/content/DialogInterface$OnKeyListener;

    invoke-virtual {p0, p1}, Landroid/app/Dialog;->setOnKeyListener(Landroid/content/DialogInterface$OnKeyListener;)V

    .line 94
    :goto_0
    invoke-virtual {p0}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object p1

    new-instance v0, Lcom/android/camera/motosetting/AniDialog/AniDialog$1;

    invoke-direct {v0, p0}, Lcom/android/camera/motosetting/AniDialog/AniDialog$1;-><init>(Lcom/android/camera/motosetting/AniDialog/AniDialog;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    return-void
.end method

.method public onPause()V
    .locals 1

    .line 113
    iget-object v0, p0, Lcom/android/camera/motosetting/AniDialog/AniDialog;->mDialog:Landroid/app/AlertDialog;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/app/AlertDialog;->dismiss()V

    .line 114
    :cond_0
    iget-object v0, p0, Lcom/android/camera/motosetting/AniDialog/AniDialog;->mStepDialog:Lcom/android/camera/motosetting/AniDialog/StepDialog;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V

    .line 115
    :cond_1
    iget-object p0, p0, Lcom/android/camera/motosetting/AniDialog/AniDialog;->mBokehDialog:Lcom/android/camera/motosetting/AniDialog/BokehDialog;

    if-eqz p0, :cond_2

    invoke-virtual {p0}, Landroid/app/Dialog;->dismiss()V

    :cond_2
    return-void
.end method

.method public setDialogType(I)V
    .locals 0

    .line 79
    iput p1, p0, Lcom/android/camera/motosetting/AniDialog/AniDialog;->mType:I

    return-void
.end method

.method public showBokehDialog()V
    .locals 3

    .line 563
    invoke-virtual {p0}, Landroid/app/Dialog;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f1200b7

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v0

    const/high16 v1, 0x43870000    # 270.0f

    const/high16 v2, -0x3c060000    # -500.0f

    invoke-virtual {p0, v0, v1, v2}, Lcom/android/camera/motosetting/AniDialog/AniDialog;->buildBokeh(Ljava/lang/String;FF)Lcom/android/camera/motosetting/AniDialog/AniBean;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/camera/motosetting/AniDialog/AniDialog;->formatBokehDialogStyle(Lcom/android/camera/motosetting/AniDialog/AniBean;)V

    return-void
.end method
