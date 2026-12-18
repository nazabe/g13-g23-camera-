.class Lcom/android/camera/ui/PieRenderer$Disappear;
.super Ljava/lang/Object;
.source "PieRenderer.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/camera/ui/PieRenderer;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "Disappear"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/camera/ui/PieRenderer;


# direct methods
.method private constructor <init>(Lcom/android/camera/ui/PieRenderer;)V
    .locals 0

    .line 408
    iput-object p1, p0, Lcom/android/camera/ui/PieRenderer$Disappear;->this$0:Lcom/android/camera/ui/PieRenderer;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/camera/ui/PieRenderer;Lcom/android/camera/ui/PieRenderer$1;)V
    .locals 0

    .line 408
    invoke-direct {p0, p1}, Lcom/android/camera/ui/PieRenderer$Disappear;-><init>(Lcom/android/camera/ui/PieRenderer;)V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 411
    iget-object v0, p0, Lcom/android/camera/ui/PieRenderer$Disappear;->this$0:Lcom/android/camera/ui/PieRenderer;

    invoke-static {v0}, Lcom/android/camera/ui/PieRenderer;->access$700(Lcom/android/camera/ui/PieRenderer;)I

    move-result v0

    const/16 v1, 0x8

    if-ne v0, v1, :cond_0

    return-void

    .line 412
    :cond_0
    iget-object v0, p0, Lcom/android/camera/ui/PieRenderer$Disappear;->this$0:Lcom/android/camera/ui/PieRenderer;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/android/camera/ui/OverlayRenderer;->setVisible(Z)V

    .line 413
    iget-object v0, p0, Lcom/android/camera/ui/PieRenderer$Disappear;->this$0:Lcom/android/camera/ui/PieRenderer;

    invoke-static {v0}, Lcom/android/camera/ui/PieRenderer;->access$900(Lcom/android/camera/ui/PieRenderer;)I

    move-result v2

    invoke-static {v0, v2}, Lcom/android/camera/ui/PieRenderer;->access$802(Lcom/android/camera/ui/PieRenderer;I)I

    .line 414
    iget-object v0, p0, Lcom/android/camera/ui/PieRenderer$Disappear;->this$0:Lcom/android/camera/ui/PieRenderer;

    invoke-static {v0}, Lcom/android/camera/ui/PieRenderer;->access$1100(Lcom/android/camera/ui/PieRenderer;)I

    move-result v2

    invoke-static {v0, v2}, Lcom/android/camera/ui/PieRenderer;->access$1002(Lcom/android/camera/ui/PieRenderer;I)I

    .line 415
    iget-object v0, p0, Lcom/android/camera/ui/PieRenderer$Disappear;->this$0:Lcom/android/camera/ui/PieRenderer;

    invoke-static {v0, v1}, Lcom/android/camera/ui/PieRenderer;->access$702(Lcom/android/camera/ui/PieRenderer;I)I

    .line 416
    iget-object v0, p0, Lcom/android/camera/ui/PieRenderer$Disappear;->this$0:Lcom/android/camera/ui/PieRenderer;

    invoke-static {v0, v1}, Lcom/android/camera/ui/PieRenderer;->access$402(Lcom/android/camera/ui/PieRenderer;Z)Z

    .line 417
    iget-object v0, p0, Lcom/android/camera/ui/PieRenderer$Disappear;->this$0:Lcom/android/camera/ui/PieRenderer;

    invoke-static {v0}, Lcom/android/camera/ui/PieRenderer;->access$1200(Lcom/android/camera/ui/PieRenderer;)Lcom/android/camera/ui/PieRenderer$FucosExposureListener;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 418
    iget-object p0, p0, Lcom/android/camera/ui/PieRenderer$Disappear;->this$0:Lcom/android/camera/ui/PieRenderer;

    invoke-static {p0}, Lcom/android/camera/ui/PieRenderer;->access$1200(Lcom/android/camera/ui/PieRenderer;)Lcom/android/camera/ui/PieRenderer$FucosExposureListener;

    move-result-object p0

    invoke-interface {p0}, Lcom/android/camera/ui/PieRenderer$FucosExposureListener;->onFoucsDisappear()V

    :cond_1
    return-void
.end method
