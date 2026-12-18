.class public Lcom/android/camera/ui/ModeTabRecyclerView;
.super Landroidx/recyclerview/widget/RecyclerView;
.source "ModeTabRecyclerView.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/camera/ui/ModeTabRecyclerView$OnSwitchModeListener;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "CAM_ModeTabRecyclerView"


# instance fields
.field private mOnSwitchModeListener:Lcom/android/camera/ui/ModeTabRecyclerView$OnSwitchModeListener;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0
    .param p1    # Landroid/content/Context;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param

    .line 17
    invoke-direct {p0, p1}, Landroidx/recyclerview/widget/RecyclerView;-><init>(Landroid/content/Context;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0
    .param p1    # Landroid/content/Context;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Landroid/util/AttributeSet;
        .annotation build Landroidx/annotation/Nullable;
        .end annotation
    .end param

    .line 21
    invoke-direct {p0, p1, p2}, Landroidx/recyclerview/widget/RecyclerView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method


# virtual methods
.method public fling(II)Z
    .locals 0

    .line 0
    const/4 p0, 0x0

    return p0
.end method

.method public onInterceptTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 1

    .line 39
    iget-object v0, p0, Lcom/android/camera/ui/ModeTabRecyclerView;->mOnSwitchModeListener:Lcom/android/camera/ui/ModeTabRecyclerView$OnSwitchModeListener;

    if-eqz v0, :cond_0

    invoke-interface {v0}, Lcom/android/camera/ui/ModeTabRecyclerView$OnSwitchModeListener;->onSwitchingMode()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p0, 0x0

    return p0

    .line 42
    :cond_0
    invoke-super {p0, p1}, Landroidx/recyclerview/widget/RecyclerView;->onInterceptTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p0

    return p0
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 1

    .line 47
    iget-object v0, p0, Lcom/android/camera/ui/ModeTabRecyclerView;->mOnSwitchModeListener:Lcom/android/camera/ui/ModeTabRecyclerView$OnSwitchModeListener;

    if-eqz v0, :cond_0

    invoke-interface {v0}, Lcom/android/camera/ui/ModeTabRecyclerView$OnSwitchModeListener;->onSwitchingMode()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p0, 0x0

    return p0

    .line 50
    :cond_0
    invoke-super {p0, p1}, Landroidx/recyclerview/widget/RecyclerView;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p0

    return p0
.end method

.method public setOnSwitchModeListener(Lcom/android/camera/ui/ModeTabRecyclerView$OnSwitchModeListener;)V
    .locals 0
    .param p1    # Lcom/android/camera/ui/ModeTabRecyclerView$OnSwitchModeListener;
        .annotation build Landroidx/annotation/Nullable;
        .end annotation
    .end param

    .line 29
    iput-object p1, p0, Lcom/android/camera/ui/ModeTabRecyclerView;->mOnSwitchModeListener:Lcom/android/camera/ui/ModeTabRecyclerView$OnSwitchModeListener;

    return-void
.end method
