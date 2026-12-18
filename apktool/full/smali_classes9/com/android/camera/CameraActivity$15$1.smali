.class Lcom/android/camera/CameraActivity$15$1;
.super Ljava/lang/Object;
.source "CameraActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/CameraActivity$15;->onTaskQueued(Ljava/lang/String;Landroid/net/Uri;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/android/camera/CameraActivity$15;

.field final synthetic val$imageUri:Landroid/net/Uri;


# direct methods
.method constructor <init>(Lcom/android/camera/CameraActivity$15;Landroid/net/Uri;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 2199
    iput-object p1, p0, Lcom/android/camera/CameraActivity$15$1;->this$1:Lcom/android/camera/CameraActivity$15;

    iput-object p2, p0, Lcom/android/camera/CameraActivity$15$1;->val$imageUri:Landroid/net/Uri;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 2202
    iget-object v0, p0, Lcom/android/camera/CameraActivity$15$1;->this$1:Lcom/android/camera/CameraActivity$15;

    iget-object v0, v0, Lcom/android/camera/CameraActivity$15;->this$0:Lcom/android/camera/CameraActivity;

    iget-object v1, p0, Lcom/android/camera/CameraActivity$15$1;->val$imageUri:Landroid/net/Uri;

    invoke-virtual {v0, v1}, Lcom/android/camera/CameraActivity;->notifyNewMedia(Landroid/net/Uri;)V

    .line 2203
    iget-object v0, p0, Lcom/android/camera/CameraActivity$15$1;->this$1:Lcom/android/camera/CameraActivity$15;

    iget-object v0, v0, Lcom/android/camera/CameraActivity$15;->this$0:Lcom/android/camera/CameraActivity;

    invoke-static {v0}, Lcom/android/camera/CameraActivity;->access$1900(Lcom/android/camera/CameraActivity;)Lcom/android/camera/data/LocalDataAdapter;

    move-result-object v0

    iget-object v1, p0, Lcom/android/camera/CameraActivity$15$1;->val$imageUri:Landroid/net/Uri;

    invoke-interface {v0, v1}, Lcom/android/camera/data/LocalDataAdapter;->findDataByContentUri(Landroid/net/Uri;)I

    move-result v0

    const/4 v1, -0x1

    if-eq v0, v1, :cond_0

    .line 2207
    iget-object v1, p0, Lcom/android/camera/CameraActivity$15$1;->this$1:Lcom/android/camera/CameraActivity$15;

    iget-object v1, v1, Lcom/android/camera/CameraActivity$15;->this$0:Lcom/android/camera/CameraActivity;

    invoke-static {v1}, Lcom/android/camera/CameraActivity;->access$1900(Lcom/android/camera/CameraActivity;)Lcom/android/camera/data/LocalDataAdapter;

    move-result-object v1

    invoke-interface {v1, v0}, Lcom/android/camera/data/LocalDataAdapter;->getLocalData(I)Lcom/android/camera/data/LocalData;

    move-result-object v1

    .line 2208
    new-instance v2, Lcom/android/camera/data/InProgressDataWrapper;

    invoke-direct {v2, v1}, Lcom/android/camera/data/InProgressDataWrapper;-><init>(Lcom/android/camera/data/LocalData;)V

    .line 2209
    iget-object p0, p0, Lcom/android/camera/CameraActivity$15$1;->this$1:Lcom/android/camera/CameraActivity$15;

    iget-object p0, p0, Lcom/android/camera/CameraActivity$15;->this$0:Lcom/android/camera/CameraActivity;

    invoke-static {p0}, Lcom/android/camera/CameraActivity;->access$1900(Lcom/android/camera/CameraActivity;)Lcom/android/camera/data/LocalDataAdapter;

    move-result-object p0

    invoke-interface {p0, v0, v2}, Lcom/android/camera/data/LocalDataAdapter;->updateData(ILcom/android/camera/data/LocalData;)V

    :cond_0
    return-void
.end method
