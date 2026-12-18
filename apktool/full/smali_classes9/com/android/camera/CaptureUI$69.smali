.class Lcom/android/camera/CaptureUI$69;
.super Ljava/lang/Object;
.source "CaptureUI.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/CaptureUI;->hideFocsuViewInCenter()V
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

    .line 5125
    iput-object p1, p0, Lcom/android/camera/CaptureUI$69;->this$0:Lcom/android/camera/CaptureUI;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 5129
    iget-object v0, p0, Lcom/android/camera/CaptureUI$69;->this$0:Lcom/android/camera/CaptureUI;

    invoke-static {v0}, Lcom/android/camera/CaptureUI;->access$7100(Lcom/android/camera/CaptureUI;)Landroid/widget/RelativeLayout;

    move-result-object v0

    const/4 v1, 0x4

    if-eqz v0, :cond_0

    .line 5130
    iget-object v0, p0, Lcom/android/camera/CaptureUI$69;->this$0:Lcom/android/camera/CaptureUI;

    invoke-static {v0}, Lcom/android/camera/CaptureUI;->access$7100(Lcom/android/camera/CaptureUI;)Landroid/widget/RelativeLayout;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/widget/RelativeLayout;->setVisibility(I)V

    .line 5132
    :cond_0
    iget-object p0, p0, Lcom/android/camera/CaptureUI$69;->this$0:Lcom/android/camera/CaptureUI;

    iget-object p0, p0, Lcom/android/camera/CaptureUI;->mFocusBox:Landroid/widget/ImageView;

    if-eqz p0, :cond_1

    .line 5133
    invoke-virtual {p0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    :cond_1
    return-void
.end method
