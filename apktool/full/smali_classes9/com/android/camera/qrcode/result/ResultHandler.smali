.class public abstract Lcom/android/camera/qrcode/result/ResultHandler;
.super Ljava/lang/Object;
.source "ResultHandler.java"


# static fields
.field private static final ADDRESS_TYPE_STRINGS:[Ljava/lang/String;

.field private static final ADDRESS_TYPE_VALUES:[I

.field private static final EMAIL_TYPE_STRINGS:[Ljava/lang/String;

.field private static final EMAIL_TYPE_VALUES:[I

.field private static final MAX_BARCODE_FILENAME_LENGTH:I = 0x18

.field public static final MAX_BUTTON_COUNT:I = 0x6

.field private static final NOT_ALPHANUMERIC:Ljava/util/regex/Pattern;

.field private static final NO_TYPE:I = -0x1

.field private static final PHONE_TYPE_STRINGS:[Ljava/lang/String;

.field private static final PHONE_TYPE_VALUES:[I

.field private static final TAG:Ljava/lang/String; = "ResultHandler"

.field private static final USE_VCARD_KEY:Ljava/lang/String; = "USE_VCARD"


# instance fields
.field public final activity:Landroid/app/Activity;

.field private final customProductSearch:Ljava/lang/String;

.field private qrCodeEncoder:Lcom/android/camera/qrcode/encode/QRCodeEncoder;

.field private final rawResult:Lcom/google/zxing/Result;

.field private final result:Lcom/google/zxing/client/result/ParsedResult;


# direct methods
.method static constructor <clinit>()V
    .locals 9

    const-string v0, "mobile"

    const-string v1, "home"

    const-string v2, "work"

    .line 80
    filled-new-array {v1, v2, v0}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/android/camera/qrcode/result/ResultHandler;->EMAIL_TYPE_STRINGS:[Ljava/lang/String;

    const-string v3, "home"

    const-string v4, "work"

    const-string v5, "mobile"

    const-string v6, "fax"

    const-string v7, "pager"

    const-string v8, "main"

    .line 81
    filled-new-array/range {v3 .. v8}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/android/camera/qrcode/result/ResultHandler;->PHONE_TYPE_STRINGS:[Ljava/lang/String;

    .line 82
    filled-new-array {v1, v2}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/android/camera/qrcode/result/ResultHandler;->ADDRESS_TYPE_STRINGS:[Ljava/lang/String;

    const/4 v0, 0x4

    const/4 v1, 0x1

    const/4 v2, 0x2

    .line 83
    filled-new-array {v1, v2, v0}, [I

    move-result-object v0

    sput-object v0, Lcom/android/camera/qrcode/result/ResultHandler;->EMAIL_TYPE_VALUES:[I

    const/4 v0, 0x6

    new-array v0, v0, [I

    .line 88
    fill-array-data v0, :array_0

    sput-object v0, Lcom/android/camera/qrcode/result/ResultHandler;->PHONE_TYPE_VALUES:[I

    .line 96
    filled-new-array {v1, v2}, [I

    move-result-object v0

    sput-object v0, Lcom/android/camera/qrcode/result/ResultHandler;->ADDRESS_TYPE_VALUES:[I

    const-string v0, "[^A-Za-z0-9]"

    .line 104
    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/android/camera/qrcode/result/ResultHandler;->NOT_ALPHANUMERIC:Ljava/util/regex/Pattern;

    return-void

    :array_0
    .array-data 4
        0x1
        0x3
        0x2
        0x4
        0x6
        0xc
    .end array-data
.end method

.method constructor <init>(Landroid/app/Activity;Lcom/google/zxing/client/result/ParsedResult;)V
    .locals 1

    const/4 v0, 0x0

    .line 113
    invoke-direct {p0, p1, p2, v0}, Lcom/android/camera/qrcode/result/ResultHandler;-><init>(Landroid/app/Activity;Lcom/google/zxing/client/result/ParsedResult;Lcom/google/zxing/Result;)V

    return-void
.end method

.method constructor <init>(Landroid/app/Activity;Lcom/google/zxing/client/result/ParsedResult;Lcom/google/zxing/Result;)V
    .locals 0

    .line 116
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 117
    iput-object p2, p0, Lcom/android/camera/qrcode/result/ResultHandler;->result:Lcom/google/zxing/client/result/ParsedResult;

    .line 118
    iput-object p1, p0, Lcom/android/camera/qrcode/result/ResultHandler;->activity:Landroid/app/Activity;

    .line 119
    iput-object p3, p0, Lcom/android/camera/qrcode/result/ResultHandler;->rawResult:Lcom/google/zxing/Result;

    .line 120
    invoke-direct {p0}, Lcom/android/camera/qrcode/result/ResultHandler;->parseCustomSearchURL()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/android/camera/qrcode/result/ResultHandler;->customProductSearch:Ljava/lang/String;

    return-void
.end method

.method private static buildEncodeIntent(Ljava/lang/String;)Landroid/content/Intent;
    .locals 2

    .line 443
    new-instance v0, Landroid/content/Intent;

    const-string v1, "com.google.zxing.client.android.ENCODE"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v1, "com.google.zxing.client.android"

    .line 444
    invoke-virtual {v0, v1}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    const/high16 v1, 0x80000

    .line 445
    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    const-string v1, "ENCODE_TYPE"

    .line 446
    invoke-virtual {v0, v1, p0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 447
    sget-object p0, Lcom/google/zxing/BarcodeFormat;->QR_CODE:Lcom/google/zxing/BarcodeFormat;

    invoke-virtual {p0}, Ljava/lang/Enum;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v1, "ENCODE_FORMAT"

    invoke-virtual {v0, v1, p0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    return-object v0
.end method

.method private static doToContractType(Ljava/lang/String;[Ljava/lang/String;[I)I
    .locals 4

    const/4 v0, -0x1

    if-nez p0, :cond_0

    return v0

    :cond_0
    const/4 v1, 0x0

    .line 467
    :goto_0
    array-length v2, p1

    if-ge v1, v2, :cond_3

    .line 468
    aget-object v2, p1, v1

    .line 469
    invoke-virtual {p0, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_2

    sget-object v3, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;

    invoke-virtual {v2, v3}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_1

    goto :goto_1

    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 470
    :cond_2
    :goto_1
    aget p0, p2, v1

    return p0

    :cond_3
    return v0
.end method

.method static formatPhone(Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 686
    invoke-static {p0}, Landroid/telephony/PhoneNumberUtils;->formatNumber(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private parseCustomSearchURL()Ljava/lang/String;
    .locals 0

    .line 0
    const/4 p0, 0x0

    return-object p0
.end method

.method private static putExtra(Landroid/content/Intent;Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    if-eqz p2, :cond_0

    .line 646
    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    .line 647
    invoke-virtual {p0, p1, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    :cond_0
    return-void
.end method

.method private sendMMSFromUri(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    .line 533
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.SENDTO"

    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    invoke-direct {v0, v1, p1}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    const-string p1, "subject"

    if-eqz p2, :cond_1

    .line 535
    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    .line 538
    :cond_0
    invoke-static {v0, p1, p2}, Lcom/android/camera/qrcode/result/ResultHandler;->putExtra(Landroid/content/Intent;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_1

    .line 536
    :cond_1
    :goto_0
    iget-object p2, p0, Lcom/android/camera/qrcode/result/ResultHandler;->activity:Landroid/app/Activity;

    const v1, 0x7f120273

    invoke-virtual {p2, v1}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object p2

    invoke-static {v0, p1, p2}, Lcom/android/camera/qrcode/result/ResultHandler;->putExtra(Landroid/content/Intent;Ljava/lang/String;Ljava/lang/String;)V

    :goto_1
    const-string p1, "sms_body"

    .line 540
    invoke-static {v0, p1, p3}, Lcom/android/camera/qrcode/result/ResultHandler;->putExtra(Landroid/content/Intent;Ljava/lang/String;Ljava/lang/String;)V

    const-string p1, "compose_mode"

    const/4 p2, 0x1

    .line 541
    invoke-virtual {v0, p1, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 542
    invoke-virtual {p0, v0}, Lcom/android/camera/qrcode/result/ResultHandler;->launchIntent(Landroid/content/Intent;)V

    return-void
.end method

.method private sendSMSFromUri(Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    .line 521
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.SENDTO"

    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    invoke-direct {v0, v1, p1}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    const-string p1, "sms_body"

    .line 522
    invoke-static {v0, p1, p2}, Lcom/android/camera/qrcode/result/ResultHandler;->putExtra(Landroid/content/Intent;Ljava/lang/String;Ljava/lang/String;)V

    const-string p1, "compose_mode"

    const/4 p2, 0x1

    .line 524
    invoke-virtual {v0, p1, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 525
    invoke-virtual {p0, v0}, Lcom/android/camera/qrcode/result/ResultHandler;->launchIntent(Landroid/content/Intent;)V

    return-void
.end method

.method private static toAddressContractType(Ljava/lang/String;)I
    .locals 2

    .line 460
    sget-object v0, Lcom/android/camera/qrcode/result/ResultHandler;->ADDRESS_TYPE_STRINGS:[Ljava/lang/String;

    sget-object v1, Lcom/android/camera/qrcode/result/ResultHandler;->ADDRESS_TYPE_VALUES:[I

    invoke-static {p0, v0, v1}, Lcom/android/camera/qrcode/result/ResultHandler;->doToContractType(Ljava/lang/String;[Ljava/lang/String;[I)I

    move-result p0

    return p0
.end method

.method private static toEmailContractType(Ljava/lang/String;)I
    .locals 2

    .line 452
    sget-object v0, Lcom/android/camera/qrcode/result/ResultHandler;->EMAIL_TYPE_STRINGS:[Ljava/lang/String;

    sget-object v1, Lcom/android/camera/qrcode/result/ResultHandler;->EMAIL_TYPE_VALUES:[I

    invoke-static {p0, v0, v1}, Lcom/android/camera/qrcode/result/ResultHandler;->doToContractType(Ljava/lang/String;[Ljava/lang/String;[I)I

    move-result p0

    return p0
.end method

.method private static toPhoneContractType(Ljava/lang/String;)I
    .locals 2

    .line 456
    sget-object v0, Lcom/android/camera/qrcode/result/ResultHandler;->PHONE_TYPE_STRINGS:[Ljava/lang/String;

    sget-object v1, Lcom/android/camera/qrcode/result/ResultHandler;->PHONE_TYPE_VALUES:[I

    invoke-static {p0, v0, v1}, Lcom/android/camera/qrcode/result/ResultHandler;->doToContractType(Ljava/lang/String;[Ljava/lang/String;[I)I

    move-result p0

    return p0
.end method


# virtual methods
.method final addContact([Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)V
    .locals 17

    move-object/from16 v0, p1

    move-object/from16 v1, p2

    move-object/from16 v2, p4

    move-object/from16 v3, p5

    move-object/from16 v4, p6

    move-object/from16 v5, p7

    move-object/from16 v6, p8

    move-object/from16 v7, p9

    move-object/from16 v8, p14

    move-object/from16 v9, p15

    move-object/from16 v10, p16

    .line 232
    new-instance v11, Landroid/content/Intent;

    const-string v12, "android.intent.action.INSERT_OR_EDIT"

    sget-object v13, Landroid/provider/ContactsContract$Contacts;->CONTENT_URI:Landroid/net/Uri;

    invoke-direct {v11, v12, v13}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    const-string v12, "vnd.android.cursor.item/contact"

    .line 233
    invoke-virtual {v11, v12}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    const/4 v12, 0x0

    if-eqz v0, :cond_0

    .line 234
    array-length v13, v0

    if-lez v13, :cond_0

    aget-object v0, v0, v12

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    const-string v13, "name"

    invoke-static {v11, v13, v0}, Lcom/android/camera/qrcode/result/ResultHandler;->putExtra(Landroid/content/Intent;Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "phonetic_name"

    move-object/from16 v13, p3

    .line 236
    invoke-static {v11, v0, v13}, Lcom/android/camera/qrcode/result/ResultHandler;->putExtra(Landroid/content/Intent;Ljava/lang/String;Ljava/lang/String;)V

    if-eqz v2, :cond_2

    .line 239
    array-length v0, v2

    sget-object v13, Lcom/android/camera/qrcode/Contents;->PHONE_KEYS:[Ljava/lang/String;

    array-length v13, v13

    invoke-static {v0, v13}, Ljava/lang/Math;->min(II)I

    move-result v0

    move v13, v12

    :goto_1
    if-ge v13, v0, :cond_2

    .line 241
    sget-object v14, Lcom/android/camera/qrcode/Contents;->PHONE_KEYS:[Ljava/lang/String;

    aget-object v14, v14, v13

    aget-object v15, v2, v13

    invoke-static {v11, v14, v15}, Lcom/android/camera/qrcode/result/ResultHandler;->putExtra(Landroid/content/Intent;Ljava/lang/String;Ljava/lang/String;)V

    if-eqz v3, :cond_1

    .line 242
    array-length v14, v3

    if-ge v13, v14, :cond_1

    .line 243
    aget-object v14, v3, v13

    invoke-static {v14}, Lcom/android/camera/qrcode/result/ResultHandler;->toPhoneContractType(Ljava/lang/String;)I

    move-result v14

    if-ltz v14, :cond_1

    .line 245
    sget-object v15, Lcom/android/camera/qrcode/Contents;->PHONE_TYPE_KEYS:[Ljava/lang/String;

    aget-object v15, v15, v13

    invoke-virtual {v11, v15, v14}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    :cond_1
    add-int/lit8 v13, v13, 0x1

    goto :goto_1

    :cond_2
    if-eqz v4, :cond_4

    .line 252
    array-length v0, v4

    sget-object v2, Lcom/android/camera/qrcode/Contents;->EMAIL_KEYS:[Ljava/lang/String;

    array-length v2, v2

    invoke-static {v0, v2}, Ljava/lang/Math;->min(II)I

    move-result v0

    move v2, v12

    :goto_2
    if-ge v2, v0, :cond_4

    .line 254
    sget-object v3, Lcom/android/camera/qrcode/Contents;->EMAIL_KEYS:[Ljava/lang/String;

    aget-object v3, v3, v2

    aget-object v13, v4, v2

    invoke-static {v11, v3, v13}, Lcom/android/camera/qrcode/result/ResultHandler;->putExtra(Landroid/content/Intent;Ljava/lang/String;Ljava/lang/String;)V

    if-eqz v5, :cond_3

    .line 255
    array-length v3, v5

    if-ge v2, v3, :cond_3

    .line 256
    aget-object v3, v5, v2

    invoke-static {v3}, Lcom/android/camera/qrcode/result/ResultHandler;->toEmailContractType(Ljava/lang/String;)I

    move-result v3

    if-ltz v3, :cond_3

    .line 258
    sget-object v13, Lcom/android/camera/qrcode/Contents;->EMAIL_TYPE_KEYS:[Ljava/lang/String;

    aget-object v13, v13, v2

    invoke-virtual {v11, v13, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    :cond_3
    add-int/lit8 v2, v2, 0x1

    goto :goto_2

    .line 264
    :cond_4
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    const/4 v2, 0x2

    const-string v3, "data1"

    const-string v4, "mimetype"

    if-eqz v8, :cond_6

    .line 266
    array-length v5, v8

    move v13, v12

    :goto_3
    if-ge v13, v5, :cond_6

    aget-object v14, v8, v13

    if-eqz v14, :cond_5

    .line 267
    invoke-virtual {v14}, Ljava/lang/String;->isEmpty()Z

    move-result v15

    if-nez v15, :cond_5

    .line 268
    new-instance v5, Landroid/content/ContentValues;

    invoke-direct {v5, v2}, Landroid/content/ContentValues;-><init>(I)V

    const-string v8, "vnd.android.cursor.item/website"

    .line 269
    invoke-virtual {v5, v4, v8}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 270
    invoke-virtual {v5, v3, v14}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 271
    invoke-virtual {v0, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_4

    :cond_5
    add-int/lit8 v13, v13, 0x1

    goto :goto_3

    :cond_6
    :goto_4
    const-string v5, "data2"

    const/4 v8, 0x3

    if-eqz v9, :cond_7

    .line 278
    new-instance v13, Landroid/content/ContentValues;

    invoke-direct {v13, v8}, Landroid/content/ContentValues;-><init>(I)V

    const-string v14, "vnd.android.cursor.item/contact_event"

    .line 279
    invoke-virtual {v13, v4, v14}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 280
    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v14

    invoke-virtual {v13, v5, v14}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 281
    invoke-virtual {v13, v3, v9}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 282
    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_7
    const/4 v9, 0x1

    if-eqz v1, :cond_9

    .line 286
    array-length v13, v1

    move v14, v12

    :goto_5
    if-ge v14, v13, :cond_9

    aget-object v15, v1, v14

    if-eqz v15, :cond_8

    .line 287
    invoke-virtual {v15}, Ljava/lang/String;->isEmpty()Z

    move-result v16

    if-nez v16, :cond_8

    .line 288
    new-instance v1, Landroid/content/ContentValues;

    invoke-direct {v1, v8}, Landroid/content/ContentValues;-><init>(I)V

    const-string v8, "vnd.android.cursor.item/nickname"

    .line 289
    invoke-virtual {v1, v4, v8}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 291
    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    .line 290
    invoke-virtual {v1, v5, v4}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 292
    invoke-virtual {v1, v3, v15}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 293
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_6

    :cond_8
    add-int/lit8 v14, v14, 0x1

    goto :goto_5

    .line 299
    :cond_9
    :goto_6
    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_a

    const-string v1, "data"

    .line 300
    invoke-virtual {v11, v1, v0}, Landroid/content/Intent;->putParcelableArrayListExtra(Ljava/lang/String;Ljava/util/ArrayList;)Landroid/content/Intent;

    .line 303
    :cond_a
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const/16 v1, 0xa

    if-eqz v6, :cond_b

    .line 305
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_b
    if-eqz v10, :cond_c

    .line 307
    array-length v3, v10

    if-lt v3, v2, :cond_c

    .line 308
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    aget-object v1, v10, v12

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v1, 0x2c

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    aget-object v1, v10, v9

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 311
    :cond_c
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v1

    if-lez v1, :cond_d

    const-string v1, "notes"

    .line 313
    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->substring(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v11, v1, v0}, Lcom/android/camera/qrcode/result/ResultHandler;->putExtra(Landroid/content/Intent;Ljava/lang/String;Ljava/lang/String;)V

    :cond_d
    const-string v0, "im_handle"

    if-eqz v7, :cond_e

    const-string v1, "xmpp:"

    .line 316
    invoke-virtual {v7, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_e

    const-string v1, "im_protocol"

    const/4 v2, 0x7

    .line 317
    invoke-virtual {v11, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    const/4 v1, 0x5

    .line 318
    invoke-virtual {v7, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v11, v0, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    goto :goto_7

    .line 320
    :cond_e
    invoke-static {v11, v0, v7}, Lcom/android/camera/qrcode/result/ResultHandler;->putExtra(Landroid/content/Intent;Ljava/lang/String;Ljava/lang/String;)V

    :goto_7
    const-string v0, "postal"

    move-object/from16 v1, p10

    .line 323
    invoke-static {v11, v0, v1}, Lcom/android/camera/qrcode/result/ResultHandler;->putExtra(Landroid/content/Intent;Ljava/lang/String;Ljava/lang/String;)V

    if-eqz p11, :cond_f

    .line 325
    invoke-static/range {p11 .. p11}, Lcom/android/camera/qrcode/result/ResultHandler;->toAddressContractType(Ljava/lang/String;)I

    move-result v0

    if-ltz v0, :cond_f

    const-string v1, "postal_type"

    .line 327
    invoke-virtual {v11, v1, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    :cond_f
    const-string v0, "company"

    move-object/from16 v1, p12

    .line 330
    invoke-static {v11, v0, v1}, Lcom/android/camera/qrcode/result/ResultHandler;->putExtra(Landroid/content/Intent;Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "job_title"

    move-object/from16 v1, p13

    .line 331
    invoke-static {v11, v0, v1}, Lcom/android/camera/qrcode/result/ResultHandler;->putExtra(Landroid/content/Intent;Ljava/lang/String;Ljava/lang/String;)V

    move-object/from16 v0, p0

    .line 332
    invoke-virtual {v0, v11}, Lcom/android/camera/qrcode/result/ResultHandler;->launchIntent(Landroid/content/Intent;)V

    return-void
.end method

.method final addPhoneOnlyContact([Ljava/lang/String;[Ljava/lang/String;)V
    .locals 17

    move-object/from16 v0, p0

    move-object/from16 v4, p1

    move-object/from16 v5, p2

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    .line 206
    invoke-virtual/range {v0 .. v16}, Lcom/android/camera/qrcode/result/ResultHandler;->addContact([Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)V

    return-void
.end method

.method public areContentsSecure()Z
    .locals 0

    .line 0
    const/4 p0, 0x0

    return p0
.end method

.method public copyText(Ljava/lang/String;)V
    .locals 3

    .line 481
    sget-object v0, Lcom/android/camera/qrcode/result/ResultHandler;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "copyText text: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 482
    iget-object p0, p0, Lcom/android/camera/qrcode/result/ResultHandler;->activity:Landroid/app/Activity;

    const-string v0, "clipboard"

    invoke-virtual {p0, v0}, Landroid/app/Activity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/content/ClipboardManager;

    const-string v0, "QRcode"

    .line 483
    invoke-static {v0, p1}, Landroid/content/ClipData;->newPlainText(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Landroid/content/ClipData;

    move-result-object p1

    .line 484
    invoke-virtual {p0, p1}, Landroid/content/ClipboardManager;->setPrimaryClip(Landroid/content/ClipData;)V

    return-void
.end method

.method public final dialPhone(Ljava/lang/String;)V
    .locals 3

    .line 546
    new-instance v0, Landroid/content/Intent;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "tel:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    const-string v1, "android.intent.action.DIAL"

    invoke-direct {v0, v1, p1}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    invoke-virtual {p0, v0}, Lcom/android/camera/qrcode/result/ResultHandler;->launchIntent(Landroid/content/Intent;)V

    return-void
.end method

.method final dialPhoneFromUri(Ljava/lang/String;)V
    .locals 2

    .line 550
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.DIAL"

    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    invoke-direct {v0, v1, p1}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    invoke-virtual {p0, v0}, Lcom/android/camera/qrcode/result/ResultHandler;->launchIntent(Landroid/content/Intent;)V

    return-void
.end method

.method final getActivity()Landroid/app/Activity;
    .locals 0

    .line 132
    iget-object p0, p0, Lcom/android/camera/qrcode/result/ResultHandler;->activity:Landroid/app/Activity;

    return-object p0
.end method

.method public abstract getButtonCount()I
.end method

.method public abstract getButtonImages()[I
.end method

.method public abstract getButtonText(I)I
.end method

.method public getDefaultButtonID()Ljava/lang/Integer;
    .locals 0

    .line 0
    const/4 p0, 0x0

    return-object p0
.end method

.method final getDirections(DD)V
    .locals 3

    .line 567
    new-instance v0, Landroid/content/Intent;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "http://maps.google."

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/android/camera/qrcode/result/ResultHandler;->activity:Landroid/app/Activity;

    .line 568
    invoke-static {v2}, Lcom/android/camera/qrcode/LocaleManager;->getCountryTLD(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "/maps?f=d&daddr="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1, p2}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    const/16 p1, 0x2c

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p3, p4}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 567
    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    const-string p2, "android.intent.action.VIEW"

    invoke-direct {v0, p2, p1}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    invoke-virtual {p0, v0}, Lcom/android/camera/qrcode/result/ResultHandler;->launchIntent(Landroid/content/Intent;)V

    return-void
.end method

.method public getDisplayContents()Ljava/lang/CharSequence;
    .locals 2

    .line 185
    iget-object p0, p0, Lcom/android/camera/qrcode/result/ResultHandler;->result:Lcom/google/zxing/client/result/ParsedResult;

    invoke-virtual {p0}, Lcom/google/zxing/client/result/ParsedResult;->getDisplayResult()Ljava/lang/String;

    move-result-object p0

    const-string v0, "\r"

    const-string v1, ""

    .line 186
    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public abstract getDisplayTitle()I
.end method

.method public final getResult()Lcom/google/zxing/client/result/ParsedResult;
    .locals 0

    .line 124
    iget-object p0, p0, Lcom/android/camera/qrcode/result/ResultHandler;->result:Lcom/google/zxing/client/result/ParsedResult;

    return-object p0
.end method

.method public final getType()Lcom/google/zxing/client/result/ParsedResultType;
    .locals 0

    .line 202
    iget-object p0, p0, Lcom/android/camera/qrcode/result/ResultHandler;->result:Lcom/google/zxing/client/result/ParsedResult;

    invoke-virtual {p0}, Lcom/google/zxing/client/result/ParsedResult;->getType()Lcom/google/zxing/client/result/ParsedResultType;

    move-result-object p0

    return-object p0
.end method

.method public abstract handleButtonPress(I)V
.end method

.method final hasCustomProductSearch()Z
    .locals 0

    .line 128
    iget-object p0, p0, Lcom/android/camera/qrcode/result/ResultHandler;->customProductSearch:Ljava/lang/String;

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method final launchIntent(Landroid/content/Intent;)V
    .locals 1

    .line 635
    :try_start_0
    invoke-virtual {p0, p1}, Lcom/android/camera/qrcode/result/ResultHandler;->rawLaunchIntent(Landroid/content/Intent;)V
    :try_end_0
    .catch Landroid/content/ActivityNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 637
    :catch_0
    new-instance p1, Landroid/app/AlertDialog$Builder;

    iget-object p0, p0, Lcom/android/camera/qrcode/result/ResultHandler;->activity:Landroid/app/Activity;

    invoke-direct {p1, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const p0, 0x7f120057

    .line 638
    invoke-virtual {p1, p0}, Landroid/app/AlertDialog$Builder;->setTitle(I)Landroid/app/AlertDialog$Builder;

    const p0, 0x7f120276

    .line 639
    invoke-virtual {p1, p0}, Landroid/app/AlertDialog$Builder;->setMessage(I)Landroid/app/AlertDialog$Builder;

    const p0, 0x7f12015f

    const/4 v0, 0x0

    .line 640
    invoke-virtual {p1, p0, v0}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 641
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    :goto_0
    return-void
.end method

.method final openMap(Ljava/lang/String;)V
    .locals 2

    .line 554
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.VIEW"

    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    invoke-direct {v0, v1, p1}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    invoke-virtual {p0, v0}, Lcom/android/camera/qrcode/result/ResultHandler;->launchIntent(Landroid/content/Intent;)V

    return-void
.end method

.method final openURL(Ljava/lang/String;)V
    .locals 2

    const-string v0, "HTTP://"

    .line 587
    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 588
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "http"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v1, 0x4

    invoke-virtual {p1, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    :cond_0
    const-string v0, "HTTPS://"

    .line 589
    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 590
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "https"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v1, 0x5

    invoke-virtual {p1, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 592
    :cond_1
    :goto_0
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.VIEW"

    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    invoke-direct {v0, v1, p1}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    .line 594
    :try_start_0
    invoke-virtual {p0, v0}, Lcom/android/camera/qrcode/result/ResultHandler;->launchIntent(Landroid/content/Intent;)V
    :try_end_0
    .catch Landroid/content/ActivityNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    .line 596
    :catch_0
    sget-object p0, Lcom/android/camera/qrcode/result/ResultHandler;->TAG:Ljava/lang/String;

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Nothing available to handle "

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :goto_1
    return-void
.end method

.method final rawLaunchIntent(Landroid/content/Intent;)V
    .locals 1

    if-eqz p1, :cond_0

    const/high16 v0, 0x80000

    .line 625
    invoke-virtual {p1, v0}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 626
    iget-object p0, p0, Lcom/android/camera/qrcode/result/ResultHandler;->activity:Landroid/app/Activity;

    invoke-virtual {p0, p1}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V

    :cond_0
    return-void
.end method

.method final sendEmail([Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 3

    .line 496
    new-instance v0, Landroid/content/Intent;

    const-string v1, "mailto:"

    invoke-static {v1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    const-string v2, "android.intent.action.SEND"

    invoke-direct {v0, v2, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    if-eqz p1, :cond_0

    .line 497
    array-length v1, p1

    if-eqz v1, :cond_0

    const-string v1, "android.intent.extra.EMAIL"

    .line 498
    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;[Ljava/lang/String;)Landroid/content/Intent;

    :cond_0
    if-eqz p2, :cond_1

    .line 500
    array-length p1, p2

    if-eqz p1, :cond_1

    const-string p1, "android.intent.extra.CC"

    .line 501
    invoke-virtual {v0, p1, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;[Ljava/lang/String;)Landroid/content/Intent;

    :cond_1
    if-eqz p3, :cond_2

    .line 503
    array-length p1, p3

    if-eqz p1, :cond_2

    const-string p1, "android.intent.extra.BCC"

    .line 504
    invoke-virtual {v0, p1, p3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;[Ljava/lang/String;)Landroid/content/Intent;

    :cond_2
    const-string p1, "android.intent.extra.SUBJECT"

    .line 506
    invoke-static {v0, p1, p4}, Lcom/android/camera/qrcode/result/ResultHandler;->putExtra(Landroid/content/Intent;Ljava/lang/String;Ljava/lang/String;)V

    const-string p1, "android.intent.extra.TEXT"

    .line 507
    invoke-static {v0, p1, p5}, Lcom/android/camera/qrcode/result/ResultHandler;->putExtra(Landroid/content/Intent;Ljava/lang/String;Ljava/lang/String;)V

    const-string p1, "text/plain"

    .line 508
    invoke-virtual {v0, p1}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    .line 509
    invoke-virtual {p0, v0}, Lcom/android/camera/qrcode/result/ResultHandler;->launchIntent(Landroid/content/Intent;)V

    return-void
.end method

.method public final sendSMS(Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    .line 517
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "smsto:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1, p2}, Lcom/android/camera/qrcode/result/ResultHandler;->sendSMSFromUri(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public setClipboard(Ljava/lang/CharSequence;)V
    .locals 0

    .line 477
    iget-object p0, p0, Lcom/android/camera/qrcode/result/ResultHandler;->activity:Landroid/app/Activity;

    invoke-virtual {p0}, Landroid/app/Activity;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    invoke-static {p1, p0}, Lcom/android/camera/qrcode/clipboard/ClipboardInterface;->copyText(Ljava/lang/CharSequence;Landroid/content/Context;)V

    return-void
.end method

.method final shareContact([Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)V
    .locals 13

    move-object v1, p0

    move-object v0, p1

    move-object/from16 v2, p4

    move-object/from16 v3, p5

    move-object/from16 v4, p6

    move-object/from16 v5, p7

    const-string v6, "Could not encode barcode"

    .line 352
    new-instance v7, Landroid/os/Bundle;

    invoke-direct {v7}, Landroid/os/Bundle;-><init>()V

    const/4 v8, 0x0

    const/4 v9, 0x0

    if-eqz v0, :cond_0

    .line 353
    array-length v10, v0

    if-lez v10, :cond_0

    aget-object v0, v0, v8

    goto :goto_0

    :cond_0
    move-object v0, v9

    :goto_0
    const-string v10, "name"

    invoke-virtual {v7, v10, v0}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "phonetic_name"

    move-object/from16 v10, p3

    .line 354
    invoke-virtual {v7, v0, v10}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    if-eqz v2, :cond_2

    .line 357
    array-length v0, v2

    sget-object v10, Lcom/android/camera/qrcode/Contents;->PHONE_KEYS:[Ljava/lang/String;

    array-length v10, v10

    invoke-static {v0, v10}, Ljava/lang/Math;->min(II)I

    move-result v0

    move v10, v8

    :goto_1
    if-ge v10, v0, :cond_2

    .line 359
    sget-object v11, Lcom/android/camera/qrcode/Contents;->PHONE_KEYS:[Ljava/lang/String;

    aget-object v11, v11, v10

    aget-object v12, v2, v10

    invoke-virtual {v7, v11, v12}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    if-eqz v3, :cond_1

    .line 361
    array-length v11, v3

    if-ge v10, v11, :cond_1

    .line 362
    aget-object v11, v3, v10

    invoke-static {v11}, Lcom/android/camera/qrcode/result/ResultHandler;->toPhoneContractType(Ljava/lang/String;)I

    move-result v11

    if-ltz v11, :cond_1

    .line 364
    sget-object v12, Lcom/android/camera/qrcode/Contents;->PHONE_TYPE_KEYS:[Ljava/lang/String;

    aget-object v12, v12, v10

    invoke-virtual {v7, v12, v11}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    :cond_1
    add-int/lit8 v10, v10, 0x1

    goto :goto_1

    :cond_2
    if-eqz v4, :cond_4

    .line 371
    array-length v0, v4

    sget-object v2, Lcom/android/camera/qrcode/Contents;->EMAIL_KEYS:[Ljava/lang/String;

    array-length v2, v2

    invoke-static {v0, v2}, Ljava/lang/Math;->min(II)I

    move-result v0

    :goto_2
    if-ge v8, v0, :cond_4

    .line 373
    sget-object v2, Lcom/android/camera/qrcode/Contents;->EMAIL_KEYS:[Ljava/lang/String;

    aget-object v2, v2, v8

    aget-object v3, v4, v8

    invoke-virtual {v7, v2, v3}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    if-eqz v5, :cond_3

    .line 375
    array-length v2, v5

    if-ge v8, v2, :cond_3

    .line 376
    aget-object v2, v5, v8

    invoke-static {v2}, Lcom/android/camera/qrcode/result/ResultHandler;->toEmailContractType(Ljava/lang/String;)I

    move-result v2

    if-ltz v2, :cond_3

    .line 378
    sget-object v3, Lcom/android/camera/qrcode/Contents;->EMAIL_TYPE_KEYS:[Ljava/lang/String;

    aget-object v3, v3, v8

    invoke-virtual {v7, v3, v2}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    :cond_3
    add-int/lit8 v8, v8, 0x1

    goto :goto_2

    :cond_4
    const-string v0, "company"

    move-object/from16 v2, p12

    .line 385
    invoke-virtual {v7, v0, v2}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "job_title"

    move-object/from16 v2, p13

    .line 386
    invoke-virtual {v7, v0, v2}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "CONTACT_TYPE"

    .line 388
    invoke-static {v0}, Lcom/android/camera/qrcode/result/ResultHandler;->buildEncodeIntent(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    const-string v2, "ENCODE_DATA"

    .line 389
    invoke-virtual {v0, v2, v7}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Bundle;)Landroid/content/Intent;

    .line 392
    :try_start_0
    new-instance v2, Lcom/android/camera/qrcode/encode/QRCodeEncoder;

    iget-object v3, v1, Lcom/android/camera/qrcode/result/ResultHandler;->activity:Landroid/app/Activity;

    const/16 v4, 0x3c

    const/4 v5, 0x1

    invoke-direct {v2, v3, v0, v4, v5}, Lcom/android/camera/qrcode/encode/QRCodeEncoder;-><init>(Landroid/content/Context;Landroid/content/Intent;IZ)V

    iput-object v2, v1, Lcom/android/camera/qrcode/result/ResultHandler;->qrCodeEncoder:Lcom/android/camera/qrcode/encode/QRCodeEncoder;

    .line 393
    invoke-virtual {v2}, Lcom/android/camera/qrcode/encode/QRCodeEncoder;->encodeAsVcard()Landroid/net/Uri;

    move-result-object v0

    if-nez v0, :cond_5

    .line 395
    sget-object v0, Lcom/android/camera/qrcode/result/ResultHandler;->TAG:Ljava/lang/String;

    invoke-static {v0, v6}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 396
    iput-object v9, v1, Lcom/android/camera/qrcode/result/ResultHandler;->qrCodeEncoder:Lcom/android/camera/qrcode/encode/QRCodeEncoder;

    return-void

    .line 400
    :cond_5
    new-instance v2, Landroid/content/Intent;

    const-string v3, "android.intent.action.SEND"

    invoke-direct {v2, v3}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v3, "android.intent.extra.TEXT"

    .line 401
    invoke-virtual {p0}, Lcom/android/camera/qrcode/result/ResultHandler;->getDisplayContents()Ljava/lang/CharSequence;

    move-result-object v4

    invoke-interface {v4}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const-string v3, "android.intent.extra.STREAM"

    .line 402
    invoke-virtual {v2, v3, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    const-string v0, "text/x-vcard"

    .line 403
    invoke-virtual {v2, v0}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    const/high16 v0, 0x10000000

    .line 405
    invoke-virtual {v2, v0}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    const/4 v0, 0x3

    .line 406
    invoke-virtual {v2, v0}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 407
    iget-object v0, v1, Lcom/android/camera/qrcode/result/ResultHandler;->activity:Landroid/app/Activity;

    invoke-static {v2, v9}, Landroid/content/Intent;->createChooser(Landroid/content/Intent;Ljava/lang/CharSequence;)Landroid/content/Intent;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_3

    :catch_0
    move-exception v0

    .line 409
    sget-object v2, Lcom/android/camera/qrcode/result/ResultHandler;->TAG:Ljava/lang/String;

    invoke-static {v2, v6, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 410
    iput-object v9, v1, Lcom/android/camera/qrcode/result/ResultHandler;->qrCodeEncoder:Lcom/android/camera/qrcode/encode/QRCodeEncoder;

    :goto_3
    return-void
.end method

.method public shareText(Ljava/lang/String;)V
    .locals 2

    .line 608
    :try_start_0
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.SEND"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v1, "text/plain"

    .line 609
    invoke-virtual {v0, v1}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    const-string v1, "android.intent.extra.TEXT"

    .line 610
    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const/4 p1, 0x0

    .line 611
    invoke-static {v0, p1}, Landroid/content/Intent;->createChooser(Landroid/content/Intent;Ljava/lang/CharSequence;)Landroid/content/Intent;

    move-result-object p1

    .line 612
    iget-object p0, p0, Lcom/android/camera/qrcode/result/ResultHandler;->activity:Landroid/app/Activity;

    invoke-virtual {p0, p1}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-void
.end method

.method final shareWifi()V
    .locals 7

    const-string v0, "Could not encode barcode"

    .line 415
    new-instance v1, Landroid/os/Bundle;

    invoke-direct {v1}, Landroid/os/Bundle;-><init>()V

    const-string v1, "WIFI_TYPE"

    .line 416
    invoke-static {v1}, Lcom/android/camera/qrcode/result/ResultHandler;->buildEncodeIntent(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v1

    .line 417
    invoke-virtual {p0}, Lcom/android/camera/qrcode/result/ResultHandler;->getResult()Lcom/google/zxing/client/result/ParsedResult;

    move-result-object v2

    invoke-virtual {v2}, Lcom/google/zxing/client/result/ParsedResult;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "ENCODE_DATA"

    invoke-virtual {v1, v3, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const/4 v2, 0x0

    .line 421
    :try_start_0
    new-instance v3, Lcom/android/camera/qrcode/encode/QRCodeEncoder;

    iget-object v4, p0, Lcom/android/camera/qrcode/result/ResultHandler;->activity:Landroid/app/Activity;

    const/16 v5, 0x2d0

    const/4 v6, 0x0

    invoke-direct {v3, v4, v1, v5, v6}, Lcom/android/camera/qrcode/encode/QRCodeEncoder;-><init>(Landroid/content/Context;Landroid/content/Intent;IZ)V

    iput-object v3, p0, Lcom/android/camera/qrcode/result/ResultHandler;->qrCodeEncoder:Lcom/android/camera/qrcode/encode/QRCodeEncoder;

    .line 422
    invoke-virtual {v3}, Lcom/android/camera/qrcode/encode/QRCodeEncoder;->encodeAsBitmapUri()Landroid/net/Uri;

    move-result-object v1

    if-nez v1, :cond_0

    .line 424
    sget-object v1, Lcom/android/camera/qrcode/result/ResultHandler;->TAG:Ljava/lang/String;

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 425
    iput-object v2, p0, Lcom/android/camera/qrcode/result/ResultHandler;->qrCodeEncoder:Lcom/android/camera/qrcode/encode/QRCodeEncoder;

    return-void

    .line 428
    :cond_0
    new-instance v3, Landroid/content/Intent;

    const-string v4, "android.intent.action.SEND"

    invoke-direct {v3, v4}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v4, "android.intent.extra.TEXT"

    .line 429
    invoke-virtual {p0}, Lcom/android/camera/qrcode/result/ResultHandler;->getDisplayContents()Ljava/lang/CharSequence;

    move-result-object v5

    invoke-interface {v5}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v4, v5}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const-string v4, "android.intent.extra.STREAM"

    .line 430
    invoke-virtual {v3, v4, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    const-string v1, "image/*"

    .line 431
    invoke-virtual {v3, v1}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    const/high16 v1, 0x80000

    .line 432
    invoke-virtual {v3, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    const/high16 v1, 0x10000000

    .line 433
    invoke-virtual {v3, v1}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    const/4 v1, 0x3

    .line 434
    invoke-virtual {v3, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 435
    iget-object v1, p0, Lcom/android/camera/qrcode/result/ResultHandler;->activity:Landroid/app/Activity;

    invoke-static {v3, v2}, Landroid/content/Intent;->createChooser(Landroid/content/Intent;Ljava/lang/CharSequence;)Landroid/content/Intent;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v1

    .line 437
    sget-object v3, Lcom/android/camera/qrcode/result/ResultHandler;->TAG:Ljava/lang/String;

    invoke-static {v3, v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 438
    iput-object v2, p0, Lcom/android/camera/qrcode/result/ResultHandler;->qrCodeEncoder:Lcom/android/camera/qrcode/encode/QRCodeEncoder;

    :goto_0
    return-void
.end method

.method final webSearch(Ljava/lang/String;)V
    .locals 2

    .line 601
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.WEB_SEARCH"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v1, "query"

    .line 602
    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 603
    invoke-virtual {p0, v0}, Lcom/android/camera/qrcode/result/ResultHandler;->launchIntent(Landroid/content/Intent;)V

    return-void
.end method
