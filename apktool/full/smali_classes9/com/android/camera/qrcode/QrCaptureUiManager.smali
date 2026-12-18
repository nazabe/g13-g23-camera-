.class public Lcom/android/camera/qrcode/QrCaptureUiManager;
.super Ljava/lang/Object;
.source "QrCaptureUiManager.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/camera/qrcode/QrCaptureUiManager$DialAndEmailActionAdapter;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "QrCaptureUiManager"


# instance fields
.field private activity:Lcom/android/camera/CameraActivity;

.field private barcodeAnimView:Lcom/android/camera/qrcode/widget/DecodeResultAnimationView;

.field public barcodeBitmap:Landroid/graphics/Bitmap;

.field private barcodeContentView:Landroid/widget/TextView;

.field private barcodeImageView:Landroid/widget/ImageView;

.field private barcodeMenuClickListener:Landroid/view/View$OnClickListener;

.field private barcodeMenuView:Landroid/widget/ImageView;

.field private barcodeResultClickListener:Landroid/view/View$OnClickListener;

.field private barcodeTypeView:Landroid/widget/TextView;

.field private lastResult:Lcom/google/zxing/Result;

.field private mActionDialog:Lcom/android/camera/qrcode/widget/BottomPopupDialog;

.field private mDialAndEmailDialog:Lcom/android/camera/qrcode/widget/BottomPopupDialog;

.field private mQrMainHandler:Lcom/android/camera/qrcode/QrCaptureUiHandler;

.field private mWifiSaveDialog:Lcom/android/camera/qrcode/widget/BottomPopupDialog;

.field private previewData:[B

.field private previewHandler:Landroid/os/Handler;

.field private previewMessage:I

.field private resultHandler:Lcom/android/camera/qrcode/result/ResultHandler;

.field private resultView:Landroidx/constraintlayout/widget/ConstraintLayout;


# direct methods
.method public constructor <init>(Lcom/android/camera/CameraActivity;)V
    .locals 1

    .line 90
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 81
    iput-object v0, p0, Lcom/android/camera/qrcode/QrCaptureUiManager;->previewData:[B

    .line 165
    new-instance v0, Lcom/android/camera/qrcode/QrCaptureUiManager$2;

    invoke-direct {v0, p0}, Lcom/android/camera/qrcode/QrCaptureUiManager$2;-><init>(Lcom/android/camera/qrcode/QrCaptureUiManager;)V

    iput-object v0, p0, Lcom/android/camera/qrcode/QrCaptureUiManager;->barcodeResultClickListener:Landroid/view/View$OnClickListener;

    .line 180
    new-instance v0, Lcom/android/camera/qrcode/QrCaptureUiManager$3;

    invoke-direct {v0, p0}, Lcom/android/camera/qrcode/QrCaptureUiManager$3;-><init>(Lcom/android/camera/qrcode/QrCaptureUiManager;)V

    iput-object v0, p0, Lcom/android/camera/qrcode/QrCaptureUiManager;->barcodeMenuClickListener:Landroid/view/View$OnClickListener;

    const-string v0, "QrCaptureUiManager"

    .line 91
    invoke-static {v0, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 92
    iput-object p1, p0, Lcom/android/camera/qrcode/QrCaptureUiManager;->activity:Lcom/android/camera/CameraActivity;

    .line 93
    invoke-direct {p0}, Lcom/android/camera/qrcode/QrCaptureUiManager;->initPhotoError()V

    return-void
.end method

.method static synthetic access$000(Lcom/android/camera/qrcode/QrCaptureUiManager;)Lcom/android/camera/CameraActivity;
    .locals 0

    .line 66
    iget-object p0, p0, Lcom/android/camera/qrcode/QrCaptureUiManager;->activity:Lcom/android/camera/CameraActivity;

    return-object p0
.end method

.method static synthetic access$100(Lcom/android/camera/qrcode/QrCaptureUiManager;)Lcom/android/camera/qrcode/widget/DecodeResultAnimationView;
    .locals 0

    .line 66
    iget-object p0, p0, Lcom/android/camera/qrcode/QrCaptureUiManager;->barcodeAnimView:Lcom/android/camera/qrcode/widget/DecodeResultAnimationView;

    return-object p0
.end method

.method static synthetic access$1000(Lcom/android/camera/qrcode/QrCaptureUiManager;)Lcom/android/camera/qrcode/QrCaptureUiHandler;
    .locals 0

    .line 66
    iget-object p0, p0, Lcom/android/camera/qrcode/QrCaptureUiManager;->mQrMainHandler:Lcom/android/camera/qrcode/QrCaptureUiHandler;

    return-object p0
.end method

.method static synthetic access$102(Lcom/android/camera/qrcode/QrCaptureUiManager;Lcom/android/camera/qrcode/widget/DecodeResultAnimationView;)Lcom/android/camera/qrcode/widget/DecodeResultAnimationView;
    .locals 0

    .line 66
    iput-object p1, p0, Lcom/android/camera/qrcode/QrCaptureUiManager;->barcodeAnimView:Lcom/android/camera/qrcode/widget/DecodeResultAnimationView;

    return-object p1
.end method

.method static synthetic access$1100(Lcom/android/camera/qrcode/QrCaptureUiManager;[Lcom/google/zxing/ResultPoint;)V
    .locals 0

    .line 66
    invoke-direct {p0, p1}, Lcom/android/camera/qrcode/QrCaptureUiManager;->showBarcodeAnimationView([Lcom/google/zxing/ResultPoint;)V

    return-void
.end method

.method static synthetic access$1200(Lcom/android/camera/qrcode/QrCaptureUiManager;Landroid/view/ViewGroup;)V
    .locals 0

    .line 66
    invoke-direct {p0, p1}, Lcom/android/camera/qrcode/QrCaptureUiManager;->setExitTransition(Landroid/view/ViewGroup;)V

    return-void
.end method

.method static synthetic access$1300(Lcom/android/camera/qrcode/QrCaptureUiManager;)V
    .locals 0

    .line 66
    invoke-direct {p0}, Lcom/android/camera/qrcode/QrCaptureUiManager;->resetExpand()V

    return-void
.end method

.method static synthetic access$1400(Lcom/android/camera/qrcode/QrCaptureUiManager;Landroid/view/ViewGroup;)V
    .locals 0

    .line 66
    invoke-direct {p0, p1}, Lcom/android/camera/qrcode/QrCaptureUiManager;->setEnterTransition(Landroid/view/ViewGroup;)V

    return-void
.end method

.method static synthetic access$1500(Lcom/android/camera/qrcode/QrCaptureUiManager;)V
    .locals 0

    .line 66
    invoke-direct {p0}, Lcom/android/camera/qrcode/QrCaptureUiManager;->startExpand()V

    return-void
.end method

.method static synthetic access$1602(Lcom/android/camera/qrcode/QrCaptureUiManager;Lcom/android/camera/qrcode/widget/BottomPopupDialog;)Lcom/android/camera/qrcode/widget/BottomPopupDialog;
    .locals 0

    .line 66
    iput-object p1, p0, Lcom/android/camera/qrcode/QrCaptureUiManager;->mActionDialog:Lcom/android/camera/qrcode/widget/BottomPopupDialog;

    return-object p1
.end method

.method static synthetic access$1702(Lcom/android/camera/qrcode/QrCaptureUiManager;Lcom/android/camera/qrcode/widget/BottomPopupDialog;)Lcom/android/camera/qrcode/widget/BottomPopupDialog;
    .locals 0

    .line 66
    iput-object p1, p0, Lcom/android/camera/qrcode/QrCaptureUiManager;->mWifiSaveDialog:Lcom/android/camera/qrcode/widget/BottomPopupDialog;

    return-object p1
.end method

.method static synthetic access$1802(Lcom/android/camera/qrcode/QrCaptureUiManager;Lcom/android/camera/qrcode/widget/BottomPopupDialog;)Lcom/android/camera/qrcode/widget/BottomPopupDialog;
    .locals 0

    .line 66
    iput-object p1, p0, Lcom/android/camera/qrcode/QrCaptureUiManager;->mDialAndEmailDialog:Lcom/android/camera/qrcode/widget/BottomPopupDialog;

    return-object p1
.end method

.method static synthetic access$200(Lcom/android/camera/qrcode/QrCaptureUiManager;)Landroidx/constraintlayout/widget/ConstraintLayout;
    .locals 0

    .line 66
    iget-object p0, p0, Lcom/android/camera/qrcode/QrCaptureUiManager;->resultView:Landroidx/constraintlayout/widget/ConstraintLayout;

    return-object p0
.end method

.method static synthetic access$202(Lcom/android/camera/qrcode/QrCaptureUiManager;Landroidx/constraintlayout/widget/ConstraintLayout;)Landroidx/constraintlayout/widget/ConstraintLayout;
    .locals 0

    .line 66
    iput-object p1, p0, Lcom/android/camera/qrcode/QrCaptureUiManager;->resultView:Landroidx/constraintlayout/widget/ConstraintLayout;

    return-object p1
.end method

.method static synthetic access$300(Lcom/android/camera/qrcode/QrCaptureUiManager;)Landroid/widget/ImageView;
    .locals 0

    .line 66
    iget-object p0, p0, Lcom/android/camera/qrcode/QrCaptureUiManager;->barcodeImageView:Landroid/widget/ImageView;

    return-object p0
.end method

.method static synthetic access$302(Lcom/android/camera/qrcode/QrCaptureUiManager;Landroid/widget/ImageView;)Landroid/widget/ImageView;
    .locals 0

    .line 66
    iput-object p1, p0, Lcom/android/camera/qrcode/QrCaptureUiManager;->barcodeImageView:Landroid/widget/ImageView;

    return-object p1
.end method

.method static synthetic access$400(Lcom/android/camera/qrcode/QrCaptureUiManager;)Landroid/widget/TextView;
    .locals 0

    .line 66
    iget-object p0, p0, Lcom/android/camera/qrcode/QrCaptureUiManager;->barcodeTypeView:Landroid/widget/TextView;

    return-object p0
.end method

.method static synthetic access$402(Lcom/android/camera/qrcode/QrCaptureUiManager;Landroid/widget/TextView;)Landroid/widget/TextView;
    .locals 0

    .line 66
    iput-object p1, p0, Lcom/android/camera/qrcode/QrCaptureUiManager;->barcodeTypeView:Landroid/widget/TextView;

    return-object p1
.end method

.method static synthetic access$500(Lcom/android/camera/qrcode/QrCaptureUiManager;)Landroid/widget/TextView;
    .locals 0

    .line 66
    iget-object p0, p0, Lcom/android/camera/qrcode/QrCaptureUiManager;->barcodeContentView:Landroid/widget/TextView;

    return-object p0
.end method

.method static synthetic access$502(Lcom/android/camera/qrcode/QrCaptureUiManager;Landroid/widget/TextView;)Landroid/widget/TextView;
    .locals 0

    .line 66
    iput-object p1, p0, Lcom/android/camera/qrcode/QrCaptureUiManager;->barcodeContentView:Landroid/widget/TextView;

    return-object p1
.end method

.method static synthetic access$600(Lcom/android/camera/qrcode/QrCaptureUiManager;)Landroid/widget/ImageView;
    .locals 0

    .line 66
    iget-object p0, p0, Lcom/android/camera/qrcode/QrCaptureUiManager;->barcodeMenuView:Landroid/widget/ImageView;

    return-object p0
.end method

.method static synthetic access$602(Lcom/android/camera/qrcode/QrCaptureUiManager;Landroid/widget/ImageView;)Landroid/widget/ImageView;
    .locals 0

    .line 66
    iput-object p1, p0, Lcom/android/camera/qrcode/QrCaptureUiManager;->barcodeMenuView:Landroid/widget/ImageView;

    return-object p1
.end method

.method static synthetic access$700(Lcom/android/camera/qrcode/QrCaptureUiManager;)Landroid/view/View$OnClickListener;
    .locals 0

    .line 66
    iget-object p0, p0, Lcom/android/camera/qrcode/QrCaptureUiManager;->barcodeResultClickListener:Landroid/view/View$OnClickListener;

    return-object p0
.end method

.method static synthetic access$800(Lcom/android/camera/qrcode/QrCaptureUiManager;)Landroid/view/View$OnClickListener;
    .locals 0

    .line 66
    iget-object p0, p0, Lcom/android/camera/qrcode/QrCaptureUiManager;->barcodeMenuClickListener:Landroid/view/View$OnClickListener;

    return-object p0
.end method

.method static synthetic access$900(Lcom/android/camera/qrcode/QrCaptureUiManager;)Lcom/android/camera/qrcode/result/ResultHandler;
    .locals 0

    .line 66
    iget-object p0, p0, Lcom/android/camera/qrcode/QrCaptureUiManager;->resultHandler:Lcom/android/camera/qrcode/result/ResultHandler;

    return-object p0
.end method

.method private static drawLine(Landroid/graphics/Canvas;Landroid/graphics/Paint;Lcom/google/zxing/ResultPoint;Lcom/google/zxing/ResultPoint;F)V
    .locals 7

    if-eqz p2, :cond_0

    if-eqz p3, :cond_0

    .line 416
    invoke-virtual {p2}, Lcom/google/zxing/ResultPoint;->getX()F

    move-result v0

    mul-float v2, p4, v0

    .line 417
    invoke-virtual {p2}, Lcom/google/zxing/ResultPoint;->getY()F

    move-result p2

    mul-float v3, p4, p2

    .line 418
    invoke-virtual {p3}, Lcom/google/zxing/ResultPoint;->getX()F

    move-result p2

    mul-float v4, p4, p2

    .line 419
    invoke-virtual {p3}, Lcom/google/zxing/ResultPoint;->getY()F

    move-result p2

    mul-float v5, p4, p2

    move-object v1, p0

    move-object v6, p1

    .line 416
    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    :cond_0
    return-void
.end method

.method private drawResultPoints(Landroid/graphics/Bitmap;FLcom/google/zxing/Result;)V
    .locals 6

    .line 390
    invoke-virtual {p3}, Lcom/google/zxing/Result;->getResultPoints()[Lcom/google/zxing/ResultPoint;

    move-result-object v0

    if-eqz v0, :cond_4

    .line 391
    array-length v1, v0

    if-lez v1, :cond_4

    .line 392
    new-instance v1, Landroid/graphics/Canvas;

    invoke-direct {v1, p1}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 393
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1}, Landroid/graphics/Paint;-><init>()V

    .line 394
    iget-object p0, p0, Lcom/android/camera/qrcode/QrCaptureUiManager;->activity:Lcom/android/camera/CameraActivity;

    invoke-virtual {p0}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    const v2, 0x7f060321

    invoke-virtual {p0, v2}, Landroid/content/res/Resources;->getColor(I)I

    move-result p0

    invoke-virtual {p1, p0}, Landroid/graphics/Paint;->setColor(I)V

    .line 395
    array-length p0, v0

    const/4 v2, 0x2

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-ne p0, v2, :cond_0

    const/high16 p0, 0x40800000    # 4.0f

    .line 396
    invoke-virtual {p1, p0}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 397
    aget-object p0, v0, v4

    aget-object p3, v0, v3

    invoke-static {v1, p1, p0, p3, p2}, Lcom/android/camera/qrcode/QrCaptureUiManager;->drawLine(Landroid/graphics/Canvas;Landroid/graphics/Paint;Lcom/google/zxing/ResultPoint;Lcom/google/zxing/ResultPoint;F)V

    goto :goto_1

    .line 398
    :cond_0
    array-length p0, v0

    const/4 v5, 0x4

    if-ne p0, v5, :cond_2

    invoke-virtual {p3}, Lcom/google/zxing/Result;->getBarcodeFormat()Lcom/google/zxing/BarcodeFormat;

    move-result-object p0

    sget-object v5, Lcom/google/zxing/BarcodeFormat;->UPC_A:Lcom/google/zxing/BarcodeFormat;

    if-eq p0, v5, :cond_1

    .line 399
    invoke-virtual {p3}, Lcom/google/zxing/Result;->getBarcodeFormat()Lcom/google/zxing/BarcodeFormat;

    move-result-object p0

    sget-object p3, Lcom/google/zxing/BarcodeFormat;->EAN_13:Lcom/google/zxing/BarcodeFormat;

    if-ne p0, p3, :cond_2

    .line 401
    :cond_1
    aget-object p0, v0, v4

    aget-object p3, v0, v3

    invoke-static {v1, p1, p0, p3, p2}, Lcom/android/camera/qrcode/QrCaptureUiManager;->drawLine(Landroid/graphics/Canvas;Landroid/graphics/Paint;Lcom/google/zxing/ResultPoint;Lcom/google/zxing/ResultPoint;F)V

    .line 402
    aget-object p0, v0, v2

    const/4 p3, 0x3

    aget-object p3, v0, p3

    invoke-static {v1, p1, p0, p3, p2}, Lcom/android/camera/qrcode/QrCaptureUiManager;->drawLine(Landroid/graphics/Canvas;Landroid/graphics/Paint;Lcom/google/zxing/ResultPoint;Lcom/google/zxing/ResultPoint;F)V

    goto :goto_1

    :cond_2
    const/high16 p0, 0x41200000    # 10.0f

    .line 404
    invoke-virtual {p1, p0}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 405
    array-length p0, v0

    :goto_0
    if-ge v4, p0, :cond_4

    aget-object p3, v0, v4

    if-eqz p3, :cond_3

    .line 407
    invoke-virtual {p3}, Lcom/google/zxing/ResultPoint;->getX()F

    move-result v2

    mul-float/2addr v2, p2

    invoke-virtual {p3}, Lcom/google/zxing/ResultPoint;->getY()F

    move-result p3

    mul-float/2addr p3, p2

    invoke-virtual {v1, v2, p3, p1}, Landroid/graphics/Canvas;->drawPoint(FFLandroid/graphics/Paint;)V

    :cond_3
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_4
    :goto_1
    return-void
.end method

.method private getPreviewSize()Landroid/graphics/Point;
    .locals 2

    .line 302
    iget-object p0, p0, Lcom/android/camera/qrcode/QrCaptureUiManager;->activity:Lcom/android/camera/CameraActivity;

    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxy()Lcom/android/camera/IModuleProxy;

    move-result-object p0

    invoke-interface {p0}, Lcom/android/camera/IModuleProxy;->getPreviewSize()Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_0

    const/16 v0, 0x78

    .line 304
    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    const/4 v1, 0x0

    .line 305
    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    add-int/lit8 v0, v0, 0x1

    .line 306
    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    if-eqz v1, :cond_0

    if-eqz p0, :cond_0

    .line 308
    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    .line 309
    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0

    goto :goto_0

    :cond_0
    const/16 v0, 0x3c0

    const/16 p0, 0x2d0

    .line 312
    :goto_0
    new-instance v1, Landroid/graphics/Point;

    invoke-direct {v1, v0, p0}, Landroid/graphics/Point;-><init>(II)V

    return-object v1
.end method

.method private handleDecodeInternally(Lcom/google/zxing/Result;Lcom/android/camera/qrcode/result/ResultHandler;Landroid/graphics/Bitmap;)V
    .locals 1

    .line 355
    iget-object p3, p0, Lcom/android/camera/qrcode/QrCaptureUiManager;->activity:Lcom/android/camera/CameraActivity;

    new-instance v0, Lcom/android/camera/qrcode/QrCaptureUiManager$4;

    invoke-direct {v0, p0, p1, p2}, Lcom/android/camera/qrcode/QrCaptureUiManager$4;-><init>(Lcom/android/camera/qrcode/QrCaptureUiManager;Lcom/google/zxing/Result;Lcom/android/camera/qrcode/result/ResultHandler;)V

    invoke-virtual {p3, v0}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    const-wide/16 p1, 0xbb8

    .line 379
    invoke-virtual {p0, p1, p2}, Lcom/android/camera/qrcode/QrCaptureUiManager;->hideResultViewAfterDelay(J)V

    return-void
.end method

.method private initPhotoError()V
    .locals 1

    .line 97
    new-instance p0, Landroid/os/StrictMode$VmPolicy$Builder;

    invoke-direct {p0}, Landroid/os/StrictMode$VmPolicy$Builder;-><init>()V

    .line 98
    invoke-virtual {p0}, Landroid/os/StrictMode$VmPolicy$Builder;->build()Landroid/os/StrictMode$VmPolicy;

    move-result-object v0

    invoke-static {v0}, Landroid/os/StrictMode;->setVmPolicy(Landroid/os/StrictMode$VmPolicy;)V

    .line 99
    invoke-virtual {p0}, Landroid/os/StrictMode$VmPolicy$Builder;->detectFileUriExposure()Landroid/os/StrictMode$VmPolicy$Builder;

    return-void
.end method

.method private isDialogShowing()Z
    .locals 1

    .line 619
    iget-object v0, p0, Lcom/android/camera/qrcode/QrCaptureUiManager;->mActionDialog:Lcom/android/camera/qrcode/widget/BottomPopupDialog;

    if-nez v0, :cond_1

    iget-object p0, p0, Lcom/android/camera/qrcode/QrCaptureUiManager;->mWifiSaveDialog:Lcom/android/camera/qrcode/widget/BottomPopupDialog;

    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    return p0

    :cond_1
    :goto_0
    const/4 p0, 0x1

    return p0
.end method

.method private isInPhotoAutoMode()Z
    .locals 2

    .line 251
    iget-object p0, p0, Lcom/android/camera/qrcode/QrCaptureUiManager;->activity:Lcom/android/camera/CameraActivity;

    const/4 v0, 0x0

    if-nez p0, :cond_0

    const-string p0, "QrCaptureUiManager"

    const-string v1, "activity is null, return"

    .line 252
    invoke-static {p0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return v0

    .line 255
    :cond_0
    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result p0

    if-nez p0, :cond_1

    const/4 p0, 0x1

    return p0

    :cond_1
    return v0
.end method

.method private resetExpand()V
    .locals 3

    .line 481
    iget-object v0, p0, Lcom/android/camera/qrcode/QrCaptureUiManager;->resultView:Landroidx/constraintlayout/widget/ConstraintLayout;

    invoke-virtual {v0}, Landroid/view/ViewGroup;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/widget/FrameLayout$LayoutParams;

    .line 482
    iget-object v1, p0, Lcom/android/camera/qrcode/QrCaptureUiManager;->activity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v1}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f07040a

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v1

    iput v1, v0, Landroid/widget/FrameLayout$LayoutParams;->width:I

    .line 483
    iget-object p0, p0, Lcom/android/camera/qrcode/QrCaptureUiManager;->resultView:Landroidx/constraintlayout/widget/ConstraintLayout;

    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method private setEnterTransition(Landroid/view/ViewGroup;)V
    .locals 6

    .line 487
    new-instance v0, Landroid/transition/Fade;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/transition/Fade;-><init>(I)V

    const-wide/16 v1, 0x1f4

    .line 488
    invoke-virtual {v0, v1, v2}, Landroid/transition/Fade;->setDuration(J)Landroid/transition/Transition;

    .line 490
    new-instance v3, Landroid/transition/ChangeBounds;

    invoke-direct {v3}, Landroid/transition/ChangeBounds;-><init>()V

    const-wide/16 v4, 0x12c

    .line 491
    invoke-virtual {v3, v4, v5}, Landroid/transition/ChangeBounds;->setDuration(J)Landroid/transition/Transition;

    .line 492
    invoke-virtual {v3, v1, v2}, Landroid/transition/ChangeBounds;->setStartDelay(J)Landroid/transition/Transition;

    .line 493
    new-instance v1, Lcom/android/camera/qrcode/QrCaptureUiManager$6;

    invoke-direct {v1, p0}, Lcom/android/camera/qrcode/QrCaptureUiManager$6;-><init>(Lcom/android/camera/qrcode/QrCaptureUiManager;)V

    invoke-virtual {v3, v1}, Landroid/transition/ChangeBounds;->addListener(Landroid/transition/Transition$TransitionListener;)Landroid/transition/Transition;

    .line 513
    new-instance p0, Landroid/transition/TransitionSet;

    invoke-direct {p0}, Landroid/transition/TransitionSet;-><init>()V

    .line 514
    invoke-virtual {p0, v0}, Landroid/transition/TransitionSet;->addTransition(Landroid/transition/Transition;)Landroid/transition/TransitionSet;

    .line 515
    invoke-virtual {p0, v3}, Landroid/transition/TransitionSet;->addTransition(Landroid/transition/Transition;)Landroid/transition/TransitionSet;

    .line 516
    invoke-static {p1, p0}, Landroid/transition/TransitionManager;->beginDelayedTransition(Landroid/view/ViewGroup;Landroid/transition/Transition;)V

    return-void
.end method

.method private setExitTransition(Landroid/view/ViewGroup;)V
    .locals 4

    .line 520
    new-instance p0, Landroid/transition/ChangeBounds;

    invoke-direct {p0}, Landroid/transition/ChangeBounds;-><init>()V

    const-wide/16 v0, 0xc8

    .line 521
    invoke-virtual {p0, v0, v1}, Landroid/transition/ChangeBounds;->setDuration(J)Landroid/transition/Transition;

    .line 523
    new-instance v2, Landroid/transition/Fade;

    const/4 v3, 0x2

    invoke-direct {v2, v3}, Landroid/transition/Fade;-><init>(I)V

    .line 524
    invoke-virtual {v2, v0, v1}, Landroid/transition/Fade;->setDuration(J)Landroid/transition/Transition;

    .line 526
    new-instance v0, Landroid/transition/TransitionSet;

    invoke-direct {v0}, Landroid/transition/TransitionSet;-><init>()V

    .line 527
    invoke-virtual {v0, p0}, Landroid/transition/TransitionSet;->addTransition(Landroid/transition/Transition;)Landroid/transition/TransitionSet;

    .line 528
    invoke-virtual {v0, v2}, Landroid/transition/TransitionSet;->addTransition(Landroid/transition/Transition;)Landroid/transition/TransitionSet;

    .line 530
    invoke-static {p1, v0}, Landroid/transition/TransitionManager;->beginDelayedTransition(Landroid/view/ViewGroup;Landroid/transition/Transition;)V

    return-void
.end method

.method private showBarcodeAnimationView([Lcom/google/zxing/ResultPoint;)V
    .locals 2

    .line 456
    iget-object v0, p0, Lcom/android/camera/qrcode/QrCaptureUiManager;->barcodeAnimView:Lcom/android/camera/qrcode/widget/DecodeResultAnimationView;

    if-eqz v0, :cond_0

    const/4 v1, 0x0

    .line 457
    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 458
    iget-object p0, p0, Lcom/android/camera/qrcode/QrCaptureUiManager;->barcodeAnimView:Lcom/android/camera/qrcode/widget/DecodeResultAnimationView;

    invoke-virtual {p0, p1}, Lcom/android/camera/qrcode/widget/DecodeResultAnimationView;->startAnimation([Lcom/google/zxing/ResultPoint;)V

    :cond_0
    return-void
.end method

.method private startExpand()V
    .locals 2

    .line 471
    new-instance v0, Landroid/util/DisplayMetrics;

    invoke-direct {v0}, Landroid/util/DisplayMetrics;-><init>()V

    .line 472
    iget-object v1, p0, Lcom/android/camera/qrcode/QrCaptureUiManager;->activity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v1}, Landroid/app/Activity;->getWindowManager()Landroid/view/WindowManager;

    move-result-object v1

    invoke-interface {v1}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/view/Display;->getMetrics(Landroid/util/DisplayMetrics;)V

    .line 473
    iget v0, v0, Landroid/util/DisplayMetrics;->widthPixels:I

    .line 475
    iget-object v1, p0, Lcom/android/camera/qrcode/QrCaptureUiManager;->resultView:Landroidx/constraintlayout/widget/ConstraintLayout;

    invoke-virtual {v1}, Landroid/view/ViewGroup;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    check-cast v1, Landroid/widget/FrameLayout$LayoutParams;

    .line 476
    invoke-virtual {p0, v0}, Lcom/android/camera/qrcode/QrCaptureUiManager;->px2dp(I)I

    move-result v0

    add-int/lit8 v0, v0, -0x30

    invoke-virtual {p0, v0}, Lcom/android/camera/qrcode/QrCaptureUiManager;->dp2px(I)I

    move-result v0

    iput v0, v1, Landroid/widget/FrameLayout$LayoutParams;->width:I

    .line 477
    iget-object p0, p0, Lcom/android/camera/qrcode/QrCaptureUiManager;->resultView:Landroidx/constraintlayout/widget/ConstraintLayout;

    invoke-virtual {p0, v1}, Landroid/view/ViewGroup;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method


# virtual methods
.method public dismissActionDialog()V
    .locals 1

    .line 565
    iget-object v0, p0, Lcom/android/camera/qrcode/QrCaptureUiManager;->mActionDialog:Lcom/android/camera/qrcode/widget/BottomPopupDialog;

    if-eqz v0, :cond_0

    .line 566
    invoke-virtual {v0}, Lcom/android/camera/qrcode/widget/BottomPopupDialog;->dismiss()V

    const/4 v0, 0x0

    .line 567
    iput-object v0, p0, Lcom/android/camera/qrcode/QrCaptureUiManager;->mActionDialog:Lcom/android/camera/qrcode/widget/BottomPopupDialog;

    :cond_0
    return-void
.end method

.method public dismissDialAndEmailActionDialog()V
    .locals 1

    .line 667
    iget-object v0, p0, Lcom/android/camera/qrcode/QrCaptureUiManager;->mDialAndEmailDialog:Lcom/android/camera/qrcode/widget/BottomPopupDialog;

    if-eqz v0, :cond_0

    .line 668
    invoke-virtual {v0}, Lcom/android/camera/qrcode/widget/BottomPopupDialog;->dismiss()V

    const/4 v0, 0x0

    .line 669
    iput-object v0, p0, Lcom/android/camera/qrcode/QrCaptureUiManager;->mDialAndEmailDialog:Lcom/android/camera/qrcode/widget/BottomPopupDialog;

    :cond_0
    return-void
.end method

.method public dismissWifiSaveDialog()V
    .locals 1

    .line 612
    iget-object v0, p0, Lcom/android/camera/qrcode/QrCaptureUiManager;->mWifiSaveDialog:Lcom/android/camera/qrcode/widget/BottomPopupDialog;

    if-eqz v0, :cond_0

    .line 613
    invoke-virtual {v0}, Lcom/android/camera/qrcode/widget/BottomPopupDialog;->dismiss()V

    const/4 v0, 0x0

    .line 614
    iput-object v0, p0, Lcom/android/camera/qrcode/QrCaptureUiManager;->mWifiSaveDialog:Lcom/android/camera/qrcode/widget/BottomPopupDialog;

    :cond_0
    return-void
.end method

.method public dp2px(I)I
    .locals 0

    int-to-float p1, p1

    .line 738
    iget-object p0, p0, Lcom/android/camera/qrcode/QrCaptureUiManager;->activity:Lcom/android/camera/CameraActivity;

    invoke-virtual {p0}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    iget p0, p0, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr p1, p0

    const/high16 p0, 0x3f000000    # 0.5f

    add-float/2addr p1, p0

    float-to-int p0, p1

    return p0
.end method

.method public getQrMainHandler()Landroid/os/Handler;
    .locals 0

    .line 263
    iget-object p0, p0, Lcom/android/camera/qrcode/QrCaptureUiManager;->mQrMainHandler:Lcom/android/camera/qrcode/QrCaptureUiHandler;

    return-object p0
.end method

.method public handleDecode(Lcom/google/zxing/Result;Landroid/graphics/Bitmap;F)V
    .locals 0

    .line 347
    iput-object p1, p0, Lcom/android/camera/qrcode/QrCaptureUiManager;->lastResult:Lcom/google/zxing/Result;

    .line 348
    iget-object p3, p0, Lcom/android/camera/qrcode/QrCaptureUiManager;->activity:Lcom/android/camera/CameraActivity;

    invoke-static {p3, p0, p1}, Lcom/android/camera/qrcode/result/ResultHandlerFactory;->makeResultHandler(Lcom/android/camera/CameraActivity;Lcom/android/camera/qrcode/QrCaptureUiManager;Lcom/google/zxing/Result;)Lcom/android/camera/qrcode/result/ResultHandler;

    move-result-object p3

    iput-object p3, p0, Lcom/android/camera/qrcode/QrCaptureUiManager;->resultHandler:Lcom/android/camera/qrcode/result/ResultHandler;

    .line 349
    invoke-direct {p0, p1, p3, p2}, Lcom/android/camera/qrcode/QrCaptureUiManager;->handleDecodeInternally(Lcom/google/zxing/Result;Lcom/android/camera/qrcode/result/ResultHandler;Landroid/graphics/Bitmap;)V

    return-void
.end method

.method public hideBarcodeResultView()V
    .locals 1

    const/4 v0, 0x0

    .line 467
    invoke-virtual {p0, v0}, Lcom/android/camera/qrcode/QrCaptureUiManager;->setBarcodeResultViewVisible(Z)V

    return-void
.end method

.method public hideResultViewAfterDelay(J)V
    .locals 1

    .line 334
    iget-object p0, p0, Lcom/android/camera/qrcode/QrCaptureUiManager;->mQrMainHandler:Lcom/android/camera/qrcode/QrCaptureUiHandler;

    if-eqz p0, :cond_0

    const v0, 0x7f090174

    .line 335
    invoke-virtual {p0, v0, p1, p2}, Landroid/os/Handler;->sendEmptyMessageDelayed(IJ)Z

    :cond_0
    return-void
.end method

.method public init()V
    .locals 2

    const-string v0, "QrCaptureUiManager"

    const-string v1, "init"

    .line 218
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 219
    iget-object v0, p0, Lcom/android/camera/qrcode/QrCaptureUiManager;->mQrMainHandler:Lcom/android/camera/qrcode/QrCaptureUiHandler;

    if-eqz v0, :cond_0

    .line 220
    invoke-virtual {v0}, Lcom/android/camera/qrcode/QrCaptureUiHandler;->quitSynchronously()V

    const/4 v0, 0x0

    .line 221
    iput-object v0, p0, Lcom/android/camera/qrcode/QrCaptureUiManager;->mQrMainHandler:Lcom/android/camera/qrcode/QrCaptureUiHandler;

    :cond_0
    return-void
.end method

.method public initQrCaptureUI()V
    .locals 2

    const-string v0, "initQrCaptureUI"

    const-string v1, "QrCaptureUiManager"

    .line 123
    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 124
    iget-object v0, p0, Lcom/android/camera/qrcode/QrCaptureUiManager;->activity:Lcom/android/camera/CameraActivity;

    if-nez v0, :cond_0

    const-string p0, "initQrCaptureUI,activity is null, return"

    .line 125
    invoke-static {v1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 128
    :cond_0
    new-instance v1, Lcom/android/camera/qrcode/QrCaptureUiManager$1;

    invoke-direct {v1, p0}, Lcom/android/camera/qrcode/QrCaptureUiManager$1;-><init>(Lcom/android/camera/qrcode/QrCaptureUiManager;)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public onCreate()V
    .locals 2

    const-string v0, "QrCaptureUiManager"

    const-string v1, "onCreate"

    .line 103
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 104
    invoke-virtual {p0}, Lcom/android/camera/qrcode/QrCaptureUiManager;->initQrCaptureUI()V

    return-void
.end method

.method public onDestroy()V
    .locals 3

    const-string v0, "QrCaptureUiManager"

    const-string v1, "onDestroy"

    .line 111
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 112
    invoke-virtual {p0}, Lcom/android/camera/qrcode/QrCaptureUiManager;->hideBarcodeResultView()V

    .line 113
    iget-object v0, p0, Lcom/android/camera/qrcode/QrCaptureUiManager;->mQrMainHandler:Lcom/android/camera/qrcode/QrCaptureUiHandler;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    const v2, 0x7f0902bb

    .line 114
    invoke-virtual {v0, v2}, Landroid/os/Handler;->removeMessages(I)V

    .line 115
    iget-object v0, p0, Lcom/android/camera/qrcode/QrCaptureUiManager;->mQrMainHandler:Lcom/android/camera/qrcode/QrCaptureUiHandler;

    const v2, 0x7f090174

    invoke-virtual {v0, v2}, Landroid/os/Handler;->removeMessages(I)V

    .line 116
    iget-object v0, p0, Lcom/android/camera/qrcode/QrCaptureUiManager;->mQrMainHandler:Lcom/android/camera/qrcode/QrCaptureUiHandler;

    invoke-virtual {v0}, Lcom/android/camera/qrcode/QrCaptureUiHandler;->quitSynchronously()V

    .line 117
    iput-object v1, p0, Lcom/android/camera/qrcode/QrCaptureUiManager;->mQrMainHandler:Lcom/android/camera/qrcode/QrCaptureUiHandler;

    .line 119
    :cond_0
    iput-object v1, p0, Lcom/android/camera/qrcode/QrCaptureUiManager;->previewData:[B

    return-void
.end method

.method public onPause()V
    .locals 2

    const-string v0, "QrCaptureUiManager"

    const-string v1, "onPause..."

    .line 204
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 205
    invoke-virtual {p0}, Lcom/android/camera/qrcode/QrCaptureUiManager;->hideBarcodeResultView()V

    .line 206
    invoke-virtual {p0}, Lcom/android/camera/qrcode/QrCaptureUiManager;->dismissActionDialog()V

    .line 207
    invoke-virtual {p0}, Lcom/android/camera/qrcode/QrCaptureUiManager;->dismissWifiSaveDialog()V

    .line 208
    invoke-virtual {p0}, Lcom/android/camera/qrcode/QrCaptureUiManager;->dismissDialAndEmailActionDialog()V

    .line 209
    iget-object v0, p0, Lcom/android/camera/qrcode/QrCaptureUiManager;->mQrMainHandler:Lcom/android/camera/qrcode/QrCaptureUiHandler;

    if-eqz v0, :cond_0

    const v1, 0x7f0902bb

    .line 210
    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeMessages(I)V

    .line 211
    iget-object v0, p0, Lcom/android/camera/qrcode/QrCaptureUiManager;->mQrMainHandler:Lcom/android/camera/qrcode/QrCaptureUiHandler;

    const v1, 0x7f090174

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeMessages(I)V

    .line 212
    iget-object v0, p0, Lcom/android/camera/qrcode/QrCaptureUiManager;->mQrMainHandler:Lcom/android/camera/qrcode/QrCaptureUiHandler;

    invoke-virtual {v0}, Lcom/android/camera/qrcode/QrCaptureUiHandler;->quitSynchronously()V

    const/4 v0, 0x0

    .line 213
    iput-object v0, p0, Lcom/android/camera/qrcode/QrCaptureUiManager;->mQrMainHandler:Lcom/android/camera/qrcode/QrCaptureUiHandler;

    :cond_0
    return-void
.end method

.method public onPreviewDataUpdate([B)V
    .locals 0

    .line 267
    iput-object p1, p0, Lcom/android/camera/qrcode/QrCaptureUiManager;->previewData:[B

    .line 268
    invoke-direct {p0}, Lcom/android/camera/qrcode/QrCaptureUiManager;->isInPhotoAutoMode()Z

    move-result p1

    if-nez p1, :cond_0

    const/4 p1, 0x0

    .line 269
    iput-object p1, p0, Lcom/android/camera/qrcode/QrCaptureUiManager;->mQrMainHandler:Lcom/android/camera/qrcode/QrCaptureUiHandler;

    return-void

    .line 273
    :cond_0
    iget-object p1, p0, Lcom/android/camera/qrcode/QrCaptureUiManager;->mQrMainHandler:Lcom/android/camera/qrcode/QrCaptureUiHandler;

    if-nez p1, :cond_1

    .line 274
    new-instance p1, Lcom/android/camera/qrcode/QrCaptureUiHandler;

    invoke-direct {p1, p0}, Lcom/android/camera/qrcode/QrCaptureUiHandler;-><init>(Lcom/android/camera/qrcode/QrCaptureUiManager;)V

    iput-object p1, p0, Lcom/android/camera/qrcode/QrCaptureUiManager;->mQrMainHandler:Lcom/android/camera/qrcode/QrCaptureUiHandler;

    :cond_1
    return-void
.end method

.method public onResume()V
    .locals 2

    const-string v0, "onResume"

    const-string v1, "QrCaptureUiManager"

    .line 193
    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 194
    iget-object p0, p0, Lcom/android/camera/qrcode/QrCaptureUiManager;->activity:Lcom/android/camera/CameraActivity;

    if-nez p0, :cond_0

    const-string p0, "onResume,activity is null, return"

    .line 195
    invoke-static {v1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    return-void
.end method

.method public px2dp(I)I
    .locals 0

    int-to-float p1, p1

    .line 742
    iget-object p0, p0, Lcom/android/camera/qrcode/QrCaptureUiManager;->activity:Lcom/android/camera/CameraActivity;

    invoke-virtual {p0}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    iget p0, p0, Landroid/util/DisplayMetrics;->density:F

    div-float/2addr p1, p0

    const/high16 p0, 0x3f000000    # 0.5f

    add-float/2addr p1, p0

    float-to-int p0, p1

    return p0
.end method

.method public declared-synchronized requestPreviewFrame(Landroid/os/Handler;I)V
    .locals 0

    monitor-enter p0

    .line 279
    :try_start_0
    iput-object p1, p0, Lcom/android/camera/qrcode/QrCaptureUiManager;->previewHandler:Landroid/os/Handler;

    .line 280
    iput p2, p0, Lcom/android/camera/qrcode/QrCaptureUiManager;->previewMessage:I

    .line 282
    invoke-virtual {p0}, Lcom/android/camera/qrcode/QrCaptureUiManager;->startDecodeProcess()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 283
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public restartPreviewAfterDelay(J)V
    .locals 2

    const-string v0, "QrCaptureUiManager"

    const-string v1, "restartPreviewAfterDelay"

    .line 316
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 317
    invoke-direct {p0}, Lcom/android/camera/qrcode/QrCaptureUiManager;->isDialogShowing()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 322
    :cond_0
    :try_start_0
    iget-object v0, p0, Lcom/android/camera/qrcode/QrCaptureUiManager;->mQrMainHandler:Lcom/android/camera/qrcode/QrCaptureUiHandler;

    if-eqz v0, :cond_1

    const v1, 0x7f0902bb

    .line 323
    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeMessages(I)V

    .line 324
    iget-object p0, p0, Lcom/android/camera/qrcode/QrCaptureUiManager;->mQrMainHandler:Lcom/android/camera/qrcode/QrCaptureUiHandler;

    invoke-virtual {p0, v1, p1, p2}, Landroid/os/Handler;->sendEmptyMessageDelayed(IJ)Z
    :try_end_0
    .catch Ljava/lang/NullPointerException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    .line 327
    invoke-virtual {p0}, Ljava/lang/NullPointerException;->printStackTrace()V

    :cond_1
    :goto_0
    return-void
.end method

.method public setBarcodeResultViewVisible(Z)V
    .locals 2

    .line 425
    iget-object v0, p0, Lcom/android/camera/qrcode/QrCaptureUiManager;->activity:Lcom/android/camera/CameraActivity;

    if-nez v0, :cond_0

    const-string p0, "QrCaptureUiManager"

    const-string p1, "setBarcodeResultViewVisible, activity is null now"

    .line 426
    invoke-static {p0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 429
    :cond_0
    new-instance v1, Lcom/android/camera/qrcode/QrCaptureUiManager$5;

    invoke-direct {v1, p0, p1}, Lcom/android/camera/qrcode/QrCaptureUiManager$5;-><init>(Lcom/android/camera/qrcode/QrCaptureUiManager;Z)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public showActionDialog(Lcom/android/camera/qrcode/result/ResultHandler;)V
    .locals 4

    .line 534
    invoke-virtual {p0}, Lcom/android/camera/qrcode/QrCaptureUiManager;->dismissActionDialog()V

    .line 535
    iget-object v0, p0, Lcom/android/camera/qrcode/QrCaptureUiManager;->activity:Lcom/android/camera/CameraActivity;

    invoke-static {v0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    const v1, 0x7f0c00d0

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    .line 536
    new-instance v1, Lcom/android/camera/qrcode/widget/BottomPopupDialog;

    iget-object v2, p0, Lcom/android/camera/qrcode/QrCaptureUiManager;->activity:Lcom/android/camera/CameraActivity;

    invoke-direct {v1, v2, v0}, Lcom/android/camera/qrcode/widget/BottomPopupDialog;-><init>(Landroid/content/Context;Landroid/view/View;)V

    iput-object v1, p0, Lcom/android/camera/qrcode/QrCaptureUiManager;->mActionDialog:Lcom/android/camera/qrcode/widget/BottomPopupDialog;

    const v1, 0x7f0900fa

    .line 538
    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    const v2, 0x7f0900f9

    .line 539
    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    .line 540
    invoke-virtual {p1}, Lcom/android/camera/qrcode/result/ResultHandler;->getDisplayTitle()I

    move-result v3

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setText(I)V

    .line 541
    invoke-virtual {p1}, Lcom/android/camera/qrcode/result/ResultHandler;->getDisplayContents()Ljava/lang/CharSequence;

    move-result-object v1

    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 543
    invoke-virtual {p1}, Lcom/android/camera/qrcode/result/ResultHandler;->getButtonImages()[I

    move-result-object v1

    .line 544
    invoke-virtual {p1}, Lcom/android/camera/qrcode/result/ResultHandler;->getButtonCount()I

    move-result v2

    .line 546
    new-instance v3, Lcom/android/camera/qrcode/widget/DialogButtonAdapter;

    invoke-direct {v3, v1}, Lcom/android/camera/qrcode/widget/DialogButtonAdapter;-><init>([I)V

    const v1, 0x7f090090

    .line 547
    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/GridView;

    .line 548
    invoke-virtual {v0, v2}, Landroid/widget/GridView;->setNumColumns(I)V

    .line 549
    invoke-virtual {v0, v3}, Landroid/widget/GridView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 550
    new-instance v1, Lcom/android/camera/qrcode/result/ResultButtonListener;

    invoke-direct {v1, p0, p1}, Lcom/android/camera/qrcode/result/ResultButtonListener;-><init>(Lcom/android/camera/qrcode/QrCaptureUiManager;Lcom/android/camera/qrcode/result/ResultHandler;)V

    invoke-virtual {v0, v1}, Landroid/widget/GridView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    .line 552
    iget-object p1, p0, Lcom/android/camera/qrcode/QrCaptureUiManager;->mActionDialog:Lcom/android/camera/qrcode/widget/BottomPopupDialog;

    iget-object v0, p0, Lcom/android/camera/qrcode/QrCaptureUiManager;->activity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getRootView()Landroid/widget/FrameLayout;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/android/camera/qrcode/widget/BottomPopupDialog;->showPopup(Landroid/view/View;)V

    .line 553
    iget-object p1, p0, Lcom/android/camera/qrcode/QrCaptureUiManager;->mActionDialog:Lcom/android/camera/qrcode/widget/BottomPopupDialog;

    new-instance v0, Lcom/android/camera/qrcode/QrCaptureUiManager$7;

    invoke-direct {v0, p0}, Lcom/android/camera/qrcode/QrCaptureUiManager$7;-><init>(Lcom/android/camera/qrcode/QrCaptureUiManager;)V

    invoke-virtual {p1, v0}, Lcom/android/camera/qrcode/widget/BottomPopupDialog;->setOnDismissListener(Landroid/widget/PopupWindow$OnDismissListener;)V

    return-void
.end method

.method public showBarcodeResultView()V
    .locals 1

    const/4 v0, 0x1

    .line 463
    invoke-virtual {p0, v0}, Lcom/android/camera/qrcode/QrCaptureUiManager;->setBarcodeResultViewVisible(Z)V

    return-void
.end method

.method public showDialAndEmailActionDialog(Lcom/android/camera/qrcode/result/ResultHandler;I)V
    .locals 4

    .line 626
    invoke-virtual {p0}, Lcom/android/camera/qrcode/QrCaptureUiManager;->dismissDialAndEmailActionDialog()V

    .line 627
    iget-object v0, p0, Lcom/android/camera/qrcode/QrCaptureUiManager;->activity:Lcom/android/camera/CameraActivity;

    invoke-static {v0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    const v1, 0x7f0c00d2

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    .line 628
    new-instance v1, Lcom/android/camera/qrcode/widget/BottomPopupDialog;

    iget-object v2, p0, Lcom/android/camera/qrcode/QrCaptureUiManager;->activity:Lcom/android/camera/CameraActivity;

    invoke-direct {v1, v2, v0}, Lcom/android/camera/qrcode/widget/BottomPopupDialog;-><init>(Landroid/content/Context;Landroid/view/View;)V

    iput-object v1, p0, Lcom/android/camera/qrcode/QrCaptureUiManager;->mDialAndEmailDialog:Lcom/android/camera/qrcode/widget/BottomPopupDialog;

    const v1, 0x7f0900fa

    .line 630
    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    const v2, 0x7f0900f9

    .line 631
    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    .line 632
    invoke-virtual {p1}, Lcom/android/camera/qrcode/result/ResultHandler;->getDisplayTitle()I

    move-result v3

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setText(I)V

    .line 633
    invoke-virtual {p1}, Lcom/android/camera/qrcode/result/ResultHandler;->getDisplayContents()Ljava/lang/CharSequence;

    move-result-object v1

    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 635
    new-instance v1, Lcom/android/camera/qrcode/QrCaptureUiManager$DialAndEmailActionAdapter;

    iget-object v2, p0, Lcom/android/camera/qrcode/QrCaptureUiManager;->activity:Lcom/android/camera/CameraActivity;

    invoke-direct {v1, v2, p1, p2}, Lcom/android/camera/qrcode/QrCaptureUiManager$DialAndEmailActionAdapter;-><init>(Landroid/content/Context;Lcom/android/camera/qrcode/result/ResultHandler;I)V

    const v2, 0x7f09008f

    .line 636
    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ListView;

    .line 637
    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 638
    new-instance v1, Lcom/android/camera/qrcode/QrCaptureUiManager$11;

    invoke-direct {v1, p0, p1, p2}, Lcom/android/camera/qrcode/QrCaptureUiManager$11;-><init>(Lcom/android/camera/qrcode/QrCaptureUiManager;Lcom/android/camera/qrcode/result/ResultHandler;I)V

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    .line 654
    iget-object p1, p0, Lcom/android/camera/qrcode/QrCaptureUiManager;->mDialAndEmailDialog:Lcom/android/camera/qrcode/widget/BottomPopupDialog;

    iget-object p2, p0, Lcom/android/camera/qrcode/QrCaptureUiManager;->activity:Lcom/android/camera/CameraActivity;

    invoke-virtual {p2}, Lcom/android/camera/CameraActivity;->getRootView()Landroid/widget/FrameLayout;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/android/camera/qrcode/widget/BottomPopupDialog;->showPopup(Landroid/view/View;)V

    .line 655
    iget-object p1, p0, Lcom/android/camera/qrcode/QrCaptureUiManager;->mDialAndEmailDialog:Lcom/android/camera/qrcode/widget/BottomPopupDialog;

    new-instance p2, Lcom/android/camera/qrcode/QrCaptureUiManager$12;

    invoke-direct {p2, p0}, Lcom/android/camera/qrcode/QrCaptureUiManager$12;-><init>(Lcom/android/camera/qrcode/QrCaptureUiManager;)V

    invoke-virtual {p1, p2}, Lcom/android/camera/qrcode/widget/BottomPopupDialog;->setOnDismissListener(Landroid/widget/PopupWindow$OnDismissListener;)V

    return-void
.end method

.method public showWifiSaveDialog(Lcom/android/camera/qrcode/result/ResultHandler;)V
    .locals 4

    .line 572
    invoke-virtual {p0}, Lcom/android/camera/qrcode/QrCaptureUiManager;->dismissWifiSaveDialog()V

    .line 573
    iget-object v0, p0, Lcom/android/camera/qrcode/QrCaptureUiManager;->activity:Lcom/android/camera/CameraActivity;

    invoke-static {v0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    const v1, 0x7f0c00f5

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    .line 574
    new-instance v1, Lcom/android/camera/qrcode/widget/BottomPopupDialog;

    iget-object v2, p0, Lcom/android/camera/qrcode/QrCaptureUiManager;->activity:Lcom/android/camera/CameraActivity;

    invoke-direct {v1, v2, v0}, Lcom/android/camera/qrcode/widget/BottomPopupDialog;-><init>(Landroid/content/Context;Landroid/view/View;)V

    iput-object v1, p0, Lcom/android/camera/qrcode/QrCaptureUiManager;->mWifiSaveDialog:Lcom/android/camera/qrcode/widget/BottomPopupDialog;

    const v1, 0x7f0900fa

    .line 575
    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    const v1, 0x7f09008d

    .line 576
    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/Button;

    const v2, 0x7f09008a

    .line 577
    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/Button;

    const v3, 0x7f0903c9

    .line 578
    invoke-virtual {v0, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    if-eqz v0, :cond_0

    .line 581
    invoke-virtual {p1}, Lcom/android/camera/qrcode/result/ResultHandler;->getResult()Lcom/google/zxing/client/result/ParsedResult;

    move-result-object v3

    check-cast v3, Lcom/google/zxing/client/result/WifiParsedResult;

    .line 582
    invoke-virtual {v3}, Lcom/google/zxing/client/result/WifiParsedResult;->getSsid()Ljava/lang/String;

    move-result-object v3

    .line 583
    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 585
    :cond_0
    new-instance v0, Lcom/android/camera/qrcode/QrCaptureUiManager$8;

    invoke-direct {v0, p0, p1}, Lcom/android/camera/qrcode/QrCaptureUiManager$8;-><init>(Lcom/android/camera/qrcode/QrCaptureUiManager;Lcom/android/camera/qrcode/result/ResultHandler;)V

    invoke-virtual {v1, v0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 592
    new-instance p1, Lcom/android/camera/qrcode/QrCaptureUiManager$9;

    invoke-direct {p1, p0}, Lcom/android/camera/qrcode/QrCaptureUiManager$9;-><init>(Lcom/android/camera/qrcode/QrCaptureUiManager;)V

    invoke-virtual {v2, p1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 598
    iget-object p1, p0, Lcom/android/camera/qrcode/QrCaptureUiManager;->mWifiSaveDialog:Lcom/android/camera/qrcode/widget/BottomPopupDialog;

    iget-object v0, p0, Lcom/android/camera/qrcode/QrCaptureUiManager;->activity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getRootView()Landroid/widget/FrameLayout;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/android/camera/qrcode/widget/BottomPopupDialog;->showPopup(Landroid/view/View;)V

    .line 600
    iget-object p1, p0, Lcom/android/camera/qrcode/QrCaptureUiManager;->mWifiSaveDialog:Lcom/android/camera/qrcode/widget/BottomPopupDialog;

    new-instance v0, Lcom/android/camera/qrcode/QrCaptureUiManager$10;

    invoke-direct {v0, p0}, Lcom/android/camera/qrcode/QrCaptureUiManager$10;-><init>(Lcom/android/camera/qrcode/QrCaptureUiManager;)V

    invoke-virtual {p1, v0}, Lcom/android/camera/qrcode/widget/BottomPopupDialog;->setOnDismissListener(Landroid/widget/PopupWindow$OnDismissListener;)V

    return-void
.end method

.method public startDecodeProcess()V
    .locals 5

    .line 286
    iget-object v0, p0, Lcom/android/camera/qrcode/QrCaptureUiManager;->previewHandler:Landroid/os/Handler;

    if-eqz v0, :cond_0

    .line 288
    iget-object v1, p0, Lcom/android/camera/qrcode/QrCaptureUiManager;->previewData:[B

    if-eqz v1, :cond_0

    .line 289
    iget v1, p0, Lcom/android/camera/qrcode/QrCaptureUiManager;->previewMessage:I

    .line 290
    invoke-direct {p0}, Lcom/android/camera/qrcode/QrCaptureUiManager;->getPreviewSize()Landroid/graphics/Point;

    move-result-object v2

    iget v2, v2, Landroid/graphics/Point;->x:I

    invoke-direct {p0}, Lcom/android/camera/qrcode/QrCaptureUiManager;->getPreviewSize()Landroid/graphics/Point;

    move-result-object v3

    iget v3, v3, Landroid/graphics/Point;->y:I

    iget-object v4, p0, Lcom/android/camera/qrcode/QrCaptureUiManager;->previewData:[B

    .line 289
    invoke-virtual {v0, v1, v2, v3, v4}, Landroid/os/Handler;->obtainMessage(IIILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    .line 291
    invoke-virtual {v0}, Landroid/os/Message;->sendToTarget()V

    const/4 v0, 0x0

    .line 292
    iput-object v0, p0, Lcom/android/camera/qrcode/QrCaptureUiManager;->previewHandler:Landroid/os/Handler;

    .line 294
    iput-object v0, p0, Lcom/android/camera/qrcode/QrCaptureUiManager;->previewData:[B

    :cond_0
    return-void
.end method

.method public unInit()V
    .locals 2

    const-string v0, "QrCaptureUiManager"

    const-string v1, "unInit"

    .line 226
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 227
    invoke-virtual {p0}, Lcom/android/camera/qrcode/QrCaptureUiManager;->hideBarcodeResultView()V

    .line 228
    invoke-virtual {p0}, Lcom/android/camera/qrcode/QrCaptureUiManager;->dismissActionDialog()V

    .line 229
    invoke-virtual {p0}, Lcom/android/camera/qrcode/QrCaptureUiManager;->dismissWifiSaveDialog()V

    .line 230
    invoke-virtual {p0}, Lcom/android/camera/qrcode/QrCaptureUiManager;->dismissDialAndEmailActionDialog()V

    .line 231
    iget-object v0, p0, Lcom/android/camera/qrcode/QrCaptureUiManager;->mQrMainHandler:Lcom/android/camera/qrcode/QrCaptureUiHandler;

    if-eqz v0, :cond_0

    const v1, 0x7f0902bb

    .line 232
    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeMessages(I)V

    .line 233
    iget-object v0, p0, Lcom/android/camera/qrcode/QrCaptureUiManager;->mQrMainHandler:Lcom/android/camera/qrcode/QrCaptureUiHandler;

    const v1, 0x7f090174

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeMessages(I)V

    .line 234
    iget-object v0, p0, Lcom/android/camera/qrcode/QrCaptureUiManager;->mQrMainHandler:Lcom/android/camera/qrcode/QrCaptureUiHandler;

    invoke-virtual {v0}, Lcom/android/camera/qrcode/QrCaptureUiHandler;->quitSynchronously()V

    const/4 v0, 0x0

    .line 235
    iput-object v0, p0, Lcom/android/camera/qrcode/QrCaptureUiManager;->mQrMainHandler:Lcom/android/camera/qrcode/QrCaptureUiHandler;

    :cond_0
    return-void
.end method

.method public updateEnabled()V
    .locals 1

    .line 240
    iget-object v0, p0, Lcom/android/camera/qrcode/QrCaptureUiManager;->activity:Lcom/android/camera/CameraActivity;

    if-nez v0, :cond_0

    const-string p0, "QrCaptureUiManager"

    const-string v0, "updateEnabled, activity is null, return"

    .line 241
    invoke-static {p0, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 244
    :cond_0
    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result v0

    if-eqz v0, :cond_1

    .line 245
    invoke-virtual {p0}, Lcom/android/camera/qrcode/QrCaptureUiManager;->hideBarcodeResultView()V

    const/4 v0, 0x0

    .line 246
    iput-object v0, p0, Lcom/android/camera/qrcode/QrCaptureUiManager;->mQrMainHandler:Lcom/android/camera/qrcode/QrCaptureUiHandler;

    :cond_1
    return-void
.end method
