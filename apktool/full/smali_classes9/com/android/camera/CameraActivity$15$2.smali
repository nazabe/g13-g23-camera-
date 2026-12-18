.class Lcom/android/camera/CameraActivity$15$2;
.super Ljava/lang/Object;
.source "CameraActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/CameraActivity$15;->onTaskDone(Ljava/lang/String;Landroid/net/Uri;)V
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

    .line 2218
    iput-object p1, p0, Lcom/android/camera/CameraActivity$15$2;->this$1:Lcom/android/camera/CameraActivity$15;

    iput-object p2, p0, Lcom/android/camera/CameraActivity$15$2;->val$imageUri:Landroid/net/Uri;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 2221
    iget-object v0, p0, Lcom/android/camera/CameraActivity$15$2;->this$1:Lcom/android/camera/CameraActivity$15;

    iget-object v0, v0, Lcom/android/camera/CameraActivity$15;->this$0:Lcom/android/camera/CameraActivity;

    invoke-static {v0}, Lcom/android/camera/CameraActivity;->access$1900(Lcom/android/camera/CameraActivity;)Lcom/android/camera/data/LocalDataAdapter;

    move-result-object v0

    iget-object v1, p0, Lcom/android/camera/CameraActivity$15$2;->val$imageUri:Landroid/net/Uri;

    invoke-interface {v0, v1}, Lcom/android/camera/data/LocalDataAdapter;->findDataByContentUri(Landroid/net/Uri;)I

    move-result v0

    .line 2222
    iget-object v1, p0, Lcom/android/camera/CameraActivity$15$2;->this$1:Lcom/android/camera/CameraActivity$15;

    iget-object v1, v1, Lcom/android/camera/CameraActivity$15;->this$0:Lcom/android/camera/CameraActivity;

    invoke-static {v1}, Lcom/android/camera/CameraActivity;->access$2800(Lcom/android/camera/CameraActivity;)Lcom/android/camera/ui/FilmStripView;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/camera/ui/FilmStripView;->getCurrentId()I

    move-result v1

    if-ne v1, v0, :cond_0

    .line 2225
    iget-object v0, p0, Lcom/android/camera/CameraActivity$15$2;->this$1:Lcom/android/camera/CameraActivity$15;

    iget-object v0, v0, Lcom/android/camera/CameraActivity$15;->this$0:Lcom/android/camera/CameraActivity;

    invoke-static {v0}, Lcom/android/camera/CameraActivity;->access$3000(Lcom/android/camera/CameraActivity;)V

    .line 2226
    iget-object v0, p0, Lcom/android/camera/CameraActivity$15$2;->this$1:Lcom/android/camera/CameraActivity$15;

    iget-object v0, v0, Lcom/android/camera/CameraActivity$15;->this$0:Lcom/android/camera/CameraActivity;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/android/camera/CameraActivity;->access$4300(Lcom/android/camera/CameraActivity;I)V

    .line 2229
    :cond_0
    iget-object v0, p0, Lcom/android/camera/CameraActivity$15$2;->this$1:Lcom/android/camera/CameraActivity$15;

    iget-object v0, v0, Lcom/android/camera/CameraActivity$15;->this$0:Lcom/android/camera/CameraActivity;

    invoke-static {v0}, Lcom/android/camera/CameraActivity;->access$1900(Lcom/android/camera/CameraActivity;)Lcom/android/camera/data/LocalDataAdapter;

    move-result-object v0

    iget-object v1, p0, Lcom/android/camera/CameraActivity$15$2;->this$1:Lcom/android/camera/CameraActivity$15;

    iget-object v1, v1, Lcom/android/camera/CameraActivity$15;->this$0:Lcom/android/camera/CameraActivity;

    invoke-virtual {v1}, Landroid/app/Activity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    iget-object p0, p0, Lcom/android/camera/CameraActivity$15$2;->val$imageUri:Landroid/net/Uri;

    invoke-interface {v0, v1, p0}, Lcom/android/camera/data/LocalDataAdapter;->refresh(Landroid/content/ContentResolver;Landroid/net/Uri;)V

    return-void
.end method
