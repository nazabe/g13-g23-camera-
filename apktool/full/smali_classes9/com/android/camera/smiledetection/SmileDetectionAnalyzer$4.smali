.class Lcom/android/camera/smiledetection/SmileDetectionAnalyzer$4;
.super Ljava/lang/Object;
.source "SmileDetectionAnalyzer.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/smiledetection/SmileDetectionAnalyzer;->scheduleSmileDetectionTask()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/camera/smiledetection/SmileDetectionAnalyzer;


# direct methods
.method constructor <init>(Lcom/android/camera/smiledetection/SmileDetectionAnalyzer;)V
    .locals 0

    .line 213
    iput-object p1, p0, Lcom/android/camera/smiledetection/SmileDetectionAnalyzer$4;->this$0:Lcom/android/camera/smiledetection/SmileDetectionAnalyzer;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 217
    :try_start_0
    iget-object p0, p0, Lcom/android/camera/smiledetection/SmileDetectionAnalyzer$4;->this$0:Lcom/android/camera/smiledetection/SmileDetectionAnalyzer;

    invoke-static {p0}, Lcom/android/camera/smiledetection/SmileDetectionAnalyzer;->access$200(Lcom/android/camera/smiledetection/SmileDetectionAnalyzer;)Lcom/android/camera/CameraActivity;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getCurrentModule()Lcom/android/camera/CaptureModule;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/camera/CaptureModule;->onShutterButtonClick()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    .line 219
    invoke-static {}, Lcom/android/camera/smiledetection/SmileDetectionAnalyzer;->access$000()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "take camera, E: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :goto_0
    return-void
.end method
