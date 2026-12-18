.class Lcom/android/camera/CameraActivity$8$1;
.super Ljava/lang/Object;
.source "CameraActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/CameraActivity$8;->onDataFocusChanged(IZ)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/android/camera/CameraActivity$8;


# direct methods
.method constructor <init>(Lcom/android/camera/CameraActivity$8;)V
    .locals 0

    .line 1152
    iput-object p1, p0, Lcom/android/camera/CameraActivity$8$1;->this$1:Lcom/android/camera/CameraActivity$8;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 0

    .line 1155
    iget-object p0, p0, Lcom/android/camera/CameraActivity$8$1;->this$1:Lcom/android/camera/CameraActivity$8;

    iget-object p0, p0, Lcom/android/camera/CameraActivity$8;->this$0:Lcom/android/camera/CameraActivity;

    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->updateStorageSpaceAndHint()V

    return-void
.end method
