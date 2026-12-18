.class final Lcom/android/camera/qrcode/result/supplement/ProductResultInfoRetriever;
.super Lcom/android/camera/qrcode/result/supplement/SupplementalInfoRetriever;
.source "ProductResultInfoRetriever.java"


# static fields
.field private static final PRODUCT_NAME_PRICE_PATTERNS:[Ljava/util/regex/Pattern;


# instance fields
.field private final context:Landroid/content/Context;

.field private final productID:Ljava/lang/String;

.field private final source:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    const-string v0, ",event\\)\">([^<]+)</a></h3>.+<span class=psrp>([^<]+)</span>"

    .line 42
    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    const-string v1, "owb63p\">([^<]+).+zdi3pb\">([^<]+)"

    .line 43
    invoke-static {v1}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v1

    filled-new-array {v0, v1}, [Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/android/camera/qrcode/result/supplement/ProductResultInfoRetriever;->PRODUCT_NAME_PRICE_PATTERNS:[Ljava/util/regex/Pattern;

    return-void
.end method

.method constructor <init>(Landroid/widget/TextView;Ljava/lang/String;Landroid/content/Context;)V
    .locals 0

    .line 51
    invoke-direct {p0, p1}, Lcom/android/camera/qrcode/result/supplement/SupplementalInfoRetriever;-><init>(Landroid/widget/TextView;)V

    .line 52
    iput-object p2, p0, Lcom/android/camera/qrcode/result/supplement/ProductResultInfoRetriever;->productID:Ljava/lang/String;

    const p1, 0x7f120275

    .line 53
    invoke-virtual {p3, p1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/android/camera/qrcode/result/supplement/ProductResultInfoRetriever;->source:Ljava/lang/String;

    .line 54
    iput-object p3, p0, Lcom/android/camera/qrcode/result/supplement/ProductResultInfoRetriever;->context:Landroid/content/Context;

    return-void
.end method

.method private static unescapeHTML(Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 78
    invoke-static {p0}, Landroid/text/Html;->fromHtml(Ljava/lang/String;)Landroid/text/Spanned;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method retrieveSupplementalInfo()V
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 60
    iget-object v0, p0, Lcom/android/camera/qrcode/result/supplement/ProductResultInfoRetriever;->productID:Ljava/lang/String;

    const-string v1, "UTF-8"

    invoke-static {v0, v1}, Ljava/net/URLEncoder;->encode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 61
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "https://www.google."

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/android/camera/qrcode/result/supplement/ProductResultInfoRetriever;->context:Landroid/content/Context;

    invoke-static {v2}, Lcom/android/camera/qrcode/LocaleManager;->getProductSearchCountryTLD(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "/m/products?ie=utf8&oe=utf8&scoring=p&source=zxing&q="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 63
    sget-object v1, Lcom/android/camera/qrcode/HttpHelper$ContentType;->HTML:Lcom/android/camera/qrcode/HttpHelper$ContentType;

    invoke-static {v0, v1}, Lcom/android/camera/qrcode/HttpHelper;->downloadViaHttp(Ljava/lang/String;Lcom/android/camera/qrcode/HttpHelper$ContentType;)Ljava/lang/CharSequence;

    move-result-object v1

    .line 65
    sget-object v2, Lcom/android/camera/qrcode/result/supplement/ProductResultInfoRetriever;->PRODUCT_NAME_PRICE_PATTERNS:[Ljava/util/regex/Pattern;

    array-length v3, v2

    const/4 v4, 0x0

    :goto_0
    if-ge v4, v3, :cond_1

    aget-object v5, v2, v4

    .line 66
    invoke-virtual {v5, v1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v5

    .line 67
    invoke-virtual {v5}, Ljava/util/regex/Matcher;->find()Z

    move-result v6

    if-eqz v6, :cond_0

    .line 68
    iget-object v1, p0, Lcom/android/camera/qrcode/result/supplement/ProductResultInfoRetriever;->productID:Ljava/lang/String;

    iget-object v2, p0, Lcom/android/camera/qrcode/result/supplement/ProductResultInfoRetriever;->source:Ljava/lang/String;

    const/4 v3, 0x1

    .line 70
    invoke-virtual {v5, v3}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/android/camera/qrcode/result/supplement/ProductResultInfoRetriever;->unescapeHTML(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x2

    invoke-virtual {v5, v4}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lcom/android/camera/qrcode/result/supplement/ProductResultInfoRetriever;->unescapeHTML(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    filled-new-array {v3, v4}, [Ljava/lang/String;

    move-result-object v3

    .line 68
    invoke-virtual {p0, v1, v2, v3, v0}, Lcom/android/camera/qrcode/result/supplement/SupplementalInfoRetriever;->append(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_1

    :cond_0
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_1
    :goto_1
    return-void
.end method
