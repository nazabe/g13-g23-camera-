.class final Lcom/android/camera/qrcode/DecodeThread;
.super Ljava/lang/Thread;
.source "DecodeThread.java"


# static fields
.field public static final BARCODE_BITMAP:Ljava/lang/String; = "barcode_bitmap"

.field public static final BARCODE_SCALED_FACTOR:Ljava/lang/String; = "barcode_scaled_factor"

.field public static final TAG:Ljava/lang/String; = "DecodeThread"


# instance fields
.field private cpatureUI:Lcom/android/camera/qrcode/QrCaptureUiManager;

.field private handler:Landroid/os/Handler;

.field private final handlerInitLatch:Ljava/util/concurrent/CountDownLatch;


# direct methods
.method constructor <init>(Lcom/android/camera/qrcode/QrCaptureUiManager;)V
    .locals 1

    .line 44
    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    const-string v0, "DecodeThread"

    .line 45
    invoke-static {v0, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 46
    iput-object p1, p0, Lcom/android/camera/qrcode/DecodeThread;->cpatureUI:Lcom/android/camera/qrcode/QrCaptureUiManager;

    .line 47
    new-instance p1, Ljava/util/concurrent/CountDownLatch;

    const/4 v0, 0x1

    invoke-direct {p1, v0}, Ljava/util/concurrent/CountDownLatch;-><init>(I)V

    iput-object p1, p0, Lcom/android/camera/qrcode/DecodeThread;->handlerInitLatch:Ljava/util/concurrent/CountDownLatch;

    return-void
.end method


# virtual methods
.method getHandler()Landroid/os/Handler;
    .locals 1

    .line 52
    :try_start_0
    iget-object v0, p0, Lcom/android/camera/qrcode/DecodeThread;->handlerInitLatch:Ljava/util/concurrent/CountDownLatch;

    invoke-virtual {v0}, Ljava/util/concurrent/CountDownLatch;->await()V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    .line 56
    :catch_0
    iget-object p0, p0, Lcom/android/camera/qrcode/DecodeThread;->handler:Landroid/os/Handler;

    return-object p0
.end method

.method public run()V
    .locals 2

    const-string v0, "DecodeThread"

    const-string v1, "DecodeThread run ..."

    .line 61
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 62
    invoke-static {}, Landroid/os/Looper;->prepare()V

    .line 63
    new-instance v0, Lcom/android/camera/qrcode/DecodeHandler;

    iget-object v1, p0, Lcom/android/camera/qrcode/DecodeThread;->cpatureUI:Lcom/android/camera/qrcode/QrCaptureUiManager;

    invoke-direct {v0, v1}, Lcom/android/camera/qrcode/DecodeHandler;-><init>(Lcom/android/camera/qrcode/QrCaptureUiManager;)V

    iput-object v0, p0, Lcom/android/camera/qrcode/DecodeThread;->handler:Landroid/os/Handler;

    .line 64
    iget-object p0, p0, Lcom/android/camera/qrcode/DecodeThread;->handlerInitLatch:Ljava/util/concurrent/CountDownLatch;

    invoke-virtual {p0}, Ljava/util/concurrent/CountDownLatch;->countDown()V

    .line 65
    invoke-static {}, Landroid/os/Looper;->loop()V

    return-void
.end method
