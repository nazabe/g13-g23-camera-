.class Lcom/android/camera/ShutterButton$LongClickListener;
.super Ljava/lang/Object;
.source "ShutterButton.java"

# interfaces
.implements Landroid/view/View$OnLongClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/camera/ShutterButton;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "LongClickListener"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/camera/ShutterButton;


# direct methods
.method private constructor <init>(Lcom/android/camera/ShutterButton;)V
    .locals 0

    .line 36
    iput-object p1, p0, Lcom/android/camera/ShutterButton$LongClickListener;->this$0:Lcom/android/camera/ShutterButton;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/camera/ShutterButton;Lcom/android/camera/ShutterButton$1;)V
    .locals 0

    .line 36
    invoke-direct {p0, p1}, Lcom/android/camera/ShutterButton$LongClickListener;-><init>(Lcom/android/camera/ShutterButton;)V

    return-void
.end method


# virtual methods
.method public onLongClick(Landroid/view/View;)Z
    .locals 1

    .line 38
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "ShutterButton onLongClick, mListener = "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/android/camera/ShutterButton$LongClickListener;->this$0:Lcom/android/camera/ShutterButton;

    invoke-static {v0}, Lcom/android/camera/ShutterButton;->access$000(Lcom/android/camera/ShutterButton;)Lcom/android/camera/ShutterButton$OnShutterButtonListener;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "CAM_ShutterButton"

    invoke-static {v0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 39
    iget-object p1, p0, Lcom/android/camera/ShutterButton$LongClickListener;->this$0:Lcom/android/camera/ShutterButton;

    invoke-static {p1}, Lcom/android/camera/ShutterButton;->access$000(Lcom/android/camera/ShutterButton;)Lcom/android/camera/ShutterButton$OnShutterButtonListener;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 40
    iget-object p0, p0, Lcom/android/camera/ShutterButton$LongClickListener;->this$0:Lcom/android/camera/ShutterButton;

    invoke-static {p0}, Lcom/android/camera/ShutterButton;->access$000(Lcom/android/camera/ShutterButton;)Lcom/android/camera/ShutterButton$OnShutterButtonListener;

    move-result-object p0

    invoke-interface {p0}, Lcom/android/camera/ShutterButton$OnShutterButtonListener;->onShutterButtonLongClick()V

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method
