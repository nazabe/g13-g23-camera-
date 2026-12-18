.class public Lcom/android/camera/motosetting/entity/DeplayInputCharacterLenghtEditText;
.super Landroid/widget/EditText;
.source "DeplayInputCharacterLenghtEditText.java"


# static fields
.field public static final GRAVITY_LEFT:I = 0x1

.field public static final GRAVITY_RIGHT:I = 0x2


# instance fields
.field private bottom:I

.field private context:Landroid/content/Context;

.field private grivity:I

.field private height:I

.field private mNumTextColor:I

.field private mNumTextSize:I

.field private maxLength:I

.field private paddingLeft:I

.field private paddingRight:I

.field private textPaint:Landroid/graphics/Paint;

.field private width:I


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    .line 25
    invoke-direct {p0, p1}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    const-string v0, "#b1b1b1"

    .line 39
    invoke-static {v0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/android/camera/motosetting/entity/DeplayInputCharacterLenghtEditText;->mNumTextColor:I

    const/16 v0, 0xc

    .line 40
    iput v0, p0, Lcom/android/camera/motosetting/entity/DeplayInputCharacterLenghtEditText;->mNumTextSize:I

    const/4 v0, 0x2

    .line 43
    iput v0, p0, Lcom/android/camera/motosetting/entity/DeplayInputCharacterLenghtEditText;->grivity:I

    const/4 v0, 0x0

    .line 49
    iput v0, p0, Lcom/android/camera/motosetting/entity/DeplayInputCharacterLenghtEditText;->paddingLeft:I

    .line 50
    iput v0, p0, Lcom/android/camera/motosetting/entity/DeplayInputCharacterLenghtEditText;->paddingRight:I

    .line 51
    iput v0, p0, Lcom/android/camera/motosetting/entity/DeplayInputCharacterLenghtEditText;->bottom:I

    const/4 v0, 0x0

    .line 26
    invoke-direct {p0, p1, v0}, Lcom/android/camera/motosetting/entity/DeplayInputCharacterLenghtEditText;->initAttribute(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    .line 30
    invoke-direct {p0, p1, p2}, Landroid/widget/EditText;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const-string v0, "#b1b1b1"

    .line 39
    invoke-static {v0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/android/camera/motosetting/entity/DeplayInputCharacterLenghtEditText;->mNumTextColor:I

    const/16 v0, 0xc

    .line 40
    iput v0, p0, Lcom/android/camera/motosetting/entity/DeplayInputCharacterLenghtEditText;->mNumTextSize:I

    const/4 v0, 0x2

    .line 43
    iput v0, p0, Lcom/android/camera/motosetting/entity/DeplayInputCharacterLenghtEditText;->grivity:I

    const/4 v0, 0x0

    .line 49
    iput v0, p0, Lcom/android/camera/motosetting/entity/DeplayInputCharacterLenghtEditText;->paddingLeft:I

    .line 50
    iput v0, p0, Lcom/android/camera/motosetting/entity/DeplayInputCharacterLenghtEditText;->paddingRight:I

    .line 51
    iput v0, p0, Lcom/android/camera/motosetting/entity/DeplayInputCharacterLenghtEditText;->bottom:I

    .line 31
    invoke-direct {p0, p1, p2}, Lcom/android/camera/motosetting/entity/DeplayInputCharacterLenghtEditText;->initAttribute(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    .line 35
    invoke-direct {p0, p1, p2, p3}, Landroid/widget/EditText;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const-string p3, "#b1b1b1"

    .line 39
    invoke-static {p3}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result p3

    iput p3, p0, Lcom/android/camera/motosetting/entity/DeplayInputCharacterLenghtEditText;->mNumTextColor:I

    const/16 p3, 0xc

    .line 40
    iput p3, p0, Lcom/android/camera/motosetting/entity/DeplayInputCharacterLenghtEditText;->mNumTextSize:I

    const/4 p3, 0x2

    .line 43
    iput p3, p0, Lcom/android/camera/motosetting/entity/DeplayInputCharacterLenghtEditText;->grivity:I

    const/4 p3, 0x0

    .line 49
    iput p3, p0, Lcom/android/camera/motosetting/entity/DeplayInputCharacterLenghtEditText;->paddingLeft:I

    .line 50
    iput p3, p0, Lcom/android/camera/motosetting/entity/DeplayInputCharacterLenghtEditText;->paddingRight:I

    .line 51
    iput p3, p0, Lcom/android/camera/motosetting/entity/DeplayInputCharacterLenghtEditText;->bottom:I

    .line 36
    invoke-direct {p0, p1, p2}, Lcom/android/camera/motosetting/entity/DeplayInputCharacterLenghtEditText;->initAttribute(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method private createLeftPaint(IILandroid/graphics/Paint$Style;I)Landroid/graphics/Paint;
    .locals 0

    .line 116
    new-instance p0, Landroid/graphics/Paint;

    invoke-direct {p0}, Landroid/graphics/Paint;-><init>()V

    .line 117
    invoke-virtual {p0, p1}, Landroid/graphics/Paint;->setColor(I)V

    const/4 p1, 0x1

    .line 118
    invoke-virtual {p0, p1}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    int-to-float p4, p4

    .line 119
    invoke-virtual {p0, p4}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 120
    invoke-virtual {p0, p1}, Landroid/graphics/Paint;->setDither(Z)V

    int-to-float p1, p2

    .line 121
    invoke-virtual {p0, p1}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 122
    sget-object p1, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    invoke-virtual {p0, p1}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 123
    invoke-virtual {p0, p3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 124
    sget-object p1, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {p0, p1}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 125
    sget-object p1, Landroid/graphics/Paint$Join;->ROUND:Landroid/graphics/Paint$Join;

    invoke-virtual {p0, p1}, Landroid/graphics/Paint;->setStrokeJoin(Landroid/graphics/Paint$Join;)V

    return-object p0
.end method

.method private createRightPaint(IILandroid/graphics/Paint$Style;I)Landroid/graphics/Paint;
    .locals 0

    .line 139
    new-instance p0, Landroid/graphics/Paint;

    invoke-direct {p0}, Landroid/graphics/Paint;-><init>()V

    .line 140
    invoke-virtual {p0, p1}, Landroid/graphics/Paint;->setColor(I)V

    const/4 p1, 0x1

    .line 141
    invoke-virtual {p0, p1}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    int-to-float p4, p4

    .line 142
    invoke-virtual {p0, p4}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 143
    invoke-virtual {p0, p1}, Landroid/graphics/Paint;->setDither(Z)V

    int-to-float p1, p2

    .line 144
    invoke-virtual {p0, p1}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 145
    sget-object p1, Landroid/graphics/Paint$Align;->RIGHT:Landroid/graphics/Paint$Align;

    invoke-virtual {p0, p1}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 146
    invoke-virtual {p0, p3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 147
    sget-object p1, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {p0, p1}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 148
    sget-object p1, Landroid/graphics/Paint$Join;->ROUND:Landroid/graphics/Paint$Join;

    invoke-virtual {p0, p1}, Landroid/graphics/Paint;->setStrokeJoin(Landroid/graphics/Paint$Join;)V

    return-object p0
.end method

.method private drawNumberText(Landroid/graphics/Canvas;)V
    .locals 4

    .line 164
    invoke-virtual {p0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/android/camera/motosetting/entity/LengthFilter;->getCount(Ljava/lang/String;)I

    move-result v0

    .line 165
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, "/"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v0, p0, Lcom/android/camera/motosetting/entity/DeplayInputCharacterLenghtEditText;->maxLength:I

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 167
    iget v1, p0, Lcom/android/camera/motosetting/entity/DeplayInputCharacterLenghtEditText;->grivity:I

    const/4 v2, 0x1

    if-ne v1, v2, :cond_0

    .line 168
    iget v1, p0, Lcom/android/camera/motosetting/entity/DeplayInputCharacterLenghtEditText;->paddingLeft:I

    add-int/lit8 v1, v1, 0x0

    goto :goto_0

    .line 170
    :cond_0
    iget v1, p0, Lcom/android/camera/motosetting/entity/DeplayInputCharacterLenghtEditText;->width:I

    iget v2, p0, Lcom/android/camera/motosetting/entity/DeplayInputCharacterLenghtEditText;->paddingRight:I

    sub-int/2addr v1, v2

    .line 172
    :goto_0
    iget v2, p0, Lcom/android/camera/motosetting/entity/DeplayInputCharacterLenghtEditText;->height:I

    iget v3, p0, Lcom/android/camera/motosetting/entity/DeplayInputCharacterLenghtEditText;->bottom:I

    sub-int/2addr v2, v3

    int-to-float v1, v1

    int-to-float v2, v2

    .line 173
    iget-object p0, p0, Lcom/android/camera/motosetting/entity/DeplayInputCharacterLenghtEditText;->textPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1, v2, p0}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    return-void
.end method

.method private initAttribute(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 3

    .line 70
    sget-object v0, Lcom/motorola/odm/camera3/R$styleable;->DeplayInputCharacterLenghtEditText:[I

    invoke-virtual {p1, p2, v0}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object p2

    const/high16 v0, 0x41400000    # 12.0f

    .line 72
    :try_start_0
    invoke-static {p1, v0}, Lcom/android/camera/motosetting/utils/DensityUtils;->sp2px(Landroid/content/Context;F)I

    move-result p1

    int-to-float p1, p1

    const/4 v0, 0x2

    invoke-virtual {p2, v0, p1}, Landroid/content/res/TypedArray;->getDimension(IF)F

    move-result p1

    float-to-int p1, p1

    iput p1, p0, Lcom/android/camera/motosetting/entity/DeplayInputCharacterLenghtEditText;->mNumTextSize:I

    const-string p1, "#b1b1b1"

    .line 73
    invoke-static {p1}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result p1

    const/4 v0, 0x0

    invoke-virtual {p2, v0, p1}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result p1

    iput p1, p0, Lcom/android/camera/motosetting/entity/DeplayInputCharacterLenghtEditText;->mNumTextColor:I

    .line 74
    iget p1, p0, Lcom/android/camera/motosetting/entity/DeplayInputCharacterLenghtEditText;->grivity:I

    const/4 v1, 0x1

    invoke-virtual {p2, v1, p1}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result p1

    iput p1, p0, Lcom/android/camera/motosetting/entity/DeplayInputCharacterLenghtEditText;->grivity:I

    .line 75
    invoke-virtual {p0}, Lcom/android/camera/motosetting/entity/DeplayInputCharacterLenghtEditText;->getMaxLength()I

    move-result p1

    iput p1, p0, Lcom/android/camera/motosetting/entity/DeplayInputCharacterLenghtEditText;->maxLength:I

    new-array v1, v1, [Landroid/text/InputFilter;

    .line 76
    new-instance v2, Lcom/android/camera/motosetting/entity/LengthFilter;

    invoke-direct {v2, p1}, Lcom/android/camera/motosetting/entity/LengthFilter;-><init>(I)V

    aput-object v2, v1, v0

    invoke-virtual {p0, v1}, Landroid/widget/EditText;->setFilters([Landroid/text/InputFilter;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 78
    invoke-virtual {p2}, Landroid/content/res/TypedArray;->recycle()V

    .line 80
    invoke-virtual {p0}, Landroid/widget/EditText;->getPaddingLeft()I

    move-result p1

    iput p1, p0, Lcom/android/camera/motosetting/entity/DeplayInputCharacterLenghtEditText;->paddingLeft:I

    .line 81
    invoke-virtual {p0}, Landroid/widget/EditText;->getPaddingRight()I

    move-result p1

    iput p1, p0, Lcom/android/camera/motosetting/entity/DeplayInputCharacterLenghtEditText;->paddingRight:I

    .line 84
    invoke-virtual {p0}, Landroid/widget/EditText;->getPaddingLeft()I

    move-result p1

    invoke-virtual {p0}, Landroid/widget/EditText;->getPaddingTop()I

    move-result p2

    invoke-virtual {p0}, Landroid/widget/EditText;->getPaddingRight()I

    move-result v0

    invoke-virtual {p0}, Landroid/widget/EditText;->getPaddingBottom()I

    move-result v1

    invoke-virtual {p0, p1, p2, v0, v1}, Landroid/widget/EditText;->setPadding(IIII)V

    .line 85
    invoke-direct {p0}, Lcom/android/camera/motosetting/entity/DeplayInputCharacterLenghtEditText;->initPaint()V

    .line 87
    invoke-static {}, Lcom/android/camera/util/CameraUtil;->isRtl()Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x5

    .line 88
    invoke-virtual {p0, p1}, Landroid/widget/EditText;->setGravity(I)V

    :cond_0
    return-void

    :catchall_0
    move-exception p0

    .line 78
    invoke-virtual {p2}, Landroid/content/res/TypedArray;->recycle()V

    .line 79
    throw p0
.end method

.method private initPaint()V
    .locals 4

    .line 57
    iget v0, p0, Lcom/android/camera/motosetting/entity/DeplayInputCharacterLenghtEditText;->grivity:I

    const/4 v1, 0x1

    const/4 v2, 0x2

    if-ne v0, v1, :cond_0

    .line 58
    iget v0, p0, Lcom/android/camera/motosetting/entity/DeplayInputCharacterLenghtEditText;->mNumTextColor:I

    iget v1, p0, Lcom/android/camera/motosetting/entity/DeplayInputCharacterLenghtEditText;->mNumTextSize:I

    sget-object v3, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-direct {p0, v0, v1, v3, v2}, Lcom/android/camera/motosetting/entity/DeplayInputCharacterLenghtEditText;->createLeftPaint(IILandroid/graphics/Paint$Style;I)Landroid/graphics/Paint;

    move-result-object v0

    iput-object v0, p0, Lcom/android/camera/motosetting/entity/DeplayInputCharacterLenghtEditText;->textPaint:Landroid/graphics/Paint;

    goto :goto_0

    .line 60
    :cond_0
    iget v0, p0, Lcom/android/camera/motosetting/entity/DeplayInputCharacterLenghtEditText;->mNumTextColor:I

    iget v1, p0, Lcom/android/camera/motosetting/entity/DeplayInputCharacterLenghtEditText;->mNumTextSize:I

    sget-object v3, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-direct {p0, v0, v1, v3, v2}, Lcom/android/camera/motosetting/entity/DeplayInputCharacterLenghtEditText;->createRightPaint(IILandroid/graphics/Paint$Style;I)Landroid/graphics/Paint;

    move-result-object v0

    iput-object v0, p0, Lcom/android/camera/motosetting/entity/DeplayInputCharacterLenghtEditText;->textPaint:Landroid/graphics/Paint;

    :goto_0
    return-void
.end method

.method private isEmojiCharacter(C)Z
    .locals 0

    .line 0
    if-eqz p1, :cond_0

    const/16 p0, 0x9

    if-eq p1, p0, :cond_0

    const/16 p0, 0xa

    if-eq p1, p0, :cond_0

    const/16 p0, 0xd

    if-eq p1, p0, :cond_0

    const/16 p0, 0x20

    if-lt p1, p0, :cond_1

    const p0, 0xd7ff

    if-gt p1, p0, :cond_1

    :cond_0
    const p0, 0xe000

    if-lt p1, p0, :cond_2

    const p0, 0xfffd

    if-gt p1, p0, :cond_2

    :cond_1
    const/4 p0, 0x1

    goto :goto_0

    :cond_2
    const/4 p0, 0x0

    :goto_0
    return p0
.end method


# virtual methods
.method public getMaxLength()I
    .locals 11

    const/4 v0, 0x0

    .line 205
    :try_start_0
    invoke-virtual {p0}, Landroid/widget/EditText;->getFilters()[Landroid/text/InputFilter;

    move-result-object p0

    .line 206
    array-length v1, p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    move v2, v0

    move v3, v2

    :goto_0
    if-ge v2, v1, :cond_2

    :try_start_1
    aget-object v4, p0, v2

    .line 207
    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v5

    .line 208
    invoke-virtual {v5}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v6

    const-string v7, "android.text.InputFilter$LengthFilter"

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_1

    .line 209
    invoke-virtual {v5}, Ljava/lang/Class;->getDeclaredFields()[Ljava/lang/reflect/Field;

    move-result-object v5

    .line 210
    array-length v6, v5

    move v7, v0

    :goto_1
    if-ge v7, v6, :cond_1

    aget-object v8, v5, v7

    .line 211
    invoke-virtual {v8}, Ljava/lang/reflect/Field;->getName()Ljava/lang/String;

    move-result-object v9

    const-string v10, "mMax"

    invoke-virtual {v9, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_0

    const/4 v9, 0x1

    .line 212
    invoke-virtual {v8, v9}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 213
    invoke-virtual {v8, v4}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/Integer;

    invoke-virtual {v8}, Ljava/lang/Integer;->intValue()I

    move-result v3
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    :cond_0
    add-int/lit8 v7, v7, 0x1

    goto :goto_1

    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :catch_0
    move-exception p0

    move v0, v3

    goto :goto_2

    :catch_1
    move-exception p0

    .line 219
    :goto_2
    invoke-virtual {p0}, Ljava/lang/Exception;->printStackTrace()V

    move v3, v0

    :cond_2
    return v3
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 0

    .line 154
    invoke-super {p0, p1}, Landroid/widget/EditText;->onDraw(Landroid/graphics/Canvas;)V

    .line 155
    invoke-direct {p0, p1}, Lcom/android/camera/motosetting/entity/DeplayInputCharacterLenghtEditText;->drawNumberText(Landroid/graphics/Canvas;)V

    return-void
.end method

.method protected onMeasure(II)V
    .locals 0

    .line 188
    invoke-super {p0, p1, p2}, Landroid/widget/EditText;->onMeasure(II)V

    .line 189
    invoke-virtual {p0, p1, p2}, Landroid/widget/EditText;->setMeasuredDimension(II)V

    return-void
.end method

.method protected onSizeChanged(IIII)V
    .locals 0

    .line 181
    invoke-super {p0, p1, p2, p3, p4}, Landroid/widget/EditText;->onSizeChanged(IIII)V

    .line 182
    iput p1, p0, Lcom/android/camera/motosetting/entity/DeplayInputCharacterLenghtEditText;->width:I

    .line 183
    iput p2, p0, Lcom/android/camera/motosetting/entity/DeplayInputCharacterLenghtEditText;->height:I

    return-void
.end method

.method protected onTextChanged(Ljava/lang/CharSequence;III)V
    .locals 0

    .line 194
    invoke-super {p0, p1, p2, p3, p4}, Landroid/widget/EditText;->onTextChanged(Ljava/lang/CharSequence;III)V

    .line 195
    invoke-virtual {p0}, Landroid/widget/EditText;->postInvalidate()V

    return-void
.end method
