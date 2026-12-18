.class Lcom/android/camera/ui/CountDownView$MainHandler;
.super Landroid/os/Handler;
.source "CountDownView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/camera/ui/CountDownView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "MainHandler"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/camera/ui/CountDownView;


# direct methods
.method public constructor <init>(Lcom/android/camera/ui/CountDownView;)V
    .locals 0

    .line 193
    iput-object p1, p0, Lcom/android/camera/ui/CountDownView$MainHandler;->this$0:Lcom/android/camera/ui/CountDownView;

    .line 194
    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object p1

    invoke-direct {p0, p1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .locals 1

    .line 198
    iget p1, p1, Landroid/os/Message;->what:I

    const/4 v0, 0x1

    if-ne p1, v0, :cond_0

    .line 199
    iget-object p0, p0, Lcom/android/camera/ui/CountDownView$MainHandler;->this$0:Lcom/android/camera/ui/CountDownView;

    invoke-static {p0}, Lcom/android/camera/ui/CountDownView;->access$300(Lcom/android/camera/ui/CountDownView;)I

    move-result p1

    sub-int/2addr p1, v0

    invoke-static {p0, p1}, Lcom/android/camera/ui/CountDownView;->access$500(Lcom/android/camera/ui/CountDownView;I)V

    :cond_0
    return-void
.end method
