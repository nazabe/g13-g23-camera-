.class public Lcom/android/camera/FocusStateListener;
.super Ljava/lang/Object;
.source "FocusStateListener.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "CAM_FocusStateListe"


# instance fields
.field private mUI:Lcom/android/camera/CaptureUI;


# direct methods
.method public constructor <init>(Lcom/android/camera/CaptureUI;)V
    .locals 0

    .line 40
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 41
    iput-object p1, p0, Lcom/android/camera/FocusStateListener;->mUI:Lcom/android/camera/CaptureUI;

    return-void
.end method


# virtual methods
.method public onFocusStatusUpdate(I)V
    .locals 3

    const/4 v0, 0x0

    const/4 v1, 0x1

    const-string v2, "CAM_FocusStateListe"

    packed-switch p1, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    const-string p1, "CONTROL_AF_STATE_PASSIVE_UNFOCUSED onFocusFailed"

    .line 71
    invoke-static {v2, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 72
    iget-object p0, p0, Lcom/android/camera/FocusStateListener;->mUI:Lcom/android/camera/CaptureUI;

    invoke-virtual {p0, v1}, Lcom/android/camera/CaptureUI;->onFocusFailed(Z)V

    goto :goto_0

    :pswitch_1
    const-string p1, "CONTROL_AF_STATE_NOT_FOCUSED_LOCKED onFocusFailed"

    .line 55
    invoke-static {v2, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 56
    iget-object p0, p0, Lcom/android/camera/FocusStateListener;->mUI:Lcom/android/camera/CaptureUI;

    invoke-virtual {p0, v0}, Lcom/android/camera/CaptureUI;->onFocusFailed(Z)V

    goto :goto_0

    :pswitch_2
    const-string p1, "CONTROL_AF_STATE_FOCUSED_LOCKED onFocusSucceeded"

    .line 51
    invoke-static {v2, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 52
    iget-object p0, p0, Lcom/android/camera/FocusStateListener;->mUI:Lcom/android/camera/CaptureUI;

    invoke-virtual {p0, v0}, Lcom/android/camera/CaptureUI;->onFocusSucceeded(Z)V

    goto :goto_0

    :pswitch_3
    const-string p1, "CONTROL_AF_STATE_ACTIVE_SCAN onFocusStarted"

    .line 47
    invoke-static {v2, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 48
    iget-object p0, p0, Lcom/android/camera/FocusStateListener;->mUI:Lcom/android/camera/CaptureUI;

    invoke-virtual {p0}, Lcom/android/camera/CaptureUI;->onFocusStarted()V

    goto :goto_0

    :pswitch_4
    const-string p1, "CONTROL_AF_STATE_PASSIVE_FOCUSED onFocusSucceeded"

    .line 59
    invoke-static {v2, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 60
    iget-object p1, p0, Lcom/android/camera/FocusStateListener;->mUI:Lcom/android/camera/CaptureUI;

    invoke-virtual {p1}, Lcom/android/camera/CaptureUI;->cancelPieFocus()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 61
    iget-object p0, p0, Lcom/android/camera/FocusStateListener;->mUI:Lcom/android/camera/CaptureUI;

    invoke-virtual {p0, v1}, Lcom/android/camera/CaptureUI;->clearFocusForExposurebar(Z)V

    goto :goto_0

    .line 63
    :cond_0
    iget-object p0, p0, Lcom/android/camera/FocusStateListener;->mUI:Lcom/android/camera/CaptureUI;

    invoke-virtual {p0, v1}, Lcom/android/camera/CaptureUI;->onFocusSucceeded(Z)V

    goto :goto_0

    :pswitch_5
    const-string p1, "CONTROL_AF_STATE_PASSIVE_SCAN onFocusStarted"

    .line 67
    invoke-static {v2, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 68
    iget-object p0, p0, Lcom/android/camera/FocusStateListener;->mUI:Lcom/android/camera/CaptureUI;

    invoke-virtual {p0}, Lcom/android/camera/CaptureUI;->onFocusStarted()V

    goto :goto_0

    :pswitch_6
    const-string p1, "CONTROL_AF_STATE_INACTIVE clearFocus"

    .line 75
    invoke-static {v2, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 76
    iget-object p0, p0, Lcom/android/camera/FocusStateListener;->mUI:Lcom/android/camera/CaptureUI;

    invoke-virtual {p0, v1}, Lcom/android/camera/CaptureUI;->clearFocusForExposurebar(Z)V

    :goto_0
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
