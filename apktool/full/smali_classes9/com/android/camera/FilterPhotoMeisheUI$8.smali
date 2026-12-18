.class Lcom/android/camera/FilterPhotoMeisheUI$8;
.super Ljava/lang/Object;
.source "FilterPhotoMeisheUI.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/FilterPhotoMeisheUI;->setContentContainer()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/camera/FilterPhotoMeisheUI;


# direct methods
.method constructor <init>(Lcom/android/camera/FilterPhotoMeisheUI;)V
    .locals 0

    .line 322
    iput-object p1, p0, Lcom/android/camera/FilterPhotoMeisheUI$8;->this$0:Lcom/android/camera/FilterPhotoMeisheUI;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 325
    iget-object p1, p0, Lcom/android/camera/FilterPhotoMeisheUI$8;->this$0:Lcom/android/camera/FilterPhotoMeisheUI;

    invoke-static {p1}, Lcom/android/camera/FilterPhotoMeisheUI;->access$000(Lcom/android/camera/FilterPhotoMeisheUI;)Lcom/android/camera/CameraActivity;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/camera/CameraActivity;->getCurrentModule()Lcom/android/camera/CaptureModule;

    move-result-object p1

    iget-boolean p1, p1, Lcom/android/camera/CaptureModule;->mTakingPicture:Z

    if-eqz p1, :cond_0

    return-void

    .line 326
    :cond_0
    iget-object p1, p0, Lcom/android/camera/FilterPhotoMeisheUI$8;->this$0:Lcom/android/camera/FilterPhotoMeisheUI;

    invoke-static {p1}, Lcom/android/camera/FilterPhotoMeisheUI;->access$500(Lcom/android/camera/FilterPhotoMeisheUI;)Lcom/android/camera/meishecam/GLRenderer;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/camera/meishecam/GLRenderer;->isEnableUninit()Z

    move-result p1

    if-nez p1, :cond_1

    return-void

    .line 329
    :cond_1
    iget-object p0, p0, Lcom/android/camera/FilterPhotoMeisheUI$8;->this$0:Lcom/android/camera/FilterPhotoMeisheUI;

    invoke-static {p0}, Lcom/android/camera/FilterPhotoMeisheUI;->access$000(Lcom/android/camera/FilterPhotoMeisheUI;)Lcom/android/camera/CameraActivity;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getAnimationManager()Lcom/android/camera/AnimationManager;

    move-result-object p0

    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Lcom/android/camera/AnimationManager;->moveToPositon(I)V

    return-void
.end method
