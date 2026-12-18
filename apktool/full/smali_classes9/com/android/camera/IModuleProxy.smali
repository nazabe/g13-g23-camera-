.class public interface abstract Lcom/android/camera/IModuleProxy;
.super Ljava/lang/Object;
.source "IModuleProxy.java"


# virtual methods
.method public abstract applySettingsToCameraDevice(Landroid/hardware/camera2/CaptureRequest$Builder;)V
.end method

.method public abstract clearSettingsFromCameraDevice(Landroid/hardware/camera2/CaptureRequest$Builder;)V
.end method

.method public abstract closeModePopupList()V
.end method

.method public abstract closeSettingPopupList()Z
.end method

.method public abstract getCameraID()I
.end method

.method public abstract getGLSurfaceThumbBitmap()Ljava/lang/Object;
.end method

.method public abstract getHightSpeedVideoRate()Ljava/lang/String;
.end method

.method public abstract getPictureSize()Ljava/lang/String;
.end method

.method public abstract getPreviewCallbackFormat()I
.end method

.method public abstract getPreviewSize()Ljava/lang/String;
.end method

.method public abstract getSlideBeans()Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/android/camera/ui/SlideBean;",
            ">;"
        }
    .end annotation
.end method

.method public abstract getSnapShotSize()Ljava/lang/String;
.end method

.method public abstract getSpecialCameraPopup()Lcom/android/camera/ui/SpecialCameraPopup;
.end method

.method public abstract getTimeLapsInterval()I
.end method

.method public abstract init()V
.end method

.method public abstract initVideoShutterButton()V
.end method

.method public abstract isARrecording()Z
.end method

.method public abstract isModePopupShow()Z
.end method

.method public abstract isSDCardMounted(Z)V
.end method

.method public abstract isSDCardUpdate()V
.end method

.method public abstract isSettingItemShow(Ljava/lang/String;)Z
.end method

.method public abstract isSettingPopupShow()Z
.end method

.method public abstract needRemoveSettingItems()V
.end method

.method public abstract onActivityResult(IILandroid/content/Intent;)V
.end method

.method public abstract onAutoFocus()V
.end method

.method public abstract onBackPressed()Z
.end method

.method public abstract onCaptureUIFindViewEnd()V
.end method

.method public abstract onConfigurationChanged(Landroid/content/res/Configuration;)V
.end method

.method public abstract onCountDownFinished()V
.end method

.method public abstract onKeyDown(ILandroid/view/KeyEvent;)Z
.end method

.method public abstract onKeyUp(ILandroid/view/KeyEvent;)Z
.end method

.method public abstract onMediaSaved(Landroid/net/Uri;)V
.end method

.method public abstract onNetworkAvailable()V
.end method

.method public abstract onOrientationChanged(I)V
.end method

.method public abstract onPause()V
.end method

.method public abstract onPictureTaken([B)V
.end method

.method public abstract onResume()V
.end method

.method public abstract onShutterButtonClick()V
.end method

.method public abstract onShutterButtonFocus(Z)V
.end method

.method public abstract onShutterButtonLongClick()V
.end method

.method public abstract onSingleTapUp(Landroid/view/View;II)V
.end method

.method public abstract onVideoRecordingStart()V
.end method

.method public abstract onVideoRecordingStop()V
.end method

.method public abstract postInit()V
.end method

.method public abstract switchCamera(Ljava/lang/String;)V
.end method

.method public abstract unInit()V
.end method
