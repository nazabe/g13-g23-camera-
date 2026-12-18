.class Lcom/android/camera/singleblur/STBlurPreview$1;
.super Ljava/lang/Object;
.source "STBlurPreview.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/singleblur/STBlurPreview;-><init>(Landroid/content/Context;ZLjava/lang/String;Lcom/sensetime/faceapi/model/FaceConfig$FaceImageResize;Lcom/sensetime/faceapi/model/FaceConfig$TrackThreadCount;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/camera/singleblur/STBlurPreview;

.field final synthetic val$resize:Lcom/sensetime/faceapi/model/FaceConfig$FaceImageResize;

.field final synthetic val$segmentModel:Ljava/lang/String;

.field final synthetic val$threadCount:Lcom/sensetime/faceapi/model/FaceConfig$TrackThreadCount;

.field final synthetic val$useSegment:Z


# direct methods
.method constructor <init>(Lcom/android/camera/singleblur/STBlurPreview;ZLjava/lang/String;Lcom/sensetime/faceapi/model/FaceConfig$FaceImageResize;Lcom/sensetime/faceapi/model/FaceConfig$TrackThreadCount;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 114
    iput-object p1, p0, Lcom/android/camera/singleblur/STBlurPreview$1;->this$0:Lcom/android/camera/singleblur/STBlurPreview;

    iput-boolean p2, p0, Lcom/android/camera/singleblur/STBlurPreview$1;->val$useSegment:Z

    iput-object p3, p0, Lcom/android/camera/singleblur/STBlurPreview$1;->val$segmentModel:Ljava/lang/String;

    iput-object p4, p0, Lcom/android/camera/singleblur/STBlurPreview$1;->val$resize:Lcom/sensetime/faceapi/model/FaceConfig$FaceImageResize;

    iput-object p5, p0, Lcom/android/camera/singleblur/STBlurPreview$1;->val$threadCount:Lcom/sensetime/faceapi/model/FaceConfig$TrackThreadCount;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 116
    iget-boolean v0, p0, Lcom/android/camera/singleblur/STBlurPreview$1;->val$useSegment:Z

    if-eqz v0, :cond_0

    .line 117
    iget-object v0, p0, Lcom/android/camera/singleblur/STBlurPreview$1;->this$0:Lcom/android/camera/singleblur/STBlurPreview;

    new-instance v1, Lcom/sensetime/faceapi/FigureSegment;

    iget-object v2, p0, Lcom/android/camera/singleblur/STBlurPreview$1;->val$segmentModel:Ljava/lang/String;

    iget-object v3, p0, Lcom/android/camera/singleblur/STBlurPreview$1;->val$resize:Lcom/sensetime/faceapi/model/FaceConfig$FaceImageResize;

    invoke-direct {v1, v2, v3}, Lcom/sensetime/faceapi/FigureSegment;-><init>(Ljava/lang/String;Lcom/sensetime/faceapi/model/FaceConfig$FaceImageResize;)V

    invoke-static {v0, v1}, Lcom/android/camera/singleblur/STBlurPreview;->access$002(Lcom/android/camera/singleblur/STBlurPreview;Lcom/sensetime/faceapi/FigureSegment;)Lcom/sensetime/faceapi/FigureSegment;

    .line 118
    iget-object v0, p0, Lcom/android/camera/singleblur/STBlurPreview$1;->this$0:Lcom/android/camera/singleblur/STBlurPreview;

    iget-object v1, p0, Lcom/android/camera/singleblur/STBlurPreview$1;->val$segmentModel:Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/android/camera/singleblur/STBlurPreview;->access$102(Lcom/android/camera/singleblur/STBlurPreview;Ljava/lang/String;)Ljava/lang/String;

    .line 120
    iget-object p0, p0, Lcom/android/camera/singleblur/STBlurPreview$1;->this$0:Lcom/android/camera/singleblur/STBlurPreview;

    invoke-static {p0}, Lcom/android/camera/singleblur/STBlurPreview;->access$200(Lcom/android/camera/singleblur/STBlurPreview;)Z

    move-result p0

    if-eqz p0, :cond_1

    .line 121
    new-instance p0, Lcom/sensetime/faceapi/FaceDetect;

    sget-object v0, Lcom/sensetime/faceapi/model/FaceConfig$FaceImageResize;->DEFAULT_CONFIG:Lcom/sensetime/faceapi/model/FaceConfig$FaceImageResize;

    const/4 v1, 0x0

    invoke-direct {p0, v1, v0, v1}, Lcom/sensetime/faceapi/FaceDetect;-><init>(Ljava/lang/String;Lcom/sensetime/faceapi/model/FaceConfig$FaceImageResize;Lcom/sensetime/faceapi/model/FaceConfig$FaceKeyPointCount;)V

    invoke-static {p0}, Lcom/android/camera/singleblur/STBlurPreview;->access$302(Lcom/sensetime/faceapi/FaceDetect;)Lcom/sensetime/faceapi/FaceDetect;

    goto :goto_0

    .line 124
    :cond_0
    iget-object v0, p0, Lcom/android/camera/singleblur/STBlurPreview$1;->this$0:Lcom/android/camera/singleblur/STBlurPreview;

    new-instance v1, Lcom/sensetime/faceapi/FaceTrack;

    iget-object v2, p0, Lcom/android/camera/singleblur/STBlurPreview$1;->val$resize:Lcom/sensetime/faceapi/model/FaceConfig$FaceImageResize;

    sget-object v3, Lcom/sensetime/faceapi/model/FaceConfig$FaceKeyPointCount;->POINT_COUNT_21:Lcom/sensetime/faceapi/model/FaceConfig$FaceKeyPointCount;

    iget-object p0, p0, Lcom/android/camera/singleblur/STBlurPreview$1;->val$threadCount:Lcom/sensetime/faceapi/model/FaceConfig$TrackThreadCount;

    invoke-direct {v1, v2, v3, p0}, Lcom/sensetime/faceapi/FaceTrack;-><init>(Lcom/sensetime/faceapi/model/FaceConfig$FaceImageResize;Lcom/sensetime/faceapi/model/FaceConfig$FaceKeyPointCount;Lcom/sensetime/faceapi/model/FaceConfig$TrackThreadCount;)V

    invoke-static {v0, v1}, Lcom/android/camera/singleblur/STBlurPreview;->access$402(Lcom/android/camera/singleblur/STBlurPreview;Lcom/sensetime/faceapi/FaceTrack;)Lcom/sensetime/faceapi/FaceTrack;

    :cond_1
    :goto_0
    return-void
.end method
