.class Lcom/android/camera/CaptureUI$68;
.super Ljava/lang/Object;
.source "CaptureUI.java"

# interfaces
.implements Landroid/view/View$OnTouchListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/camera/CaptureUI;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/camera/CaptureUI;


# direct methods
.method constructor <init>(Lcom/android/camera/CaptureUI;)V
    .locals 0

    .line 4829
    iput-object p1, p0, Lcom/android/camera/CaptureUI$68;->this$0:Lcom/android/camera/CaptureUI;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 5

    .line 4833
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result p1

    const/4 v0, 0x1

    const/4 v1, 0x0

    if-nez p1, :cond_1

    .line 4834
    iget-object p1, p0, Lcom/android/camera/CaptureUI$68;->this$0:Lcom/android/camera/CaptureUI;

    invoke-static {p1, v1}, Lcom/android/camera/CaptureUI;->access$5802(Lcom/android/camera/CaptureUI;Z)Z

    .line 4835
    iget-object p1, p0, Lcom/android/camera/CaptureUI$68;->this$0:Lcom/android/camera/CaptureUI;

    invoke-static {p1}, Lcom/android/camera/CaptureUI;->access$6000(Lcom/android/camera/CaptureUI;)Landroid/os/Handler;

    move-result-object p1

    iget-object v2, p0, Lcom/android/camera/CaptureUI$68;->this$0:Lcom/android/camera/CaptureUI;

    invoke-static {v2}, Lcom/android/camera/CaptureUI;->access$5900(Lcom/android/camera/CaptureUI;)Ljava/lang/Runnable;

    move-result-object v2

    invoke-virtual {p1, v2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 4836
    iget-object p1, p0, Lcom/android/camera/CaptureUI$68;->this$0:Lcom/android/camera/CaptureUI;

    invoke-virtual {p1, p2}, Lcom/android/camera/CaptureUI;->isKeepStillInFocusRegion(Landroid/view/MotionEvent;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 4837
    iget-object p1, p0, Lcom/android/camera/CaptureUI$68;->this$0:Lcom/android/camera/CaptureUI;

    invoke-static {p1, v0}, Lcom/android/camera/CaptureUI;->access$6102(Lcom/android/camera/CaptureUI;Z)Z

    .line 4838
    iget-object p1, p0, Lcom/android/camera/CaptureUI$68;->this$0:Lcom/android/camera/CaptureUI;

    invoke-static {p1}, Lcom/android/camera/CaptureUI;->access$6000(Lcom/android/camera/CaptureUI;)Landroid/os/Handler;

    move-result-object p1

    iget-object v2, p0, Lcom/android/camera/CaptureUI$68;->this$0:Lcom/android/camera/CaptureUI;

    invoke-static {v2}, Lcom/android/camera/CaptureUI;->access$5900(Lcom/android/camera/CaptureUI;)Ljava/lang/Runnable;

    move-result-object v2

    const-wide/16 v3, 0x1f4

    invoke-virtual {p1, v2, v3, v4}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_0

    .line 4840
    :cond_0
    iget-object p1, p0, Lcom/android/camera/CaptureUI$68;->this$0:Lcom/android/camera/CaptureUI;

    invoke-static {p1, v1}, Lcom/android/camera/CaptureUI;->access$6102(Lcom/android/camera/CaptureUI;Z)Z

    .line 4842
    :goto_0
    iget-object p1, p0, Lcom/android/camera/CaptureUI$68;->this$0:Lcom/android/camera/CaptureUI;

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getX()F

    move-result v2

    invoke-static {p1, v2}, Lcom/android/camera/CaptureUI;->access$6202(Lcom/android/camera/CaptureUI;F)F

    .line 4843
    iget-object p1, p0, Lcom/android/camera/CaptureUI$68;->this$0:Lcom/android/camera/CaptureUI;

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getY()F

    move-result v2

    invoke-static {p1, v2}, Lcom/android/camera/CaptureUI;->access$6302(Lcom/android/camera/CaptureUI;F)F

    .line 4844
    iget-object p1, p0, Lcom/android/camera/CaptureUI$68;->this$0:Lcom/android/camera/CaptureUI;

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getX()F

    move-result v2

    float-to-int v2, v2

    invoke-static {p1, v2}, Lcom/android/camera/CaptureUI;->access$6402(Lcom/android/camera/CaptureUI;I)I

    .line 4845
    iget-object p1, p0, Lcom/android/camera/CaptureUI$68;->this$0:Lcom/android/camera/CaptureUI;

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getX()F

    move-result v2

    float-to-int v2, v2

    invoke-static {p1, v2}, Lcom/android/camera/CaptureUI;->access$6502(Lcom/android/camera/CaptureUI;I)I

    .line 4847
    :cond_1
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result p1

    const/4 v2, 0x2

    if-ne v2, p1, :cond_5

    .line 4849
    iget-object p1, p0, Lcom/android/camera/CaptureUI$68;->this$0:Lcom/android/camera/CaptureUI;

    invoke-static {p1}, Lcom/android/camera/CaptureUI;->access$6100(Lcom/android/camera/CaptureUI;)Z

    move-result p1

    if-eqz p1, :cond_2

    iget-object p1, p0, Lcom/android/camera/CaptureUI$68;->this$0:Lcom/android/camera/CaptureUI;

    invoke-static {p1, p2}, Lcom/android/camera/CaptureUI;->access$6600(Lcom/android/camera/CaptureUI;Landroid/view/MotionEvent;)Z

    move-result p1

    if-eqz p1, :cond_2

    iget-object p1, p0, Lcom/android/camera/CaptureUI$68;->this$0:Lcom/android/camera/CaptureUI;

    invoke-static {p1}, Lcom/android/camera/CaptureUI;->access$6200(Lcom/android/camera/CaptureUI;)F

    move-result v3

    iget-object v4, p0, Lcom/android/camera/CaptureUI$68;->this$0:Lcom/android/camera/CaptureUI;

    invoke-static {v4}, Lcom/android/camera/CaptureUI;->access$6300(Lcom/android/camera/CaptureUI;)F

    move-result v4

    invoke-virtual {p1, p2, v3, v4}, Lcom/android/camera/CaptureUI;->isTouchKeepStill(Landroid/view/MotionEvent;FF)Z

    move-result p1

    if-nez p1, :cond_2

    .line 4850
    iget-object p1, p0, Lcom/android/camera/CaptureUI$68;->this$0:Lcom/android/camera/CaptureUI;

    invoke-static {p1}, Lcom/android/camera/CaptureUI;->access$6708(Lcom/android/camera/CaptureUI;)I

    .line 4853
    :cond_2
    iget-object p1, p0, Lcom/android/camera/CaptureUI$68;->this$0:Lcom/android/camera/CaptureUI;

    invoke-static {p1}, Lcom/android/camera/CaptureUI;->access$6700(Lcom/android/camera/CaptureUI;)I

    move-result p1

    if-le p1, v2, :cond_5

    iget-object p1, p0, Lcom/android/camera/CaptureUI$68;->this$0:Lcom/android/camera/CaptureUI;

    invoke-static {p1}, Lcom/android/camera/CaptureUI;->access$5800(Lcom/android/camera/CaptureUI;)Z

    move-result p1

    if-nez p1, :cond_5

    .line 4854
    iget-object p1, p0, Lcom/android/camera/CaptureUI$68;->this$0:Lcom/android/camera/CaptureUI;

    invoke-static {p1}, Lcom/android/camera/CaptureUI;->access$6000(Lcom/android/camera/CaptureUI;)Landroid/os/Handler;

    move-result-object p1

    iget-object v2, p0, Lcom/android/camera/CaptureUI$68;->this$0:Lcom/android/camera/CaptureUI;

    invoke-static {v2}, Lcom/android/camera/CaptureUI;->access$5900(Lcom/android/camera/CaptureUI;)Ljava/lang/Runnable;

    move-result-object v2

    invoke-virtual {p1, v2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 4856
    iget-object p1, p0, Lcom/android/camera/CaptureUI$68;->this$0:Lcom/android/camera/CaptureUI;

    iget-object p1, p1, Lcom/android/camera/CaptureUI;->mFucosView:Landroid/widget/SeekBar;

    const/4 v2, 0x4

    if-eqz p1, :cond_3

    invoke-virtual {p1}, Landroid/widget/SeekBar;->getVisibility()I

    move-result p1

    if-nez p1, :cond_3

    iget-object p1, p0, Lcom/android/camera/CaptureUI$68;->this$0:Lcom/android/camera/CaptureUI;

    iget-object p1, p1, Lcom/android/camera/CaptureUI;->mFucosView:Landroid/widget/SeekBar;

    invoke-virtual {p1, v2}, Landroid/widget/SeekBar;->setVisibility(I)V

    .line 4857
    :cond_3
    iget-object p1, p0, Lcom/android/camera/CaptureUI$68;->this$0:Lcom/android/camera/CaptureUI;

    iget-object p1, p1, Lcom/android/camera/CaptureUI;->mFocusLock:Landroid/widget/ImageView;

    if-eqz p1, :cond_4

    invoke-virtual {p1}, Landroid/widget/ImageView;->getVisibility()I

    move-result p1

    if-nez p1, :cond_4

    iget-object p1, p0, Lcom/android/camera/CaptureUI$68;->this$0:Lcom/android/camera/CaptureUI;

    iget-object p1, p1, Lcom/android/camera/CaptureUI;->mFocusLock:Landroid/widget/ImageView;

    invoke-virtual {p1, v2}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 4858
    :cond_4
    iget-object p1, p0, Lcom/android/camera/CaptureUI$68;->this$0:Lcom/android/camera/CaptureUI;

    invoke-static {p1}, Lcom/android/camera/CaptureUI;->access$1900(Lcom/android/camera/CaptureUI;)I

    move-result v2

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getX()F

    move-result v3

    float-to-int v3, v3

    add-int/2addr v2, v3

    add-int/lit8 v2, v2, -0x4c

    iget-object v3, p0, Lcom/android/camera/CaptureUI$68;->this$0:Lcom/android/camera/CaptureUI;

    invoke-static {v3}, Lcom/android/camera/CaptureUI;->access$2000(Lcom/android/camera/CaptureUI;)I

    move-result v3

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getY()F

    move-result v4

    float-to-int v4, v4

    add-int/2addr v3, v4

    add-int/lit8 v3, v3, -0x4c

    invoke-virtual {p1, v2, v3}, Lcom/android/camera/CaptureUI;->onDragTouchEvent(II)V

    .line 4863
    :cond_5
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result p1

    if-ne v0, p1, :cond_6

    .line 4864
    iget-object p1, p0, Lcom/android/camera/CaptureUI$68;->this$0:Lcom/android/camera/CaptureUI;

    invoke-static {p1}, Lcom/android/camera/CaptureUI;->access$6000(Lcom/android/camera/CaptureUI;)Landroid/os/Handler;

    move-result-object p1

    iget-object p2, p0, Lcom/android/camera/CaptureUI$68;->this$0:Lcom/android/camera/CaptureUI;

    invoke-static {p2}, Lcom/android/camera/CaptureUI;->access$5900(Lcom/android/camera/CaptureUI;)Ljava/lang/Runnable;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 4866
    iget-object p1, p0, Lcom/android/camera/CaptureUI$68;->this$0:Lcom/android/camera/CaptureUI;

    invoke-static {p1, v1}, Lcom/android/camera/CaptureUI;->access$6802(Lcom/android/camera/CaptureUI;I)I

    .line 4867
    iget-object p1, p0, Lcom/android/camera/CaptureUI$68;->this$0:Lcom/android/camera/CaptureUI;

    invoke-static {p1, v1}, Lcom/android/camera/CaptureUI;->access$6702(Lcom/android/camera/CaptureUI;I)I

    .line 4868
    iget-object p1, p0, Lcom/android/camera/CaptureUI$68;->this$0:Lcom/android/camera/CaptureUI;

    invoke-static {p1, v1}, Lcom/android/camera/CaptureUI;->access$6902(Lcom/android/camera/CaptureUI;I)I

    .line 4869
    iget-object p1, p0, Lcom/android/camera/CaptureUI$68;->this$0:Lcom/android/camera/CaptureUI;

    invoke-static {p1}, Lcom/android/camera/CaptureUI;->access$7000(Lcom/android/camera/CaptureUI;)Z

    move-result p1

    if-nez p1, :cond_6

    iget-object p1, p0, Lcom/android/camera/CaptureUI$68;->this$0:Lcom/android/camera/CaptureUI;

    invoke-static {p1}, Lcom/android/camera/CaptureUI;->access$000(Lcom/android/camera/CaptureUI;)Z

    move-result p1

    if-eqz p1, :cond_6

    iget-object p1, p0, Lcom/android/camera/CaptureUI$68;->this$0:Lcom/android/camera/CaptureUI;

    invoke-static {p1}, Lcom/android/camera/CaptureUI;->access$5800(Lcom/android/camera/CaptureUI;)Z

    move-result p1

    if-nez p1, :cond_6

    .line 4870
    iget-object p1, p0, Lcom/android/camera/CaptureUI$68;->this$0:Lcom/android/camera/CaptureUI;

    invoke-static {p1}, Lcom/android/camera/CaptureUI;->access$300(Lcom/android/camera/CaptureUI;)Lcom/android/camera/CameraActivity;

    move-result-object p1

    new-instance p2, Lcom/android/camera/CaptureUI$68$1;

    invoke-direct {p2, p0}, Lcom/android/camera/CaptureUI$68$1;-><init>(Lcom/android/camera/CaptureUI$68;)V

    invoke-virtual {p1, p2}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    :cond_6
    return v1
.end method
