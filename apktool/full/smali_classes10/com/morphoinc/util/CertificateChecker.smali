.class public final Lcom/morphoinc/util/CertificateChecker;
.super Ljava/lang/Object;
.source "CertificateChecker.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/morphoinc/util/CertificateChecker$Result;
    }
.end annotation


# static fields
.field private static final PUBLIC_KEYS:[Ljava/security/PublicKey;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 88
    invoke-static {}, Lcom/morphoinc/util/CertificateChecker;->getPublicKeys()[Ljava/security/PublicKey;

    move-result-object v0

    sput-object v0, Lcom/morphoinc/util/CertificateChecker;->PUBLIC_KEYS:[Ljava/security/PublicKey;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 20
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static check(Landroid/content/Context;)Lcom/morphoinc/util/CertificateChecker$Result;
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x10
        }
        names = {
            "context"
        }
    .end annotation

    .line 79
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    .line 80
    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p0

    const/16 v1, 0x40

    .line 79
    invoke-virtual {v0, p0, v1}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object p0

    invoke-static {p0}, Lcom/morphoinc/util/CertificateChecker;->check(Landroid/content/pm/PackageInfo;)Lcom/morphoinc/util/CertificateChecker$Result;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    .line 84
    :catch_0
    sget-object p0, Lcom/morphoinc/util/CertificateChecker$Result;->ERROR_INTERNAL:Lcom/morphoinc/util/CertificateChecker$Result;

    return-object p0
.end method

.method public static check(Landroid/content/pm/PackageInfo;)Lcom/morphoinc/util/CertificateChecker$Result;
    .locals 8
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x10
        }
        names = {
            "info"
        }
    .end annotation

    .line 30
    sget-object v0, Lcom/morphoinc/util/CertificateChecker$Result;->ERROR_INTERNAL:Lcom/morphoinc/util/CertificateChecker$Result;

    .line 31
    iget-object p0, p0, Landroid/content/pm/PackageInfo;->signatures:[Landroid/content/pm/Signature;

    array-length v1, p0

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    if-ge v3, v1, :cond_2

    aget-object v4, p0, v3

    .line 36
    :try_start_0
    invoke-virtual {v4}, Landroid/content/pm/Signature;->toByteArray()[B

    move-result-object v4

    invoke-static {v4}, Ljavax/security/cert/X509Certificate;->getInstance([B)Ljavax/security/cert/X509Certificate;

    move-result-object v4
    :try_end_0
    .catch Ljavax/security/cert/CertificateException; {:try_start_0 .. :try_end_0} :catch_3

    .line 44
    :try_start_1
    invoke-virtual {v4}, Ljavax/security/cert/X509Certificate;->checkValidity()V
    :try_end_1
    .catch Ljavax/security/cert/CertificateExpiredException; {:try_start_1 .. :try_end_1} :catch_2
    .catch Ljavax/security/cert/CertificateNotYetValidException; {:try_start_1 .. :try_end_1} :catch_1

    .line 54
    sget-object v5, Lcom/morphoinc/util/CertificateChecker;->PUBLIC_KEYS:[Ljava/security/PublicKey;

    array-length v6, v5

    move v7, v2

    :goto_1
    if-ge v7, v6, :cond_0

    aget-object v0, v5, v7

    .line 58
    :try_start_2
    invoke-virtual {v4, v0}, Ljavax/security/cert/X509Certificate;->verify(Ljava/security/PublicKey;)V

    .line 59
    sget-object v0, Lcom/morphoinc/util/CertificateChecker$Result;->NO_ERROR:Lcom/morphoinc/util/CertificateChecker$Result;
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    goto :goto_2

    .line 64
    :catch_0
    sget-object v0, Lcom/morphoinc/util/CertificateChecker$Result;->ERROR_INVALID_SIGNATURE:Lcom/morphoinc/util/CertificateChecker$Result;

    add-int/lit8 v7, v7, 0x1

    goto :goto_1

    .line 67
    :cond_0
    :goto_2
    sget-object v4, Lcom/morphoinc/util/CertificateChecker$Result;->NO_ERROR:Lcom/morphoinc/util/CertificateChecker$Result;

    if-eq v0, v4, :cond_1

    goto :goto_3

    :cond_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 52
    :catch_1
    sget-object p0, Lcom/morphoinc/util/CertificateChecker$Result;->ERROR_NOT_YET_VALID:Lcom/morphoinc/util/CertificateChecker$Result;

    return-object p0

    .line 48
    :catch_2
    sget-object p0, Lcom/morphoinc/util/CertificateChecker$Result;->ERROR_EXPIRED:Lcom/morphoinc/util/CertificateChecker$Result;

    return-object p0

    .line 40
    :catch_3
    sget-object p0, Lcom/morphoinc/util/CertificateChecker$Result;->ERROR_INTERNAL:Lcom/morphoinc/util/CertificateChecker$Result;

    return-object p0

    :cond_2
    :goto_3
    return-object v0
.end method

.method private static getPublicKeys()[Ljava/security/PublicKey;
    .locals 8

    const-string v0, "MIIBIjANBgkqhkiG9w0BAQEFAAOCAQ8AMIIBCgKCAQEArsypPGKtGShMCRXvtminMzeH4DqVngWNAsgZUWvGvuZz/kFQODykKvUk3HuVbTEO17eSO0/HziqyaIAaNhVc7AwTnd+zT8rVjYKU1cRQ2LqEeVFKOzBBGlRwxj1K8wvlib2hqBmDmLagdFxD80rJE8cUgodiwbc84JUHqRsdLvIuXPmW8FYjrVqOHtzAgMRzpP+a7SYOJ792yg2Z2xME8hS9qn+79935/zcJhcTbmuLFgucvakPHWT1KS0XwFrn6FXRX2hFEn4yTIm/+qajE5Ytcoc5T+8P1Gb+5Rj7DOSlX87jV+g7gBTazoZQhaFGq9bXu3gxg/c0Shg27gQb8VwIDAQAB"

    const-string v1, "MIIBIjANBgkqhkiG9w0BAQEFAAOCAQ8AMIIBCgKCAQEAvbLNAjuXSUD7bFaFyapS+9dVY/QM3s8rGkSiok5CTtUneUDDnURRS1Xat15rEOblLoWUvOxI3RnAbaGO2L2JScgDjPZOqIgN/0h5f8niPjunKIdw6akPIFC01Qmdq0sb5N8O8gUnj8klV1QYYPHheDJ8roqmOnJhV6nC/aGysIY/cqBPWILK3odDKckAyB+Rb2i9PJgFzS8WbuPXwT6gC9wwkPqNaE2t/tLc6GXy/t8RQF5cHVPWr/gJc1CZ6LvfIWu7dg0lJpq4IAV2Ib2kYxmP99DBNN2nvZL+GD0enwX1LY2Nwipa3VYkgtTIE85RyYnolztZu5JMFqMDA33hsQIDAQAB"

    const-string v2, "MIIBIjANBgkqhkiG9w0BAQEFAAOCAQ8AMIIBCgKCAQEA4HxK+21KNWEPA1wv6qpIVU4hohC9028md6bzUZrtmHA5HBl2un3QG6rxGkm4D6y/BSly4mV7aF4ZJ0YiwwVKHnoHs500I2XgoRn5ABLbvyfkBzS8sMChnPzxt3XLtzfGJ+uxueoZ84M361/52ciSsqYXc9OuF9vjsztAPkMlU97NS7ZNKnlLm51wp3UQu3FUwOGIRVVaOXnw+rDN1mGantIBBaLhWzeM3gUFFHDOBcoojKcOAWPfnKXrBrpnAM4X0nvf18zSvcaACDRIM5O0559qrOQR7GQEiiW85yFyEpOnaddQzPsNz11/T/vsnzw/k1vVxrfOWjnjWMzicXUHZQIDAQAB"

    .line 92
    filled-new-array {v2, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x3

    new-array v2, v1, [Ljava/security/PublicKey;

    const/4 v3, 0x0

    move v4, v3

    :goto_0
    if-ge v4, v1, :cond_0

    :try_start_0
    const-string v5, "RSA"

    .line 104
    invoke-static {v5}, Ljava/security/KeyFactory;->getInstance(Ljava/lang/String;)Ljava/security/KeyFactory;

    move-result-object v5

    new-instance v6, Ljava/security/spec/X509EncodedKeySpec;

    aget-object v7, v0, v4

    .line 105
    invoke-static {v7, v3}, Landroid/util/Base64;->decode(Ljava/lang/String;I)[B

    move-result-object v7

    invoke-direct {v6, v7}, Ljava/security/spec/X509EncodedKeySpec;-><init>([B)V

    .line 104
    invoke-virtual {v5, v6}, Ljava/security/KeyFactory;->generatePublic(Ljava/security/spec/KeySpec;)Ljava/security/PublicKey;

    move-result-object v5

    aput-object v5, v2, v4
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :catch_0
    move-exception v0

    .line 109
    new-instance v1, Ljava/lang/RuntimeException;

    invoke-direct {v1, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw v1

    :cond_0
    return-object v2
.end method
