.class Lcom/android/camera/CameraActivity$8$2;
.super Ljava/lang/Object;
.source "CameraActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/CameraActivity$8;->onDataFocusChanged(IZ)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/android/camera/CameraActivity$8;

.field final synthetic val$dataID:I

.field final synthetic val$focused:Z


# direct methods
.method constructor <init>(Lcom/android/camera/CameraActivity$8;IZ)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1169
    iput-object p1, p0, Lcom/android/camera/CameraActivity$8$2;->this$1:Lcom/android/camera/CameraActivity$8;

    iput p2, p0, Lcom/android/camera/CameraActivity$8$2;->val$dataID:I

    iput-boolean p3, p0, Lcom/android/camera/CameraActivity$8$2;->val$focused:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    .line 1172
    iget-object v0, p0, Lcom/android/camera/CameraActivity$8$2;->this$1:Lcom/android/camera/CameraActivity$8;

    iget-object v0, v0, Lcom/android/camera/CameraActivity$8;->this$0:Lcom/android/camera/CameraActivity;

    invoke-static {v0}, Lcom/android/camera/CameraActivity;->access$1900(Lcom/android/camera/CameraActivity;)Lcom/android/camera/data/LocalDataAdapter;

    move-result-object v0

    iget v1, p0, Lcom/android/camera/CameraActivity$8$2;->val$dataID:I

    invoke-interface {v0, v1}, Lcom/android/camera/data/LocalDataAdapter;->getLocalData(I)Lcom/android/camera/data/LocalData;

    move-result-object v0

    if-nez v0, :cond_0

    const-string v0, "CAM_Activity"

    const-string v1, "Current data ID not found."

    .line 1174
    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1175
    iget-object p0, p0, Lcom/android/camera/CameraActivity$8$2;->this$1:Lcom/android/camera/CameraActivity$8;

    iget-object p0, p0, Lcom/android/camera/CameraActivity$8;->this$0:Lcom/android/camera/CameraActivity;

    invoke-static {p0}, Lcom/android/camera/CameraActivity;->access$3000(Lcom/android/camera/CameraActivity;)V

    return-void

    .line 1178
    :cond_0
    invoke-interface {v0}, Lcom/android/camera/data/LocalData;->getLocalDataType()I

    move-result v1

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-ne v1, v3, :cond_1

    move v1, v3

    goto :goto_0

    :cond_1
    move v1, v2

    .line 1180
    :goto_0
    iget-boolean v4, p0, Lcom/android/camera/CameraActivity$8$2;->val$focused:Z

    if-nez v4, :cond_3

    if-eqz v1, :cond_2

    .line 1182
    iget-object v0, p0, Lcom/android/camera/CameraActivity$8$2;->this$1:Lcom/android/camera/CameraActivity$8;

    iget-object v0, v0, Lcom/android/camera/CameraActivity$8;->this$0:Lcom/android/camera/CameraActivity;

    invoke-static {v0}, Lcom/android/camera/CameraActivity;->access$900(Lcom/android/camera/CameraActivity;)Lcom/android/camera/CaptureModule;

    move-result-object v0

    invoke-virtual {v0, v2}, Lcom/android/camera/CaptureModule;->onPreviewFocusChanged(Z)V

    .line 1183
    iget-object v0, p0, Lcom/android/camera/CameraActivity$8$2;->this$1:Lcom/android/camera/CameraActivity$8;

    iget-object v0, v0, Lcom/android/camera/CameraActivity$8;->this$0:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0, v3}, Lcom/android/camera/CameraActivity;->setSystemBarsVisibility(Z)V

    .line 1185
    :cond_2
    iget-object p0, p0, Lcom/android/camera/CameraActivity$8$2;->this$1:Lcom/android/camera/CameraActivity$8;

    iget-object p0, p0, Lcom/android/camera/CameraActivity$8;->this$0:Lcom/android/camera/CameraActivity;

    invoke-static {p0}, Lcom/android/camera/CameraActivity;->access$3000(Lcom/android/camera/CameraActivity;)V

    goto :goto_2

    :cond_3
    if-eqz v1, :cond_4

    .line 1190
    iget-object v1, p0, Lcom/android/camera/CameraActivity$8$2;->this$1:Lcom/android/camera/CameraActivity$8;

    iget-object v1, v1, Lcom/android/camera/CameraActivity$8;->this$0:Lcom/android/camera/CameraActivity;

    invoke-virtual {v1, v2}, Lcom/android/camera/CameraActivity;->setSystemBarsVisibility(Z)V

    .line 1192
    iget-object v1, p0, Lcom/android/camera/CameraActivity$8$2;->this$1:Lcom/android/camera/CameraActivity$8;

    iget-object v1, v1, Lcom/android/camera/CameraActivity$8;->this$0:Lcom/android/camera/CameraActivity;

    invoke-static {v1}, Lcom/android/camera/CameraActivity;->access$3100(Lcom/android/camera/CameraActivity;)Z

    move-result v1

    if-eqz v1, :cond_5

    .line 1193
    iget-object v1, p0, Lcom/android/camera/CameraActivity$8$2;->this$1:Lcom/android/camera/CameraActivity$8;

    iget-object v1, v1, Lcom/android/camera/CameraActivity$8;->this$0:Lcom/android/camera/CameraActivity;

    invoke-static {v1}, Lcom/android/camera/CameraActivity;->access$3200(Lcom/android/camera/CameraActivity;)V

    goto :goto_1

    .line 1196
    :cond_4
    iget-object v1, p0, Lcom/android/camera/CameraActivity$8$2;->this$1:Lcom/android/camera/CameraActivity$8;

    iget-object v1, v1, Lcom/android/camera/CameraActivity$8;->this$0:Lcom/android/camera/CameraActivity;

    iget v2, p0, Lcom/android/camera/CameraActivity$8$2;->val$dataID:I

    invoke-static {v1, v2}, Lcom/android/camera/CameraActivity;->access$3300(Lcom/android/camera/CameraActivity;I)V

    .line 1199
    :cond_5
    :goto_1
    invoke-interface {v0}, Lcom/android/camera/ui/FilmStripView$ImageData;->getContentUri()Landroid/net/Uri;

    move-result-object v0

    if-nez v0, :cond_6

    .line 1201
    iget-object p0, p0, Lcom/android/camera/CameraActivity$8$2;->this$1:Lcom/android/camera/CameraActivity$8;

    iget-object p0, p0, Lcom/android/camera/CameraActivity$8;->this$0:Lcom/android/camera/CameraActivity;

    invoke-static {p0}, Lcom/android/camera/CameraActivity;->access$3000(Lcom/android/camera/CameraActivity;)V

    return-void

    .line 1204
    :cond_6
    iget-object p0, p0, Lcom/android/camera/CameraActivity$8$2;->this$1:Lcom/android/camera/CameraActivity$8;

    iget-object p0, p0, Lcom/android/camera/CameraActivity$8;->this$0:Lcom/android/camera/CameraActivity;

    invoke-static {p0}, Lcom/android/camera/CameraActivity;->access$3400(Lcom/android/camera/CameraActivity;)V

    :goto_2
    return-void
.end method
