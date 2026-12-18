.class Lcom/android/camera/AutoPhotoModuleProxy$8;
.super Ljava/lang/Object;
.source "AutoPhotoModuleProxy.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/AutoPhotoModuleProxy;->setFaceBeautyBtnVisible(Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/camera/AutoPhotoModuleProxy;

.field final synthetic val$visible:Z


# direct methods
.method constructor <init>(Lcom/android/camera/AutoPhotoModuleProxy;Z)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 448
    iput-object p1, p0, Lcom/android/camera/AutoPhotoModuleProxy$8;->this$0:Lcom/android/camera/AutoPhotoModuleProxy;

    iput-boolean p2, p0, Lcom/android/camera/AutoPhotoModuleProxy$8;->val$visible:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 451
    iget-object v0, p0, Lcom/android/camera/AutoPhotoModuleProxy$8;->this$0:Lcom/android/camera/AutoPhotoModuleProxy;

    invoke-static {v0}, Lcom/android/camera/AutoPhotoModuleProxy;->access$000(Lcom/android/camera/AutoPhotoModuleProxy;)Lcom/android/camera/ui/SeekBarControlUI;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 452
    iget-boolean v0, p0, Lcom/android/camera/AutoPhotoModuleProxy$8;->val$visible:Z

    if-eqz v0, :cond_0

    .line 453
    iget-object v0, p0, Lcom/android/camera/AutoPhotoModuleProxy$8;->this$0:Lcom/android/camera/AutoPhotoModuleProxy;

    invoke-static {v0}, Lcom/android/camera/AutoPhotoModuleProxy;->access$000(Lcom/android/camera/AutoPhotoModuleProxy;)Lcom/android/camera/ui/SeekBarControlUI;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/android/camera/ui/SeekBarControlUI;->setFaceBeautyBtnVisibility(Z)V

    .line 454
    iget-object p0, p0, Lcom/android/camera/AutoPhotoModuleProxy$8;->this$0:Lcom/android/camera/AutoPhotoModuleProxy;

    invoke-static {p0}, Lcom/android/camera/AutoPhotoModuleProxy;->access$000(Lcom/android/camera/AutoPhotoModuleProxy;)Lcom/android/camera/ui/SeekBarControlUI;

    move-result-object p0

    invoke-virtual {p0, v1}, Lcom/android/camera/ui/SeekBarControlUI;->setBeautySeekBarUIVisibility(Z)V

    goto :goto_0

    .line 456
    :cond_0
    iget-object v0, p0, Lcom/android/camera/AutoPhotoModuleProxy$8;->this$0:Lcom/android/camera/AutoPhotoModuleProxy;

    invoke-static {v0}, Lcom/android/camera/AutoPhotoModuleProxy;->access$000(Lcom/android/camera/AutoPhotoModuleProxy;)Lcom/android/camera/ui/SeekBarControlUI;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/android/camera/ui/SeekBarControlUI;->setFaceBeautyBtnVisibility(Z)V

    .line 457
    iget-object p0, p0, Lcom/android/camera/AutoPhotoModuleProxy$8;->this$0:Lcom/android/camera/AutoPhotoModuleProxy;

    invoke-static {p0}, Lcom/android/camera/AutoPhotoModuleProxy;->access$000(Lcom/android/camera/AutoPhotoModuleProxy;)Lcom/android/camera/ui/SeekBarControlUI;

    move-result-object p0

    invoke-virtual {p0, v1}, Lcom/android/camera/ui/SeekBarControlUI;->setBeautySeekBarUIVisibility(Z)V

    :cond_1
    :goto_0
    return-void
.end method
