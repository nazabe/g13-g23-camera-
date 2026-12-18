.class Lcom/android/camera/FilterPhotoMeisheUI$3;
.super Ljava/lang/Object;
.source "FilterPhotoMeisheUI.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/FilterPhotoMeisheUI;->unInit()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/camera/FilterPhotoMeisheUI;


# direct methods
.method constructor <init>(Lcom/android/camera/FilterPhotoMeisheUI;)V
    .locals 0

    .line 162
    iput-object p1, p0, Lcom/android/camera/FilterPhotoMeisheUI$3;->this$0:Lcom/android/camera/FilterPhotoMeisheUI;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 164
    iget-object v0, p0, Lcom/android/camera/FilterPhotoMeisheUI$3;->this$0:Lcom/android/camera/FilterPhotoMeisheUI;

    invoke-static {v0}, Lcom/android/camera/FilterPhotoMeisheUI;->access$000(Lcom/android/camera/FilterPhotoMeisheUI;)Lcom/android/camera/CameraActivity;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getGLContainer()Landroid/widget/FrameLayout;

    move-result-object v0

    .line 165
    iget-object p0, p0, Lcom/android/camera/FilterPhotoMeisheUI$3;->this$0:Lcom/android/camera/FilterPhotoMeisheUI;

    invoke-static {p0}, Lcom/android/camera/FilterPhotoMeisheUI;->access$000(Lcom/android/camera/FilterPhotoMeisheUI;)Lcom/android/camera/CameraActivity;

    move-result-object p0

    invoke-virtual {p0}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    const v1, 0x7f0602b4

    invoke-virtual {p0, v1}, Landroid/content/res/Resources;->getColor(I)I

    move-result p0

    invoke-virtual {v0, p0}, Landroid/widget/FrameLayout;->setBackgroundColor(I)V

    const/16 p0, 0x8

    .line 166
    invoke-virtual {v0, p0}, Landroid/widget/FrameLayout;->setVisibility(I)V

    return-void
.end method
