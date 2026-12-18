.class Lcom/android/camera/AnimationManager$13;
.super Ljava/lang/Object;
.source "AnimationManager.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/AnimationManager;->hideThumbnailPreviewAnimation()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/camera/AnimationManager;


# direct methods
.method constructor <init>(Lcom/android/camera/AnimationManager;)V
    .locals 0

    .line 1360
    iput-object p1, p0, Lcom/android/camera/AnimationManager$13;->this$0:Lcom/android/camera/AnimationManager;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 1362
    iget-object v0, p0, Lcom/android/camera/AnimationManager$13;->this$0:Lcom/android/camera/AnimationManager;

    iget-object v0, v0, Lcom/android/camera/AnimationManager;->mPreviewCoverThumbnail:Landroid/widget/ImageView;

    const/4 v1, 0x0

    const/16 v2, 0x8

    if-eqz v0, :cond_0

    .line 1363
    invoke-virtual {v0, v2}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 1364
    iget-object v0, p0, Lcom/android/camera/AnimationManager$13;->this$0:Lcom/android/camera/AnimationManager;

    iget-object v0, v0, Lcom/android/camera/AnimationManager;->mPreviewCoverThumbnail:Landroid/widget/ImageView;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setAlpha(F)V

    .line 1366
    :cond_0
    iget-object v0, p0, Lcom/android/camera/AnimationManager$13;->this$0:Lcom/android/camera/AnimationManager;

    iget-object v0, v0, Lcom/android/camera/AnimationManager;->mPreviewBackgroundThumbnail:Landroid/widget/ImageView;

    if-eqz v0, :cond_1

    .line 1367
    invoke-virtual {v0, v2}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 1368
    iget-object v0, p0, Lcom/android/camera/AnimationManager$13;->this$0:Lcom/android/camera/AnimationManager;

    iget-object v0, v0, Lcom/android/camera/AnimationManager;->mPreviewBackgroundThumbnail:Landroid/widget/ImageView;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setAlpha(F)V

    .line 1370
    :cond_1
    iget-object p0, p0, Lcom/android/camera/AnimationManager$13;->this$0:Lcom/android/camera/AnimationManager;

    iget-object p0, p0, Lcom/android/camera/AnimationManager;->mPreviewCoverThumbnailTips:Landroid/widget/TextView;

    if-eqz p0, :cond_2

    .line 1371
    invoke-virtual {p0, v2}, Landroid/widget/TextView;->setVisibility(I)V

    :cond_2
    return-void
.end method
