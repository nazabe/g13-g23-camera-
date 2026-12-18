.class Lcom/android/camera/BackBokehModuleProxy$3;
.super Ljava/lang/Object;
.source "BackBokehModuleProxy.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/BackBokehModuleProxy;->switchCamera(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/camera/BackBokehModuleProxy;


# direct methods
.method constructor <init>(Lcom/android/camera/BackBokehModuleProxy;)V
    .locals 0

    .line 342
    iput-object p1, p0, Lcom/android/camera/BackBokehModuleProxy$3;->this$0:Lcom/android/camera/BackBokehModuleProxy;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 345
    iget-object v0, p0, Lcom/android/camera/BackBokehModuleProxy$3;->this$0:Lcom/android/camera/BackBokehModuleProxy;

    invoke-virtual {v0}, Lcom/android/camera/BackBokehModuleProxy;->init()V

    .line 346
    iget-object p0, p0, Lcom/android/camera/BackBokehModuleProxy$3;->this$0:Lcom/android/camera/BackBokehModuleProxy;

    invoke-virtual {p0}, Lcom/android/camera/BackBokehModuleProxy;->postInit()V

    return-void
.end method
