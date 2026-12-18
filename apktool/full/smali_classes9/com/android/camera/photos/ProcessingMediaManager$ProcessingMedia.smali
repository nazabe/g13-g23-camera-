.class public final Lcom/android/camera/photos/ProcessingMediaManager$ProcessingMedia;
.super Ljava/lang/Object;
.source "ProcessingMediaManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/camera/photos/ProcessingMediaManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "ProcessingMedia"
.end annotation


# instance fields
.field private final date:J

.field private final mediaStoreId:J

.field private final mode:I

.field private final progressPercentage:Ljava/util/concurrent/atomic/AtomicInteger;

.field private final progressStatus:Lcom/google/android/apps/photos/api/ProcessingMetadataQuery$ProgressStatus;


# direct methods
.method constructor <init>(JJILcom/google/android/apps/photos/api/ProcessingMetadataQuery$ProgressStatus;)V
    .locals 1

    .line 198
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 196
    new-instance v0, Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>()V

    iput-object v0, p0, Lcom/android/camera/photos/ProcessingMediaManager$ProcessingMedia;->progressPercentage:Ljava/util/concurrent/atomic/AtomicInteger;

    .line 199
    iput-wide p1, p0, Lcom/android/camera/photos/ProcessingMediaManager$ProcessingMedia;->mediaStoreId:J

    .line 200
    iput-wide p3, p0, Lcom/android/camera/photos/ProcessingMediaManager$ProcessingMedia;->date:J

    .line 201
    iput p5, p0, Lcom/android/camera/photos/ProcessingMediaManager$ProcessingMedia;->mode:I

    .line 202
    iput-object p6, p0, Lcom/android/camera/photos/ProcessingMediaManager$ProcessingMedia;->progressStatus:Lcom/google/android/apps/photos/api/ProcessingMetadataQuery$ProgressStatus;

    return-void
.end method


# virtual methods
.method public getDateTaken()J
    .locals 2

    .line 225
    iget-wide v0, p0, Lcom/android/camera/photos/ProcessingMediaManager$ProcessingMedia;->date:J

    return-wide v0
.end method

.method public getMediaStoreId()J
    .locals 2

    .line 221
    iget-wide v0, p0, Lcom/android/camera/photos/ProcessingMediaManager$ProcessingMedia;->mediaStoreId:J

    return-wide v0
.end method

.method public getMode()I
    .locals 0

    .line 229
    iget p0, p0, Lcom/android/camera/photos/ProcessingMediaManager$ProcessingMedia;->mode:I

    return p0
.end method

.method getProgressPercentage()I
    .locals 0

    .line 210
    iget-object p0, p0, Lcom/android/camera/photos/ProcessingMediaManager$ProcessingMedia;->progressPercentage:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {p0}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result p0

    return p0
.end method

.method getProgressStatus()I
    .locals 0

    .line 206
    iget-object p0, p0, Lcom/android/camera/photos/ProcessingMediaManager$ProcessingMedia;->progressStatus:Lcom/google/android/apps/photos/api/ProcessingMetadataQuery$ProgressStatus;

    invoke-virtual {p0}, Lcom/google/android/apps/photos/api/ProcessingMetadataQuery$ProgressStatus;->getIdentifier()I

    move-result p0

    return p0
.end method
