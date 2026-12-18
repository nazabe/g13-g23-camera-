.class public final Lcom/android/camera/qrcode/Contents;
.super Ljava/lang/Object;
.source "Contents.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/camera/qrcode/Contents$Type;
    }
.end annotation


# static fields
.field public static final EMAIL_KEYS:[Ljava/lang/String;

.field public static final EMAIL_TYPE_KEYS:[Ljava/lang/String;

.field public static final NOTE_KEY:Ljava/lang/String; = "NOTE_KEY"

.field public static final PHONE_KEYS:[Ljava/lang/String;

.field public static final PHONE_TYPE_KEYS:[Ljava/lang/String;

.field public static final URL_KEY:Ljava/lang/String; = "URL_KEY"


# direct methods
.method static constructor <clinit>()V
    .locals 3

    const-string v0, "secondary_phone"

    const-string v1, "tertiary_phone"

    const-string v2, "phone"

    .line 96
    filled-new-array {v2, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/android/camera/qrcode/Contents;->PHONE_KEYS:[Ljava/lang/String;

    const-string v0, "secondary_phone_type"

    const-string v1, "tertiary_phone_type"

    const-string v2, "phone_type"

    .line 102
    filled-new-array {v2, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/android/camera/qrcode/Contents;->PHONE_TYPE_KEYS:[Ljava/lang/String;

    const-string v0, "secondary_email"

    const-string v1, "tertiary_email"

    const-string v2, "email"

    .line 108
    filled-new-array {v2, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/android/camera/qrcode/Contents;->EMAIL_KEYS:[Ljava/lang/String;

    const-string v0, "secondary_email_type"

    const-string v1, "tertiary_email_type"

    const-string v2, "email_type"

    .line 114
    filled-new-array {v2, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/android/camera/qrcode/Contents;->EMAIL_TYPE_KEYS:[Ljava/lang/String;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 28
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
