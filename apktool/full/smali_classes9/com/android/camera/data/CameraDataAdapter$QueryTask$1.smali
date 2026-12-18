.class Lcom/android/camera/data/CameraDataAdapter$QueryTask$1;
.super Ljava/lang/Object;
.source "CameraDataAdapter.java"

# interfaces
.implements Landroid/media/MediaScannerConnection$MediaScannerConnectionClient;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/data/CameraDataAdapter$QueryTask;->doInBackground([Landroid/content/ContentResolver;)Lcom/android/camera/data/LocalDataList;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/android/camera/data/CameraDataAdapter$QueryTask;

.field final synthetic val$resolver:[Landroid/content/ContentResolver;


# direct methods
.method constructor <init>(Lcom/android/camera/data/CameraDataAdapter$QueryTask;[Landroid/content/ContentResolver;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 488
    iput-object p1, p0, Lcom/android/camera/data/CameraDataAdapter$QueryTask$1;->this$1:Lcom/android/camera/data/CameraDataAdapter$QueryTask;

    iput-object p2, p0, Lcom/android/camera/data/CameraDataAdapter$QueryTask$1;->val$resolver:[Landroid/content/ContentResolver;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onMediaScannerConnected()V
    .locals 1

    const-string p0, "CAM_CameraDataAdapter"

    const-string v0, "onMediaScannerConnected"

    .line 491
    invoke-static {p0, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public onScanCompleted(Ljava/lang/String;Landroid/net/Uri;)V
    .locals 1

    .line 496
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "onScanCompleted, path = "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "CAM_CameraDataAdapter"

    invoke-static {p2, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 497
    iget-object p1, p0, Lcom/android/camera/data/CameraDataAdapter$QueryTask$1;->this$1:Lcom/android/camera/data/CameraDataAdapter$QueryTask;

    iget-object p1, p1, Lcom/android/camera/data/CameraDataAdapter$QueryTask;->this$0:Lcom/android/camera/data/CameraDataAdapter;

    iget-object p0, p0, Lcom/android/camera/data/CameraDataAdapter$QueryTask$1;->val$resolver:[Landroid/content/ContentResolver;

    const/4 p2, 0x0

    aget-object p0, p0, p2

    invoke-static {p1}, Lcom/android/camera/data/CameraDataAdapter;->access$100(Lcom/android/camera/data/CameraDataAdapter;)Landroid/content/Context;

    move-result-object p2

    invoke-virtual {p1, p0, p2}, Lcom/android/camera/data/CameraDataAdapter;->requestLoad(Landroid/content/ContentResolver;Landroid/content/Context;)V

    return-void
.end method
