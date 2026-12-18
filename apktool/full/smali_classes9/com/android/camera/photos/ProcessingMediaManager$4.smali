.class Lcom/android/camera/photos/ProcessingMediaManager$4;
.super Ljava/lang/Object;
.source "ProcessingMediaManager.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/photos/ProcessingMediaManager;->remove(Landroid/content/Context;J)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/camera/photos/ProcessingMediaManager;

.field final synthetic val$context:Landroid/content/Context;

.field final synthetic val$mediaStoreId:J


# direct methods
.method constructor <init>(Lcom/android/camera/photos/ProcessingMediaManager;Landroid/content/Context;J)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 155
    iput-object p1, p0, Lcom/android/camera/photos/ProcessingMediaManager$4;->this$0:Lcom/android/camera/photos/ProcessingMediaManager;

    iput-object p2, p0, Lcom/android/camera/photos/ProcessingMediaManager$4;->val$context:Landroid/content/Context;

    iput-wide p3, p0, Lcom/android/camera/photos/ProcessingMediaManager$4;->val$mediaStoreId:J

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 158
    iget-object v0, p0, Lcom/android/camera/photos/ProcessingMediaManager$4;->this$0:Lcom/android/camera/photos/ProcessingMediaManager;

    iget-object v1, p0, Lcom/android/camera/photos/ProcessingMediaManager$4;->val$context:Landroid/content/Context;

    iget-wide v2, p0, Lcom/android/camera/photos/ProcessingMediaManager$4;->val$mediaStoreId:J

    invoke-static {v0, v1, v2, v3}, Lcom/android/camera/photos/ProcessingMediaManager;->access$000(Lcom/android/camera/photos/ProcessingMediaManager;Landroid/content/Context;J)V

    return-void
.end method
