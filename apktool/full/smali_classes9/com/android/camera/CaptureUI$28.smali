.class Lcom/android/camera/CaptureUI$28;
.super Ljava/lang/Object;
.source "CaptureUI.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/CaptureUI;->initQucikZoomPosition()V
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

    .line 1415
    iput-object p1, p0, Lcom/android/camera/CaptureUI$28;->this$0:Lcom/android/camera/CaptureUI;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 1417
    iget-object p0, p0, Lcom/android/camera/CaptureUI$28;->this$0:Lcom/android/camera/CaptureUI;

    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mQuickZoomText:Lcom/android/camera/ui/QuickZoomText;

    iget-object p0, p0, Lcom/android/camera/CaptureUI;->quickZoomParams:Landroid/widget/FrameLayout$LayoutParams;

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method
