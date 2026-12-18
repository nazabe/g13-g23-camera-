.class public Lcom/android/camera/ui/ParallaxListViewHelper$ListViewParallaxedItem;
.super Lcom/android/camera/ui/ParallaxedView;
.source "ParallaxListViewHelper.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/camera/ui/ParallaxListViewHelper;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4
    name = "ListViewParallaxedItem"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/camera/ui/ParallaxListViewHelper;


# direct methods
.method public constructor <init>(Lcom/android/camera/ui/ParallaxListViewHelper;Landroid/view/View;)V
    .locals 0

    .line 122
    iput-object p1, p0, Lcom/android/camera/ui/ParallaxListViewHelper$ListViewParallaxedItem;->this$0:Lcom/android/camera/ui/ParallaxListViewHelper;

    .line 123
    invoke-direct {p0, p2}, Lcom/android/camera/ui/ParallaxedView;-><init>(Landroid/view/View;)V

    return-void
.end method


# virtual methods
.method protected translatePreICS(Landroid/view/View;F)V
    .locals 1

    .line 128
    new-instance p1, Landroid/view/animation/TranslateAnimation;

    const/4 v0, 0x0

    invoke-direct {p1, v0, v0, p2, p2}, Landroid/view/animation/TranslateAnimation;-><init>(FFFF)V

    invoke-virtual {p0, p1}, Lcom/android/camera/ui/ParallaxedView;->addAnimation(Landroid/view/animation/Animation;)V

    return-void
.end method
