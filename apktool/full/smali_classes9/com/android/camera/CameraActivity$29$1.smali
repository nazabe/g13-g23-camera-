.class Lcom/android/camera/CameraActivity$29$1;
.super Ljava/lang/Object;
.source "CameraActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/CameraActivity$29;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/android/camera/CameraActivity$29;


# direct methods
.method constructor <init>(Lcom/android/camera/CameraActivity$29;)V
    .locals 0

    .line 3912
    iput-object p1, p0, Lcom/android/camera/CameraActivity$29$1;->this$1:Lcom/android/camera/CameraActivity$29;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    .line 3915
    iget-object v0, p0, Lcom/android/camera/CameraActivity$29$1;->this$1:Lcom/android/camera/CameraActivity$29;

    iget-object v0, v0, Lcom/android/camera/CameraActivity$29;->this$0:Lcom/android/camera/CameraActivity;

    invoke-static {v0}, Lcom/android/camera/CameraActivity;->access$7700(Lcom/android/camera/CameraActivity;)I

    move-result v0

    int-to-float v0, v0

    const/high16 v1, 0x437f0000    # 255.0f

    div-float/2addr v0, v1

    const v1, 0x3e4ccccd    # 0.2f

    add-float/2addr v0, v1

    float-to-double v1, v0

    const-wide/high16 v3, 0x3ff0000000000000L    # 1.0

    cmpl-double v1, v1, v3

    if-lez v1, :cond_0

    const/high16 v0, 0x3f800000    # 1.0f

    .line 3919
    :cond_0
    iget-object v1, p0, Lcom/android/camera/CameraActivity$29$1;->this$1:Lcom/android/camera/CameraActivity$29;

    iget-object v1, v1, Lcom/android/camera/CameraActivity$29;->this$0:Lcom/android/camera/CameraActivity;

    invoke-virtual {v1}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v1

    .line 3920
    iput v0, v1, Landroid/view/WindowManager$LayoutParams;->screenBrightness:F

    .line 3921
    iget-object p0, p0, Lcom/android/camera/CameraActivity$29$1;->this$1:Lcom/android/camera/CameraActivity$29;

    iget-object p0, p0, Lcom/android/camera/CameraActivity$29;->this$0:Lcom/android/camera/CameraActivity;

    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object p0

    invoke-virtual {p0, v1}, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V

    return-void
.end method
