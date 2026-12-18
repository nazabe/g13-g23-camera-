.class public Lcom/android/camera/ui/FilmstripBottomControls;
.super Landroid/widget/RelativeLayout;
.source "FilmstripBottomControls.java"

# interfaces
.implements Lcom/android/camera/CameraActivity$OnActionBarVisibilityListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/camera/ui/FilmstripBottomControls$BottomControlsListener;
    }
.end annotation


# instance fields
.field private mEditButton:Landroid/widget/ImageButton;

.field private mListener:Lcom/android/camera/ui/FilmstripBottomControls$BottomControlsListener;

.field private mTinyPlanetButton:Landroid/widget/ImageButton;

.field private mViewPhotoSphereButton:Landroid/widget/ImageButton;


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    .line 62
    invoke-direct {p0, p1, p2}, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method static synthetic access$000(Lcom/android/camera/ui/FilmstripBottomControls;)Lcom/android/camera/ui/FilmstripBottomControls$BottomControlsListener;
    .locals 0

    .line 32
    iget-object p0, p0, Lcom/android/camera/ui/FilmstripBottomControls;->mListener:Lcom/android/camera/ui/FilmstripBottomControls$BottomControlsListener;

    return-object p0
.end method

.method private static setVisibility(Landroid/view/View;Z)V
    .locals 1

    .line 134
    new-instance v0, Lcom/android/camera/ui/FilmstripBottomControls$4;

    invoke-direct {v0, p0, p1}, Lcom/android/camera/ui/FilmstripBottomControls$4;-><init>(Landroid/view/View;Z)V

    invoke-virtual {p0, v0}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    return-void
.end method


# virtual methods
.method public onActionBarVisibilityChanged(Z)V
    .locals 0

    if-eqz p1, :cond_0

    const/4 p1, 0x0

    goto :goto_0

    :cond_0
    const/4 p1, 0x4

    .line 146
    :goto_0
    invoke-virtual {p0, p1}, Landroid/widget/RelativeLayout;->setVisibility(I)V

    return-void
.end method

.method protected onFinishInflate()V
    .locals 2

    .line 67
    invoke-super {p0}, Landroid/widget/RelativeLayout;->onFinishInflate()V

    const v0, 0x7f09013f

    .line 69
    invoke-virtual {p0, v0}, Landroid/widget/RelativeLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageButton;

    iput-object v0, p0, Lcom/android/camera/ui/FilmstripBottomControls;->mEditButton:Landroid/widget/ImageButton;

    .line 70
    new-instance v1, Lcom/android/camera/ui/FilmstripBottomControls$1;

    invoke-direct {v1, p0}, Lcom/android/camera/ui/FilmstripBottomControls$1;-><init>(Lcom/android/camera/ui/FilmstripBottomControls;)V

    invoke-virtual {v0, v1}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v0, 0x7f090140

    .line 80
    invoke-virtual {p0, v0}, Landroid/widget/RelativeLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageButton;

    iput-object v0, p0, Lcom/android/camera/ui/FilmstripBottomControls;->mViewPhotoSphereButton:Landroid/widget/ImageButton;

    .line 81
    new-instance v1, Lcom/android/camera/ui/FilmstripBottomControls$2;

    invoke-direct {v1, p0}, Lcom/android/camera/ui/FilmstripBottomControls$2;-><init>(Lcom/android/camera/ui/FilmstripBottomControls;)V

    invoke-virtual {v0, v1}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v0, 0x7f090141

    .line 91
    invoke-virtual {p0, v0}, Landroid/widget/RelativeLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageButton;

    iput-object v0, p0, Lcom/android/camera/ui/FilmstripBottomControls;->mTinyPlanetButton:Landroid/widget/ImageButton;

    .line 92
    new-instance v1, Lcom/android/camera/ui/FilmstripBottomControls$3;

    invoke-direct {v1, p0}, Lcom/android/camera/ui/FilmstripBottomControls$3;-><init>(Lcom/android/camera/ui/FilmstripBottomControls;)V

    invoke-virtual {v0, v1}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method public setEditButtonVisibility(Z)V
    .locals 0

    .line 113
    iget-object p0, p0, Lcom/android/camera/ui/FilmstripBottomControls;->mEditButton:Landroid/widget/ImageButton;

    invoke-static {p0, p1}, Lcom/android/camera/ui/FilmstripBottomControls;->setVisibility(Landroid/view/View;Z)V

    return-void
.end method

.method public setListener(Lcom/android/camera/ui/FilmstripBottomControls$BottomControlsListener;)V
    .locals 0

    .line 106
    iput-object p1, p0, Lcom/android/camera/ui/FilmstripBottomControls;->mListener:Lcom/android/camera/ui/FilmstripBottomControls$BottomControlsListener;

    return-void
.end method

.method public setTinyPlanetButtonVisibility(Z)V
    .locals 0

    .line 127
    iget-object p0, p0, Lcom/android/camera/ui/FilmstripBottomControls;->mTinyPlanetButton:Landroid/widget/ImageButton;

    invoke-static {p0, p1}, Lcom/android/camera/ui/FilmstripBottomControls;->setVisibility(Landroid/view/View;Z)V

    return-void
.end method

.method public setViewPhotoSphereButtonVisibility(Z)V
    .locals 0

    .line 120
    iget-object p0, p0, Lcom/android/camera/ui/FilmstripBottomControls;->mViewPhotoSphereButton:Landroid/widget/ImageButton;

    invoke-static {p0, p1}, Lcom/android/camera/ui/FilmstripBottomControls;->setVisibility(Landroid/view/View;Z)V

    return-void
.end method
