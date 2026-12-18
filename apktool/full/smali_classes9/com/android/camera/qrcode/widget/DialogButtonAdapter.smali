.class public Lcom/android/camera/qrcode/widget/DialogButtonAdapter;
.super Landroid/widget/BaseAdapter;
.source "DialogButtonAdapter.java"


# instance fields
.field private mImageIds:[I


# direct methods
.method public constructor <init>([I)V
    .locals 0

    .line 18
    invoke-direct {p0}, Landroid/widget/BaseAdapter;-><init>()V

    .line 19
    iput-object p1, p0, Lcom/android/camera/qrcode/widget/DialogButtonAdapter;->mImageIds:[I

    return-void
.end method


# virtual methods
.method public getCount()I
    .locals 0

    .line 49
    iget-object p0, p0, Lcom/android/camera/qrcode/widget/DialogButtonAdapter;->mImageIds:[I

    array-length p0, p0

    return p0
.end method

.method public getItem(I)Ljava/lang/Object;
    .locals 0

    .line 39
    iget-object p0, p0, Lcom/android/camera/qrcode/widget/DialogButtonAdapter;->mImageIds:[I

    aget p0, p0, p1

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0
.end method

.method public getItemId(I)J
    .locals 0

    .line 0
    int-to-long p0, p1

    return-wide p0
.end method

.method public getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 2

    if-nez p2, :cond_0

    .line 26
    invoke-virtual {p3}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-static {p2}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p2

    const v0, 0x7f0c00d1

    const/4 v1, 0x0

    invoke-virtual {p2, v0, p3, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p2

    :cond_0
    const p3, 0x7f090091

    .line 30
    invoke-virtual {p2, p3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p3

    check-cast p3, Landroid/widget/ImageView;

    .line 31
    iget-object p0, p0, Lcom/android/camera/qrcode/widget/DialogButtonAdapter;->mImageIds:[I

    aget p0, p0, p1

    .line 32
    invoke-virtual {p3, p0}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 33
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-virtual {p2, p0}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    return-object p2
.end method
