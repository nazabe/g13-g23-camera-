.class Lcom/android/camera/VideoModuleProxy$3;
.super Ljava/lang/Object;
.source "VideoModuleProxy.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/VideoModuleProxy;->switchCamera(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/camera/VideoModuleProxy;


# direct methods
.method constructor <init>(Lcom/android/camera/VideoModuleProxy;)V
    .locals 0

    .line 498
    iput-object p1, p0, Lcom/android/camera/VideoModuleProxy$3;->this$0:Lcom/android/camera/VideoModuleProxy;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 501
    iget-object v0, p0, Lcom/android/camera/VideoModuleProxy$3;->this$0:Lcom/android/camera/VideoModuleProxy;

    invoke-virtual {v0}, Lcom/android/camera/VideoModuleProxy;->init()V

    .line 502
    iget-object p0, p0, Lcom/android/camera/VideoModuleProxy$3;->this$0:Lcom/android/camera/VideoModuleProxy;

    invoke-virtual {p0}, Lcom/android/camera/VideoModuleProxy;->postInit()V

    return-void
.end method
