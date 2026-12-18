.class Lcom/android/camera/CaptureModule$63;
.super Ljava/lang/Object;
.source "CaptureModule.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/CaptureModule;->onZoomChanged(F)V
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

    .line 7065
    iput-object p1, p0, Lcom/android/camera/CaptureModule$63;->this$0:Lcom/android/camera/CaptureModule;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 0

    .line 7068
    iget-object p0, p0, Lcom/android/camera/CaptureModule$63;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {p0}, Lcom/android/camera/CaptureModule;->access$11500(Lcom/android/camera/CaptureModule;)V

    return-void
.end method
