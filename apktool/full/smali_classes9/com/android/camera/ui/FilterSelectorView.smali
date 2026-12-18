.class public Lcom/android/camera/ui/FilterSelectorView;
.super Landroid/widget/FrameLayout;
.source "FilterSelectorView.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/camera/ui/FilterSelectorView$OnSelectListener;,
        Lcom/android/camera/ui/FilterSelectorView$OnUpdateListener;
    }
.end annotation


# static fields
.field private static final ORIGIN_INDEX:I = 0x2


# instance fields
.field private clickEventHandling:Z

.field private mAnimationHide:Landroid/view/animation/AlphaAnimation;

.field private mAnimationShow:Landroid/view/animation/AlphaAnimation;

.field private mCloseView:Landroid/widget/ImageView;

.field private mContext:Landroid/content/Context;

.field private mData:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/android/camera/ui/FilterSelectorItem;",
            ">;"
        }
    .end annotation
.end field

.field private mDividerSize:I

.field private mEffectRenderCore:Lcom/meicam/effect/sdk/NvsEffectRenderCore;

.field private mFilterNameView:Landroid/widget/TextView;

.field private mItemSize:I

.field private mOldScrollState:I

.field private mOnSelectListener:Lcom/android/camera/ui/FilterSelectorView$OnSelectListener;

.field private mOriginView:Landroid/widget/ImageView;

.field private mRecyclerView:Landroidx/recyclerview/widget/RecyclerView;

.field private mRootView:Landroid/view/View;

.field private mSelectedIndex:I

.field private mSelectorAdapter:Lcom/android/camera/ui/FilterSelectorAdapter;

.field private mUnitSize:I


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 3

    .line 58
    invoke-direct {p0, p1, p2}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/4 p2, 0x0

    .line 38
    iput p2, p0, Lcom/android/camera/ui/FilterSelectorView;->mOldScrollState:I

    const/4 v0, 0x2

    .line 44
    iput v0, p0, Lcom/android/camera/ui/FilterSelectorView;->mSelectedIndex:I

    .line 46
    iput-boolean p2, p0, Lcom/android/camera/ui/FilterSelectorView;->clickEventHandling:Z

    .line 59
    iput-object p1, p0, Lcom/android/camera/ui/FilterSelectorView;->mContext:Landroid/content/Context;

    .line 60
    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p1

    const v0, 0x7f0c005b

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lcom/android/camera/ui/FilterSelectorView;->mRootView:Landroid/view/View;

    .line 61
    iget-object p1, p0, Lcom/android/camera/ui/FilterSelectorView;->mContext:Landroid/content/Context;

    const/16 v0, 0x5e

    invoke-direct {p0, p1, v0}, Lcom/android/camera/ui/FilterSelectorView;->dp2px(Landroid/content/Context;I)I

    move-result p1

    iput p1, p0, Lcom/android/camera/ui/FilterSelectorView;->mItemSize:I

    .line 62
    iget-object p1, p0, Lcom/android/camera/ui/FilterSelectorView;->mContext:Landroid/content/Context;

    const/4 v0, 0x4

    invoke-direct {p0, p1, v0}, Lcom/android/camera/ui/FilterSelectorView;->dp2px(Landroid/content/Context;I)I

    move-result p1

    iput p1, p0, Lcom/android/camera/ui/FilterSelectorView;->mDividerSize:I

    .line 63
    iget v0, p0, Lcom/android/camera/ui/FilterSelectorView;->mItemSize:I

    add-int/2addr v0, p1

    iput v0, p0, Lcom/android/camera/ui/FilterSelectorView;->mUnitSize:I

    .line 65
    iget-object p1, p0, Lcom/android/camera/ui/FilterSelectorView;->mRootView:Landroid/view/View;

    invoke-virtual {p0, p1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V

    .line 67
    iget-object p1, p0, Lcom/android/camera/ui/FilterSelectorView;->mRootView:Landroid/view/View;

    const v0, 0x7f090146

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/android/camera/ui/FilterSelectorView;->mFilterNameView:Landroid/widget/TextView;

    .line 68
    iget-object p1, p0, Lcom/android/camera/ui/FilterSelectorView;->mRootView:Landroid/view/View;

    const v0, 0x7f090274

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    iput-object p1, p0, Lcom/android/camera/ui/FilterSelectorView;->mOriginView:Landroid/widget/ImageView;

    .line 69
    iget-object p1, p0, Lcom/android/camera/ui/FilterSelectorView;->mRootView:Landroid/view/View;

    const v0, 0x7f0900be

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    iput-object p1, p0, Lcom/android/camera/ui/FilterSelectorView;->mCloseView:Landroid/widget/ImageView;

    .line 70
    iget-object p1, p0, Lcom/android/camera/ui/FilterSelectorView;->mRootView:Landroid/view/View;

    const v0, 0x7f0902f4

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroidx/recyclerview/widget/RecyclerView;

    iput-object p1, p0, Lcom/android/camera/ui/FilterSelectorView;->mRecyclerView:Landroidx/recyclerview/widget/RecyclerView;

    .line 72
    new-instance p1, Landroidx/recyclerview/widget/LinearLayoutManager;

    iget-object v0, p0, Lcom/android/camera/ui/FilterSelectorView;->mContext:Landroid/content/Context;

    invoke-direct {p1, v0, p2, p2}, Landroidx/recyclerview/widget/LinearLayoutManager;-><init>(Landroid/content/Context;IZ)V

    .line 74
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/android/camera/ui/FilterSelectorView;->mData:Ljava/util/ArrayList;

    .line 75
    new-instance v1, Lcom/android/camera/ui/FilterSelectorItem;

    invoke-direct {v1}, Lcom/android/camera/ui/FilterSelectorItem;-><init>()V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 76
    iget-object v0, p0, Lcom/android/camera/ui/FilterSelectorView;->mData:Ljava/util/ArrayList;

    new-instance v1, Lcom/android/camera/ui/FilterSelectorItem;

    invoke-direct {v1}, Lcom/android/camera/ui/FilterSelectorItem;-><init>()V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 80
    iget-object v0, p0, Lcom/android/camera/ui/FilterSelectorView;->mData:Ljava/util/ArrayList;

    new-instance v1, Lcom/android/camera/ui/FilterSelectorItem;

    invoke-direct {v1}, Lcom/android/camera/ui/FilterSelectorItem;-><init>()V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 81
    iget-object v0, p0, Lcom/android/camera/ui/FilterSelectorView;->mData:Ljava/util/ArrayList;

    new-instance v1, Lcom/android/camera/ui/FilterSelectorItem;

    invoke-direct {v1}, Lcom/android/camera/ui/FilterSelectorItem;-><init>()V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 83
    iget-object v0, p0, Lcom/android/camera/ui/FilterSelectorView;->mOriginView:Landroid/widget/ImageView;

    new-instance v1, Lcom/android/camera/ui/FilterSelectorView$1;

    invoke-direct {v1, p0}, Lcom/android/camera/ui/FilterSelectorView$1;-><init>(Lcom/android/camera/ui/FilterSelectorView;)V

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 90
    new-instance v0, Lcom/android/camera/ui/FilterSelectorAdapter;

    iget-object v1, p0, Lcom/android/camera/ui/FilterSelectorView;->mContext:Landroid/content/Context;

    iget-object v2, p0, Lcom/android/camera/ui/FilterSelectorView;->mData:Ljava/util/ArrayList;

    invoke-direct {v0, v1, v2}, Lcom/android/camera/ui/FilterSelectorAdapter;-><init>(Landroid/content/Context;Ljava/util/ArrayList;)V

    iput-object v0, p0, Lcom/android/camera/ui/FilterSelectorView;->mSelectorAdapter:Lcom/android/camera/ui/FilterSelectorAdapter;

    .line 91
    new-instance v1, Lcom/android/camera/ui/FilterSelectorView$2;

    invoke-direct {v1, p0}, Lcom/android/camera/ui/FilterSelectorView$2;-><init>(Lcom/android/camera/ui/FilterSelectorView;)V

    invoke-virtual {v0, v1}, Lcom/android/camera/ui/FilterSelectorAdapter;->setOnItemClickListener(Lcom/android/camera/ui/FilterSelectorAdapter$OnItemClickListener;)V

    .line 105
    iget-object v0, p0, Lcom/android/camera/ui/FilterSelectorView;->mRecyclerView:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {v0, p1}, Landroidx/recyclerview/widget/RecyclerView;->setLayoutManager(Landroidx/recyclerview/widget/RecyclerView$LayoutManager;)V

    .line 106
    iget-object v0, p0, Lcom/android/camera/ui/FilterSelectorView;->mRecyclerView:Landroidx/recyclerview/widget/RecyclerView;

    iget-object v1, p0, Lcom/android/camera/ui/FilterSelectorView;->mSelectorAdapter:Lcom/android/camera/ui/FilterSelectorAdapter;

    invoke-virtual {v0, v1}, Landroidx/recyclerview/widget/RecyclerView;->setAdapter(Landroidx/recyclerview/widget/RecyclerView$Adapter;)V

    .line 108
    iget-object v0, p0, Lcom/android/camera/ui/FilterSelectorView;->mSelectorAdapter:Lcom/android/camera/ui/FilterSelectorAdapter;

    iget v1, p0, Lcom/android/camera/ui/FilterSelectorView;->mSelectedIndex:I

    invoke-virtual {v0, v1}, Lcom/android/camera/ui/FilterSelectorAdapter;->setSelected(I)V

    .line 110
    iget-object v0, p0, Lcom/android/camera/ui/FilterSelectorView;->mRecyclerView:Landroidx/recyclerview/widget/RecyclerView;

    new-instance v1, Lcom/android/camera/ui/FilterSelectorView$3;

    invoke-direct {v1, p0, p1}, Lcom/android/camera/ui/FilterSelectorView$3;-><init>(Lcom/android/camera/ui/FilterSelectorView;Landroidx/recyclerview/widget/LinearLayoutManager;)V

    invoke-virtual {v0, v1}, Landroidx/recyclerview/widget/RecyclerView;->addOnScrollListener(Landroidx/recyclerview/widget/RecyclerView$OnScrollListener;)V

    .line 161
    new-instance p1, Landroidx/recyclerview/widget/DividerItemDecoration;

    iget-object v0, p0, Lcom/android/camera/ui/FilterSelectorView;->mContext:Landroid/content/Context;

    invoke-direct {p1, v0, p2}, Landroidx/recyclerview/widget/DividerItemDecoration;-><init>(Landroid/content/Context;I)V

    .line 162
    iget-object p2, p0, Lcom/android/camera/ui/FilterSelectorView;->mContext:Landroid/content/Context;

    const v0, 0x7f080504

    invoke-virtual {p2, v0}, Landroid/content/Context;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroidx/recyclerview/widget/DividerItemDecoration;->setDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 163
    iget-object p2, p0, Lcom/android/camera/ui/FilterSelectorView;->mRecyclerView:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {p2, p1}, Landroidx/recyclerview/widget/RecyclerView;->addItemDecoration(Landroidx/recyclerview/widget/RecyclerView$ItemDecoration;)V

    .line 165
    new-instance p1, Landroid/view/animation/AlphaAnimation;

    const/4 p2, 0x0

    const/high16 v0, 0x3f800000    # 1.0f

    invoke-direct {p1, p2, v0}, Landroid/view/animation/AlphaAnimation;-><init>(FF)V

    iput-object p1, p0, Lcom/android/camera/ui/FilterSelectorView;->mAnimationShow:Landroid/view/animation/AlphaAnimation;

    const-wide/16 v1, 0x0

    .line 166
    invoke-virtual {p1, v1, v2}, Landroid/view/animation/AlphaAnimation;->setDuration(J)V

    .line 168
    new-instance p1, Landroid/view/animation/AlphaAnimation;

    invoke-direct {p1, v0, p2}, Landroid/view/animation/AlphaAnimation;-><init>(FF)V

    iput-object p1, p0, Lcom/android/camera/ui/FilterSelectorView;->mAnimationHide:Landroid/view/animation/AlphaAnimation;

    .line 169
    invoke-virtual {p1, v1, v2}, Landroid/view/animation/AlphaAnimation;->setDuration(J)V

    return-void
.end method

.method static synthetic access$000(Lcom/android/camera/ui/FilterSelectorView;)V
    .locals 0

    .line 29
    invoke-direct {p0}, Lcom/android/camera/ui/FilterSelectorView;->scrollToOrigin()V

    return-void
.end method

.method static synthetic access$100(Lcom/android/camera/ui/FilterSelectorView;)Ljava/util/ArrayList;
    .locals 0

    .line 29
    iget-object p0, p0, Lcom/android/camera/ui/FilterSelectorView;->mData:Ljava/util/ArrayList;

    return-object p0
.end method

.method static synthetic access$1000(Lcom/android/camera/ui/FilterSelectorView;I)I
    .locals 0

    .line 29
    invoke-direct {p0, p1}, Lcom/android/camera/ui/FilterSelectorView;->getOffsetByIndex(I)I

    move-result p0

    return p0
.end method

.method static synthetic access$200(Lcom/android/camera/ui/FilterSelectorView;)I
    .locals 0

    .line 29
    iget p0, p0, Lcom/android/camera/ui/FilterSelectorView;->mUnitSize:I

    return p0
.end method

.method static synthetic access$300(Lcom/android/camera/ui/FilterSelectorView;)I
    .locals 0

    .line 29
    iget p0, p0, Lcom/android/camera/ui/FilterSelectorView;->mSelectedIndex:I

    return p0
.end method

.method static synthetic access$302(Lcom/android/camera/ui/FilterSelectorView;I)I
    .locals 0

    .line 29
    iput p1, p0, Lcom/android/camera/ui/FilterSelectorView;->mSelectedIndex:I

    return p1
.end method

.method static synthetic access$400(Lcom/android/camera/ui/FilterSelectorView;)Landroidx/recyclerview/widget/RecyclerView;
    .locals 0

    .line 29
    iget-object p0, p0, Lcom/android/camera/ui/FilterSelectorView;->mRecyclerView:Landroidx/recyclerview/widget/RecyclerView;

    return-object p0
.end method

.method static synthetic access$500(Lcom/android/camera/ui/FilterSelectorView;)Z
    .locals 0

    .line 29
    iget-boolean p0, p0, Lcom/android/camera/ui/FilterSelectorView;->clickEventHandling:Z

    return p0
.end method

.method static synthetic access$502(Lcom/android/camera/ui/FilterSelectorView;Z)Z
    .locals 0

    .line 29
    iput-boolean p1, p0, Lcom/android/camera/ui/FilterSelectorView;->clickEventHandling:Z

    return p1
.end method

.method static synthetic access$600(Lcom/android/camera/ui/FilterSelectorView;)Lcom/android/camera/ui/FilterSelectorAdapter;
    .locals 0

    .line 29
    iget-object p0, p0, Lcom/android/camera/ui/FilterSelectorView;->mSelectorAdapter:Lcom/android/camera/ui/FilterSelectorAdapter;

    return-object p0
.end method

.method static synthetic access$700(Lcom/android/camera/ui/FilterSelectorView;)Lcom/android/camera/ui/FilterSelectorView$OnSelectListener;
    .locals 0

    .line 29
    iget-object p0, p0, Lcom/android/camera/ui/FilterSelectorView;->mOnSelectListener:Lcom/android/camera/ui/FilterSelectorView$OnSelectListener;

    return-object p0
.end method

.method static synthetic access$800(Lcom/android/camera/ui/FilterSelectorView;)Landroid/widget/TextView;
    .locals 0

    .line 29
    iget-object p0, p0, Lcom/android/camera/ui/FilterSelectorView;->mFilterNameView:Landroid/widget/TextView;

    return-object p0
.end method

.method static synthetic access$900(Lcom/android/camera/ui/FilterSelectorView;)I
    .locals 0

    .line 29
    iget p0, p0, Lcom/android/camera/ui/FilterSelectorView;->mOldScrollState:I

    return p0
.end method

.method static synthetic access$902(Lcom/android/camera/ui/FilterSelectorView;I)I
    .locals 0

    .line 29
    iput p1, p0, Lcom/android/camera/ui/FilterSelectorView;->mOldScrollState:I

    return p1
.end method

.method private dp2px(Landroid/content/Context;I)I
    .locals 2

    .line 267
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    iget p0, p0, Landroid/util/DisplayMetrics;->density:F

    int-to-float p1, p2

    mul-float/2addr p0, p1

    float-to-double p0, p0

    const-wide/high16 v0, 0x3fe0000000000000L    # 0.5

    add-double/2addr p0, v0

    double-to-int p0, p0

    return p0
.end method

.method private getOffsetByIndex(I)I
    .locals 6

    .line 179
    iget v0, p0, Lcom/android/camera/ui/FilterSelectorView;->mUnitSize:I

    mul-int/2addr p1, v0

    int-to-double v0, p1

    iget p1, p0, Lcom/android/camera/ui/FilterSelectorView;->mItemSize:I

    int-to-double v2, p1

    const-wide/high16 v4, 0x3fe0000000000000L    # 0.5

    mul-double/2addr v2, v4

    add-double/2addr v0, v2

    iget-object p0, p0, Lcom/android/camera/ui/FilterSelectorView;->mRecyclerView:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {p0}, Landroid/view/ViewGroup;->getWidth()I

    move-result p0

    div-int/lit8 p0, p0, 0x2

    int-to-double p0, p0

    sub-double/2addr v0, p0

    double-to-int p0, v0

    return p0
.end method

.method private hideFilterName()V
    .locals 2

    .line 188
    iget-object v0, p0, Lcom/android/camera/ui/FilterSelectorView;->mFilterNameView:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/android/camera/ui/FilterSelectorView;->mAnimationHide:Landroid/view/animation/AlphaAnimation;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->startAnimation(Landroid/view/animation/Animation;)V

    .line 189
    iget-object v0, p0, Lcom/android/camera/ui/FilterSelectorView;->mAnimationHide:Landroid/view/animation/AlphaAnimation;

    new-instance v1, Lcom/android/camera/ui/FilterSelectorView$4;

    invoke-direct {v1, p0}, Lcom/android/camera/ui/FilterSelectorView$4;-><init>(Lcom/android/camera/ui/FilterSelectorView;)V

    invoke-virtual {v0, v1}, Landroid/view/animation/AlphaAnimation;->setAnimationListener(Landroid/view/animation/Animation$AnimationListener;)V

    return-void
.end method

.method private scrollToOrigin()V
    .locals 3

    const/4 v0, 0x2

    .line 173
    invoke-direct {p0, v0}, Lcom/android/camera/ui/FilterSelectorView;->getOffsetByIndex(I)I

    move-result v0

    .line 174
    iget-object v1, p0, Lcom/android/camera/ui/FilterSelectorView;->mRecyclerView:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {v1}, Landroidx/recyclerview/widget/RecyclerView;->computeHorizontalScrollOffset()I

    move-result v1

    .line 175
    iget-object p0, p0, Lcom/android/camera/ui/FilterSelectorView;->mRecyclerView:Landroidx/recyclerview/widget/RecyclerView;

    sub-int/2addr v0, v1

    new-instance v1, Landroid/view/animation/DecelerateInterpolator;

    invoke-direct {v1}, Landroid/view/animation/DecelerateInterpolator;-><init>()V

    const/4 v2, 0x0

    invoke-virtual {p0, v0, v2, v1}, Landroidx/recyclerview/widget/RecyclerView;->smoothScrollBy(IILandroid/view/animation/Interpolator;)V

    return-void
.end method

.method private showFilterName()V
    .locals 2

    .line 183
    iget-object v0, p0, Lcom/android/camera/ui/FilterSelectorView;->mFilterNameView:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/android/camera/ui/FilterSelectorView;->mAnimationShow:Landroid/view/animation/AlphaAnimation;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->startAnimation(Landroid/view/animation/Animation;)V

    .line 184
    iget-object p0, p0, Lcom/android/camera/ui/FilterSelectorView;->mFilterNameView:Landroid/widget/TextView;

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Landroid/widget/TextView;->setVisibility(I)V

    return-void
.end method


# virtual methods
.method public dispatchTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 0

    .line 249
    invoke-super {p0, p1}, Landroid/widget/FrameLayout;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p0

    return p0
.end method

.method public getThumbBitmap()Landroid/graphics/Bitmap;
    .locals 0

    .line 270
    iget-object p0, p0, Lcom/android/camera/ui/FilterSelectorView;->mSelectorAdapter:Lcom/android/camera/ui/FilterSelectorAdapter;

    if-eqz p0, :cond_0

    .line 271
    invoke-virtual {p0}, Lcom/android/camera/ui/FilterSelectorAdapter;->getThumbNail()Landroid/graphics/Bitmap;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public setBitmap(Landroid/graphics/Bitmap;)V
    .locals 0

    .line 253
    iget-object p0, p0, Lcom/android/camera/ui/FilterSelectorView;->mSelectorAdapter:Lcom/android/camera/ui/FilterSelectorAdapter;

    if-eqz p0, :cond_0

    .line 254
    invoke-virtual {p0, p1}, Lcom/android/camera/ui/FilterSelectorAdapter;->setBitmap(Landroid/graphics/Bitmap;)V

    :cond_0
    return-void
.end method

.method public setCloseListener(Landroid/view/View$OnClickListener;)V
    .locals 0

    .line 208
    iget-object p0, p0, Lcom/android/camera/ui/FilterSelectorView;->mCloseView:Landroid/widget/ImageView;

    invoke-virtual {p0, p1}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method public setData(Ljava/util/ArrayList;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Lcom/android/camera/ui/FilterSelectorItem;",
            ">;)V"
        }
    .end annotation

    .line 228
    iget-object v0, p0, Lcom/android/camera/ui/FilterSelectorView;->mData:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 229
    iget-object v0, p0, Lcom/android/camera/ui/FilterSelectorView;->mData:Ljava/util/ArrayList;

    new-instance v1, Lcom/android/camera/ui/FilterSelectorItem;

    invoke-direct {v1}, Lcom/android/camera/ui/FilterSelectorItem;-><init>()V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 230
    iget-object v0, p0, Lcom/android/camera/ui/FilterSelectorView;->mData:Ljava/util/ArrayList;

    new-instance v1, Lcom/android/camera/ui/FilterSelectorItem;

    invoke-direct {v1}, Lcom/android/camera/ui/FilterSelectorItem;-><init>()V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 233
    iget-object v0, p0, Lcom/android/camera/ui/FilterSelectorView;->mData:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    .line 236
    iget-object p1, p0, Lcom/android/camera/ui/FilterSelectorView;->mData:Ljava/util/ArrayList;

    new-instance v0, Lcom/android/camera/ui/FilterSelectorItem;

    invoke-direct {v0}, Lcom/android/camera/ui/FilterSelectorItem;-><init>()V

    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 237
    iget-object p1, p0, Lcom/android/camera/ui/FilterSelectorView;->mData:Ljava/util/ArrayList;

    new-instance v0, Lcom/android/camera/ui/FilterSelectorItem;

    invoke-direct {v0}, Lcom/android/camera/ui/FilterSelectorItem;-><init>()V

    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 239
    iget-object p1, p0, Lcom/android/camera/ui/FilterSelectorView;->mSelectorAdapter:Lcom/android/camera/ui/FilterSelectorAdapter;

    iget-object v0, p0, Lcom/android/camera/ui/FilterSelectorView;->mData:Ljava/util/ArrayList;

    invoke-virtual {p1, v0}, Lcom/android/camera/ui/FilterSelectorAdapter;->setData(Ljava/util/ArrayList;)V

    .line 240
    iget-object p0, p0, Lcom/android/camera/ui/FilterSelectorView;->mSelectorAdapter:Lcom/android/camera/ui/FilterSelectorAdapter;

    invoke-virtual {p0}, Landroidx/recyclerview/widget/RecyclerView$Adapter;->notifyDataSetChanged()V

    return-void
.end method

.method public setOnSelectListener(Lcom/android/camera/ui/FilterSelectorView$OnSelectListener;)V
    .locals 0

    .line 216
    iput-object p1, p0, Lcom/android/camera/ui/FilterSelectorView;->mOnSelectListener:Lcom/android/camera/ui/FilterSelectorView$OnSelectListener;

    return-void
.end method

.method public setOnUpdateListener(Lcom/android/camera/ui/FilterSelectorView$OnUpdateListener;)V
    .locals 0

    .line 224
    iget-object p0, p0, Lcom/android/camera/ui/FilterSelectorView;->mSelectorAdapter:Lcom/android/camera/ui/FilterSelectorAdapter;

    invoke-virtual {p0, p1}, Lcom/android/camera/ui/FilterSelectorAdapter;->setOnUpdateListener(Lcom/android/camera/ui/FilterSelectorView$OnUpdateListener;)V

    return-void
.end method

.method public setRenderCore(Lcom/meicam/effect/sdk/NvsEffectRenderCore;)V
    .locals 0

    .line 260
    iput-object p1, p0, Lcom/android/camera/ui/FilterSelectorView;->mEffectRenderCore:Lcom/meicam/effect/sdk/NvsEffectRenderCore;

    .line 261
    iget-object p0, p0, Lcom/android/camera/ui/FilterSelectorView;->mSelectorAdapter:Lcom/android/camera/ui/FilterSelectorAdapter;

    if-eqz p0, :cond_0

    .line 262
    invoke-virtual {p0, p1}, Lcom/android/camera/ui/FilterSelectorAdapter;->setRenderCore(Lcom/meicam/effect/sdk/NvsEffectRenderCore;)V

    :cond_0
    return-void
.end method
