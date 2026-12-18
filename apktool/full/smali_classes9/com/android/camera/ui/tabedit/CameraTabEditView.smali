.class public Lcom/android/camera/ui/tabedit/CameraTabEditView;
.super Landroid/view/View;
.source "CameraTabEditView.java"


# static fields
.field private static INDEX_LINE_TITLE_FIRST:I = 0x0

.field private static INDEX_LINE_TITLE_MORE:I = 0x1

.field public static final TAG:Ljava/lang/String; = "CAM_CameraTabEditView"

.field public static isLongClickModule:Z = false


# instance fields
.field private firstLines:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private isCanEdit:Z

.field isUpdateRange:Z

.field private mActivity:Lcom/android/camera/CameraActivity;

.field private mBitmapPaint:Landroid/graphics/Paint;

.field private mCameraTabEditFirstBeans:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/android/camera/ui/tabedit/CameraTabModeBean;",
            ">;"
        }
    .end annotation
.end field

.field private mCameraTabEditMoreBeans:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/android/camera/ui/tabedit/CameraTabModeBean;",
            ">;"
        }
    .end annotation
.end field

.field private mCameraTabModeFirstDraws:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/android/camera/ui/tabedit/CameraTabEditDraw;",
            ">;"
        }
    .end annotation
.end field

.field private mCameraTabModeMoreDraws:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/android/camera/ui/tabedit/CameraTabEditDraw;",
            ">;"
        }
    .end annotation
.end field

.field private mCameraTabModeRectFirstMap:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/Integer;",
            "Landroid/graphics/RectF;",
            ">;"
        }
    .end annotation
.end field

.field private mCameraTabModeRectMoreMap:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/Integer;",
            "Landroid/graphics/RectF;",
            ">;"
        }
    .end annotation
.end field

.field private mCameraTabModeRectTextFirstMap:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/Integer;",
            "Landroid/graphics/RectF;",
            ">;"
        }
    .end annotation
.end field

.field private mCameraTabModeRectTextMoreMap:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/Integer;",
            "Landroid/graphics/RectF;",
            ">;"
        }
    .end annotation
.end field

.field private mCameraTabModeRectTitleMap:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/Integer;",
            "Landroid/graphics/RectF;",
            ">;"
        }
    .end annotation
.end field

.field private mCameraTabModeTitlePerDraws:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/android/camera/ui/tabedit/CameraTabTitleDraw;",
            ">;"
        }
    .end annotation
.end field

.field private mContext:Landroid/content/Context;

.field private mEveryLineHeight:F

.field mIsUpdateTranslateWholeView:Z

.field private mLineDividerPaint:Landroid/graphics/Paint;

.field private mLineTabModePerWidthRange:F

.field private mLineTabModePerWidthRangeOffset:F

.field private mMarginLeft:I

.field private mMarginRight:I

.field private mModeActionFirst:Lcom/android/camera/ui/tabedit/ModeAction;

.field private mModeActionMore:Lcom/android/camera/ui/tabedit/ModeAction;

.field private mStartTouchLineIsFirstLine:Z

.field private mTabModeDrawImageSize:I

.field private mTabModeFirstLineTopDistance:I

.field private mTabModeHeight:I

.field private mTabModeIndexBefore:I

.field private mTabModeIndexMove:I

.field private mTabModeIndexOtherLine:I

.field private mTabModeIndexOtherLineBefore:I

.field private mTabModeLineDistance:I

.field private mTabModeMoreLineDivider:F

.field private mTabModeMoreLineTopDistance:I

.field private mTabModePerCount:I

.field private mTabModeRectBefore:Landroid/graphics/RectF;

.field private mTabModeRegionIndex:I

.field private mTabModeSelected:Lcom/android/camera/ui/tabedit/CameraTabEditDraw;

.field private mTabModeTextRectBefore:Landroid/graphics/RectF;

.field private mTabModeTextTop:I

.field private mTabModeTitleFirstLineDividerTop:I

.field private mTabModeTitleFirstTop:I

.field private mTabModeTitleMoreTop:I

.field private mTabModeWidth:I

.field private mTextPaint:Landroid/graphics/Paint;

.field private mTextTitlePaint:Landroid/graphics/Paint;

.field mTranslateWholeViewValueAnimator:Landroid/animation/ValueAnimator;

.field private mTwoTextPaint:Landroid/graphics/Paint;

.field private mViewHeight:I

.field private mViewModeRangeHeight:I

.field private mViewTouchMoveBaseTop:F

.field private mViewWidth:I

.field private moveTouchPrefX:F

.field private moveTouchPrefY:F

.field private moveTouchX:F

.field private moveTouchY:F

.field private startTouchX:F

.field private startTouchY:F

.field timer:Ljava/util/Timer;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    .line 0
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    const/4 v0, 0x0

    .line 123
    invoke-direct {p0, p1, v0}, Lcom/android/camera/ui/tabedit/CameraTabEditView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1
    .param p2    # Landroid/util/AttributeSet;
        .annotation build Landroidx/annotation/Nullable;
        .end annotation
    .end param

    const/4 v0, 0x0

    .line 127
    invoke-direct {p0, p1, p2, v0}, Lcom/android/camera/ui/tabedit/CameraTabEditView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0
    .param p2    # Landroid/util/AttributeSet;
        .annotation build Landroidx/annotation/Nullable;
        .end annotation
    .end param

    .line 131
    invoke-direct {p0, p1, p2, p3}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 67
    new-instance p2, Ljava/util/ArrayList;

    invoke-direct {p2}, Ljava/util/ArrayList;-><init>()V

    iput-object p2, p0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mCameraTabModeTitlePerDraws:Ljava/util/List;

    .line 68
    new-instance p2, Ljava/util/ArrayList;

    invoke-direct {p2}, Ljava/util/ArrayList;-><init>()V

    iput-object p2, p0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mCameraTabModeFirstDraws:Ljava/util/List;

    .line 69
    new-instance p2, Ljava/util/ArrayList;

    invoke-direct {p2}, Ljava/util/ArrayList;-><init>()V

    iput-object p2, p0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mCameraTabEditFirstBeans:Ljava/util/List;

    .line 70
    new-instance p2, Ljava/util/ArrayList;

    invoke-direct {p2}, Ljava/util/ArrayList;-><init>()V

    iput-object p2, p0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mCameraTabModeMoreDraws:Ljava/util/List;

    .line 71
    new-instance p2, Ljava/util/ArrayList;

    invoke-direct {p2}, Ljava/util/ArrayList;-><init>()V

    iput-object p2, p0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mCameraTabEditMoreBeans:Ljava/util/List;

    .line 72
    new-instance p2, Ljava/util/ArrayList;

    invoke-direct {p2}, Ljava/util/ArrayList;-><init>()V

    iput-object p2, p0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->firstLines:Ljava/util/List;

    .line 74
    new-instance p2, Ljava/util/HashMap;

    invoke-direct {p2}, Ljava/util/HashMap;-><init>()V

    iput-object p2, p0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mCameraTabModeRectTitleMap:Ljava/util/HashMap;

    .line 75
    new-instance p2, Ljava/util/HashMap;

    invoke-direct {p2}, Ljava/util/HashMap;-><init>()V

    iput-object p2, p0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mCameraTabModeRectFirstMap:Ljava/util/HashMap;

    .line 76
    new-instance p2, Ljava/util/HashMap;

    invoke-direct {p2}, Ljava/util/HashMap;-><init>()V

    iput-object p2, p0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mCameraTabModeRectTextFirstMap:Ljava/util/HashMap;

    .line 77
    new-instance p2, Ljava/util/HashMap;

    invoke-direct {p2}, Ljava/util/HashMap;-><init>()V

    iput-object p2, p0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mCameraTabModeRectMoreMap:Ljava/util/HashMap;

    .line 78
    new-instance p2, Ljava/util/HashMap;

    invoke-direct {p2}, Ljava/util/HashMap;-><init>()V

    iput-object p2, p0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mCameraTabModeRectTextMoreMap:Ljava/util/HashMap;

    const/4 p2, 0x3

    .line 83
    iput p2, p0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mTabModePerCount:I

    const/4 p2, 0x0

    .line 108
    iput p2, p0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mViewTouchMoveBaseTop:F

    const/4 p2, -0x1

    .line 115
    iput p2, p0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mTabModeIndexOtherLine:I

    .line 116
    iput p2, p0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mTabModeIndexOtherLineBefore:I

    const/4 p2, 0x0

    .line 117
    iput p2, p0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mTabModeRegionIndex:I

    .line 118
    iput-boolean p2, p0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mStartTouchLineIsFirstLine:Z

    const/4 p3, 0x0

    .line 456
    iput-object p3, p0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->timer:Ljava/util/Timer;

    .line 829
    iput-boolean p2, p0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mIsUpdateTranslateWholeView:Z

    const/4 p3, 0x1

    .line 842
    iput-boolean p3, p0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->isUpdateRange:Z

    .line 868
    iput-boolean p2, p0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->isCanEdit:Z

    .line 133
    iput-object p1, p0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mContext:Landroid/content/Context;

    .line 134
    invoke-direct {p0, p1}, Lcom/android/camera/ui/tabedit/CameraTabEditView;->init(Landroid/content/Context;)V

    return-void
.end method

.method static synthetic access$000(Lcom/android/camera/ui/tabedit/CameraTabEditView;)Lcom/android/camera/ui/tabedit/CameraTabEditDraw;
    .locals 0

    .line 56
    iget-object p0, p0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mTabModeSelected:Lcom/android/camera/ui/tabedit/CameraTabEditDraw;

    return-object p0
.end method

.method static synthetic access$102(Lcom/android/camera/ui/tabedit/CameraTabEditView;F)F
    .locals 0

    .line 56
    iput p1, p0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mViewTouchMoveBaseTop:F

    return p1
.end method

.method static synthetic access$200(Lcom/android/camera/ui/tabedit/CameraTabEditView;)V
    .locals 0

    .line 56
    invoke-direct {p0}, Lcom/android/camera/ui/tabedit/CameraTabEditView;->resetDrawRects()V

    return-void
.end method

.method private getSelectedTabModeFirstIndex(FF)I
    .locals 1

    const/4 v0, 0x0

    .line 771
    invoke-direct {p0, p1, p2, v0}, Lcom/android/camera/ui/tabedit/CameraTabEditView;->getSelectedTabModeFirstIndex(FFZ)I

    move-result p0

    return p0
.end method

.method private getSelectedTabModeFirstIndex(FFZ)I
    .locals 6

    .line 775
    iget-object v0, p0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mCameraTabModeRectFirstMap:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->entrySet()Ljava/util/Set;

    move-result-object v0

    .line 776
    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    const/4 v3, -0x1

    if-eqz v2, :cond_4

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    .line 777
    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/graphics/RectF;

    invoke-virtual {v4, p1, p2}, Landroid/graphics/RectF;->contains(FF)Z

    move-result v4

    if-eqz v4, :cond_0

    if-nez p3, :cond_1

    .line 778
    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Integer;

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    invoke-interface {v0}, Ljava/util/Set;->size()I

    move-result v5

    add-int/lit8 v5, v5, -0x1

    if-eq v4, v5, :cond_0

    .line 779
    :cond_1
    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    .line 780
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p2

    iget-object p3, p0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mCameraTabModeFirstDraws:Ljava/util/List;

    invoke-interface {p3}, Ljava/util/List;->size()I

    move-result p3

    if-ge p2, p3, :cond_3

    .line 781
    iget-object p0, p0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mCameraTabModeFirstDraws:Ljava/util/List;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p2

    invoke-interface {p0, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/camera/ui/tabedit/CameraTabEditDraw;

    invoke-virtual {p0}, Lcom/android/camera/ui/tabedit/CameraTabEditDraw;->getTabModeBean()Lcom/android/camera/ui/tabedit/CameraTabModeBean;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/camera/ui/tabedit/CameraTabModeBean;->isTabModeFixed()Z

    move-result p0

    if-eqz p0, :cond_2

    goto :goto_0

    .line 782
    :cond_2
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result v3

    :goto_0
    return v3

    .line 784
    :cond_3
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p0

    return p0

    :cond_4
    return v3
.end method

.method private getSelectedTabModeMoreIndex(FF)I
    .locals 1

    const/4 v0, 0x0

    .line 756
    invoke-direct {p0, p1, p2, v0}, Lcom/android/camera/ui/tabedit/CameraTabEditView;->getSelectedTabModeMoreIndex(FFZ)I

    move-result p0

    return p0
.end method

.method private getSelectedTabModeMoreIndex(FFZ)I
    .locals 4

    .line 760
    iget-object p0, p0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mCameraTabModeRectMoreMap:Ljava/util/HashMap;

    invoke-virtual {p0}, Ljava/util/HashMap;->entrySet()Ljava/util/Set;

    move-result-object p0

    .line 761
    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    .line 762
    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/graphics/RectF;

    invoke-virtual {v2, p1, p2}, Landroid/graphics/RectF;->contains(FF)Z

    move-result v2

    if-eqz v2, :cond_0

    if-nez p3, :cond_1

    .line 763
    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    invoke-interface {p0}, Ljava/util/Set;->size()I

    move-result v3

    add-int/lit8 v3, v3, -0x1

    if-eq v2, v3, :cond_0

    .line 764
    :cond_1
    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    return p0

    :cond_2
    const/4 p0, -0x1

    return p0
.end method

.method private init(Landroid/content/Context;)V
    .locals 1

    const-string p1, "CAM_CameraTabEditView"

    const-string v0, "CameraTabEditView init"

    .line 138
    invoke-static {p1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 139
    invoke-direct {p0}, Lcom/android/camera/ui/tabedit/CameraTabEditView;->initPaint()V

    return-void
.end method

.method private initPaint()V
    .locals 5

    .line 147
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    iput-object v0, p0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mBitmapPaint:Landroid/graphics/Paint;

    const/4 v1, 0x1

    .line 148
    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 149
    iget-object v0, p0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mBitmapPaint:Landroid/graphics/Paint;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setDither(Z)V

    .line 150
    iget-object v0, p0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mBitmapPaint:Landroid/graphics/Paint;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setFilterBitmap(Z)V

    .line 152
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    iput-object v0, p0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mTextPaint:Landroid/graphics/Paint;

    .line 153
    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 154
    iget-object v0, p0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mTextPaint:Landroid/graphics/Paint;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setDither(Z)V

    .line 155
    iget-object v0, p0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mTextPaint:Landroid/graphics/Paint;

    iget-object v2, p0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mContext:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f07047d

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v2

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 156
    iget-object v0, p0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mTextPaint:Landroid/graphics/Paint;

    const/4 v2, -0x1

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 157
    iget-object v0, p0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mTextPaint:Landroid/graphics/Paint;

    sget-object v4, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v0, v4}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 159
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    iput-object v0, p0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mTwoTextPaint:Landroid/graphics/Paint;

    .line 160
    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 161
    iget-object v0, p0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mTwoTextPaint:Landroid/graphics/Paint;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setDither(Z)V

    .line 162
    iget-object v0, p0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mTwoTextPaint:Landroid/graphics/Paint;

    iget-object v4, p0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mContext:Landroid/content/Context;

    invoke-virtual {v4}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    invoke-virtual {v4, v3}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v3

    invoke-virtual {v0, v3}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 163
    iget-object v0, p0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mTwoTextPaint:Landroid/graphics/Paint;

    const v3, 0x4dffffff    # 5.3687088E8f

    invoke-virtual {v0, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 164
    iget-object v0, p0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mTwoTextPaint:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v0, v3}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 166
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    iput-object v0, p0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mTextTitlePaint:Landroid/graphics/Paint;

    .line 167
    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 168
    iget-object v0, p0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mTextTitlePaint:Landroid/graphics/Paint;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setDither(Z)V

    .line 169
    iget-object v0, p0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mTextTitlePaint:Landroid/graphics/Paint;

    iget-object v3, p0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mContext:Landroid/content/Context;

    invoke-virtual {v3}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    const v4, 0x7f07047e

    invoke-virtual {v3, v4}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v3

    invoke-virtual {v0, v3}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 170
    iget-object v0, p0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mTextTitlePaint:Landroid/graphics/Paint;

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 171
    iget-object v0, p0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mTextTitlePaint:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    invoke-virtual {v0, v3}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 173
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    iput-object v0, p0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mLineDividerPaint:Landroid/graphics/Paint;

    .line 174
    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 175
    iget-object v0, p0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mLineDividerPaint:Landroid/graphics/Paint;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setDither(Z)V

    .line 176
    iget-object v0, p0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mLineDividerPaint:Landroid/graphics/Paint;

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 177
    iget-object p0, p0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mLineDividerPaint:Landroid/graphics/Paint;

    invoke-virtual {p0, v2}, Landroid/graphics/Paint;->setColor(I)V

    return-void
.end method

.method private initSize()V
    .locals 2

    .line 211
    iget-object v0, p0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f070478

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v0

    iput v0, p0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mMarginLeft:I

    .line 212
    iget-object v0, p0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f070479

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v0

    iput v0, p0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mMarginRight:I

    .line 215
    iget-object v0, p0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f070482

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v0

    iput v0, p0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mTabModeTitleFirstTop:I

    .line 216
    iget-object v0, p0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f070476

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v0

    iput v0, p0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mTabModeFirstLineTopDistance:I

    .line 218
    iget-object v0, p0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f070475

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v0

    iput v0, p0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mTabModeTitleFirstLineDividerTop:I

    .line 220
    iget-object v0, p0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f070483

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v0

    iput v0, p0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mTabModeTitleMoreTop:I

    .line 221
    iget-object v0, p0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f070481

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v0

    iput v0, p0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mTabModeMoreLineTopDistance:I

    .line 223
    iget-object v0, p0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f070477

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v0

    iput v0, p0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mTabModeLineDistance:I

    .line 224
    iget-object v0, p0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f070480

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v0

    iput v0, p0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mTabModeWidth:I

    .line 225
    iget-object v0, p0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f07047b

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v0

    iput v0, p0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mTabModeHeight:I

    .line 226
    iget-object v0, p0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f07047f

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v0

    iput v0, p0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mTabModeTextTop:I

    .line 227
    iget-object v0, p0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f07047c

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v0

    iput v0, p0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mTabModeDrawImageSize:I

    .line 229
    invoke-virtual {p0}, Lcom/android/camera/ui/tabedit/CameraTabEditView;->resetSize()V

    .line 231
    invoke-direct {p0}, Lcom/android/camera/ui/tabedit/CameraTabEditView;->resetDrawRects()V

    return-void
.end method

.method private resetDrawRects()V
    .locals 5

    .line 265
    iget-object v0, p0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mCameraTabModeFirstDraws:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/camera/ui/tabedit/CameraTabEditDraw;

    .line 266
    iget-object v2, p0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mCameraTabModeFirstDraws:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result v2

    .line 267
    iget v3, p0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mTabModeDrawImageSize:I

    invoke-virtual {v1, v3}, Lcom/android/camera/ui/tabedit/CameraTabEditDraw;->setImageDrawWidth(I)V

    .line 268
    iget-object v3, p0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mCameraTabModeRectFirstMap:Ljava/util/HashMap;

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/graphics/RectF;

    invoke-virtual {v1, v3}, Lcom/android/camera/ui/tabedit/CameraTabEditDraw;->setTabModeRect(Landroid/graphics/RectF;)V

    .line 269
    iget-object v3, p0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mCameraTabModeRectTextFirstMap:Ljava/util/HashMap;

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/graphics/RectF;

    invoke-virtual {v1, v2}, Lcom/android/camera/ui/tabedit/CameraTabEditDraw;->setTabModeTextRect(Landroid/graphics/RectF;)V

    goto :goto_0

    .line 272
    :cond_0
    iget-object v0, p0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mCameraTabModeMoreDraws:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/camera/ui/tabedit/CameraTabEditDraw;

    .line 273
    iget-object v2, p0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mCameraTabModeMoreDraws:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result v2

    .line 274
    iget v3, p0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mTabModeDrawImageSize:I

    invoke-virtual {v1, v3}, Lcom/android/camera/ui/tabedit/CameraTabEditDraw;->setImageDrawWidth(I)V

    .line 275
    iget-object v3, p0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mCameraTabModeRectMoreMap:Ljava/util/HashMap;

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/graphics/RectF;

    invoke-virtual {v1, v3}, Lcom/android/camera/ui/tabedit/CameraTabEditDraw;->setTabModeRect(Landroid/graphics/RectF;)V

    .line 276
    iget-object v3, p0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mCameraTabModeRectTextMoreMap:Ljava/util/HashMap;

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/graphics/RectF;

    invoke-virtual {v1, v2}, Lcom/android/camera/ui/tabedit/CameraTabEditDraw;->setTabModeTextRect(Landroid/graphics/RectF;)V

    goto :goto_1

    .line 279
    :cond_1
    iget-object v0, p0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mCameraTabModeTitlePerDraws:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_2
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/camera/ui/tabedit/CameraTabTitleDraw;

    .line 280
    iget-object v2, p0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mCameraTabModeTitlePerDraws:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result v2

    .line 281
    iget-object v3, p0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mCameraTabModeRectTitleMap:Ljava/util/HashMap;

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/graphics/RectF;

    invoke-virtual {v1, v2}, Lcom/android/camera/ui/tabedit/CameraTabTitleDraw;->setRange(Landroid/graphics/RectF;)V

    goto :goto_2

    :cond_2
    return-void
.end method

.method private resetDrawRectsTouchMoving()V
    .locals 5

    .line 315
    iget-object v0, p0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mCameraTabModeFirstDraws:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/camera/ui/tabedit/CameraTabEditDraw;

    .line 316
    iget-object v2, p0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mTabModeSelected:Lcom/android/camera/ui/tabedit/CameraTabEditDraw;

    if-eqz v2, :cond_0

    if-ne v1, v2, :cond_0

    goto :goto_0

    .line 319
    :cond_0
    iget-object v2, p0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mCameraTabModeFirstDraws:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result v2

    .line 320
    iget-object v3, p0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mCameraTabModeRectFirstMap:Ljava/util/HashMap;

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/graphics/RectF;

    invoke-virtual {v1, v3}, Lcom/android/camera/ui/tabedit/CameraTabEditDraw;->setTabModeRect(Landroid/graphics/RectF;)V

    .line 321
    iget-object v3, p0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mCameraTabModeRectTextFirstMap:Ljava/util/HashMap;

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/graphics/RectF;

    invoke-virtual {v1, v2}, Lcom/android/camera/ui/tabedit/CameraTabEditDraw;->setTabModeTextRect(Landroid/graphics/RectF;)V

    goto :goto_0

    .line 324
    :cond_1
    iget-object v0, p0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mCameraTabModeMoreDraws:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/camera/ui/tabedit/CameraTabEditDraw;

    .line 325
    iget-object v2, p0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mTabModeSelected:Lcom/android/camera/ui/tabedit/CameraTabEditDraw;

    if-eqz v2, :cond_2

    if-ne v1, v2, :cond_2

    goto :goto_1

    .line 328
    :cond_2
    iget-object v2, p0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mCameraTabModeMoreDraws:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result v2

    .line 329
    iget-object v3, p0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mCameraTabModeRectMoreMap:Ljava/util/HashMap;

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/graphics/RectF;

    invoke-virtual {v1, v3}, Lcom/android/camera/ui/tabedit/CameraTabEditDraw;->setTabModeRect(Landroid/graphics/RectF;)V

    .line 330
    iget-object v3, p0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mCameraTabModeRectTextMoreMap:Ljava/util/HashMap;

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/graphics/RectF;

    invoke-virtual {v1, v2}, Lcom/android/camera/ui/tabedit/CameraTabEditDraw;->setTabModeTextRect(Landroid/graphics/RectF;)V

    goto :goto_1

    .line 333
    :cond_3
    iget-object v0, p0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mCameraTabModeTitlePerDraws:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_2
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_4

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/camera/ui/tabedit/CameraTabTitleDraw;

    .line 334
    iget-object v2, p0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mCameraTabModeTitlePerDraws:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result v2

    .line 335
    iget-object v3, p0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mCameraTabModeRectTitleMap:Ljava/util/HashMap;

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/graphics/RectF;

    invoke-virtual {v1, v2}, Lcom/android/camera/ui/tabedit/CameraTabTitleDraw;->setRange(Landroid/graphics/RectF;)V

    goto :goto_2

    :cond_4
    return-void
.end method


# virtual methods
.method public cancelTranslateWholeViewAnimator()V
    .locals 1

    const/4 v0, 0x0

    .line 832
    iput-boolean v0, p0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mIsUpdateTranslateWholeView:Z

    .line 833
    iget-object v0, p0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mTranslateWholeViewValueAnimator:Landroid/animation/ValueAnimator;

    if-eqz v0, :cond_0

    .line 834
    invoke-virtual {p0}, Lcom/android/camera/ui/tabedit/CameraTabEditView;->resetSize()V

    .line 835
    invoke-direct {p0}, Lcom/android/camera/ui/tabedit/CameraTabEditView;->resetDrawRects()V

    .line 836
    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    .line 837
    iget-object v0, p0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mTranslateWholeViewValueAnimator:Landroid/animation/ValueAnimator;

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->cancel()V

    const/4 v0, 0x0

    .line 838
    iput-object v0, p0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mTranslateWholeViewValueAnimator:Landroid/animation/ValueAnimator;

    :cond_0
    return-void
.end method

.method public getModeActionFirst()Lcom/android/camera/ui/tabedit/ModeAction;
    .locals 0

    .line 309
    iget-object p0, p0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mModeActionFirst:Lcom/android/camera/ui/tabedit/ModeAction;

    return-object p0
.end method

.method public getModeActionMore()Lcom/android/camera/ui/tabedit/ModeAction;
    .locals 0

    .line 312
    iget-object p0, p0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mModeActionMore:Lcom/android/camera/ui/tabedit/ModeAction;

    return-object p0
.end method

.method public getSorted()Ljava/util/List;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;>;"
        }
    .end annotation

    const/4 v0, 0x0

    .line 846
    iput-boolean v0, p0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->isCanEdit:Z

    .line 847
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 848
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 849
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 850
    iget-object v3, p0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mModeActionFirst:Lcom/android/camera/ui/tabedit/ModeAction;

    if-eqz v3, :cond_0

    .line 851
    invoke-virtual {v3}, Lcom/android/camera/ui/tabedit/ModeAction;->getCurrentTabEditDraws()Ljava/util/List;

    move-result-object v3

    .line 852
    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_0

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/android/camera/ui/tabedit/CameraTabEditDraw;

    .line 853
    invoke-virtual {v4}, Lcom/android/camera/ui/tabedit/CameraTabEditDraw;->getTabModeBean()Lcom/android/camera/ui/tabedit/CameraTabModeBean;

    move-result-object v4

    invoke-virtual {v4}, Lcom/android/camera/ui/tabedit/CameraTabModeBean;->getTabModeId()I

    move-result v4

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v1, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 857
    :cond_0
    iget-object p0, p0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mModeActionMore:Lcom/android/camera/ui/tabedit/ModeAction;

    if-eqz p0, :cond_1

    .line 858
    invoke-virtual {p0}, Lcom/android/camera/ui/tabedit/ModeAction;->getCurrentTabEditDraws()Ljava/util/List;

    move-result-object p0

    .line 859
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_1
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/camera/ui/tabedit/CameraTabEditDraw;

    .line 860
    invoke-virtual {v3}, Lcom/android/camera/ui/tabedit/CameraTabEditDraw;->getTabModeBean()Lcom/android/camera/ui/tabedit/CameraTabModeBean;

    move-result-object v3

    invoke-virtual {v3}, Lcom/android/camera/ui/tabedit/CameraTabModeBean;->getTabModeId()I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 863
    :cond_1
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 864
    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-object v0
.end method

.method public getTabModeRegionIndex()I
    .locals 0

    .line 680
    iget p0, p0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mTabModeRegionIndex:I

    return p0
.end method

.method public getTabModeSize(FFFFFF)Landroid/graphics/RectF;
    .locals 0

    add-float/2addr p1, p3

    add-float/2addr p2, p4

    add-float/2addr p5, p1

    add-float/2addr p6, p2

    .line 391
    new-instance p0, Landroid/graphics/RectF;

    invoke-direct {p0, p1, p2, p5, p6}, Landroid/graphics/RectF;-><init>(FFFF)V

    return-object p0
.end method

.method public getTabModeTextSize(Landroid/graphics/RectF;)Landroid/graphics/RectF;
    .locals 6

    .line 395
    iget-object v1, p0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mTextPaint:Landroid/graphics/Paint;

    iget v0, p1, Landroid/graphics/RectF;->left:F

    float-to-int v2, v0

    int-to-float v2, v2

    iget v3, p1, Landroid/graphics/RectF;->bottom:F

    iget v4, p0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mTabModeTextTop:I

    int-to-float v4, v4

    add-float/2addr v3, v4

    float-to-int v3, v3

    int-to-float v3, v3

    const/4 v4, 0x0

    .line 399
    invoke-virtual {p1}, Landroid/graphics/RectF;->width()F

    move-result p1

    add-float/2addr v0, p1

    float-to-int p1, v0

    int-to-float v5, p1

    move-object v0, p0

    .line 395
    invoke-virtual/range {v0 .. v5}, Lcom/android/camera/ui/tabedit/CameraTabEditView;->getTitleSize(Landroid/graphics/Paint;FFFF)Landroid/graphics/RectF;

    move-result-object p0

    return-object p0
.end method

.method public getTitleSize(Landroid/graphics/Paint;FFFF)Landroid/graphics/RectF;
    .locals 0

    .line 346
    invoke-virtual {p1}, Landroid/graphics/Paint;->getFontMetrics()Landroid/graphics/Paint$FontMetrics;

    move-result-object p0

    .line 347
    iget p1, p0, Landroid/graphics/Paint$FontMetrics;->bottom:F

    iget p0, p0, Landroid/graphics/Paint$FontMetrics;->top:F

    sub-float/2addr p1, p0

    sub-float/2addr p5, p4

    add-float/2addr p1, p3

    float-to-int p0, p1

    int-to-float p0, p0

    .line 352
    new-instance p1, Landroid/graphics/RectF;

    invoke-direct {p1, p2, p3, p5, p0}, Landroid/graphics/RectF;-><init>(FFFF)V

    return-object p1
.end method

.method public initData()V
    .locals 6

    .line 181
    iget-object v0, p0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mCameraTabModeTitlePerDraws:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 182
    iget-object v0, p0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mCameraTabModeFirstDraws:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 183
    iget-object v0, p0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mCameraTabModeMoreDraws:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 184
    iget-object v0, p0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mCameraTabEditFirstBeans:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 185
    iget-object v0, p0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mCameraTabEditMoreBeans:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 187
    sget-object v0, Lcom/android/camera/ui/tabedit/ModeCreate;->CAMERA_TAB_MODE_TITLE:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 188
    iget-object v2, p0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mCameraTabModeTitlePerDraws:Ljava/util/List;

    new-instance v3, Lcom/android/camera/ui/tabedit/CameraTabTitleDraw;

    iget-object v4, p0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mContext:Landroid/content/Context;

    iget-object v5, p0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mTextTitlePaint:Landroid/graphics/Paint;

    invoke-direct {v3, v4, v1, v5}, Lcom/android/camera/ui/tabedit/CameraTabTitleDraw;-><init>(Landroid/content/Context;Ljava/lang/String;Landroid/graphics/Paint;)V

    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 191
    :cond_0
    iget-object v0, p0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mCameraTabEditFirstBeans:Ljava/util/List;

    sget-object v1, Lcom/android/camera/ui/tabedit/ModeCreate;->CAMERA_TAB_MODE:Ljava/util/List;

    invoke-interface {v0, v1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 192
    iget-object v0, p0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mCameraTabEditFirstBeans:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/camera/ui/tabedit/CameraTabModeBean;

    .line 194
    invoke-virtual {v1}, Lcom/android/camera/ui/tabedit/CameraTabModeBean;->getTabModeId()I

    move-result v2

    if-eqz v2, :cond_2

    .line 195
    invoke-virtual {v1}, Lcom/android/camera/ui/tabedit/CameraTabModeBean;->getTabModeId()I

    move-result v2

    const/16 v3, 0x1e

    if-ne v2, v3, :cond_1

    goto :goto_2

    .line 198
    :cond_1
    new-instance v2, Lcom/android/camera/ui/tabedit/CameraTabEditDraw;

    iget-object v3, p0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mContext:Landroid/content/Context;

    iget-object v4, p0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mBitmapPaint:Landroid/graphics/Paint;

    iget-object v5, p0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mTextPaint:Landroid/graphics/Paint;

    invoke-direct {v2, v3, v1, v4, v5}, Lcom/android/camera/ui/tabedit/CameraTabEditDraw;-><init>(Landroid/content/Context;Lcom/android/camera/ui/tabedit/CameraTabModeBean;Landroid/graphics/Paint;Landroid/graphics/Paint;)V

    goto :goto_3

    .line 196
    :cond_2
    :goto_2
    new-instance v2, Lcom/android/camera/ui/tabedit/CameraTabEditDraw;

    iget-object v3, p0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mContext:Landroid/content/Context;

    iget-object v4, p0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mBitmapPaint:Landroid/graphics/Paint;

    iget-object v5, p0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mTwoTextPaint:Landroid/graphics/Paint;

    invoke-direct {v2, v3, v1, v4, v5}, Lcom/android/camera/ui/tabedit/CameraTabEditDraw;-><init>(Landroid/content/Context;Lcom/android/camera/ui/tabedit/CameraTabModeBean;Landroid/graphics/Paint;Landroid/graphics/Paint;)V

    .line 200
    :goto_3
    iget-object v1, p0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mCameraTabModeFirstDraws:Ljava/util/List;

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 203
    :cond_3
    iget-object v0, p0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mCameraTabEditMoreBeans:Ljava/util/List;

    sget-object v1, Lcom/android/camera/ui/tabedit/ModeCreate;->CAMERA_TAB_MODE_MORE:Ljava/util/List;

    invoke-interface {v0, v1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 204
    iget-object v0, p0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mCameraTabEditMoreBeans:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_4
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_4

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/camera/ui/tabedit/CameraTabModeBean;

    .line 205
    new-instance v2, Lcom/android/camera/ui/tabedit/CameraTabEditDraw;

    iget-object v3, p0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mContext:Landroid/content/Context;

    iget-object v4, p0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mBitmapPaint:Landroid/graphics/Paint;

    iget-object v5, p0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mTextPaint:Landroid/graphics/Paint;

    invoke-direct {v2, v3, v1, v4, v5}, Lcom/android/camera/ui/tabedit/CameraTabEditDraw;-><init>(Landroid/content/Context;Lcom/android/camera/ui/tabedit/CameraTabModeBean;Landroid/graphics/Paint;Landroid/graphics/Paint;)V

    .line 206
    iget-object v1, p0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mCameraTabModeMoreDraws:Ljava/util/List;

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_4

    :cond_4
    return-void
.end method

.method public initModeAction()V
    .locals 8

    const-string v0, "CAM_CameraTabEditView"

    const-string v1, "initModeAction"

    .line 286
    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 287
    iget-object v0, p0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mModeActionMore:Lcom/android/camera/ui/tabedit/ModeAction;

    if-nez v0, :cond_0

    .line 288
    new-instance v0, Lcom/android/camera/ui/tabedit/ModeAction;

    iget-object v3, p0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mCameraTabModeTitlePerDraws:Ljava/util/List;

    iget-object v4, p0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mCameraTabModeMoreDraws:Ljava/util/List;

    iget-object v5, p0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mCameraTabModeRectTitleMap:Ljava/util/HashMap;

    iget-object v6, p0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mCameraTabModeRectMoreMap:Ljava/util/HashMap;

    iget-object v7, p0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mCameraTabModeRectTextMoreMap:Ljava/util/HashMap;

    move-object v1, v0

    move-object v2, p0

    invoke-direct/range {v1 .. v7}, Lcom/android/camera/ui/tabedit/ModeAction;-><init>(Landroid/view/View;Ljava/util/List;Ljava/util/List;Ljava/util/HashMap;Ljava/util/HashMap;Ljava/util/HashMap;)V

    iput-object v0, p0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mModeActionMore:Lcom/android/camera/ui/tabedit/ModeAction;

    .line 294
    iget v1, p0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mLineTabModePerWidthRange:F

    iget v2, p0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mTabModePerCount:I

    int-to-float v2, v2

    invoke-virtual {v0, v1, v2}, Lcom/android/camera/ui/tabedit/ModeAction;->setLineTabModePerWidthRange(FF)V

    .line 297
    :cond_0
    iget-object v0, p0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mModeActionFirst:Lcom/android/camera/ui/tabedit/ModeAction;

    if-nez v0, :cond_1

    .line 298
    new-instance v0, Lcom/android/camera/ui/tabedit/ModeAction;

    iget-object v3, p0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mCameraTabModeTitlePerDraws:Ljava/util/List;

    iget-object v4, p0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mCameraTabModeFirstDraws:Ljava/util/List;

    iget-object v5, p0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mCameraTabModeRectTitleMap:Ljava/util/HashMap;

    iget-object v6, p0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mCameraTabModeRectFirstMap:Ljava/util/HashMap;

    iget-object v7, p0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mCameraTabModeRectTextFirstMap:Ljava/util/HashMap;

    move-object v1, v0

    move-object v2, p0

    invoke-direct/range {v1 .. v7}, Lcom/android/camera/ui/tabedit/ModeAction;-><init>(Landroid/view/View;Ljava/util/List;Ljava/util/List;Ljava/util/HashMap;Ljava/util/HashMap;Ljava/util/HashMap;)V

    iput-object v0, p0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mModeActionFirst:Lcom/android/camera/ui/tabedit/ModeAction;

    .line 304
    iget v1, p0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mLineTabModePerWidthRange:F

    iget p0, p0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mTabModePerCount:I

    int-to-float p0, p0

    invoke-virtual {v0, v1, p0}, Lcom/android/camera/ui/tabedit/ModeAction;->setLineTabModePerWidthRange(FF)V

    :cond_1
    return-void
.end method

.method public initTabEdit()V
    .locals 2

    const-string v0, "CAM_CameraTabEditView"

    const-string v1, "initTabEdit"

    .line 142
    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 143
    invoke-direct {p0}, Lcom/android/camera/ui/tabedit/CameraTabEditView;->initSize()V

    .line 144
    invoke-virtual {p0}, Lcom/android/camera/ui/tabedit/CameraTabEditView;->initModeAction()V

    return-void
.end method

.method public initTabModeSize(ILjava/util/HashMap;Ljava/util/HashMap;)V
    .locals 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/HashMap<",
            "Ljava/lang/Integer;",
            "Landroid/graphics/RectF;",
            ">;",
            "Ljava/util/HashMap<",
            "Ljava/lang/Integer;",
            "Landroid/graphics/RectF;",
            ">;)V"
        }
    .end annotation

    add-int/lit8 p1, p1, 0x1

    .line 358
    iget v0, p0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mViewWidth:I

    iget v1, p0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mMarginLeft:I

    sub-int/2addr v0, v1

    iget v1, p0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mMarginRight:I

    sub-int/2addr v0, v1

    iget v1, p0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mTabModePerCount:I

    div-int/2addr v0, v1

    int-to-float v0, v0

    iput v0, p0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mLineTabModePerWidthRange:F

    .line 359
    iget v1, p0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mTabModeWidth:I

    int-to-float v1, v1

    invoke-static {v1, v0}, Ljava/lang/Math;->min(FF)F

    move-result v0

    float-to-int v0, v0

    .line 361
    iget v1, p0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mLineTabModePerWidthRange:F

    int-to-float v0, v0

    sub-float/2addr v1, v0

    const/high16 v2, 0x40000000    # 2.0f

    div-float/2addr v1, v2

    iput v1, p0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mLineTabModePerWidthRangeOffset:F

    const/4 v1, 0x0

    :goto_0
    if-ge v1, p1, :cond_2

    .line 364
    iget v2, p0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mTabModePerCount:I

    div-int v3, v1, v2

    .line 365
    rem-int v9, v1, v2

    .line 367
    iget v2, p0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mMarginLeft:I

    iget v3, p0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mLineTabModePerWidthRange:F

    float-to-int v3, v3

    mul-int/2addr v3, v9

    add-int/2addr v2, v3

    int-to-float v3, v2

    iget v4, p0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mEveryLineHeight:F

    iget v2, p0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mLineTabModePerWidthRangeOffset:F

    float-to-int v2, v2

    int-to-float v5, v2

    iget v2, p0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mTabModeLineDistance:I

    int-to-float v6, v2

    move-object v2, p0

    move v7, v0

    move v8, v0

    invoke-virtual/range {v2 .. v8}, Lcom/android/camera/ui/tabedit/CameraTabEditView;->getTabModeSize(FFFFFF)Landroid/graphics/RectF;

    move-result-object v2

    .line 375
    invoke-virtual {p0, v2}, Lcom/android/camera/ui/tabedit/CameraTabEditView;->getTabModeTextSize(Landroid/graphics/RectF;)Landroid/graphics/RectF;

    move-result-object v3

    .line 377
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {p2, v4, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 378
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {p3, v2, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 380
    iget v2, p0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mTabModePerCount:I

    add-int/lit8 v2, v2, -0x1

    if-eq v9, v2, :cond_0

    add-int/lit8 v2, p1, -0x1

    if-ne v1, v2, :cond_1

    .line 381
    :cond_0
    iget v2, v3, Landroid/graphics/RectF;->bottom:F

    float-to-int v2, v2

    int-to-float v2, v2

    iput v2, p0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mEveryLineHeight:F

    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_2
    return-void
.end method

.method public initTitleSize(I)V
    .locals 6

    .line 340
    iget-object v1, p0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mTextTitlePaint:Landroid/graphics/Paint;

    iget v0, p0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mMarginLeft:I

    int-to-float v2, v0

    iget v3, p0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mEveryLineHeight:F

    iget v0, p0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mMarginRight:I

    int-to-float v4, v0

    iget v0, p0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mViewWidth:I

    int-to-float v5, v0

    move-object v0, p0

    invoke-virtual/range {v0 .. v5}, Lcom/android/camera/ui/tabedit/CameraTabEditView;->getTitleSize(Landroid/graphics/Paint;FFFF)Landroid/graphics/RectF;

    move-result-object v0

    .line 341
    iget-object v1, p0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mCameraTabModeRectTitleMap:Ljava/util/HashMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v1, p1, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 342
    iget p1, p0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mEveryLineHeight:F

    invoke-virtual {v0}, Landroid/graphics/RectF;->height()F

    move-result v0

    add-float/2addr p1, v0

    iput p1, p0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mEveryLineHeight:F

    return-void
.end method

.method public isTabCanEdit()Z
    .locals 0

    .line 874
    iget-boolean p0, p0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->isCanEdit:Z

    return p0
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 3
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "DrawAllocation"
        }
    .end annotation

    .line 416
    invoke-super {p0, p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    .line 417
    new-instance v0, Landroid/graphics/PaintFlagsDrawFilter;

    const/4 v1, 0x0

    const/4 v2, 0x3

    invoke-direct {v0, v1, v2}, Landroid/graphics/PaintFlagsDrawFilter;-><init>(II)V

    invoke-virtual {p1, v0}, Landroid/graphics/Canvas;->setDrawFilter(Landroid/graphics/DrawFilter;)V

    .line 420
    iget-object v0, p0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mCameraTabModeTitlePerDraws:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/camera/ui/tabedit/CameraTabTitleDraw;

    .line 421
    invoke-virtual {v1, p1}, Lcom/android/camera/ui/tabedit/CameraTabTitleDraw;->onDraw(Landroid/graphics/Canvas;)V

    goto :goto_0

    .line 424
    :cond_0
    iget-object v0, p0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mCameraTabModeFirstDraws:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/camera/ui/tabedit/CameraTabEditDraw;

    .line 425
    iget-object v2, p0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mTabModeSelected:Lcom/android/camera/ui/tabedit/CameraTabEditDraw;

    if-eqz v2, :cond_1

    if-ne v2, v1, :cond_1

    goto :goto_1

    .line 428
    :cond_1
    invoke-virtual {v1, p1}, Lcom/android/camera/ui/tabedit/CameraTabEditDraw;->onDraw(Landroid/graphics/Canvas;)V

    goto :goto_1

    .line 433
    :cond_2
    iget-object v0, p0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mCameraTabModeMoreDraws:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_2
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_4

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/camera/ui/tabedit/CameraTabEditDraw;

    .line 434
    iget-object v2, p0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mTabModeSelected:Lcom/android/camera/ui/tabedit/CameraTabEditDraw;

    if-eqz v2, :cond_3

    if-ne v2, v1, :cond_3

    goto :goto_2

    .line 437
    :cond_3
    invoke-virtual {v1, p1}, Lcom/android/camera/ui/tabedit/CameraTabEditDraw;->onDraw(Landroid/graphics/Canvas;)V

    goto :goto_2

    .line 440
    :cond_4
    iget-object p0, p0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mTabModeSelected:Lcom/android/camera/ui/tabedit/CameraTabEditDraw;

    if-eqz p0, :cond_5

    .line 441
    invoke-virtual {p0, p1}, Lcom/android/camera/ui/tabedit/CameraTabEditDraw;->onDraw(Landroid/graphics/Canvas;)V

    :cond_5
    return-void
.end method

.method protected onMeasure(II)V
    .locals 0

    .line 404
    invoke-super {p0, p1, p2}, Landroid/view/View;->onMeasure(II)V

    .line 405
    invoke-virtual {p0, p1, p2}, Landroid/view/View;->setMeasuredDimension(II)V

    .line 406
    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result p1

    iput p1, p0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mViewWidth:I

    .line 407
    invoke-static {p2}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result p1

    iput p1, p0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mViewHeight:I

    .line 408
    invoke-direct {p0}, Lcom/android/camera/ui/tabedit/CameraTabEditView;->initSize()V

    .line 410
    invoke-virtual {p0}, Lcom/android/camera/ui/tabedit/CameraTabEditView;->initModeAction()V

    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 20

    move-object/from16 v0, p0

    .line 460
    iget-boolean v1, v0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->isCanEdit:Z

    if-nez v1, :cond_0

    invoke-super/range {p0 .. p1}, Landroid/view/View;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result v0

    return v0

    .line 461
    :cond_0
    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v1

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-eqz v1, :cond_2a

    const/4 v6, 0x0

    const/4 v7, 0x0

    if-eq v1, v2, :cond_19

    const/4 v8, 0x2

    if-eq v1, v8, :cond_1

    goto/16 :goto_7

    .line 505
    :cond_1
    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getX()F

    move-result v1

    iput v1, v0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->moveTouchX:F

    .line 506
    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getY()F

    move-result v1

    iput v1, v0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->moveTouchY:F

    .line 507
    iget v9, v0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->moveTouchX:F

    iget v10, v0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->startTouchX:F

    sub-float/2addr v9, v10

    .line 508
    iget v10, v0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->startTouchY:F

    sub-float/2addr v1, v10

    .line 509
    sget-boolean v10, Lcom/android/camera/ui/tabedit/CameraTabEditView;->isLongClickModule:Z

    const-string v11, "CAM_CameraTabEditView"

    if-nez v10, :cond_2

    iget-object v10, v0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->timer:Ljava/util/Timer;

    if-eqz v10, :cond_2

    float-to-double v12, v9

    const-wide/high16 v14, 0x4000000000000000L    # 2.0

    invoke-static {v12, v13, v14, v15}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v16

    float-to-double v4, v1

    invoke-static {v4, v5, v14, v15}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v18

    add-double v16, v16, v18

    invoke-static/range {v16 .. v17}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v16

    const-wide/high16 v18, 0x403e000000000000L    # 30.0

    cmpl-double v16, v16, v18

    if-lez v16, :cond_2

    .line 510
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, " diff "

    invoke-virtual {v10, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v12, v13, v14, v15}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v12

    invoke-static {v4, v5, v14, v15}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v4

    add-double/2addr v12, v4

    invoke-static {v12, v13}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v4

    invoke-virtual {v10, v4, v5}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v11, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 511
    iget-object v4, v0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->timer:Ljava/util/Timer;

    invoke-virtual {v4}, Ljava/util/Timer;->cancel()V

    .line 512
    iput-object v6, v0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->timer:Ljava/util/Timer;

    .line 513
    sput-boolean v3, Lcom/android/camera/ui/tabedit/CameraTabEditView;->isLongClickModule:Z

    .line 516
    :cond_2
    iget-object v4, v0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mTabModeSelected:Lcom/android/camera/ui/tabedit/CameraTabEditDraw;

    if-eqz v4, :cond_5

    .line 517
    sget-boolean v5, Lcom/android/camera/ui/tabedit/CameraTabEditView;->isLongClickModule:Z

    if-nez v5, :cond_3

    goto/16 :goto_7

    .line 518
    :cond_3
    invoke-virtual {v4}, Lcom/android/camera/ui/tabedit/CameraTabEditDraw;->getTabModeBean()Lcom/android/camera/ui/tabedit/CameraTabModeBean;

    move-result-object v4

    invoke-virtual {v4}, Lcom/android/camera/ui/tabedit/CameraTabModeBean;->isTabModeCanSelected()Z

    move-result v4

    if-nez v4, :cond_4

    goto/16 :goto_7

    .line 520
    :cond_4
    new-instance v4, Landroid/graphics/RectF;

    iget-object v5, v0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mTabModeRectBefore:Landroid/graphics/RectF;

    invoke-direct {v4, v5}, Landroid/graphics/RectF;-><init>(Landroid/graphics/RectF;)V

    .line 521
    new-instance v5, Landroid/graphics/RectF;

    iget-object v6, v0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mTabModeTextRectBefore:Landroid/graphics/RectF;

    invoke-direct {v5, v6}, Landroid/graphics/RectF;-><init>(Landroid/graphics/RectF;)V

    .line 522
    invoke-virtual {v4, v9, v1}, Landroid/graphics/RectF;->offset(FF)V

    .line 523
    invoke-virtual {v5, v9, v1}, Landroid/graphics/RectF;->offset(FF)V

    .line 524
    iget-object v1, v0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mTabModeSelected:Lcom/android/camera/ui/tabedit/CameraTabEditDraw;

    invoke-virtual {v1, v4}, Lcom/android/camera/ui/tabedit/CameraTabEditDraw;->setTabModeRect(Landroid/graphics/RectF;)V

    .line 525
    iget-object v1, v0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mTabModeSelected:Lcom/android/camera/ui/tabedit/CameraTabEditDraw;

    invoke-virtual {v1, v5}, Lcom/android/camera/ui/tabedit/CameraTabEditDraw;->setTabModeTextRect(Landroid/graphics/RectF;)V

    .line 528
    :cond_5
    iget-object v1, v0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mTabModeSelected:Lcom/android/camera/ui/tabedit/CameraTabEditDraw;

    if-eqz v1, :cond_c

    .line 529
    sget-boolean v4, Lcom/android/camera/ui/tabedit/CameraTabEditView;->isLongClickModule:Z

    if-nez v4, :cond_6

    goto/16 :goto_7

    .line 530
    :cond_6
    invoke-virtual {v1}, Lcom/android/camera/ui/tabedit/CameraTabEditDraw;->getTabModeBean()Lcom/android/camera/ui/tabedit/CameraTabModeBean;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/camera/ui/tabedit/CameraTabModeBean;->isTabModeCanSelected()Z

    move-result v1

    if-nez v1, :cond_7

    goto/16 :goto_7

    .line 532
    :cond_7
    iget v1, v0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mViewTouchMoveBaseTop:F

    cmpl-float v1, v1, v7

    if-eqz v1, :cond_9

    iget v1, v0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->moveTouchY:F

    iget-object v4, v0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mCameraTabModeRectMoreMap:Ljava/util/HashMap;

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/graphics/RectF;

    invoke-virtual {v4}, Landroid/graphics/RectF;->height()F

    move-result v4

    cmpg-float v1, v1, v4

    if-gtz v1, :cond_9

    .line 533
    iget-object v1, v0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mTranslateWholeViewValueAnimator:Landroid/animation/ValueAnimator;

    if-nez v1, :cond_8

    .line 534
    iget v1, v0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mViewTouchMoveBaseTop:F

    invoke-virtual {v0, v1, v7}, Lcom/android/camera/ui/tabedit/CameraTabEditView;->translateWholeViewAnimator(FF)V

    :cond_8
    const/4 v1, -0x1

    .line 536
    iput v1, v0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mTabModeIndexOtherLine:I

    .line 537
    iput v1, v0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mTabModeIndexMove:I

    .line 538
    iget v1, v0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->moveTouchY:F

    iput v1, v0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->moveTouchPrefY:F

    .line 539
    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->invalidate()V

    goto/16 :goto_7

    .line 541
    :cond_9
    iget v1, v0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mViewTouchMoveBaseTop:F

    iget v4, v0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mViewHeight:I

    iget v5, v0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mViewModeRangeHeight:I

    sub-int v5, v4, v5

    int-to-float v5, v5

    cmpl-float v1, v1, v5

    if-eqz v1, :cond_b

    iget v1, v0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->moveTouchY:F

    int-to-float v4, v4

    iget-object v5, v0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mCameraTabModeRectMoreMap:Ljava/util/HashMap;

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/graphics/RectF;

    invoke-virtual {v5}, Landroid/graphics/RectF;->height()F

    move-result v5

    sub-float/2addr v4, v5

    cmpl-float v1, v1, v4

    if-ltz v1, :cond_b

    .line 542
    iget-object v1, v0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mTranslateWholeViewValueAnimator:Landroid/animation/ValueAnimator;

    if-nez v1, :cond_a

    .line 543
    iget v1, v0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mViewTouchMoveBaseTop:F

    iget v3, v0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mViewHeight:I

    iget v4, v0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mViewModeRangeHeight:I

    sub-int/2addr v3, v4

    int-to-float v3, v3

    invoke-virtual {v0, v1, v3}, Lcom/android/camera/ui/tabedit/CameraTabEditView;->translateWholeViewAnimator(FF)V

    :cond_a
    const/4 v1, -0x1

    .line 545
    iput v1, v0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mTabModeIndexMove:I

    .line 546
    iput v1, v0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mTabModeIndexOtherLine:I

    .line 547
    iget v1, v0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->moveTouchY:F

    iput v1, v0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->moveTouchPrefY:F

    .line 548
    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->invalidate()V

    goto/16 :goto_7

    .line 551
    :cond_b
    invoke-virtual/range {p0 .. p0}, Lcom/android/camera/ui/tabedit/CameraTabEditView;->cancelTranslateWholeViewAnimator()V

    .line 555
    :cond_c
    iget-object v1, v0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mTabModeSelected:Lcom/android/camera/ui/tabedit/CameraTabEditDraw;

    if-eqz v1, :cond_14

    .line 556
    sget-boolean v4, Lcom/android/camera/ui/tabedit/CameraTabEditView;->isLongClickModule:Z

    if-nez v4, :cond_d

    goto/16 :goto_7

    .line 557
    :cond_d
    invoke-virtual {v1}, Lcom/android/camera/ui/tabedit/CameraTabEditDraw;->getTabModeBean()Lcom/android/camera/ui/tabedit/CameraTabModeBean;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/camera/ui/tabedit/CameraTabModeBean;->isTabModeCanSelected()Z

    move-result v1

    if-nez v1, :cond_e

    goto/16 :goto_7

    .line 559
    :cond_e
    iget-object v1, v0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mTabModeSelected:Lcom/android/camera/ui/tabedit/CameraTabEditDraw;

    invoke-virtual {v1}, Lcom/android/camera/ui/tabedit/CameraTabEditDraw;->getTabModeRect()Landroid/graphics/RectF;

    move-result-object v1

    invoke-virtual {v1}, Landroid/graphics/RectF;->centerY()F

    move-result v1

    iget-object v4, v0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mCameraTabModeRectMoreMap:Ljava/util/HashMap;

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/graphics/RectF;

    iget v4, v4, Landroid/graphics/RectF;->top:F

    cmpl-float v1, v1, v4

    if-lez v1, :cond_f

    iget-object v1, v0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mTabModeSelected:Lcom/android/camera/ui/tabedit/CameraTabEditDraw;

    .line 560
    invoke-virtual {v1}, Lcom/android/camera/ui/tabedit/CameraTabEditDraw;->getTabModeRect()Landroid/graphics/RectF;

    move-result-object v1

    invoke-virtual {v1}, Landroid/graphics/RectF;->centerY()F

    move-result v1

    iget-object v4, v0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mCameraTabModeRectMoreMap:Ljava/util/HashMap;

    invoke-virtual {v4}, Ljava/util/HashMap;->size()I

    move-result v5

    sub-int/2addr v5, v2

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/graphics/RectF;

    iget v4, v4, Landroid/graphics/RectF;->bottom:F

    cmpg-float v1, v1, v4

    if-gez v1, :cond_f

    .line 562
    iget v1, v0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->moveTouchX:F

    iget v3, v0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->moveTouchY:F

    invoke-virtual {v0, v1, v3}, Lcom/android/camera/ui/tabedit/CameraTabEditView;->setTouchPosition(FF)V

    .line 563
    iput v2, v0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mTabModeRegionIndex:I

    goto/16 :goto_1

    .line 564
    :cond_f
    iget-object v1, v0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mTabModeSelected:Lcom/android/camera/ui/tabedit/CameraTabEditDraw;

    invoke-virtual {v1}, Lcom/android/camera/ui/tabedit/CameraTabEditDraw;->getTabModeRect()Landroid/graphics/RectF;

    move-result-object v1

    invoke-virtual {v1}, Landroid/graphics/RectF;->centerY()F

    move-result v1

    iget-object v4, v0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mCameraTabModeRectMoreMap:Ljava/util/HashMap;

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/graphics/RectF;

    iget v4, v4, Landroid/graphics/RectF;->top:F

    cmpg-float v1, v1, v4

    if-gez v1, :cond_13

    .line 565
    iget-object v1, v0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mTabModeSelected:Lcom/android/camera/ui/tabedit/CameraTabEditDraw;

    invoke-virtual {v1}, Lcom/android/camera/ui/tabedit/CameraTabEditDraw;->getTabModeRect()Landroid/graphics/RectF;

    move-result-object v1

    invoke-virtual {v1}, Landroid/graphics/RectF;->centerY()F

    move-result v1

    iget-object v4, v0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mCameraTabModeRectFirstMap:Ljava/util/HashMap;

    invoke-virtual {v4}, Ljava/util/HashMap;->size()I

    move-result v5

    sub-int/2addr v5, v2

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/graphics/RectF;

    iget v4, v4, Landroid/graphics/RectF;->bottom:F

    cmpl-float v1, v1, v4

    if-lez v1, :cond_12

    .line 567
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, " mTabModeRegionIndex = "

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v4, v0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mTabModeRegionIndex:I

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v11, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 568
    iget v1, v0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mTabModeRegionIndex:I

    if-ne v1, v2, :cond_10

    .line 569
    invoke-virtual/range {p0 .. p0}, Lcom/android/camera/ui/tabedit/CameraTabEditView;->resetSize()V

    .line 570
    iget-object v1, v0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mModeActionMore:Lcom/android/camera/ui/tabedit/ModeAction;

    invoke-virtual {v1}, Lcom/android/camera/ui/tabedit/ModeAction;->getTabModeSize()I

    move-result v4

    invoke-virtual {v1, v2, v3, v4}, Lcom/android/camera/ui/tabedit/ModeAction;->getAnimatorRange(ZII)[I

    move-result-object v1

    .line 571
    iget-object v4, v0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mModeActionMore:Lcom/android/camera/ui/tabedit/ModeAction;

    invoke-virtual {v4, v3, v1}, Lcom/android/camera/ui/tabedit/ModeAction;->translateAnimatorDraws(Z[I)V

    const/4 v4, -0x1

    .line 572
    iput v4, v0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mTabModeIndexMove:I

    goto :goto_0

    :cond_10
    const/4 v4, -0x1

    const/4 v5, 0x2

    if-ne v1, v5, :cond_11

    .line 574
    invoke-virtual/range {p0 .. p0}, Lcom/android/camera/ui/tabedit/CameraTabEditView;->resetSize()V

    .line 575
    iget-object v1, v0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mModeActionFirst:Lcom/android/camera/ui/tabedit/ModeAction;

    invoke-virtual {v1}, Lcom/android/camera/ui/tabedit/ModeAction;->getTabModeSize()I

    move-result v5

    invoke-virtual {v1, v2, v3, v5}, Lcom/android/camera/ui/tabedit/ModeAction;->getAnimatorRange(ZII)[I

    move-result-object v1

    .line 576
    iget-object v5, v0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mModeActionFirst:Lcom/android/camera/ui/tabedit/ModeAction;

    invoke-virtual {v5, v3, v1}, Lcom/android/camera/ui/tabedit/ModeAction;->translateAnimatorDraws(Z[I)V

    .line 577
    iput v4, v0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mTabModeIndexOtherLine:I

    .line 578
    iget-object v1, v0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mModeActionMore:Lcom/android/camera/ui/tabedit/ModeAction;

    invoke-virtual {v1}, Lcom/android/camera/ui/tabedit/ModeAction;->getTabModeSize()I

    move-result v4

    invoke-virtual {v1, v2, v3, v4}, Lcom/android/camera/ui/tabedit/ModeAction;->getAnimatorRange(ZII)[I

    move-result-object v1

    .line 579
    iget-object v4, v0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mModeActionMore:Lcom/android/camera/ui/tabedit/ModeAction;

    invoke-virtual {v4}, Lcom/android/camera/ui/tabedit/ModeAction;->startUpdateTitleDraws()V

    .line 580
    iget-object v4, v0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mModeActionMore:Lcom/android/camera/ui/tabedit/ModeAction;

    invoke-virtual {v4, v3, v1}, Lcom/android/camera/ui/tabedit/ModeAction;->translateAnimatorDraws(Z[I)V

    :cond_11
    :goto_0
    const/4 v1, 0x3

    .line 582
    iput v1, v0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mTabModeRegionIndex:I

    goto :goto_1

    .line 583
    :cond_12
    iget-object v1, v0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mTabModeSelected:Lcom/android/camera/ui/tabedit/CameraTabEditDraw;

    invoke-virtual {v1}, Lcom/android/camera/ui/tabedit/CameraTabEditDraw;->getTabModeRect()Landroid/graphics/RectF;

    move-result-object v1

    invoke-virtual {v1}, Landroid/graphics/RectF;->centerY()F

    move-result v1

    iget-object v4, v0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mCameraTabModeRectFirstMap:Ljava/util/HashMap;

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v4, v3}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->top:F

    cmpl-float v1, v1, v3

    if-lez v1, :cond_13

    iget-object v1, v0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mTabModeSelected:Lcom/android/camera/ui/tabedit/CameraTabEditDraw;

    .line 584
    invoke-virtual {v1}, Lcom/android/camera/ui/tabedit/CameraTabEditDraw;->getTabModeRect()Landroid/graphics/RectF;

    move-result-object v1

    invoke-virtual {v1}, Landroid/graphics/RectF;->centerY()F

    move-result v1

    iget-object v3, v0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mCameraTabModeRectFirstMap:Ljava/util/HashMap;

    invoke-virtual {v3}, Ljava/util/HashMap;->size()I

    move-result v4

    sub-int/2addr v4, v2

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->bottom:F

    cmpg-float v1, v1, v3

    if-gez v1, :cond_13

    .line 585
    iget-object v1, v0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mModeActionFirst:Lcom/android/camera/ui/tabedit/ModeAction;

    invoke-virtual {v1}, Lcom/android/camera/ui/tabedit/ModeAction;->getCurrentTabEditDraws()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    const/4 v3, 0x6

    if-eq v1, v3, :cond_13

    .line 587
    iget v1, v0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->moveTouchX:F

    iget v3, v0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->moveTouchY:F

    invoke-virtual {v0, v1, v3}, Lcom/android/camera/ui/tabedit/CameraTabEditView;->setTouchPositionFirst(FF)V

    const/4 v1, 0x2

    .line 588
    iput v1, v0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mTabModeRegionIndex:I

    .line 592
    :cond_13
    :goto_1
    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->invalidate()V

    goto/16 :goto_7

    .line 593
    :cond_14
    iget v1, v0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mViewHeight:I

    iget v3, v0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mViewModeRangeHeight:I

    sub-int v4, v1, v3

    if-gez v4, :cond_2e

    .line 594
    iget v4, v0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->moveTouchY:F

    iget v5, v0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->moveTouchPrefY:F

    sub-float/2addr v4, v5

    float-to-int v4, v4

    sub-int/2addr v1, v3

    .line 596
    iget v3, v0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mViewTouchMoveBaseTop:F

    int-to-float v4, v4

    add-float/2addr v3, v4

    iput v3, v0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mViewTouchMoveBaseTop:F

    int-to-float v1, v1

    cmpl-float v4, v3, v1

    if-eqz v4, :cond_18

    cmpl-float v4, v3, v7

    if-nez v4, :cond_15

    goto :goto_3

    :cond_15
    cmpg-float v4, v3, v1

    if-gez v4, :cond_16

    .line 601
    iput v1, v0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mViewTouchMoveBaseTop:F

    goto :goto_2

    :cond_16
    cmpl-float v1, v3, v7

    if-lez v1, :cond_17

    .line 603
    iput v7, v0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mViewTouchMoveBaseTop:F

    .line 605
    :cond_17
    :goto_2
    invoke-virtual/range {p0 .. p0}, Lcom/android/camera/ui/tabedit/CameraTabEditView;->resetSize()V

    .line 606
    invoke-direct/range {p0 .. p0}, Lcom/android/camera/ui/tabedit/CameraTabEditView;->resetDrawRects()V

    .line 607
    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->invalidate()V

    .line 609
    :cond_18
    :goto_3
    iget v1, v0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->moveTouchY:F

    iput v1, v0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->moveTouchPrefY:F

    goto/16 :goto_7

    .line 613
    :cond_19
    iget-object v1, v0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->timer:Ljava/util/Timer;

    if-eqz v1, :cond_1a

    .line 614
    invoke-virtual {v1}, Ljava/util/Timer;->cancel()V

    .line 615
    iput-object v6, v0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->timer:Ljava/util/Timer;

    .line 617
    :cond_1a
    iget-object v1, v0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mModeActionFirst:Lcom/android/camera/ui/tabedit/ModeAction;

    if-eqz v1, :cond_1b

    invoke-virtual {v1}, Lcom/android/camera/ui/tabedit/ModeAction;->cancelAnimator()V

    .line 618
    :cond_1b
    iget-object v1, v0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mModeActionMore:Lcom/android/camera/ui/tabedit/ModeAction;

    if-eqz v1, :cond_1c

    invoke-virtual {v1}, Lcom/android/camera/ui/tabedit/ModeAction;->cancelAnimator()V

    .line 619
    :cond_1c
    invoke-virtual/range {p0 .. p0}, Lcom/android/camera/ui/tabedit/CameraTabEditView;->cancelTranslateWholeViewAnimator()V

    .line 620
    iget-object v1, v0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mTabModeSelected:Lcom/android/camera/ui/tabedit/CameraTabEditDraw;

    if-eqz v1, :cond_26

    sget-boolean v4, Lcom/android/camera/ui/tabedit/CameraTabEditView;->isLongClickModule:Z

    if-eqz v4, :cond_26

    .line 621
    iget-object v4, v0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mCameraTabModeFirstDraws:Ljava/util/List;

    invoke-interface {v4, v1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_25

    .line 622
    iget-boolean v1, v0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mStartTouchLineIsFirstLine:Z

    if-eqz v1, :cond_20

    .line 623
    iget v1, v0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mTabModeIndexMove:I

    const/4 v4, -0x1

    if-eq v1, v4, :cond_1d

    .line 624
    iget-object v4, v0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mCameraTabModeMoreDraws:Ljava/util/List;

    iget-object v5, v0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mTabModeSelected:Lcom/android/camera/ui/tabedit/CameraTabEditDraw;

    invoke-interface {v4, v1, v5}, Ljava/util/List;->add(ILjava/lang/Object;)V

    goto/16 :goto_4

    .line 625
    :cond_1d
    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getY()F

    move-result v1

    iget v4, v0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mTabModeMoreLineDivider:F

    cmpl-float v1, v1, v4

    if-lez v1, :cond_1e

    .line 626
    iget-object v1, v0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mCameraTabModeMoreDraws:Ljava/util/List;

    iget-object v4, v0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mTabModeSelected:Lcom/android/camera/ui/tabedit/CameraTabEditDraw;

    invoke-interface {v1, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_4

    .line 628
    :cond_1e
    iget v1, v0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mTabModeIndexOtherLine:I

    const/4 v4, -0x1

    if-ne v1, v4, :cond_1f

    .line 629
    iget v1, v0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mTabModeIndexOtherLineBefore:I

    iput v1, v0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mTabModeIndexOtherLine:I

    .line 630
    :cond_1f
    iget-object v1, v0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mCameraTabModeFirstDraws:Ljava/util/List;

    iget v5, v0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mTabModeIndexOtherLine:I

    iget-object v8, v0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mTabModeSelected:Lcom/android/camera/ui/tabedit/CameraTabEditDraw;

    invoke-interface {v1, v5, v8}, Ljava/util/List;->add(ILjava/lang/Object;)V

    goto :goto_4

    :cond_20
    const/4 v4, -0x1

    .line 633
    iget v1, v0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mTabModeIndexOtherLine:I

    if-eq v1, v4, :cond_21

    .line 634
    iget-object v4, v0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mCameraTabModeFirstDraws:Ljava/util/List;

    iget-object v5, v0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mTabModeSelected:Lcom/android/camera/ui/tabedit/CameraTabEditDraw;

    invoke-interface {v4, v1, v5}, Ljava/util/List;->add(ILjava/lang/Object;)V

    goto :goto_4

    .line 635
    :cond_21
    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getY()F

    move-result v1

    iget v4, v0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mTabModeMoreLineDivider:F

    cmpg-float v1, v1, v4

    if-gez v1, :cond_23

    .line 638
    iget-object v1, v0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mModeActionFirst:Lcom/android/camera/ui/tabedit/ModeAction;

    if-eqz v1, :cond_22

    invoke-virtual {v1}, Lcom/android/camera/ui/tabedit/ModeAction;->getCurrentTabEditDraws()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    const/4 v4, 0x6

    if-ne v1, v4, :cond_22

    .line 639
    iget v1, v0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mTabModeIndexBefore:I

    iput v1, v0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mTabModeIndexMove:I

    .line 640
    iget-object v4, v0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mCameraTabModeMoreDraws:Ljava/util/List;

    iget-object v5, v0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mTabModeSelected:Lcom/android/camera/ui/tabedit/CameraTabEditDraw;

    invoke-interface {v4, v1, v5}, Ljava/util/List;->add(ILjava/lang/Object;)V

    goto :goto_4

    .line 642
    :cond_22
    iget-object v1, v0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mCameraTabModeFirstDraws:Ljava/util/List;

    iget-object v4, v0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mTabModeSelected:Lcom/android/camera/ui/tabedit/CameraTabEditDraw;

    invoke-interface {v1, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_4

    .line 645
    :cond_23
    iget v1, v0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mTabModeIndexMove:I

    const/4 v4, -0x1

    if-ne v1, v4, :cond_24

    .line 646
    iget v1, v0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mTabModeIndexBefore:I

    iput v1, v0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mTabModeIndexMove:I

    .line 647
    :cond_24
    iget-object v1, v0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mCameraTabModeMoreDraws:Ljava/util/List;

    iget v4, v0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mTabModeIndexMove:I

    iget-object v5, v0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mTabModeSelected:Lcom/android/camera/ui/tabedit/CameraTabEditDraw;

    invoke-interface {v1, v4, v5}, Ljava/util/List;->add(ILjava/lang/Object;)V

    .line 651
    :cond_25
    :goto_4
    iput-boolean v2, v0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->isUpdateRange:Z

    .line 652
    invoke-virtual/range {p0 .. p0}, Lcom/android/camera/ui/tabedit/CameraTabEditView;->resetSize()V

    .line 653
    invoke-direct/range {p0 .. p0}, Lcom/android/camera/ui/tabedit/CameraTabEditView;->resetDrawRects()V

    .line 654
    :cond_26
    iget-object v1, v0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mTabModeSelected:Lcom/android/camera/ui/tabedit/CameraTabEditDraw;

    if-eqz v1, :cond_29

    sget-boolean v4, Lcom/android/camera/ui/tabedit/CameraTabEditView;->isLongClickModule:Z

    if-nez v4, :cond_29

    .line 655
    iget v4, v0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mTabModeIndexBefore:I

    const/4 v5, -0x1

    if-eq v4, v5, :cond_27

    .line 656
    iget-object v8, v0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mCameraTabModeMoreDraws:Ljava/util/List;

    invoke-interface {v8, v4, v1}, Ljava/util/List;->add(ILjava/lang/Object;)V

    goto :goto_5

    .line 657
    :cond_27
    iget v4, v0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mTabModeIndexOtherLineBefore:I

    if-eq v4, v5, :cond_29

    .line 658
    invoke-virtual {v1}, Lcom/android/camera/ui/tabedit/CameraTabEditDraw;->getTabModeBean()Lcom/android/camera/ui/tabedit/CameraTabModeBean;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/camera/ui/tabedit/CameraTabModeBean;->isTabModeCanSelected()Z

    move-result v1

    if-nez v1, :cond_28

    goto/16 :goto_7

    .line 660
    :cond_28
    iget-object v1, v0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mCameraTabModeFirstDraws:Ljava/util/List;

    iget v4, v0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mTabModeIndexOtherLineBefore:I

    iget-object v5, v0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mTabModeSelected:Lcom/android/camera/ui/tabedit/CameraTabEditDraw;

    invoke-interface {v1, v4, v5}, Ljava/util/List;->add(ILjava/lang/Object;)V

    .line 664
    :cond_29
    :goto_5
    sput-boolean v3, Lcom/android/camera/ui/tabedit/CameraTabEditView;->isLongClickModule:Z

    .line 665
    iput v7, v0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->startTouchX:F

    .line 666
    iput v7, v0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->startTouchY:F

    .line 667
    iput-object v6, v0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mTabModeSelected:Lcom/android/camera/ui/tabedit/CameraTabEditDraw;

    .line 668
    iput-object v6, v0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mTabModeRectBefore:Landroid/graphics/RectF;

    .line 669
    iput-object v6, v0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mTabModeTextRectBefore:Landroid/graphics/RectF;

    const/4 v1, -0x1

    .line 670
    iput v1, v0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mTabModeIndexBefore:I

    .line 671
    iput v1, v0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mTabModeIndexMove:I

    .line 672
    iput v1, v0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mTabModeIndexOtherLine:I

    .line 673
    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->invalidate()V

    goto/16 :goto_7

    .line 463
    :cond_2a
    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getX()F

    move-result v1

    iput v1, v0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->startTouchX:F

    .line 464
    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getY()F

    move-result v1

    iput v1, v0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->startTouchY:F

    .line 465
    new-instance v1, Ljava/util/Timer;

    invoke-direct {v1}, Ljava/util/Timer;-><init>()V

    iput-object v1, v0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->timer:Ljava/util/Timer;

    .line 466
    new-instance v4, Lcom/android/camera/ui/tabedit/CameraTabEditView$1;

    invoke-direct {v4, v0}, Lcom/android/camera/ui/tabedit/CameraTabEditView$1;-><init>(Lcom/android/camera/ui/tabedit/CameraTabEditView;)V

    const-wide/16 v5, 0x190

    invoke-virtual {v1, v4, v5, v6}, Ljava/util/Timer;->schedule(Ljava/util/TimerTask;J)V

    .line 473
    iget v1, v0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->startTouchX:F

    iget v4, v0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->startTouchY:F

    invoke-direct {v0, v1, v4}, Lcom/android/camera/ui/tabedit/CameraTabEditView;->getSelectedTabModeMoreIndex(FF)I

    move-result v1

    iput v1, v0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mTabModeIndexBefore:I

    const/4 v4, -0x1

    if-eq v1, v4, :cond_2b

    .line 475
    iput v1, v0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mTabModeIndexMove:I

    .line 476
    iget-object v4, v0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mCameraTabModeMoreDraws:Ljava/util/List;

    invoke-interface {v4, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/camera/ui/tabedit/CameraTabEditDraw;

    iput-object v1, v0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mTabModeSelected:Lcom/android/camera/ui/tabedit/CameraTabEditDraw;

    .line 477
    iget-object v4, v0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mCameraTabModeMoreDraws:Ljava/util/List;

    invoke-interface {v4, v1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    .line 478
    iget-object v1, v0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mTabModeSelected:Lcom/android/camera/ui/tabedit/CameraTabEditDraw;

    invoke-virtual {v1}, Lcom/android/camera/ui/tabedit/CameraTabEditDraw;->getTabModeRect()Landroid/graphics/RectF;

    move-result-object v1

    iput-object v1, v0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mTabModeRectBefore:Landroid/graphics/RectF;

    .line 479
    iget-object v1, v0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mTabModeSelected:Lcom/android/camera/ui/tabedit/CameraTabEditDraw;

    invoke-virtual {v1}, Lcom/android/camera/ui/tabedit/CameraTabEditDraw;->getTabModeTextRect()Landroid/graphics/RectF;

    move-result-object v1

    iput-object v1, v0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mTabModeTextRectBefore:Landroid/graphics/RectF;

    const/4 v1, -0x1

    .line 481
    iput v1, v0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mTabModeIndexOtherLine:I

    .line 482
    iput-boolean v3, v0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mStartTouchLineIsFirstLine:Z

    goto :goto_6

    :cond_2b
    move v1, v4

    .line 485
    iget v3, v0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->startTouchX:F

    iget v4, v0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->startTouchY:F

    invoke-direct {v0, v3, v4}, Lcom/android/camera/ui/tabedit/CameraTabEditView;->getSelectedTabModeFirstIndex(FF)I

    move-result v3

    iput v3, v0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mTabModeIndexOtherLineBefore:I

    if-eq v3, v1, :cond_2d

    .line 487
    iget-object v1, v0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mCameraTabModeFirstDraws:Ljava/util/List;

    invoke-interface {v1, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/camera/ui/tabedit/CameraTabEditDraw;

    iput-object v1, v0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mTabModeSelected:Lcom/android/camera/ui/tabedit/CameraTabEditDraw;

    .line 488
    invoke-virtual {v1}, Lcom/android/camera/ui/tabedit/CameraTabEditDraw;->getTabModeBean()Lcom/android/camera/ui/tabedit/CameraTabModeBean;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/camera/ui/tabedit/CameraTabModeBean;->isTabModeCanSelected()Z

    move-result v1

    if-nez v1, :cond_2c

    goto :goto_7

    .line 490
    :cond_2c
    iget v1, v0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mTabModeIndexOtherLineBefore:I

    iput v1, v0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mTabModeIndexOtherLine:I

    .line 491
    iget-object v1, v0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mCameraTabModeFirstDraws:Ljava/util/List;

    iget-object v3, v0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mTabModeSelected:Lcom/android/camera/ui/tabedit/CameraTabEditDraw;

    invoke-interface {v1, v3}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    .line 492
    iget-object v1, v0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mTabModeSelected:Lcom/android/camera/ui/tabedit/CameraTabEditDraw;

    invoke-virtual {v1}, Lcom/android/camera/ui/tabedit/CameraTabEditDraw;->getTabModeRect()Landroid/graphics/RectF;

    move-result-object v1

    iput-object v1, v0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mTabModeRectBefore:Landroid/graphics/RectF;

    .line 493
    iget-object v1, v0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mTabModeSelected:Lcom/android/camera/ui/tabedit/CameraTabEditDraw;

    invoke-virtual {v1}, Lcom/android/camera/ui/tabedit/CameraTabEditDraw;->getTabModeTextRect()Landroid/graphics/RectF;

    move-result-object v1

    iput-object v1, v0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mTabModeTextRectBefore:Landroid/graphics/RectF;

    const/4 v1, -0x1

    .line 495
    iput v1, v0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mTabModeIndexMove:I

    .line 496
    iput-boolean v2, v0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mStartTouchLineIsFirstLine:Z

    .line 499
    :cond_2d
    :goto_6
    iget-object v1, v0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mTabModeSelected:Lcom/android/camera/ui/tabedit/CameraTabEditDraw;

    if-nez v1, :cond_2e

    .line 500
    iget v1, v0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->startTouchX:F

    iput v1, v0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->moveTouchPrefX:F

    .line 501
    iget v1, v0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->startTouchY:F

    iput v1, v0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->moveTouchPrefY:F

    :cond_2e
    :goto_7
    return v2
.end method

.method public resetSize()V
    .locals 3

    .line 234
    iget-object v0, p0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mCameraTabModeRectTitleMap:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->clear()V

    .line 235
    iget-object v0, p0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mCameraTabModeRectFirstMap:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->clear()V

    .line 236
    iget-object v0, p0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mCameraTabModeRectTextFirstMap:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->clear()V

    .line 237
    iget-object v0, p0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mCameraTabModeRectMoreMap:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->clear()V

    .line 238
    iget-object v0, p0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mCameraTabModeRectTextMoreMap:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->clear()V

    .line 240
    iget v0, p0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mViewTouchMoveBaseTop:F

    .line 242
    iget v1, p0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mTabModeTitleFirstTop:I

    int-to-float v1, v1

    add-float/2addr v0, v1

    iput v0, p0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mEveryLineHeight:F

    .line 243
    sget v0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->INDEX_LINE_TITLE_FIRST:I

    invoke-virtual {p0, v0}, Lcom/android/camera/ui/tabedit/CameraTabEditView;->initTitleSize(I)V

    .line 245
    iget v0, p0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mEveryLineHeight:F

    iget v1, p0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mTabModeFirstLineTopDistance:I

    int-to-float v1, v1

    add-float/2addr v0, v1

    iput v0, p0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mEveryLineHeight:F

    .line 246
    iget-object v0, p0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mCameraTabModeFirstDraws:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    iget-object v1, p0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mCameraTabModeRectFirstMap:Ljava/util/HashMap;

    iget-object v2, p0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mCameraTabModeRectTextFirstMap:Ljava/util/HashMap;

    invoke-virtual {p0, v0, v1, v2}, Lcom/android/camera/ui/tabedit/CameraTabEditView;->initTabModeSize(ILjava/util/HashMap;Ljava/util/HashMap;)V

    .line 247
    iget-object v0, p0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mCameraTabModeRectTextFirstMap:Ljava/util/HashMap;

    iget-object v1, p0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mCameraTabModeFirstDraws:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/graphics/RectF;

    iget v0, v0, Landroid/graphics/RectF;->bottom:F

    float-to-int v0, v0

    int-to-float v0, v0

    .line 249
    iget v1, p0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mTabModeTitleFirstLineDividerTop:I

    int-to-float v1, v1

    add-float/2addr v0, v1

    .line 250
    iput v0, p0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mTabModeMoreLineDivider:F

    .line 252
    iget v1, p0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mTabModeTitleMoreTop:I

    int-to-float v1, v1

    add-float/2addr v0, v1

    iput v0, p0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mEveryLineHeight:F

    .line 253
    sget v0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->INDEX_LINE_TITLE_MORE:I

    invoke-virtual {p0, v0}, Lcom/android/camera/ui/tabedit/CameraTabEditView;->initTitleSize(I)V

    .line 255
    iget v0, p0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mEveryLineHeight:F

    iget v1, p0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mTabModeMoreLineTopDistance:I

    int-to-float v1, v1

    add-float/2addr v0, v1

    iput v0, p0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mEveryLineHeight:F

    .line 256
    iget-object v0, p0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mCameraTabModeMoreDraws:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    iget-object v1, p0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mCameraTabModeRectMoreMap:Ljava/util/HashMap;

    iget-object v2, p0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mCameraTabModeRectTextMoreMap:Ljava/util/HashMap;

    invoke-virtual {p0, v0, v1, v2}, Lcom/android/camera/ui/tabedit/CameraTabEditView;->initTabModeSize(ILjava/util/HashMap;Ljava/util/HashMap;)V

    .line 257
    iget-object v0, p0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mCameraTabModeRectTextMoreMap:Ljava/util/HashMap;

    iget-object v1, p0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mCameraTabModeMoreDraws:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/graphics/RectF;

    iget v0, v0, Landroid/graphics/RectF;->bottom:F

    float-to-int v0, v0

    int-to-float v0, v0

    iput v0, p0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mEveryLineHeight:F

    .line 258
    iget v1, p0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mViewTouchMoveBaseTop:F

    const/4 v2, 0x0

    cmpl-float v2, v1, v2

    if-eqz v2, :cond_0

    iget-boolean v2, p0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->isUpdateRange:Z

    if-eqz v2, :cond_1

    :cond_0
    sub-float/2addr v0, v1

    const/high16 v1, 0x42200000    # 40.0f

    add-float/2addr v0, v1

    float-to-int v0, v0

    .line 259
    iput v0, p0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mViewModeRangeHeight:I

    const/4 v0, 0x0

    .line 260
    iput-boolean v0, p0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->isUpdateRange:Z

    :cond_1
    return-void
.end method

.method public setCanEdit(Z)V
    .locals 0

    .line 871
    iput-boolean p1, p0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->isCanEdit:Z

    return-void
.end method

.method public setTouchPosition(FF)V
    .locals 7

    .line 724
    iget-object v0, p0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mModeActionMore:Lcom/android/camera/ui/tabedit/ModeAction;

    invoke-virtual {v0, p1, p2}, Lcom/android/camera/ui/tabedit/ModeAction;->getSelectedTabModeIndex(FF)I

    move-result v0

    .line 725
    iget-object v1, p0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mModeActionMore:Lcom/android/camera/ui/tabedit/ModeAction;

    invoke-virtual {v1}, Lcom/android/camera/ui/tabedit/ModeAction;->getCurrentTabEditDraws()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    iget-object v2, p0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mCameraTabModeRectMoreMap:Ljava/util/HashMap;

    invoke-virtual {v2}, Ljava/util/HashMap;->size()I

    move-result v2

    const/4 v3, 0x1

    if-ne v1, v2, :cond_0

    .line 726
    iget-object v0, p0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mModeActionMore:Lcom/android/camera/ui/tabedit/ModeAction;

    invoke-virtual {v0, p1, p2, v3}, Lcom/android/camera/ui/tabedit/ModeAction;->getSelectedTabModeIndex(FFZ)I

    move-result v0

    .line 728
    :cond_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "setTouchPosition: size = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v4, "CAM_CameraTabEditView"

    invoke-static {v4, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 729
    iget v1, p0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mTabModeIndexMove:I

    const/4 v5, -0x1

    if-ne v1, v5, :cond_2

    .line 730
    iget-object v1, p0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mModeActionMore:Lcom/android/camera/ui/tabedit/ModeAction;

    invoke-virtual {v1}, Lcom/android/camera/ui/tabedit/ModeAction;->getCurrentTabEditDraws()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    .line 731
    iget-object v6, p0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mModeActionMore:Lcom/android/camera/ui/tabedit/ModeAction;

    invoke-virtual {v6, p1, p2, v3}, Lcom/android/camera/ui/tabedit/ModeAction;->getSelectedTabModeIndex(FFZ)I

    move-result p1

    .line 732
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " selectedIndex = "

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {v4, p2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    if-eq p1, v1, :cond_1

    if-nez v1, :cond_2

    :cond_1
    move v0, p1

    .line 737
    :cond_2
    iget p1, p0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mTabModeIndexMove:I

    if-eq p1, v0, :cond_5

    if-eq v0, v5, :cond_5

    .line 739
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "setTouchPosition: selectedTabModeIndex = "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, " mCurrentIndex = "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p2, p0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mTabModeIndexMove:I

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v4, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 740
    iget p1, p0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mTabModeIndexMove:I

    if-ne p1, v5, :cond_3

    .line 741
    iget-object p1, p0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mModeActionMore:Lcom/android/camera/ui/tabedit/ModeAction;

    invoke-virtual {p1}, Lcom/android/camera/ui/tabedit/ModeAction;->getCurrentTabEditDraws()Ljava/util/List;

    move-result-object p1

    iget-object p2, p0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mTabModeSelected:Lcom/android/camera/ui/tabedit/CameraTabEditDraw;

    invoke-interface {p1, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 742
    invoke-virtual {p0}, Lcom/android/camera/ui/tabedit/CameraTabEditView;->resetSize()V

    .line 743
    iget-object p1, p0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mModeActionMore:Lcom/android/camera/ui/tabedit/ModeAction;

    invoke-virtual {p1}, Lcom/android/camera/ui/tabedit/ModeAction;->getCurrentTabEditDraws()Ljava/util/List;

    move-result-object p1

    iget-object p2, p0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mTabModeSelected:Lcom/android/camera/ui/tabedit/CameraTabEditDraw;

    invoke-interface {p1, p2}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    .line 744
    iget-object p1, p0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mModeActionMore:Lcom/android/camera/ui/tabedit/ModeAction;

    invoke-virtual {p1}, Lcom/android/camera/ui/tabedit/ModeAction;->getTabModeSize()I

    move-result p1

    iput p1, p0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mTabModeIndexMove:I

    .line 746
    :cond_3
    iget p1, p0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mTabModeIndexMove:I

    if-le p1, v0, :cond_4

    goto :goto_0

    :cond_4
    const/4 v3, 0x0

    .line 747
    :goto_0
    iget-object p2, p0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mModeActionMore:Lcom/android/camera/ui/tabedit/ModeAction;

    invoke-virtual {p2, v3, v0, p1}, Lcom/android/camera/ui/tabedit/ModeAction;->getAnimatorRange(ZII)[I

    move-result-object p1

    .line 748
    iget-object p2, p0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mModeActionMore:Lcom/android/camera/ui/tabedit/ModeAction;

    invoke-virtual {p2, v3, p1}, Lcom/android/camera/ui/tabedit/ModeAction;->translateAnimatorDraws(Z[I)V

    .line 749
    iput v0, p0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mTabModeIndexMove:I

    .line 750
    iput v0, p0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mTabModeIndexBefore:I

    :cond_5
    return-void
.end method

.method public setTouchPositionFirst(FF)V
    .locals 6

    .line 683
    iget-object v0, p0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mModeActionFirst:Lcom/android/camera/ui/tabedit/ModeAction;

    invoke-virtual {v0, p1, p2}, Lcom/android/camera/ui/tabedit/ModeAction;->getSelectedTabModeIndex(FF)I

    move-result v0

    .line 684
    iget-object v1, p0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mModeActionFirst:Lcom/android/camera/ui/tabedit/ModeAction;

    invoke-virtual {v1}, Lcom/android/camera/ui/tabedit/ModeAction;->getCurrentTabEditDraws()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    iget-object v2, p0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mCameraTabModeRectFirstMap:Ljava/util/HashMap;

    invoke-virtual {v2}, Ljava/util/HashMap;->size()I

    move-result v2

    const/4 v3, 0x1

    if-ne v1, v2, :cond_0

    .line 685
    iget-object v0, p0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mModeActionFirst:Lcom/android/camera/ui/tabedit/ModeAction;

    invoke-virtual {v0, p1, p2, v3}, Lcom/android/camera/ui/tabedit/ModeAction;->getSelectedTabModeIndex(FFZ)I

    move-result v0

    .line 687
    :cond_0
    iget v1, p0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mTabModeIndexOtherLine:I

    const-string v2, "CAM_CameraTabEditView"

    const/4 v4, -0x1

    if-ne v1, v4, :cond_1

    .line 688
    iget-object v1, p0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mModeActionFirst:Lcom/android/camera/ui/tabedit/ModeAction;

    invoke-virtual {v1}, Lcom/android/camera/ui/tabedit/ModeAction;->getCurrentTabEditDraws()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    .line 689
    iget-object v5, p0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mModeActionFirst:Lcom/android/camera/ui/tabedit/ModeAction;

    invoke-virtual {v5, p1, p2, v3}, Lcom/android/camera/ui/tabedit/ModeAction;->getSelectedTabModeIndex(FFZ)I

    move-result p1

    .line 690
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "setTouchPositionFirst: size = "

    invoke-virtual {p2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, " selectedIndex = "

    invoke-virtual {p2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {v2, p2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    if-ne p1, v1, :cond_1

    move v0, p1

    .line 695
    :cond_1
    iget p1, p0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mTabModeIndexOtherLine:I

    if-eq p1, v0, :cond_5

    if-eq v0, v4, :cond_5

    .line 697
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "setTouchPositionFirst: selectedTabModeIndex = "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, " mCurrentIndex = "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p2, p0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mTabModeIndexOtherLine:I

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v2, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 698
    iget p1, p0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mTabModeIndexOtherLine:I

    const/4 p2, 0x0

    if-ne p1, v4, :cond_3

    .line 699
    iget-object p1, p0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mModeActionFirst:Lcom/android/camera/ui/tabedit/ModeAction;

    invoke-virtual {p1}, Lcom/android/camera/ui/tabedit/ModeAction;->getCurrentTabEditDraws()Ljava/util/List;

    move-result-object p1

    iget-object v1, p0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mTabModeSelected:Lcom/android/camera/ui/tabedit/CameraTabEditDraw;

    invoke-interface {p1, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 700
    invoke-virtual {p0}, Lcom/android/camera/ui/tabedit/CameraTabEditView;->resetSize()V

    .line 701
    iget-object p1, p0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mModeActionFirst:Lcom/android/camera/ui/tabedit/ModeAction;

    invoke-virtual {p1}, Lcom/android/camera/ui/tabedit/ModeAction;->getCurrentTabEditDraws()Ljava/util/List;

    move-result-object p1

    iget-object v1, p0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mTabModeSelected:Lcom/android/camera/ui/tabedit/CameraTabEditDraw;

    invoke-interface {p1, v1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    .line 702
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "setTouchPositionFirst: mModeActionFirst.getTabModeSize() = "

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mModeActionFirst:Lcom/android/camera/ui/tabedit/ModeAction;

    invoke-virtual {v1}, Lcom/android/camera/ui/tabedit/ModeAction;->getTabModeSize()I

    move-result v1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v2, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 704
    iget-object p1, p0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mModeActionFirst:Lcom/android/camera/ui/tabedit/ModeAction;

    invoke-virtual {p1}, Lcom/android/camera/ui/tabedit/ModeAction;->getTabModeSize()I

    move-result p1

    if-eq v0, p1, :cond_2

    .line 705
    iget-object p1, p0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mModeActionFirst:Lcom/android/camera/ui/tabedit/ModeAction;

    invoke-virtual {p1}, Lcom/android/camera/ui/tabedit/ModeAction;->getTabModeSize()I

    move-result v1

    invoke-virtual {p1, v3, v0, v1}, Lcom/android/camera/ui/tabedit/ModeAction;->getAnimatorRange(ZII)[I

    move-result-object p1

    .line 706
    iget-object v1, p0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mModeActionFirst:Lcom/android/camera/ui/tabedit/ModeAction;

    invoke-virtual {v1, v3, p1}, Lcom/android/camera/ui/tabedit/ModeAction;->translateAnimatorDraws(Z[I)V

    .line 709
    :cond_2
    iget-object p1, p0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mModeActionMore:Lcom/android/camera/ui/tabedit/ModeAction;

    invoke-virtual {p1}, Lcom/android/camera/ui/tabedit/ModeAction;->getTabModeSize()I

    move-result v1

    invoke-virtual {p1, v3, p2, v1}, Lcom/android/camera/ui/tabedit/ModeAction;->getAnimatorRange(ZII)[I

    move-result-object p1

    .line 710
    iget-object v1, p0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mModeActionMore:Lcom/android/camera/ui/tabedit/ModeAction;

    invoke-virtual {v1}, Lcom/android/camera/ui/tabedit/ModeAction;->startUpdateTitleDraws()V

    .line 711
    iget-object v1, p0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mModeActionMore:Lcom/android/camera/ui/tabedit/ModeAction;

    invoke-virtual {v1, p2, p1}, Lcom/android/camera/ui/tabedit/ModeAction;->translateAnimatorDraws(Z[I)V

    goto :goto_1

    :cond_3
    if-le p1, v0, :cond_4

    goto :goto_0

    :cond_4
    move v3, p2

    .line 714
    :goto_0
    iget-object p2, p0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mModeActionFirst:Lcom/android/camera/ui/tabedit/ModeAction;

    invoke-virtual {p2, v3, v0, p1}, Lcom/android/camera/ui/tabedit/ModeAction;->getAnimatorRange(ZII)[I

    move-result-object p1

    .line 715
    iget-object p2, p0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mModeActionFirst:Lcom/android/camera/ui/tabedit/ModeAction;

    invoke-virtual {p2, v3, p1}, Lcom/android/camera/ui/tabedit/ModeAction;->translateAnimatorDraws(Z[I)V

    .line 717
    :goto_1
    iput v0, p0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mTabModeIndexOtherLine:I

    .line 718
    iput v0, p0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mTabModeIndexOtherLineBefore:I

    :cond_5
    return-void
.end method

.method public translateWholeViewAnimator(FF)V
    .locals 4

    sub-float/2addr p2, p1

    const/high16 v0, 0x3f800000    # 1.0f

    mul-float/2addr v0, p2

    .line 795
    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    float-to-long v0, v0

    .line 796
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "translateWholeViewAnimator: diff = "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v3, " durationTime = "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "CAM_CameraTabEditView"

    invoke-static {v3, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v2, 0x1

    .line 797
    iput-boolean v2, p0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mIsUpdateTranslateWholeView:Z

    .line 798
    new-instance v2, Landroid/animation/ValueAnimator;

    invoke-direct {v2}, Landroid/animation/ValueAnimator;-><init>()V

    iput-object v2, p0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mTranslateWholeViewValueAnimator:Landroid/animation/ValueAnimator;

    .line 799
    new-instance v3, Landroid/view/animation/LinearInterpolator;

    invoke-direct {v3}, Landroid/view/animation/LinearInterpolator;-><init>()V

    invoke-virtual {v2, v3}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 800
    iget-object v2, p0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mTranslateWholeViewValueAnimator:Landroid/animation/ValueAnimator;

    const/4 v3, 0x2

    new-array v3, v3, [F

    fill-array-data v3, :array_0

    invoke-virtual {v2, v3}, Landroid/animation/ValueAnimator;->setFloatValues([F)V

    .line 801
    iget-object v2, p0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mTranslateWholeViewValueAnimator:Landroid/animation/ValueAnimator;

    invoke-virtual {v2, v0, v1}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    move-result-object v0

    new-instance v1, Lcom/android/camera/ui/tabedit/CameraTabEditView$2;

    invoke-direct {v1, p0, p1, p2}, Lcom/android/camera/ui/tabedit/CameraTabEditView$2;-><init>(Lcom/android/camera/ui/tabedit/CameraTabEditView;FF)V

    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 813
    iget-object p1, p0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mTranslateWholeViewValueAnimator:Landroid/animation/ValueAnimator;

    new-instance p2, Lcom/android/camera/ui/tabedit/CameraTabEditView$3;

    invoke-direct {p2, p0}, Lcom/android/camera/ui/tabedit/CameraTabEditView$3;-><init>(Lcom/android/camera/ui/tabedit/CameraTabEditView;)V

    invoke-virtual {p1, p2}, Landroid/animation/ValueAnimator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    .line 826
    iget-object p0, p0, Lcom/android/camera/ui/tabedit/CameraTabEditView;->mTranslateWholeViewValueAnimator:Landroid/animation/ValueAnimator;

    invoke-virtual {p0}, Landroid/animation/ValueAnimator;->start()V

    return-void

    :array_0
    .array-data 4
        0x0
        0x3f800000    # 1.0f
    .end array-data
.end method
