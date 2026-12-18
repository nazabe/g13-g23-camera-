.class Lcom/android/camera/FocusOverlayManager$MainHandler;
.super Landroid/os/Handler;
.source "FocusOverlayManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/camera/FocusOverlayManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "MainHandler"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/camera/FocusOverlayManager;


# direct methods
.method public constructor <init>(Lcom/android/camera/FocusOverlayManager;Landroid/os/Looper;)V
    .locals 0

    .line 120
    iput-object p1, p0, Lcom/android/camera/FocusOverlayManager$MainHandler;->this$0:Lcom/android/camera/FocusOverlayManager;

    .line 121
    invoke-direct {p0, p2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .locals 0

    .line 126
    iget p1, p1, Landroid/os/Message;->what:I

    if-eqz p1, :cond_0

    goto :goto_0

    .line 128
    :cond_0
    iget-object p1, p0, Lcom/android/camera/FocusOverlayManager$MainHandler;->this$0:Lcom/android/camera/FocusOverlayManager;

    invoke-virtual {p1}, Lcom/android/camera/FocusOverlayManager;->cancelAutoFocus()V

    .line 129
    iget-object p0, p0, Lcom/android/camera/FocusOverlayManager$MainHandler;->this$0:Lcom/android/camera/FocusOverlayManager;

    iget-object p0, p0, Lcom/android/camera/FocusOverlayManager;->mListener:Lcom/android/camera/FocusOverlayManager$Listener;

    invoke-interface {p0}, Lcom/android/camera/FocusOverlayManager$Listener;->startFaceDetection()V

    :goto_0
    return-void
.end method
