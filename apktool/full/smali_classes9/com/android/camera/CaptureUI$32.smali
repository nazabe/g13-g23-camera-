.class Lcom/android/camera/CaptureUI$32;
.super Ljava/lang/Object;
.source "CaptureUI.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/CaptureUI;->setHyxZoomSelecterRightMargin()V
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

    .line 1561
    iput-object p1, p0, Lcom/android/camera/CaptureUI$32;->this$0:Lcom/android/camera/CaptureUI;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 1563
    iget-object p0, p0, Lcom/android/camera/CaptureUI$32;->this$0:Lcom/android/camera/CaptureUI;

    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mHyxZoomSelecter:Landroid/widget/HorizontalScrollView;

    iget-object p0, p0, Lcom/android/camera/CaptureUI;->hyxZoomSelecterParams:Landroid/widget/FrameLayout$LayoutParams;

    invoke-virtual {v0, p0}, Landroid/widget/HorizontalScrollView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method
