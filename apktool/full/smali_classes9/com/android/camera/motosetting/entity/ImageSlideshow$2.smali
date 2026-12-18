.class Lcom/android/camera/motosetting/entity/ImageSlideshow$2;
.super Ljava/lang/Object;
.source "ImageSlideshow.java"

# interfaces
.implements Landroidx/viewpager/widget/ViewPager$OnPageChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/motosetting/entity/ImageSlideshow;->setViewPager(Ljava/util/List;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/camera/motosetting/entity/ImageSlideshow;


# direct methods
.method constructor <init>(Lcom/android/camera/motosetting/entity/ImageSlideshow;)V
    .locals 0

    .line 280
    iput-object p1, p0, Lcom/android/camera/motosetting/entity/ImageSlideshow$2;->this$0:Lcom/android/camera/motosetting/entity/ImageSlideshow;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onPageScrollStateChanged(I)V
    .locals 0

    if-eqz p1, :cond_0

    goto :goto_0

    .line 312
    :cond_0
    iget-object p0, p0, Lcom/android/camera/motosetting/entity/ImageSlideshow$2;->this$0:Lcom/android/camera/motosetting/entity/ImageSlideshow;

    invoke-static {p0}, Lcom/android/camera/motosetting/entity/ImageSlideshow;->access$600(Lcom/android/camera/motosetting/entity/ImageSlideshow;)Landroidx/viewpager/widget/ViewPager;

    move-result-object p1

    invoke-virtual {p1}, Landroidx/viewpager/widget/ViewPager;->getCurrentItem()I

    move-result p1

    invoke-static {p0, p1}, Lcom/android/camera/motosetting/entity/ImageSlideshow;->access$502(Lcom/android/camera/motosetting/entity/ImageSlideshow;I)I

    :goto_0
    return-void
.end method

.method public onPageScrolled(IFI)V
    .locals 0

    .line 0
    return-void
.end method

.method public onPageSelected(I)V
    .locals 4

    const/4 v0, 0x0

    move v1, v0

    .line 288
    :goto_0
    iget-object v2, p0, Lcom/android/camera/motosetting/entity/ImageSlideshow$2;->this$0:Lcom/android/camera/motosetting/entity/ImageSlideshow;

    invoke-static {v2}, Lcom/android/camera/motosetting/entity/ImageSlideshow;->access$100(Lcom/android/camera/motosetting/entity/ImageSlideshow;)Landroid/widget/LinearLayout;

    move-result-object v2

    invoke-virtual {v2}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v2

    if-ge v1, v2, :cond_2

    if-ne v1, p1, :cond_0

    .line 290
    iget-object v2, p0, Lcom/android/camera/motosetting/entity/ImageSlideshow$2;->this$0:Lcom/android/camera/motosetting/entity/ImageSlideshow;

    invoke-static {v2}, Lcom/android/camera/motosetting/entity/ImageSlideshow;->access$100(Lcom/android/camera/motosetting/entity/ImageSlideshow;)Landroid/widget/LinearLayout;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    const v3, 0x7f0800f5

    invoke-virtual {v2, v3}, Landroid/view/View;->setBackgroundResource(I)V

    .line 291
    iget-object v2, p0, Lcom/android/camera/motosetting/entity/ImageSlideshow$2;->this$0:Lcom/android/camera/motosetting/entity/ImageSlideshow;

    invoke-static {v2}, Lcom/android/camera/motosetting/entity/ImageSlideshow;->access$200(Lcom/android/camera/motosetting/entity/ImageSlideshow;)Landroid/util/SparseBooleanArray;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/util/SparseBooleanArray;->get(I)Z

    move-result v2

    if-nez v2, :cond_1

    .line 292
    iget-object v2, p0, Lcom/android/camera/motosetting/entity/ImageSlideshow$2;->this$0:Lcom/android/camera/motosetting/entity/ImageSlideshow;

    invoke-static {v2}, Lcom/android/camera/motosetting/entity/ImageSlideshow;->access$300(Lcom/android/camera/motosetting/entity/ImageSlideshow;)Landroid/animation/Animator;

    move-result-object v2

    iget-object v3, p0, Lcom/android/camera/motosetting/entity/ImageSlideshow$2;->this$0:Lcom/android/camera/motosetting/entity/ImageSlideshow;

    invoke-static {v3}, Lcom/android/camera/motosetting/entity/ImageSlideshow;->access$100(Lcom/android/camera/motosetting/entity/ImageSlideshow;)Landroid/widget/LinearLayout;

    move-result-object v3

    invoke-virtual {v3, v1}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/animation/Animator;->setTarget(Ljava/lang/Object;)V

    .line 293
    iget-object v2, p0, Lcom/android/camera/motosetting/entity/ImageSlideshow$2;->this$0:Lcom/android/camera/motosetting/entity/ImageSlideshow;

    invoke-static {v2}, Lcom/android/camera/motosetting/entity/ImageSlideshow;->access$300(Lcom/android/camera/motosetting/entity/ImageSlideshow;)Landroid/animation/Animator;

    move-result-object v2

    invoke-virtual {v2}, Landroid/animation/Animator;->start()V

    .line 294
    iget-object v2, p0, Lcom/android/camera/motosetting/entity/ImageSlideshow$2;->this$0:Lcom/android/camera/motosetting/entity/ImageSlideshow;

    invoke-static {v2}, Lcom/android/camera/motosetting/entity/ImageSlideshow;->access$200(Lcom/android/camera/motosetting/entity/ImageSlideshow;)Landroid/util/SparseBooleanArray;

    move-result-object v2

    const/4 v3, 0x1

    invoke-virtual {v2, v1, v3}, Landroid/util/SparseBooleanArray;->put(IZ)V

    goto :goto_1

    .line 297
    :cond_0
    iget-object v2, p0, Lcom/android/camera/motosetting/entity/ImageSlideshow$2;->this$0:Lcom/android/camera/motosetting/entity/ImageSlideshow;

    invoke-static {v2}, Lcom/android/camera/motosetting/entity/ImageSlideshow;->access$100(Lcom/android/camera/motosetting/entity/ImageSlideshow;)Landroid/widget/LinearLayout;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    const v3, 0x7f0800f6

    invoke-virtual {v2, v3}, Landroid/view/View;->setBackgroundResource(I)V

    .line 298
    iget-object v2, p0, Lcom/android/camera/motosetting/entity/ImageSlideshow$2;->this$0:Lcom/android/camera/motosetting/entity/ImageSlideshow;

    invoke-static {v2}, Lcom/android/camera/motosetting/entity/ImageSlideshow;->access$200(Lcom/android/camera/motosetting/entity/ImageSlideshow;)Landroid/util/SparseBooleanArray;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/util/SparseBooleanArray;->get(I)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 299
    iget-object v2, p0, Lcom/android/camera/motosetting/entity/ImageSlideshow$2;->this$0:Lcom/android/camera/motosetting/entity/ImageSlideshow;

    invoke-static {v2}, Lcom/android/camera/motosetting/entity/ImageSlideshow;->access$400(Lcom/android/camera/motosetting/entity/ImageSlideshow;)Landroid/animation/Animator;

    move-result-object v2

    iget-object v3, p0, Lcom/android/camera/motosetting/entity/ImageSlideshow$2;->this$0:Lcom/android/camera/motosetting/entity/ImageSlideshow;

    invoke-static {v3}, Lcom/android/camera/motosetting/entity/ImageSlideshow;->access$100(Lcom/android/camera/motosetting/entity/ImageSlideshow;)Landroid/widget/LinearLayout;

    move-result-object v3

    invoke-virtual {v3, v1}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/animation/Animator;->setTarget(Ljava/lang/Object;)V

    .line 300
    iget-object v2, p0, Lcom/android/camera/motosetting/entity/ImageSlideshow$2;->this$0:Lcom/android/camera/motosetting/entity/ImageSlideshow;

    invoke-static {v2}, Lcom/android/camera/motosetting/entity/ImageSlideshow;->access$400(Lcom/android/camera/motosetting/entity/ImageSlideshow;)Landroid/animation/Animator;

    move-result-object v2

    invoke-virtual {v2}, Landroid/animation/Animator;->start()V

    .line 301
    iget-object v2, p0, Lcom/android/camera/motosetting/entity/ImageSlideshow$2;->this$0:Lcom/android/camera/motosetting/entity/ImageSlideshow;

    invoke-static {v2}, Lcom/android/camera/motosetting/entity/ImageSlideshow;->access$200(Lcom/android/camera/motosetting/entity/ImageSlideshow;)Landroid/util/SparseBooleanArray;

    move-result-object v2

    invoke-virtual {v2, v1, v0}, Landroid/util/SparseBooleanArray;->put(IZ)V

    :cond_1
    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto/16 :goto_0

    :cond_2
    return-void
.end method
