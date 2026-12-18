.class public Lcom/android/camera/ui/ScreenTextView;
.super Landroid/view/View;
.source "ScreenTextView.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "CAM_ScreenTextView"


# instance fields
.field private mIntrinsicHeight:I

.field private mIntrinsicWidth:I

.field private mTextPaint:Landroid/text/TextPaint;

.field private mVisible:Z

.field private txValue:Ljava/lang/String;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    .line 37
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    const/4 v0, 0x0

    .line 30
    iput-boolean v0, p0, Lcom/android/camera/ui/ScreenTextView;->mVisible:Z

    const-string v0, ""

    .line 31
    iput-object v0, p0, Lcom/android/camera/ui/ScreenTextView;->txValue:Ljava/lang/String;

    .line 38
    invoke-virtual {p0, p1}, Lcom/android/camera/ui/ScreenTextView;->init(Landroid/content/Context;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0
    .param p2    # Landroid/util/AttributeSet;
        .annotation build Landroidx/annotation/Nullable;
        .end annotation
    .end param

    .line 42
    invoke-direct {p0, p1, p2}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/4 p2, 0x0

    .line 30
    iput-boolean p2, p0, Lcom/android/camera/ui/ScreenTextView;->mVisible:Z

    const-string p2, ""

    .line 31
    iput-object p2, p0, Lcom/android/camera/ui/ScreenTextView;->txValue:Ljava/lang/String;

    .line 43
    invoke-virtual {p0, p1}, Lcom/android/camera/ui/ScreenTextView;->init(Landroid/content/Context;)V

    return-void
.end method


# virtual methods
.method public clearScreenDimText()V
    .locals 1

    const-string v0, ""

    .line 88
    iput-object v0, p0, Lcom/android/camera/ui/ScreenTextView;->txValue:Ljava/lang/String;

    .line 89
    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    return-void
.end method

.method protected init(Landroid/content/Context;)V
    .locals 2

    .line 47
    new-instance p1, Landroid/text/TextPaint;

    const/4 v0, 0x1

    invoke-direct {p1, v0}, Landroid/text/TextPaint;-><init>(I)V

    iput-object p1, p0, Lcom/android/camera/ui/ScreenTextView;->mTextPaint:Landroid/text/TextPaint;

    .line 48
    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f070411

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v0

    int-to-float v0, v0

    invoke-virtual {p1, v0}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 49
    iget-object p1, p0, Lcom/android/camera/ui/ScreenTextView;->mTextPaint:Landroid/text/TextPaint;

    sget-object v0, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    invoke-virtual {p1, v0}, Landroid/text/TextPaint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 50
    iget-object p1, p0, Lcom/android/camera/ui/ScreenTextView;->mTextPaint:Landroid/text/TextPaint;

    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f060312

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getColor(I)I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/text/TextPaint;->setColor(I)V

    .line 51
    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const v0, 0x7f12081c

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/android/camera/ui/ScreenTextView;->txValue:Ljava/lang/String;

    const/16 p1, 0x8

    .line 53
    invoke-virtual {p0, p1}, Landroid/view/View;->setVisibility(I)V

    return-void
.end method

.method public isVisible()Z
    .locals 0

    .line 93
    iget-boolean p0, p0, Lcom/android/camera/ui/ScreenTextView;->mVisible:Z

    return p0
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 5

    .line 58
    invoke-super {p0, p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    .line 59
    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result v0

    div-int/lit8 v0, v0, 0x2

    .line 60
    invoke-virtual {p0}, Landroid/view/View;->getHeight()I

    move-result v0

    div-int/lit8 v0, v0, 0x2

    .line 62
    iget-object v1, p0, Lcom/android/camera/ui/ScreenTextView;->txValue:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v2

    iget-object v3, p0, Lcom/android/camera/ui/ScreenTextView;->mTextPaint:Landroid/text/TextPaint;

    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result p0

    const/4 v4, 0x0

    invoke-static {v1, v4, v2, v3, p0}, Landroid/text/StaticLayout$Builder;->obtain(Ljava/lang/CharSequence;IILandroid/text/TextPaint;I)Landroid/text/StaticLayout$Builder;

    move-result-object p0

    sget-object v1, Landroid/text/Layout$Alignment;->ALIGN_CENTER:Landroid/text/Layout$Alignment;

    .line 63
    invoke-virtual {p0, v1}, Landroid/text/StaticLayout$Builder;->setAlignment(Landroid/text/Layout$Alignment;)Landroid/text/StaticLayout$Builder;

    move-result-object p0

    const/high16 v1, 0x3f800000    # 1.0f

    const/4 v2, 0x0

    .line 64
    invoke-virtual {p0, v2, v1}, Landroid/text/StaticLayout$Builder;->setLineSpacing(FF)Landroid/text/StaticLayout$Builder;

    move-result-object p0

    const/4 v1, 0x1

    .line 65
    invoke-virtual {p0, v1}, Landroid/text/StaticLayout$Builder;->setIncludePad(Z)Landroid/text/StaticLayout$Builder;

    move-result-object p0

    .line 66
    invoke-virtual {p0}, Landroid/text/StaticLayout$Builder;->build()Landroid/text/StaticLayout;

    move-result-object p0

    .line 67
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    int-to-float v0, v0

    .line 68
    invoke-virtual {p1, v2, v0}, Landroid/graphics/Canvas;->translate(FF)V

    .line 69
    invoke-virtual {p0, p1}, Landroid/text/StaticLayout;->draw(Landroid/graphics/Canvas;)V

    .line 70
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    return-void
.end method

.method public setScreenDimVisible(Z)V
    .locals 1

    .line 75
    iput-boolean p1, p0, Lcom/android/camera/ui/ScreenTextView;->mVisible:Z

    if-eqz p1, :cond_0

    .line 77
    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const v0, 0x7f12081c

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/android/camera/ui/ScreenTextView;->txValue:Ljava/lang/String;

    const/4 p1, 0x0

    .line 78
    invoke-virtual {p0, p1}, Landroid/view/View;->setVisibility(I)V

    goto :goto_0

    :cond_0
    const-string p1, ""

    .line 80
    iput-object p1, p0, Lcom/android/camera/ui/ScreenTextView;->txValue:Ljava/lang/String;

    const/16 p1, 0x8

    .line 81
    invoke-virtual {p0, p1}, Landroid/view/View;->setVisibility(I)V

    .line 83
    :goto_0
    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    return-void
.end method
