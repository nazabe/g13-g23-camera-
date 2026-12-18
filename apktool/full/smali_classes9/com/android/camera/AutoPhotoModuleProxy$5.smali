.class Lcom/android/camera/AutoPhotoModuleProxy$5;
.super Ljava/lang/Object;
.source "AutoPhotoModuleProxy.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/AutoPhotoModuleProxy;->setFaceBeautyBtnBackground(Z)V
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

    .line 423
    iput-object p1, p0, Lcom/android/camera/AutoPhotoModuleProxy$5;->this$0:Lcom/android/camera/AutoPhotoModuleProxy;

    iput-boolean p2, p0, Lcom/android/camera/AutoPhotoModuleProxy$5;->val$visible:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 426
    iget-object v0, p0, Lcom/android/camera/AutoPhotoModuleProxy$5;->this$0:Lcom/android/camera/AutoPhotoModuleProxy;

    invoke-static {v0}, Lcom/android/camera/AutoPhotoModuleProxy;->access$000(Lcom/android/camera/AutoPhotoModuleProxy;)Lcom/android/camera/ui/SeekBarControlUI;

    move-result-object v0

    iget-boolean p0, p0, Lcom/android/camera/AutoPhotoModuleProxy$5;->val$visible:Z

    invoke-virtual {v0, p0}, Lcom/android/camera/ui/SeekBarControlUI;->setFaceBeautyBtnBackground(Z)V

    return-void
.end method
