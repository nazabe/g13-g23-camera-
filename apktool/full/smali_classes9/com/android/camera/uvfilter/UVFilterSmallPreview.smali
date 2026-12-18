.class public Lcom/android/camera/uvfilter/UVFilterSmallPreview;
.super Ljava/lang/Object;
.source "UVFilterSmallPreview.java"

# interfaces
.implements Landroid/view/SurfaceHolder$Callback;


# static fields
.field private static final TAG:Ljava/lang/String; = "filterSmallPreview"


# instance fields
.field private mCameraId:I

.field private mHeight:I

.field private mIsDestroyed:Z

.field private mOnClickId:I

.field private mRect:Landroid/graphics/Rect;

.field private mSurfaceViews:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/view/SurfaceView;",
            ">;"
        }
    .end annotation
.end field

.field private mWidth:I


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 22
    iput v0, p0, Lcom/android/camera/uvfilter/UVFilterSmallPreview;->mCameraId:I

    .line 23
    iput v0, p0, Lcom/android/camera/uvfilter/UVFilterSmallPreview;->mHeight:I

    .line 24
    iput-boolean v0, p0, Lcom/android/camera/uvfilter/UVFilterSmallPreview;->mIsDestroyed:Z

    const/4 v1, -0x1

    .line 25
    iput v1, p0, Lcom/android/camera/uvfilter/UVFilterSmallPreview;->mOnClickId:I

    const/4 v1, 0x0

    .line 26
    iput-object v1, p0, Lcom/android/camera/uvfilter/UVFilterSmallPreview;->mRect:Landroid/graphics/Rect;

    .line 27
    iput-object v1, p0, Lcom/android/camera/uvfilter/UVFilterSmallPreview;->mSurfaceViews:Ljava/util/List;

    .line 28
    iput v0, p0, Lcom/android/camera/uvfilter/UVFilterSmallPreview;->mWidth:I

    return-void
.end method

.method private drawOne(Landroid/view/SurfaceView;Landroid/graphics/Rect;Landroid/graphics/Bitmap;I)V
    .locals 6

    if-eqz p1, :cond_4

    if-eqz p2, :cond_4

    if-nez p3, :cond_0

    goto :goto_0

    .line 38
    :cond_0
    invoke-virtual {p1}, Landroid/view/SurfaceView;->getHolder()Landroid/view/SurfaceHolder;

    move-result-object p1

    .line 39
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    const/4 v1, 0x0

    .line 43
    invoke-interface {p1, v1}, Landroid/view/SurfaceHolder;->lockCanvas(Landroid/graphics/Rect;)Landroid/graphics/Canvas;

    move-result-object v2

    if-eqz v2, :cond_3

    const/high16 v3, -0x1000000

    .line 46
    sget-object v4, Landroid/graphics/PorterDuff$Mode;->CLEAR:Landroid/graphics/PorterDuff$Mode;

    invoke-virtual {v2, v3, v4}, Landroid/graphics/Canvas;->drawColor(ILandroid/graphics/PorterDuff$Mode;)V

    .line 47
    invoke-virtual {v2}, Landroid/graphics/Canvas;->save()I

    .line 50
    iget v3, p0, Lcom/android/camera/uvfilter/UVFilterSmallPreview;->mCameraId:I

    if-eqz v3, :cond_1

    .line 54
    invoke-virtual {p2}, Landroid/graphics/Rect;->centerX()I

    move-result v3

    int-to-float v3, v3

    invoke-virtual {p2}, Landroid/graphics/Rect;->centerY()I

    move-result v4

    int-to-float v4, v4

    const/high16 v5, 0x40000000    # 2.0f

    invoke-virtual {v2, v5, v5, v3, v4}, Landroid/graphics/Canvas;->scale(FFFF)V

    .line 63
    :cond_1
    invoke-virtual {v2, p3, v1, p2, v0}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/Rect;Landroid/graphics/Paint;)V

    .line 65
    invoke-virtual {v2}, Landroid/graphics/Canvas;->restore()V

    .line 66
    iget p2, p0, Lcom/android/camera/uvfilter/UVFilterSmallPreview;->mOnClickId:I

    if-ne p2, p4, :cond_2

    const/4 p2, 0x1

    .line 68
    invoke-virtual {v0, p2}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    const/16 p2, -0x100

    .line 69
    invoke-virtual {v0, p2}, Landroid/graphics/Paint;->setColor(I)V

    .line 70
    sget-object p2, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, p2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    const/high16 p2, 0x41200000    # 10.0f

    .line 71
    invoke-virtual {v0, p2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 72
    iget-object p0, p0, Lcom/android/camera/uvfilter/UVFilterSmallPreview;->mRect:Landroid/graphics/Rect;

    invoke-virtual {v2, p0, v0}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/Rect;Landroid/graphics/Paint;)V

    .line 75
    :cond_2
    invoke-interface {p1, v2}, Landroid/view/SurfaceHolder;->unlockCanvasAndPost(Landroid/graphics/Canvas;)V

    :cond_3
    return-void

    :cond_4
    :goto_0
    const-string p0, "filterSmallPreview"

    const-string p1, "paraments range error"

    .line 35
    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method


# virtual methods
.method public destroy()V
    .locals 1

    const/4 v0, 0x1

    .line 88
    iput-boolean v0, p0, Lcom/android/camera/uvfilter/UVFilterSmallPreview;->mIsDestroyed:Z

    return-void
.end method

.method public init(Ljava/util/List;III)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/view/SurfaceView;",
            ">;III)V"
        }
    .end annotation

    if-eqz p1, :cond_2

    .line 93
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    if-eqz v0, :cond_2

    if-lez p2, :cond_2

    if-gtz p3, :cond_0

    goto :goto_1

    .line 98
    :cond_0
    iput p4, p0, Lcom/android/camera/uvfilter/UVFilterSmallPreview;->mCameraId:I

    .line 99
    iput p2, p0, Lcom/android/camera/uvfilter/UVFilterSmallPreview;->mWidth:I

    .line 100
    iput p3, p0, Lcom/android/camera/uvfilter/UVFilterSmallPreview;->mHeight:I

    .line 101
    new-instance p2, Landroid/graphics/Rect;

    iget p3, p0, Lcom/android/camera/uvfilter/UVFilterSmallPreview;->mWidth:I

    iget p4, p0, Lcom/android/camera/uvfilter/UVFilterSmallPreview;->mHeight:I

    const/4 v0, 0x0

    invoke-direct {p2, v0, v0, p3, p4}, Landroid/graphics/Rect;-><init>(IIII)V

    iput-object p2, p0, Lcom/android/camera/uvfilter/UVFilterSmallPreview;->mRect:Landroid/graphics/Rect;

    .line 102
    iput-object p1, p0, Lcom/android/camera/uvfilter/UVFilterSmallPreview;->mSurfaceViews:Ljava/util/List;

    .line 103
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    .line 104
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_1

    .line 105
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/view/SurfaceView;

    invoke-virtual {p2}, Landroid/view/SurfaceView;->getHolder()Landroid/view/SurfaceHolder;

    move-result-object p2

    invoke-interface {p2, p0}, Landroid/view/SurfaceHolder;->addCallback(Landroid/view/SurfaceHolder$Callback;)V

    goto :goto_0

    .line 106
    :cond_1
    iput-boolean v0, p0, Lcom/android/camera/uvfilter/UVFilterSmallPreview;->mIsDestroyed:Z

    return-void

    :cond_2
    :goto_1
    const-string p0, "filterSmallPreview"

    const-string p1, "init error"

    .line 95
    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public surfaceChanged(Landroid/view/SurfaceHolder;III)V
    .locals 0

    .line 0
    return-void
.end method

.method public surfaceCreated(Landroid/view/SurfaceHolder;)V
    .locals 0

    .line 0
    return-void
.end method

.method public surfaceDestroyed(Landroid/view/SurfaceHolder;)V
    .locals 0

    .line 0
    return-void
.end method

.method public update(Landroid/graphics/Bitmap;III)V
    .locals 3

    .line 123
    iget-boolean v0, p0, Lcom/android/camera/uvfilter/UVFilterSmallPreview;->mIsDestroyed:Z

    if-eqz v0, :cond_0

    const-string p1, "filterSmallPreview"

    .line 125
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "update mIsDestroyed: "

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean p0, p0, Lcom/android/camera/uvfilter/UVFilterSmallPreview;->mIsDestroyed:Z

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_0
    if-eqz p1, :cond_4

    if-lez p2, :cond_4

    if-lez p3, :cond_4

    if-ltz p4, :cond_4

    const/16 v0, 0xa

    if-le p4, v0, :cond_1

    goto :goto_0

    .line 133
    :cond_1
    iget-object v0, p0, Lcom/android/camera/uvfilter/UVFilterSmallPreview;->mSurfaceViews:Ljava/util/List;

    if-nez v0, :cond_2

    const-string p0, "filterSmallPreview"

    const-string p1, "mSurfaceViews == null"

    .line 135
    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_2
    const-string v0, "filterSmallPreview"

    .line 138
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "current surfaceview id:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 139
    new-instance v0, Landroid/graphics/Rect;

    const/4 v1, 0x0

    invoke-direct {v0, v1, v1, p2, p3}, Landroid/graphics/Rect;-><init>(IIII)V

    .line 140
    iget-object p2, p0, Lcom/android/camera/uvfilter/UVFilterSmallPreview;->mSurfaceViews:Ljava/util/List;

    monitor-enter p2

    .line 142
    :try_start_0
    iget-object p3, p0, Lcom/android/camera/uvfilter/UVFilterSmallPreview;->mSurfaceViews:Ljava/util/List;

    invoke-interface {p3, p4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Landroid/view/SurfaceView;

    if-eqz p3, :cond_3

    .line 144
    invoke-direct {p0, p3, v0, p1, p4}, Lcom/android/camera/uvfilter/UVFilterSmallPreview;->drawOne(Landroid/view/SurfaceView;Landroid/graphics/Rect;Landroid/graphics/Bitmap;I)V

    .line 145
    :cond_3
    monitor-exit p2

    return-void

    :catchall_0
    move-exception p0

    monitor-exit p2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0

    :cond_4
    :goto_0
    const-string p0, "filterSmallPreview"

    const-string p1, "paraments range error"

    .line 130
    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public updateId(I)V
    .locals 0

    .line 150
    iput p1, p0, Lcom/android/camera/uvfilter/UVFilterSmallPreview;->mOnClickId:I

    return-void
.end method
