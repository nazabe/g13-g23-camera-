.class Lcom/android/camera/scenedetection/SceneDetectionAnalyzer$3;
.super Ljava/lang/Object;
.source "SceneDetectionAnalyzer.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/scenedetection/SceneDetectionAnalyzer;->startSceneDetection()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/camera/scenedetection/SceneDetectionAnalyzer;


# direct methods
.method constructor <init>(Lcom/android/camera/scenedetection/SceneDetectionAnalyzer;)V
    .locals 0

    .line 177
    iput-object p1, p0, Lcom/android/camera/scenedetection/SceneDetectionAnalyzer$3;->this$0:Lcom/android/camera/scenedetection/SceneDetectionAnalyzer;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 181
    :try_start_0
    iget-object p0, p0, Lcom/android/camera/scenedetection/SceneDetectionAnalyzer$3;->this$0:Lcom/android/camera/scenedetection/SceneDetectionAnalyzer;

    invoke-static {p0}, Lcom/android/camera/scenedetection/SceneDetectionAnalyzer;->access$200(Lcom/android/camera/scenedetection/SceneDetectionAnalyzer;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    .line 183
    invoke-static {}, Lcom/android/camera/scenedetection/SceneDetectionAnalyzer;->access$000()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "sThreadSceneDetection, E: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :goto_0
    return-void
.end method
