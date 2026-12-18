.class public Lcom/android/camera/AnimationManager$PreviewCoverViewOutlineProvider;
.super Landroid/view/ViewOutlineProvider;
.source "AnimationManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/camera/AnimationManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "PreviewCoverViewOutlineProvider"
.end annotation


# instance fields
.field private mRadius:F

.field final synthetic this$0:Lcom/android/camera/AnimationManager;


# direct methods
.method public constructor <init>(Lcom/android/camera/AnimationManager;F)V
    .locals 0

    .line 2733
    iput-object p1, p0, Lcom/android/camera/AnimationManager$PreviewCoverViewOutlineProvider;->this$0:Lcom/android/camera/AnimationManager;

    invoke-direct {p0}, Landroid/view/ViewOutlineProvider;-><init>()V

    .line 2734
    iput p2, p0, Lcom/android/camera/AnimationManager$PreviewCoverViewOutlineProvider;->mRadius:F

    return-void
.end method


# virtual methods
.method public getOutline(Landroid/view/View;Landroid/graphics/Outline;)V
    .locals 6

    .line 2739
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    .line 2740
    invoke-virtual {p1, v0}, Landroid/view/View;->getGlobalVisibleRect(Landroid/graphics/Rect;)Z

    .line 2741
    new-instance p1, Landroid/graphics/Rect;

    iget v1, v0, Landroid/graphics/Rect;->left:I

    iget-object v2, p0, Lcom/android/camera/AnimationManager$PreviewCoverViewOutlineProvider;->this$0:Lcom/android/camera/AnimationManager;

    iget v3, v2, Lcom/android/camera/AnimationManager;->mNextTopMargin:I

    iget v4, v0, Landroid/graphics/Rect;->right:I

    sub-int/2addr v4, v1

    iget v5, v0, Landroid/graphics/Rect;->bottom:I

    iget v0, v0, Landroid/graphics/Rect;->top:I

    sub-int/2addr v5, v0

    iget v0, v2, Lcom/android/camera/AnimationManager;->mNextBottomMargin:I

    sub-int/2addr v5, v0

    invoke-direct {p1, v1, v3, v4, v5}, Landroid/graphics/Rect;-><init>(IIII)V

    .line 2742
    iget p0, p0, Lcom/android/camera/AnimationManager$PreviewCoverViewOutlineProvider;->mRadius:F

    invoke-virtual {p2, p1, p0}, Landroid/graphics/Outline;->setRoundRect(Landroid/graphics/Rect;F)V

    return-void
.end method
