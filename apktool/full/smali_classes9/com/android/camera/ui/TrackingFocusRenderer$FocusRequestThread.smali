.class Lcom/android/camera/ui/TrackingFocusRenderer$FocusRequestThread;
.super Ljava/lang/Thread;
.source "TrackingFocusRenderer.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/camera/ui/TrackingFocusRenderer;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "FocusRequestThread"
.end annotation


# static fields
.field private static final FOCUS_DELAY:I = 0x3e8

.field private static final MIN_DIFF_CORDS:I = 0x64

.field private static final MIN_DIFF_SIZE:I = 0x64


# instance fields
.field private isRunning:Z

.field private mNewHeight:I

.field private mNewWidth:I

.field private mNewX:I

.field private mNewY:I

.field private mOldHeight:I

.field private mOldWidth:I

.field private mOldX:I

.field private mOldY:I

.field final synthetic this$0:Lcom/android/camera/ui/TrackingFocusRenderer;


# direct methods
.method private constructor <init>(Lcom/android/camera/ui/TrackingFocusRenderer;)V
    .locals 0

    .line 258
    iput-object p1, p0, Lcom/android/camera/ui/TrackingFocusRenderer$FocusRequestThread;->this$0:Lcom/android/camera/ui/TrackingFocusRenderer;

    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    const/4 p1, 0x1

    .line 259
    iput-boolean p1, p0, Lcom/android/camera/ui/TrackingFocusRenderer$FocusRequestThread;->isRunning:Z

    const/16 p1, -0x64

    .line 263
    iput p1, p0, Lcom/android/camera/ui/TrackingFocusRenderer$FocusRequestThread;->mOldX:I

    .line 264
    iput p1, p0, Lcom/android/camera/ui/TrackingFocusRenderer$FocusRequestThread;->mOldY:I

    .line 265
    iput p1, p0, Lcom/android/camera/ui/TrackingFocusRenderer$FocusRequestThread;->mOldWidth:I

    .line 266
    iput p1, p0, Lcom/android/camera/ui/TrackingFocusRenderer$FocusRequestThread;->mOldHeight:I

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/camera/ui/TrackingFocusRenderer;Lcom/android/camera/ui/TrackingFocusRenderer$1;)V
    .locals 0

    .line 258
    invoke-direct {p0, p1}, Lcom/android/camera/ui/TrackingFocusRenderer$FocusRequestThread;-><init>(Lcom/android/camera/ui/TrackingFocusRenderer;)V

    return-void
.end method


# virtual methods
.method public kill()V
    .locals 1

    const/4 v0, 0x0

    .line 273
    iput-boolean v0, p0, Lcom/android/camera/ui/TrackingFocusRenderer$FocusRequestThread;->isRunning:Z

    return-void
.end method

.method public run()V
    .locals 4

    .line 277
    :catch_0
    :cond_0
    :goto_0
    iget-boolean v0, p0, Lcom/android/camera/ui/TrackingFocusRenderer$FocusRequestThread;->isRunning:Z

    if-eqz v0, :cond_2

    const-wide/16 v0, 0x3e8

    .line 279
    :try_start_0
    invoke-static {v0, v1}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_1

    .line 284
    :catch_1
    iget v0, p0, Lcom/android/camera/ui/TrackingFocusRenderer$FocusRequestThread;->mOldX:I

    iget v1, p0, Lcom/android/camera/ui/TrackingFocusRenderer$FocusRequestThread;->mNewX:I

    sub-int/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Math;->abs(I)I

    move-result v0

    const/16 v1, 0x64

    if-ge v0, v1, :cond_1

    iget v0, p0, Lcom/android/camera/ui/TrackingFocusRenderer$FocusRequestThread;->mOldY:I

    iget v2, p0, Lcom/android/camera/ui/TrackingFocusRenderer$FocusRequestThread;->mNewY:I

    sub-int/2addr v0, v2

    invoke-static {v0}, Ljava/lang/Math;->abs(I)I

    move-result v0

    if-ge v0, v1, :cond_1

    iget v0, p0, Lcom/android/camera/ui/TrackingFocusRenderer$FocusRequestThread;->mOldWidth:I

    iget v2, p0, Lcom/android/camera/ui/TrackingFocusRenderer$FocusRequestThread;->mNewWidth:I

    sub-int/2addr v0, v2

    .line 285
    invoke-static {v0}, Ljava/lang/Math;->abs(I)I

    move-result v0

    if-ge v0, v1, :cond_1

    iget v0, p0, Lcom/android/camera/ui/TrackingFocusRenderer$FocusRequestThread;->mOldHeight:I

    iget v2, p0, Lcom/android/camera/ui/TrackingFocusRenderer$FocusRequestThread;->mNewHeight:I

    sub-int/2addr v0, v2

    invoke-static {v0}, Ljava/lang/Math;->abs(I)I

    move-result v0

    if-lt v0, v1, :cond_0

    .line 287
    :cond_1
    :try_start_1
    iget-object v0, p0, Lcom/android/camera/ui/TrackingFocusRenderer$FocusRequestThread;->this$0:Lcom/android/camera/ui/TrackingFocusRenderer;

    invoke-static {v0}, Lcom/android/camera/ui/TrackingFocusRenderer;->access$100(Lcom/android/camera/ui/TrackingFocusRenderer;)Lcom/android/camera/CaptureModule;

    move-result-object v0

    iget v1, p0, Lcom/android/camera/ui/TrackingFocusRenderer$FocusRequestThread;->mNewX:I

    iget v2, p0, Lcom/android/camera/ui/TrackingFocusRenderer$FocusRequestThread;->mNewY:I

    const/4 v3, 0x0

    invoke-virtual {v0, v3, v1, v2}, Lcom/android/camera/CaptureModule;->onSingleTapUp(Landroid/view/View;II)V

    .line 288
    iget v0, p0, Lcom/android/camera/ui/TrackingFocusRenderer$FocusRequestThread;->mNewX:I

    iput v0, p0, Lcom/android/camera/ui/TrackingFocusRenderer$FocusRequestThread;->mOldX:I

    .line 289
    iget v0, p0, Lcom/android/camera/ui/TrackingFocusRenderer$FocusRequestThread;->mNewY:I

    iput v0, p0, Lcom/android/camera/ui/TrackingFocusRenderer$FocusRequestThread;->mOldY:I

    .line 290
    iget v0, p0, Lcom/android/camera/ui/TrackingFocusRenderer$FocusRequestThread;->mNewWidth:I

    iput v0, p0, Lcom/android/camera/ui/TrackingFocusRenderer$FocusRequestThread;->mOldWidth:I

    .line 291
    iget v0, p0, Lcom/android/camera/ui/TrackingFocusRenderer$FocusRequestThread;->mNewHeight:I

    iput v0, p0, Lcom/android/camera/ui/TrackingFocusRenderer$FocusRequestThread;->mOldHeight:I
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_0

    :cond_2
    return-void
.end method
