.class Lcom/android/camera/CameraActivity$15$3;
.super Ljava/lang/Object;
.source "CameraActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/CameraActivity$15;->onTaskProgress(Ljava/lang/String;Landroid/net/Uri;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/android/camera/CameraActivity$15;

.field final synthetic val$imageUri:Landroid/net/Uri;

.field final synthetic val$progress:I


# direct methods
.method constructor <init>(Lcom/android/camera/CameraActivity$15;Landroid/net/Uri;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 2237
    iput-object p1, p0, Lcom/android/camera/CameraActivity$15$3;->this$1:Lcom/android/camera/CameraActivity$15;

    iput-object p2, p0, Lcom/android/camera/CameraActivity$15$3;->val$imageUri:Landroid/net/Uri;

    iput p3, p0, Lcom/android/camera/CameraActivity$15$3;->val$progress:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 2240
    iget-object v0, p0, Lcom/android/camera/CameraActivity$15$3;->this$1:Lcom/android/camera/CameraActivity$15;

    iget-object v0, v0, Lcom/android/camera/CameraActivity$15;->this$0:Lcom/android/camera/CameraActivity;

    invoke-static {v0}, Lcom/android/camera/CameraActivity;->access$2800(Lcom/android/camera/CameraActivity;)Lcom/android/camera/ui/FilmStripView;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/ui/FilmStripView;->getCurrentId()I

    move-result v0

    const/4 v1, -0x1

    if-ne v0, v1, :cond_0

    return-void

    .line 2244
    :cond_0
    iget-object v1, p0, Lcom/android/camera/CameraActivity$15$3;->val$imageUri:Landroid/net/Uri;

    iget-object v2, p0, Lcom/android/camera/CameraActivity$15$3;->this$1:Lcom/android/camera/CameraActivity$15;

    iget-object v2, v2, Lcom/android/camera/CameraActivity$15;->this$0:Lcom/android/camera/CameraActivity;

    .line 2245
    invoke-static {v2}, Lcom/android/camera/CameraActivity;->access$1900(Lcom/android/camera/CameraActivity;)Lcom/android/camera/data/LocalDataAdapter;

    move-result-object v2

    invoke-interface {v2, v0}, Lcom/android/camera/data/LocalDataAdapter;->getLocalData(I)Lcom/android/camera/data/LocalData;

    move-result-object v0

    invoke-interface {v0}, Lcom/android/camera/ui/FilmStripView$ImageData;->getContentUri()Landroid/net/Uri;

    move-result-object v0

    .line 2244
    invoke-virtual {v1, v0}, Landroid/net/Uri;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 2246
    iget-object v0, p0, Lcom/android/camera/CameraActivity$15$3;->this$1:Lcom/android/camera/CameraActivity$15;

    iget-object v0, v0, Lcom/android/camera/CameraActivity$15;->this$0:Lcom/android/camera/CameraActivity;

    iget p0, p0, Lcom/android/camera/CameraActivity$15$3;->val$progress:I

    invoke-static {v0, p0}, Lcom/android/camera/CameraActivity;->access$4300(Lcom/android/camera/CameraActivity;I)V

    :cond_1
    return-void
.end method
