.class public Lcom/android/camera/AnimationManager$SpacesItemDecoration;
.super Landroidx/recyclerview/widget/RecyclerView$ItemDecoration;
.source "AnimationManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/camera/AnimationManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "SpacesItemDecoration"
.end annotation


# instance fields
.field mSpaceLeft:I

.field mSpaceTop:I

.field final synthetic this$0:Lcom/android/camera/AnimationManager;


# direct methods
.method public constructor <init>(Lcom/android/camera/AnimationManager;II)V
    .locals 0

    .line 2240
    iput-object p1, p0, Lcom/android/camera/AnimationManager$SpacesItemDecoration;->this$0:Lcom/android/camera/AnimationManager;

    invoke-direct {p0}, Landroidx/recyclerview/widget/RecyclerView$ItemDecoration;-><init>()V

    .line 2241
    iput p2, p0, Lcom/android/camera/AnimationManager$SpacesItemDecoration;->mSpaceLeft:I

    .line 2242
    iput p3, p0, Lcom/android/camera/AnimationManager$SpacesItemDecoration;->mSpaceTop:I

    return-void
.end method


# virtual methods
.method public getItemOffsets(Landroid/graphics/Rect;Landroid/view/View;Landroidx/recyclerview/widget/RecyclerView;Landroidx/recyclerview/widget/RecyclerView$State;)V
    .locals 0

    .line 2247
    iget p3, p0, Lcom/android/camera/AnimationManager$SpacesItemDecoration;->mSpaceTop:I

    iput p3, p1, Landroid/graphics/Rect;->top:I

    .line 2248
    iput p3, p1, Landroid/graphics/Rect;->bottom:I

    .line 2249
    iget p3, p0, Lcom/android/camera/AnimationManager$SpacesItemDecoration;->mSpaceLeft:I

    iput p3, p1, Landroid/graphics/Rect;->left:I

    .line 2250
    iput p3, p1, Landroid/graphics/Rect;->right:I

    .line 2251
    iget-object p0, p0, Lcom/android/camera/AnimationManager$SpacesItemDecoration;->this$0:Lcom/android/camera/AnimationManager;

    invoke-static {p0}, Lcom/android/camera/AnimationManager;->access$2500(Lcom/android/camera/AnimationManager;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x0

    .line 2252
    invoke-virtual {p2, p0}, Landroid/view/View;->setAlpha(F)V

    :cond_0
    return-void
.end method
