.class public Lcom/android/camera/AudioSpectrumView;
.super Landroid/view/SurfaceView;
.source "AudioSpectrumView.java"

# interfaces
.implements Landroid/view/SurfaceHolder$Callback;


# instance fields
.field private H:I

.field private SpecTopM:I

.field private SpecW:I

.field private W:I

.field private bgColor:I

.field private canDraw:Z

.field private columnCount:I

.field private columnW:I

.field private isShowBlock:Z

.field private isStop:Z

.field private mCanvas:Landroid/graphics/Canvas;

.field private mHolder:Landroid/view/SurfaceHolder;

.field private mPaint:Landroid/graphics/Paint;

.field private mRandom:Ljava/util/Random;

.field private mThread:Ljava/lang/Thread;

.field private mTypedArray:Landroid/content/res/TypedArray;

.field private point_X:[I

.field private point_Y:[I

.field private point_x:[I

.field private point_y:[I

.field private rectBlockH:I

.field private rect_block:[Landroid/graphics/Rect;

.field private rect_spec:[Landroid/graphics/Rect;

.field private specColor:I

.field private timeInterval:I


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    .line 47
    invoke-direct {p0, p1}, Landroid/view/SurfaceView;-><init>(Landroid/content/Context;)V

    const/4 p1, 0x6

    .line 23
    iput p1, p0, Lcom/android/camera/AudioSpectrumView;->SpecW:I

    const/4 p1, 0x4

    .line 24
    iput p1, p0, Lcom/android/camera/AudioSpectrumView;->SpecTopM:I

    .line 25
    iput p1, p0, Lcom/android/camera/AudioSpectrumView;->columnCount:I

    const/4 p1, 0x1

    .line 26
    iput p1, p0, Lcom/android/camera/AudioSpectrumView;->rectBlockH:I

    .line 27
    iput-boolean p1, p0, Lcom/android/camera/AudioSpectrumView;->canDraw:Z

    .line 28
    iput-boolean p1, p0, Lcom/android/camera/AudioSpectrumView;->isShowBlock:Z

    .line 36
    new-instance v0, Ljava/util/Random;

    invoke-direct {v0}, Ljava/util/Random;-><init>()V

    iput-object v0, p0, Lcom/android/camera/AudioSpectrumView;->mRandom:Ljava/util/Random;

    const/16 v0, 0x12c

    .line 40
    iput v0, p0, Lcom/android/camera/AudioSpectrumView;->timeInterval:I

    .line 43
    iput-boolean p1, p0, Lcom/android/camera/AudioSpectrumView;->isStop:Z

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 4

    .line 51
    invoke-direct {p0, p1, p2}, Landroid/view/SurfaceView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/4 v0, 0x6

    .line 23
    iput v0, p0, Lcom/android/camera/AudioSpectrumView;->SpecW:I

    const/4 v1, 0x4

    .line 24
    iput v1, p0, Lcom/android/camera/AudioSpectrumView;->SpecTopM:I

    .line 25
    iput v1, p0, Lcom/android/camera/AudioSpectrumView;->columnCount:I

    const/4 v2, 0x1

    .line 26
    iput v2, p0, Lcom/android/camera/AudioSpectrumView;->rectBlockH:I

    .line 27
    iput-boolean v2, p0, Lcom/android/camera/AudioSpectrumView;->canDraw:Z

    .line 28
    iput-boolean v2, p0, Lcom/android/camera/AudioSpectrumView;->isShowBlock:Z

    .line 36
    new-instance v3, Ljava/util/Random;

    invoke-direct {v3}, Ljava/util/Random;-><init>()V

    iput-object v3, p0, Lcom/android/camera/AudioSpectrumView;->mRandom:Ljava/util/Random;

    const/16 v3, 0x12c

    .line 40
    iput v3, p0, Lcom/android/camera/AudioSpectrumView;->timeInterval:I

    .line 43
    iput-boolean v2, p0, Lcom/android/camera/AudioSpectrumView;->isStop:Z

    .line 53
    :try_start_0
    sget-object v3, Lcom/motorola/odm/camera3/R$styleable;->AudioSpectrumView:[I

    invoke-virtual {p1, p2, v3}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object p2

    iput-object p2, p0, Lcom/android/camera/AudioSpectrumView;->mTypedArray:Landroid/content/res/TypedArray;

    const/4 v3, 0x0

    .line 54
    invoke-virtual {p2, v3, v3}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result p2

    iput p2, p0, Lcom/android/camera/AudioSpectrumView;->bgColor:I

    .line 55
    iget-object p2, p0, Lcom/android/camera/AudioSpectrumView;->mTypedArray:Landroid/content/res/TypedArray;

    const v3, 0x7f0602d4

    invoke-virtual {p1, v3}, Landroid/content/Context;->getColor(I)I

    move-result p1

    const/4 v3, 0x3

    invoke-virtual {p2, v3, p1}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result p1

    iput p1, p0, Lcom/android/camera/AudioSpectrumView;->specColor:I

    .line 56
    iget-object p1, p0, Lcom/android/camera/AudioSpectrumView;->mTypedArray:Landroid/content/res/TypedArray;

    iget p2, p0, Lcom/android/camera/AudioSpectrumView;->SpecW:I

    const/4 v3, 0x7

    invoke-virtual {p1, v3, p2}, Landroid/content/res/TypedArray;->getDimensionPixelOffset(II)I

    move-result p1

    iput p1, p0, Lcom/android/camera/AudioSpectrumView;->SpecW:I

    .line 57
    iget-object p1, p0, Lcom/android/camera/AudioSpectrumView;->mTypedArray:Landroid/content/res/TypedArray;

    iget p2, p0, Lcom/android/camera/AudioSpectrumView;->SpecTopM:I

    invoke-virtual {p1, v0, p2}, Landroid/content/res/TypedArray;->getDimensionPixelOffset(II)I

    move-result p1

    iput p1, p0, Lcom/android/camera/AudioSpectrumView;->SpecTopM:I

    .line 58
    iget-object p1, p0, Lcom/android/camera/AudioSpectrumView;->mTypedArray:Landroid/content/res/TypedArray;

    iget p2, p0, Lcom/android/camera/AudioSpectrumView;->rectBlockH:I

    const/4 v0, 0x2

    invoke-virtual {p1, v0, p2}, Landroid/content/res/TypedArray;->getDimensionPixelOffset(II)I

    move-result p1

    iput p1, p0, Lcom/android/camera/AudioSpectrumView;->rectBlockH:I

    .line 59
    iget-object p1, p0, Lcom/android/camera/AudioSpectrumView;->mTypedArray:Landroid/content/res/TypedArray;

    iget p2, p0, Lcom/android/camera/AudioSpectrumView;->columnCount:I

    invoke-virtual {p1, v1, p2}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result p1

    iput p1, p0, Lcom/android/camera/AudioSpectrumView;->columnCount:I

    .line 60
    iget-object p1, p0, Lcom/android/camera/AudioSpectrumView;->mTypedArray:Landroid/content/res/TypedArray;

    iget-boolean p2, p0, Lcom/android/camera/AudioSpectrumView;->isShowBlock:Z

    invoke-virtual {p1, v2, p2}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result p1

    iput-boolean p1, p0, Lcom/android/camera/AudioSpectrumView;->isShowBlock:Z

    .line 61
    iget-object p1, p0, Lcom/android/camera/AudioSpectrumView;->mTypedArray:Landroid/content/res/TypedArray;

    iget p2, p0, Lcom/android/camera/AudioSpectrumView;->timeInterval:I

    const/4 v0, 0x5

    invoke-virtual {p1, v0, p2}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result p1

    iput p1, p0, Lcom/android/camera/AudioSpectrumView;->timeInterval:I
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    .line 64
    iget-object p0, p0, Lcom/android/camera/AudioSpectrumView;->mTypedArray:Landroid/content/res/TypedArray;

    invoke-virtual {p0}, Landroid/content/res/TypedArray;->recycle()V

    .line 65
    throw p1

    .line 64
    :catch_0
    :goto_0
    iget-object p1, p0, Lcom/android/camera/AudioSpectrumView;->mTypedArray:Landroid/content/res/TypedArray;

    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    .line 66
    invoke-virtual {p0}, Landroid/view/SurfaceView;->getHolder()Landroid/view/SurfaceHolder;

    move-result-object p1

    iput-object p1, p0, Lcom/android/camera/AudioSpectrumView;->mHolder:Landroid/view/SurfaceHolder;

    .line 67
    invoke-interface {p1, p0}, Landroid/view/SurfaceHolder;->addCallback(Landroid/view/SurfaceHolder$Callback;)V

    .line 69
    invoke-virtual {p0, v2}, Landroid/view/SurfaceView;->setZOrderOnTop(Z)V

    .line 70
    iget-object p0, p0, Lcom/android/camera/AudioSpectrumView;->mHolder:Landroid/view/SurfaceHolder;

    const/4 p1, -0x3

    invoke-interface {p0, p1}, Landroid/view/SurfaceHolder;->setFormat(I)V

    return-void
.end method

.method static synthetic access$000(Lcom/android/camera/AudioSpectrumView;)Z
    .locals 0

    .line 19
    iget-boolean p0, p0, Lcom/android/camera/AudioSpectrumView;->isStop:Z

    return p0
.end method

.method static synthetic access$100(Lcom/android/camera/AudioSpectrumView;)Z
    .locals 0

    .line 19
    iget-boolean p0, p0, Lcom/android/camera/AudioSpectrumView;->canDraw:Z

    return p0
.end method

.method static synthetic access$200(Lcom/android/camera/AudioSpectrumView;)I
    .locals 0

    .line 19
    iget p0, p0, Lcom/android/camera/AudioSpectrumView;->timeInterval:I

    return p0
.end method

.method static synthetic access$300(Lcom/android/camera/AudioSpectrumView;)V
    .locals 0

    .line 19
    invoke-direct {p0}, Lcom/android/camera/AudioSpectrumView;->initRectSpec()V

    return-void
.end method

.method static synthetic access$400(Lcom/android/camera/AudioSpectrumView;)V
    .locals 0

    .line 19
    invoke-direct {p0}, Lcom/android/camera/AudioSpectrumView;->draw()V

    return-void
.end method

.method private draw()V
    .locals 5

    .line 142
    :try_start_0
    iget-object v0, p0, Lcom/android/camera/AudioSpectrumView;->mHolder:Landroid/view/SurfaceHolder;

    invoke-interface {v0}, Landroid/view/SurfaceHolder;->lockCanvas()Landroid/graphics/Canvas;

    move-result-object v0

    iput-object v0, p0, Lcom/android/camera/AudioSpectrumView;->mCanvas:Landroid/graphics/Canvas;

    if-eqz v0, :cond_2

    .line 144
    iget-object v0, p0, Lcom/android/camera/AudioSpectrumView;->mHolder:Landroid/view/SurfaceHolder;

    monitor-enter v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 146
    :try_start_1
    iget-object v1, p0, Lcom/android/camera/AudioSpectrumView;->mCanvas:Landroid/graphics/Canvas;

    sget-object v2, Landroid/graphics/PorterDuff$Mode;->CLEAR:Landroid/graphics/PorterDuff$Mode;

    const/4 v3, 0x0

    invoke-virtual {v1, v3, v2}, Landroid/graphics/Canvas;->drawColor(ILandroid/graphics/PorterDuff$Mode;)V

    .line 147
    iget-object v1, p0, Lcom/android/camera/AudioSpectrumView;->mCanvas:Landroid/graphics/Canvas;

    iget v2, p0, Lcom/android/camera/AudioSpectrumView;->bgColor:I

    invoke-virtual {v1, v2}, Landroid/graphics/Canvas;->drawColor(I)V

    .line 148
    :goto_0
    iget v1, p0, Lcom/android/camera/AudioSpectrumView;->columnCount:I

    if-ge v3, v1, :cond_1

    .line 149
    iget-object v1, p0, Lcom/android/camera/AudioSpectrumView;->mCanvas:Landroid/graphics/Canvas;

    iget-object v2, p0, Lcom/android/camera/AudioSpectrumView;->rect_spec:[Landroid/graphics/Rect;

    aget-object v2, v2, v3

    iget-object v4, p0, Lcom/android/camera/AudioSpectrumView;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v4}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/Rect;Landroid/graphics/Paint;)V

    .line 150
    iget-boolean v1, p0, Lcom/android/camera/AudioSpectrumView;->isShowBlock:Z

    if-eqz v1, :cond_0

    .line 151
    iget-object v1, p0, Lcom/android/camera/AudioSpectrumView;->mCanvas:Landroid/graphics/Canvas;

    iget-object v2, p0, Lcom/android/camera/AudioSpectrumView;->rect_block:[Landroid/graphics/Rect;

    aget-object v2, v2, v3

    iget-object v4, p0, Lcom/android/camera/AudioSpectrumView;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v4}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/Rect;Landroid/graphics/Paint;)V

    :cond_0
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 154
    :cond_1
    monitor-exit v0

    goto :goto_1

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :try_start_2
    throw v1
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 160
    :cond_2
    :goto_1
    iget-object v0, p0, Lcom/android/camera/AudioSpectrumView;->mCanvas:Landroid/graphics/Canvas;

    if-eqz v0, :cond_3

    goto :goto_2

    :catchall_1
    move-exception v0

    goto :goto_3

    :catch_0
    move-exception v0

    .line 158
    :try_start_3
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 160
    iget-object v0, p0, Lcom/android/camera/AudioSpectrumView;->mCanvas:Landroid/graphics/Canvas;

    if-eqz v0, :cond_3

    .line 161
    :goto_2
    iget-object p0, p0, Lcom/android/camera/AudioSpectrumView;->mHolder:Landroid/view/SurfaceHolder;

    invoke-interface {p0, v0}, Landroid/view/SurfaceHolder;->unlockCanvasAndPost(Landroid/graphics/Canvas;)V

    :cond_3
    return-void

    .line 160
    :goto_3
    iget-object v1, p0, Lcom/android/camera/AudioSpectrumView;->mCanvas:Landroid/graphics/Canvas;

    if-eqz v1, :cond_4

    .line 161
    iget-object p0, p0, Lcom/android/camera/AudioSpectrumView;->mHolder:Landroid/view/SurfaceHolder;

    invoke-interface {p0, v1}, Landroid/view/SurfaceHolder;->unlockCanvasAndPost(Landroid/graphics/Canvas;)V

    .line 163
    :cond_4
    throw v0
.end method

.method private initLoop()V
    .locals 2

    .line 99
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/android/camera/AudioSpectrumView$1;

    invoke-direct {v1, p0}, Lcom/android/camera/AudioSpectrumView$1;-><init>(Lcom/android/camera/AudioSpectrumView;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    iput-object v0, p0, Lcom/android/camera/AudioSpectrumView;->mThread:Ljava/lang/Thread;

    .line 123
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method private initPoint()V
    .locals 3

    .line 167
    iget v0, p0, Lcom/android/camera/AudioSpectrumView;->columnCount:I

    new-array v1, v0, [I

    iput-object v1, p0, Lcom/android/camera/AudioSpectrumView;->point_X:[I

    .line 168
    new-array v1, v0, [I

    iput-object v1, p0, Lcom/android/camera/AudioSpectrumView;->point_Y:[I

    .line 169
    new-array v1, v0, [I

    iput-object v1, p0, Lcom/android/camera/AudioSpectrumView;->point_x:[I

    .line 170
    new-array v1, v0, [I

    iput-object v1, p0, Lcom/android/camera/AudioSpectrumView;->point_y:[I

    .line 171
    new-array v1, v0, [Landroid/graphics/Rect;

    iput-object v1, p0, Lcom/android/camera/AudioSpectrumView;->rect_spec:[Landroid/graphics/Rect;

    .line 172
    new-array v0, v0, [Landroid/graphics/Rect;

    iput-object v0, p0, Lcom/android/camera/AudioSpectrumView;->rect_block:[Landroid/graphics/Rect;

    .line 173
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/android/camera/AudioSpectrumView;->mPaint:Landroid/graphics/Paint;

    .line 174
    iget v2, p0, Lcom/android/camera/AudioSpectrumView;->specColor:I

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 175
    iget-object v0, p0, Lcom/android/camera/AudioSpectrumView;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setDither(Z)V

    .line 176
    iget-object p0, p0, Lcom/android/camera/AudioSpectrumView;->mPaint:Landroid/graphics/Paint;

    sget-object v0, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {p0, v0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    return-void
.end method

.method private initRectBlock()V
    .locals 9

    const/4 v0, 0x0

    .line 191
    :goto_0
    iget v1, p0, Lcom/android/camera/AudioSpectrumView;->columnCount:I

    if-ge v0, v1, :cond_2

    .line 192
    iget-object v1, p0, Lcom/android/camera/AudioSpectrumView;->point_x:[I

    iget-object v2, p0, Lcom/android/camera/AudioSpectrumView;->point_X:[I

    aget v2, v2, v0

    aput v2, v1, v0

    .line 194
    iget-object v1, p0, Lcom/android/camera/AudioSpectrumView;->point_y:[I

    aget v2, v1, v0

    iget-object v3, p0, Lcom/android/camera/AudioSpectrumView;->point_Y:[I

    aget v3, v3, v0

    iget v4, p0, Lcom/android/camera/AudioSpectrumView;->rectBlockH:I

    sub-int v5, v3, v4

    if-le v2, v5, :cond_0

    sub-int/2addr v2, v4

    .line 195
    aput v2, v1, v0

    goto :goto_1

    :cond_0
    sub-int v5, v3, v4

    if-ge v2, v5, :cond_1

    add-int/2addr v3, v4

    .line 197
    aput v3, v1, v0

    goto :goto_1

    .line 199
    :cond_1
    aput v3, v1, v0

    .line 201
    :goto_1
    iget-object v1, p0, Lcom/android/camera/AudioSpectrumView;->rect_block:[Landroid/graphics/Rect;

    new-instance v2, Landroid/graphics/Rect;

    iget-object v3, p0, Lcom/android/camera/AudioSpectrumView;->point_x:[I

    aget v3, v3, v0

    iget v4, p0, Lcom/android/camera/AudioSpectrumView;->SpecW:I

    div-int/lit8 v5, v4, 0x2

    sub-int v5, v3, v5

    iget v6, p0, Lcom/android/camera/AudioSpectrumView;->H:I

    iget-object v7, p0, Lcom/android/camera/AudioSpectrumView;->point_y:[I

    aget v7, v7, v0

    sub-int v8, v6, v7

    div-int/lit8 v4, v4, 0x2

    add-int/2addr v3, v4

    sub-int/2addr v6, v7

    iget v4, p0, Lcom/android/camera/AudioSpectrumView;->rectBlockH:I

    add-int/2addr v6, v4

    invoke-direct {v2, v5, v8, v3, v6}, Landroid/graphics/Rect;-><init>(IIII)V

    aput-object v2, v1, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_2
    return-void
.end method

.method private initRectSpec()V
    .locals 9

    const/4 v0, 0x0

    .line 180
    :goto_0
    iget v1, p0, Lcom/android/camera/AudioSpectrumView;->columnCount:I

    if-ge v0, v1, :cond_0

    .line 181
    iget-object v1, p0, Lcom/android/camera/AudioSpectrumView;->point_X:[I

    iget v2, p0, Lcom/android/camera/AudioSpectrumView;->columnW:I

    add-int/lit8 v3, v0, 0x1

    mul-int/2addr v2, v3

    aput v2, v1, v0

    .line 182
    iget-object v1, p0, Lcom/android/camera/AudioSpectrumView;->point_Y:[I

    iget-object v2, p0, Lcom/android/camera/AudioSpectrumView;->mRandom:Ljava/util/Random;

    const/16 v4, 0x14

    invoke-virtual {v2, v4}, Ljava/util/Random;->nextInt(I)I

    move-result v2

    add-int/lit8 v2, v2, 0xf

    aput v2, v1, v0

    .line 183
    iget-object v1, p0, Lcom/android/camera/AudioSpectrumView;->rect_spec:[Landroid/graphics/Rect;

    new-instance v2, Landroid/graphics/Rect;

    iget-object v4, p0, Lcom/android/camera/AudioSpectrumView;->point_X:[I

    aget v4, v4, v0

    iget v5, p0, Lcom/android/camera/AudioSpectrumView;->SpecW:I

    div-int/lit8 v6, v5, 0x2

    sub-int v6, v4, v6

    iget v7, p0, Lcom/android/camera/AudioSpectrumView;->H:I

    iget-object v8, p0, Lcom/android/camera/AudioSpectrumView;->point_Y:[I

    aget v8, v8, v0

    sub-int v8, v7, v8

    div-int/lit8 v5, v5, 0x2

    add-int/2addr v4, v5

    invoke-direct {v2, v6, v8, v4, v7}, Landroid/graphics/Rect;-><init>(IIII)V

    aput-object v2, v1, v0

    move v0, v3

    goto :goto_0

    .line 185
    :cond_0
    iget-boolean v0, p0, Lcom/android/camera/AudioSpectrumView;->isShowBlock:Z

    if-eqz v0, :cond_1

    .line 186
    invoke-direct {p0}, Lcom/android/camera/AudioSpectrumView;->initRectBlock()V

    :cond_1
    return-void
.end method


# virtual methods
.method public getInterval()I
    .locals 0

    .line 222
    iget p0, p0, Lcom/android/camera/AudioSpectrumView;->timeInterval:I

    return p0
.end method

.method public isCanDraw()Z
    .locals 0

    .line 206
    iget-boolean p0, p0, Lcom/android/camera/AudioSpectrumView;->canDraw:Z

    return p0
.end method

.method public isShowBlock()Z
    .locals 0

    .line 214
    iget-boolean p0, p0, Lcom/android/camera/AudioSpectrumView;->isShowBlock:Z

    return p0
.end method

.method protected onDetachedFromWindow()V
    .locals 1

    .line 231
    iget-object v0, p0, Lcom/android/camera/AudioSpectrumView;->mThread:Ljava/lang/Thread;

    if-eqz v0, :cond_0

    .line 232
    invoke-virtual {p0}, Lcom/android/camera/AudioSpectrumView;->stopLoop()V

    .line 234
    :cond_0
    invoke-super {p0}, Landroid/view/SurfaceView;->onDetachedFromWindow()V

    return-void
.end method

.method public setCanDraw(Z)V
    .locals 0

    .line 210
    iput-boolean p1, p0, Lcom/android/camera/AudioSpectrumView;->canDraw:Z

    return-void
.end method

.method public setInterval(I)V
    .locals 0

    .line 226
    iput p1, p0, Lcom/android/camera/AudioSpectrumView;->timeInterval:I

    return-void
.end method

.method public setShowBlock(Z)V
    .locals 0

    .line 218
    iput-boolean p1, p0, Lcom/android/camera/AudioSpectrumView;->isShowBlock:Z

    return-void
.end method

.method public startLoop()V
    .locals 1

    const/4 v0, 0x0

    .line 127
    iput-boolean v0, p0, Lcom/android/camera/AudioSpectrumView;->isStop:Z

    .line 128
    invoke-direct {p0}, Lcom/android/camera/AudioSpectrumView;->initPoint()V

    .line 129
    invoke-direct {p0}, Lcom/android/camera/AudioSpectrumView;->initLoop()V

    return-void
.end method

.method public stopLoop()V
    .locals 1

    .line 134
    iget-object v0, p0, Lcom/android/camera/AudioSpectrumView;->mThread:Ljava/lang/Thread;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/lang/Thread;->isAlive()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    .line 135
    iput-boolean v0, p0, Lcom/android/camera/AudioSpectrumView;->isStop:Z

    :cond_0
    return-void
.end method

.method public surfaceChanged(Landroid/view/SurfaceHolder;III)V
    .locals 0

    .line 81
    iput p3, p0, Lcom/android/camera/AudioSpectrumView;->W:I

    .line 82
    iput p4, p0, Lcom/android/camera/AudioSpectrumView;->H:I

    .line 83
    iget p1, p0, Lcom/android/camera/AudioSpectrumView;->columnCount:I

    add-int/lit8 p1, p1, 0x1

    div-int/2addr p3, p1

    iput p3, p0, Lcom/android/camera/AudioSpectrumView;->columnW:I

    .line 85
    iget p1, p0, Lcom/android/camera/AudioSpectrumView;->SpecW:I

    if-gt p3, p1, :cond_0

    add-int/lit8 p3, p3, -0xa

    .line 86
    iput p3, p0, Lcom/android/camera/AudioSpectrumView;->SpecW:I

    .line 88
    :cond_0
    invoke-direct {p0}, Lcom/android/camera/AudioSpectrumView;->initPoint()V

    .line 89
    invoke-direct {p0}, Lcom/android/camera/AudioSpectrumView;->initLoop()V

    return-void
.end method

.method public surfaceCreated(Landroid/view/SurfaceHolder;)V
    .locals 0

    const/4 p1, 0x1

    .line 75
    iput-boolean p1, p0, Lcom/android/camera/AudioSpectrumView;->canDraw:Z

    .line 76
    invoke-direct {p0}, Lcom/android/camera/AudioSpectrumView;->initLoop()V

    return-void
.end method

.method public surfaceDestroyed(Landroid/view/SurfaceHolder;)V
    .locals 0

    const/4 p1, 0x0

    .line 94
    iput-boolean p1, p0, Lcom/android/camera/AudioSpectrumView;->canDraw:Z

    return-void
.end method
