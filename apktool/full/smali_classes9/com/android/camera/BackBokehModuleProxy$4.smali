.class Lcom/android/camera/BackBokehModuleProxy$4;
.super Ljava/lang/Object;
.source "BackBokehModuleProxy.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/BackBokehModuleProxy;->setFaceBeautyBtnVisible(Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/camera/BackBokehModuleProxy;

.field final synthetic val$visible:Z


# direct methods
.method constructor <init>(Lcom/android/camera/BackBokehModuleProxy;Z)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 436
    iput-object p1, p0, Lcom/android/camera/BackBokehModuleProxy$4;->this$0:Lcom/android/camera/BackBokehModuleProxy;

    iput-boolean p2, p0, Lcom/android/camera/BackBokehModuleProxy$4;->val$visible:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 439
    iget-boolean v0, p0, Lcom/android/camera/BackBokehModuleProxy$4;->val$visible:Z

    if-eqz v0, :cond_0

    .line 440
    iget-object v0, p0, Lcom/android/camera/BackBokehModuleProxy$4;->this$0:Lcom/android/camera/BackBokehModuleProxy;

    invoke-static {v0}, Lcom/android/camera/BackBokehModuleProxy;->access$000(Lcom/android/camera/BackBokehModuleProxy;)Lcom/android/camera/ui/SeekBarControlUI;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/android/camera/ui/SeekBarControlUI;->setFaceBeautyBtnVisibility(Z)V

    .line 441
    iget-object p0, p0, Lcom/android/camera/BackBokehModuleProxy$4;->this$0:Lcom/android/camera/BackBokehModuleProxy;

    invoke-static {p0}, Lcom/android/camera/BackBokehModuleProxy;->access$000(Lcom/android/camera/BackBokehModuleProxy;)Lcom/android/camera/ui/SeekBarControlUI;

    move-result-object p0

    invoke-virtual {p0, v1}, Lcom/android/camera/ui/SeekBarControlUI;->setSeekBarUIVisibility(Z)V

    goto :goto_0

    .line 443
    :cond_0
    iget-object v0, p0, Lcom/android/camera/BackBokehModuleProxy$4;->this$0:Lcom/android/camera/BackBokehModuleProxy;

    invoke-static {v0}, Lcom/android/camera/BackBokehModuleProxy;->access$000(Lcom/android/camera/BackBokehModuleProxy;)Lcom/android/camera/ui/SeekBarControlUI;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/android/camera/ui/SeekBarControlUI;->setFaceBeautyBtnVisibility(Z)V

    .line 444
    iget-object p0, p0, Lcom/android/camera/BackBokehModuleProxy$4;->this$0:Lcom/android/camera/BackBokehModuleProxy;

    invoke-static {p0}, Lcom/android/camera/BackBokehModuleProxy;->access$000(Lcom/android/camera/BackBokehModuleProxy;)Lcom/android/camera/ui/SeekBarControlUI;

    move-result-object p0

    invoke-virtual {p0, v1}, Lcom/android/camera/ui/SeekBarControlUI;->setSeekBarUIVisibility(Z)V

    :goto_0
    return-void
.end method
