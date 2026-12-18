.class Lcom/android/camera/AudioSpectrumView$1;
.super Ljava/lang/Object;
.source "AudioSpectrumView.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/AudioSpectrumView;->initLoop()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/camera/AudioSpectrumView;


# direct methods
.method constructor <init>(Lcom/android/camera/AudioSpectrumView;)V
    .locals 0

    .line 99
    iput-object p1, p0, Lcom/android/camera/AudioSpectrumView$1;->this$0:Lcom/android/camera/AudioSpectrumView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 102
    iget-object v0, p0, Lcom/android/camera/AudioSpectrumView$1;->this$0:Lcom/android/camera/AudioSpectrumView;

    invoke-static {v0}, Lcom/android/camera/AudioSpectrumView;->access$000(Lcom/android/camera/AudioSpectrumView;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/android/camera/AudioSpectrumView$1;->this$0:Lcom/android/camera/AudioSpectrumView;

    invoke-static {v0}, Lcom/android/camera/AudioSpectrumView;->access$100(Lcom/android/camera/AudioSpectrumView;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 104
    :try_start_0
    iget-object v0, p0, Lcom/android/camera/AudioSpectrumView$1;->this$0:Lcom/android/camera/AudioSpectrumView;

    invoke-static {v0}, Lcom/android/camera/AudioSpectrumView;->access$200(Lcom/android/camera/AudioSpectrumView;)I

    move-result v0

    int-to-long v0, v0

    invoke-static {v0, v1}, Ljava/lang/Thread;->sleep(J)V

    .line 105
    iget-object v0, p0, Lcom/android/camera/AudioSpectrumView$1;->this$0:Lcom/android/camera/AudioSpectrumView;

    invoke-static {v0}, Lcom/android/camera/AudioSpectrumView;->access$300(Lcom/android/camera/AudioSpectrumView;)V

    .line 106
    iget-object p0, p0, Lcom/android/camera/AudioSpectrumView$1;->this$0:Lcom/android/camera/AudioSpectrumView;

    invoke-static {p0}, Lcom/android/camera/AudioSpectrumView;->access$400(Lcom/android/camera/AudioSpectrumView;)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception p0

    .line 108
    invoke-virtual {p0}, Ljava/lang/InterruptedException;->printStackTrace()V

    goto :goto_1

    .line 111
    :cond_0
    :goto_0
    iget-object v0, p0, Lcom/android/camera/AudioSpectrumView$1;->this$0:Lcom/android/camera/AudioSpectrumView;

    invoke-static {v0}, Lcom/android/camera/AudioSpectrumView;->access$000(Lcom/android/camera/AudioSpectrumView;)Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/android/camera/AudioSpectrumView$1;->this$0:Lcom/android/camera/AudioSpectrumView;

    invoke-static {v0}, Lcom/android/camera/AudioSpectrumView;->access$100(Lcom/android/camera/AudioSpectrumView;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 113
    :try_start_1
    iget-object v0, p0, Lcom/android/camera/AudioSpectrumView$1;->this$0:Lcom/android/camera/AudioSpectrumView;

    invoke-static {v0}, Lcom/android/camera/AudioSpectrumView;->access$200(Lcom/android/camera/AudioSpectrumView;)I

    move-result v0

    int-to-long v0, v0

    invoke-static {v0, v1}, Ljava/lang/Thread;->sleep(J)V

    .line 114
    iget-object v0, p0, Lcom/android/camera/AudioSpectrumView$1;->this$0:Lcom/android/camera/AudioSpectrumView;

    invoke-static {v0}, Lcom/android/camera/AudioSpectrumView;->access$300(Lcom/android/camera/AudioSpectrumView;)V

    .line 115
    iget-object v0, p0, Lcom/android/camera/AudioSpectrumView$1;->this$0:Lcom/android/camera/AudioSpectrumView;

    invoke-static {v0}, Lcom/android/camera/AudioSpectrumView;->access$400(Lcom/android/camera/AudioSpectrumView;)V
    :try_end_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_0

    :catch_1
    move-exception v0

    .line 117
    invoke-virtual {v0}, Ljava/lang/InterruptedException;->printStackTrace()V

    goto :goto_0

    :cond_1
    :goto_1
    return-void
.end method
