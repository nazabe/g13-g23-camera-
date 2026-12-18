.class Lcom/android/camera/FilterPhotoMeisheUI$9;
.super Ljava/lang/Object;
.source "FilterPhotoMeisheUI.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/FilterPhotoMeisheUI;->initDSP()V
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

    .line 360
    iput-object p1, p0, Lcom/android/camera/FilterPhotoMeisheUI$9;->this$0:Lcom/android/camera/FilterPhotoMeisheUI;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 362
    iget-object p0, p0, Lcom/android/camera/FilterPhotoMeisheUI$9;->this$0:Lcom/android/camera/FilterPhotoMeisheUI;

    invoke-static {p0}, Lcom/android/camera/FilterPhotoMeisheUI;->access$000(Lcom/android/camera/FilterPhotoMeisheUI;)Lcom/android/camera/CameraActivity;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getCurrentModule()Lcom/android/camera/CaptureModule;

    move-result-object p0

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/android/camera/CaptureModule;->restartSession(Z)V

    return-void
.end method
