.class public Lcom/android/camera/ui/PieItem;
.super Ljava/lang/Object;
.source "PieItem.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/camera/ui/PieItem$OnClickListener;
    }
.end annotation


# static fields
.field private static final DISABLED_ALPHA:F = 0.3f

.field private static final ENABLED_ALPHA:F = 1.0f


# instance fields
.field private level:I

.field private mAlpha:F

.field private mChangeAlphaWhenDisabled:Z

.field private mDrawable:Landroid/graphics/drawable/Drawable;

.field private mEnabled:Z

.field private mItems:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/android/camera/ui/PieItem;",
            ">;"
        }
    .end annotation
.end field

.field private mLabel:Ljava/lang/CharSequence;

.field private mOnClickListener:Lcom/android/camera/ui/PieItem$OnClickListener;

.field private mPath:Landroid/graphics/Path;

.field private mSelected:Z


# direct methods
.method public constructor <init>(Landroid/graphics/drawable/Drawable;I)V
    .locals 1

    .line 52
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    .line 50
    iput-boolean v0, p0, Lcom/android/camera/ui/PieItem;->mChangeAlphaWhenDisabled:Z

    .line 53
    iput-object p1, p0, Lcom/android/camera/ui/PieItem;->mDrawable:Landroid/graphics/drawable/Drawable;

    .line 54
    iput p2, p0, Lcom/android/camera/ui/PieItem;->level:I

    if-eqz p1, :cond_0

    const/high16 p1, 0x3f800000    # 1.0f

    .line 56
    invoke-virtual {p0, p1}, Lcom/android/camera/ui/PieItem;->setAlpha(F)V

    .line 58
    :cond_0
    iput-boolean v0, p0, Lcom/android/camera/ui/PieItem;->mEnabled:Z

    return-void
.end method


# virtual methods
.method public addItem(Lcom/android/camera/ui/PieItem;)V
    .locals 1

    .line 78
    iget-object v0, p0, Lcom/android/camera/ui/PieItem;->mItems:Ljava/util/List;

    if-nez v0, :cond_0

    .line 79
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/android/camera/ui/PieItem;->mItems:Ljava/util/List;

    .line 81
    :cond_0
    iget-object p0, p0, Lcom/android/camera/ui/PieItem;->mItems:Ljava/util/List;

    invoke-interface {p0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public clearItems()V
    .locals 1

    const/4 v0, 0x0

    .line 85
    iput-object v0, p0, Lcom/android/camera/ui/PieItem;->mItems:Ljava/util/List;

    return-void
.end method

.method public draw(Landroid/graphics/Canvas;)V
    .locals 0

    .line 160
    iget-object p0, p0, Lcom/android/camera/ui/PieItem;->mDrawable:Landroid/graphics/drawable/Drawable;

    invoke-virtual {p0, p1}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    return-void
.end method

.method public getIntrinsicHeight()I
    .locals 0

    .line 152
    iget-object p0, p0, Lcom/android/camera/ui/PieItem;->mDrawable:Landroid/graphics/drawable/Drawable;

    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I

    move-result p0

    return p0
.end method

.method public getIntrinsicWidth()I
    .locals 0

    .line 148
    iget-object p0, p0, Lcom/android/camera/ui/PieItem;->mDrawable:Landroid/graphics/drawable/Drawable;

    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I

    move-result p0

    return p0
.end method

.method public getItems()Ljava/util/List;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/android/camera/ui/PieItem;",
            ">;"
        }
    .end annotation

    .line 74
    iget-object p0, p0, Lcom/android/camera/ui/PieItem;->mItems:Ljava/util/List;

    return-object p0
.end method

.method public getLabel()Ljava/lang/CharSequence;
    .locals 0

    .line 66
    iget-object p0, p0, Lcom/android/camera/ui/PieItem;->mLabel:Ljava/lang/CharSequence;

    return-object p0
.end method

.method public getLevel()I
    .locals 0

    .line 133
    iget p0, p0, Lcom/android/camera/ui/PieItem;->level:I

    return p0
.end method

.method public getPath()Landroid/graphics/Path;
    .locals 0

    .line 97
    iget-object p0, p0, Lcom/android/camera/ui/PieItem;->mPath:Landroid/graphics/Path;

    return-object p0
.end method

.method public hasItems()Z
    .locals 0

    .line 70
    iget-object p0, p0, Lcom/android/camera/ui/PieItem;->mItems:Ljava/util/List;

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public isEnabled()Z
    .locals 0

    .line 121
    iget-boolean p0, p0, Lcom/android/camera/ui/PieItem;->mEnabled:Z

    return p0
.end method

.method public isSelected()Z
    .locals 0

    .line 129
    iget-boolean p0, p0, Lcom/android/camera/ui/PieItem;->mSelected:Z

    return p0
.end method

.method public performClick()V
    .locals 1

    .line 142
    iget-object v0, p0, Lcom/android/camera/ui/PieItem;->mOnClickListener:Lcom/android/camera/ui/PieItem$OnClickListener;

    if-eqz v0, :cond_0

    .line 143
    invoke-interface {v0, p0}, Lcom/android/camera/ui/PieItem$OnClickListener;->onClick(Lcom/android/camera/ui/PieItem;)V

    :cond_0
    return-void
.end method

.method public setAlpha(F)V
    .locals 1

    .line 105
    iput p1, p0, Lcom/android/camera/ui/PieItem;->mAlpha:F

    .line 106
    iget-object p0, p0, Lcom/android/camera/ui/PieItem;->mDrawable:Landroid/graphics/drawable/Drawable;

    const/high16 v0, 0x437f0000    # 255.0f

    mul-float/2addr p1, v0

    float-to-int p1, p1

    invoke-virtual {p0, p1}, Landroid/graphics/drawable/Drawable;->setAlpha(I)V

    return-void
.end method

.method public setBounds(IIII)V
    .locals 0

    .line 156
    iget-object p0, p0, Lcom/android/camera/ui/PieItem;->mDrawable:Landroid/graphics/drawable/Drawable;

    invoke-virtual {p0, p1, p2, p3, p4}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    return-void
.end method

.method public setChangeAlphaWhenDisabled(Z)V
    .locals 0

    .line 101
    iput-boolean p1, p0, Lcom/android/camera/ui/PieItem;->mChangeAlphaWhenDisabled:Z

    return-void
.end method

.method public setEnabled(Z)V
    .locals 1

    .line 110
    iput-boolean p1, p0, Lcom/android/camera/ui/PieItem;->mEnabled:Z

    .line 111
    iget-boolean v0, p0, Lcom/android/camera/ui/PieItem;->mChangeAlphaWhenDisabled:Z

    if-eqz v0, :cond_1

    if-eqz p1, :cond_0

    const/high16 p1, 0x3f800000    # 1.0f

    .line 113
    invoke-virtual {p0, p1}, Lcom/android/camera/ui/PieItem;->setAlpha(F)V

    goto :goto_0

    :cond_0
    const p1, 0x3e99999a    # 0.3f

    .line 115
    invoke-virtual {p0, p1}, Lcom/android/camera/ui/PieItem;->setAlpha(F)V

    :cond_1
    :goto_0
    return-void
.end method

.method public setImageResource(Landroid/content/Context;I)V
    .locals 0

    .line 164
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1, p2}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    invoke-virtual {p1}, Landroid/graphics/drawable/Drawable;->mutate()Landroid/graphics/drawable/Drawable;

    move-result-object p1

    .line 165
    iget-object p2, p0, Lcom/android/camera/ui/PieItem;->mDrawable:Landroid/graphics/drawable/Drawable;

    invoke-virtual {p2}, Landroid/graphics/drawable/Drawable;->getBounds()Landroid/graphics/Rect;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/graphics/drawable/Drawable;->setBounds(Landroid/graphics/Rect;)V

    .line 166
    iput-object p1, p0, Lcom/android/camera/ui/PieItem;->mDrawable:Landroid/graphics/drawable/Drawable;

    .line 167
    iget p1, p0, Lcom/android/camera/ui/PieItem;->mAlpha:F

    invoke-virtual {p0, p1}, Lcom/android/camera/ui/PieItem;->setAlpha(F)V

    return-void
.end method

.method public setLabel(Ljava/lang/CharSequence;)V
    .locals 0

    .line 62
    iput-object p1, p0, Lcom/android/camera/ui/PieItem;->mLabel:Ljava/lang/CharSequence;

    return-void
.end method

.method public setLevel(I)V
    .locals 0

    .line 89
    iput p1, p0, Lcom/android/camera/ui/PieItem;->level:I

    return-void
.end method

.method public setOnClickListener(Lcom/android/camera/ui/PieItem$OnClickListener;)V
    .locals 0

    .line 138
    iput-object p1, p0, Lcom/android/camera/ui/PieItem;->mOnClickListener:Lcom/android/camera/ui/PieItem$OnClickListener;

    return-void
.end method

.method public setPath(Landroid/graphics/Path;)V
    .locals 0

    .line 93
    iput-object p1, p0, Lcom/android/camera/ui/PieItem;->mPath:Landroid/graphics/Path;

    return-void
.end method

.method public setSelected(Z)V
    .locals 0

    .line 125
    iput-boolean p1, p0, Lcom/android/camera/ui/PieItem;->mSelected:Z

    return-void
.end method
