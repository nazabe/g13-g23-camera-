.class public Lcom/android/camera/ui/BackBokehIcon;
.super Lcom/android/camera/ui/RotateImageView;
.source "BackBokehIcon.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field private final TAG:Ljava/lang/String;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 40
    invoke-direct {p0, p1}, Lcom/android/camera/ui/RotateImageView;-><init>(Landroid/content/Context;)V

    const-string p1, "CAM_BackBokehIcon"

    .line 37
    iput-object p1, p0, Lcom/android/camera/ui/BackBokehIcon;->TAG:Ljava/lang/String;

    .line 41
    invoke-direct {p0}, Lcom/android/camera/ui/BackBokehIcon;->init()V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    .line 45
    invoke-direct {p0, p1, p2}, Lcom/android/camera/ui/RotateImageView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const-string p1, "CAM_BackBokehIcon"

    .line 37
    iput-object p1, p0, Lcom/android/camera/ui/BackBokehIcon;->TAG:Ljava/lang/String;

    .line 46
    invoke-direct {p0}, Lcom/android/camera/ui/BackBokehIcon;->init()V

    return-void
.end method

.method private init()V
    .locals 2

    .line 50
    invoke-virtual {p0}, Landroid/widget/ImageView;->getContext()Landroid/content/Context;

    move-result-object v0

    check-cast v0, Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndexForQuick()I

    move-result v0

    const/16 v1, 0xc

    if-ne v0, v1, :cond_0

    const v0, 0x7f0801b6

    .line 52
    invoke-virtual {p0, v0}, Landroidx/appcompat/widget/AppCompatImageView;->setImageResource(I)V

    goto :goto_0

    :cond_0
    const v0, 0x7f0801b5

    .line 54
    invoke-virtual {p0, v0}, Landroidx/appcompat/widget/AppCompatImageView;->setImageResource(I)V

    .line 56
    :goto_0
    invoke-virtual {p0, p0}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 61
    invoke-virtual {p0}, Landroid/widget/ImageView;->getContext()Landroid/content/Context;

    move-result-object p1

    check-cast p1, Lcom/android/camera/CameraActivity;

    invoke-virtual {p1}, Lcom/android/camera/CameraActivity;->closeSettingPopupList()Z

    .line 62
    invoke-virtual {p0}, Landroid/widget/ImageView;->getContext()Landroid/content/Context;

    move-result-object p1

    check-cast p1, Lcom/android/camera/CameraActivity;

    invoke-virtual {p1}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result p1

    const/16 v0, 0xc

    if-eq p1, v0, :cond_0

    .line 64
    invoke-virtual {p0}, Landroid/widget/ImageView;->getContext()Landroid/content/Context;

    move-result-object p0

    check-cast p0, Lcom/android/camera/CameraActivity;

    invoke-virtual {p0, v0}, Lcom/android/camera/CameraActivity;->onModuleSelected(I)V

    goto :goto_0

    .line 66
    :cond_0
    invoke-virtual {p0}, Landroid/widget/ImageView;->getContext()Landroid/content/Context;

    move-result-object p0

    check-cast p0, Lcom/android/camera/CameraActivity;

    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Lcom/android/camera/CameraActivity;->onModuleSelected(I)V

    :goto_0
    return-void
.end method
