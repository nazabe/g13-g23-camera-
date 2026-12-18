.class Lcom/android/camera/WideAnglePanoramaModuleProxy$DecideDirectionAttach$DecideFailRunnable;
.super Ljava/lang/Object;
.source "WideAnglePanoramaModuleProxy.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/camera/WideAnglePanoramaModuleProxy$DecideDirectionAttach;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "DecideFailRunnable"
.end annotation


# instance fields
.field final synthetic this$1:Lcom/android/camera/WideAnglePanoramaModuleProxy$DecideDirectionAttach;


# direct methods
.method private constructor <init>(Lcom/android/camera/WideAnglePanoramaModuleProxy$DecideDirectionAttach;)V
    .locals 0

    .line 532
    iput-object p1, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy$DecideDirectionAttach$DecideFailRunnable;->this$1:Lcom/android/camera/WideAnglePanoramaModuleProxy$DecideDirectionAttach;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/camera/WideAnglePanoramaModuleProxy$DecideDirectionAttach;Lcom/android/camera/WideAnglePanoramaModuleProxy$1;)V
    .locals 0

    .line 532
    invoke-direct {p0, p1}, Lcom/android/camera/WideAnglePanoramaModuleProxy$DecideDirectionAttach$DecideFailRunnable;-><init>(Lcom/android/camera/WideAnglePanoramaModuleProxy$DecideDirectionAttach;)V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    const-string p0, "CAM_WidePanoModule"

    const-string v0, "direction DecideFail!!!!"

    .line 536
    invoke-static {p0, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method
