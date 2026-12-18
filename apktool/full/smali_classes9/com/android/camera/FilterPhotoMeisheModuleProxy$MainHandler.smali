.class Lcom/android/camera/FilterPhotoMeisheModuleProxy$MainHandler;
.super Landroid/os/Handler;
.source "FilterPhotoMeisheModuleProxy.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/camera/FilterPhotoMeisheModuleProxy;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "MainHandler"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/camera/FilterPhotoMeisheModuleProxy;


# direct methods
.method public constructor <init>(Lcom/android/camera/FilterPhotoMeisheModuleProxy;)V
    .locals 0

    .line 415
    iput-object p1, p0, Lcom/android/camera/FilterPhotoMeisheModuleProxy$MainHandler;->this$0:Lcom/android/camera/FilterPhotoMeisheModuleProxy;

    .line 416
    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object p1

    invoke-direct {p0, p1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .locals 0

    .line 421
    iget p0, p1, Landroid/os/Message;->what:I

    return-void
.end method
