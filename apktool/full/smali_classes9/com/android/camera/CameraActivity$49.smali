.class Lcom/android/camera/CameraActivity$49;
.super Ljava/lang/Object;
.source "CameraActivity.java"

# interfaces
.implements Landroid/view/View$OnTouchListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/CameraActivity;->showUndoDeletionBar()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/camera/CameraActivity;


# direct methods
.method constructor <init>(Lcom/android/camera/CameraActivity;)V
    .locals 0

    .line 5529
    iput-object p1, p0, Lcom/android/camera/CameraActivity$49;->this$0:Lcom/android/camera/CameraActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 2

    .line 5532
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result p1

    const/4 v0, 0x0

    const/4 v1, 0x1

    if-nez p1, :cond_0

    .line 5533
    iget-object p0, p0, Lcom/android/camera/CameraActivity$49;->this$0:Lcom/android/camera/CameraActivity;

    invoke-static {p0, v1}, Lcom/android/camera/CameraActivity;->access$8802(Lcom/android/camera/CameraActivity;Z)Z

    goto :goto_0

    .line 5534
    :cond_0
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result p1

    if-ne p1, v1, :cond_1

    .line 5535
    iget-object p0, p0, Lcom/android/camera/CameraActivity$49;->this$0:Lcom/android/camera/CameraActivity;

    invoke-static {p0, v0}, Lcom/android/camera/CameraActivity;->access$8802(Lcom/android/camera/CameraActivity;Z)Z

    :cond_1
    :goto_0
    return v0
.end method
