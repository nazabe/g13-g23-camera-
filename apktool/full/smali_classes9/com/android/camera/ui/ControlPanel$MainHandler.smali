.class Lcom/android/camera/ui/ControlPanel$MainHandler;
.super Landroid/os/Handler;
.source "ControlPanel.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/camera/ui/ControlPanel;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "MainHandler"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/camera/ui/ControlPanel;


# direct methods
.method public constructor <init>(Lcom/android/camera/ui/ControlPanel;)V
    .locals 0

    .line 519
    iput-object p1, p0, Lcom/android/camera/ui/ControlPanel$MainHandler;->this$0:Lcom/android/camera/ui/ControlPanel;

    .line 520
    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object p1

    invoke-direct {p0, p1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .locals 0

    .line 0
    return-void
.end method
