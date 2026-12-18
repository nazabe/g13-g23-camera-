.class Lcom/android/camera/ui/CameraSettingPopupList$1;
.super Landroid/animation/AnimatorListenerAdapter;
.source "CameraSettingPopupList.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/ui/CameraSettingPopupList;->initShowAnimatorListener()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/camera/ui/CameraSettingPopupList;


# direct methods
.method constructor <init>(Lcom/android/camera/ui/CameraSettingPopupList;)V
    .locals 0

    .line 481
    iput-object p1, p0, Lcom/android/camera/ui/CameraSettingPopupList$1;->this$0:Lcom/android/camera/ui/CameraSettingPopupList;

    invoke-direct {p0}, Landroid/animation/AnimatorListenerAdapter;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationEnd(Landroid/animation/Animator;)V
    .locals 0

    .line 487
    iget-object p0, p0, Lcom/android/camera/ui/CameraSettingPopupList$1;->this$0:Lcom/android/camera/ui/CameraSettingPopupList;

    const/4 p1, 0x1

    invoke-virtual {p0, p1}, Landroid/widget/ImageView;->setClickable(Z)V

    return-void
.end method

.method public onAnimationStart(Landroid/animation/Animator;)V
    .locals 0

    .line 484
    iget-object p0, p0, Lcom/android/camera/ui/CameraSettingPopupList$1;->this$0:Lcom/android/camera/ui/CameraSettingPopupList;

    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Landroid/widget/ImageView;->setClickable(Z)V

    return-void
.end method
