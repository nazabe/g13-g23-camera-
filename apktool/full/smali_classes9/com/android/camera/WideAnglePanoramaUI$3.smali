.class Lcom/android/camera/WideAnglePanoramaUI$3;
.super Ljava/lang/Object;
.source "WideAnglePanoramaUI.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/WideAnglePanoramaUI;->setContentView()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/camera/WideAnglePanoramaUI;


# direct methods
.method constructor <init>(Lcom/android/camera/WideAnglePanoramaUI;)V
    .locals 0

    .line 266
    iput-object p1, p0, Lcom/android/camera/WideAnglePanoramaUI$3;->this$0:Lcom/android/camera/WideAnglePanoramaUI;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 269
    iget-object v0, p0, Lcom/android/camera/WideAnglePanoramaUI$3;->this$0:Lcom/android/camera/WideAnglePanoramaUI;

    invoke-static {v0}, Lcom/android/camera/WideAnglePanoramaUI;->access$100(Lcom/android/camera/WideAnglePanoramaUI;)Lcom/android/camera/CameraActivity;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/android/camera/CameraActivity;->setModeSwipeNavVisible(Z)V

    .line 270
    iget-object p0, p0, Lcom/android/camera/WideAnglePanoramaUI$3;->this$0:Lcom/android/camera/WideAnglePanoramaUI;

    invoke-virtual {p0}, Lcom/android/camera/WideAnglePanoramaUI;->initNewUI()V

    return-void
.end method
