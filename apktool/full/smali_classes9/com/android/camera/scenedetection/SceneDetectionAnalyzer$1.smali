.class Lcom/android/camera/scenedetection/SceneDetectionAnalyzer$1;
.super Landroid/os/AsyncTask;
.source "SceneDetectionAnalyzer.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/scenedetection/SceneDetectionAnalyzer;->onCreate()V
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
.field final synthetic this$0:Lcom/android/camera/scenedetection/SceneDetectionAnalyzer;


# direct methods
.method constructor <init>(Lcom/android/camera/scenedetection/SceneDetectionAnalyzer;)V
    .locals 0

    .line 67
    iput-object p1, p0, Lcom/android/camera/scenedetection/SceneDetectionAnalyzer$1;->this$0:Lcom/android/camera/scenedetection/SceneDetectionAnalyzer;

    invoke-direct {p0}, Landroid/os/AsyncTask;-><init>()V

    return-void
.end method


# virtual methods
.method protected bridge synthetic doInBackground([Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 67
    check-cast p1, [Ljava/lang/Void;

    invoke-virtual {p0, p1}, Lcom/android/camera/scenedetection/SceneDetectionAnalyzer$1;->doInBackground([Ljava/lang/Void;)Ljava/lang/Void;

    move-result-object p0

    return-object p0
.end method

.method protected varargs doInBackground([Ljava/lang/Void;)Ljava/lang/Void;
    .locals 2

    .line 70
    invoke-static {}, Lcom/android/camera/scenedetection/SceneDetectionAnalyzer;->access$000()Ljava/lang/String;

    move-result-object p1

    const-string v0, "doInBackground,init"

    invoke-static {p1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 72
    :try_start_0
    iget-object p1, p0, Lcom/android/camera/scenedetection/SceneDetectionAnalyzer$1;->this$0:Lcom/android/camera/scenedetection/SceneDetectionAnalyzer;

    invoke-static {p1}, Lcom/android/camera/scenedetection/SceneDetectionAnalyzer;->access$100(Lcom/android/camera/scenedetection/SceneDetectionAnalyzer;)Lcom/motorola/ai/scenerecognition/SceneRecognitionClassifier;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 73
    iget-object p0, p0, Lcom/android/camera/scenedetection/SceneDetectionAnalyzer$1;->this$0:Lcom/android/camera/scenedetection/SceneDetectionAnalyzer;

    invoke-static {p0}, Lcom/android/camera/scenedetection/SceneDetectionAnalyzer;->access$100(Lcom/android/camera/scenedetection/SceneDetectionAnalyzer;)Lcom/motorola/ai/scenerecognition/SceneRecognitionClassifier;

    move-result-object p0

    invoke-virtual {p0}, Lcom/motorola/ai/scenerecognition/SceneRecognitionClassifier;->setup()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    .line 76
    invoke-static {}, Lcom/android/camera/scenedetection/SceneDetectionAnalyzer;->access$000()Ljava/lang/String;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "stopSceneDetection, E: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    :goto_0
    const/4 p0, 0x0

    return-object p0
.end method
