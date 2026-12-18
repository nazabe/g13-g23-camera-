.class Lcom/android/camera/smiledetection/SmileDetectionAnalyzer$1;
.super Landroid/os/AsyncTask;
.source "SmileDetectionAnalyzer.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/smiledetection/SmileDetectionAnalyzer;->onCreate()V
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

    .line 66
    iput-object p1, p0, Lcom/android/camera/smiledetection/SmileDetectionAnalyzer$1;->this$0:Lcom/android/camera/smiledetection/SmileDetectionAnalyzer;

    invoke-direct {p0}, Landroid/os/AsyncTask;-><init>()V

    return-void
.end method


# virtual methods
.method protected bridge synthetic doInBackground([Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 66
    check-cast p1, [Ljava/lang/Void;

    invoke-virtual {p0, p1}, Lcom/android/camera/smiledetection/SmileDetectionAnalyzer$1;->doInBackground([Ljava/lang/Void;)Ljava/lang/Void;

    move-result-object p0

    return-object p0
.end method

.method protected varargs doInBackground([Ljava/lang/Void;)Ljava/lang/Void;
    .locals 2

    .line 69
    invoke-static {}, Lcom/android/camera/smiledetection/SmileDetectionAnalyzer;->access$000()Ljava/lang/String;

    move-result-object p1

    const-string v0, "doInBackground,init"

    invoke-static {p1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 71
    :try_start_0
    iget-object p1, p0, Lcom/android/camera/smiledetection/SmileDetectionAnalyzer$1;->this$0:Lcom/android/camera/smiledetection/SmileDetectionAnalyzer;

    invoke-static {p1}, Lcom/android/camera/smiledetection/SmileDetectionAnalyzer;->access$100(Lcom/android/camera/smiledetection/SmileDetectionAnalyzer;)Lcom/motorola/aismiledetection/SmileDetector;

    move-result-object p1

    if-nez p1, :cond_0

    .line 72
    iget-object p1, p0, Lcom/android/camera/smiledetection/SmileDetectionAnalyzer$1;->this$0:Lcom/android/camera/smiledetection/SmileDetectionAnalyzer;

    new-instance v0, Lcom/motorola/aismiledetection/SmileDetector;

    invoke-static {p1}, Lcom/android/camera/smiledetection/SmileDetectionAnalyzer;->access$200(Lcom/android/camera/smiledetection/SmileDetectionAnalyzer;)Lcom/android/camera/CameraActivity;

    move-result-object v1

    invoke-virtual {v1}, Landroid/app/Activity;->getApplication()Landroid/app/Application;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/motorola/aismiledetection/SmileDetector;-><init>(Landroid/app/Application;)V

    invoke-static {p1, v0}, Lcom/android/camera/smiledetection/SmileDetectionAnalyzer;->access$102(Lcom/android/camera/smiledetection/SmileDetectionAnalyzer;Lcom/motorola/aismiledetection/SmileDetector;)Lcom/motorola/aismiledetection/SmileDetector;

    .line 73
    iget-object p0, p0, Lcom/android/camera/smiledetection/SmileDetectionAnalyzer$1;->this$0:Lcom/android/camera/smiledetection/SmileDetectionAnalyzer;

    invoke-static {p0}, Lcom/android/camera/smiledetection/SmileDetectionAnalyzer;->access$100(Lcom/android/camera/smiledetection/SmileDetectionAnalyzer;)Lcom/motorola/aismiledetection/SmileDetector;

    move-result-object p0

    sget-object p1, Lcom/motorola/aismiledetection/runtime/backend/AIRuntime$CPU;->INSTANCE:Lcom/motorola/aismiledetection/runtime/backend/AIRuntime$CPU;

    invoke-virtual {p0, p1}, Lcom/motorola/aismiledetection/SmileDetector;->load(Lcom/motorola/aismiledetection/runtime/backend/AIRuntime;)Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    .line 76
    invoke-static {}, Lcom/android/camera/smiledetection/SmileDetectionAnalyzer;->access$000()Ljava/lang/String;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onCreate, E: "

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
