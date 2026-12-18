.class public Lcom/android/camera/motosetting/adapter/SectionedSpanSizeLookup;
.super Landroidx/recyclerview/widget/GridLayoutManager$SpanSizeLookup;
.source "SectionedSpanSizeLookup.java"


# instance fields
.field protected adapter:Lcom/android/camera/motosetting/adapter/SectionedRecyclerViewAdapter;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/android/camera/motosetting/adapter/SectionedRecyclerViewAdapter<",
            "***>;"
        }
    .end annotation
.end field

.field protected layoutManager:Landroidx/recyclerview/widget/GridLayoutManager;


# direct methods
.method public constructor <init>(Lcom/android/camera/motosetting/adapter/SectionedRecyclerViewAdapter;Landroidx/recyclerview/widget/GridLayoutManager;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/android/camera/motosetting/adapter/SectionedRecyclerViewAdapter<",
            "***>;",
            "Landroidx/recyclerview/widget/GridLayoutManager;",
            ")V"
        }
    .end annotation

    .line 32
    invoke-direct {p0}, Landroidx/recyclerview/widget/GridLayoutManager$SpanSizeLookup;-><init>()V

    .line 33
    iput-object p1, p0, Lcom/android/camera/motosetting/adapter/SectionedSpanSizeLookup;->adapter:Lcom/android/camera/motosetting/adapter/SectionedRecyclerViewAdapter;

    .line 34
    iput-object p2, p0, Lcom/android/camera/motosetting/adapter/SectionedSpanSizeLookup;->layoutManager:Landroidx/recyclerview/widget/GridLayoutManager;

    return-void
.end method


# virtual methods
.method public getSpanSize(I)I
    .locals 1

    .line 40
    iget-object v0, p0, Lcom/android/camera/motosetting/adapter/SectionedSpanSizeLookup;->adapter:Lcom/android/camera/motosetting/adapter/SectionedRecyclerViewAdapter;

    invoke-virtual {v0, p1}, Lcom/android/camera/motosetting/adapter/SectionedRecyclerViewAdapter;->isSectionHeaderPosition(I)Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/android/camera/motosetting/adapter/SectionedSpanSizeLookup;->adapter:Lcom/android/camera/motosetting/adapter/SectionedRecyclerViewAdapter;

    invoke-virtual {v0, p1}, Lcom/android/camera/motosetting/adapter/SectionedRecyclerViewAdapter;->isSectionFooterPosition(I)Z

    move-result p1

    if-eqz p1, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x1

    return p0

    .line 41
    :cond_1
    :goto_0
    iget-object p0, p0, Lcom/android/camera/motosetting/adapter/SectionedSpanSizeLookup;->layoutManager:Landroidx/recyclerview/widget/GridLayoutManager;

    invoke-virtual {p0}, Landroidx/recyclerview/widget/GridLayoutManager;->getSpanCount()I

    move-result p0

    return p0
.end method
