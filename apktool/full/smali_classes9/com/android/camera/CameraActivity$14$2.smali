.class Lcom/android/camera/CameraActivity$14$2;
.super Ljava/lang/Object;
.source "CameraActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/CameraActivity$14;->onTaskDone(Ljava/lang/String;Landroid/net/Uri;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/android/camera/CameraActivity$14;

.field final synthetic val$imageUri:Landroid/net/Uri;


# direct methods
.method constructor <init>(Lcom/android/camera/CameraActivity$14;Landroid/net/Uri;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 2181
    iput-object p1, p0, Lcom/android/camera/CameraActivity$14$2;->this$1:Lcom/android/camera/CameraActivity$14;

    iput-object p2, p0, Lcom/android/camera/CameraActivity$14$2;->val$imageUri:Landroid/net/Uri;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 2184
    iget-object v0, p0, Lcom/android/camera/CameraActivity$14$2;->this$1:Lcom/android/camera/CameraActivity$14;

    iget-object v0, v0, Lcom/android/camera/CameraActivity$14;->this$0:Lcom/android/camera/CameraActivity;

    invoke-static {v0}, Lcom/android/camera/CameraActivity;->access$1900(Lcom/android/camera/CameraActivity;)Lcom/android/camera/data/LocalDataAdapter;

    move-result-object v0

    iget-object v1, p0, Lcom/android/camera/CameraActivity$14$2;->this$1:Lcom/android/camera/CameraActivity$14;

    iget-object v1, v1, Lcom/android/camera/CameraActivity$14;->this$0:Lcom/android/camera/CameraActivity;

    invoke-virtual {v1}, Landroid/app/Activity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    iget-object p0, p0, Lcom/android/camera/CameraActivity$14$2;->val$imageUri:Landroid/net/Uri;

    invoke-interface {v0, v1, p0}, Lcom/android/camera/data/LocalDataAdapter;->refresh(Landroid/content/ContentResolver;Landroid/net/Uri;)V

    return-void
.end method
