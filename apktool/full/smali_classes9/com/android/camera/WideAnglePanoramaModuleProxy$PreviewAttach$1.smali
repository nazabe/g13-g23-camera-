.class Lcom/android/camera/WideAnglePanoramaModuleProxy$PreviewAttach$1;
.super Ljava/lang/Object;
.source "WideAnglePanoramaModuleProxy.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/WideAnglePanoramaModuleProxy$PreviewAttach;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/android/camera/WideAnglePanoramaModuleProxy$PreviewAttach;

.field final synthetic val$resultCode:I


# direct methods
.method constructor <init>(Lcom/android/camera/WideAnglePanoramaModuleProxy$PreviewAttach;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 603
    iput-object p1, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PreviewAttach$1;->this$1:Lcom/android/camera/WideAnglePanoramaModuleProxy$PreviewAttach;

    iput p2, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PreviewAttach$1;->val$resultCode:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 606
    iget-object v0, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PreviewAttach$1;->this$1:Lcom/android/camera/WideAnglePanoramaModuleProxy$PreviewAttach;

    iget-object v0, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PreviewAttach;->this$0:Lcom/android/camera/WideAnglePanoramaModuleProxy;

    iget p0, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PreviewAttach$1;->val$resultCode:I

    invoke-static {v0, p0}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->access$2400(Lcom/android/camera/WideAnglePanoramaModuleProxy;I)V

    return-void
.end method
