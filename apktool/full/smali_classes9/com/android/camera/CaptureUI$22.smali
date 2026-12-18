.class Lcom/android/camera/CaptureUI$22;
.super Ljava/lang/Object;
.source "CaptureUI.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/CaptureUI;->initHyxZoomSelecterItem()V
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

    .line 1127
    iput-object p1, p0, Lcom/android/camera/CaptureUI$22;->this$0:Lcom/android/camera/CaptureUI;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 1131
    iget-object p1, p0, Lcom/android/camera/CaptureUI$22;->this$0:Lcom/android/camera/CaptureUI;

    invoke-static {p1}, Lcom/android/camera/CaptureUI;->access$300(Lcom/android/camera/CaptureUI;)Lcom/android/camera/CameraActivity;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/camera/CameraActivity;->getCurrentModule()Lcom/android/camera/CaptureModule;

    move-result-object p1

    const/high16 v0, 0x40a00000    # 5.0f

    invoke-virtual {p1, v0}, Lcom/android/camera/CaptureModule;->onZoomChanged(F)V

    .line 1132
    iget-object p1, p0, Lcom/android/camera/CaptureUI$22;->this$0:Lcom/android/camera/CaptureUI;

    invoke-static {p1}, Lcom/android/camera/CaptureUI;->access$300(Lcom/android/camera/CaptureUI;)Lcom/android/camera/CameraActivity;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object p1

    invoke-virtual {p1, v0}, Lcom/android/camera/CaptureUI;->resetZoomRender(F)V

    .line 1133
    iget-object p0, p0, Lcom/android/camera/CaptureUI$22;->this$0:Lcom/android/camera/CaptureUI;

    invoke-virtual {p0, v0}, Lcom/android/camera/CaptureUI;->setCurrentHyxZoomLevel(F)V

    return-void
.end method
