.class public Lcom/android/camera/motosetting/entity/ImageSlideshow;
.super Landroid/widget/FrameLayout;
.source "ImageSlideshow.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/camera/motosetting/entity/ImageSlideshow$OnItemClickListener;,
        Lcom/android/camera/motosetting/entity/ImageSlideshow$ImageTitlePagerAdapter;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "ImageSlideshow"


# instance fields
.field public adapter:Lcom/android/camera/motosetting/entity/ImageSlideshow$ImageTitlePagerAdapter;

.field private animatorToLarge:Landroid/animation/Animator;

.field private animatorToSmall:Landroid/animation/Animator;

.field private contentView:Landroid/view/View;

.field private context:Landroid/content/Context;

.field private count:I

.field private currentItem:I

.field private delay:I

.field private dotSize:I

.field private dotSpace:I

.field private handler:Landroid/os/Handler;

.field private imageTitleBeanList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/android/camera/motosetting/entity/ImageTitleBean;",
            ">;"
        }
    .end annotation
.end field

.field private isAutoPlay:Z

.field public isDevicesOpen:Ljava/lang/Boolean;

.field private isLarge:Landroid/util/SparseBooleanArray;

.field public isTimeStampOpne:Ljava/lang/Boolean;

.field private llDot:Landroid/widget/LinearLayout;

.field private onItemClickListener:Lcom/android/camera/motosetting/entity/ImageSlideshow$OnItemClickListener;

.field public signText:Ljava/lang/String;

.field private task:Ljava/lang/Runnable;

.field private viewList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/view/View;",
            ">;"
        }
    .end annotation
.end field

.field private vpImageTitle:Landroidx/viewpager/widget/ViewPager;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    const/4 v0, 0x0

    .line 52
    invoke-direct {p0, p1, v0}, Lcom/android/camera/motosetting/entity/ImageSlideshow;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    const/4 v0, 0x0

    .line 56
    invoke-direct {p0, p1, p2, v0}, Lcom/android/camera/motosetting/entity/ImageSlideshow;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    .line 60
    invoke-direct {p0, p1, p2, p3}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const/4 p2, 0x4

    .line 47
    iput p2, p0, Lcom/android/camera/motosetting/entity/ImageSlideshow;->dotSize:I

    const/16 p2, 0xc

    .line 48
    iput p2, p0, Lcom/android/camera/motosetting/entity/ImageSlideshow;->dotSpace:I

    const/16 p2, 0xbb8

    .line 49
    iput p2, p0, Lcom/android/camera/motosetting/entity/ImageSlideshow;->delay:I

    .line 213
    new-instance p2, Lcom/android/camera/motosetting/entity/ImageSlideshow$1;

    invoke-direct {p2, p0}, Lcom/android/camera/motosetting/entity/ImageSlideshow$1;-><init>(Lcom/android/camera/motosetting/entity/ImageSlideshow;)V

    iput-object p2, p0, Lcom/android/camera/motosetting/entity/ImageSlideshow;->task:Ljava/lang/Runnable;

    .line 325
    sget-object p2, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    iput-object p2, p0, Lcom/android/camera/motosetting/entity/ImageSlideshow;->isDevicesOpen:Ljava/lang/Boolean;

    .line 326
    iput-object p2, p0, Lcom/android/camera/motosetting/entity/ImageSlideshow;->isTimeStampOpne:Ljava/lang/Boolean;

    const-string p2, ""

    .line 327
    iput-object p2, p0, Lcom/android/camera/motosetting/entity/ImageSlideshow;->signText:Ljava/lang/String;

    .line 61
    iput-object p1, p0, Lcom/android/camera/motosetting/entity/ImageSlideshow;->context:Landroid/content/Context;

    .line 63
    invoke-direct {p0}, Lcom/android/camera/motosetting/entity/ImageSlideshow;->initView()V

    .line 65
    invoke-direct {p0}, Lcom/android/camera/motosetting/entity/ImageSlideshow;->initAnimator()V

    .line 67
    invoke-direct {p0}, Lcom/android/camera/motosetting/entity/ImageSlideshow;->initData()V

    return-void
.end method

.method static synthetic access$000(Lcom/android/camera/motosetting/entity/ImageSlideshow;)Ljava/util/List;
    .locals 0

    .line 30
    iget-object p0, p0, Lcom/android/camera/motosetting/entity/ImageSlideshow;->viewList:Ljava/util/List;

    return-object p0
.end method

.method static synthetic access$100(Lcom/android/camera/motosetting/entity/ImageSlideshow;)Landroid/widget/LinearLayout;
    .locals 0

    .line 30
    iget-object p0, p0, Lcom/android/camera/motosetting/entity/ImageSlideshow;->llDot:Landroid/widget/LinearLayout;

    return-object p0
.end method

.method static synthetic access$200(Lcom/android/camera/motosetting/entity/ImageSlideshow;)Landroid/util/SparseBooleanArray;
    .locals 0

    .line 30
    iget-object p0, p0, Lcom/android/camera/motosetting/entity/ImageSlideshow;->isLarge:Landroid/util/SparseBooleanArray;

    return-object p0
.end method

.method static synthetic access$300(Lcom/android/camera/motosetting/entity/ImageSlideshow;)Landroid/animation/Animator;
    .locals 0

    .line 30
    iget-object p0, p0, Lcom/android/camera/motosetting/entity/ImageSlideshow;->animatorToLarge:Landroid/animation/Animator;

    return-object p0
.end method

.method static synthetic access$400(Lcom/android/camera/motosetting/entity/ImageSlideshow;)Landroid/animation/Animator;
    .locals 0

    .line 30
    iget-object p0, p0, Lcom/android/camera/motosetting/entity/ImageSlideshow;->animatorToSmall:Landroid/animation/Animator;

    return-object p0
.end method

.method static synthetic access$502(Lcom/android/camera/motosetting/entity/ImageSlideshow;I)I
    .locals 0

    .line 30
    iput p1, p0, Lcom/android/camera/motosetting/entity/ImageSlideshow;->currentItem:I

    return p1
.end method

.method static synthetic access$600(Lcom/android/camera/motosetting/entity/ImageSlideshow;)Landroidx/viewpager/widget/ViewPager;
    .locals 0

    .line 30
    iget-object p0, p0, Lcom/android/camera/motosetting/entity/ImageSlideshow;->vpImageTitle:Landroidx/viewpager/widget/ViewPager;

    return-object p0
.end method

.method private initAnimator()V
    .locals 2

    .line 75
    iget-object v0, p0, Lcom/android/camera/motosetting/entity/ImageSlideshow;->context:Landroid/content/Context;

    const v1, 0x7f02001f

    invoke-static {v0, v1}, Landroid/animation/AnimatorInflater;->loadAnimator(Landroid/content/Context;I)Landroid/animation/Animator;

    move-result-object v0

    iput-object v0, p0, Lcom/android/camera/motosetting/entity/ImageSlideshow;->animatorToLarge:Landroid/animation/Animator;

    .line 76
    iget-object v0, p0, Lcom/android/camera/motosetting/entity/ImageSlideshow;->context:Landroid/content/Context;

    const v1, 0x7f020020

    invoke-static {v0, v1}, Landroid/animation/AnimatorInflater;->loadAnimator(Landroid/content/Context;I)Landroid/animation/Animator;

    move-result-object v0

    iput-object v0, p0, Lcom/android/camera/motosetting/entity/ImageSlideshow;->animatorToSmall:Landroid/animation/Animator;

    return-void
.end method

.method private initData()V
    .locals 1

    .line 71
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/android/camera/motosetting/entity/ImageSlideshow;->imageTitleBeanList:Ljava/util/List;

    return-void
.end method

.method private initView()V
    .locals 3

    .line 83
    iget-object v0, p0, Lcom/android/camera/motosetting/entity/ImageSlideshow;->context:Landroid/content/Context;

    invoke-static {v0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    const v1, 0x7f0c0067

    const/4 v2, 0x1

    invoke-virtual {v0, v1, p0, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/android/camera/motosetting/entity/ImageSlideshow;->contentView:Landroid/view/View;

    const v0, 0x7f0903ba

    .line 84
    invoke-virtual {p0, v0}, Landroid/widget/FrameLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroidx/viewpager/widget/ViewPager;

    iput-object v0, p0, Lcom/android/camera/motosetting/entity/ImageSlideshow;->vpImageTitle:Landroidx/viewpager/widget/ViewPager;

    const v0, 0x7f0901c1

    .line 85
    invoke-virtual {p0, v0}, Landroid/widget/FrameLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lcom/android/camera/motosetting/entity/ImageSlideshow;->llDot:Landroid/widget/LinearLayout;

    .line 87
    iget-object v0, p0, Lcom/android/camera/motosetting/entity/ImageSlideshow;->vpImageTitle:Landroidx/viewpager/widget/ViewPager;

    const/4 v1, 0x3

    invoke-virtual {v0, v1}, Landroidx/viewpager/widget/ViewPager;->setOffscreenPageLimit(I)V

    .line 88
    iget-object p0, p0, Lcom/android/camera/motosetting/entity/ImageSlideshow;->vpImageTitle:Landroidx/viewpager/widget/ViewPager;

    const/16 v0, 0x14

    invoke-virtual {p0, v0}, Landroidx/viewpager/widget/ViewPager;->setPageMargin(I)V

    return-void
.end method

.method private setIndicator()V
    .locals 6

    .line 179
    new-instance v0, Landroid/util/SparseBooleanArray;

    invoke-direct {v0}, Landroid/util/SparseBooleanArray;-><init>()V

    iput-object v0, p0, Lcom/android/camera/motosetting/entity/ImageSlideshow;->isLarge:Landroid/util/SparseBooleanArray;

    .line 181
    iget-object v0, p0, Lcom/android/camera/motosetting/entity/ImageSlideshow;->llDot:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    const/4 v0, 0x0

    move v1, v0

    .line 182
    :goto_0
    iget v2, p0, Lcom/android/camera/motosetting/entity/ImageSlideshow;->count:I

    if-ge v1, v2, :cond_0

    .line 183
    new-instance v2, Landroid/view/View;

    iget-object v3, p0, Lcom/android/camera/motosetting/entity/ImageSlideshow;->context:Landroid/content/Context;

    invoke-direct {v2, v3}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    const v3, 0x7f0800f6

    .line 184
    invoke-virtual {v2, v3}, Landroid/view/View;->setBackgroundResource(I)V

    .line 185
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    iget v4, p0, Lcom/android/camera/motosetting/entity/ImageSlideshow;->dotSize:I

    invoke-direct {v3, v4, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 186
    iget v4, p0, Lcom/android/camera/motosetting/entity/ImageSlideshow;->dotSpace:I

    div-int/lit8 v5, v4, 0x2

    iput v5, v3, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 187
    div-int/lit8 v5, v4, 0x2

    iput v5, v3, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 188
    div-int/lit8 v5, v4, 0x2

    iput v5, v3, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 189
    div-int/lit8 v4, v4, 0x2

    iput v4, v3, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 190
    iget-object v4, p0, Lcom/android/camera/motosetting/entity/ImageSlideshow;->llDot:Landroid/widget/LinearLayout;

    invoke-virtual {v4, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 191
    iget-object v2, p0, Lcom/android/camera/motosetting/entity/ImageSlideshow;->isLarge:Landroid/util/SparseBooleanArray;

    invoke-virtual {v2, v1, v0}, Landroid/util/SparseBooleanArray;->put(IZ)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 193
    :cond_0
    iget-object v1, p0, Lcom/android/camera/motosetting/entity/ImageSlideshow;->llDot:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    const v2, 0x7f0800f5

    invoke-virtual {v1, v2}, Landroid/view/View;->setBackgroundResource(I)V

    .line 194
    iget-object v1, p0, Lcom/android/camera/motosetting/entity/ImageSlideshow;->animatorToLarge:Landroid/animation/Animator;

    iget-object v2, p0, Lcom/android/camera/motosetting/entity/ImageSlideshow;->llDot:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v0}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/animation/Animator;->setTarget(Ljava/lang/Object;)V

    .line 195
    iget-object v1, p0, Lcom/android/camera/motosetting/entity/ImageSlideshow;->animatorToLarge:Landroid/animation/Animator;

    invoke-virtual {v1}, Landroid/animation/Animator;->start()V

    .line 196
    iget-object p0, p0, Lcom/android/camera/motosetting/entity/ImageSlideshow;->isLarge:Landroid/util/SparseBooleanArray;

    const/4 v1, 0x1

    invoke-virtual {p0, v0, v1}, Landroid/util/SparseBooleanArray;->put(IZ)V

    return-void
.end method

.method private setViewCenterVertical(Landroid/view/View;)V
    .locals 1

    .line 396
    new-instance p0, Landroid/widget/RelativeLayout$LayoutParams;

    const/4 v0, -0x2

    invoke-direct {p0, v0, v0}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    const/16 v0, 0xf

    .line 399
    invoke-virtual {p0, v0}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V

    const/16 v0, 0x14

    .line 401
    invoke-virtual {p0, v0}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V

    .line 403
    invoke-virtual {p1, p0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method private setViewList(Ljava/util/List;)V
    .locals 13
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/android/camera/motosetting/entity/ImageTitleBean;",
            ">;)V"
        }
    .end annotation

    .line 346
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/android/camera/motosetting/entity/ImageSlideshow;->viewList:Ljava/util/List;

    const/4 v0, 0x0

    move v1, v0

    .line 348
    :goto_0
    iget v2, p0, Lcom/android/camera/motosetting/entity/ImageSlideshow;->count:I

    if-ge v1, v2, :cond_7

    const v2, 0x7f0c0065

    if-nez v1, :cond_0

    move v3, v2

    goto :goto_1

    :cond_0
    const v3, 0x7f0c0066

    .line 354
    :goto_1
    iget-object v4, p0, Lcom/android/camera/motosetting/entity/ImageSlideshow;->context:Landroid/content/Context;

    invoke-static {v4}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v4

    const/4 v5, 0x0

    invoke-virtual {v4, v3, v5}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v4

    const v5, 0x7f0901a4

    .line 355
    invoke-virtual {v4, v5}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v5

    check-cast v5, Landroid/widget/ImageView;

    const v6, 0x7f0901a5

    .line 356
    invoke-virtual {v4, v6}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v6

    check-cast v6, Landroid/widget/ImageView;

    const v7, 0x7f09039e

    .line 357
    invoke-virtual {v4, v7}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v7

    check-cast v7, Landroid/widget/TextView;

    const v8, 0x7f09039a

    .line 358
    invoke-virtual {v4, v8}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v8

    check-cast v8, Landroid/widget/TextView;

    const v9, 0x7f09039d

    .line 359
    invoke-virtual {v4, v9}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v9

    check-cast v9, Landroid/widget/TextView;

    const v10, 0x7f0901b4

    .line 360
    invoke-virtual {v4, v10}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v10

    .line 362
    invoke-interface {p1, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Lcom/android/camera/motosetting/entity/ImageTitleBean;

    invoke-virtual {v11}, Lcom/android/camera/motosetting/entity/ImageTitleBean;->getImageResId()I

    move-result v11

    invoke-virtual {v5, v11}, Landroid/widget/ImageView;->setBackgroundResource(I)V

    .line 363
    invoke-interface {p1, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/android/camera/motosetting/entity/ImageTitleBean;

    invoke-virtual {v5}, Lcom/android/camera/motosetting/entity/ImageTitleBean;->getTitle()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v7, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 364
    iget-object v5, p0, Lcom/android/camera/motosetting/entity/ImageSlideshow;->signText:Ljava/lang/String;

    const/16 v11, 0x8

    if-eqz v5, :cond_2

    const-string v12, ""

    invoke-virtual {v12, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_1

    goto :goto_2

    .line 369
    :cond_1
    iget-object v5, p0, Lcom/android/camera/motosetting/entity/ImageSlideshow;->signText:Ljava/lang/String;

    invoke-virtual {v8, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_3

    .line 365
    :cond_2
    :goto_2
    invoke-virtual {v8, v11}, Landroid/widget/TextView;->setVisibility(I)V

    .line 366
    invoke-direct {p0, v7}, Lcom/android/camera/motosetting/entity/ImageSlideshow;->setViewCenterVertical(Landroid/view/View;)V

    :goto_3
    if-eqz v9, :cond_3

    .line 371
    invoke-interface {p1, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/android/camera/motosetting/entity/ImageTitleBean;

    invoke-virtual {v5}, Lcom/android/camera/motosetting/entity/ImageTitleBean;->getDataStr()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v9, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 373
    :cond_3
    iget-object v5, p0, Lcom/android/camera/motosetting/entity/ImageSlideshow;->isDevicesOpen:Ljava/lang/Boolean;

    invoke-virtual {v5}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v5

    if-eqz v5, :cond_4

    .line 374
    invoke-virtual {v7, v0}, Landroid/widget/TextView;->setVisibility(I)V

    .line 375
    invoke-virtual {v6, v0}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 376
    invoke-virtual {v8, v0}, Landroid/widget/TextView;->setVisibility(I)V

    .line 377
    invoke-virtual {v10, v0}, Landroid/view/View;->setVisibility(I)V

    goto :goto_4

    .line 379
    :cond_4
    invoke-virtual {v7, v11}, Landroid/widget/TextView;->setVisibility(I)V

    .line 380
    invoke-virtual {v6, v11}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 381
    invoke-virtual {v8, v11}, Landroid/widget/TextView;->setVisibility(I)V

    .line 382
    invoke-virtual {v10, v11}, Landroid/view/View;->setVisibility(I)V

    .line 385
    :goto_4
    iget-object v5, p0, Lcom/android/camera/motosetting/entity/ImageSlideshow;->isTimeStampOpne:Ljava/lang/Boolean;

    invoke-virtual {v5}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v5

    if-eqz v5, :cond_5

    if-ne v3, v2, :cond_5

    if-eqz v9, :cond_6

    .line 386
    invoke-virtual {v9, v0}, Landroid/widget/TextView;->setVisibility(I)V

    goto :goto_5

    :cond_5
    if-eqz v9, :cond_6

    .line 388
    invoke-virtual {v9, v11}, Landroid/widget/TextView;->setVisibility(I)V

    .line 391
    :cond_6
    :goto_5
    iget-object v2, p0, Lcom/android/camera/motosetting/entity/ImageSlideshow;->viewList:Ljava/util/List;

    invoke-interface {v2, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v1, v1, 0x1

    goto/16 :goto_0

    :cond_7
    return-void
.end method

.method private setViewPager(Ljava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/android/camera/motosetting/entity/ImageTitleBean;",
            ">;)V"
        }
    .end annotation

    .line 274
    invoke-direct {p0, p1}, Lcom/android/camera/motosetting/entity/ImageSlideshow;->setViewList(Ljava/util/List;)V

    .line 275
    new-instance p1, Lcom/android/camera/motosetting/entity/ImageSlideshow$ImageTitlePagerAdapter;

    invoke-direct {p1, p0}, Lcom/android/camera/motosetting/entity/ImageSlideshow$ImageTitlePagerAdapter;-><init>(Lcom/android/camera/motosetting/entity/ImageSlideshow;)V

    iput-object p1, p0, Lcom/android/camera/motosetting/entity/ImageSlideshow;->adapter:Lcom/android/camera/motosetting/entity/ImageSlideshow$ImageTitlePagerAdapter;

    .line 276
    iget-object v0, p0, Lcom/android/camera/motosetting/entity/ImageSlideshow;->vpImageTitle:Landroidx/viewpager/widget/ViewPager;

    invoke-virtual {v0, p1}, Landroidx/viewpager/widget/ViewPager;->setAdapter(Landroidx/viewpager/widget/PagerAdapter;)V

    const/4 p1, 0x0

    .line 278
    iput p1, p0, Lcom/android/camera/motosetting/entity/ImageSlideshow;->currentItem:I

    .line 279
    iget-object v0, p0, Lcom/android/camera/motosetting/entity/ImageSlideshow;->vpImageTitle:Landroidx/viewpager/widget/ViewPager;

    invoke-virtual {v0, p1}, Landroidx/viewpager/widget/ViewPager;->setCurrentItem(I)V

    .line 280
    iget-object p1, p0, Lcom/android/camera/motosetting/entity/ImageSlideshow;->vpImageTitle:Landroidx/viewpager/widget/ViewPager;

    new-instance v0, Lcom/android/camera/motosetting/entity/ImageSlideshow$2;

    invoke-direct {v0, p0}, Lcom/android/camera/motosetting/entity/ImageSlideshow$2;-><init>(Lcom/android/camera/motosetting/entity/ImageSlideshow;)V

    invoke-virtual {p1, v0}, Landroidx/viewpager/widget/ViewPager;->addOnPageChangeListener(Landroidx/viewpager/widget/ViewPager$OnPageChangeListener;)V

    return-void
.end method

.method private setViewParentLeft(Landroid/view/View;)V
    .locals 1

    .line 407
    new-instance p0, Landroid/widget/RelativeLayout$LayoutParams;

    const/4 v0, -0x2

    invoke-direct {p0, v0, v0}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    const/16 v0, 0x9

    .line 410
    invoke-virtual {p0, v0}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V

    .line 411
    invoke-virtual {p1, p0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method private starPlay()V
    .locals 0

    .line 0
    return-void
.end method


# virtual methods
.method public addImageBeanInfo(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 115
    new-instance v0, Lcom/android/camera/motosetting/entity/ImageTitleBean;

    invoke-direct {v0}, Lcom/android/camera/motosetting/entity/ImageTitleBean;-><init>()V

    .line 116
    invoke-virtual {v0, p1}, Lcom/android/camera/motosetting/entity/ImageTitleBean;->setImageResId(I)V

    .line 117
    invoke-virtual {v0, p2}, Lcom/android/camera/motosetting/entity/ImageTitleBean;->setTitle(Ljava/lang/String;)V

    .line 118
    invoke-virtual {v0, p3}, Lcom/android/camera/motosetting/entity/ImageTitleBean;->setSign(Ljava/lang/String;)V

    .line 119
    invoke-virtual {v0, p4}, Lcom/android/camera/motosetting/entity/ImageTitleBean;->setDataStr(Ljava/lang/String;)V

    .line 120
    iget-object p0, p0, Lcom/android/camera/motosetting/entity/ImageSlideshow;->imageTitleBeanList:Ljava/util/List;

    invoke-interface {p0, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public addImageTitleBean(Lcom/android/camera/motosetting/entity/ImageTitleBean;)V
    .locals 0

    .line 140
    iget-object p0, p0, Lcom/android/camera/motosetting/entity/ImageSlideshow;->imageTitleBeanList:Ljava/util/List;

    invoke-interface {p0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public commit()V
    .locals 5

    .line 150
    iget-object v0, p0, Lcom/android/camera/motosetting/entity/ImageSlideshow;->imageTitleBeanList:Ljava/util/List;

    if-eqz v0, :cond_1

    .line 151
    iget-object v0, p0, Lcom/android/camera/motosetting/entity/ImageSlideshow;->vpImageTitle:Landroidx/viewpager/widget/ViewPager;

    invoke-virtual {v0}, Landroidx/viewpager/widget/ViewPager;->getCurrentItem()I

    move-result v0

    .line 152
    iget-object v1, p0, Lcom/android/camera/motosetting/entity/ImageSlideshow;->imageTitleBeanList:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    iput v1, p0, Lcom/android/camera/motosetting/entity/ImageSlideshow;->count:I

    .line 154
    iget-object v1, p0, Lcom/android/camera/motosetting/entity/ImageSlideshow;->imageTitleBeanList:Ljava/util/List;

    invoke-direct {p0, v1}, Lcom/android/camera/motosetting/entity/ImageSlideshow;->setViewPager(Ljava/util/List;)V

    .line 156
    invoke-direct {p0}, Lcom/android/camera/motosetting/entity/ImageSlideshow;->setIndicator()V

    .line 158
    iget v1, p0, Lcom/android/camera/motosetting/entity/ImageSlideshow;->count:I

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-ne v1, v3, :cond_0

    .line 159
    iget-object v1, p0, Lcom/android/camera/motosetting/entity/ImageSlideshow;->llDot:Landroid/widget/LinearLayout;

    const/4 v4, 0x4

    invoke-virtual {v1, v4}, Landroid/widget/LinearLayout;->setVisibility(I)V

    goto :goto_0

    .line 161
    :cond_0
    iget-object v1, p0, Lcom/android/camera/motosetting/entity/ImageSlideshow;->llDot:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setVisibility(I)V

    :goto_0
    if-ne v0, v3, :cond_2

    .line 164
    iget v1, p0, Lcom/android/camera/motosetting/entity/ImageSlideshow;->count:I

    const/4 v4, 0x2

    if-lt v1, v4, :cond_2

    .line 165
    iget-object v1, p0, Lcom/android/camera/motosetting/entity/ImageSlideshow;->vpImageTitle:Landroidx/viewpager/widget/ViewPager;

    invoke-virtual {v1, v0}, Landroidx/viewpager/widget/ViewPager;->setCurrentItem(I)V

    .line 166
    iget-object v0, p0, Lcom/android/camera/motosetting/entity/ImageSlideshow;->llDot:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    const v1, 0x7f0800f5

    invoke-virtual {v0, v1}, Landroid/view/View;->setBackgroundResource(I)V

    .line 167
    iget-object p0, p0, Lcom/android/camera/motosetting/entity/ImageSlideshow;->llDot:Landroid/widget/LinearLayout;

    invoke-virtual {p0, v2}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object p0

    const v0, 0x7f0800f6

    invoke-virtual {p0, v0}, Landroid/view/View;->setBackgroundResource(I)V

    goto :goto_1

    :cond_1
    const-string p0, "ImageSlideshow"

    const-string v0, "\u6570\u636e\u4e3a\u7a7a"

    .line 171
    invoke-static {p0, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_2
    :goto_1
    return-void
.end method

.method public deleteImageTitleBeanList()V
    .locals 1

    .line 128
    iget-object v0, p0, Lcom/android/camera/motosetting/entity/ImageSlideshow;->imageTitleBeanList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 129
    iget-object p0, p0, Lcom/android/camera/motosetting/entity/ImageSlideshow;->viewList:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->clear()V

    return-void
.end method

.method public getImageTitleBeanList()Ljava/util/List;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/android/camera/motosetting/entity/ImageTitleBean;",
            ">;"
        }
    .end annotation

    .line 124
    iget-object p0, p0, Lcom/android/camera/motosetting/entity/ImageSlideshow;->imageTitleBeanList:Ljava/util/List;

    return-object p0
.end method

.method public releaseResource()V
    .locals 1

    const/4 v0, 0x0

    .line 418
    iput-object v0, p0, Lcom/android/camera/motosetting/entity/ImageSlideshow;->context:Landroid/content/Context;

    return-void
.end method

.method public removeLastImage()V
    .locals 1

    .line 134
    iget-object p0, p0, Lcom/android/camera/motosetting/entity/ImageSlideshow;->imageTitleBeanList:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    invoke-interface {p0, v0}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    return-void
.end method

.method public setDelay(I)V
    .locals 0

    .line 103
    iput p1, p0, Lcom/android/camera/motosetting/entity/ImageSlideshow;->delay:I

    return-void
.end method

.method public setDeviceTvShow(Ljava/lang/Boolean;)V
    .locals 0

    .line 329
    iput-object p1, p0, Lcom/android/camera/motosetting/entity/ImageSlideshow;->isDevicesOpen:Ljava/lang/Boolean;

    return-void
.end method

.method public setDotSize(I)V
    .locals 0

    .line 93
    iput p1, p0, Lcom/android/camera/motosetting/entity/ImageSlideshow;->dotSize:I

    return-void
.end method

.method public setDotSpace(I)V
    .locals 0

    .line 98
    iput p1, p0, Lcom/android/camera/motosetting/entity/ImageSlideshow;->dotSpace:I

    return-void
.end method

.method public setImageTitleBeanList(Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/android/camera/motosetting/entity/ImageTitleBean;",
            ">;)V"
        }
    .end annotation

    .line 145
    iput-object p1, p0, Lcom/android/camera/motosetting/entity/ImageSlideshow;->imageTitleBeanList:Ljava/util/List;

    return-void
.end method

.method public setOnItemClickListener(Lcom/android/camera/motosetting/entity/ImageSlideshow$OnItemClickListener;)V
    .locals 0

    .line 234
    iput-object p1, p0, Lcom/android/camera/motosetting/entity/ImageSlideshow;->onItemClickListener:Lcom/android/camera/motosetting/entity/ImageSlideshow$OnItemClickListener;

    return-void
.end method

.method public setSignText(Ljava/lang/String;)V
    .locals 0

    .line 337
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/android/camera/motosetting/entity/ImageSlideshow;->signText:Ljava/lang/String;

    return-void
.end method

.method public setTimeStampTvShow(Ljava/lang/Boolean;)V
    .locals 0

    .line 333
    iput-object p1, p0, Lcom/android/camera/motosetting/entity/ImageSlideshow;->isTimeStampOpne:Ljava/lang/Boolean;

    return-void
.end method
