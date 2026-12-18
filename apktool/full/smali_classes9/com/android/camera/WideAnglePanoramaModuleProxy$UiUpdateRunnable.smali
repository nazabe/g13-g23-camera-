.class Lcom/android/camera/WideAnglePanoramaModuleProxy$UiUpdateRunnable;
.super Ljava/lang/Object;
.source "WideAnglePanoramaModuleProxy.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/camera/WideAnglePanoramaModuleProxy;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "UiUpdateRunnable"
.end annotation


# instance fields
.field private mDetectResult:I

.field final synthetic this$0:Lcom/android/camera/WideAnglePanoramaModuleProxy;


# direct methods
.method private constructor <init>(Lcom/android/camera/WideAnglePanoramaModuleProxy;)V
    .locals 0

    .line 681
    iput-object p1, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy$UiUpdateRunnable;->this$0:Lcom/android/camera/WideAnglePanoramaModuleProxy;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/camera/WideAnglePanoramaModuleProxy;Lcom/android/camera/WideAnglePanoramaModuleProxy$1;)V
    .locals 0

    .line 681
    invoke-direct {p0, p1}, Lcom/android/camera/WideAnglePanoramaModuleProxy$UiUpdateRunnable;-><init>(Lcom/android/camera/WideAnglePanoramaModuleProxy;)V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 692
    iget v0, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy$UiUpdateRunnable;->mDetectResult:I

    const/4 v1, -0x2

    const/4 v2, 0x4

    if-eq v0, v1, :cond_1

    const/4 v1, -0x1

    if-eq v0, v1, :cond_1

    const/4 v1, 0x1

    if-eq v0, v1, :cond_1

    const/4 v1, 0x2

    const/4 v3, 0x0

    if-eq v0, v1, :cond_0

    const/4 v1, 0x3

    if-eq v0, v1, :cond_0

    if-eq v0, v2, :cond_0

    goto :goto_0

    :cond_0
    move v2, v3

    .line 717
    :cond_1
    :goto_0
    iget-object v0, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy$UiUpdateRunnable;->this$0:Lcom/android/camera/WideAnglePanoramaModuleProxy;

    invoke-virtual {v0}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->isEngineRunning()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 718
    iget-object v0, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy$UiUpdateRunnable;->this$0:Lcom/android/camera/WideAnglePanoramaModuleProxy;

    invoke-static {v0}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->access$400(Lcom/android/camera/WideAnglePanoramaModuleProxy;)Lcom/android/camera/WideAnglePanoramaUI;

    move-result-object v0

    iget p0, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy$UiUpdateRunnable;->mDetectResult:I

    invoke-virtual {v0, v2, p0}, Lcom/android/camera/WideAnglePanoramaUI;->drawWarningText(II)V

    goto :goto_1

    .line 722
    :cond_2
    iget-object p0, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy$UiUpdateRunnable;->this$0:Lcom/android/camera/WideAnglePanoramaModuleProxy;

    invoke-static {p0}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->access$400(Lcom/android/camera/WideAnglePanoramaModuleProxy;)Lcom/android/camera/WideAnglePanoramaUI;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/camera/WideAnglePanoramaUI;->hideAllWarningView()V

    :goto_1
    return-void
.end method

.method public setDetectResult(I)V
    .locals 0

    .line 685
    iput p1, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy$UiUpdateRunnable;->mDetectResult:I

    return-void
.end method
