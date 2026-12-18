.class Lcom/android/camera/ManualPhotoUI$7;
.super Ljava/lang/Object;
.source "ManualPhotoUI.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/ManualPhotoUI;->initPrivateUI()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/camera/ManualPhotoUI;


# direct methods
.method constructor <init>(Lcom/android/camera/ManualPhotoUI;)V
    .locals 0

    .line 364
    iput-object p1, p0, Lcom/android/camera/ManualPhotoUI$7;->this$0:Lcom/android/camera/ManualPhotoUI;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 367
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI$7;->this$0:Lcom/android/camera/ManualPhotoUI;

    invoke-static {v0}, Lcom/android/camera/ManualPhotoUI;->access$1000(Lcom/android/camera/ManualPhotoUI;)Lcom/android/camera/CameraActivity;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/android/camera/CameraActivity;->setModeSwipeNavVisible(Z)V

    .line 368
    iget-object p0, p0, Lcom/android/camera/ManualPhotoUI$7;->this$0:Lcom/android/camera/ManualPhotoUI;

    invoke-virtual {p0}, Lcom/android/camera/ManualPhotoUI;->initNewUI()V

    return-void
.end method
