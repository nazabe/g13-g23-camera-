.class public Lcom/android/camera/MacroDistancePhotoUI;
.super Ljava/lang/Object;
.source "MacroDistancePhotoUI.java"


# instance fields
.field private closeModule:Landroid/widget/TextView;

.field private mActivity:Lcom/android/camera/CameraActivity;

.field private mProxy:Lcom/android/camera/MacroDistancePhotoModuleProxy;

.field private view:Landroid/view/View;


# direct methods
.method protected constructor <init>(Lcom/android/camera/CameraActivity;Lcom/android/camera/MacroDistancePhotoModuleProxy;)V
    .locals 0

    .line 32
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 33
    iput-object p1, p0, Lcom/android/camera/MacroDistancePhotoUI;->mActivity:Lcom/android/camera/CameraActivity;

    .line 34
    iput-object p2, p0, Lcom/android/camera/MacroDistancePhotoUI;->mProxy:Lcom/android/camera/MacroDistancePhotoModuleProxy;

    return-void
.end method

.method static synthetic access$000(Lcom/android/camera/MacroDistancePhotoUI;)Lcom/android/camera/CameraActivity;
    .locals 0

    .line 27
    iget-object p0, p0, Lcom/android/camera/MacroDistancePhotoUI;->mActivity:Lcom/android/camera/CameraActivity;

    return-object p0
.end method


# virtual methods
.method public initUI()V
    .locals 3

    .line 38
    iget-object v0, p0, Lcom/android/camera/MacroDistancePhotoUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-static {v0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    iget-object v1, p0, Lcom/android/camera/MacroDistancePhotoUI;->mActivity:Lcom/android/camera/CameraActivity;

    .line 39
    invoke-virtual {v1}, Lcom/android/camera/CameraActivity;->getPrivateLayoutContainer()Landroid/widget/FrameLayout;

    move-result-object v1

    const v2, 0x7f0c007b

    .line 38
    invoke-virtual {v0, v2, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/android/camera/MacroDistancePhotoUI;->view:Landroid/view/View;

    .line 40
    iget-object v0, p0, Lcom/android/camera/MacroDistancePhotoUI;->mActivity:Lcom/android/camera/CameraActivity;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/android/camera/CameraActivity;->setModeSwipeNavVisible(Z)V

    .line 41
    iget-object v0, p0, Lcom/android/camera/MacroDistancePhotoUI;->view:Landroid/view/View;

    const v1, 0x7f0900c0

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/android/camera/MacroDistancePhotoUI;->closeModule:Landroid/widget/TextView;

    .line 42
    iget-object v1, p0, Lcom/android/camera/MacroDistancePhotoUI;->mActivity:Lcom/android/camera/CameraActivity;

    const v2, 0x7f120123

    invoke-virtual {v1, v2}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 43
    iget-object v0, p0, Lcom/android/camera/MacroDistancePhotoUI;->closeModule:Landroid/widget/TextView;

    new-instance v1, Lcom/android/camera/MacroDistancePhotoUI$1;

    invoke-direct {v1, p0}, Lcom/android/camera/MacroDistancePhotoUI$1;-><init>(Lcom/android/camera/MacroDistancePhotoUI;)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method
