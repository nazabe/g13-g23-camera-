.class public Lcom/android/camera/motosetting/entity/LengthFilter;
.super Ljava/lang/Object;
.source "LengthFilter.java"

# interfaces
.implements Landroid/text/InputFilter;


# instance fields
.field private final MAX_EN:I


# direct methods
.method public constructor <init>(I)V
    .locals 0

    .line 14
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 15
    iput p1, p0, Lcom/android/camera/motosetting/entity/LengthFilter;->MAX_EN:I

    return-void
.end method

.method private getByCount(Ljava/lang/String;I)Ljava/lang/String;
    .locals 5

    .line 56
    invoke-virtual {p1}, Ljava/lang/String;->toCharArray()[C

    move-result-object p0

    .line 57
    array-length p1, p0

    const-string v0, ""

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    if-ge v1, p1, :cond_0

    aget-char v3, p0, v1

    .line 58
    invoke-static {v3}, Lcom/android/camera/motosetting/entity/LengthFilter;->getCount(C)I

    move-result v4

    add-int/2addr v4, v2

    if-gt v4, p2, :cond_0

    .line 59
    invoke-static {v3}, Lcom/android/camera/motosetting/entity/LengthFilter;->getCount(C)I

    move-result v4

    add-int/2addr v2, v4

    .line 60
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-object v0
.end method

.method private static getCount(C)I
    .locals 1

    .line 107
    invoke-static {p0}, Ljava/lang/String;->valueOf(C)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->getBytes()[B

    move-result-object p0

    array-length p0, p0

    const/4 v0, 0x2

    if-le p0, v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x1

    :goto_0
    return v0
.end method

.method public static getCount(Ljava/lang/String;)I
    .locals 4

    .line 73
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    return v1

    .line 78
    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->toCharArray()[C

    move-result-object p0

    .line 79
    array-length v0, p0

    move v2, v1

    :goto_0
    if-ge v1, v0, :cond_1

    aget-char v3, p0, v1

    .line 80
    invoke-static {v3}, Lcom/android/camera/motosetting/entity/LengthFilter;->getCount(C)I

    move-result v3

    add-int/2addr v2, v3

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return v2
.end method

.method public static getNum(Ljava/lang/String;)I
    .locals 4

    .line 90
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    return v1

    .line 95
    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->toCharArray()[C

    move-result-object p0

    .line 96
    array-length v0, p0

    move v2, v1

    :goto_0
    if-ge v1, v0, :cond_1

    aget-char v3, p0, v1

    add-int/lit8 v2, v2, 0x1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return v2
.end method


# virtual methods
.method public filter(Ljava/lang/CharSequence;IILandroid/text/Spanned;II)Ljava/lang/CharSequence;
    .locals 0

    .line 22
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p2

    if-eqz p2, :cond_0

    const-string p0, ""

    return-object p0

    .line 25
    :cond_0
    invoke-virtual {p4}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Lcom/android/camera/motosetting/entity/LengthFilter;->getCount(Ljava/lang/String;)I

    move-result p2

    .line 28
    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-static {p3}, Lcom/android/camera/motosetting/entity/LengthFilter;->getCount(Ljava/lang/String;)I

    move-result p3

    .line 30
    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p4

    invoke-static {p4}, Lcom/android/camera/motosetting/entity/LengthFilter;->getNum(Ljava/lang/String;)I

    move-result p4

    .line 33
    iget p5, p0, Lcom/android/camera/motosetting/entity/LengthFilter;->MAX_EN:I

    if-lt p2, p5, :cond_2

    if-lt p3, p2, :cond_1

    .line 35
    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p1

    iget p2, p0, Lcom/android/camera/motosetting/entity/LengthFilter;->MAX_EN:I

    invoke-direct {p0, p1, p2}, Lcom/android/camera/motosetting/entity/LengthFilter;->getByCount(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 37
    :cond_1
    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p1

    iget p4, p0, Lcom/android/camera/motosetting/entity/LengthFilter;->MAX_EN:I

    sub-int/2addr p2, p3

    sub-int/2addr p4, p2

    add-int/lit8 p4, p4, -0x1

    invoke-direct {p0, p1, p4}, Lcom/android/camera/motosetting/entity/LengthFilter;->getByCount(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 42
    :cond_2
    div-int/2addr p3, p4

    add-int/2addr p3, p2

    if-gt p3, p5, :cond_3

    return-object p1

    .line 46
    :cond_3
    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p1

    iget p3, p0, Lcom/android/camera/motosetting/entity/LengthFilter;->MAX_EN:I

    sub-int/2addr p3, p2

    invoke-direct {p0, p1, p3}, Lcom/android/camera/motosetting/entity/LengthFilter;->getByCount(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
