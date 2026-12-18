.class public final Lcom/android/camera/qrcode/QrCaptureUiHandler;
.super Landroid/os/Handler;
.source "QrCaptureUiHandler.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/camera/qrcode/QrCaptureUiHandler$State;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "QrCaptureUiManager"


# instance fields
.field private final cpatureUI:Lcom/android/camera/qrcode/QrCaptureUiManager;

.field private final decodeThread:Lcom/android/camera/qrcode/DecodeThread;

.field private mFrameUpdateEnabled:Z

.field private state:Lcom/android/camera/qrcode/QrCaptureUiHandler$State;


# direct methods
.method public constructor <init>(Lcom/android/camera/qrcode/QrCaptureUiManager;)V
    .locals 2

    .line 51
    invoke-direct {p0}, Landroid/os/Handler;-><init>()V

    const/4 v0, 0x1

    .line 44
    iput-boolean v0, p0, Lcom/android/camera/qrcode/QrCaptureUiHandler;->mFrameUpdateEnabled:Z

    const-string v0, "QrCaptureUiManager"

    const-string v1, "QrCaptureUiHandler"

    .line 52
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 53
    iput-object p1, p0, Lcom/android/camera/qrcode/QrCaptureUiHandler;->cpatureUI:Lcom/android/camera/qrcode/QrCaptureUiManager;

    .line 54
    new-instance v0, Lcom/android/camera/qrcode/DecodeThread;

    invoke-direct {v0, p1}, Lcom/android/camera/qrcode/DecodeThread;-><init>(Lcom/android/camera/qrcode/QrCaptureUiManager;)V

    iput-object v0, p0, Lcom/android/camera/qrcode/QrCaptureUiHandler;->decodeThread:Lcom/android/camera/qrcode/DecodeThread;

    .line 55
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 56
    sget-object p1, Lcom/android/camera/qrcode/QrCaptureUiHandler$State;->ENABLE:Lcom/android/camera/qrcode/QrCaptureUiHandler$State;

    iput-object p1, p0, Lcom/android/camera/qrcode/QrCaptureUiHandler;->state:Lcom/android/camera/qrcode/QrCaptureUiHandler$State;

    .line 57
    invoke-direct {p0}, Lcom/android/camera/qrcode/QrCaptureUiHandler;->restartPreviewAndDecode()V

    return-void
.end method

.method private restartPreviewAndDecode()V
    .locals 2

    .line 123
    iget-object v0, p0, Lcom/android/camera/qrcode/QrCaptureUiHandler;->cpatureUI:Lcom/android/camera/qrcode/QrCaptureUiManager;

    if-eqz v0, :cond_0

    .line 124
    iget-object p0, p0, Lcom/android/camera/qrcode/QrCaptureUiHandler;->decodeThread:Lcom/android/camera/qrcode/DecodeThread;

    invoke-virtual {p0}, Lcom/android/camera/qrcode/DecodeThread;->getHandler()Landroid/os/Handler;

    move-result-object p0

    const v1, 0x7f0900e6

    invoke-virtual {v0, p0, v1}, Lcom/android/camera/qrcode/QrCaptureUiManager;->requestPreviewFrame(Landroid/os/Handler;I)V

    :cond_0
    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .locals 5

    .line 62
    iget v0, p1, Landroid/os/Message;->what:I

    const v1, 0x7f0902bb

    if-ne v0, v1, :cond_0

    .line 64
    sget-object p1, Lcom/android/camera/qrcode/QrCaptureUiHandler$State;->ENABLE:Lcom/android/camera/qrcode/QrCaptureUiHandler$State;

    iput-object p1, p0, Lcom/android/camera/qrcode/QrCaptureUiHandler;->state:Lcom/android/camera/qrcode/QrCaptureUiHandler$State;

    .line 65
    invoke-direct {p0}, Lcom/android/camera/qrcode/QrCaptureUiHandler;->restartPreviewAndDecode()V

    goto :goto_1

    :cond_0
    const v1, 0x7f0900e8

    if-ne v0, v1, :cond_3

    .line 68
    sget-object v0, Lcom/android/camera/qrcode/QrCaptureUiHandler$State;->DISABLE:Lcom/android/camera/qrcode/QrCaptureUiHandler$State;

    iput-object v0, p0, Lcom/android/camera/qrcode/QrCaptureUiHandler;->state:Lcom/android/camera/qrcode/QrCaptureUiHandler$State;

    .line 69
    invoke-virtual {p1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_2

    const-string v2, "barcode_bitmap"

    .line 73
    invoke-virtual {v0, v2}, Landroid/os/Bundle;->getByteArray(Ljava/lang/String;)[B

    move-result-object v2

    if-eqz v2, :cond_1

    const/4 v3, 0x0

    .line 75
    array-length v4, v2

    invoke-static {v2, v3, v4, v1}, Landroid/graphics/BitmapFactory;->decodeByteArray([BIILandroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    move-result-object v1

    .line 77
    sget-object v2, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    const/4 v3, 0x1

    invoke-virtual {v1, v2, v3}, Landroid/graphics/Bitmap;->copy(Landroid/graphics/Bitmap$Config;Z)Landroid/graphics/Bitmap;

    move-result-object v1

    :cond_1
    const-string v2, "barcode_scaled_factor"

    .line 79
    invoke-virtual {v0, v2}, Landroid/os/Bundle;->getFloat(Ljava/lang/String;)F

    move-result v0

    goto :goto_0

    :cond_2
    const/high16 v0, 0x3f800000    # 1.0f

    .line 81
    :goto_0
    iget-object p0, p0, Lcom/android/camera/qrcode/QrCaptureUiHandler;->cpatureUI:Lcom/android/camera/qrcode/QrCaptureUiManager;

    if-eqz p0, :cond_6

    .line 82
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Lcom/google/zxing/Result;

    invoke-virtual {p0, p1, v1, v0}, Lcom/android/camera/qrcode/QrCaptureUiManager;->handleDecode(Lcom/google/zxing/Result;Landroid/graphics/Bitmap;F)V

    goto :goto_1

    :cond_3
    const p1, 0x7f0900e7

    const-wide/16 v1, 0x5dc

    if-ne v0, p1, :cond_4

    .line 86
    sget-object p1, Lcom/android/camera/qrcode/QrCaptureUiHandler$State;->ENABLE:Lcom/android/camera/qrcode/QrCaptureUiHandler$State;

    iput-object p1, p0, Lcom/android/camera/qrcode/QrCaptureUiHandler;->state:Lcom/android/camera/qrcode/QrCaptureUiHandler$State;

    .line 88
    iget-object p0, p0, Lcom/android/camera/qrcode/QrCaptureUiHandler;->cpatureUI:Lcom/android/camera/qrcode/QrCaptureUiManager;

    if-eqz p0, :cond_6

    .line 89
    invoke-virtual {p0, v1, v2}, Lcom/android/camera/qrcode/QrCaptureUiManager;->restartPreviewAfterDelay(J)V

    goto :goto_1

    :cond_4
    const p1, 0x7f090174

    if-ne v0, p1, :cond_6

    .line 92
    sget-object p1, Lcom/android/camera/qrcode/QrCaptureUiHandler$State;->ENABLE:Lcom/android/camera/qrcode/QrCaptureUiHandler$State;

    iput-object p1, p0, Lcom/android/camera/qrcode/QrCaptureUiHandler;->state:Lcom/android/camera/qrcode/QrCaptureUiHandler$State;

    .line 94
    iget-object p1, p0, Lcom/android/camera/qrcode/QrCaptureUiHandler;->cpatureUI:Lcom/android/camera/qrcode/QrCaptureUiManager;

    if-eqz p1, :cond_5

    .line 95
    invoke-virtual {p1}, Lcom/android/camera/qrcode/QrCaptureUiManager;->hideBarcodeResultView()V

    .line 98
    :cond_5
    iget-object p0, p0, Lcom/android/camera/qrcode/QrCaptureUiHandler;->cpatureUI:Lcom/android/camera/qrcode/QrCaptureUiManager;

    if-eqz p0, :cond_6

    .line 99
    invoke-virtual {p0, v1, v2}, Lcom/android/camera/qrcode/QrCaptureUiManager;->restartPreviewAfterDelay(J)V

    :cond_6
    :goto_1
    return-void
.end method

.method public quitSynchronously()V
    .locals 2

    .line 105
    sget-object v0, Lcom/android/camera/qrcode/QrCaptureUiHandler$State;->ENABLE:Lcom/android/camera/qrcode/QrCaptureUiHandler$State;

    iput-object v0, p0, Lcom/android/camera/qrcode/QrCaptureUiHandler;->state:Lcom/android/camera/qrcode/QrCaptureUiHandler$State;

    .line 106
    iget-object v0, p0, Lcom/android/camera/qrcode/QrCaptureUiHandler;->decodeThread:Lcom/android/camera/qrcode/DecodeThread;

    invoke-virtual {v0}, Lcom/android/camera/qrcode/DecodeThread;->getHandler()Landroid/os/Handler;

    move-result-object v0

    const v1, 0x7f0902a6

    invoke-static {v0, v1}, Landroid/os/Message;->obtain(Landroid/os/Handler;I)Landroid/os/Message;

    move-result-object v0

    .line 107
    invoke-virtual {v0}, Landroid/os/Message;->sendToTarget()V

    const v0, 0x7f0900e8

    .line 116
    invoke-virtual {p0, v0}, Landroid/os/Handler;->removeMessages(I)V

    const v0, 0x7f0900e7

    .line 117
    invoke-virtual {p0, v0}, Landroid/os/Handler;->removeMessages(I)V

    const v0, 0x7f0902bb

    .line 118
    invoke-virtual {p0, v0}, Landroid/os/Handler;->removeMessages(I)V

    const v0, 0x7f090174

    .line 119
    invoke-virtual {p0, v0}, Landroid/os/Handler;->removeMessages(I)V

    return-void
.end method
