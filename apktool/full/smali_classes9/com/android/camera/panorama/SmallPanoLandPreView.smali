.class public Lcom/android/camera/panorama/SmallPanoLandPreView;
.super Landroid/view/TextureView;
.source "SmallPanoLandPreView.java"

# interfaces
.implements Landroid/view/TextureView$SurfaceTextureListener;
.implements Lcom/android/camera/panorama/CacheManager$CacheAchieveListener;


# static fields
.field private static final BITMAP_CONFIG:Landroid/graphics/Bitmap$Config;

.field private static final COLORDRAWABLE_DIMENSION:I = 0x2

.field public static final SMALL_PREVIEW_FACTOR:I = 0x8

.field private static final TAG:Ljava/lang/String; = "SmallPanoLandPreView"


# instance fields
.field c:Landroid/graphics/Canvas;

.field private mBitmap:Landroid/graphics/Bitmap;

.field private mDrawable:Landroid/graphics/drawable/Drawable;

.field private mIfDraw:Z

.field private mLandHeight:I

.field private mLandWidht:I

.field private mOffsetH:I

.field private mPaint:Landroid/graphics/Paint;

.field private mPortHeight:I

.field private mPortWidht:I

.field private mRect:Landroid/graphics/Rect;

.field private mSmallPreviewMan:Lcom/android/camera/panorama/CacheManager;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 145
    sget-object v0, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    sput-object v0, Lcom/android/camera/panorama/SmallPanoLandPreView;->BITMAP_CONFIG:Landroid/graphics/Bitmap$Config;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    .line 45
    invoke-direct {p0, p1, p2}, Landroid/view/TextureView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/4 p2, 0x1

    .line 36
    iput-boolean p2, p0, Lcom/android/camera/panorama/SmallPanoLandPreView;->mIfDraw:Z

    const/4 p2, 0x0

    .line 125
    iput-object p2, p0, Lcom/android/camera/panorama/SmallPanoLandPreView;->c:Landroid/graphics/Canvas;

    .line 46
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const p2, 0x7f0804d9

    invoke-virtual {p1, p2}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    iput-object p1, p0, Lcom/android/camera/panorama/SmallPanoLandPreView;->mDrawable:Landroid/graphics/drawable/Drawable;

    .line 47
    invoke-direct {p0, p1}, Lcom/android/camera/panorama/SmallPanoLandPreView;->getBitmapFromDrawable(Landroid/graphics/drawable/Drawable;)Landroid/graphics/Bitmap;

    move-result-object p1

    iput-object p1, p0, Lcom/android/camera/panorama/SmallPanoLandPreView;->mBitmap:Landroid/graphics/Bitmap;

    .line 48
    invoke-direct {p0}, Lcom/android/camera/panorama/SmallPanoLandPreView;->init()V

    return-void
.end method

.method private getBitmapFromDrawable(Landroid/graphics/drawable/Drawable;)Landroid/graphics/Bitmap;
    .locals 5

    const/4 p0, 0x0

    if-nez p1, :cond_0

    return-object p0

    .line 152
    :cond_0
    instance-of v0, p1, Landroid/graphics/drawable/BitmapDrawable;

    if-eqz v0, :cond_1

    .line 153
    check-cast p1, Landroid/graphics/drawable/BitmapDrawable;

    invoke-virtual {p1}, Landroid/graphics/drawable/BitmapDrawable;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object p0

    return-object p0

    .line 159
    :cond_1
    :try_start_0
    instance-of v0, p1, Landroid/graphics/drawable/ColorDrawable;

    if-eqz v0, :cond_2

    .line 160
    sget-object v0, Lcom/android/camera/panorama/SmallPanoLandPreView;->BITMAP_CONFIG:Landroid/graphics/Bitmap$Config;

    const/4 v1, 0x2

    invoke-static {v1, v1, v0}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v0

    goto :goto_0

    .line 162
    :cond_2
    invoke-virtual {p1}, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I

    move-result v0

    invoke-virtual {p1}, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I

    move-result v1

    sget-object v2, Lcom/android/camera/panorama/SmallPanoLandPreView;->BITMAP_CONFIG:Landroid/graphics/Bitmap$Config;

    invoke-static {v0, v1, v2}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 165
    :goto_0
    new-instance v1, Landroid/graphics/Canvas;

    invoke-direct {v1, v0}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 166
    invoke-virtual {v1}, Landroid/graphics/Canvas;->getWidth()I

    move-result v2

    invoke-virtual {v1}, Landroid/graphics/Canvas;->getHeight()I

    move-result v3

    const/4 v4, 0x0

    invoke-virtual {p1, v4, v4, v2, v3}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    .line 167
    invoke-virtual {p1, v1}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    :catch_0
    move-exception p1

    .line 170
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    return-object p0
.end method

.method private init()V
    .locals 2

    .line 52
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    iput-object v0, p0, Lcom/android/camera/panorama/SmallPanoLandPreView;->mPaint:Landroid/graphics/Paint;

    .line 53
    invoke-virtual {p0, p0}, Landroid/view/TextureView;->setSurfaceTextureListener(Landroid/view/TextureView$SurfaceTextureListener;)V

    .line 55
    new-instance v0, Lcom/android/camera/panorama/CacheManager;

    const-string v1, "SmallPanoLandPreView"

    invoke-direct {v0, v1}, Lcom/android/camera/panorama/CacheManager;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/android/camera/panorama/SmallPanoLandPreView;->mSmallPreviewMan:Lcom/android/camera/panorama/CacheManager;

    return-void
.end method


# virtual methods
.method public doDraw(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;)V
    .locals 2

    const/4 v0, 0x0

    .line 115
    sget-object v1, Landroid/graphics/PorterDuff$Mode;->CLEAR:Landroid/graphics/PorterDuff$Mode;

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->drawColor(ILandroid/graphics/PorterDuff$Mode;)V

    .line 116
    iget-boolean v0, p0, Lcom/android/camera/panorama/SmallPanoLandPreView;->mIfDraw:Z

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/android/camera/panorama/SmallPanoLandPreView;->mRect:Landroid/graphics/Rect;

    if-eqz v0, :cond_1

    .line 117
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    if-eqz p2, :cond_0

    .line 118
    invoke-virtual {p2}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v0

    if-nez v0, :cond_0

    .line 119
    iget-object v0, p0, Lcom/android/camera/panorama/SmallPanoLandPreView;->mRect:Landroid/graphics/Rect;

    iget-object p0, p0, Lcom/android/camera/panorama/SmallPanoLandPreView;->mPaint:Landroid/graphics/Paint;

    const/4 v1, 0x0

    invoke-virtual {p1, p2, v1, v0, p0}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/Rect;Landroid/graphics/Paint;)V

    .line 121
    :cond_0
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    :cond_1
    return-void
.end method

.method public getPaint()Landroid/graphics/Paint;
    .locals 0

    .line 142
    iget-object p0, p0, Lcom/android/camera/panorama/SmallPanoLandPreView;->mPaint:Landroid/graphics/Paint;

    return-object p0
.end method

.method public offsetH(I)V
    .locals 0

    .line 77
    iput p1, p0, Lcom/android/camera/panorama/SmallPanoLandPreView;->mOffsetH:I

    return-void
.end method

.method public onCachePolled(Ljava/lang/Object;)V
    .locals 2

    .line 128
    monitor-enter p1

    .line 129
    :try_start_0
    iget-boolean v0, p0, Lcom/android/camera/panorama/SmallPanoLandPreView;->mIfDraw:Z

    if-nez v0, :cond_0

    monitor-exit p1

    return-void

    .line 130
    :cond_0
    invoke-virtual {p0}, Landroid/view/TextureView;->lockCanvas()Landroid/graphics/Canvas;

    move-result-object v0

    iput-object v0, p0, Lcom/android/camera/panorama/SmallPanoLandPreView;->c:Landroid/graphics/Canvas;

    if-eqz v0, :cond_1

    .line 132
    move-object v1, p1

    check-cast v1, Landroid/graphics/Bitmap;

    invoke-virtual {p0, v0, v1}, Lcom/android/camera/panorama/SmallPanoLandPreView;->doDraw(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;)V

    .line 134
    :cond_1
    monitor-exit p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 136
    iget-object p1, p0, Lcom/android/camera/panorama/SmallPanoLandPreView;->c:Landroid/graphics/Canvas;

    if-eqz p1, :cond_2

    .line 137
    invoke-virtual {p0, p1}, Landroid/view/TextureView;->unlockCanvasAndPost(Landroid/graphics/Canvas;)V

    :cond_2
    return-void

    :catchall_0
    move-exception p0

    .line 134
    :try_start_1
    monitor-exit p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0
.end method

.method public onSurfaceTextureAvailable(Landroid/graphics/SurfaceTexture;II)V
    .locals 0

    const-string p1, "SmallPanoLandPreView"

    const-string p2, "land surfaceCreated"

    .line 91
    invoke-static {p1, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 92
    iget-object p1, p0, Lcom/android/camera/panorama/SmallPanoLandPreView;->mBitmap:Landroid/graphics/Bitmap;

    if-eqz p1, :cond_0

    .line 93
    invoke-virtual {p0, p1}, Lcom/android/camera/panorama/SmallPanoLandPreView;->onCachePolled(Ljava/lang/Object;)V

    .line 95
    :cond_0
    iget-object p1, p0, Lcom/android/camera/panorama/SmallPanoLandPreView;->mSmallPreviewMan:Lcom/android/camera/panorama/CacheManager;

    const/4 p2, 0x2

    invoke-virtual {p1, p2}, Lcom/android/camera/panorama/CacheManager;->createCache(I)V

    .line 96
    iget-object p1, p0, Lcom/android/camera/panorama/SmallPanoLandPreView;->mSmallPreviewMan:Lcom/android/camera/panorama/CacheManager;

    invoke-virtual {p1, p0}, Lcom/android/camera/panorama/CacheManager;->setCacheListener(Lcom/android/camera/panorama/CacheManager$CacheAchieveListener;)V

    return-void
.end method

.method public onSurfaceTextureDestroyed(Landroid/graphics/SurfaceTexture;)Z
    .locals 1

    const-string p1, "SmallPanoLandPreView"

    const-string v0, "land destroy"

    .line 101
    invoke-static {p1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 102
    iget-object p0, p0, Lcom/android/camera/panorama/SmallPanoLandPreView;->mSmallPreviewMan:Lcom/android/camera/panorama/CacheManager;

    const/4 p1, 0x2

    invoke-virtual {p0, p1}, Lcom/android/camera/panorama/CacheManager;->destroyCache(I)V

    const/4 p0, 0x0

    return p0
.end method

.method public onSurfaceTextureSizeChanged(Landroid/graphics/SurfaceTexture;II)V
    .locals 0

    .line 0
    return-void
.end method

.method public onSurfaceTextureUpdated(Landroid/graphics/SurfaceTexture;)V
    .locals 0

    .line 0
    return-void
.end method

.method public setPreviewFrame(Landroid/view/TextureView;)V
    .locals 0

    if-eqz p1, :cond_0

    .line 60
    iget-object p0, p0, Lcom/android/camera/panorama/SmallPanoLandPreView;->mSmallPreviewMan:Lcom/android/camera/panorama/CacheManager;

    invoke-virtual {p0, p1}, Lcom/android/camera/panorama/CacheManager;->addLandToCache(Landroid/view/TextureView;)V

    :cond_0
    return-void
.end method

.method public setPreviewSize(IIII)V
    .locals 0

    .line 66
    iput p1, p0, Lcom/android/camera/panorama/SmallPanoLandPreView;->mPortWidht:I

    .line 67
    iput p2, p0, Lcom/android/camera/panorama/SmallPanoLandPreView;->mPortHeight:I

    .line 68
    iput p3, p0, Lcom/android/camera/panorama/SmallPanoLandPreView;->mLandWidht:I

    .line 69
    iput p4, p0, Lcom/android/camera/panorama/SmallPanoLandPreView;->mLandHeight:I

    .line 71
    iget-object p0, p0, Lcom/android/camera/panorama/SmallPanoLandPreView;->mSmallPreviewMan:Lcom/android/camera/panorama/CacheManager;

    if-eqz p0, :cond_0

    .line 72
    invoke-virtual {p0, p2, p1, p4, p3}, Lcom/android/camera/panorama/CacheManager;->setSmallPreviewSize(IIII)V

    :cond_0
    return-void
.end method

.method public setRect(Landroid/graphics/Rect;)V
    .locals 0

    .line 82
    iput-object p1, p0, Lcom/android/camera/panorama/SmallPanoLandPreView;->mRect:Landroid/graphics/Rect;

    return-void
.end method

.method public whetherDraw(Z)V
    .locals 0

    .line 111
    iput-boolean p1, p0, Lcom/android/camera/panorama/SmallPanoLandPreView;->mIfDraw:Z

    return-void
.end method
