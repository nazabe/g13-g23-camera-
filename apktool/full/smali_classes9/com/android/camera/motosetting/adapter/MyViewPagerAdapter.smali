.class public Lcom/android/camera/motosetting/adapter/MyViewPagerAdapter;
.super Landroidx/fragment/app/FragmentStatePagerAdapter;
.source "MyViewPagerAdapter.java"


# instance fields
.field private context:Landroid/content/Context;

.field private final myFragmentTitles:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final myFragments:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroidx/fragment/app/Fragment;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Landroidx/fragment/app/FragmentManager;Landroid/content/Context;)V
    .locals 0

    .line 21
    invoke-direct {p0, p1}, Landroidx/fragment/app/FragmentStatePagerAdapter;-><init>(Landroidx/fragment/app/FragmentManager;)V

    .line 16
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lcom/android/camera/motosetting/adapter/MyViewPagerAdapter;->myFragments:Ljava/util/List;

    .line 17
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lcom/android/camera/motosetting/adapter/MyViewPagerAdapter;->myFragmentTitles:Ljava/util/List;

    .line 22
    iput-object p2, p0, Lcom/android/camera/motosetting/adapter/MyViewPagerAdapter;->context:Landroid/content/Context;

    return-void
.end method


# virtual methods
.method public addFragment(Landroidx/fragment/app/Fragment;Ljava/lang/String;)V
    .locals 1

    .line 26
    iget-object v0, p0, Lcom/android/camera/motosetting/adapter/MyViewPagerAdapter;->myFragments:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 27
    iget-object p0, p0, Lcom/android/camera/motosetting/adapter/MyViewPagerAdapter;->myFragmentTitles:Ljava/util/List;

    invoke-interface {p0, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public getCount()I
    .locals 0

    .line 37
    iget-object p0, p0, Lcom/android/camera/motosetting/adapter/MyViewPagerAdapter;->myFragments:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result p0

    return p0
.end method

.method public getItem(I)Landroidx/fragment/app/Fragment;
    .locals 0

    .line 32
    iget-object p0, p0, Lcom/android/camera/motosetting/adapter/MyViewPagerAdapter;->myFragments:Ljava/util/List;

    invoke-interface {p0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroidx/fragment/app/Fragment;

    return-object p0
.end method

.method public getPageTitle(I)Ljava/lang/CharSequence;
    .locals 0

    .line 42
    iget-object p0, p0, Lcom/android/camera/motosetting/adapter/MyViewPagerAdapter;->myFragmentTitles:Ljava/util/List;

    invoke-interface {p0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/CharSequence;

    return-object p0
.end method
