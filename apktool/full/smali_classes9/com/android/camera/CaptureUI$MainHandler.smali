.class Lcom/android/camera/CaptureUI$MainHandler;
.super Landroid/os/Handler;
.source "CaptureUI.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/camera/CaptureUI;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "MainHandler"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/camera/CaptureUI;


# direct methods
.method public constructor <init>(Lcom/android/camera/CaptureUI;)V
    .locals 0

    .line 2141
    iput-object p1, p0, Lcom/android/camera/CaptureUI$MainHandler;->this$0:Lcom/android/camera/CaptureUI;

    .line 2142
    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object p1

    invoke-direct {p0, p1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .locals 5

    .line 2146
    iget v0, p1, Landroid/os/Message;->what:I

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eq v0, v1, :cond_4

    const/4 v1, 0x2

    if-eq v0, v1, :cond_3

    const/4 v1, 0x3

    if-eq v0, v1, :cond_2

    const/4 v1, 0x4

    const-string v3, "CAM_CaptureUI"

    const/4 v4, 0x5

    if-eq v0, v1, :cond_1

    if-eq v0, v4, :cond_0

    goto/16 :goto_0

    .line 2167
    :cond_0
    iget-object p1, p0, Lcom/android/camera/CaptureUI$MainHandler;->this$0:Lcom/android/camera/CaptureUI;

    invoke-static {p1}, Lcom/android/camera/CaptureUI;->access$2200(Lcom/android/camera/CaptureUI;)Lcom/android/camera/ui/RotateTextView;

    move-result-object p1

    if-eqz p1, :cond_5

    iget-object p1, p0, Lcom/android/camera/CaptureUI$MainHandler;->this$0:Lcom/android/camera/CaptureUI;

    invoke-static {p1}, Lcom/android/camera/CaptureUI;->access$2200(Lcom/android/camera/CaptureUI;)Lcom/android/camera/ui/RotateTextView;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/TextView;->getVisibility()I

    move-result p1

    if-nez p1, :cond_5

    .line 2168
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "hideLongShotToast: "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/android/camera/CaptureUI$MainHandler;->this$0:Lcom/android/camera/CaptureUI;

    invoke-static {v0}, Lcom/android/camera/CaptureUI;->access$2200(Lcom/android/camera/CaptureUI;)Lcom/android/camera/ui/RotateTextView;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v3, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 2169
    iget-object p0, p0, Lcom/android/camera/CaptureUI$MainHandler;->this$0:Lcom/android/camera/CaptureUI;

    invoke-static {p0}, Lcom/android/camera/CaptureUI;->access$2200(Lcom/android/camera/CaptureUI;)Lcom/android/camera/ui/RotateTextView;

    move-result-object p0

    const/16 p1, 0x8

    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setVisibility(I)V

    goto :goto_0

    .line 2161
    :cond_1
    iget-object v0, p0, Lcom/android/camera/CaptureUI$MainHandler;->this$0:Lcom/android/camera/CaptureUI;

    invoke-static {v0}, Lcom/android/camera/CaptureUI;->access$2200(Lcom/android/camera/CaptureUI;)Lcom/android/camera/ui/RotateTextView;

    move-result-object v0

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 2162
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "showLongShotToast: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p1, Landroid/os/Message;->arg1:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 2163
    iget-object v0, p0, Lcom/android/camera/CaptureUI$MainHandler;->this$0:Lcom/android/camera/CaptureUI;

    invoke-static {v0}, Lcom/android/camera/CaptureUI;->access$2200(Lcom/android/camera/CaptureUI;)Lcom/android/camera/ui/RotateTextView;

    move-result-object v0

    iget p1, p1, Landroid/os/Message;->arg1:I

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2164
    invoke-virtual {p0, v4}, Landroid/os/Handler;->removeMessages(I)V

    goto :goto_0

    .line 2157
    :cond_2
    iget-object p0, p0, Lcom/android/camera/CaptureUI$MainHandler;->this$0:Lcom/android/camera/CaptureUI;

    invoke-static {p0}, Lcom/android/camera/CaptureUI;->access$2100(Lcom/android/camera/CaptureUI;)V

    goto :goto_0

    .line 2153
    :cond_3
    iget-object p1, p0, Lcom/android/camera/CaptureUI$MainHandler;->this$0:Lcom/android/camera/CaptureUI;

    invoke-static {p1}, Lcom/android/camera/CaptureUI;->access$500(Lcom/android/camera/CaptureUI;)Lcom/android/camera/CaptureModule;

    move-result-object p1

    if-eqz p1, :cond_5

    iget-object p1, p0, Lcom/android/camera/CaptureUI$MainHandler;->this$0:Lcom/android/camera/CaptureUI;

    invoke-static {p1}, Lcom/android/camera/CaptureUI;->access$500(Lcom/android/camera/CaptureUI;)Lcom/android/camera/CaptureModule;

    move-result-object p1

    iget-object v0, p0, Lcom/android/camera/CaptureUI$MainHandler;->this$0:Lcom/android/camera/CaptureUI;

    invoke-static {v0}, Lcom/android/camera/CaptureUI;->access$1900(Lcom/android/camera/CaptureUI;)I

    move-result v0

    iget-object p0, p0, Lcom/android/camera/CaptureUI$MainHandler;->this$0:Lcom/android/camera/CaptureUI;

    invoke-static {p0}, Lcom/android/camera/CaptureUI;->access$2000(Lcom/android/camera/CaptureUI;)I

    move-result p0

    const/4 v1, 0x0

    invoke-virtual {p1, v1, v0, p0, v2}, Lcom/android/camera/CaptureModule;->toDoSingleTapUp(Landroid/view/View;IIZ)V

    goto :goto_0

    .line 2148
    :cond_4
    iget-object p1, p0, Lcom/android/camera/CaptureUI$MainHandler;->this$0:Lcom/android/camera/CaptureUI;

    invoke-virtual {p1, v2}, Lcom/android/camera/CaptureUI;->setShutterButtonProgressVisible(Z)V

    .line 2149
    iget-object p0, p0, Lcom/android/camera/CaptureUI$MainHandler;->this$0:Lcom/android/camera/CaptureUI;

    invoke-virtual {p0, v2}, Lcom/android/camera/CaptureUI;->hideCameraControls(Z)V

    :cond_5
    :goto_0
    return-void
.end method
