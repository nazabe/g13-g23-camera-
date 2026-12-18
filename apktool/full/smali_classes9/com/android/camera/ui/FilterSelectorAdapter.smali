.class public Lcom/android/camera/ui/FilterSelectorAdapter;
.super Landroidx/recyclerview/widget/RecyclerView$Adapter;
.source "FilterSelectorAdapter.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/camera/ui/FilterSelectorAdapter$OnItemClickListener;,
        Lcom/android/camera/ui/FilterSelectorAdapter$ViewHolder;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "FilterSelectorAdapter"


# instance fields
.field private hasTouchEvent:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private mByteData:[B

.field private mContext:Landroid/content/Context;

.field private mEffectRenderCore:Lcom/meicam/effect/sdk/NvsEffectRenderCore;

.field private mEffectRenderInit:Z

.field private mList:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/android/camera/ui/FilterSelectorItem;",
            ">;"
        }
    .end annotation
.end field

.field private mOnItemClickListener:Lcom/android/camera/ui/FilterSelectorAdapter$OnItemClickListener;

.field private mPreviewHeight:I

.field private mPreviewWidth:I

.field private mSelected:I

.field private mThumbnail:Landroid/graphics/Bitmap;

.field private mUpdateListener:Lcom/android/camera/ui/FilterSelectorView$OnUpdateListener;


# direct methods
.method public constructor <init>(Landroid/content/Context;Ljava/util/ArrayList;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/util/ArrayList<",
            "Lcom/android/camera/ui/FilterSelectorItem;",
            ">;)V"
        }
    .end annotation

    .line 45
    invoke-direct {p0}, Landroidx/recyclerview/widget/RecyclerView$Adapter;-><init>()V

    const/4 v0, 0x0

    .line 35
    iput v0, p0, Lcom/android/camera/ui/FilterSelectorAdapter;->mSelected:I

    const/4 v1, 0x0

    .line 36
    iput-object v1, p0, Lcom/android/camera/ui/FilterSelectorAdapter;->mByteData:[B

    .line 37
    iput-object v1, p0, Lcom/android/camera/ui/FilterSelectorAdapter;->mThumbnail:Landroid/graphics/Bitmap;

    const/16 v1, 0xc0

    .line 38
    iput v1, p0, Lcom/android/camera/ui/FilterSelectorAdapter;->mPreviewWidth:I

    .line 39
    iput v1, p0, Lcom/android/camera/ui/FilterSelectorAdapter;->mPreviewHeight:I

    .line 42
    iput-boolean v0, p0, Lcom/android/camera/ui/FilterSelectorAdapter;->mEffectRenderInit:Z

    .line 43
    new-instance v1, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {v1, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    iput-object v1, p0, Lcom/android/camera/ui/FilterSelectorAdapter;->hasTouchEvent:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 46
    iput-object p1, p0, Lcom/android/camera/ui/FilterSelectorAdapter;->mContext:Landroid/content/Context;

    .line 47
    iput-object p2, p0, Lcom/android/camera/ui/FilterSelectorAdapter;->mList:Ljava/util/ArrayList;

    return-void
.end method

.method static synthetic access$000(Lcom/android/camera/ui/FilterSelectorAdapter;)Lcom/android/camera/ui/FilterSelectorAdapter$OnItemClickListener;
    .locals 0

    .line 30
    iget-object p0, p0, Lcom/android/camera/ui/FilterSelectorAdapter;->mOnItemClickListener:Lcom/android/camera/ui/FilterSelectorAdapter$OnItemClickListener;

    return-object p0
.end method

.method static synthetic access$100(Lcom/android/camera/ui/FilterSelectorAdapter;)Ljava/util/concurrent/atomic/AtomicBoolean;
    .locals 0

    .line 30
    iget-object p0, p0, Lcom/android/camera/ui/FilterSelectorAdapter;->hasTouchEvent:Ljava/util/concurrent/atomic/AtomicBoolean;

    return-object p0
.end method


# virtual methods
.method public getItemCount()I
    .locals 0

    .line 63
    iget-object p0, p0, Lcom/android/camera/ui/FilterSelectorAdapter;->mList:Ljava/util/ArrayList;

    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    move-result p0

    return p0
.end method

.method public getItemId(I)J
    .locals 0

    .line 57
    invoke-super {p0, p1}, Landroidx/recyclerview/widget/RecyclerView$Adapter;->getItemId(I)J

    move-result-wide p0

    return-wide p0
.end method

.method public getItemViewType(I)I
    .locals 0

    .line 52
    invoke-super {p0, p1}, Landroidx/recyclerview/widget/RecyclerView$Adapter;->getItemViewType(I)I

    move-result p0

    return p0
.end method

.method public getThumbNail()Landroid/graphics/Bitmap;
    .locals 0

    .line 217
    iget-object p0, p0, Lcom/android/camera/ui/FilterSelectorAdapter;->mThumbnail:Landroid/graphics/Bitmap;

    return-object p0
.end method

.method public onBindViewHolder(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;I)V
    .locals 13
    .param p1    # Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param

    .line 76
    move-object v0, p1

    check-cast v0, Lcom/android/camera/ui/FilterSelectorAdapter$ViewHolder;

    const/4 v1, 0x2

    if-lt p2, v1, :cond_4

    .line 82
    iget-object v2, p0, Lcom/android/camera/ui/FilterSelectorAdapter;->mList:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    add-int/lit8 v2, v2, -0x3

    if-le p2, v2, :cond_0

    goto/16 :goto_0

    .line 89
    :cond_0
    iget-object v2, p0, Lcom/android/camera/ui/FilterSelectorAdapter;->mUpdateListener:Lcom/android/camera/ui/FilterSelectorView$OnUpdateListener;

    add-int/lit8 v3, p2, -0x3

    iget-object v4, v0, Lcom/android/camera/ui/FilterSelectorAdapter$ViewHolder;->imageView:Landroid/widget/ImageView;

    invoke-interface {v2, v3, v4}, Lcom/android/camera/ui/FilterSelectorView$OnUpdateListener;->onUpdate(ILandroid/view/View;)V

    .line 90
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "[MEISHE_FILTER_SMALL]_onBindViewHolder mByteData = "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/android/camera/ui/FilterSelectorAdapter;->mByteData:[B

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v3, "   position = "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, "  effect = "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/android/camera/ui/FilterSelectorAdapter;->mList:Ljava/util/ArrayList;

    invoke-virtual {v3, p2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/camera/ui/FilterSelectorItem;

    iget-object v3, v3, Lcom/android/camera/ui/FilterSelectorItem;->filterNvsEffect:Lcom/meicam/effect/sdk/NvsEffect;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v3, "   mEffectRenderCore = "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/android/camera/ui/FilterSelectorAdapter;->mEffectRenderCore:Lcom/meicam/effect/sdk/NvsEffectRenderCore;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "FilterSelectorAdapter"

    invoke-static {v3, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 91
    iget-object v2, p0, Lcom/android/camera/ui/FilterSelectorAdapter;->mByteData:[B

    if-eqz v2, :cond_5

    .line 92
    invoke-static {v2}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object v2

    .line 93
    new-instance v6, Lcom/meicam/effect/sdk/NvsVideoFrameInfo;

    invoke-direct {v6}, Lcom/meicam/effect/sdk/NvsVideoFrameInfo;-><init>()V

    .line 94
    iget v3, p0, Lcom/android/camera/ui/FilterSelectorAdapter;->mPreviewWidth:I

    iput v3, v6, Lcom/meicam/effect/sdk/NvsVideoFrameInfo;->frameWidth:I

    .line 95
    iget v3, p0, Lcom/android/camera/ui/FilterSelectorAdapter;->mPreviewHeight:I

    iput v3, v6, Lcom/meicam/effect/sdk/NvsVideoFrameInfo;->frameHeight:I

    .line 96
    iput v1, v6, Lcom/meicam/effect/sdk/NvsVideoFrameInfo;->pixelFormat:I

    .line 97
    iget-object v3, p0, Lcom/android/camera/ui/FilterSelectorAdapter;->mEffectRenderCore:Lcom/meicam/effect/sdk/NvsEffectRenderCore;

    if-eqz v3, :cond_3

    iget-object v3, p0, Lcom/android/camera/ui/FilterSelectorAdapter;->mList:Ljava/util/ArrayList;

    invoke-virtual {v3, p2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/camera/ui/FilterSelectorItem;

    iget-object v3, v3, Lcom/android/camera/ui/FilterSelectorItem;->filterNvsEffect:Lcom/meicam/effect/sdk/NvsEffect;

    if-eqz v3, :cond_3

    .line 98
    iget-boolean v3, p0, Lcom/android/camera/ui/FilterSelectorAdapter;->mEffectRenderInit:Z

    if-nez v3, :cond_1

    .line 99
    iget-object v3, p0, Lcom/android/camera/ui/FilterSelectorAdapter;->mEffectRenderCore:Lcom/meicam/effect/sdk/NvsEffectRenderCore;

    invoke-virtual {v3, v1}, Lcom/meicam/effect/sdk/NvsEffectRenderCore;->initialize(I)Z

    move-result v3

    iput-boolean v3, p0, Lcom/android/camera/ui/FilterSelectorAdapter;->mEffectRenderInit:Z

    .line 101
    :cond_1
    iget-object v3, p0, Lcom/android/camera/ui/FilterSelectorAdapter;->mEffectRenderCore:Lcom/meicam/effect/sdk/NvsEffectRenderCore;

    iget-object v4, p0, Lcom/android/camera/ui/FilterSelectorAdapter;->mList:Ljava/util/ArrayList;

    invoke-virtual {v4, p2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/android/camera/ui/FilterSelectorItem;

    iget-object v4, v4, Lcom/android/camera/ui/FilterSelectorItem;->filterNvsEffect:Lcom/meicam/effect/sdk/NvsEffect;

    iget-object v5, p0, Lcom/android/camera/ui/FilterSelectorAdapter;->mByteData:[B

    const/16 v7, 0x5a

    const/4 v8, 0x2

    const/4 v9, 0x0

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v10

    const/4 v12, 0x0

    invoke-virtual/range {v3 .. v12}, Lcom/meicam/effect/sdk/NvsEffectRenderCore;->renderEffect(Lcom/meicam/effect/sdk/NvsEffect;[BLcom/meicam/effect/sdk/NvsVideoFrameInfo;IIZJI)Ljava/nio/ByteBuffer;

    move-result-object v3

    if-eqz v3, :cond_2

    .line 104
    iget v2, p0, Lcom/android/camera/ui/FilterSelectorAdapter;->mPreviewWidth:I

    iget v4, p0, Lcom/android/camera/ui/FilterSelectorAdapter;->mPreviewHeight:I

    sget-object v5, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v2, v4, v5}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v2

    .line 105
    invoke-virtual {v2, v3}, Landroid/graphics/Bitmap;->copyPixelsFromBuffer(Ljava/nio/Buffer;)V

    .line 106
    iget-object v3, v0, Lcom/android/camera/ui/FilterSelectorAdapter$ViewHolder;->imageView:Landroid/widget/ImageView;

    invoke-virtual {v3, v2}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 107
    iget v3, p0, Lcom/android/camera/ui/FilterSelectorAdapter;->mSelected:I

    if-ne p2, v3, :cond_5

    .line 108
    iput-object v2, p0, Lcom/android/camera/ui/FilterSelectorAdapter;->mThumbnail:Landroid/graphics/Bitmap;

    goto :goto_1

    .line 111
    :cond_2
    iget v3, p0, Lcom/android/camera/ui/FilterSelectorAdapter;->mPreviewWidth:I

    iget v4, p0, Lcom/android/camera/ui/FilterSelectorAdapter;->mPreviewHeight:I

    sget-object v5, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v3, v4, v5}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v3

    .line 112
    invoke-virtual {v3, v2}, Landroid/graphics/Bitmap;->copyPixelsFromBuffer(Ljava/nio/Buffer;)V

    .line 113
    iget-object v2, v0, Lcom/android/camera/ui/FilterSelectorAdapter$ViewHolder;->imageView:Landroid/widget/ImageView;

    invoke-virtual {v2, v3}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 114
    iget v2, p0, Lcom/android/camera/ui/FilterSelectorAdapter;->mSelected:I

    if-ne p2, v2, :cond_5

    .line 115
    iput-object v3, p0, Lcom/android/camera/ui/FilterSelectorAdapter;->mThumbnail:Landroid/graphics/Bitmap;

    goto :goto_1

    .line 120
    :cond_3
    iget v3, p0, Lcom/android/camera/ui/FilterSelectorAdapter;->mPreviewWidth:I

    iget v4, p0, Lcom/android/camera/ui/FilterSelectorAdapter;->mPreviewHeight:I

    sget-object v5, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v3, v4, v5}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v3

    .line 121
    invoke-virtual {v3, v2}, Landroid/graphics/Bitmap;->copyPixelsFromBuffer(Ljava/nio/Buffer;)V

    .line 122
    iget-object v2, v0, Lcom/android/camera/ui/FilterSelectorAdapter$ViewHolder;->imageView:Landroid/widget/ImageView;

    invoke-virtual {v2, v3}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 123
    iget v2, p0, Lcom/android/camera/ui/FilterSelectorAdapter;->mSelected:I

    if-ne p2, v2, :cond_5

    .line 124
    iput-object v3, p0, Lcom/android/camera/ui/FilterSelectorAdapter;->mThumbnail:Landroid/graphics/Bitmap;

    goto :goto_1

    :cond_4
    :goto_0
    const/16 v2, 0x10

    new-array v2, v2, [B

    .line 84
    invoke-static {v2}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object v2

    .line 85
    sget-object v3, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v1, v1, v3}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v3

    .line 86
    invoke-virtual {v3, v2}, Landroid/graphics/Bitmap;->copyPixelsFromBuffer(Ljava/nio/Buffer;)V

    .line 87
    iget-object v2, v0, Lcom/android/camera/ui/FilterSelectorAdapter$ViewHolder;->imageView:Landroid/widget/ImageView;

    invoke-virtual {v2, v3}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 130
    :cond_5
    :goto_1
    iget v2, p0, Lcom/android/camera/ui/FilterSelectorAdapter;->mSelected:I

    if-ne p2, v2, :cond_6

    .line 131
    iget-object v0, v0, Lcom/android/camera/ui/FilterSelectorAdapter$ViewHolder;->imageView:Landroid/widget/ImageView;

    iget-object v2, p0, Lcom/android/camera/ui/FilterSelectorAdapter;->mContext:Landroid/content/Context;

    const v3, 0x7f080523

    invoke-virtual {v2, v3}, Landroid/content/Context;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/ImageView;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    goto :goto_2

    .line 133
    :cond_6
    iget-object v0, v0, Lcom/android/camera/ui/FilterSelectorAdapter$ViewHolder;->imageView:Landroid/widget/ImageView;

    iget-object v2, p0, Lcom/android/camera/ui/FilterSelectorAdapter;->mContext:Landroid/content/Context;

    const v3, 0x7f08057d

    invoke-virtual {v2, v3}, Landroid/content/Context;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/ImageView;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 135
    :goto_2
    iget-object v0, p1, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->itemView:Landroid/view/View;

    new-instance v2, Lcom/android/camera/ui/FilterSelectorAdapter$1;

    invoke-direct {v2, p0, p2}, Lcom/android/camera/ui/FilterSelectorAdapter$1;-><init>(Lcom/android/camera/ui/FilterSelectorAdapter;I)V

    invoke-virtual {v0, v2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    if-lt p2, v1, :cond_7

    .line 141
    iget-object v0, p0, Lcom/android/camera/ui/FilterSelectorAdapter;->mList:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x3

    if-gt p2, v0, :cond_7

    .line 142
    iget-object p1, p1, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->itemView:Landroid/view/View;

    new-instance p2, Lcom/android/camera/ui/FilterSelectorAdapter$2;

    invoke-direct {p2, p0}, Lcom/android/camera/ui/FilterSelectorAdapter$2;-><init>(Lcom/android/camera/ui/FilterSelectorAdapter;)V

    invoke-virtual {p1, p2}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    goto :goto_3

    .line 155
    :cond_7
    iget-object p1, p1, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->itemView:Landroid/view/View;

    new-instance p2, Lcom/android/camera/ui/FilterSelectorAdapter$3;

    invoke-direct {p2, p0}, Lcom/android/camera/ui/FilterSelectorAdapter$3;-><init>(Lcom/android/camera/ui/FilterSelectorAdapter;)V

    invoke-virtual {p1, p2}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    :goto_3
    return-void
.end method

.method public onCreateViewHolder(Landroid/view/ViewGroup;I)Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
    .locals 2
    .param p1    # Landroid/view/ViewGroup;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroidx/annotation/NonNull;
    .end annotation

    .line 69
    iget-object p2, p0, Lcom/android/camera/ui/FilterSelectorAdapter;->mContext:Landroid/content/Context;

    invoke-static {p2}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p2

    const v0, 0x7f0c0076

    const/4 v1, 0x0

    invoke-virtual {p2, v0, p1, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    .line 70
    new-instance p2, Lcom/android/camera/ui/FilterSelectorAdapter$ViewHolder;

    invoke-direct {p2, p0, p1}, Lcom/android/camera/ui/FilterSelectorAdapter$ViewHolder;-><init>(Lcom/android/camera/ui/FilterSelectorAdapter;Landroid/view/View;)V

    return-object p2
.end method

.method public setBitmap(Landroid/graphics/Bitmap;)V
    .locals 2

    .line 205
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getByteCount()I

    move-result v0

    .line 206
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    iput v1, p0, Lcom/android/camera/ui/FilterSelectorAdapter;->mPreviewWidth:I

    .line 207
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v1

    iput v1, p0, Lcom/android/camera/ui/FilterSelectorAdapter;->mPreviewHeight:I

    .line 209
    invoke-static {v0}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v0

    .line 210
    invoke-virtual {p1, v0}, Landroid/graphics/Bitmap;->copyPixelsToBuffer(Ljava/nio/Buffer;)V

    .line 211
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object p1

    iput-object p1, p0, Lcom/android/camera/ui/FilterSelectorAdapter;->mByteData:[B

    .line 212
    iget-object p1, p0, Lcom/android/camera/ui/FilterSelectorAdapter;->hasTouchEvent:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {p1}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result p1

    if-nez p1, :cond_0

    .line 213
    invoke-virtual {p0}, Landroidx/recyclerview/widget/RecyclerView$Adapter;->notifyDataSetChanged()V

    :cond_0
    return-void
.end method

.method public setData(Ljava/util/ArrayList;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Lcom/android/camera/ui/FilterSelectorItem;",
            ">;)V"
        }
    .end annotation

    .line 198
    iput-object p1, p0, Lcom/android/camera/ui/FilterSelectorAdapter;->mList:Ljava/util/ArrayList;

    return-void
.end method

.method public setOnItemClickListener(Lcom/android/camera/ui/FilterSelectorAdapter$OnItemClickListener;)V
    .locals 0

    .line 182
    iput-object p1, p0, Lcom/android/camera/ui/FilterSelectorAdapter;->mOnItemClickListener:Lcom/android/camera/ui/FilterSelectorAdapter$OnItemClickListener;

    return-void
.end method

.method public setOnUpdateListener(Lcom/android/camera/ui/FilterSelectorView$OnUpdateListener;)V
    .locals 0

    .line 186
    iput-object p1, p0, Lcom/android/camera/ui/FilterSelectorAdapter;->mUpdateListener:Lcom/android/camera/ui/FilterSelectorView$OnUpdateListener;

    return-void
.end method

.method public setRenderCore(Lcom/meicam/effect/sdk/NvsEffectRenderCore;)V
    .locals 0

    .line 201
    iput-object p1, p0, Lcom/android/camera/ui/FilterSelectorAdapter;->mEffectRenderCore:Lcom/meicam/effect/sdk/NvsEffectRenderCore;

    return-void
.end method

.method public setSelected(I)V
    .locals 1

    .line 190
    iget v0, p0, Lcom/android/camera/ui/FilterSelectorAdapter;->mSelected:I

    if-eq v0, p1, :cond_0

    .line 191
    iput p1, p0, Lcom/android/camera/ui/FilterSelectorAdapter;->mSelected:I

    .line 192
    iget-object p1, p0, Lcom/android/camera/ui/FilterSelectorAdapter;->hasTouchEvent:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 193
    invoke-virtual {p0}, Landroidx/recyclerview/widget/RecyclerView$Adapter;->notifyDataSetChanged()V

    :cond_0
    return-void
.end method
