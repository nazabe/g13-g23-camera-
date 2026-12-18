.class Lcom/android/camera/FilterPhotoMeisheModuleProxy$3;
.super Ljava/lang/Object;
.source "FilterPhotoMeisheModuleProxy.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/FilterPhotoMeisheModuleProxy;->onResume()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/camera/FilterPhotoMeisheModuleProxy;


# direct methods
.method constructor <init>(Lcom/android/camera/FilterPhotoMeisheModuleProxy;)V
    .locals 0

    .line 199
    iput-object p1, p0, Lcom/android/camera/FilterPhotoMeisheModuleProxy$3;->this$0:Lcom/android/camera/FilterPhotoMeisheModuleProxy;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 201
    iget-object p0, p0, Lcom/android/camera/FilterPhotoMeisheModuleProxy$3;->this$0:Lcom/android/camera/FilterPhotoMeisheModuleProxy;

    invoke-static {p0}, Lcom/android/camera/FilterPhotoMeisheModuleProxy;->access$600(Lcom/android/camera/FilterPhotoMeisheModuleProxy;)Lcom/android/camera/CameraActivity;

    move-result-object p0

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/android/camera/CameraActivity;->setModeSwipeNavVisible(Z)V

    return-void
.end method
