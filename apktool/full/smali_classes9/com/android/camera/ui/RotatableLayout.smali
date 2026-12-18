.class public Lcom/android/camera/ui/RotatableLayout;
.super Landroid/widget/FrameLayout;
.source "RotatableLayout.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "RotatableLayout"

.field private static final UNKOWN_ORIENTATION:I = -0x1


# instance fields
.field private mInitialOrientation:I

.field private mIsDefaultToPortrait:Z

.field private mPrevRotation:I


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 58
    invoke-direct {p0, p1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    const/4 p1, -0x1

    .line 44
    iput p1, p0, Lcom/android/camera/ui/RotatableLayout;->mPrevRotation:I

    const/4 p1, 0x0

    .line 45
    iput-boolean p1, p0, Lcom/android/camera/ui/RotatableLayout;->mIsDefaultToPortrait:Z

    .line 59
    invoke-direct {p0}, Lcom/android/camera/ui/RotatableLayout;->init()V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    .line 53
    invoke-direct {p0, p1, p2}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/4 p1, -0x1

    .line 44
    iput p1, p0, Lcom/android/camera/ui/RotatableLayout;->mPrevRotation:I

    const/4 p1, 0x0

    .line 45
    iput-boolean p1, p0, Lcom/android/camera/ui/RotatableLayout;->mIsDefaultToPortrait:Z

    .line 54
    invoke-direct {p0}, Lcom/android/camera/ui/RotatableLayout;->init()V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    .line 48
    invoke-direct {p0, p1, p2, p3}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const/4 p1, -0x1

    .line 44
    iput p1, p0, Lcom/android/camera/ui/RotatableLayout;->mPrevRotation:I

    const/4 p1, 0x0

    .line 45
    iput-boolean p1, p0, Lcom/android/camera/ui/RotatableLayout;->mIsDefaultToPortrait:Z

    .line 49
    invoke-direct {p0}, Lcom/android/camera/ui/RotatableLayout;->init()V

    return-void
.end method

.method private static contains(II)Z
    .locals 0

    .line 0
    and-int/2addr p0, p1

    if-ne p0, p1, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public static flip(Landroid/view/View;)V
    .locals 0

    .line 280
    invoke-static {p0}, Lcom/android/camera/ui/RotatableLayout;->rotateClockwise(Landroid/view/View;)V

    .line 281
    invoke-static {p0}, Lcom/android/camera/ui/RotatableLayout;->rotateClockwise(Landroid/view/View;)V

    return-void
.end method

.method private init()V
    .locals 1

    .line 63
    invoke-virtual {p0}, Landroid/widget/FrameLayout;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    iget v0, v0, Landroid/content/res/Configuration;->orientation:I

    iput v0, p0, Lcom/android/camera/ui/RotatableLayout;->mInitialOrientation:I

    return-void
.end method

.method public static isClockWiseRotation(II)Z
    .locals 0

    add-int/lit8 p1, p1, 0x5a

    .line 174
    rem-int/lit16 p1, p1, 0x168

    if-ne p0, p1, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public static rotate(Landroid/view/View;Z)V
    .locals 0

    if-eqz p1, :cond_0

    .line 182
    invoke-static {p0}, Lcom/android/camera/ui/RotatableLayout;->rotateClockwise(Landroid/view/View;)V

    goto :goto_0

    .line 184
    :cond_0
    invoke-static {p0}, Lcom/android/camera/ui/RotatableLayout;->rotateCounterClockwise(Landroid/view/View;)V

    :goto_0
    return-void
.end method

.method public static rotateClockwise(Landroid/view/View;)V
    .locals 5

    if-nez p0, :cond_0

    return-void

    .line 194
    :cond_0
    invoke-virtual {p0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/widget/FrameLayout$LayoutParams;

    .line 195
    iget v1, v0, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    const/4 v2, 0x3

    .line 198
    invoke-static {v1, v2}, Lcom/android/camera/ui/RotatableLayout;->contains(II)Z

    move-result v2

    const/16 v3, 0x30

    if-eqz v2, :cond_1

    move v2, v3

    goto :goto_0

    :cond_1
    const/4 v2, 0x0

    :goto_0
    const/4 v4, 0x5

    .line 201
    invoke-static {v1, v4}, Lcom/android/camera/ui/RotatableLayout;->contains(II)Z

    move-result v4

    if-eqz v4, :cond_2

    or-int/lit8 v2, v2, 0x50

    .line 204
    :cond_2
    invoke-static {v1, v3}, Lcom/android/camera/ui/RotatableLayout;->contains(II)Z

    move-result v3

    if-eqz v3, :cond_3

    or-int/lit8 v2, v2, 0x5

    :cond_3
    const/16 v3, 0x50

    .line 207
    invoke-static {v1, v3}, Lcom/android/camera/ui/RotatableLayout;->contains(II)Z

    move-result v3

    if-eqz v3, :cond_4

    or-int/lit8 v2, v2, 0x3

    :cond_4
    const/16 v3, 0x11

    .line 210
    invoke-static {v1, v3}, Lcom/android/camera/ui/RotatableLayout;->contains(II)Z

    move-result v3

    if-eqz v3, :cond_5

    or-int/lit8 v2, v2, 0x11

    :cond_5
    const/4 v3, 0x1

    .line 213
    invoke-static {v1, v3}, Lcom/android/camera/ui/RotatableLayout;->contains(II)Z

    move-result v3

    if-eqz v3, :cond_6

    or-int/lit8 v2, v2, 0x10

    :cond_6
    const/16 v3, 0x10

    .line 216
    invoke-static {v1, v3}, Lcom/android/camera/ui/RotatableLayout;->contains(II)Z

    move-result v1

    if-eqz v1, :cond_7

    or-int/lit8 v2, v2, 0x1

    .line 219
    :cond_7
    iput v2, v0, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    .line 220
    iget v1, v0, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    .line 221
    iget v2, v0, Landroid/widget/FrameLayout$LayoutParams;->rightMargin:I

    .line 222
    iget v3, v0, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    .line 223
    iget v4, v0, Landroid/widget/FrameLayout$LayoutParams;->bottomMargin:I

    .line 224
    iput v4, v0, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    .line 225
    iput v3, v0, Landroid/widget/FrameLayout$LayoutParams;->rightMargin:I

    .line 226
    iput v1, v0, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    .line 227
    iput v2, v0, Landroid/widget/FrameLayout$LayoutParams;->bottomMargin:I

    .line 228
    iget v1, v0, Landroid/widget/FrameLayout$LayoutParams;->width:I

    .line 229
    iget v2, v0, Landroid/widget/FrameLayout$LayoutParams;->height:I

    .line 230
    iput v2, v0, Landroid/widget/FrameLayout$LayoutParams;->width:I

    .line 231
    iput v1, v0, Landroid/widget/FrameLayout$LayoutParams;->height:I

    .line 232
    invoke-virtual {p0, v0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method public static rotateCounterClockwise(Landroid/view/View;)V
    .locals 5

    if-nez p0, :cond_0

    return-void

    .line 237
    :cond_0
    invoke-virtual {p0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/widget/FrameLayout$LayoutParams;

    .line 238
    iget v1, v0, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    const/4 v2, 0x5

    .line 241
    invoke-static {v1, v2}, Lcom/android/camera/ui/RotatableLayout;->contains(II)Z

    move-result v2

    const/16 v3, 0x30

    if-eqz v2, :cond_1

    move v2, v3

    goto :goto_0

    :cond_1
    const/4 v2, 0x0

    :goto_0
    const/4 v4, 0x3

    .line 244
    invoke-static {v1, v4}, Lcom/android/camera/ui/RotatableLayout;->contains(II)Z

    move-result v4

    if-eqz v4, :cond_2

    or-int/lit8 v2, v2, 0x50

    .line 247
    :cond_2
    invoke-static {v1, v3}, Lcom/android/camera/ui/RotatableLayout;->contains(II)Z

    move-result v3

    if-eqz v3, :cond_3

    or-int/lit8 v2, v2, 0x3

    :cond_3
    const/16 v3, 0x50

    .line 250
    invoke-static {v1, v3}, Lcom/android/camera/ui/RotatableLayout;->contains(II)Z

    move-result v3

    if-eqz v3, :cond_4

    or-int/lit8 v2, v2, 0x5

    :cond_4
    const/16 v3, 0x11

    .line 253
    invoke-static {v1, v3}, Lcom/android/camera/ui/RotatableLayout;->contains(II)Z

    move-result v3

    if-eqz v3, :cond_5

    or-int/lit8 v2, v2, 0x11

    :cond_5
    const/4 v3, 0x1

    .line 256
    invoke-static {v1, v3}, Lcom/android/camera/ui/RotatableLayout;->contains(II)Z

    move-result v3

    if-eqz v3, :cond_6

    or-int/lit8 v2, v2, 0x10

    :cond_6
    const/16 v3, 0x10

    .line 259
    invoke-static {v1, v3}, Lcom/android/camera/ui/RotatableLayout;->contains(II)Z

    move-result v1

    if-eqz v1, :cond_7

    or-int/lit8 v2, v2, 0x1

    .line 262
    :cond_7
    iput v2, v0, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    .line 263
    iget v1, v0, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    .line 264
    iget v2, v0, Landroid/widget/FrameLayout$LayoutParams;->rightMargin:I

    .line 265
    iget v3, v0, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    .line 266
    iget v4, v0, Landroid/widget/FrameLayout$LayoutParams;->bottomMargin:I

    .line 267
    iput v3, v0, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    .line 268
    iput v4, v0, Landroid/widget/FrameLayout$LayoutParams;->rightMargin:I

    .line 269
    iput v2, v0, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    .line 270
    iput v1, v0, Landroid/widget/FrameLayout$LayoutParams;->bottomMargin:I

    .line 271
    iget v1, v0, Landroid/widget/FrameLayout$LayoutParams;->width:I

    .line 272
    iget v2, v0, Landroid/widget/FrameLayout$LayoutParams;->height:I

    .line 273
    iput v2, v0, Landroid/widget/FrameLayout$LayoutParams;->width:I

    .line 274
    iput v1, v0, Landroid/widget/FrameLayout$LayoutParams;->height:I

    .line 275
    invoke-virtual {p0, v0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method private rotateIfNeeded()V
    .locals 4

    .line 91
    iget v0, p0, Lcom/android/camera/ui/RotatableLayout;->mPrevRotation:I

    const/4 v1, -0x1

    if-ne v0, v1, :cond_0

    return-void

    .line 94
    :cond_0
    invoke-virtual {p0}, Landroid/widget/FrameLayout;->getContext()Landroid/content/Context;

    move-result-object v0

    check-cast v0, Landroid/app/Activity;

    invoke-static {v0}, Lcom/android/camera/util/CameraUtil;->getDisplayRotation(Landroid/app/Activity;)I

    move-result v0

    .line 95
    iget v1, p0, Lcom/android/camera/ui/RotatableLayout;->mPrevRotation:I

    sub-int v2, v0, v1

    add-int/lit16 v2, v2, 0x168

    rem-int/lit16 v2, v2, 0x168

    if-nez v2, :cond_1

    return-void

    :cond_1
    const/16 v3, 0xb4

    if-ne v2, v3, :cond_2

    .line 101
    iput v0, p0, Lcom/android/camera/ui/RotatableLayout;->mPrevRotation:I

    .line 102
    invoke-virtual {p0}, Lcom/android/camera/ui/RotatableLayout;->flipChildren()V

    return-void

    .line 106
    :cond_2
    invoke-static {v1, v0}, Lcom/android/camera/ui/RotatableLayout;->isClockWiseRotation(II)Z

    move-result v1

    .line 107
    iput v0, p0, Lcom/android/camera/ui/RotatableLayout;->mPrevRotation:I

    .line 108
    invoke-virtual {p0, v1}, Lcom/android/camera/ui/RotatableLayout;->rotateLayout(Z)V

    return-void
.end method


# virtual methods
.method public checkLayoutFlip()V
    .locals 3

    .line 122
    invoke-virtual {p0}, Landroid/widget/FrameLayout;->getContext()Landroid/content/Context;

    move-result-object v0

    check-cast v0, Landroid/app/Activity;

    invoke-static {v0}, Lcom/android/camera/util/CameraUtil;->getDisplayRotation(Landroid/app/Activity;)I

    move-result v0

    .line 123
    iget v1, p0, Lcom/android/camera/ui/RotatableLayout;->mPrevRotation:I

    sub-int v1, v0, v1

    add-int/lit16 v1, v1, 0x168

    rem-int/lit16 v1, v1, 0x168

    const/16 v2, 0xb4

    if-ne v1, v2, :cond_0

    .line 124
    iput v0, p0, Lcom/android/camera/ui/RotatableLayout;->mPrevRotation:I

    .line 125
    invoke-virtual {p0}, Lcom/android/camera/ui/RotatableLayout;->flipChildren()V

    .line 126
    invoke-virtual {p0}, Landroid/widget/FrameLayout;->requestLayout()V

    :cond_0
    return-void
.end method

.method protected flipChildren()V
    .locals 3

    .line 166
    invoke-virtual {p0}, Landroid/widget/FrameLayout;->getChildCount()I

    move-result v0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_0

    .line 168
    invoke-virtual {p0, v1}, Landroid/widget/FrameLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    .line 169
    invoke-static {v2}, Lcom/android/camera/ui/RotatableLayout;->flip(Landroid/view/View;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public onAttachedToWindow()V
    .locals 3

    .line 72
    iget v0, p0, Lcom/android/camera/ui/RotatableLayout;->mPrevRotation:I

    const/4 v1, -0x1

    if-ne v0, v1, :cond_3

    .line 73
    invoke-virtual {p0}, Landroid/widget/FrameLayout;->getContext()Landroid/content/Context;

    move-result-object v0

    check-cast v0, Landroid/app/Activity;

    invoke-static {v0}, Lcom/android/camera/util/CameraUtil;->isDefaultToPortrait(Landroid/app/Activity;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/android/camera/ui/RotatableLayout;->mIsDefaultToPortrait:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    .line 76
    iget v0, p0, Lcom/android/camera/ui/RotatableLayout;->mInitialOrientation:I

    const/4 v2, 0x1

    if-ne v0, v2, :cond_0

    goto :goto_0

    :cond_0
    const/16 v1, 0x5a

    .line 77
    :goto_0
    iput v1, p0, Lcom/android/camera/ui/RotatableLayout;->mPrevRotation:I

    goto :goto_2

    .line 81
    :cond_1
    iget v0, p0, Lcom/android/camera/ui/RotatableLayout;->mInitialOrientation:I

    const/4 v2, 0x2

    if-ne v0, v2, :cond_2

    goto :goto_1

    :cond_2
    const/16 v1, 0x10e

    .line 82
    :goto_1
    iput v1, p0, Lcom/android/camera/ui/RotatableLayout;->mPrevRotation:I

    .line 86
    :goto_2
    invoke-direct {p0}, Lcom/android/camera/ui/RotatableLayout;->rotateIfNeeded()V

    :cond_3
    return-void
.end method

.method public onConfigurationChanged(Landroid/content/res/Configuration;)V
    .locals 0

    .line 140
    invoke-super {p0, p1}, Landroid/widget/FrameLayout;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    .line 141
    invoke-direct {p0}, Lcom/android/camera/ui/RotatableLayout;->rotateIfNeeded()V

    return-void
.end method

.method public onWindowVisibilityChanged(I)V
    .locals 0

    if-nez p1, :cond_0

    .line 134
    invoke-virtual {p0}, Lcom/android/camera/ui/RotatableLayout;->checkLayoutFlip()V

    :cond_0
    return-void
.end method

.method protected rotateChildren(Z)V
    .locals 3

    .line 158
    invoke-virtual {p0}, Landroid/widget/FrameLayout;->getChildCount()I

    move-result v0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_0

    .line 160
    invoke-virtual {p0, v1}, Landroid/widget/FrameLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    .line 161
    invoke-static {v2, p1}, Lcom/android/camera/ui/RotatableLayout;->rotate(Landroid/view/View;Z)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method protected rotateLayout(Z)V
    .locals 3

    .line 146
    invoke-virtual {p0}, Landroid/widget/FrameLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    .line 147
    iget v1, v0, Landroid/view/ViewGroup$LayoutParams;->width:I

    .line 148
    iget v2, v0, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 149
    iput v1, v0, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 150
    iput v2, v0, Landroid/view/ViewGroup$LayoutParams;->width:I

    .line 151
    invoke-virtual {p0, v0}, Landroid/widget/FrameLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 154
    invoke-virtual {p0, p1}, Lcom/android/camera/ui/RotatableLayout;->rotateChildren(Z)V

    return-void
.end method
