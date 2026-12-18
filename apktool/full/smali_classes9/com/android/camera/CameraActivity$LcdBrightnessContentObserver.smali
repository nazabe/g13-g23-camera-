.class Lcom/android/camera/CameraActivity$LcdBrightnessContentObserver;
.super Landroid/database/ContentObserver;
.source "CameraActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/camera/CameraActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "LcdBrightnessContentObserver"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/camera/CameraActivity;


# direct methods
.method public constructor <init>(Lcom/android/camera/CameraActivity;)V
    .locals 0

    .line 6111
    iput-object p1, p0, Lcom/android/camera/CameraActivity$LcdBrightnessContentObserver;->this$0:Lcom/android/camera/CameraActivity;

    const/4 p1, 0x0

    .line 6112
    invoke-direct {p0, p1}, Landroid/database/ContentObserver;-><init>(Landroid/os/Handler;)V

    return-void
.end method


# virtual methods
.method public onChange(Z)V
    .locals 0

    .line 6117
    iget-object p1, p0, Lcom/android/camera/CameraActivity$LcdBrightnessContentObserver;->this$0:Lcom/android/camera/CameraActivity;

    invoke-static {p1}, Lcom/android/camera/CameraActivity;->access$7500(Lcom/android/camera/CameraActivity;)V

    .line 6118
    iget-object p0, p0, Lcom/android/camera/CameraActivity$LcdBrightnessContentObserver;->this$0:Lcom/android/camera/CameraActivity;

    invoke-static {p0}, Lcom/android/camera/CameraActivity;->access$7700(Lcom/android/camera/CameraActivity;)I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/android/camera/CameraActivity;->changeScreenBrightness(I)V

    return-void
.end method
