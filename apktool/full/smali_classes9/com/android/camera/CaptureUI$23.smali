.class Lcom/android/camera/CaptureUI$23;
.super Ljava/lang/Object;
.source "CaptureUI.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/CaptureUI;->showFrontSoftLightView()V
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

    .line 1263
    iput-object p1, p0, Lcom/android/camera/CaptureUI$23;->this$0:Lcom/android/camera/CaptureUI;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 1265
    iget-object v0, p0, Lcom/android/camera/CaptureUI$23;->this$0:Lcom/android/camera/CaptureUI;

    invoke-static {v0}, Lcom/android/camera/CaptureUI;->access$600(Lcom/android/camera/CaptureUI;)Lcom/android/camera/ui/frontsoftlight/FrontSoftLightView;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/ui/frontsoftlight/FrontSoftLightView;->showFrontSoftLight()V

    .line 1266
    iget-object p0, p0, Lcom/android/camera/CaptureUI$23;->this$0:Lcom/android/camera/CaptureUI;

    invoke-static {p0}, Lcom/android/camera/CaptureUI;->access$300(Lcom/android/camera/CaptureUI;)Lcom/android/camera/CameraActivity;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->makeFrontSoftUI()V

    return-void
.end method
