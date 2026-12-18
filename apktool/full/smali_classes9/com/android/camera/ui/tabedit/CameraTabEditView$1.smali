.class Lcom/android/camera/ui/tabedit/CameraTabEditView$1;
.super Ljava/util/TimerTask;
.source "CameraTabEditView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/ui/tabedit/CameraTabEditView;->onTouchEvent(Landroid/view/MotionEvent;)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/camera/ui/tabedit/CameraTabEditView;


# direct methods
.method constructor <init>(Lcom/android/camera/ui/tabedit/CameraTabEditView;)V
    .locals 0

    .line 466
    iput-object p1, p0, Lcom/android/camera/ui/tabedit/CameraTabEditView$1;->this$0:Lcom/android/camera/ui/tabedit/CameraTabEditView;

    invoke-direct {p0}, Ljava/util/TimerTask;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 0

    .line 469
    iget-object p0, p0, Lcom/android/camera/ui/tabedit/CameraTabEditView$1;->this$0:Lcom/android/camera/ui/tabedit/CameraTabEditView;

    invoke-static {p0}, Lcom/android/camera/ui/tabedit/CameraTabEditView;->access$000(Lcom/android/camera/ui/tabedit/CameraTabEditView;)Lcom/android/camera/ui/tabedit/CameraTabEditDraw;

    move-result-object p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    .line 470
    sput-boolean p0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->isLongClickModule:Z

    :cond_0
    return-void
.end method
