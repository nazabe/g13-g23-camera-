.class public Lcom/android/camera/panorama/CacheManager$CacheProcessRunnableThumb;
.super Ljava/lang/Object;
.source "CacheManager.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/camera/panorama/CacheManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "CacheProcessRunnableThumb"
.end annotation


# instance fields
.field public isDestroyed:Z

.field private mFrameNum:I

.field private mStartTime:J

.field final synthetic this$0:Lcom/android/camera/panorama/CacheManager;


# direct methods
.method public constructor <init>(Lcom/android/camera/panorama/CacheManager;)V
    .locals 2

    .line 159
    iput-object p1, p0, Lcom/android/camera/panorama/CacheManager$CacheProcessRunnableThumb;->this$0:Lcom/android/camera/panorama/CacheManager;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 p1, 0x0

    .line 160
    iput-boolean p1, p0, Lcom/android/camera/panorama/CacheManager$CacheProcessRunnableThumb;->isDestroyed:Z

    .line 161
    iput p1, p0, Lcom/android/camera/panorama/CacheManager$CacheProcessRunnableThumb;->mFrameNum:I

    const-wide/16 v0, 0x0

    .line 162
    iput-wide v0, p0, Lcom/android/camera/panorama/CacheManager$CacheProcessRunnableThumb;->mStartTime:J

    return-void
.end method

.method private fps()V
    .locals 4

    .line 182
    iget v0, p0, Lcom/android/camera/panorama/CacheManager$CacheProcessRunnableThumb;->mFrameNum:I

    if-nez v0, :cond_0

    .line 183
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/android/camera/panorama/CacheManager$CacheProcessRunnableThumb;->mStartTime:J

    .line 186
    :cond_0
    iget v0, p0, Lcom/android/camera/panorama/CacheManager$CacheProcessRunnableThumb;->mFrameNum:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/android/camera/panorama/CacheManager$CacheProcessRunnableThumb;->mFrameNum:I

    .line 187
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iget-wide v2, p0, Lcom/android/camera/panorama/CacheManager$CacheProcessRunnableThumb;->mStartTime:J

    sub-long/2addr v0, v2

    const-wide/16 v2, 0x3e8

    cmp-long v0, v0, v2

    if-ltz v0, :cond_1

    .line 188
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "FrameCount pano thumb : "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/camera/panorama/CacheManager$CacheProcessRunnableThumb;->mFrameNum:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "CacheManager"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v0, 0x0

    .line 189
    iput v0, p0, Lcom/android/camera/panorama/CacheManager$CacheProcessRunnableThumb;->mFrameNum:I

    .line 190
    iget-object p0, p0, Lcom/android/camera/panorama/CacheManager$CacheProcessRunnableThumb;->this$0:Lcom/android/camera/panorama/CacheManager;

    invoke-static {p0, v0}, Lcom/android/camera/panorama/CacheManager;->access$302(Lcom/android/camera/panorama/CacheManager;I)I

    :cond_1
    return-void
.end method


# virtual methods
.method public destroy(Z)V
    .locals 2

    .line 175
    iget-object v0, p0, Lcom/android/camera/panorama/CacheManager$CacheProcessRunnableThumb;->this$0:Lcom/android/camera/panorama/CacheManager;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/android/camera/panorama/CacheManager;->access$002(Lcom/android/camera/panorama/CacheManager;Ljava/lang/Object;)Ljava/lang/Object;

    .line 176
    iget-object v0, p0, Lcom/android/camera/panorama/CacheManager$CacheProcessRunnableThumb;->this$0:Lcom/android/camera/panorama/CacheManager;

    invoke-static {v0, v1}, Lcom/android/camera/panorama/CacheManager;->access$102(Lcom/android/camera/panorama/CacheManager;Ljava/lang/Object;)Ljava/lang/Object;

    .line 177
    iget-object v0, p0, Lcom/android/camera/panorama/CacheManager$CacheProcessRunnableThumb;->this$0:Lcom/android/camera/panorama/CacheManager;

    invoke-static {v0, v1}, Lcom/android/camera/panorama/CacheManager;->access$202(Lcom/android/camera/panorama/CacheManager;Ljava/lang/Object;)Ljava/lang/Object;

    .line 178
    iput-boolean p1, p0, Lcom/android/camera/panorama/CacheManager$CacheProcessRunnableThumb;->isDestroyed:Z

    return-void
.end method

.method public pause()V
    .locals 2

    .line 169
    iget-object v0, p0, Lcom/android/camera/panorama/CacheManager$CacheProcessRunnableThumb;->this$0:Lcom/android/camera/panorama/CacheManager;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/android/camera/panorama/CacheManager;->access$002(Lcom/android/camera/panorama/CacheManager;Ljava/lang/Object;)Ljava/lang/Object;

    .line 170
    iget-object v0, p0, Lcom/android/camera/panorama/CacheManager$CacheProcessRunnableThumb;->this$0:Lcom/android/camera/panorama/CacheManager;

    invoke-static {v0, v1}, Lcom/android/camera/panorama/CacheManager;->access$102(Lcom/android/camera/panorama/CacheManager;Ljava/lang/Object;)Ljava/lang/Object;

    .line 171
    iget-object p0, p0, Lcom/android/camera/panorama/CacheManager$CacheProcessRunnableThumb;->this$0:Lcom/android/camera/panorama/CacheManager;

    invoke-static {p0, v1}, Lcom/android/camera/panorama/CacheManager;->access$202(Lcom/android/camera/panorama/CacheManager;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public ready()V
    .locals 1

    const/4 v0, 0x0

    .line 165
    iput-boolean v0, p0, Lcom/android/camera/panorama/CacheManager$CacheProcessRunnableThumb;->isDestroyed:Z

    return-void
.end method

.method public run()V
    .locals 3

    .line 196
    :catch_0
    :goto_0
    iget-boolean v0, p0, Lcom/android/camera/panorama/CacheManager$CacheProcessRunnableThumb;->isDestroyed:Z

    if-nez v0, :cond_2

    .line 197
    iget-object v0, p0, Lcom/android/camera/panorama/CacheManager$CacheProcessRunnableThumb;->this$0:Lcom/android/camera/panorama/CacheManager;

    invoke-static {v0}, Lcom/android/camera/panorama/CacheManager;->access$100(Lcom/android/camera/panorama/CacheManager;)Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 198
    iget-object v0, p0, Lcom/android/camera/panorama/CacheManager$CacheProcessRunnableThumb;->this$0:Lcom/android/camera/panorama/CacheManager;

    invoke-static {v0}, Lcom/android/camera/panorama/CacheManager;->access$400(Lcom/android/camera/panorama/CacheManager;)Ljava/lang/Object;

    move-result-object v0

    monitor-enter v0

    .line 199
    :try_start_0
    iget-object v1, p0, Lcom/android/camera/panorama/CacheManager$CacheProcessRunnableThumb;->this$0:Lcom/android/camera/panorama/CacheManager;

    invoke-static {v1}, Lcom/android/camera/panorama/CacheManager;->access$100(Lcom/android/camera/panorama/CacheManager;)Ljava/lang/Object;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/android/camera/panorama/CacheManager;->access$002(Lcom/android/camera/panorama/CacheManager;Ljava/lang/Object;)Ljava/lang/Object;

    .line 200
    iget-object v1, p0, Lcom/android/camera/panorama/CacheManager$CacheProcessRunnableThumb;->this$0:Lcom/android/camera/panorama/CacheManager;

    const/4 v2, 0x0

    invoke-static {v1, v2}, Lcom/android/camera/panorama/CacheManager;->access$102(Lcom/android/camera/panorama/CacheManager;Ljava/lang/Object;)Ljava/lang/Object;

    .line 201
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 202
    iget-object v0, p0, Lcom/android/camera/panorama/CacheManager$CacheProcessRunnableThumb;->this$0:Lcom/android/camera/panorama/CacheManager;

    invoke-static {v0}, Lcom/android/camera/panorama/CacheManager;->access$000(Lcom/android/camera/panorama/CacheManager;)Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 203
    iget-object v0, p0, Lcom/android/camera/panorama/CacheManager$CacheProcessRunnableThumb;->this$0:Lcom/android/camera/panorama/CacheManager;

    invoke-static {v0}, Lcom/android/camera/panorama/CacheManager;->access$500(Lcom/android/camera/panorama/CacheManager;)Lcom/android/camera/panorama/CacheManager$CacheAchieveListener;

    move-result-object v0

    iget-object v1, p0, Lcom/android/camera/panorama/CacheManager$CacheProcessRunnableThumb;->this$0:Lcom/android/camera/panorama/CacheManager;

    invoke-static {v1}, Lcom/android/camera/panorama/CacheManager;->access$000(Lcom/android/camera/panorama/CacheManager;)Ljava/lang/Object;

    move-result-object v1

    invoke-interface {v0, v1}, Lcom/android/camera/panorama/CacheManager$CacheAchieveListener;->onCachePolled(Ljava/lang/Object;)V

    goto :goto_1

    :catchall_0
    move-exception p0

    .line 201
    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0

    .line 207
    :cond_0
    :goto_1
    iget-object v0, p0, Lcom/android/camera/panorama/CacheManager$CacheProcessRunnableThumb;->this$0:Lcom/android/camera/panorama/CacheManager;

    invoke-static {v0}, Lcom/android/camera/panorama/CacheManager;->access$200(Lcom/android/camera/panorama/CacheManager;)Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 208
    iget-object v0, p0, Lcom/android/camera/panorama/CacheManager$CacheProcessRunnableThumb;->this$0:Lcom/android/camera/panorama/CacheManager;

    invoke-static {v0}, Lcom/android/camera/panorama/CacheManager;->access$500(Lcom/android/camera/panorama/CacheManager;)Lcom/android/camera/panorama/CacheManager$CacheAchieveListener;

    move-result-object v0

    iget-object v1, p0, Lcom/android/camera/panorama/CacheManager$CacheProcessRunnableThumb;->this$0:Lcom/android/camera/panorama/CacheManager;

    invoke-static {v1}, Lcom/android/camera/panorama/CacheManager;->access$200(Lcom/android/camera/panorama/CacheManager;)Ljava/lang/Object;

    move-result-object v1

    invoke-interface {v0, v1}, Lcom/android/camera/panorama/CacheManager$CacheAchieveListener;->onCachePolled(Ljava/lang/Object;)V

    const/4 v0, 0x1

    .line 209
    invoke-virtual {p0, v0}, Lcom/android/camera/panorama/CacheManager$CacheProcessRunnableThumb;->destroy(Z)V

    :cond_1
    const-wide/16 v0, 0x14

    .line 212
    :try_start_2
    invoke-static {v0, v1}, Ljava/lang/Thread;->sleep(J)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    goto :goto_0

    :cond_2
    return-void
.end method
