.class Lcom/android/camera/CameraUI$3;
.super Ljava/lang/Object;
.source "CameraUI.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/CameraUI;->clearTopBarContainer()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/camera/CameraUI;


# direct methods
.method constructor <init>(Lcom/android/camera/CameraUI;)V
    .locals 0

    .line 172
    iput-object p1, p0, Lcom/android/camera/CameraUI$3;->this$0:Lcom/android/camera/CameraUI;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 0

    .line 175
    iget-object p0, p0, Lcom/android/camera/CameraUI$3;->this$0:Lcom/android/camera/CameraUI;

    invoke-static {p0}, Lcom/android/camera/CameraUI;->access$000(Lcom/android/camera/CameraUI;)Landroid/widget/FrameLayout;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/FrameLayout;->removeAllViews()V

    return-void
.end method
