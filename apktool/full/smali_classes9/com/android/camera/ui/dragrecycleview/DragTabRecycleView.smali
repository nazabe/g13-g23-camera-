.class public Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;
.super Landroid/widget/FrameLayout;
.source "DragTabRecycleView.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$OnCloseListener;,
        Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$RecyclerViewManager;,
        Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$OnBaseDragListener;
    }
.end annotation


# static fields
.field public static final BOTTOM_LAYOUT_POSITION:I = 0x2

.field public static final NONE:I = -0x1

.field public static final PHOTO_LAYOUT_POSITION:I = 0x0

.field private static final TAG:Ljava/lang/String; = "DragTabRecycleView"

.field public static final VIDEO_LAYOUT_POSITION:I = 0x1

.field public static photoTitles:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public static videoTitles:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private adapter:Lcom/android/camera/ui/dragrecycleview/base/adapter/BaseItemAdapter;

.field private allDatas:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/util/List<",
            "Lcom/android/camera/ui/dragrecycleview/entity/Subject;",
            ">;>;"
        }
    .end annotation
.end field

.field private allLayouts:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroidx/recyclerview/widget/RecyclerView$LayoutManager;",
            ">;"
        }
    .end annotation
.end field

.field private bottomDatas:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/android/camera/ui/dragrecycleview/entity/Subject;",
            ">;"
        }
    .end annotation
.end field

.field private bottomDefaultDatas:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/android/camera/ui/dragrecycleview/entity/Subject;",
            ">;"
        }
    .end annotation
.end field

.field private bottomlayout:Landroidx/recyclerview/widget/RecyclerView$LayoutManager;

.field private centerDatas:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/android/camera/ui/dragrecycleview/entity/Subject;",
            ">;"
        }
    .end annotation
.end field

.field private centerDefaultDatas:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/android/camera/ui/dragrecycleview/entity/Subject;",
            ">;"
        }
    .end annotation
.end field

.field private centerLayout:Landroidx/recyclerview/widget/RecyclerView$LayoutManager;

.field protected contentView:Landroid/view/View;

.field private deleteDrawableResId:I

.field private dragHelper:Lcom/android/camera/ui/dragrecycleview/base/helper/ItemDragHelper;

.field private horizontalRecycler:Landroidx/recyclerview/widget/RecyclerView;

.field public isDraging:Ljava/lang/Boolean;

.field private isFirstClick:Ljava/lang/Boolean;

.field private isLoadView:Ljava/lang/Boolean;

.field private itemSpacesTop:I

.field private lastPosition:I

.field private mCenterPoint:Landroid/graphics/Point;

.field private mCenterPoint2:Landroid/graphics/Point;

.field private mChild:Landroid/view/View;

.field private mChildTextView:Landroid/widget/TextView;

.field mClickDownTime:J

.field private mCloseListener:Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$OnCloseListener;

.field private mColorTextWhite:I

.field private mColorTextYellow:I

.field private mContext:Landroid/content/Context;

.field private mCurrentTouchTime:J

.field mDownLastTime:J

.field mDownX:I

.field mDownY:I

.field private mDragBgFrameLayout:Landroid/widget/FrameLayout;

.field private mGirdColumn:I

.field private mLastTouchTime:J

.field private mRootView:Landroid/view/View;

.field private mScreenWidth:I

.field mTempX:I

.field mTouchRecyclerPos:I

.field private moreView:Landroid/view/View;

.field private noMoveTitles:[Ljava/lang/String;

.field private reloadBtn:Landroid/widget/ImageButton;

.field private scaleHelper:Lcom/android/camera/ui/dragrecycleview/base/helper/ViewScaleHelper;

.field private sorted:Ljava/lang/String;

.field private titles:[Ljava/lang/String;

.field private topDatas:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/android/camera/ui/dragrecycleview/entity/Subject;",
            ">;"
        }
    .end annotation
.end field

.field private topDefaultDatas:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/android/camera/ui/dragrecycleview/entity/Subject;",
            ">;"
        }
    .end annotation
.end field

.field private topLayout:Landroidx/recyclerview/widget/RecyclerView$LayoutManager;


# direct methods
.method public static synthetic $r8$lambda$WYru-iCdWjUuBZg2mJr0ZsyQPSA(Landroid/view/GestureDetector;Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 0

    .line 0
    invoke-static {p0, p1, p2}, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->lambda$doubleTapToggleScale$0(Landroid/view/GestureDetector;Landroid/view/View;Landroid/view/MotionEvent;)Z

    move-result p0

    return p0
.end method

.method static constructor <clinit>()V
    .locals 1

    .line 86
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->photoTitles:Ljava/util/List;

    .line 88
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->videoTitles:Ljava/util/List;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 2
    .param p2    # Landroid/util/AttributeSet;
        .annotation build Landroidx/annotation/Nullable;
        .end annotation
    .end param

    .line 141
    invoke-direct {p0, p1, p2}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const p2, 0x7f0801c4

    .line 83
    iput p2, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->deleteDrawableResId:I

    .line 90
    new-instance p2, Ljava/util/ArrayList;

    invoke-direct {p2}, Ljava/util/ArrayList;-><init>()V

    iput-object p2, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->topDatas:Ljava/util/List;

    .line 91
    new-instance p2, Ljava/util/ArrayList;

    invoke-direct {p2}, Ljava/util/ArrayList;-><init>()V

    iput-object p2, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->centerDatas:Ljava/util/List;

    .line 92
    new-instance p2, Ljava/util/ArrayList;

    invoke-direct {p2}, Ljava/util/ArrayList;-><init>()V

    iput-object p2, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->bottomDatas:Ljava/util/List;

    .line 95
    new-instance p2, Ljava/util/ArrayList;

    invoke-direct {p2}, Ljava/util/ArrayList;-><init>()V

    iput-object p2, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->topDefaultDatas:Ljava/util/List;

    .line 96
    new-instance p2, Ljava/util/ArrayList;

    invoke-direct {p2}, Ljava/util/ArrayList;-><init>()V

    iput-object p2, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->centerDefaultDatas:Ljava/util/List;

    .line 97
    new-instance p2, Ljava/util/ArrayList;

    invoke-direct {p2}, Ljava/util/ArrayList;-><init>()V

    iput-object p2, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->bottomDefaultDatas:Ljava/util/List;

    .line 99
    new-instance p2, Ljava/util/ArrayList;

    invoke-direct {p2}, Ljava/util/ArrayList;-><init>()V

    iput-object p2, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->allDatas:Ljava/util/List;

    .line 105
    new-instance p2, Ljava/util/ArrayList;

    invoke-direct {p2}, Ljava/util/ArrayList;-><init>()V

    iput-object p2, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->allLayouts:Ljava/util/List;

    const/4 p2, 0x3

    .line 106
    iput p2, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->mGirdColumn:I

    const/16 p2, 0x2d0

    .line 118
    iput p2, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->mScreenWidth:I

    const/16 p2, 0xf

    .line 119
    iput p2, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->itemSpacesTop:I

    const-string p2, ""

    .line 121
    iput-object p2, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->sorted:Ljava/lang/String;

    .line 123
    sget-object p2, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    iput-object p2, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->isDraging:Ljava/lang/Boolean;

    const/4 v0, 0x0

    .line 125
    iput v0, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->lastPosition:I

    .line 127
    iput-object p2, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->isLoadView:Ljava/lang/Boolean;

    .line 128
    sget-object p2, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    iput-object p2, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->isFirstClick:Ljava/lang/Boolean;

    const-wide/16 v0, 0x0

    .line 133
    iput-wide v0, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->mLastTouchTime:J

    .line 134
    iput-wide v0, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->mCurrentTouchTime:J

    const/4 p2, -0x1

    .line 396
    iput p2, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->mTouchRecyclerPos:I

    .line 397
    iput-wide v0, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->mClickDownTime:J

    .line 398
    iput-wide v0, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->mDownLastTime:J

    .line 142
    iput-object p1, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->mContext:Landroid/content/Context;

    .line 143
    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p1

    const p2, 0x7f0c001d

    const/4 v0, 0x0

    invoke-virtual {p1, p2, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->mRootView:Landroid/view/View;

    .line 144
    invoke-virtual {p0, p1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V

    return-void
.end method

.method static synthetic access$000(Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;)V
    .locals 0

    .line 67
    invoke-direct {p0}, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->showReloadDialog()V

    return-void
.end method

.method static synthetic access$100(Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;)Landroidx/recyclerview/widget/RecyclerView;
    .locals 0

    .line 67
    iget-object p0, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->horizontalRecycler:Landroidx/recyclerview/widget/RecyclerView;

    return-object p0
.end method

.method static synthetic access$1000(Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;)Lcom/android/camera/ui/dragrecycleview/base/helper/ViewScaleHelper;
    .locals 0

    .line 67
    iget-object p0, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->scaleHelper:Lcom/android/camera/ui/dragrecycleview/base/helper/ViewScaleHelper;

    return-object p0
.end method

.method static synthetic access$1100(Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;)Landroid/widget/FrameLayout;
    .locals 0

    .line 67
    iget-object p0, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->mDragBgFrameLayout:Landroid/widget/FrameLayout;

    return-object p0
.end method

.method static synthetic access$1200(Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;)V
    .locals 0

    .line 67
    invoke-direct {p0}, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->saveDatasOrder()V

    return-void
.end method

.method static synthetic access$1300(Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;)Landroid/widget/ImageButton;
    .locals 0

    .line 67
    iget-object p0, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->reloadBtn:Landroid/widget/ImageButton;

    return-object p0
.end method

.method static synthetic access$1400(Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;)J
    .locals 2

    .line 67
    iget-wide v0, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->mCurrentTouchTime:J

    return-wide v0
.end method

.method static synthetic access$1402(Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;J)J
    .locals 0

    .line 67
    iput-wide p1, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->mCurrentTouchTime:J

    return-wide p1
.end method

.method static synthetic access$1500(Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;)J
    .locals 2

    .line 67
    iget-wide v0, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->mLastTouchTime:J

    return-wide v0
.end method

.method static synthetic access$1502(Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;J)J
    .locals 0

    .line 67
    iput-wide p1, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->mLastTouchTime:J

    return-wide p1
.end method

.method static synthetic access$1600(Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;)Lcom/android/camera/ui/dragrecycleview/base/helper/ItemDragHelper;
    .locals 0

    .line 67
    iget-object p0, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->dragHelper:Lcom/android/camera/ui/dragrecycleview/base/helper/ItemDragHelper;

    return-object p0
.end method

.method static synthetic access$1700(Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;)Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$OnCloseListener;
    .locals 0

    .line 67
    iget-object p0, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->mCloseListener:Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$OnCloseListener;

    return-object p0
.end method

.method static synthetic access$1800(Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;Landroid/view/View;)I
    .locals 0

    .line 67
    invoke-direct {p0, p1}, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->getScrollDistance(Landroid/view/View;)I

    move-result p0

    return p0
.end method

.method static synthetic access$1900(Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;)Landroid/graphics/Point;
    .locals 0

    .line 67
    iget-object p0, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->mCenterPoint:Landroid/graphics/Point;

    return-object p0
.end method

.method static synthetic access$200(Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;)Landroid/widget/TextView;
    .locals 0

    .line 67
    iget-object p0, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->mChildTextView:Landroid/widget/TextView;

    return-object p0
.end method

.method static synthetic access$2000(Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;)Landroid/graphics/Point;
    .locals 0

    .line 67
    iget-object p0, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->mCenterPoint2:Landroid/graphics/Point;

    return-object p0
.end method

.method static synthetic access$202(Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;Landroid/widget/TextView;)Landroid/widget/TextView;
    .locals 0

    .line 67
    iput-object p1, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->mChildTextView:Landroid/widget/TextView;

    return-object p1
.end method

.method static synthetic access$2100(Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;)V
    .locals 0

    .line 67
    invoke-direct {p0}, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->reloadRecycleViewDatas()V

    return-void
.end method

.method static synthetic access$300(Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;)Landroid/content/Context;
    .locals 0

    .line 67
    iget-object p0, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->mContext:Landroid/content/Context;

    return-object p0
.end method

.method static synthetic access$400(Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;)I
    .locals 0

    .line 67
    iget p0, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->mColorTextWhite:I

    return p0
.end method

.method static synthetic access$500(Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;)I
    .locals 0

    .line 67
    iget p0, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->lastPosition:I

    return p0
.end method

.method static synthetic access$502(Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;I)I
    .locals 0

    .line 67
    iput p1, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->lastPosition:I

    return p1
.end method

.method static synthetic access$600(Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;)Landroidx/recyclerview/widget/RecyclerView$LayoutManager;
    .locals 0

    .line 67
    iget-object p0, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->bottomlayout:Landroidx/recyclerview/widget/RecyclerView$LayoutManager;

    return-object p0
.end method

.method static synthetic access$700(Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;)Landroid/view/View;
    .locals 0

    .line 67
    iget-object p0, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->moreView:Landroid/view/View;

    return-object p0
.end method

.method static synthetic access$702(Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;Landroid/view/View;)Landroid/view/View;
    .locals 0

    .line 67
    iput-object p1, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->moreView:Landroid/view/View;

    return-object p1
.end method

.method static synthetic access$800(Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;)Landroid/view/View;
    .locals 0

    .line 67
    iget-object p0, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->mChild:Landroid/view/View;

    return-object p0
.end method

.method static synthetic access$802(Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;Landroid/view/View;)Landroid/view/View;
    .locals 0

    .line 67
    iput-object p1, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->mChild:Landroid/view/View;

    return-object p1
.end method

.method static synthetic access$900(Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;)I
    .locals 0

    .line 67
    iget p0, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->mColorTextYellow:I

    return p0
.end method

.method private doubleTapToggleScale()V
    .locals 3

    .line 385
    new-instance v0, Landroid/view/GestureDetector;

    iget-object v1, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->mContext:Landroid/content/Context;

    new-instance v2, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$3;

    invoke-direct {v2, p0}, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$3;-><init>(Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;)V

    invoke-direct {v0, v1, v2}, Landroid/view/GestureDetector;-><init>(Landroid/content/Context;Landroid/view/GestureDetector$OnGestureListener;)V

    .line 392
    iget-object p0, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->horizontalRecycler:Landroidx/recyclerview/widget/RecyclerView;

    new-instance v1, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$$ExternalSyntheticLambda0;

    invoke-direct {v1, v0}, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$$ExternalSyntheticLambda0;-><init>(Landroid/view/GestureDetector;)V

    invoke-virtual {p0, v1}, Landroid/view/ViewGroup;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    return-void
.end method

.method private getScrollDistance(Landroid/view/View;)I
    .locals 4

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return v0

    :cond_0
    const/4 v1, 0x2

    new-array v2, v1, [I

    .line 885
    invoke-virtual {p1, v2}, Landroid/view/View;->getLocationInWindow([I)V

    aget v0, v2, v0

    .line 887
    new-instance v2, Landroid/util/DisplayMetrics;

    invoke-direct {v2}, Landroid/util/DisplayMetrics;-><init>()V

    .line 888
    iget-object p0, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->mContext:Landroid/content/Context;

    check-cast p0, Lcom/android/camera/CameraActivity;

    invoke-virtual {p0}, Landroid/app/Activity;->getWindowManager()Landroid/view/WindowManager;

    move-result-object p0

    invoke-interface {p0}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object p0

    invoke-virtual {p0, v2}, Landroid/view/Display;->getMetrics(Landroid/util/DisplayMetrics;)V

    .line 889
    iget p0, v2, Landroid/util/DisplayMetrics;->widthPixels:I

    .line 891
    invoke-virtual {p1}, Landroid/view/View;->getMeasuredWidth()I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {p1}, Landroid/view/View;->getScaleX()F

    move-result v3

    mul-float/2addr v2, v3

    int-to-float v0, v0

    const/high16 v3, 0x40000000    # 2.0f

    div-float/2addr v2, v3

    add-float/2addr v0, v2

    .line 892
    invoke-virtual {p1}, Landroid/view/View;->getTranslationX()F

    move-result p1

    sub-float/2addr v0, p1

    div-int/2addr p0, v1

    int-to-float p0, p0

    sub-float/2addr v0, p0

    const/4 p0, 0x0

    cmpl-float p0, v0, p0

    const-wide/high16 v1, 0x3fe0000000000000L    # 0.5

    if-ltz p0, :cond_1

    float-to-double p0, v0

    add-double/2addr p0, v1

    :goto_0
    double-to-int p0, p0

    return p0

    :cond_1
    float-to-double p0, v0

    sub-double/2addr p0, v1

    goto :goto_0
.end method

.method private static synthetic lambda$doubleTapToggleScale$0(Landroid/view/GestureDetector;Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 0

    .line 392
    invoke-virtual {p0, p2}, Landroid/view/GestureDetector;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p0

    return p0
.end method

.method private reloadRecycleViewDatas()V
    .locals 5

    .line 796
    iget-object v0, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->mChildTextView:Landroid/widget/TextView;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 797
    iget v2, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->mColorTextWhite:I

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 798
    iget-object v0, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->mChildTextView:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setBackgroundResource(I)V

    .line 800
    :cond_0
    iget-object v0, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->allDatas:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 801
    iget-object v0, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->mContext:Landroid/content/Context;

    invoke-static {v0}, Lcom/android/camera/ui/tabedit/ModeCreate;->createDefaultTabModeDraw(Landroid/content/Context;)V

    .line 802
    invoke-virtual {p0}, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->initDefaultModeDatas()V

    .line 803
    iget-object v0, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->allDatas:Ljava/util/List;

    iget-object v2, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->topDefaultDatas:Ljava/util/List;

    iget-object v3, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->centerDefaultDatas:Ljava/util/List;

    iget-object v4, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->bottomDefaultDatas:Ljava/util/List;

    filled-new-array {v2, v3, v4}, [Ljava/util/List;

    move-result-object v2

    invoke-static {v0, v2}, Ljava/util/Collections;->addAll(Ljava/util/Collection;[Ljava/lang/Object;)Z

    .line 805
    :goto_0
    iget-object v0, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->horizontalRecycler:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {v0}, Landroidx/recyclerview/widget/RecyclerView;->getAdapter()Landroidx/recyclerview/widget/RecyclerView$Adapter;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/recyclerview/widget/RecyclerView$Adapter;->getItemCount()I

    move-result v0

    if-ge v1, v0, :cond_1

    .line 806
    iget-object v0, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->horizontalRecycler:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    const v2, 0x7f09019c

    .line 807
    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroidx/recyclerview/widget/RecyclerView;

    .line 808
    invoke-virtual {v0}, Landroidx/recyclerview/widget/RecyclerView;->getAdapter()Landroidx/recyclerview/widget/RecyclerView$Adapter;

    move-result-object v0

    check-cast v0, Lcom/android/camera/ui/dragrecycleview/base/adapter/BaseItemAdapter;

    .line 809
    iget-object v2, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->allDatas:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/List;

    iget-object v3, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->allLayouts:Ljava/util/List;

    invoke-interface {v3, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;

    invoke-virtual {p0, v2, v3}, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->getItemList(Ljava/util/List;Landroidx/recyclerview/widget/RecyclerView$LayoutManager;)Ljava/util/List;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/android/camera/ui/dragrecycleview/base/adapter/BaseItemAdapter;->setDataItems(Ljava/util/List;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method private saveDatasOrder()V
    .locals 13

    const-string v0, ""

    const/4 v1, 0x0

    move-object v2, v0

    move-object v3, v2

    move-object v4, v3

    move v5, v1

    .line 818
    :goto_0
    iget-object v6, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->horizontalRecycler:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {v6}, Landroidx/recyclerview/widget/RecyclerView;->getAdapter()Landroidx/recyclerview/widget/RecyclerView$Adapter;

    move-result-object v6

    invoke-virtual {v6}, Landroidx/recyclerview/widget/RecyclerView$Adapter;->getItemCount()I

    move-result v6

    const-string v7, "/"

    if-ge v5, v6, :cond_7

    .line 819
    iget-object v6, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->horizontalRecycler:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {v6, v5}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v6

    const v8, 0x7f09019c

    .line 820
    invoke-virtual {v6, v8}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v6

    check-cast v6, Landroidx/recyclerview/widget/RecyclerView;

    .line 821
    invoke-virtual {v6}, Landroidx/recyclerview/widget/RecyclerView;->getAdapter()Landroidx/recyclerview/widget/RecyclerView$Adapter;

    move-result-object v6

    check-cast v6, Lcom/android/camera/ui/dragrecycleview/base/adapter/BaseItemAdapter;

    .line 822
    invoke-virtual {v6}, Lcom/android/camera/ui/dragrecycleview/base/adapter/BaseItemAdapter;->getDataList()Ljava/util/List;

    move-result-object v6

    if-eqz v6, :cond_6

    const-string v8, ","

    if-nez v5, :cond_1

    move v9, v1

    .line 825
    :goto_1
    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v10

    if-ge v9, v10, :cond_0

    .line 826
    invoke-interface {v6, v9}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lcom/android/camera/ui/dragrecycleview/bean/ImageTextDragBean;

    .line 827
    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v11, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Lcom/android/camera/ui/dragrecycleview/bean/ImageTextDragBean;->getTabModeId()I

    move-result v3

    invoke-virtual {v11, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    add-int/lit8 v9, v9, 0x1

    goto :goto_1

    .line 829
    :cond_0
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 830
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    :cond_1
    const/4 v9, 0x1

    if-ne v5, v9, :cond_3

    move v9, v1

    .line 833
    :goto_2
    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v10

    if-ge v9, v10, :cond_2

    .line 834
    invoke-interface {v6, v9}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lcom/android/camera/ui/dragrecycleview/bean/ImageTextDragBean;

    .line 835
    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v11, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Lcom/android/camera/ui/dragrecycleview/bean/ImageTextDragBean;->getTabModeId()I

    move-result v4

    invoke-virtual {v11, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    add-int/lit8 v9, v9, 0x1

    goto :goto_2

    .line 837
    :cond_2
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 838
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    :cond_3
    const/4 v9, 0x2

    if-ne v5, v9, :cond_6

    move v9, v1

    .line 841
    :goto_3
    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v10

    if-ge v9, v10, :cond_5

    .line 842
    invoke-interface {v6, v9}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lcom/android/camera/ui/dragrecycleview/bean/ImageTextDragBean;

    .line 843
    invoke-virtual {v10}, Lcom/android/camera/ui/dragrecycleview/bean/ImageTextDragBean;->getTabModeId()I

    move-result v11

    const/4 v12, -0x1

    if-eq v11, v12, :cond_4

    invoke-virtual {v10}, Lcom/android/camera/ui/dragrecycleview/bean/ImageTextDragBean;->getTabModeId()I

    move-result v11

    const/16 v12, 0x33

    if-eq v11, v12, :cond_4

    .line 844
    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v11, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Lcom/android/camera/ui/dragrecycleview/bean/ImageTextDragBean;->getTabModeId()I

    move-result v2

    invoke-virtual {v11, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    :cond_4
    add-int/lit8 v9, v9, 0x1

    goto :goto_3

    .line 847
    :cond_5
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    :cond_6
    add-int/lit8 v5, v5, 0x1

    goto/16 :goto_0

    .line 851
    :cond_7
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 853
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 855
    invoke-virtual {p0, v0}, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->saveSortedStr(Ljava/lang/String;)V

    return-void
.end method

.method private showReloadDialog()V
    .locals 3

    .line 772
    new-instance v0, Landroidx/appcompat/app/AlertDialog$Builder;

    iget-object v1, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->mContext:Landroid/content/Context;

    const v2, 0x7f13012d

    invoke-direct {v0, v1, v2}, Landroidx/appcompat/app/AlertDialog$Builder;-><init>(Landroid/content/Context;I)V

    const v1, 0x7f120185

    .line 773
    invoke-virtual {v0, v1}, Landroidx/appcompat/app/AlertDialog$Builder;->setTitle(I)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v0

    const v1, 0x7f120183

    .line 774
    invoke-virtual {v0, v1}, Landroidx/appcompat/app/AlertDialog$Builder;->setMessage(I)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$5;

    invoke-direct {v1, p0}, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$5;-><init>(Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;)V

    const v2, 0x7f120184

    .line 775
    invoke-virtual {v0, v2, v1}, Landroidx/appcompat/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$4;

    invoke-direct {v1, p0}, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$4;-><init>(Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;)V

    const p0, 0x7f120182

    .line 786
    invoke-virtual {v0, p0, v1}, Landroidx/appcompat/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object p0

    .line 791
    invoke-virtual {p0}, Landroidx/appcompat/app/AlertDialog$Builder;->create()Landroidx/appcompat/app/AlertDialog;

    move-result-object p0

    .line 792
    invoke-virtual {p0}, Landroid/app/Dialog;->show()V

    return-void
.end method


# virtual methods
.method public dispatchTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 12

    .line 405
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_4

    const/4 v3, -0x1

    const v4, 0x7f09019c

    const-wide/16 v5, 0x190

    const/4 v7, 0x2

    if-eq v0, v2, :cond_2

    if-eq v0, v7, :cond_0

    goto/16 :goto_0

    .line 413
    :cond_0
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getEventTime()J

    move-result-wide v8

    iput-wide v8, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->mDownLastTime:J

    .line 414
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawX()F

    move-result v0

    float-to-int v0, v0

    .line 415
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawY()F

    .line 416
    iget-object v8, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->horizontalRecycler:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {v8, v7}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v8

    if-eqz v8, :cond_5

    .line 418
    invoke-virtual {v8, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroidx/recyclerview/widget/RecyclerView;

    .line 419
    iget v8, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->mDownX:I

    sub-int v8, v0, v8

    invoke-static {v8}, Ljava/lang/Math;->abs(I)I

    move-result v8

    const/16 v9, 0x64

    if-le v8, v9, :cond_1

    .line 420
    iget-object v8, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->dragHelper:Lcom/android/camera/ui/dragrecycleview/base/helper/ItemDragHelper;

    invoke-virtual {v8}, Lcom/android/camera/ui/dragrecycleview/base/helper/ItemDragHelper;->isDrag()Z

    move-result v8

    if-nez v8, :cond_1

    iget v8, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->mTouchRecyclerPos:I

    if-eq v8, v7, :cond_1

    .line 421
    iget v8, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->mDownX:I

    sub-int/2addr v0, v8

    if-lez v0, :cond_1

    if-eqz v4, :cond_1

    .line 423
    invoke-virtual {v4}, Landroidx/recyclerview/widget/RecyclerView;->getAdapter()Landroidx/recyclerview/widget/RecyclerView$Adapter;

    move-result-object v0

    check-cast v0, Lcom/android/camera/ui/dragrecycleview/base/adapter/BaseItemAdapter;

    invoke-virtual {v0}, Lcom/android/camera/ui/dragrecycleview/base/adapter/BaseItemAdapter;->getDataList()Ljava/util/List;

    move-result-object v0

    .line 424
    invoke-virtual {p0, v0}, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->getMoreTabPosition(Ljava/util/List;)I

    move-result v8

    sub-int/2addr v8, v2

    if-ltz v8, :cond_1

    .line 426
    invoke-interface {v0, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/camera/ui/dragrecycleview/bean/ImageTextDragBean;

    invoke-virtual {v0}, Lcom/android/camera/ui/dragrecycleview/bean/ImageTextDragBean;->getTabModeId()I

    move-result v0

    if-eq v0, v3, :cond_1

    const/16 v3, 0x33

    if-eq v0, v3, :cond_1

    .line 428
    iget-object v3, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->mCloseListener:Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$OnCloseListener;

    sget-object v8, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-interface {v3, v0, v8}, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$OnCloseListener;->onClose(ILjava/lang/Boolean;)V

    .line 435
    :cond_1
    iget-wide v8, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->mDownLastTime:J

    iget-wide v10, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->mClickDownTime:J

    sub-long/2addr v8, v10

    cmp-long v0, v8, v5

    if-ltz v0, :cond_5

    iget v0, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->mTouchRecyclerPos:I

    if-ne v0, v7, :cond_5

    if-eqz v4, :cond_5

    .line 436
    iget-object v0, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->dragHelper:Lcom/android/camera/ui/dragrecycleview/base/helper/ItemDragHelper;

    iget v3, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->mDownX:I

    int-to-float v3, v3

    iget v5, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->mDownY:I

    int-to-float v5, v5

    invoke-virtual {v0, v4, v3, v5}, Lcom/android/camera/ui/dragrecycleview/base/helper/ItemDragHelper;->getInsideLocation(Landroidx/recyclerview/widget/RecyclerView;FF)[F

    move-result-object v0

    .line 437
    aget v3, v0, v1

    aget v0, v0, v2

    invoke-virtual {v4, v3, v0}, Landroidx/recyclerview/widget/RecyclerView;->findChildViewUnder(FF)Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_5

    .line 438
    iget-object v3, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->isDraging:Ljava/lang/Boolean;

    invoke-virtual {v3}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v3

    if-nez v3, :cond_5

    .line 439
    invoke-virtual {v0}, Landroid/view/View;->performLongClick()Z

    goto/16 :goto_0

    .line 445
    :cond_2
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getEventTime()J

    move-result-wide v8

    iput-wide v8, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->mDownLastTime:J

    .line 446
    iget-wide v10, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->mClickDownTime:J

    sub-long/2addr v8, v10

    cmp-long v0, v8, v5

    if-gez v0, :cond_3

    iget v0, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->mTouchRecyclerPos:I

    if-ne v0, v7, :cond_3

    .line 447
    iget-object v0, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->horizontalRecycler:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {v0, v7}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_3

    .line 449
    invoke-virtual {v0, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroidx/recyclerview/widget/RecyclerView;

    .line 450
    invoke-virtual {v0}, Landroidx/recyclerview/widget/RecyclerView;->getAdapter()Landroidx/recyclerview/widget/RecyclerView$Adapter;

    move-result-object v4

    check-cast v4, Lcom/android/camera/ui/dragrecycleview/base/adapter/BaseItemAdapter;

    invoke-virtual {v4}, Lcom/android/camera/ui/dragrecycleview/base/adapter/BaseItemAdapter;->getDataList()Ljava/util/List;

    move-result-object v4

    .line 452
    iget-object v5, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->dragHelper:Lcom/android/camera/ui/dragrecycleview/base/helper/ItemDragHelper;

    iget v6, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->mDownX:I

    int-to-float v6, v6

    iget v7, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->mDownY:I

    int-to-float v7, v7

    invoke-virtual {v5, v0, v6, v7}, Lcom/android/camera/ui/dragrecycleview/base/helper/ItemDragHelper;->getInsideLocation(Landroidx/recyclerview/widget/RecyclerView;FF)[F

    move-result-object v5

    .line 453
    aget v6, v5, v1

    aget v5, v5, v2

    invoke-virtual {v0, v6, v5}, Landroidx/recyclerview/widget/RecyclerView;->findChildViewUnder(FF)Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_3

    .line 455
    iget-object v5, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->dragHelper:Lcom/android/camera/ui/dragrecycleview/base/helper/ItemDragHelper;

    invoke-virtual {v5, v0}, Lcom/android/camera/ui/dragrecycleview/base/helper/ItemDragHelper;->getPositionByChildView(Landroid/view/View;)I

    move-result v5

    .line 456
    invoke-interface {v4, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/android/camera/ui/dragrecycleview/bean/ImageTextDragBean;

    invoke-virtual {v4}, Lcom/android/camera/ui/dragrecycleview/bean/ImageTextDragBean;->getTabModeId()I

    move-result v4

    if-eq v4, v3, :cond_3

    .line 458
    iget-object v3, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->mCloseListener:Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$OnCloseListener;

    sget-object v5, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-interface {v3, v4, v5}, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$OnCloseListener;->onClose(ILjava/lang/Boolean;)V

    .line 459
    iget-object v3, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->isFirstClick:Ljava/lang/Boolean;

    invoke-virtual {v3}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v3

    if-nez v3, :cond_3

    .line 460
    invoke-virtual {v0}, Landroid/view/View;->performClick()Z

    .line 467
    :cond_3
    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    iput-object v0, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->isFirstClick:Ljava/lang/Boolean;

    goto :goto_0

    .line 407
    :cond_4
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawX()F

    move-result v0

    float-to-int v0, v0

    iput v0, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->mTempX:I

    iput v0, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->mDownX:I

    .line 408
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawY()F

    move-result v0

    float-to-int v0, v0

    iput v0, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->mDownY:I

    .line 409
    iget-object v3, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->dragHelper:Lcom/android/camera/ui/dragrecycleview/base/helper/ItemDragHelper;

    iget v4, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->mDownX:I

    invoke-virtual {v3, v4, v0}, Lcom/android/camera/ui/dragrecycleview/base/helper/ItemDragHelper;->getPositionByRawXY(II)I

    move-result v0

    iput v0, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->mTouchRecyclerPos:I

    .line 410
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getEventTime()J

    move-result-wide v3

    iput-wide v3, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->mClickDownTime:J

    .line 470
    :cond_5
    :goto_0
    iget-object v0, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->dragHelper:Lcom/android/camera/ui/dragrecycleview/base/helper/ItemDragHelper;

    invoke-virtual {v0, p1}, Lcom/android/camera/ui/dragrecycleview/base/helper/ItemDragHelper;->onTouch(Landroid/view/MotionEvent;)Z

    move-result v0

    if-nez v0, :cond_6

    invoke-super {p0, p1}, Landroid/widget/FrameLayout;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p0

    if-eqz p0, :cond_7

    :cond_6
    move v1, v2

    :cond_7
    return v1
.end method

.method public getItemList(Ljava/util/List;Landroidx/recyclerview/widget/RecyclerView$LayoutManager;)Ljava/util/List;
    .locals 22
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/android/camera/ui/dragrecycleview/entity/Subject;",
            ">;",
            "Landroidx/recyclerview/widget/RecyclerView$LayoutManager;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    move-object/from16 v0, p1

    move-object/from16 v1, p2

    .line 747
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 748
    instance-of v3, v1, Landroidx/recyclerview/widget/GridLayoutManager;

    const/4 v4, 0x0

    if-eqz v3, :cond_0

    .line 749
    :goto_0
    invoke-interface/range {p1 .. p1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v4, v1, :cond_4

    .line 750
    invoke-interface {v0, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/camera/ui/dragrecycleview/entity/Subject;

    .line 751
    new-instance v3, Lcom/android/camera/ui/dragrecycleview/bean/ImageTextDragBean;

    invoke-virtual {v1}, Lcom/android/camera/ui/tabedit/CameraTabModeBean;->getTabModeId()I

    move-result v6

    invoke-virtual {v1}, Lcom/android/camera/ui/dragrecycleview/entity/Subject;->getTitle()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v1}, Lcom/android/camera/ui/dragrecycleview/entity/Subject;->getImg()I

    move-result v8

    const/4 v9, 0x1

    const/4 v10, 0x1

    const/4 v11, 0x1

    invoke-virtual {v1}, Lcom/android/camera/ui/dragrecycleview/entity/Subject;->isDrag()Z

    move-result v12

    move-object v5, v3

    invoke-direct/range {v5 .. v12}, Lcom/android/camera/ui/dragrecycleview/bean/ImageTextDragBean;-><init>(ILjava/lang/String;IZZZZ)V

    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 753
    :cond_0
    instance-of v1, v1, Lcom/android/camera/ui/dragrecycleview/layoutmanager/CenterLayoutManager;

    if-eqz v1, :cond_3

    .line 754
    :goto_1
    invoke-interface/range {p1 .. p1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v4, v1, :cond_4

    .line 755
    invoke-interface {v0, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/camera/ui/dragrecycleview/entity/Subject;

    .line 756
    invoke-virtual {v1}, Lcom/android/camera/ui/tabedit/CameraTabModeBean;->getTabModeId()I

    move-result v3

    const/4 v5, -0x1

    if-eq v3, v5, :cond_2

    invoke-virtual {v1}, Lcom/android/camera/ui/tabedit/CameraTabModeBean;->getTabModeId()I

    move-result v3

    const/16 v5, 0x33

    if-ne v3, v5, :cond_1

    goto :goto_2

    .line 759
    :cond_1
    new-instance v3, Lcom/android/camera/ui/dragrecycleview/bean/ImageTextDragBean;

    invoke-virtual {v1}, Lcom/android/camera/ui/tabedit/CameraTabModeBean;->getTabModeId()I

    move-result v7

    invoke-virtual {v1}, Lcom/android/camera/ui/dragrecycleview/entity/Subject;->getTitle()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v1}, Lcom/android/camera/ui/dragrecycleview/entity/Subject;->getImg()I

    move-result v9

    const/4 v10, 0x0

    const/4 v11, 0x1

    const/4 v12, 0x1

    invoke-virtual {v1}, Lcom/android/camera/ui/dragrecycleview/entity/Subject;->isDrag()Z

    move-result v13

    move-object v6, v3

    invoke-direct/range {v6 .. v13}, Lcom/android/camera/ui/dragrecycleview/bean/ImageTextDragBean;-><init>(ILjava/lang/String;IZZZZ)V

    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_3

    .line 757
    :cond_2
    :goto_2
    new-instance v3, Lcom/android/camera/ui/dragrecycleview/bean/ImageTextDragBean;

    invoke-virtual {v1}, Lcom/android/camera/ui/tabedit/CameraTabModeBean;->getTabModeId()I

    move-result v15

    invoke-virtual {v1}, Lcom/android/camera/ui/dragrecycleview/entity/Subject;->getTitle()Ljava/lang/String;

    move-result-object v16

    invoke-virtual {v1}, Lcom/android/camera/ui/dragrecycleview/entity/Subject;->getImg()I

    move-result v17

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    invoke-virtual {v1}, Lcom/android/camera/ui/dragrecycleview/entity/Subject;->isDrag()Z

    move-result v21

    move-object v14, v3

    invoke-direct/range {v14 .. v21}, Lcom/android/camera/ui/dragrecycleview/bean/ImageTextDragBean;-><init>(ILjava/lang/String;IZZZZ)V

    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :goto_3
    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    .line 763
    :cond_3
    :goto_4
    invoke-interface/range {p1 .. p1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v4, v1, :cond_4

    .line 764
    invoke-interface {v0, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/camera/ui/dragrecycleview/entity/Subject;

    .line 765
    new-instance v3, Lcom/android/camera/ui/dragrecycleview/bean/ImageTextDragBean;

    invoke-virtual {v1}, Lcom/android/camera/ui/dragrecycleview/entity/Subject;->getTitle()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v1}, Lcom/android/camera/ui/dragrecycleview/entity/Subject;->getImg()I

    move-result v7

    const/4 v8, 0x1

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    move-object v5, v3

    invoke-direct/range {v5 .. v11}, Lcom/android/camera/ui/dragrecycleview/bean/ImageTextDragBean;-><init>(Ljava/lang/String;IZZZZ)V

    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v4, v4, 0x1

    goto :goto_4

    :cond_4
    return-object v2
.end method

.method public getMoreTabPosition(Ljava/util/List;)I
    .locals 3

    const/4 p0, 0x0

    move v0, p0

    .line 375
    :goto_0
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_1

    .line 376
    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/camera/ui/dragrecycleview/bean/ImageTextDragBean;

    const/16 v2, 0x33

    .line 377
    invoke-virtual {v1}, Lcom/android/camera/ui/dragrecycleview/bean/ImageTextDragBean;->getTabModeId()I

    move-result v1

    if-ne v2, v1, :cond_0

    return v0

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    return p0
.end method

.method public initData()V
    .locals 4

    const-string v0, "DragTabRecycleView"

    const-string v1, "initData start-----------------"

    .line 148
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 149
    sget-object v0, Lcom/android/camera/ui/tabedit/ModeCreate;->CAMERA_TAB_MODE_MAPS:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->size()I

    move-result v0

    if-nez v0, :cond_0

    .line 150
    iget-object v0, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->mContext:Landroid/content/Context;

    invoke-static {v0}, Lcom/android/camera/ui/tabedit/ModeCreate;->initTabModeInfo(Landroid/content/Context;)V

    .line 152
    :cond_0
    iget-object v0, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->mContext:Landroid/content/Context;

    invoke-static {v0}, Lcom/android/camera/ui/tabedit/ModeCreate;->createTabModeDraw(Landroid/content/Context;)V

    .line 154
    sget-object v0, Lcom/android/camera/ui/tabedit/ModeCreate;->CAMERA_TAB_MODE_TAB_NAME:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    new-array v1, v1, [Ljava/lang/String;

    invoke-interface {v0, v1}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/String;

    iput-object v0, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->titles:[Ljava/lang/String;

    .line 155
    iget-object v0, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f1202f8

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->mContext:Landroid/content/Context;

    .line 156
    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f1209a7

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->mContext:Landroid/content/Context;

    .line 157
    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f120268

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    filled-new-array {v0, v1, v2}, [Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->noMoveTitles:[Ljava/lang/String;

    .line 158
    invoke-virtual {p0}, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->initModeDatas()V

    .line 159
    invoke-virtual {p0}, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->initVideoAndPhotoTitles()V

    .line 163
    invoke-static {}, Lcom/android/camera/ui/tabedit/ModeCreate;->getSortedStr()Ljava/lang/String;

    move-result-object v0

    invoke-static {}, Lcom/android/camera/ui/tabedit/ModeCreate;->getDefaultSorted()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 164
    iget-object v0, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->mContext:Landroid/content/Context;

    invoke-static {v0}, Lcom/android/camera/ui/tabedit/ModeCreate;->createDefaultTabModeDraw(Landroid/content/Context;)V

    .line 165
    invoke-virtual {p0}, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->initDefaultModeDatas()V

    .line 166
    iget-object v0, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->allDatas:Ljava/util/List;

    iget-object v1, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->topDefaultDatas:Ljava/util/List;

    iget-object v2, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->centerDefaultDatas:Ljava/util/List;

    iget-object p0, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->bottomDefaultDatas:Ljava/util/List;

    filled-new-array {v1, v2, p0}, [Ljava/util/List;

    move-result-object p0

    invoke-static {v0, p0}, Ljava/util/Collections;->addAll(Ljava/util/Collection;[Ljava/lang/Object;)Z

    goto :goto_0

    .line 168
    :cond_1
    iget-object v0, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->allDatas:Ljava/util/List;

    iget-object v1, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->topDatas:Ljava/util/List;

    iget-object v2, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->centerDatas:Ljava/util/List;

    iget-object p0, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->bottomDatas:Ljava/util/List;

    filled-new-array {v1, v2, p0}, [Ljava/util/List;

    move-result-object p0

    invoke-static {v0, p0}, Ljava/util/Collections;->addAll(Ljava/util/Collection;[Ljava/lang/Object;)Z

    :goto_0
    return-void
.end method

.method public initDefaultModeDatas()V
    .locals 6

    .line 232
    sget-object v0, Lcom/android/camera/ui/tabedit/ModeCreate;->CAMERA_TAB_MODE_MORE:Ljava/util/List;

    iget-object v1, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->centerDefaultDatas:Ljava/util/List;

    invoke-virtual {p0, v0, v1}, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->loadDatas(Ljava/util/List;Ljava/util/List;)V

    .line 235
    sget-object v0, Lcom/android/camera/ui/tabedit/ModeCreate;->CAMERA_TAB_MODE:Ljava/util/List;

    iget-object v1, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->bottomDefaultDatas:Ljava/util/List;

    invoke-virtual {p0, v0, v1}, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->loadDatas(Ljava/util/List;Ljava/util/List;)V

    .line 238
    iget-object v0, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->bottomDefaultDatas:Ljava/util/List;

    new-instance v1, Lcom/android/camera/ui/dragrecycleview/entity/Subject;

    const-string v2, "                                              "

    const/4 v3, -0x1

    const/4 v4, 0x0

    invoke-direct {v1, v2, v3, v4, v4}, Lcom/android/camera/ui/dragrecycleview/entity/Subject;-><init>(Ljava/lang/String;IIZ)V

    invoke-interface {v0, v4, v1}, Ljava/util/List;->add(ILjava/lang/Object;)V

    .line 239
    iget-object v0, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->bottomDefaultDatas:Ljava/util/List;

    new-instance v1, Lcom/android/camera/ui/dragrecycleview/entity/Subject;

    iget-object v2, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->mContext:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v5, 0x7f120268

    invoke-virtual {v2, v5}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    const/16 v5, 0x33

    invoke-direct {v1, v2, v5, v4, v4}, Lcom/android/camera/ui/dragrecycleview/entity/Subject;-><init>(Ljava/lang/String;IIZ)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 242
    iget-object p0, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->bottomDefaultDatas:Ljava/util/List;

    new-instance v0, Lcom/android/camera/ui/dragrecycleview/entity/Subject;

    const-string v1, "                                   "

    invoke-direct {v0, v1, v3, v4, v4}, Lcom/android/camera/ui/dragrecycleview/entity/Subject;-><init>(Ljava/lang/String;IIZ)V

    invoke-interface {p0, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public initModeDatas()V
    .locals 6

    .line 218
    sget-object v0, Lcom/android/camera/ui/tabedit/ModeCreate;->CAMERA_TAB_MODE_MORE:Ljava/util/List;

    iget-object v1, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->centerDatas:Ljava/util/List;

    invoke-virtual {p0, v0, v1}, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->loadDatas(Ljava/util/List;Ljava/util/List;)V

    .line 221
    sget-object v0, Lcom/android/camera/ui/tabedit/ModeCreate;->CAMERA_TAB_MODE:Ljava/util/List;

    iget-object v1, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->bottomDatas:Ljava/util/List;

    invoke-virtual {p0, v0, v1}, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->loadDatas(Ljava/util/List;Ljava/util/List;)V

    .line 224
    iget-object v0, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->bottomDatas:Ljava/util/List;

    new-instance v1, Lcom/android/camera/ui/dragrecycleview/entity/Subject;

    const-string v2, "                                              "

    const/4 v3, -0x1

    const/4 v4, 0x0

    invoke-direct {v1, v2, v3, v4, v4}, Lcom/android/camera/ui/dragrecycleview/entity/Subject;-><init>(Ljava/lang/String;IIZ)V

    invoke-interface {v0, v4, v1}, Ljava/util/List;->add(ILjava/lang/Object;)V

    .line 225
    iget-object v0, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->bottomDatas:Ljava/util/List;

    new-instance v1, Lcom/android/camera/ui/dragrecycleview/entity/Subject;

    iget-object v2, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->mContext:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v5, 0x7f120268

    invoke-virtual {v2, v5}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    const/16 v5, 0x33

    invoke-direct {v1, v2, v5, v4, v4}, Lcom/android/camera/ui/dragrecycleview/entity/Subject;-><init>(Ljava/lang/String;IIZ)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 228
    iget-object p0, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->bottomDatas:Ljava/util/List;

    new-instance v0, Lcom/android/camera/ui/dragrecycleview/entity/Subject;

    const-string v1, "                                   "

    invoke-direct {v0, v1, v3, v4, v4}, Lcom/android/camera/ui/dragrecycleview/entity/Subject;-><init>(Ljava/lang/String;IIZ)V

    invoke-interface {p0, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public initVideoAndPhotoTitles()V
    .locals 3

    .line 247
    sget-object p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->photoTitles:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->clear()V

    .line 248
    sget-object p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->videoTitles:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->clear()V

    const/4 p0, 0x0

    move v0, p0

    .line 257
    :goto_0
    sget-object v1, Lcom/android/camera/ui/tabedit/ModeCreate;->CAMERA_TAB_MODE:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_0

    .line 258
    sget-object v1, Lcom/android/camera/ui/tabedit/ModeCreate;->CAMERA_TAB_MODE:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/camera/ui/tabedit/CameraTabModeBean;

    .line 259
    sget-object v2, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->videoTitles:Ljava/util/List;

    invoke-virtual {v1}, Lcom/android/camera/ui/tabedit/CameraTabModeBean;->getTabModeName()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v2, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 261
    :cond_0
    :goto_1
    sget-object v0, Lcom/android/camera/ui/tabedit/ModeCreate;->CAMERA_TAB_MODE_MORE:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-ge p0, v0, :cond_1

    .line 262
    sget-object v0, Lcom/android/camera/ui/tabedit/ModeCreate;->CAMERA_TAB_MODE_MORE:Ljava/util/List;

    invoke-interface {v0, p0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/camera/ui/tabedit/CameraTabModeBean;

    .line 263
    sget-object v1, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->videoTitles:Ljava/util/List;

    invoke-virtual {v0}, Lcom/android/camera/ui/tabedit/CameraTabModeBean;->getTabModeName()Ljava/lang/String;

    move-result-object v0

    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 p0, p0, 0x1

    goto :goto_1

    :cond_1
    return-void
.end method

.method public initView()V
    .locals 9

    const-string v0, "DragTabRecycleView"

    const-string v1, "initView  ------ -start"

    .line 268
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const v0, 0x7f09027a

    .line 269
    invoke-virtual {p0, v0}, Landroid/widget/FrameLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->contentView:Landroid/view/View;

    const v0, 0x7f09008b

    .line 270
    invoke-virtual {p0, v0}, Landroid/widget/FrameLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageButton;

    iput-object v0, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->reloadBtn:Landroid/widget/ImageButton;

    const v0, 0x7f0902b1

    .line 271
    invoke-virtual {p0, v0}, Landroid/widget/FrameLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroidx/recyclerview/widget/RecyclerView;

    iput-object v0, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->horizontalRecycler:Landroidx/recyclerview/widget/RecyclerView;

    const v0, 0x7f090151

    .line 272
    invoke-virtual {p0, v0}, Landroid/widget/FrameLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/FrameLayout;

    iput-object v0, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->mDragBgFrameLayout:Landroid/widget/FrameLayout;

    .line 273
    iget-object v0, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f0602f7

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getColor(I)I

    move-result v0

    iput v0, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->mColorTextWhite:I

    .line 274
    iget-object v0, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f0602f3

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getColor(I)I

    move-result v0

    iput v0, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->mColorTextYellow:I

    .line 276
    new-instance v0, Lcom/android/camera/ui/dragrecycleview/base/adapter/BaseItemAdapter;

    invoke-direct {v0}, Lcom/android/camera/ui/dragrecycleview/base/adapter/BaseItemAdapter;-><init>()V

    iput-object v0, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->adapter:Lcom/android/camera/ui/dragrecycleview/base/adapter/BaseItemAdapter;

    .line 278
    new-instance v0, Landroidx/recyclerview/widget/GridLayoutManager;

    iget-object v1, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->mContext:Landroid/content/Context;

    iget v2, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->mGirdColumn:I

    invoke-direct {v0, v1, v2}, Landroidx/recyclerview/widget/GridLayoutManager;-><init>(Landroid/content/Context;I)V

    iput-object v0, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->topLayout:Landroidx/recyclerview/widget/RecyclerView$LayoutManager;

    .line 279
    new-instance v0, Landroidx/recyclerview/widget/GridLayoutManager;

    iget-object v1, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->mContext:Landroid/content/Context;

    iget v2, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->mGirdColumn:I

    invoke-direct {v0, v1, v2}, Landroidx/recyclerview/widget/GridLayoutManager;-><init>(Landroid/content/Context;I)V

    iput-object v0, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->centerLayout:Landroidx/recyclerview/widget/RecyclerView$LayoutManager;

    .line 280
    new-instance v0, Lcom/android/camera/ui/dragrecycleview/layoutmanager/CenterLayoutManager;

    iget-object v1, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->mContext:Landroid/content/Context;

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2, v2}, Lcom/android/camera/ui/dragrecycleview/layoutmanager/CenterLayoutManager;-><init>(Landroid/content/Context;IZ)V

    iput-object v0, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->bottomlayout:Landroidx/recyclerview/widget/RecyclerView$LayoutManager;

    .line 281
    iget-object v1, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->allLayouts:Ljava/util/List;

    iget-object v3, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->topLayout:Landroidx/recyclerview/widget/RecyclerView$LayoutManager;

    iget-object v4, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->centerLayout:Landroidx/recyclerview/widget/RecyclerView$LayoutManager;

    filled-new-array {v3, v4, v0}, [Landroidx/recyclerview/widget/RecyclerView$LayoutManager;

    move-result-object v0

    invoke-static {v1, v0}, Ljava/util/Collections;->addAll(Ljava/util/Collection;[Ljava/lang/Object;)Z

    .line 283
    iget-object v0, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->adapter:Lcom/android/camera/ui/dragrecycleview/base/adapter/BaseItemAdapter;

    new-instance v1, Lcom/android/camera/ui/dragrecycleview/base/item/UniqueItemManager;

    new-instance v3, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$RecyclerViewManager;

    iget-object v4, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->topDatas:Ljava/util/List;

    iget-object v5, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->topLayout:Landroidx/recyclerview/widget/RecyclerView$LayoutManager;

    const v6, 0x7f0c006b

    invoke-direct {v3, p0, v4, v5, v6}, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$RecyclerViewManager;-><init>(Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;Ljava/util/List;Landroidx/recyclerview/widget/RecyclerView$LayoutManager;I)V

    invoke-direct {v1, v3}, Lcom/android/camera/ui/dragrecycleview/base/item/UniqueItemManager;-><init>(Lcom/android/camera/ui/dragrecycleview/base/adapter/holder/ViewHolderManager;)V

    new-instance v3, Lcom/android/camera/ui/dragrecycleview/base/item/UniqueItemManager;

    new-instance v4, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$RecyclerViewManager;

    iget-object v5, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->centerDatas:Ljava/util/List;

    iget-object v7, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->centerLayout:Landroidx/recyclerview/widget/RecyclerView$LayoutManager;

    invoke-direct {v4, p0, v5, v7, v6}, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$RecyclerViewManager;-><init>(Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;Ljava/util/List;Landroidx/recyclerview/widget/RecyclerView$LayoutManager;I)V

    invoke-direct {v3, v4}, Lcom/android/camera/ui/dragrecycleview/base/item/UniqueItemManager;-><init>(Lcom/android/camera/ui/dragrecycleview/base/adapter/holder/ViewHolderManager;)V

    new-instance v4, Lcom/android/camera/ui/dragrecycleview/base/item/UniqueItemManager;

    new-instance v5, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$RecyclerViewManager;

    iget-object v6, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->bottomDatas:Ljava/util/List;

    iget-object v7, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->bottomlayout:Landroidx/recyclerview/widget/RecyclerView$LayoutManager;

    const v8, 0x7f0c006d

    invoke-direct {v5, p0, v6, v7, v8}, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$RecyclerViewManager;-><init>(Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;Ljava/util/List;Landroidx/recyclerview/widget/RecyclerView$LayoutManager;I)V

    invoke-direct {v4, v5}, Lcom/android/camera/ui/dragrecycleview/base/item/UniqueItemManager;-><init>(Lcom/android/camera/ui/dragrecycleview/base/adapter/holder/ViewHolderManager;)V

    filled-new-array {v1, v3, v4}, [Lcom/android/camera/ui/dragrecycleview/base/item/UniqueItemManager;

    move-result-object v1

    invoke-static {v1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/camera/ui/dragrecycleview/base/adapter/BaseItemAdapter;->addDataItems(Ljava/util/List;)V

    .line 287
    iget-object v0, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->horizontalRecycler:Landroidx/recyclerview/widget/RecyclerView;

    new-instance v1, Landroidx/recyclerview/widget/LinearLayoutManager;

    iget-object v3, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->mContext:Landroid/content/Context;

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4, v2}, Landroidx/recyclerview/widget/LinearLayoutManager;-><init>(Landroid/content/Context;IZ)V

    invoke-virtual {v0, v1}, Landroidx/recyclerview/widget/RecyclerView;->setLayoutManager(Landroidx/recyclerview/widget/RecyclerView$LayoutManager;)V

    .line 288
    iget-object v0, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->horizontalRecycler:Landroidx/recyclerview/widget/RecyclerView;

    iget-object v1, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->adapter:Lcom/android/camera/ui/dragrecycleview/base/adapter/BaseItemAdapter;

    invoke-virtual {v0, v1}, Landroidx/recyclerview/widget/RecyclerView;->setAdapter(Landroidx/recyclerview/widget/RecyclerView$Adapter;)V

    .line 291
    new-instance v0, Lcom/android/camera/ui/dragrecycleview/base/helper/ItemDragHelper;

    iget-object v1, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->horizontalRecycler:Landroidx/recyclerview/widget/RecyclerView;

    invoke-direct {v0, v1}, Lcom/android/camera/ui/dragrecycleview/base/helper/ItemDragHelper;-><init>(Landroidx/recyclerview/widget/RecyclerView;)V

    iput-object v0, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->dragHelper:Lcom/android/camera/ui/dragrecycleview/base/helper/ItemDragHelper;

    .line 292
    new-instance v1, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$OnBaseDragListener;

    invoke-direct {v1, p0}, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$OnBaseDragListener;-><init>(Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;)V

    invoke-virtual {v0, v1}, Lcom/android/camera/ui/dragrecycleview/base/helper/ItemDragHelper;->setOnItemDragListener(Lcom/android/camera/ui/dragrecycleview/base/listener/OnItemDragListener;)V

    .line 294
    new-instance v0, Lcom/android/camera/ui/dragrecycleview/base/helper/ViewScaleHelper;

    invoke-direct {v0}, Lcom/android/camera/ui/dragrecycleview/base/helper/ViewScaleHelper;-><init>()V

    iput-object v0, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->scaleHelper:Lcom/android/camera/ui/dragrecycleview/base/helper/ViewScaleHelper;

    .line 296
    iget-object v1, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->contentView:Landroid/view/View;

    invoke-virtual {v0, v1}, Lcom/android/camera/ui/dragrecycleview/base/helper/ViewScaleHelper;->setContentView(Landroid/view/View;)V

    .line 298
    iget-object v0, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->scaleHelper:Lcom/android/camera/ui/dragrecycleview/base/helper/ViewScaleHelper;

    iget-object v1, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->horizontalRecycler:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {v0, v1}, Lcom/android/camera/ui/dragrecycleview/base/helper/ViewScaleHelper;->setHorizontalView(Landroid/view/View;)V

    .line 300
    invoke-static {}, Lcom/android/camera/ui/tabedit/ModeCreate;->getSortedStr()Ljava/lang/String;

    move-result-object v0

    invoke-static {}, Lcom/android/camera/ui/tabedit/ModeCreate;->getDefaultSorted()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 301
    iget-object v0, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->reloadBtn:Landroid/widget/ImageButton;

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Landroid/widget/ImageButton;->setVisibility(I)V

    goto :goto_0

    .line 303
    :cond_0
    iget-object v0, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->reloadBtn:Landroid/widget/ImageButton;

    invoke-virtual {v0, v2}, Landroid/widget/ImageButton;->setVisibility(I)V

    .line 305
    :goto_0
    iget-object v0, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->reloadBtn:Landroid/widget/ImageButton;

    new-instance v1, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$1;

    invoke-direct {v1, p0}, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$1;-><init>(Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;)V

    invoke-virtual {v0, v1}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 312
    new-instance v0, Landroid/graphics/Point;

    iget v1, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->mScreenWidth:I

    div-int/lit8 v1, v1, 0x2

    add-int/lit8 v1, v1, 0x5

    iget v2, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->itemSpacesTop:I

    invoke-direct {v0, v1, v2}, Landroid/graphics/Point;-><init>(II)V

    iput-object v0, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->mCenterPoint:Landroid/graphics/Point;

    .line 313
    new-instance v0, Landroid/graphics/Point;

    iget v1, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->mScreenWidth:I

    div-int/lit8 v1, v1, 0x2

    iget v2, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->itemSpacesTop:I

    invoke-direct {v0, v1, v2}, Landroid/graphics/Point;-><init>(II)V

    iput-object v0, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->mCenterPoint2:Landroid/graphics/Point;

    .line 314
    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    iput-object v0, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->isLoadView:Ljava/lang/Boolean;

    return-void
.end method

.method public isLoadDragTabView()Ljava/lang/Boolean;
    .locals 0

    .line 137
    iget-object p0, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->isLoadView:Ljava/lang/Boolean;

    return-object p0
.end method

.method public loadDatas(Ljava/util/List;Ljava/util/List;)V
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/android/camera/ui/tabedit/CameraTabModeBean;",
            ">;",
            "Ljava/util/List<",
            "Lcom/android/camera/ui/dragrecycleview/entity/Subject;",
            ">;)V"
        }
    .end annotation

    .line 208
    invoke-interface {p2}, Ljava/util/List;->clear()V

    .line 209
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    if-lez v0, :cond_0

    const/4 v0, 0x0

    .line 210
    :goto_0
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_0

    .line 211
    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/camera/ui/tabedit/CameraTabModeBean;

    .line 212
    new-instance v2, Lcom/android/camera/ui/dragrecycleview/entity/Subject;

    iget-object v3, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->noMoveTitles:[Ljava/lang/String;

    invoke-static {v3}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v3

    invoke-virtual {v1}, Lcom/android/camera/ui/tabedit/CameraTabModeBean;->getTabModeName()Ljava/lang/String;

    move-result-object v4

    invoke-interface {v3, v4}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v3

    xor-int/lit8 v3, v3, 0x1

    invoke-direct {v2, v1, v3}, Lcom/android/camera/ui/dragrecycleview/entity/Subject;-><init>(Lcom/android/camera/ui/tabedit/CameraTabModeBean;Z)V

    invoke-interface {p2, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public refreshDatas()V
    .locals 5

    const-string v0, "DragTabRecycleView"

    const-string v1, "refreshDatas---------------start"

    .line 173
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 175
    iget-object v0, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->isLoadView:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_6

    .line 176
    iget-object v0, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->mContext:Landroid/content/Context;

    invoke-static {v0}, Lcom/android/camera/ui/tabedit/ModeCreate;->createTabModeDraw(Landroid/content/Context;)V

    .line 177
    invoke-virtual {p0}, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->initModeDatas()V

    const/4 v0, 0x0

    move v1, v0

    .line 178
    :goto_0
    iget-object v2, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->horizontalRecycler:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {v2}, Landroidx/recyclerview/widget/RecyclerView;->getAdapter()Landroidx/recyclerview/widget/RecyclerView$Adapter;

    move-result-object v2

    invoke-virtual {v2}, Landroidx/recyclerview/widget/RecyclerView$Adapter;->getItemCount()I

    move-result v2

    if-ge v1, v2, :cond_4

    .line 179
    iget-object v2, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->horizontalRecycler:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {v2, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    if-eqz v2, :cond_3

    const v3, 0x7f09019c

    .line 181
    invoke-virtual {v2, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroidx/recyclerview/widget/RecyclerView;

    .line 182
    invoke-virtual {v2}, Landroidx/recyclerview/widget/RecyclerView;->getAdapter()Landroidx/recyclerview/widget/RecyclerView$Adapter;

    move-result-object v2

    check-cast v2, Lcom/android/camera/ui/dragrecycleview/base/adapter/BaseItemAdapter;

    if-eqz v1, :cond_2

    const/4 v3, 0x1

    if-eq v1, v3, :cond_1

    const/4 v3, 0x2

    if-eq v1, v3, :cond_0

    goto :goto_1

    .line 191
    :cond_0
    iget-object v3, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->bottomDatas:Ljava/util/List;

    iget-object v4, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->bottomlayout:Landroidx/recyclerview/widget/RecyclerView$LayoutManager;

    invoke-virtual {p0, v3, v4}, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->getItemList(Ljava/util/List;Landroidx/recyclerview/widget/RecyclerView$LayoutManager;)Ljava/util/List;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/android/camera/ui/dragrecycleview/base/adapter/BaseItemAdapter;->setDataItems(Ljava/util/List;)V

    goto :goto_1

    .line 188
    :cond_1
    iget-object v3, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->centerDatas:Ljava/util/List;

    iget-object v4, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->centerLayout:Landroidx/recyclerview/widget/RecyclerView$LayoutManager;

    invoke-virtual {p0, v3, v4}, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->getItemList(Ljava/util/List;Landroidx/recyclerview/widget/RecyclerView$LayoutManager;)Ljava/util/List;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/android/camera/ui/dragrecycleview/base/adapter/BaseItemAdapter;->setDataItems(Ljava/util/List;)V

    goto :goto_1

    .line 185
    :cond_2
    iget-object v3, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->topDatas:Ljava/util/List;

    iget-object v4, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->topLayout:Landroidx/recyclerview/widget/RecyclerView$LayoutManager;

    invoke-virtual {p0, v3, v4}, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->getItemList(Ljava/util/List;Landroidx/recyclerview/widget/RecyclerView$LayoutManager;)Ljava/util/List;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/android/camera/ui/dragrecycleview/base/adapter/BaseItemAdapter;->setDataItems(Ljava/util/List;)V

    :cond_3
    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 198
    :cond_4
    invoke-static {}, Lcom/android/camera/ui/tabedit/ModeCreate;->getSortedStr()Ljava/lang/String;

    move-result-object v1

    invoke-static {}, Lcom/android/camera/ui/tabedit/ModeCreate;->getDefaultSorted()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_5

    .line 199
    iget-object p0, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->reloadBtn:Landroid/widget/ImageButton;

    const/4 v0, 0x4

    invoke-virtual {p0, v0}, Landroid/widget/ImageButton;->setVisibility(I)V

    goto :goto_2

    .line 201
    :cond_5
    iget-object p0, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->reloadBtn:Landroid/widget/ImageButton;

    invoke-virtual {p0, v0}, Landroid/widget/ImageButton;->setVisibility(I)V

    :cond_6
    :goto_2
    return-void
.end method

.method public saveSortedStr(Ljava/lang/String;)V
    .locals 2

    .line 862
    invoke-static {p1}, Lcom/android/camera/ui/tabedit/ModeCreate;->saveSortedStr(Ljava/lang/String;)V

    .line 863
    invoke-static {}, Lcom/android/camera/ui/tabedit/ModeCreate;->getDefaultSorted()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    const/4 v0, 0x0

    if-eqz p1, :cond_0

    .line 864
    iget-object p1, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->reloadBtn:Landroid/widget/ImageButton;

    const/4 v1, 0x4

    invoke-virtual {p1, v1}, Landroid/widget/ImageButton;->setVisibility(I)V

    goto :goto_0

    .line 866
    :cond_0
    iget-object p1, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->reloadBtn:Landroid/widget/ImageButton;

    invoke-virtual {p1, v0}, Landroid/widget/ImageButton;->setVisibility(I)V

    .line 868
    :goto_0
    iget-object p1, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->mContext:Landroid/content/Context;

    invoke-static {p1}, Lcom/android/camera/ui/tabedit/ModeCreate;->createTabModeDraw(Landroid/content/Context;)V

    .line 869
    iget-object p1, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->mContext:Landroid/content/Context;

    check-cast p1, Lcom/android/camera/CameraActivity;

    invoke-virtual {p1}, Lcom/android/camera/CameraActivity;->getAnimationManager()Lcom/android/camera/AnimationManager;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/camera/AnimationManager;->reCreateModeTab()V

    .line 870
    iget-object p0, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->mContext:Landroid/content/Context;

    check-cast p0, Lcom/android/camera/CameraActivity;

    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getAnimationManager()Lcom/android/camera/AnimationManager;

    move-result-object p0

    iput-boolean v0, p0, Lcom/android/camera/AnimationManager;->mFirstLocated:Z

    return-void
.end method

.method public scrollToMoreTab()V
    .locals 4

    .line 330
    new-instance v0, Landroid/os/Handler;

    invoke-direct {v0}, Landroid/os/Handler;-><init>()V

    new-instance v1, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$2;

    invoke-direct {v1, p0}, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$2;-><init>(Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;)V

    const-wide/16 v2, 0xc8

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method public setOnCloseListener(Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$OnCloseListener;)V
    .locals 0

    .line 875
    iput-object p1, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->mCloseListener:Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$OnCloseListener;

    return-void
.end method

.method public setOrientation(I)V
    .locals 5

    .line 318
    iget-object v0, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->centerLayout:Landroidx/recyclerview/widget/RecyclerView$LayoutManager;

    if-eqz v0, :cond_1

    .line 319
    invoke-virtual {v0}, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;->getChildCount()I

    move-result v0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_1

    .line 321
    iget-object v2, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->centerLayout:Landroidx/recyclerview/widget/RecyclerView$LayoutManager;

    invoke-virtual {v2, v1}, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Lcom/android/camera/ui/RotateAnimLayout;

    if-eqz v2, :cond_0

    rsub-int v3, p1, 0x168

    .line 323
    rem-int/lit16 v3, v3, 0x168

    const/4 v4, 0x1

    invoke-virtual {v2, v3, v4}, Lcom/android/camera/ui/RotateAnimLayout;->setOrientation(IZ)V

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method public showRecyclerViewGroupTitle()V
    .locals 5

    const/4 v0, 0x0

    move v1, v0

    .line 904
    :goto_0
    iget-object v2, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->horizontalRecycler:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {v2}, Landroidx/recyclerview/widget/RecyclerView;->getAdapter()Landroidx/recyclerview/widget/RecyclerView$Adapter;

    move-result-object v2

    invoke-virtual {v2}, Landroidx/recyclerview/widget/RecyclerView$Adapter;->getItemCount()I

    move-result v2

    if-ge v1, v2, :cond_1

    .line 905
    iget-object v2, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->horizontalRecycler:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {v2, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    const v3, 0x7f09019c

    .line 906
    invoke-virtual {v2, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroidx/recyclerview/widget/RecyclerView;

    .line 907
    invoke-virtual {v3}, Landroidx/recyclerview/widget/RecyclerView;->getAdapter()Landroidx/recyclerview/widget/RecyclerView$Adapter;

    move-result-object v3

    invoke-virtual {v3}, Landroidx/recyclerview/widget/RecyclerView$Adapter;->getItemCount()I

    move-result v3

    const v4, 0x7f09019a

    if-nez v3, :cond_0

    .line 908
    invoke-virtual {v2, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    const/16 v3, 0x8

    invoke-virtual {v2, v3}, Landroid/view/View;->setVisibility(I)V

    goto :goto_1

    .line 910
    :cond_0
    invoke-virtual {v2, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v2, v0}, Landroid/view/View;->setVisibility(I)V

    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method
