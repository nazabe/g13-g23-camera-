.class Lcom/android/camera/photos/ProcessingMediaManager$3;
.super Ljava/lang/Object;
.source "ProcessingMediaManager.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/photos/ProcessingMediaManager;->add(Landroid/content/Context;JJLandroid/graphics/Bitmap;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/camera/photos/ProcessingMediaManager;

.field final synthetic val$bitmap:Landroid/graphics/Bitmap;

.field final synthetic val$context:Landroid/content/Context;

.field final synthetic val$date:J

.field final synthetic val$mediaStoreId:J

.field final synthetic val$mode:I


# direct methods
.method constructor <init>(Lcom/android/camera/photos/ProcessingMediaManager;Landroid/content/Context;JJLandroid/graphics/Bitmap;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 110
    iput-object p1, p0, Lcom/android/camera/photos/ProcessingMediaManager$3;->this$0:Lcom/android/camera/photos/ProcessingMediaManager;

    iput-object p2, p0, Lcom/android/camera/photos/ProcessingMediaManager$3;->val$context:Landroid/content/Context;

    iput-wide p3, p0, Lcom/android/camera/photos/ProcessingMediaManager$3;->val$mediaStoreId:J

    iput-wide p5, p0, Lcom/android/camera/photos/ProcessingMediaManager$3;->val$date:J

    iput-object p7, p0, Lcom/android/camera/photos/ProcessingMediaManager$3;->val$bitmap:Landroid/graphics/Bitmap;

    iput p8, p0, Lcom/android/camera/photos/ProcessingMediaManager$3;->val$mode:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 8

    .line 113
    iget-object v0, p0, Lcom/android/camera/photos/ProcessingMediaManager$3;->this$0:Lcom/android/camera/photos/ProcessingMediaManager;

    iget-object v1, p0, Lcom/android/camera/photos/ProcessingMediaManager$3;->val$context:Landroid/content/Context;

    iget-wide v2, p0, Lcom/android/camera/photos/ProcessingMediaManager$3;->val$mediaStoreId:J

    iget-wide v4, p0, Lcom/android/camera/photos/ProcessingMediaManager$3;->val$date:J

    iget-object v6, p0, Lcom/android/camera/photos/ProcessingMediaManager$3;->val$bitmap:Landroid/graphics/Bitmap;

    iget v7, p0, Lcom/android/camera/photos/ProcessingMediaManager$3;->val$mode:I

    invoke-virtual/range {v0 .. v7}, Lcom/android/camera/photos/ProcessingMediaManager;->addInRunnalbe(Landroid/content/Context;JJLandroid/graphics/Bitmap;I)V

    return-void
.end method
