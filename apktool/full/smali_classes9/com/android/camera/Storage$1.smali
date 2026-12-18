.class Lcom/android/camera/Storage$1;
.super Ljava/lang/Thread;
.source "Storage.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/Storage;->addImageHidden(Landroid/graphics/Bitmap;Ljava/lang/String;JI)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$baseUri:Landroid/net/Uri;

.field final synthetic val$bitmap:Landroid/graphics/Bitmap;

.field final synthetic val$date:J

.field final synthetic val$mode:I

.field final synthetic val$title:Ljava/lang/String;

.field final synthetic val$values:Landroid/content/ContentValues;


# direct methods
.method constructor <init>(Landroid/net/Uri;Landroid/content/ContentValues;Ljava/lang/String;JLandroid/graphics/Bitmap;I)V
    .locals 0

    .line 376
    iput-object p1, p0, Lcom/android/camera/Storage$1;->val$baseUri:Landroid/net/Uri;

    iput-object p2, p0, Lcom/android/camera/Storage$1;->val$values:Landroid/content/ContentValues;

    iput-object p3, p0, Lcom/android/camera/Storage$1;->val$title:Ljava/lang/String;

    iput-wide p4, p0, Lcom/android/camera/Storage$1;->val$date:J

    iput-object p6, p0, Lcom/android/camera/Storage$1;->val$bitmap:Landroid/graphics/Bitmap;

    iput p7, p0, Lcom/android/camera/Storage$1;->val$mode:I

    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 9

    const/4 v0, 0x0

    .line 381
    :try_start_0
    invoke-static {}, Lcom/android/camera/Storage;->access$000()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    iget-object v2, p0, Lcom/android/camera/Storage$1;->val$baseUri:Landroid/net/Uri;

    iget-object v3, p0, Lcom/android/camera/Storage$1;->val$values:Landroid/content/ContentValues;

    invoke-virtual {v1, v2, v3}, Landroid/content/ContentResolver;->insert(Landroid/net/Uri;Landroid/content/ContentValues;)Landroid/net/Uri;

    move-result-object v0

    const-string v1, "CAM_Storage"

    .line 382
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "processing addImageHidden title = "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/android/camera/Storage$1;->val$title:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " uri = "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v1

    .line 384
    invoke-virtual {v1}, Ljava/lang/Exception;->printStackTrace()V

    :goto_0
    if-eqz v0, :cond_0

    .line 387
    invoke-static {v0}, Landroid/content/ContentUris;->parseId(Landroid/net/Uri;)J

    move-result-wide v3

    .line 388
    invoke-static {}, Lcom/android/camera/Storage;->access$000()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/android/camera/photos/ProcessingMediaManager;->getInstance(Landroid/content/Context;)Lcom/android/camera/photos/ProcessingMediaManager;

    move-result-object v1

    .line 389
    invoke-static {}, Lcom/android/camera/Storage;->access$000()Landroid/content/Context;

    move-result-object v2

    iget-wide v5, p0, Lcom/android/camera/Storage$1;->val$date:J

    iget-object v7, p0, Lcom/android/camera/Storage$1;->val$bitmap:Landroid/graphics/Bitmap;

    iget v8, p0, Lcom/android/camera/Storage$1;->val$mode:I

    invoke-virtual/range {v1 .. v8}, Lcom/android/camera/photos/ProcessingMediaManager;->add(Landroid/content/Context;JJLandroid/graphics/Bitmap;I)V

    :cond_0
    return-void
.end method
