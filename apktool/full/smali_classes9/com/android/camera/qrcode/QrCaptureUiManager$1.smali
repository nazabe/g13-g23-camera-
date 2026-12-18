.class Lcom/android/camera/qrcode/QrCaptureUiManager$1;
.super Ljava/lang/Object;
.source "QrCaptureUiManager.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/qrcode/QrCaptureUiManager;->initQrCaptureUI()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/camera/qrcode/QrCaptureUiManager;


# direct methods
.method constructor <init>(Lcom/android/camera/qrcode/QrCaptureUiManager;)V
    .locals 0

    .line 128
    iput-object p1, p0, Lcom/android/camera/qrcode/QrCaptureUiManager$1;->this$0:Lcom/android/camera/qrcode/QrCaptureUiManager;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 131
    iget-object v0, p0, Lcom/android/camera/qrcode/QrCaptureUiManager$1;->this$0:Lcom/android/camera/qrcode/QrCaptureUiManager;

    invoke-static {v0}, Lcom/android/camera/qrcode/QrCaptureUiManager;->access$000(Lcom/android/camera/qrcode/QrCaptureUiManager;)Lcom/android/camera/CameraActivity;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getRootView()Landroid/widget/FrameLayout;

    move-result-object v0

    if-nez v0, :cond_0

    const-string p0, "QrCaptureUiManager"

    const-string v0, "initQrCaptureUI,rootView is null, return"

    .line 133
    invoke-static {p0, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 137
    :cond_0
    iget-object v1, p0, Lcom/android/camera/qrcode/QrCaptureUiManager$1;->this$0:Lcom/android/camera/qrcode/QrCaptureUiManager;

    const v2, 0x7f090072

    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Lcom/android/camera/qrcode/widget/DecodeResultAnimationView;

    invoke-static {v1, v2}, Lcom/android/camera/qrcode/QrCaptureUiManager;->access$102(Lcom/android/camera/qrcode/QrCaptureUiManager;Lcom/android/camera/qrcode/widget/DecodeResultAnimationView;)Lcom/android/camera/qrcode/widget/DecodeResultAnimationView;

    .line 138
    iget-object v1, p0, Lcom/android/camera/qrcode/QrCaptureUiManager$1;->this$0:Lcom/android/camera/qrcode/QrCaptureUiManager;

    invoke-static {v1}, Lcom/android/camera/qrcode/QrCaptureUiManager;->access$100(Lcom/android/camera/qrcode/QrCaptureUiManager;)Lcom/android/camera/qrcode/widget/DecodeResultAnimationView;

    move-result-object v1

    if-eqz v1, :cond_1

    .line 139
    iget-object v1, p0, Lcom/android/camera/qrcode/QrCaptureUiManager$1;->this$0:Lcom/android/camera/qrcode/QrCaptureUiManager;

    invoke-static {v1}, Lcom/android/camera/qrcode/QrCaptureUiManager;->access$100(Lcom/android/camera/qrcode/QrCaptureUiManager;)Lcom/android/camera/qrcode/widget/DecodeResultAnimationView;

    move-result-object v1

    new-instance v2, Lcom/android/camera/qrcode/QrCaptureUiManager$1$1;

    invoke-direct {v2, p0}, Lcom/android/camera/qrcode/QrCaptureUiManager$1$1;-><init>(Lcom/android/camera/qrcode/QrCaptureUiManager$1;)V

    invoke-virtual {v1, v2}, Lcom/android/camera/qrcode/widget/DecodeResultAnimationView;->setAnimationEndListener(Lcom/android/camera/qrcode/widget/DecodeResultAnimationView$OnAnimationEndListener;)V

    .line 148
    :cond_1
    iget-object v1, p0, Lcom/android/camera/qrcode/QrCaptureUiManager$1;->this$0:Lcom/android/camera/qrcode/QrCaptureUiManager;

    const v2, 0x7f090076

    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroidx/constraintlayout/widget/ConstraintLayout;

    invoke-static {v1, v2}, Lcom/android/camera/qrcode/QrCaptureUiManager;->access$202(Lcom/android/camera/qrcode/QrCaptureUiManager;Landroidx/constraintlayout/widget/ConstraintLayout;)Landroidx/constraintlayout/widget/ConstraintLayout;

    .line 149
    iget-object v1, p0, Lcom/android/camera/qrcode/QrCaptureUiManager$1;->this$0:Lcom/android/camera/qrcode/QrCaptureUiManager;

    const v2, 0x7f090074

    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/ImageView;

    invoke-static {v1, v2}, Lcom/android/camera/qrcode/QrCaptureUiManager;->access$302(Lcom/android/camera/qrcode/QrCaptureUiManager;Landroid/widget/ImageView;)Landroid/widget/ImageView;

    .line 150
    iget-object v1, p0, Lcom/android/camera/qrcode/QrCaptureUiManager$1;->this$0:Lcom/android/camera/qrcode/QrCaptureUiManager;

    const v2, 0x7f090077

    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    invoke-static {v1, v2}, Lcom/android/camera/qrcode/QrCaptureUiManager;->access$402(Lcom/android/camera/qrcode/QrCaptureUiManager;Landroid/widget/TextView;)Landroid/widget/TextView;

    .line 151
    iget-object v1, p0, Lcom/android/camera/qrcode/QrCaptureUiManager$1;->this$0:Lcom/android/camera/qrcode/QrCaptureUiManager;

    const v2, 0x7f090073

    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    invoke-static {v1, v2}, Lcom/android/camera/qrcode/QrCaptureUiManager;->access$502(Lcom/android/camera/qrcode/QrCaptureUiManager;Landroid/widget/TextView;)Landroid/widget/TextView;

    .line 152
    iget-object v1, p0, Lcom/android/camera/qrcode/QrCaptureUiManager$1;->this$0:Lcom/android/camera/qrcode/QrCaptureUiManager;

    const v2, 0x7f090075

    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    invoke-static {v1, v0}, Lcom/android/camera/qrcode/QrCaptureUiManager;->access$602(Lcom/android/camera/qrcode/QrCaptureUiManager;Landroid/widget/ImageView;)Landroid/widget/ImageView;

    .line 154
    iget-object v0, p0, Lcom/android/camera/qrcode/QrCaptureUiManager$1;->this$0:Lcom/android/camera/qrcode/QrCaptureUiManager;

    invoke-static {v0}, Lcom/android/camera/qrcode/QrCaptureUiManager;->access$200(Lcom/android/camera/qrcode/QrCaptureUiManager;)Landroidx/constraintlayout/widget/ConstraintLayout;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 155
    iget-object v0, p0, Lcom/android/camera/qrcode/QrCaptureUiManager$1;->this$0:Lcom/android/camera/qrcode/QrCaptureUiManager;

    invoke-static {v0}, Lcom/android/camera/qrcode/QrCaptureUiManager;->access$200(Lcom/android/camera/qrcode/QrCaptureUiManager;)Landroidx/constraintlayout/widget/ConstraintLayout;

    move-result-object v0

    iget-object v1, p0, Lcom/android/camera/qrcode/QrCaptureUiManager$1;->this$0:Lcom/android/camera/qrcode/QrCaptureUiManager;

    invoke-static {v1}, Lcom/android/camera/qrcode/QrCaptureUiManager;->access$700(Lcom/android/camera/qrcode/QrCaptureUiManager;)Landroid/view/View$OnClickListener;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 158
    :cond_2
    iget-object v0, p0, Lcom/android/camera/qrcode/QrCaptureUiManager$1;->this$0:Lcom/android/camera/qrcode/QrCaptureUiManager;

    invoke-static {v0}, Lcom/android/camera/qrcode/QrCaptureUiManager;->access$600(Lcom/android/camera/qrcode/QrCaptureUiManager;)Landroid/widget/ImageView;

    move-result-object v0

    if-eqz v0, :cond_3

    .line 159
    iget-object v0, p0, Lcom/android/camera/qrcode/QrCaptureUiManager$1;->this$0:Lcom/android/camera/qrcode/QrCaptureUiManager;

    invoke-static {v0}, Lcom/android/camera/qrcode/QrCaptureUiManager;->access$600(Lcom/android/camera/qrcode/QrCaptureUiManager;)Landroid/widget/ImageView;

    move-result-object v0

    iget-object p0, p0, Lcom/android/camera/qrcode/QrCaptureUiManager$1;->this$0:Lcom/android/camera/qrcode/QrCaptureUiManager;

    invoke-static {p0}, Lcom/android/camera/qrcode/QrCaptureUiManager;->access$800(Lcom/android/camera/qrcode/QrCaptureUiManager;)Landroid/view/View$OnClickListener;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :cond_3
    return-void
.end method
