.class Lcom/android/camera/ui/RenderOverlay$RenderView;
.super Landroid/view/View;
.source "RenderOverlay.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/camera/ui/RenderOverlay;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "RenderView"
.end annotation


# instance fields
.field private mTouchTarget:Lcom/android/camera/ui/RenderOverlay$Renderer;

.field final synthetic this$0:Lcom/android/camera/ui/RenderOverlay;


# direct methods
.method public constructor <init>(Lcom/android/camera/ui/RenderOverlay;Landroid/content/Context;)V
    .locals 0

    .line 137
    iput-object p1, p0, Lcom/android/camera/ui/RenderOverlay$RenderView;->this$0:Lcom/android/camera/ui/RenderOverlay;

    .line 138
    invoke-direct {p0, p2}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    const/4 p1, 0x0

    .line 139
    invoke-virtual {p0, p1}, Landroid/view/View;->setWillNotDraw(Z)V

    return-void
.end method


# virtual methods
.method public dispatchTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 2

    .line 149
    iget-object v0, p0, Lcom/android/camera/ui/RenderOverlay$RenderView;->mTouchTarget:Lcom/android/camera/ui/RenderOverlay$Renderer;

    if-eqz v0, :cond_0

    .line 150
    invoke-interface {v0, p1}, Lcom/android/camera/ui/RenderOverlay$Renderer;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p0

    return p0

    .line 152
    :cond_0
    iget-object v0, p0, Lcom/android/camera/ui/RenderOverlay$RenderView;->this$0:Lcom/android/camera/ui/RenderOverlay;

    invoke-static {v0}, Lcom/android/camera/ui/RenderOverlay;->access$000(Lcom/android/camera/ui/RenderOverlay;)Ljava/util/List;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    .line 154
    iget-object p0, p0, Lcom/android/camera/ui/RenderOverlay$RenderView;->this$0:Lcom/android/camera/ui/RenderOverlay;

    invoke-static {p0}, Lcom/android/camera/ui/RenderOverlay;->access$000(Lcom/android/camera/ui/RenderOverlay;)Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/camera/ui/RenderOverlay$Renderer;

    .line 155
    invoke-interface {v0, p1}, Lcom/android/camera/ui/RenderOverlay$Renderer;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result v0

    or-int/2addr v1, v0

    goto :goto_0

    :cond_1
    return v1
.end method

.method public draw(Landroid/graphics/Canvas;)V
    .locals 1

    .line 174
    invoke-super {p0, p1}, Landroid/view/View;->draw(Landroid/graphics/Canvas;)V

    .line 175
    iget-object v0, p0, Lcom/android/camera/ui/RenderOverlay$RenderView;->this$0:Lcom/android/camera/ui/RenderOverlay;

    invoke-static {v0}, Lcom/android/camera/ui/RenderOverlay;->access$200(Lcom/android/camera/ui/RenderOverlay;)Ljava/util/List;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    .line 176
    :cond_0
    iget-object p0, p0, Lcom/android/camera/ui/RenderOverlay$RenderView;->this$0:Lcom/android/camera/ui/RenderOverlay;

    invoke-static {p0}, Lcom/android/camera/ui/RenderOverlay;->access$200(Lcom/android/camera/ui/RenderOverlay;)Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/camera/ui/RenderOverlay$Renderer;

    .line 177
    invoke-interface {v0, p1}, Lcom/android/camera/ui/RenderOverlay$Renderer;->draw(Landroid/graphics/Canvas;)V

    goto :goto_0

    :cond_1
    return-void
.end method

.method public onLayout(ZIIII)V
    .locals 1

    .line 164
    iget-object v0, p0, Lcom/android/camera/ui/RenderOverlay$RenderView;->this$0:Lcom/android/camera/ui/RenderOverlay;

    invoke-static {v0}, Lcom/android/camera/ui/RenderOverlay;->access$100(Lcom/android/camera/ui/RenderOverlay;)V

    .line 165
    invoke-super/range {p0 .. p5}, Landroid/view/View;->onLayout(ZIIII)V

    .line 166
    iget-object p1, p0, Lcom/android/camera/ui/RenderOverlay$RenderView;->this$0:Lcom/android/camera/ui/RenderOverlay;

    invoke-static {p1}, Lcom/android/camera/ui/RenderOverlay;->access$200(Lcom/android/camera/ui/RenderOverlay;)Ljava/util/List;

    move-result-object p1

    if-nez p1, :cond_0

    return-void

    .line 167
    :cond_0
    iget-object p0, p0, Lcom/android/camera/ui/RenderOverlay$RenderView;->this$0:Lcom/android/camera/ui/RenderOverlay;

    invoke-static {p0}, Lcom/android/camera/ui/RenderOverlay;->access$200(Lcom/android/camera/ui/RenderOverlay;)Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/android/camera/ui/RenderOverlay$Renderer;

    .line 168
    invoke-interface {p1, p2, p3, p4, p5}, Lcom/android/camera/ui/RenderOverlay$Renderer;->layout(IIII)V

    goto :goto_0

    :cond_1
    return-void
.end method

.method public setTouchTarget(Lcom/android/camera/ui/RenderOverlay$Renderer;)V
    .locals 0

    .line 143
    iput-object p1, p0, Lcom/android/camera/ui/RenderOverlay$RenderView;->mTouchTarget:Lcom/android/camera/ui/RenderOverlay$Renderer;

    return-void
.end method
