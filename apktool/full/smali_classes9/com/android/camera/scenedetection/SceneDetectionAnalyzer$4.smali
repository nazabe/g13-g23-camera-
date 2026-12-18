.class Lcom/android/camera/scenedetection/SceneDetectionAnalyzer$4;
.super Ljava/lang/Object;
.source "SceneDetectionAnalyzer.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/scenedetection/SceneDetectionAnalyzer;->processFrame(Landroid/graphics/Bitmap;)V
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

    .line 226
    iput-object p1, p0, Lcom/android/camera/scenedetection/SceneDetectionAnalyzer$4;->this$0:Lcom/android/camera/scenedetection/SceneDetectionAnalyzer;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 229
    iget-object p0, p0, Lcom/android/camera/scenedetection/SceneDetectionAnalyzer$4;->this$0:Lcom/android/camera/scenedetection/SceneDetectionAnalyzer;

    invoke-static {p0}, Lcom/android/camera/scenedetection/SceneDetectionAnalyzer;->access$300(Lcom/android/camera/scenedetection/SceneDetectionAnalyzer;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/android/camera/scenedetection/SceneDetectionAnalyzer;->updateSceneView(Ljava/lang/String;)V

    return-void
.end method
