.class Lcom/android/camera/smiledetection/SmileDetectionAnalyzer$2;
.super Landroid/os/AsyncTask;
.source "SmileDetectionAnalyzer.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/smiledetection/SmileDetectionAnalyzer;->onDestroy()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/os/AsyncTask<",
        "Ljava/lang/Void;",
        "Ljava/lang/Void;",
        "Ljava/lang/Void;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/camera/smiledetection/SmileDetectionAnalyzer;


# direct methods
.method constructor <init>(Lcom/android/camera/smiledetection/SmileDetectionAnalyzer;)V
    .locals 0

    .line 86
    iput-object p1, p0, Lcom/android/camera/smiledetection/SmileDetectionAnalyzer$2;->this$0:Lcom/android/camera/smiledetection/SmileDetectionAnalyzer;

    invoke-direct {p0}, Landroid/os/AsyncTask;-><init>()V

    return-void
.end method


# virtual methods
.method protected bridge synthetic doInBackground([Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 86
    check-cast p1, [Ljava/lang/Void;

    invoke-virtual {p0, p1}, Lcom/android/camera/smiledetection/SmileDetectionAnalyzer$2;->doInBackground([Ljava/lang/Void;)Ljava/lang/Void;

    move-result-object p0

    return-object p0
.end method

.method protected varargs doInBackground([Ljava/lang/Void;)Ljava/lang/Void;
    .locals 3

    .line 89
    invoke-static {}, Lcom/android/camera/smiledetection/SmileDetectionAnalyzer;->access$000()Ljava/lang/String;

    move-result-object p1

    const-string v0, "doInBackground,stopSceneDetection"

    invoke-static {p1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p1, 0x0

    .line 91
    :try_start_0
    iget-object v0, p0, Lcom/android/camera/smiledetection/SmileDetectionAnalyzer$2;->this$0:Lcom/android/camera/smiledetection/SmileDetectionAnalyzer;

    invoke-static {v0}, Lcom/android/camera/smiledetection/SmileDetectionAnalyzer;->access$100(Lcom/android/camera/smiledetection/SmileDetectionAnalyzer;)Lcom/motorola/aismiledetection/SmileDetector;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 92
    iget-object v0, p0, Lcom/android/camera/smiledetection/SmileDetectionAnalyzer$2;->this$0:Lcom/android/camera/smiledetection/SmileDetectionAnalyzer;

    invoke-static {v0}, Lcom/android/camera/smiledetection/SmileDetectionAnalyzer;->access$100(Lcom/android/camera/smiledetection/SmileDetectionAnalyzer;)Lcom/motorola/aismiledetection/SmileDetector;

    move-result-object v0

    invoke-virtual {v0}, Lcom/motorola/aismiledetection/SmileDetector;->release()Z

    .line 93
    iget-object p0, p0, Lcom/android/camera/smiledetection/SmileDetectionAnalyzer$2;->this$0:Lcom/android/camera/smiledetection/SmileDetectionAnalyzer;

    invoke-static {p0, p1}, Lcom/android/camera/smiledetection/SmileDetectionAnalyzer;->access$102(Lcom/android/camera/smiledetection/SmileDetectionAnalyzer;Lcom/motorola/aismiledetection/SmileDetector;)Lcom/motorola/aismiledetection/SmileDetector;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    .line 96
    invoke-static {}, Lcom/android/camera/smiledetection/SmileDetectionAnalyzer;->access$000()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onDestroy, E: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    :goto_0
    return-object p1
.end method
