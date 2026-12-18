.class public final enum Lcom/morphoinc/util/CertificateChecker$Result;
.super Ljava/lang/Enum;
.source "CertificateChecker.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/morphoinc/util/CertificateChecker;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "Result"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/morphoinc/util/CertificateChecker$Result;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/morphoinc/util/CertificateChecker$Result;

.field public static final enum ERROR_EXPIRED:Lcom/morphoinc/util/CertificateChecker$Result;

.field public static final enum ERROR_INTERNAL:Lcom/morphoinc/util/CertificateChecker$Result;

.field public static final enum ERROR_INVALID_SIGNATURE:Lcom/morphoinc/util/CertificateChecker$Result;

.field public static final enum ERROR_ISSUER_DN:Lcom/morphoinc/util/CertificateChecker$Result;

.field public static final enum ERROR_NOT_YET_VALID:Lcom/morphoinc/util/CertificateChecker$Result;

.field public static final enum NO_ERROR:Lcom/morphoinc/util/CertificateChecker$Result;


# direct methods
.method static constructor <clinit>()V
    .locals 8

    .line 24
    new-instance v0, Lcom/morphoinc/util/CertificateChecker$Result;

    const-string v1, "NO_ERROR"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/morphoinc/util/CertificateChecker$Result;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/morphoinc/util/CertificateChecker$Result;->NO_ERROR:Lcom/morphoinc/util/CertificateChecker$Result;

    new-instance v1, Lcom/morphoinc/util/CertificateChecker$Result;

    const-string v2, "ERROR_ISSUER_DN"

    const/4 v3, 0x1

    invoke-direct {v1, v2, v3}, Lcom/morphoinc/util/CertificateChecker$Result;-><init>(Ljava/lang/String;I)V

    sput-object v1, Lcom/morphoinc/util/CertificateChecker$Result;->ERROR_ISSUER_DN:Lcom/morphoinc/util/CertificateChecker$Result;

    new-instance v2, Lcom/morphoinc/util/CertificateChecker$Result;

    const-string v3, "ERROR_EXPIRED"

    const/4 v4, 0x2

    invoke-direct {v2, v3, v4}, Lcom/morphoinc/util/CertificateChecker$Result;-><init>(Ljava/lang/String;I)V

    sput-object v2, Lcom/morphoinc/util/CertificateChecker$Result;->ERROR_EXPIRED:Lcom/morphoinc/util/CertificateChecker$Result;

    new-instance v3, Lcom/morphoinc/util/CertificateChecker$Result;

    const-string v4, "ERROR_NOT_YET_VALID"

    const/4 v5, 0x3

    invoke-direct {v3, v4, v5}, Lcom/morphoinc/util/CertificateChecker$Result;-><init>(Ljava/lang/String;I)V

    sput-object v3, Lcom/morphoinc/util/CertificateChecker$Result;->ERROR_NOT_YET_VALID:Lcom/morphoinc/util/CertificateChecker$Result;

    new-instance v4, Lcom/morphoinc/util/CertificateChecker$Result;

    const-string v5, "ERROR_INTERNAL"

    const/4 v6, 0x4

    invoke-direct {v4, v5, v6}, Lcom/morphoinc/util/CertificateChecker$Result;-><init>(Ljava/lang/String;I)V

    sput-object v4, Lcom/morphoinc/util/CertificateChecker$Result;->ERROR_INTERNAL:Lcom/morphoinc/util/CertificateChecker$Result;

    .line 25
    new-instance v5, Lcom/morphoinc/util/CertificateChecker$Result;

    const-string v6, "ERROR_INVALID_SIGNATURE"

    const/4 v7, 0x5

    invoke-direct {v5, v6, v7}, Lcom/morphoinc/util/CertificateChecker$Result;-><init>(Ljava/lang/String;I)V

    sput-object v5, Lcom/morphoinc/util/CertificateChecker$Result;->ERROR_INVALID_SIGNATURE:Lcom/morphoinc/util/CertificateChecker$Result;

    .line 22
    filled-new-array/range {v0 .. v5}, [Lcom/morphoinc/util/CertificateChecker$Result;

    move-result-object v0

    sput-object v0, Lcom/morphoinc/util/CertificateChecker$Result;->$VALUES:[Lcom/morphoinc/util/CertificateChecker$Result;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000,
            0x1000
        }
        names = {
            "$enum$name",
            "$enum$ordinal"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 22
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/morphoinc/util/CertificateChecker$Result;
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8000
        }
        names = {
            "name"
        }
    .end annotation

    .line 22
    const-class v0, Lcom/morphoinc/util/CertificateChecker$Result;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/morphoinc/util/CertificateChecker$Result;

    return-object p0
.end method

.method public static values()[Lcom/morphoinc/util/CertificateChecker$Result;
    .locals 1

    .line 22
    sget-object v0, Lcom/morphoinc/util/CertificateChecker$Result;->$VALUES:[Lcom/morphoinc/util/CertificateChecker$Result;

    invoke-virtual {v0}, [Lcom/morphoinc/util/CertificateChecker$Result;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/morphoinc/util/CertificateChecker$Result;

    return-object v0
.end method
