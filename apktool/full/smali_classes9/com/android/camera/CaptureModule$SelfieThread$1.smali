.class Lcom/android/camera/CaptureModule$SelfieThread$1;
.super Ljava/lang/Object;
.source "CaptureModule.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/CaptureModule$SelfieThread;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/android/camera/CaptureModule$SelfieThread;


# direct methods
.method constructor <init>(Lcom/android/camera/CaptureModule$SelfieThread;)V
    .locals 0

    .line 1071
    iput-object p1, p0, Lcom/android/camera/CaptureModule$SelfieThread$1;->this$1:Lcom/android/camera/CaptureModule$SelfieThread;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 0

    .line 1073
    iget-object p0, p0, Lcom/android/camera/CaptureModule$SelfieThread$1;->this$1:Lcom/android/camera/CaptureModule$SelfieThread;

    iget-object p0, p0, Lcom/android/camera/CaptureModule$SelfieThread;->this$0:Lcom/android/camera/CaptureModule;

    invoke-virtual {p0}, Lcom/android/camera/CaptureModule;->takePicture()V

    return-void
.end method
