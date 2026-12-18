.class Lcom/android/camera/scenedetection/SceneDetectionAnalyzer$5;
.super Ljava/lang/Object;
.source "SceneDetectionAnalyzer.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/scenedetection/SceneDetectionAnalyzer;->setSceneViewVisible(Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/camera/scenedetection/SceneDetectionAnalyzer;

.field final synthetic val$visible:Z


# direct methods
.method constructor <init>(Lcom/android/camera/scenedetection/SceneDetectionAnalyzer;Z)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 349
    iput-object p1, p0, Lcom/android/camera/scenedetection/SceneDetectionAnalyzer$5;->this$0:Lcom/android/camera/scenedetection/SceneDetectionAnalyzer;

    iput-boolean p2, p0, Lcom/android/camera/scenedetection/SceneDetectionAnalyzer$5;->val$visible:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 352
    iget-boolean v0, p0, Lcom/android/camera/scenedetection/SceneDetectionAnalyzer$5;->val$visible:Z

    if-eqz v0, :cond_0

    .line 353
    iget-object p0, p0, Lcom/android/camera/scenedetection/SceneDetectionAnalyzer$5;->this$0:Lcom/android/camera/scenedetection/SceneDetectionAnalyzer;

    invoke-static {p0}, Lcom/android/camera/scenedetection/SceneDetectionAnalyzer;->access$400(Lcom/android/camera/scenedetection/SceneDetectionAnalyzer;)Landroid/widget/TextView;

    move-result-object p0

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Landroid/widget/TextView;->setVisibility(I)V

    goto :goto_0

    .line 355
    :cond_0
    iget-object v0, p0, Lcom/android/camera/scenedetection/SceneDetectionAnalyzer$5;->this$0:Lcom/android/camera/scenedetection/SceneDetectionAnalyzer;

    invoke-static {v0}, Lcom/android/camera/scenedetection/SceneDetectionAnalyzer;->access$400(Lcom/android/camera/scenedetection/SceneDetectionAnalyzer;)Landroid/widget/TextView;

    move-result-object v0

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 356
    iget-object v0, p0, Lcom/android/camera/scenedetection/SceneDetectionAnalyzer$5;->this$0:Lcom/android/camera/scenedetection/SceneDetectionAnalyzer;

    invoke-static {v0}, Lcom/android/camera/scenedetection/SceneDetectionAnalyzer;->access$400(Lcom/android/camera/scenedetection/SceneDetectionAnalyzer;)Landroid/widget/TextView;

    move-result-object v0

    const-string v1, ""

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 357
    iget-object p0, p0, Lcom/android/camera/scenedetection/SceneDetectionAnalyzer$5;->this$0:Lcom/android/camera/scenedetection/SceneDetectionAnalyzer;

    invoke-static {p0, v1}, Lcom/android/camera/scenedetection/SceneDetectionAnalyzer;->access$302(Lcom/android/camera/scenedetection/SceneDetectionAnalyzer;Ljava/lang/String;)Ljava/lang/String;

    :goto_0
    return-void
.end method
