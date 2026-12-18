.class Lcom/android/camera/CaptureUI$67$1;
.super Ljava/lang/Object;
.source "CaptureUI.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/CaptureUI$67;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/android/camera/CaptureUI$67;


# direct methods
.method constructor <init>(Lcom/android/camera/CaptureUI$67;)V
    .locals 0

    .line 4819
    iput-object p1, p0, Lcom/android/camera/CaptureUI$67$1;->this$1:Lcom/android/camera/CaptureUI$67;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 4822
    iget-object v0, p0, Lcom/android/camera/CaptureUI$67$1;->this$1:Lcom/android/camera/CaptureUI$67;

    iget-object v0, v0, Lcom/android/camera/CaptureUI$67;->this$0:Lcom/android/camera/CaptureUI;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/android/camera/CaptureUI;->access$5802(Lcom/android/camera/CaptureUI;Z)Z

    .line 4823
    iget-object p0, p0, Lcom/android/camera/CaptureUI$67$1;->this$1:Lcom/android/camera/CaptureUI$67;

    iget-object p0, p0, Lcom/android/camera/CaptureUI$67;->this$0:Lcom/android/camera/CaptureUI;

    invoke-virtual {p0}, Lcom/android/camera/CaptureUI;->changeCurrentFocusViewLockSt()V

    return-void
.end method
