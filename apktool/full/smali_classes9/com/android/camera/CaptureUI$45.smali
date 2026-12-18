.class Lcom/android/camera/CaptureUI$45;
.super Ljava/lang/Object;
.source "CaptureUI.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/CaptureUI;->showRecordVideoForReview(Landroid/graphics/Bitmap;)V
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

    .line 2708
    iput-object p1, p0, Lcom/android/camera/CaptureUI$45;->this$0:Lcom/android/camera/CaptureUI;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 2711
    iget-object p1, p0, Lcom/android/camera/CaptureUI$45;->this$0:Lcom/android/camera/CaptureUI;

    invoke-static {p1}, Lcom/android/camera/CaptureUI;->access$1700(Lcom/android/camera/CaptureUI;)Landroid/widget/FrameLayout;

    move-result-object p1

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/widget/FrameLayout;->setVisibility(I)V

    .line 2712
    iget-object p1, p0, Lcom/android/camera/CaptureUI$45;->this$0:Lcom/android/camera/CaptureUI;

    invoke-static {p1}, Lcom/android/camera/CaptureUI;->access$1800(Lcom/android/camera/CaptureUI;)Landroid/widget/ImageView;

    move-result-object p1

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 2713
    iget-object p1, p0, Lcom/android/camera/CaptureUI$45;->this$0:Lcom/android/camera/CaptureUI;

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Lcom/android/camera/CaptureUI;->showIntentIconUI(Z)V

    .line 2716
    iget-object p0, p0, Lcom/android/camera/CaptureUI$45;->this$0:Lcom/android/camera/CaptureUI;

    invoke-virtual {p0, v0}, Lcom/android/camera/CaptureUI;->setQuickZoomTextVisibility(Z)V

    return-void
.end method
