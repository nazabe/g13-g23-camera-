.class final Lcom/android/camera/qrcode/result/supplement/TitleRetriever;
.super Lcom/android/camera/qrcode/result/supplement/SupplementalInfoRetriever;
.source "TitleRetriever.java"


# static fields
.field private static final MAX_TITLE_LEN:I = 0x64

.field private static final TITLE_PATTERN:Ljava/util/regex/Pattern;


# instance fields
.field private final httpUrl:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const-string v0, "<title>([^<]+)"

    .line 35
    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/android/camera/qrcode/result/supplement/TitleRetriever;->TITLE_PATTERN:Ljava/util/regex/Pattern;

    return-void
.end method

.method constructor <init>(Landroid/widget/TextView;Lcom/google/zxing/client/result/URIParsedResult;)V
    .locals 0

    .line 41
    invoke-direct {p0, p1}, Lcom/android/camera/qrcode/result/supplement/SupplementalInfoRetriever;-><init>(Landroid/widget/TextView;)V

    .line 42
    invoke-virtual {p2}, Lcom/google/zxing/client/result/URIParsedResult;->getURI()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/android/camera/qrcode/result/supplement/TitleRetriever;->httpUrl:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method retrieveSupplementalInfo()V
    .locals 4

    .line 49
    :try_start_0
    iget-object v0, p0, Lcom/android/camera/qrcode/result/supplement/TitleRetriever;->httpUrl:Ljava/lang/String;

    sget-object v1, Lcom/android/camera/qrcode/HttpHelper$ContentType;->HTML:Lcom/android/camera/qrcode/HttpHelper$ContentType;

    const/16 v2, 0x1000

    invoke-static {v0, v1, v2}, Lcom/android/camera/qrcode/HttpHelper;->downloadViaHttp(Ljava/lang/String;Lcom/android/camera/qrcode/HttpHelper$ContentType;I)Ljava/lang/CharSequence;

    move-result-object v0
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    if-eqz v0, :cond_1

    .line 54
    invoke-interface {v0}, Ljava/lang/CharSequence;->length()I

    move-result v1

    if-lez v1, :cond_1

    .line 55
    sget-object v1, Lcom/android/camera/qrcode/result/supplement/TitleRetriever;->TITLE_PATTERN:Ljava/util/regex/Pattern;

    invoke-virtual {v1, v0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v0

    .line 56
    invoke-virtual {v0}, Ljava/util/regex/Matcher;->find()Z

    move-result v1

    if-eqz v1, :cond_1

    const/4 v1, 0x1

    .line 57
    invoke-virtual {v0, v1}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 58
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_1

    .line 59
    invoke-static {v0}, Landroid/text/Html;->fromHtml(Ljava/lang/String;)Landroid/text/Spanned;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    .line 60
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    const/16 v2, 0x64

    if-le v1, v2, :cond_0

    .line 61
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v3, 0x0

    invoke-virtual {v0, v3, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "..."

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 63
    :cond_0
    iget-object v1, p0, Lcom/android/camera/qrcode/result/supplement/TitleRetriever;->httpUrl:Ljava/lang/String;

    const/4 v2, 0x0

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v1, v2, v0, v1}, Lcom/android/camera/qrcode/result/supplement/SupplementalInfoRetriever;->append(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)V

    :catch_0
    :cond_1
    return-void
.end method
