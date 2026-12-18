.class Lcom/android/camera/FilterPhotoMeisheUI$5$1;
.super Ljava/lang/Object;
.source "FilterPhotoMeisheUI.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/FilterPhotoMeisheUI$5;->onSurfaceChanged(Landroid/graphics/SurfaceTexture;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/android/camera/FilterPhotoMeisheUI$5;


# direct methods
.method constructor <init>(Lcom/android/camera/FilterPhotoMeisheUI$5;)V
    .locals 0

    .line 279
    iput-object p1, p0, Lcom/android/camera/FilterPhotoMeisheUI$5$1;->this$1:Lcom/android/camera/FilterPhotoMeisheUI$5;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 0

    .line 281
    iget-object p0, p0, Lcom/android/camera/FilterPhotoMeisheUI$5$1;->this$1:Lcom/android/camera/FilterPhotoMeisheUI$5;

    iget-object p0, p0, Lcom/android/camera/FilterPhotoMeisheUI$5;->this$0:Lcom/android/camera/FilterPhotoMeisheUI;

    invoke-static {p0}, Lcom/android/camera/FilterPhotoMeisheUI;->access$000(Lcom/android/camera/FilterPhotoMeisheUI;)Lcom/android/camera/CameraActivity;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getAnimationManager()Lcom/android/camera/AnimationManager;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/camera/AnimationManager;->hidePreviewBlurWidthAnim()V

    return-void
.end method
