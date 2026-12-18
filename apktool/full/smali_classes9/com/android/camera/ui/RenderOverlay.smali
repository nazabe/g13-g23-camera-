.class public Lcom/android/camera/ui/RenderOverlay;
.super Landroid/widget/FrameLayout;
.source "RenderOverlay.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/camera/ui/RenderOverlay$RenderView;,
        Lcom/android/camera/ui/RenderOverlay$Renderer;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "CAM_Overlay"


# instance fields
.field private mClients:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/android/camera/ui/RenderOverlay$Renderer;",
            ">;"
        }
    .end annotation
.end field

.field private mGestures:Lcom/android/camera/PreviewGestures;

.field private mPosition:[I

.field private mRenderView:Lcom/android/camera/ui/RenderOverlay$RenderView;

.field private mTouchClients:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/android/camera/ui/RenderOverlay$Renderer;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    .line 54
    invoke-direct {p0, p1, p2}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/4 p2, 0x2

    new-array p2, p2, [I

    .line 51
    iput-object p2, p0, Lcom/android/camera/ui/RenderOverlay;->mPosition:[I

    .line 55
    new-instance p2, Lcom/android/camera/ui/RenderOverlay$RenderView;

    invoke-direct {p2, p0, p1}, Lcom/android/camera/ui/RenderOverlay$RenderView;-><init>(Lcom/android/camera/ui/RenderOverlay;Landroid/content/Context;)V

    iput-object p2, p0, Lcom/android/camera/ui/RenderOverlay;->mRenderView:Lcom/android/camera/ui/RenderOverlay$RenderView;

    .line 56
    new-instance p1, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v0, -0x1

    invoke-direct {p1, v0, v0}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p0, p2, p1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 58
    new-instance p1, Ljava/util/ArrayList;

    const/16 p2, 0xa

    invoke-direct {p1, p2}, Ljava/util/ArrayList;-><init>(I)V

    iput-object p1, p0, Lcom/android/camera/ui/RenderOverlay;->mClients:Ljava/util/List;

    .line 59
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1, p2}, Ljava/util/ArrayList;-><init>(I)V

    iput-object p1, p0, Lcom/android/camera/ui/RenderOverlay;->mTouchClients:Ljava/util/List;

    const/4 p1, 0x0

    .line 60
    invoke-virtual {p0, p1}, Landroid/widget/FrameLayout;->setWillNotDraw(Z)V

    return-void
.end method

.method static synthetic access$000(Lcom/android/camera/ui/RenderOverlay;)Ljava/util/List;
    .locals 0

    .line 32
    iget-object p0, p0, Lcom/android/camera/ui/RenderOverlay;->mTouchClients:Ljava/util/List;

    return-object p0
.end method

.method static synthetic access$100(Lcom/android/camera/ui/RenderOverlay;)V
    .locals 0

    .line 32
    invoke-direct {p0}, Lcom/android/camera/ui/RenderOverlay;->adjustPosition()V

    return-void
.end method

.method static synthetic access$200(Lcom/android/camera/ui/RenderOverlay;)Ljava/util/List;
    .locals 0

    .line 32
    iget-object p0, p0, Lcom/android/camera/ui/RenderOverlay;->mClients:Ljava/util/List;

    return-object p0
.end method

.method private adjustPosition()V
    .locals 1

    .line 118
    iget-object v0, p0, Lcom/android/camera/ui/RenderOverlay;->mPosition:[I

    invoke-virtual {p0, v0}, Landroid/widget/FrameLayout;->getLocationInWindow([I)V

    return-void
.end method


# virtual methods
.method public addRenderer(ILcom/android/camera/ui/RenderOverlay$Renderer;)V
    .locals 2

    .line 77
    iget-object v0, p0, Lcom/android/camera/ui/RenderOverlay;->mClients:Ljava/util/List;

    invoke-interface {v0, p1, p2}, Ljava/util/List;->add(ILjava/lang/Object;)V

    .line 78
    invoke-interface {p2, p0}, Lcom/android/camera/ui/RenderOverlay$Renderer;->setOverlay(Lcom/android/camera/ui/RenderOverlay;)V

    .line 79
    invoke-virtual {p0}, Landroid/widget/FrameLayout;->getLeft()I

    move-result p1

    invoke-virtual {p0}, Landroid/widget/FrameLayout;->getTop()I

    move-result v0

    invoke-virtual {p0}, Landroid/widget/FrameLayout;->getRight()I

    move-result v1

    invoke-virtual {p0}, Landroid/widget/FrameLayout;->getBottom()I

    move-result p0

    invoke-interface {p2, p1, v0, v1, p0}, Lcom/android/camera/ui/RenderOverlay$Renderer;->layout(IIII)V

    return-void
.end method

.method public addRenderer(Lcom/android/camera/ui/RenderOverlay$Renderer;)V
    .locals 3

    .line 68
    iget-object v0, p0, Lcom/android/camera/ui/RenderOverlay;->mClients:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 69
    invoke-interface {p1, p0}, Lcom/android/camera/ui/RenderOverlay$Renderer;->setOverlay(Lcom/android/camera/ui/RenderOverlay;)V

    .line 70
    invoke-interface {p1}, Lcom/android/camera/ui/RenderOverlay$Renderer;->handlesTouch()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 71
    iget-object v0, p0, Lcom/android/camera/ui/RenderOverlay;->mTouchClients:Ljava/util/List;

    const/4 v1, 0x0

    invoke-interface {v0, v1, p1}, Ljava/util/List;->add(ILjava/lang/Object;)V

    .line 73
    :cond_0
    invoke-virtual {p0}, Landroid/widget/FrameLayout;->getLeft()I

    move-result v0

    invoke-virtual {p0}, Landroid/widget/FrameLayout;->getTop()I

    move-result v1

    invoke-virtual {p0}, Landroid/widget/FrameLayout;->getRight()I

    move-result v2

    invoke-virtual {p0}, Landroid/widget/FrameLayout;->getBottom()I

    move-result p0

    invoke-interface {p1, v0, v1, v2, p0}, Lcom/android/camera/ui/RenderOverlay$Renderer;->layout(IIII)V

    return-void
.end method

.method public directDispatchTouch(Landroid/view/MotionEvent;Lcom/android/camera/ui/RenderOverlay$Renderer;)Z
    .locals 1

    .line 111
    iget-object v0, p0, Lcom/android/camera/ui/RenderOverlay;->mRenderView:Lcom/android/camera/ui/RenderOverlay$RenderView;

    invoke-virtual {v0, p2}, Lcom/android/camera/ui/RenderOverlay$RenderView;->setTouchTarget(Lcom/android/camera/ui/RenderOverlay$Renderer;)V

    .line 112
    iget-object p2, p0, Lcom/android/camera/ui/RenderOverlay;->mRenderView:Lcom/android/camera/ui/RenderOverlay$RenderView;

    invoke-virtual {p2, p1}, Lcom/android/camera/ui/RenderOverlay$RenderView;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    .line 113
    iget-object p0, p0, Lcom/android/camera/ui/RenderOverlay;->mRenderView:Lcom/android/camera/ui/RenderOverlay$RenderView;

    const/4 p2, 0x0

    invoke-virtual {p0, p2}, Lcom/android/camera/ui/RenderOverlay$RenderView;->setTouchTarget(Lcom/android/camera/ui/RenderOverlay$Renderer;)V

    return p1
.end method

.method public dispatchTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 5

    .line 93
    iget-object v0, p0, Lcom/android/camera/ui/RenderOverlay;->mGestures:Lcom/android/camera/PreviewGestures;

    const/4 v1, 0x0

    const/4 v2, 0x1

    const-string v3, "CAM_Overlay"

    if-eqz v0, :cond_1

    .line 94
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "isEnabled = "

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p0, Lcom/android/camera/ui/RenderOverlay;->mGestures:Lcom/android/camera/PreviewGestures;

    invoke-virtual {v4}, Lcom/android/camera/PreviewGestures;->isEnabled()Z

    move-result v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 95
    iget-object v0, p0, Lcom/android/camera/ui/RenderOverlay;->mGestures:Lcom/android/camera/PreviewGestures;

    invoke-virtual {v0}, Lcom/android/camera/PreviewGestures;->isEnabled()Z

    move-result v0

    if-nez v0, :cond_0

    return v1

    .line 96
    :cond_0
    iget-object p0, p0, Lcom/android/camera/ui/RenderOverlay;->mGestures:Lcom/android/camera/PreviewGestures;

    invoke-virtual {p0, p1}, Lcom/android/camera/PreviewGestures;->dispatchTouch(Landroid/view/MotionEvent;)Z

    return v2

    .line 99
    :cond_1
    iget-object p0, p0, Lcom/android/camera/ui/RenderOverlay;->mTouchClients:Ljava/util/List;

    if-eqz p0, :cond_3

    .line 101
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/camera/ui/RenderOverlay$Renderer;

    .line 102
    invoke-interface {v0, p1}, Lcom/android/camera/ui/RenderOverlay$Renderer;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result v0

    or-int/2addr v1, v0

    goto :goto_0

    .line 104
    :cond_2
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string p1, "mTouchClients res = "

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v3, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return v1

    :cond_3
    return v2
.end method

.method public getClientSize()I
    .locals 0

    .line 88
    iget-object p0, p0, Lcom/android/camera/ui/RenderOverlay;->mClients:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result p0

    return p0
.end method

.method public getWindowPositionX()I
    .locals 1

    .line 122
    iget-object p0, p0, Lcom/android/camera/ui/RenderOverlay;->mPosition:[I

    const/4 v0, 0x0

    aget p0, p0, v0

    return p0
.end method

.method public getWindowPositionY()I
    .locals 1

    .line 126
    iget-object p0, p0, Lcom/android/camera/ui/RenderOverlay;->mPosition:[I

    const/4 v0, 0x1

    aget p0, p0, v0

    return p0
.end method

.method public remove(Lcom/android/camera/ui/RenderOverlay$Renderer;)V
    .locals 0

    .line 83
    iget-object p0, p0, Lcom/android/camera/ui/RenderOverlay;->mClients:Ljava/util/List;

    invoke-interface {p0, p1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    const/4 p0, 0x0

    .line 84
    invoke-interface {p1, p0}, Lcom/android/camera/ui/RenderOverlay$Renderer;->setOverlay(Lcom/android/camera/ui/RenderOverlay;)V

    return-void
.end method

.method public setGestures(Lcom/android/camera/PreviewGestures;)V
    .locals 0

    .line 64
    iput-object p1, p0, Lcom/android/camera/ui/RenderOverlay;->mGestures:Lcom/android/camera/PreviewGestures;

    return-void
.end method

.method public update()V
    .locals 0

    .line 130
    iget-object p0, p0, Lcom/android/camera/ui/RenderOverlay;->mRenderView:Lcom/android/camera/ui/RenderOverlay$RenderView;

    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    return-void
.end method
