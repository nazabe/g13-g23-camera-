.class final Lcom/android/camera/qrcode/result/supplement/URIResultInfoRetriever;
.super Lcom/android/camera/qrcode/result/supplement/SupplementalInfoRetriever;
.source "URIResultInfoRetriever.java"


# static fields
.field private static final MAX_REDIRECTS:I = 0x5


# instance fields
.field private final redirectString:Ljava/lang/String;

.field private final result:Lcom/google/zxing/client/result/URIParsedResult;


# direct methods
.method constructor <init>(Landroid/widget/TextView;Lcom/google/zxing/client/result/URIParsedResult;Landroid/content/Context;)V
    .locals 0

    .line 37
    invoke-direct {p0, p1}, Lcom/android/camera/qrcode/result/supplement/SupplementalInfoRetriever;-><init>(Landroid/widget/TextView;)V

    const p1, 0x7f120278

    .line 38
    invoke-virtual {p3, p1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/android/camera/qrcode/result/supplement/URIResultInfoRetriever;->redirectString:Ljava/lang/String;

    .line 39
    iput-object p2, p0, Lcom/android/camera/qrcode/result/supplement/URIResultInfoRetriever;->result:Lcom/google/zxing/client/result/URIParsedResult;

    return-void
.end method


# virtual methods
.method retrieveSupplementalInfo()V
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 46
    :try_start_0
    new-instance v0, Ljava/net/URI;

    iget-object v1, p0, Lcom/android/camera/qrcode/result/supplement/URIResultInfoRetriever;->result:Lcom/google/zxing/client/result/URIParsedResult;

    invoke-virtual {v1}, Lcom/google/zxing/client/result/URIParsedResult;->getURI()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/net/URI;-><init>(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/net/URISyntaxException; {:try_start_0 .. :try_end_0} :catch_0

    .line 50
    invoke-static {v0}, Lcom/android/camera/qrcode/HttpHelper;->unredirect(Ljava/net/URI;)Ljava/net/URI;

    move-result-object v1

    const/4 v2, 0x0

    :goto_0
    add-int/lit8 v3, v2, 0x1

    const/4 v4, 0x5

    if-ge v2, v4, :cond_0

    .line 52
    invoke-virtual {v0, v1}, Ljava/net/URI;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 53
    iget-object v0, p0, Lcom/android/camera/qrcode/result/supplement/URIResultInfoRetriever;->result:Lcom/google/zxing/client/result/URIParsedResult;

    invoke-virtual {v0}, Lcom/google/zxing/client/result/URIParsedResult;->getDisplayResult()Ljava/lang/String;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v4, p0, Lcom/android/camera/qrcode/result/supplement/URIResultInfoRetriever;->redirectString:Ljava/lang/String;

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, " : "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    filled-new-array {v2}, [Ljava/lang/String;

    move-result-object v2

    .line 56
    invoke-virtual {v1}, Ljava/net/URI;->toString()Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x0

    .line 53
    invoke-virtual {p0, v0, v5, v2, v4}, Lcom/android/camera/qrcode/result/supplement/SupplementalInfoRetriever;->append(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)V

    .line 58
    invoke-static {v1}, Lcom/android/camera/qrcode/HttpHelper;->unredirect(Ljava/net/URI;)Ljava/net/URI;

    move-result-object v0

    move v2, v3

    move-object v6, v1

    move-object v1, v0

    move-object v0, v6

    goto :goto_0

    :catch_0
    :cond_0
    return-void
.end method
