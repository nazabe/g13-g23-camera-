.class Lcom/android/camera/motosetting/entity/ImageSlideshow$ImageTitlePagerAdapter;
.super Landroidx/viewpager/widget/PagerAdapter;
.source "ImageSlideshow.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/camera/motosetting/entity/ImageSlideshow;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "ImageTitlePagerAdapter"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/camera/motosetting/entity/ImageSlideshow;


# direct methods
.method constructor <init>(Lcom/android/camera/motosetting/entity/ImageSlideshow;)V
    .locals 0

    .line 237
    iput-object p1, p0, Lcom/android/camera/motosetting/entity/ImageSlideshow$ImageTitlePagerAdapter;->this$0:Lcom/android/camera/motosetting/entity/ImageSlideshow;

    invoke-direct {p0}, Landroidx/viewpager/widget/PagerAdapter;-><init>()V

    return-void
.end method


# virtual methods
.method public destroyItem(Landroid/view/ViewGroup;ILjava/lang/Object;)V
    .locals 0

    .line 257
    check-cast p3, Landroid/view/View;

    invoke-virtual {p1, p3}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    return-void
.end method

.method public getCount()I
    .locals 0

    .line 240
    iget-object p0, p0, Lcom/android/camera/motosetting/entity/ImageSlideshow$ImageTitlePagerAdapter;->this$0:Lcom/android/camera/motosetting/entity/ImageSlideshow;

    invoke-static {p0}, Lcom/android/camera/motosetting/entity/ImageSlideshow;->access$000(Lcom/android/camera/motosetting/entity/ImageSlideshow;)Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result p0

    return p0
.end method

.method public getItemPosition(Ljava/lang/Object;)I
    .locals 0
    .param p1    # Ljava/lang/Object;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param

    .line 0
    const/4 p0, -0x2

    return p0
.end method

.method public instantiateItem(Landroid/view/ViewGroup;I)Ljava/lang/Object;
    .locals 0

    .line 250
    iget-object p0, p0, Lcom/android/camera/motosetting/entity/ImageSlideshow$ImageTitlePagerAdapter;->this$0:Lcom/android/camera/motosetting/entity/ImageSlideshow;

    invoke-static {p0}, Lcom/android/camera/motosetting/entity/ImageSlideshow;->access$000(Lcom/android/camera/motosetting/entity/ImageSlideshow;)Ljava/util/List;

    move-result-object p0

    invoke-interface {p0, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/view/View;

    .line 251
    invoke-virtual {p1, p0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    return-object p0
.end method

.method public isViewFromObject(Landroid/view/View;Ljava/lang/Object;)Z
    .locals 0

    .line 0
    if-ne p1, p2, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method
