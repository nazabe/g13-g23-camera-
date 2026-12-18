.class Lcom/android/camera/CaptureModule$21;
.super Ljava/lang/Object;
.source "CaptureModule.java"

# interfaces
.implements Landroid/content/DialogInterface$OnCancelListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/CaptureModule;->showStorageDialog()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/camera/CaptureModule;


# direct methods
.method constructor <init>(Lcom/android/camera/CaptureModule;)V
    .locals 0

    .line 2333
    iput-object p1, p0, Lcom/android/camera/CaptureModule$21;->this$0:Lcom/android/camera/CaptureModule;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCancel(Landroid/content/DialogInterface;)V
    .locals 1

    const-string p1, "CAM_CaptureModule"

    const-string v0, "click cancel at select storage dialog"

    .line 2336
    invoke-static {p1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2337
    iget-object p0, p0, Lcom/android/camera/CaptureModule$21;->this$0:Lcom/android/camera/CaptureModule;

    const-string p1, "0"

    invoke-static {p0, p1}, Lcom/android/camera/CaptureModule;->access$5500(Lcom/android/camera/CaptureModule;Ljava/lang/String;)V

    return-void
.end method
