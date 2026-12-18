.class Lcom/android/camera/qrcode/QrCaptureUiManager$DialAndEmailActionAdapter;
.super Landroid/widget/BaseAdapter;
.source "QrCaptureUiManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/camera/qrcode/QrCaptureUiManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "DialAndEmailActionAdapter"
.end annotation


# instance fields
.field private mActionType:I

.field private mContext:Landroid/content/Context;

.field private mInflater:Landroid/view/LayoutInflater;

.field private mPhoneNumbers:[Ljava/lang/String;

.field private mPhoneType:[Ljava/lang/String;

.field private mResultHandler:Lcom/android/camera/qrcode/result/ResultHandler;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/android/camera/qrcode/result/ResultHandler;I)V
    .locals 0

    .line 681
    invoke-direct {p0}, Landroid/widget/BaseAdapter;-><init>()V

    .line 682
    iput-object p2, p0, Lcom/android/camera/qrcode/QrCaptureUiManager$DialAndEmailActionAdapter;->mResultHandler:Lcom/android/camera/qrcode/result/ResultHandler;

    .line 683
    iput-object p1, p0, Lcom/android/camera/qrcode/QrCaptureUiManager$DialAndEmailActionAdapter;->mContext:Landroid/content/Context;

    .line 684
    iput p3, p0, Lcom/android/camera/qrcode/QrCaptureUiManager$DialAndEmailActionAdapter;->mActionType:I

    .line 686
    invoke-virtual {p2}, Lcom/android/camera/qrcode/result/ResultHandler;->getResult()Lcom/google/zxing/client/result/ParsedResult;

    move-result-object p1

    check-cast p1, Lcom/google/zxing/client/result/AddressBookParsedResult;

    .line 687
    invoke-virtual {p1}, Lcom/google/zxing/client/result/AddressBookParsedResult;->getPhoneTypes()[Ljava/lang/String;

    move-result-object p2

    iput-object p2, p0, Lcom/android/camera/qrcode/QrCaptureUiManager$DialAndEmailActionAdapter;->mPhoneType:[Ljava/lang/String;

    .line 688
    invoke-virtual {p1}, Lcom/google/zxing/client/result/AddressBookParsedResult;->getPhoneNumbers()[Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/android/camera/qrcode/QrCaptureUiManager$DialAndEmailActionAdapter;->mPhoneNumbers:[Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public getCount()I
    .locals 0

    .line 693
    iget-object p0, p0, Lcom/android/camera/qrcode/QrCaptureUiManager$DialAndEmailActionAdapter;->mPhoneNumbers:[Ljava/lang/String;

    if-eqz p0, :cond_0

    .line 694
    array-length p0, p0

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public getItem(I)Ljava/lang/Object;
    .locals 0

    .line 0
    const/4 p0, 0x0

    return-object p0
.end method

.method public getItemId(I)J
    .locals 0

    .line 0
    int-to-long p0, p1

    return-wide p0
.end method

.method public getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 4

    if-nez p2, :cond_1

    .line 712
    iget-object p2, p0, Lcom/android/camera/qrcode/QrCaptureUiManager$DialAndEmailActionAdapter;->mInflater:Landroid/view/LayoutInflater;

    if-nez p2, :cond_0

    .line 713
    iget-object p2, p0, Lcom/android/camera/qrcode/QrCaptureUiManager$DialAndEmailActionAdapter;->mContext:Landroid/content/Context;

    invoke-static {p2}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p2

    iput-object p2, p0, Lcom/android/camera/qrcode/QrCaptureUiManager$DialAndEmailActionAdapter;->mInflater:Landroid/view/LayoutInflater;

    .line 715
    :cond_0
    iget-object p2, p0, Lcom/android/camera/qrcode/QrCaptureUiManager$DialAndEmailActionAdapter;->mInflater:Landroid/view/LayoutInflater;

    const v0, 0x7f0c00d3

    const/4 v1, 0x0

    invoke-virtual {p2, v0, p3, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p2

    :cond_1
    const p3, 0x7f0903a0

    .line 718
    invoke-virtual {p2, p3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p3

    check-cast p3, Landroid/widget/TextView;

    const v0, 0x7f09026d

    .line 719
    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    const v1, 0x7f09017d

    .line 720
    invoke-virtual {p2, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ImageView;

    .line 721
    iget-object v2, p0, Lcom/android/camera/qrcode/QrCaptureUiManager$DialAndEmailActionAdapter;->mPhoneType:[Ljava/lang/String;

    if-eqz v2, :cond_2

    array-length v2, v2

    if-lez v2, :cond_2

    .line 722
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v3, p0, Lcom/android/camera/qrcode/QrCaptureUiManager$DialAndEmailActionAdapter;->mPhoneType:[Ljava/lang/String;

    aget-object v3, v3, p1

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, ": "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p3, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 724
    :cond_2
    iget-object p3, p0, Lcom/android/camera/qrcode/QrCaptureUiManager$DialAndEmailActionAdapter;->mPhoneNumbers:[Ljava/lang/String;

    if-eqz p3, :cond_3

    array-length v2, p3

    if-lez v2, :cond_3

    .line 725
    aget-object p1, p3, p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 728
    :cond_3
    iget p0, p0, Lcom/android/camera/qrcode/QrCaptureUiManager$DialAndEmailActionAdapter;->mActionType:I

    if-nez p0, :cond_4

    const p0, 0x7f080291

    .line 729
    invoke-virtual {v1, p0}, Landroid/widget/ImageView;->setImageResource(I)V

    goto :goto_0

    :cond_4
    const p0, 0x7f080298

    .line 731
    invoke-virtual {v1, p0}, Landroid/widget/ImageView;->setImageResource(I)V

    :goto_0
    return-object p2
.end method
