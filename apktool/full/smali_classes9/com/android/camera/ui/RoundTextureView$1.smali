.class Lcom/android/camera/ui/RoundTextureView$1;
.super Landroid/view/ViewOutlineProvider;
.source "RoundTextureView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/ui/RoundTextureView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/camera/ui/RoundTextureView;


# direct methods
.method constructor <init>(Lcom/android/camera/ui/RoundTextureView;)V
    .locals 0

    .line 46
    iput-object p1, p0, Lcom/android/camera/ui/RoundTextureView$1;->this$0:Lcom/android/camera/ui/RoundTextureView;

    invoke-direct {p0}, Landroid/view/ViewOutlineProvider;-><init>()V

    return-void
.end method


# virtual methods
.method public getOutline(Landroid/view/View;Landroid/graphics/Outline;)V
    .locals 7

    .line 49
    iget-object v0, p0, Lcom/android/camera/ui/RoundTextureView$1;->this$0:Lcom/android/camera/ui/RoundTextureView;

    invoke-static {v0}, Lcom/android/camera/ui/RoundTextureView;->access$000(Lcom/android/camera/ui/RoundTextureView;)Lcom/android/camera/CameraActivity;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    .line 50
    :cond_0
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    .line 51
    invoke-virtual {p1, v0}, Landroid/view/View;->getGlobalVisibleRect(Landroid/graphics/Rect;)Z

    .line 53
    iget-object p1, p0, Lcom/android/camera/ui/RoundTextureView$1;->this$0:Lcom/android/camera/ui/RoundTextureView;

    invoke-static {p1}, Lcom/android/camera/ui/RoundTextureView;->access$100(Lcom/android/camera/ui/RoundTextureView;)I

    move-result p1

    invoke-static {p1}, Lcom/android/camera/util/CameraUtil;->getRatioCameraId(I)I

    move-result p1

    .line 55
    iget-object v1, p0, Lcom/android/camera/ui/RoundTextureView$1;->this$0:Lcom/android/camera/ui/RoundTextureView;

    invoke-static {v1}, Lcom/android/camera/ui/RoundTextureView;->access$000(Lcom/android/camera/ui/RoundTextureView;)Lcom/android/camera/CameraActivity;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndexForQuick()I

    move-result v1

    const v2, 0x400e38e4

    const v3, 0x7f120665

    const/16 v4, 0x1e

    const v5, 0x7f120663

    const v6, 0x3fe38e39

    if-ltz v1, :cond_5

    iget-object v1, p0, Lcom/android/camera/ui/RoundTextureView$1;->this$0:Lcom/android/camera/ui/RoundTextureView;

    .line 56
    invoke-static {v1}, Lcom/android/camera/ui/RoundTextureView;->access$000(Lcom/android/camera/ui/RoundTextureView;)Lcom/android/camera/CameraActivity;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndexForQuick()I

    move-result v1

    if-ge v1, v4, :cond_5

    .line 57
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v1

    const-string v4, "pref_camera2_photo_aspect_ratio_key"

    invoke-virtual {v1, v4, p1}, Lcom/android/camera/SettingsManager;->getValue(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p1

    const v1, 0x7f120664

    if-nez p1, :cond_1

    .line 59
    iget-object p1, p0, Lcom/android/camera/ui/RoundTextureView$1;->this$0:Lcom/android/camera/ui/RoundTextureView;

    invoke-static {p1}, Lcom/android/camera/ui/RoundTextureView;->access$000(Lcom/android/camera/ui/RoundTextureView;)Lcom/android/camera/CameraActivity;

    move-result-object p1

    invoke-virtual {p1}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p1

    .line 61
    :cond_1
    iget-object v4, p0, Lcom/android/camera/ui/RoundTextureView$1;->this$0:Lcom/android/camera/ui/RoundTextureView;

    invoke-static {v4}, Lcom/android/camera/ui/RoundTextureView;->access$000(Lcom/android/camera/ui/RoundTextureView;)Lcom/android/camera/CameraActivity;

    move-result-object v4

    invoke-virtual {v4}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    invoke-virtual {v4, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 62
    iget-object p1, p0, Lcom/android/camera/ui/RoundTextureView$1;->this$0:Lcom/android/camera/ui/RoundTextureView;

    const v1, 0x3faaaaab

    invoke-static {p1, v1}, Lcom/android/camera/ui/RoundTextureView;->access$202(Lcom/android/camera/ui/RoundTextureView;F)F

    goto :goto_0

    .line 63
    :cond_2
    iget-object v1, p0, Lcom/android/camera/ui/RoundTextureView$1;->this$0:Lcom/android/camera/ui/RoundTextureView;

    invoke-static {v1}, Lcom/android/camera/ui/RoundTextureView;->access$000(Lcom/android/camera/ui/RoundTextureView;)Lcom/android/camera/CameraActivity;

    move-result-object v1

    invoke-virtual {v1}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1, v5}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3

    .line 64
    iget-object p1, p0, Lcom/android/camera/ui/RoundTextureView$1;->this$0:Lcom/android/camera/ui/RoundTextureView;

    invoke-static {p1, v6}, Lcom/android/camera/ui/RoundTextureView;->access$202(Lcom/android/camera/ui/RoundTextureView;F)F

    goto :goto_0

    .line 65
    :cond_3
    iget-object v1, p0, Lcom/android/camera/ui/RoundTextureView$1;->this$0:Lcom/android/camera/ui/RoundTextureView;

    invoke-static {v1}, Lcom/android/camera/ui/RoundTextureView;->access$000(Lcom/android/camera/ui/RoundTextureView;)Lcom/android/camera/CameraActivity;

    move-result-object v1

    invoke-virtual {v1}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1, v3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_4

    .line 66
    iget-object p1, p0, Lcom/android/camera/ui/RoundTextureView$1;->this$0:Lcom/android/camera/ui/RoundTextureView;

    invoke-static {p1, v2}, Lcom/android/camera/ui/RoundTextureView;->access$202(Lcom/android/camera/ui/RoundTextureView;F)F

    .line 68
    :cond_4
    :goto_0
    iget-object p1, p0, Lcom/android/camera/ui/RoundTextureView$1;->this$0:Lcom/android/camera/ui/RoundTextureView;

    invoke-static {p1}, Lcom/android/camera/ui/RoundTextureView;->access$000(Lcom/android/camera/ui/RoundTextureView;)Lcom/android/camera/CameraActivity;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndexForQuick()I

    move-result p1

    const/16 v1, 0x15

    if-ne p1, v1, :cond_9

    .line 69
    iget-object p1, p0, Lcom/android/camera/ui/RoundTextureView$1;->this$0:Lcom/android/camera/ui/RoundTextureView;

    invoke-static {p1, v6}, Lcom/android/camera/ui/RoundTextureView;->access$202(Lcom/android/camera/ui/RoundTextureView;F)F

    goto :goto_1

    .line 71
    :cond_5
    iget-object v1, p0, Lcom/android/camera/ui/RoundTextureView$1;->this$0:Lcom/android/camera/ui/RoundTextureView;

    invoke-static {v1}, Lcom/android/camera/ui/RoundTextureView;->access$000(Lcom/android/camera/ui/RoundTextureView;)Lcom/android/camera/CameraActivity;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndexForQuick()I

    move-result v1

    if-lt v1, v4, :cond_8

    iget-object v1, p0, Lcom/android/camera/ui/RoundTextureView$1;->this$0:Lcom/android/camera/ui/RoundTextureView;

    .line 72
    invoke-static {v1}, Lcom/android/camera/ui/RoundTextureView;->access$000(Lcom/android/camera/ui/RoundTextureView;)Lcom/android/camera/CameraActivity;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndexForQuick()I

    move-result v1

    const/16 v4, 0x32

    if-ge v1, v4, :cond_8

    .line 73
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v1

    const-string v4, "pref_camera2_video_aspect_ratio_key"

    invoke-virtual {v1, v4, p1}, Lcom/android/camera/SettingsManager;->getValue(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_6

    .line 75
    iget-object p1, p0, Lcom/android/camera/ui/RoundTextureView$1;->this$0:Lcom/android/camera/ui/RoundTextureView;

    invoke-static {p1}, Lcom/android/camera/ui/RoundTextureView;->access$000(Lcom/android/camera/ui/RoundTextureView;)Lcom/android/camera/CameraActivity;

    move-result-object p1

    invoke-virtual {p1}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1, v5}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p1

    .line 77
    :cond_6
    iget-object v1, p0, Lcom/android/camera/ui/RoundTextureView$1;->this$0:Lcom/android/camera/ui/RoundTextureView;

    invoke-static {v1}, Lcom/android/camera/ui/RoundTextureView;->access$000(Lcom/android/camera/ui/RoundTextureView;)Lcom/android/camera/CameraActivity;

    move-result-object v1

    invoke-virtual {v1}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1, v5}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_7

    .line 78
    iget-object p1, p0, Lcom/android/camera/ui/RoundTextureView$1;->this$0:Lcom/android/camera/ui/RoundTextureView;

    invoke-static {p1, v6}, Lcom/android/camera/ui/RoundTextureView;->access$202(Lcom/android/camera/ui/RoundTextureView;F)F

    goto :goto_1

    .line 79
    :cond_7
    iget-object v1, p0, Lcom/android/camera/ui/RoundTextureView$1;->this$0:Lcom/android/camera/ui/RoundTextureView;

    invoke-static {v1}, Lcom/android/camera/ui/RoundTextureView;->access$000(Lcom/android/camera/ui/RoundTextureView;)Lcom/android/camera/CameraActivity;

    move-result-object v1

    invoke-virtual {v1}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1, v3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_9

    .line 80
    iget-object p1, p0, Lcom/android/camera/ui/RoundTextureView$1;->this$0:Lcom/android/camera/ui/RoundTextureView;

    invoke-static {p1, v2}, Lcom/android/camera/ui/RoundTextureView;->access$202(Lcom/android/camera/ui/RoundTextureView;F)F

    goto :goto_1

    .line 83
    :cond_8
    iget-object p1, p0, Lcom/android/camera/ui/RoundTextureView$1;->this$0:Lcom/android/camera/ui/RoundTextureView;

    invoke-static {p1, v6}, Lcom/android/camera/ui/RoundTextureView;->access$202(Lcom/android/camera/ui/RoundTextureView;F)F

    .line 86
    :cond_9
    :goto_1
    iget-object p1, p0, Lcom/android/camera/ui/RoundTextureView$1;->this$0:Lcom/android/camera/ui/RoundTextureView;

    invoke-static {p1}, Lcom/android/camera/ui/RoundTextureView;->access$000(Lcom/android/camera/ui/RoundTextureView;)Lcom/android/camera/CameraActivity;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object p1

    iget-object v1, p0, Lcom/android/camera/ui/RoundTextureView$1;->this$0:Lcom/android/camera/ui/RoundTextureView;

    invoke-static {v1}, Lcom/android/camera/ui/RoundTextureView;->access$200(Lcom/android/camera/ui/RoundTextureView;)F

    move-result v1

    invoke-virtual {p1, v1}, Lcom/android/camera/CaptureUI;->getTopBarMargin(F)I

    move-result p1

    .line 87
    iget-object v1, p0, Lcom/android/camera/ui/RoundTextureView$1;->this$0:Lcom/android/camera/ui/RoundTextureView;

    invoke-static {v1}, Lcom/android/camera/ui/RoundTextureView;->access$000(Lcom/android/camera/ui/RoundTextureView;)Lcom/android/camera/CameraActivity;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/camera/CaptureUI;->getBottomMargin()I

    move-result v1

    .line 88
    new-instance v2, Landroid/graphics/Rect;

    iget v3, v0, Landroid/graphics/Rect;->right:I

    iget v4, v0, Landroid/graphics/Rect;->left:I

    sub-int/2addr v3, v4

    const/4 v4, 0x0

    sub-int/2addr v3, v4

    iget v5, v0, Landroid/graphics/Rect;->bottom:I

    iget v0, v0, Landroid/graphics/Rect;->top:I

    sub-int/2addr v5, v0

    sub-int/2addr v5, v1

    invoke-direct {v2, v4, p1, v3, v5}, Landroid/graphics/Rect;-><init>(IIII)V

    .line 89
    iget-object p0, p0, Lcom/android/camera/ui/RoundTextureView$1;->this$0:Lcom/android/camera/ui/RoundTextureView;

    invoke-static {p0}, Lcom/android/camera/ui/RoundTextureView;->access$300(Lcom/android/camera/ui/RoundTextureView;)I

    move-result p0

    int-to-float p0, p0

    invoke-virtual {p2, v2, p0}, Landroid/graphics/Outline;->setRoundRect(Landroid/graphics/Rect;F)V

    return-void
.end method
