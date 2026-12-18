.class public Lcom/android/camera/panorama/SmallPanoPreView;
.super Landroid/view/TextureView;
.source "SmallPanoPreView.java"

# interfaces
.implements Landroid/view/TextureView$SurfaceTextureListener;
.implements Lcom/android/camera/panorama/CacheManager$CacheAchieveListener;


# static fields
.field private static final BITMAP_CONFIG:Landroid/graphics/Bitmap$Config;

.field private static final COLORDRAWABLE_DIMENSION:I = 0x2

.field private static final TAG:Ljava/lang/String; = "SmallPanoPreView"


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

    .line 149
    sget-object v0, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    sput-object v0, Lcom/android/camera/panorama/SmallPanoPreView;->BITMAP_CONFIG:Landroid/graphics/Bitmap$Config;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    .line 46
    invoke-direct {p0, p1, p2}, Landroid/view/TextureView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/4 p2, 0x1

    .line 35
    iput-boolean p2, p0, Lcom/android/camera/panorama/SmallPanoPreView;->mIfDraw:Z

    const/4 p2, 0x0

    .line 129
    iput-object p2, p0, Lcom/android/camera/panorama/SmallPanoPreView;->c:Landroid/graphics/Canvas;

    .line 47
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const p2, 0x7f0804da

    invoke-virtual {p1, p2}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    iput-object p1, p0, Lcom/android/camera/panorama/SmallPanoPreView;->mDrawable:Landroid/graphics/drawable/Drawable;

    .line 48
    invoke-direct {p0, p1}, Lcom/android/camera/panorama/SmallPanoPreView;->getBitmapFromDrawable(Landroid/graphics/drawable/Drawable;)Landroid/graphics/Bitmap;

    move-result-object p1

    iput-object p1, p0, Lcom/android/camera/panorama/SmallPanoPreView;->mBitmap:Landroid/graphics/Bitmap;

    .line 49
    invoke-direct {p0}, Lcom/android/camera/panorama/SmallPanoPreView;->init()V

    return-void
.end method

.method private getBitmapFromDrawable(Landroid/graphics/drawable/Drawable;)Landroid/graphics/Bitmap;
    .locals 5

    const/4 p0, 0x0

    if-nez p1, :cond_0

    return-object p0

    .line 156
    :cond_0
    instance-of v0, p1, Landroid/graphics/drawable/BitmapDrawable;

    if-eqz v0, :cond_1

    .line 157
    check-cast p1, Landroid/graphics/drawable/BitmapDrawable;

    invoke-virtual {p1}, Landroid/graphics/drawable/BitmapDrawable;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object p0

    return-object p0

    .line 163
    :cond_1
    :try_start_0
    instance-of v0, p1, Landroid/graphics/drawable/ColorDrawable;

    if-eqz v0, :cond_2

    .line 164
    sget-object v0, Lcom/android/camera/panorama/SmallPanoPreView;->BITMAP_CONFIG:Landroid/graphics/Bitmap$Config;

    const/4 v1, 0x2

    invoke-static {v1, v1, v0}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v0

    goto :goto_0

    .line 166
    :cond_2
    invoke-virtual {p1}, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I

    move-result v0

    invoke-virtual {p1}, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I

    move-result v1

    sget-object v2, Lcom/android/camera/panorama/SmallPanoPreView;->BITMAP_CONFIG:Landroid/graphics/Bitmap$Config;

    invoke-static {v0, v1, v2}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 169
    :goto_0
    new-instance v1, Landroid/graphics/Canvas;

    invoke-direct {v1, v0}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 170
    invoke-virtual {v1}, Landroid/graphics/Canvas;->getWidth()I

    move-result v2

    invoke-virtual {v1}, Landroid/graphics/Canvas;->getHeight()I

    move-result v3

    const/4 v4, 0x0

    invoke-virtual {p1, v4, v4, v2, v3}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    .line 171
    invoke-virtual {p1, v1}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    :catch_0
    move-exception p1

    .line 174
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    return-object p0
.end method

.method private init()V
    .locals 2

    .line 53
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    iput-object v0, p0, Lcom/android/camera/panorama/SmallPanoPreView;->mPaint:Landroid/graphics/Paint;

    const/4 v1, 0x1

    .line 54
    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 55
    iget-object v0, p0, Lcom/android/camera/panorama/SmallPanoPreView;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setDither(Z)V

    .line 56
    iget-object v0, p0, Lcom/android/camera/panorama/SmallPanoPreView;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setFilterBitmap(Z)V

    .line 57
    invoke-virtual {p0, p0}, Landroid/view/TextureView;->setSurfaceTextureListener(Landroid/view/TextureView$SurfaceTextureListener;)V

    .line 59
    new-instance v0, Lcom/android/camera/panorama/CacheManager;

    const-string v1, "SmallPanoPreView"

    invoke-direct {v0, v1}, Lcom/android/camera/panorama/CacheManager;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/android/camera/panorama/SmallPanoPreView;->mSmallPreviewMan:Lcom/android/camera/panorama/CacheManager;

    return-void
.end method


# virtual methods
.method public clearScreen()V
    .locals 3

    const/4 v0, 0x0

    .line 180
    invoke-virtual {p0, v0}, Landroid/view/TextureView;->lockCanvas(Landroid/graphics/Rect;)Landroid/graphics/Canvas;

    move-result-object v0

    if-eqz v0, :cond_0

    const/4 v1, 0x0

    .line 182
    sget-object v2, Landroid/graphics/PorterDuff$Mode;->CLEAR:Landroid/graphics/PorterDuff$Mode;

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Canvas;->drawColor(ILandroid/graphics/PorterDuff$Mode;)V

    .line 183
    invoke-virtual {p0, v0}, Landroid/view/TextureView;->unlockCanvasAndPost(Landroid/graphics/Canvas;)V

    :cond_0
    return-void
.end method

.method public doDraw(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;)V
    .locals 2

    const/4 v0, 0x0

    .line 119
    sget-object v1, Landroid/graphics/PorterDuff$Mode;->CLEAR:Landroid/graphics/PorterDuff$Mode;

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->drawColor(ILandroid/graphics/PorterDuff$Mode;)V

    .line 120
    iget-boolean v0, p0, Lcom/android/camera/panorama/SmallPanoPreView;->mIfDraw:Z

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/android/camera/panorama/SmallPanoPreView;->mRect:Landroid/graphics/Rect;

    if-eqz v0, :cond_1

    .line 121
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    if-eqz p2, :cond_0

    .line 122
    invoke-virtual {p2}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v0

    if-nez v0, :cond_0

    .line 123
    iget-object v0, p0, Lcom/android/camera/panorama/SmallPanoPreView;->mRect:Landroid/graphics/Rect;

    iget-object p0, p0, Lcom/android/camera/panorama/SmallPanoPreView;->mPaint:Landroid/graphics/Paint;

    const/4 v1, 0x0

    invoke-virtual {p1, p2, v1, v0, p0}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/Rect;Landroid/graphics/Paint;)V

    .line 125
    :cond_0
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    :cond_1
    return-void
.end method

.method public getPaint()Landroid/graphics/Paint;
    .locals 0

    .line 146
    iget-object p0, p0, Lcom/android/camera/panorama/SmallPanoPreView;->mPaint:Landroid/graphics/Paint;

    return-object p0
.end method

.method public offsetH(I)V
    .locals 0

    .line 81
    iput p1, p0, Lcom/android/camera/panorama/SmallPanoPreView;->mOffsetH:I

    return-void
.end method

.method public onCachePolled(Ljava/lang/Object;)V
    .locals 2

    .line 132
    monitor-enter p1

    .line 133
    :try_start_0
    iget-boolean v0, p0, Lcom/android/camera/panorama/SmallPanoPreView;->mIfDraw:Z

    if-nez v0, :cond_0

    monitor-exit p1

    return-void

    .line 134
    :cond_0
    invoke-virtual {p0}, Landroid/view/TextureView;->lockCanvas()Landroid/graphics/Canvas;

    move-result-object v0

    iput-object v0, p0, Lcom/android/camera/panorama/SmallPanoPreView;->c:Landroid/graphics/Canvas;

    if-eqz v0, :cond_1

    .line 136
    move-object v1, p1

    check-cast v1, Landroid/graphics/Bitmap;

    invoke-virtual {p0, v0, v1}, Lcom/android/camera/panorama/SmallPanoPreView;->doDraw(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;)V

    .line 138
    :cond_1
    monitor-exit p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 140
    iget-object p1, p0, Lcom/android/camera/panorama/SmallPanoPreView;->c:Landroid/graphics/Canvas;

    if-eqz p1, :cond_2

    .line 141
    invoke-virtual {p0, p1}, Landroid/view/TextureView;->unlockCanvasAndPost(Landroid/graphics/Canvas;)V

    :cond_2
    return-void

    :catchall_0
    move-exception p0

    .line 138
    :try_start_1
    monitor-exit p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0
.end method

.method public onSurfaceTextureAvailable(Landroid/graphics/SurfaceTexture;II)V
    .locals 0

    const-string p1, "SmallPanoPreView"

    const-string p2, "TEST surfaceCreated"

    .line 95
    invoke-static {p1, p2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 96
    iget-object p1, p0, Lcom/android/camera/panorama/SmallPanoPreView;->mBitmap:Landroid/graphics/Bitmap;

    if-eqz p1, :cond_0

    .line 97
    invoke-virtual {p0, p1}, Lcom/android/camera/panorama/SmallPanoPreView;->onCachePolled(Ljava/lang/Object;)V

    .line 99
    :cond_0
    iget-object p1, p0, Lcom/android/camera/panorama/SmallPanoPreView;->mSmallPreviewMan:Lcom/android/camera/panorama/CacheManager;

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Lcom/android/camera/panorama/CacheManager;->createCache(I)V

    .line 100
    iget-object p1, p0, Lcom/android/camera/panorama/SmallPanoPreView;->mSmallPreviewMan:Lcom/android/camera/panorama/CacheManager;

    invoke-virtual {p1, p0}, Lcom/android/camera/panorama/CacheManager;->setCacheListener(Lcom/android/camera/panorama/CacheManager$CacheAchieveListener;)V

    return-void
.end method

.method public onSurfaceTextureDestroyed(Landroid/graphics/SurfaceTexture;)Z
    .locals 1

    const-string p1, "SmallPanoPreView"

    const-string v0, "TEST surfaceDestroyed"

    .line 105
    invoke-static {p1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 106
    iget-object p0, p0, Lcom/android/camera/panorama/SmallPanoPreView;->mSmallPreviewMan:Lcom/android/camera/panorama/CacheManager;

    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Lcom/android/camera/panorama/CacheManager;->destroyCache(I)V

    return p1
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

    .line 64
    iget-object p0, p0, Lcom/android/camera/panorama/SmallPanoPreView;->mSmallPreviewMan:Lcom/android/camera/panorama/CacheManager;

    invoke-virtual {p0, p1}, Lcom/android/camera/panorama/CacheManager;->addToCache(Landroid/view/TextureView;)V

    :cond_0
    return-void
.end method

.method public setPreviewSize(IIII)V
    .locals 0

    .line 70
    iput p1, p0, Lcom/android/camera/panorama/SmallPanoPreView;->mPortWidht:I

    .line 71
    iput p2, p0, Lcom/android/camera/panorama/SmallPanoPreView;->mPortHeight:I

    .line 72
    iput p3, p0, Lcom/android/camera/panorama/SmallPanoPreView;->mLandWidht:I

    .line 73
    iput p4, p0, Lcom/android/camera/panorama/SmallPanoPreView;->mLandHeight:I

    .line 75
    iget-object p0, p0, Lcom/android/camera/panorama/SmallPanoPreView;->mSmallPreviewMan:Lcom/android/camera/panorama/CacheManager;

    if-eqz p0, :cond_0

    .line 76
    invoke-virtual {p0, p2, p1, p4, p3}, Lcom/android/camera/panorama/CacheManager;->setSmallPreviewSize(IIII)V

    :cond_0
    return-void
.end method

.method public setRect(Landroid/graphics/Rect;)V
    .locals 0

    .line 86
    iput-object p1, p0, Lcom/android/camera/panorama/SmallPanoPreView;->mRect:Landroid/graphics/Rect;

    return-void
.end method

.method public whetherDraw(Z)V
    .locals 0

    .line 115
    iput-boolean p1, p0, Lcom/android/camera/panorama/SmallPanoPreView;->mIfDraw:Z

    return-void
.end method
