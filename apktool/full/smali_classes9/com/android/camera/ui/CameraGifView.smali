.class public Lcom/android/camera/ui/CameraGifView;
.super Landroid/view/View;
.source "CameraGifView.java"


# instance fields
.field private movie:Landroid/graphics/Movie;

.field private movieStart:J


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    .line 18
    invoke-direct {p0, p1, p2}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 20
    :try_start_0
    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const p2, 0x7f0802b4

    invoke-virtual {p1, p2}, Landroid/content/res/Resources;->openRawResource(I)Ljava/io/InputStream;

    move-result-object p1

    .line 21
    invoke-static {p1}, Landroid/graphics/Movie;->decodeStream(Ljava/io/InputStream;)Landroid/graphics/Movie;

    move-result-object p2

    iput-object p2, p0, Lcom/android/camera/ui/CameraGifView;->movie:Landroid/graphics/Movie;

    .line 22
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 6

    .line 31
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    const-wide/16 v2, 0x0

    .line 32
    iget-wide v4, p0, Lcom/android/camera/ui/CameraGifView;->movieStart:J

    cmp-long v2, v2, v4

    if-nez v2, :cond_0

    .line 33
    iput-wide v0, p0, Lcom/android/camera/ui/CameraGifView;->movieStart:J

    .line 35
    :cond_0
    iget-object v2, p0, Lcom/android/camera/ui/CameraGifView;->movie:Landroid/graphics/Movie;

    if-eqz v2, :cond_1

    .line 43
    invoke-virtual {v2}, Landroid/graphics/Movie;->duration()I

    move-result v2

    .line 44
    iget-wide v3, p0, Lcom/android/camera/ui/CameraGifView;->movieStart:J

    sub-long/2addr v0, v3

    int-to-long v2, v2

    rem-long/2addr v0, v2

    long-to-int v0, v0

    const/4 v1, 0x0

    sub-int/2addr v0, v1

    const/16 v2, 0xa

    .line 45
    div-int/2addr v0, v2

    move v3, v1

    :goto_0
    if-ge v3, v2, :cond_1

    mul-int v4, v0, v3

    add-int/2addr v4, v1

    .line 48
    iget-object v5, p0, Lcom/android/camera/ui/CameraGifView;->movie:Landroid/graphics/Movie;

    invoke-virtual {v5, v4}, Landroid/graphics/Movie;->setTime(I)Z

    .line 49
    iget-object v4, p0, Lcom/android/camera/ui/CameraGifView;->movie:Landroid/graphics/Movie;

    const/4 v5, 0x0

    invoke-virtual {v4, p1, v5, v5}, Landroid/graphics/Movie;->draw(Landroid/graphics/Canvas;FF)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 53
    :cond_1
    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    .line 55
    invoke-super {p0, p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    return-void
.end method
