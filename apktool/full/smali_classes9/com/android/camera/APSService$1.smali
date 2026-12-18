.class Lcom/android/camera/APSService$1;
.super Ljava/lang/Object;
.source "APSService.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/APSService;->initAlgor()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/camera/APSService;


# direct methods
.method constructor <init>(Lcom/android/camera/APSService;)V
    .locals 0

    .line 177
    iput-object p1, p0, Lcom/android/camera/APSService$1;->this$0:Lcom/android/camera/APSService;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 179
    iget-object v0, p0, Lcom/android/camera/APSService$1;->this$0:Lcom/android/camera/APSService;

    new-instance v1, Lcom/android/camera/aps/ImageRefinerUtil;

    invoke-direct {v1}, Lcom/android/camera/aps/ImageRefinerUtil;-><init>()V

    invoke-static {v0, v1}, Lcom/android/camera/APSService;->access$002(Lcom/android/camera/APSService;Lcom/android/camera/aps/ImageRefinerUtil;)Lcom/android/camera/aps/ImageRefinerUtil;

    .line 180
    iget-object v0, p0, Lcom/android/camera/APSService$1;->this$0:Lcom/android/camera/APSService;

    new-instance v1, Lcom/android/camera/aps/SingleFrameUtil;

    invoke-direct {v1}, Lcom/android/camera/aps/SingleFrameUtil;-><init>()V

    invoke-static {v0, v1}, Lcom/android/camera/APSService;->access$102(Lcom/android/camera/APSService;Lcom/android/camera/aps/SingleFrameUtil;)Lcom/android/camera/aps/SingleFrameUtil;

    .line 181
    iget-object v0, p0, Lcom/android/camera/APSService$1;->this$0:Lcom/android/camera/APSService;

    new-instance v1, Lcom/android/camera/aps/MorphoHDSRUtil;

    invoke-direct {v1}, Lcom/android/camera/aps/MorphoHDSRUtil;-><init>()V

    invoke-static {v0, v1}, Lcom/android/camera/APSService;->access$202(Lcom/android/camera/APSService;Lcom/android/camera/aps/MorphoHDSRUtil;)Lcom/android/camera/aps/MorphoHDSRUtil;

    .line 182
    iget-object v0, p0, Lcom/android/camera/APSService$1;->this$0:Lcom/android/camera/APSService;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/android/camera/APSService;->access$302(Lcom/android/camera/APSService;Z)Z

    .line 183
    iget-object p0, p0, Lcom/android/camera/APSService$1;->this$0:Lcom/android/camera/APSService;

    iget-object p0, p0, Lcom/android/camera/APSService;->mAlgorithmload:Landroid/os/ConditionVariable;

    invoke-virtual {p0}, Landroid/os/ConditionVariable;->open()V

    return-void
.end method
