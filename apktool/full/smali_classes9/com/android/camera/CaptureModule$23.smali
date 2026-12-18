.class Lcom/android/camera/CaptureModule$23;
.super Ljava/lang/Object;
.source "CaptureModule.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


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

.field final synthetic val$prefs:Landroid/content/SharedPreferences;


# direct methods
.method constructor <init>(Lcom/android/camera/CaptureModule;Landroid/content/SharedPreferences;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 2308
    iput-object p1, p0, Lcom/android/camera/CaptureModule$23;->this$0:Lcom/android/camera/CaptureModule;

    iput-object p2, p0, Lcom/android/camera/CaptureModule$23;->val$prefs:Landroid/content/SharedPreferences;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 1

    const-string p1, "CAM_CaptureModule"

    const-string p2, "click ok at select storage dialog"

    .line 2311
    invoke-static {p1, p2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2312
    iget-object p1, p0, Lcom/android/camera/CaptureModule$23;->val$prefs:Landroid/content/SharedPreferences;

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string p2, "sdcard_after_location_dialog_show"

    const/4 v0, 0x1

    invoke-interface {p1, p2, v0}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 2313
    invoke-static {}, Lcom/android/camera/Storage;->isWriteable()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 2314
    invoke-static {v0}, Lcom/android/camera/Storage;->setNewSDCard(Z)V

    .line 2315
    iget-object p1, p0, Lcom/android/camera/CaptureModule$23;->this$0:Lcom/android/camera/CaptureModule;

    const-string p2, "1"

    invoke-static {p1, p2}, Lcom/android/camera/CaptureModule;->access$5500(Lcom/android/camera/CaptureModule;Ljava/lang/String;)V

    goto :goto_0

    .line 2317
    :cond_0
    iget-object p1, p0, Lcom/android/camera/CaptureModule$23;->this$0:Lcom/android/camera/CaptureModule;

    const-string p2, "0"

    invoke-static {p1, p2}, Lcom/android/camera/CaptureModule;->access$5500(Lcom/android/camera/CaptureModule;Ljava/lang/String;)V

    .line 2319
    :goto_0
    iget-object p1, p0, Lcom/android/camera/CaptureModule$23;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {p1}, Lcom/android/camera/CaptureModule;->access$000(Lcom/android/camera/CaptureModule;)Lcom/android/camera/CameraActivity;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/camera/CameraActivity;->updateStorageSpaceAndHint()V

    .line 2320
    iget-object p0, p0, Lcom/android/camera/CaptureModule$23;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {p0}, Lcom/android/camera/CaptureModule;->access$000(Lcom/android/camera/CaptureModule;)Lcom/android/camera/CameraActivity;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxy()Lcom/android/camera/IModuleProxy;

    move-result-object p0

    invoke-interface {p0}, Lcom/android/camera/IModuleProxy;->isSDCardUpdate()V

    return-void
.end method
