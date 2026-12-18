.class public final Lcom/android/camera/qrcode/result/AddressBookResultHandler;
.super Lcom/android/camera/qrcode/result/ResultHandler;
.source "AddressBookResultHandler.java"


# static fields
.field private static final BUTTON_IMAGES:[I

.field private static final DATE_FORMATS:[Ljava/text/DateFormat;

.field private static final PICK_CONTACT:I = 0x378

.field private static final TAG:Ljava/lang/String; = "AddressBookResultHandler"


# instance fields
.field private buttonCount:I

.field private buttonImageIds:[I

.field private captureUI:Lcom/android/camera/qrcode/QrCaptureUiManager;

.field private final fields:[Z


# direct methods
.method static constructor <clinit>()V
    .locals 6

    .line 52
    new-instance v0, Ljava/text/SimpleDateFormat;

    sget-object v1, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;

    const-string v2, "yyyyMMdd"

    invoke-direct {v0, v2, v1}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    new-instance v2, Ljava/text/SimpleDateFormat;

    const-string v3, "yyyyMMdd\'T\'HHmmss"

    invoke-direct {v2, v3, v1}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    new-instance v3, Ljava/text/SimpleDateFormat;

    const-string v4, "yyyy-MM-dd"

    invoke-direct {v3, v4, v1}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    new-instance v4, Ljava/text/SimpleDateFormat;

    const-string v5, "yyyy-MM-dd\'T\'HH:mm:ss"

    invoke-direct {v4, v5, v1}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    filled-new-array {v0, v2, v3, v4}, [Ljava/text/DateFormat;

    move-result-object v0

    sput-object v0, Lcom/android/camera/qrcode/result/AddressBookResultHandler;->DATE_FORMATS:[Ljava/text/DateFormat;

    .line 60
    array-length v1, v0

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    if-ge v3, v1, :cond_0

    aget-object v4, v0, v3

    .line 61
    invoke-virtual {v4, v2}, Ljava/text/DateFormat;->setLenient(Z)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x6

    new-array v0, v0, [I

    .line 65
    fill-array-data v0, :array_0

    sput-object v0, Lcom/android/camera/qrcode/result/AddressBookResultHandler;->BUTTON_IMAGES:[I

    return-void

    :array_0
    .array-data 4
        0x7f080286
        0x7f080291
        0x7f08028d
        0x7f080298
        0x7f080296
        0x7f08028a
    .end array-data
.end method

.method public constructor <init>(Landroid/app/Activity;Lcom/android/camera/qrcode/QrCaptureUiManager;Lcom/google/zxing/client/result/ParsedResult;)V
    .locals 4

    .line 98
    invoke-direct {p0, p1, p3}, Lcom/android/camera/qrcode/result/ResultHandler;-><init>(Landroid/app/Activity;Lcom/google/zxing/client/result/ParsedResult;)V

    .line 99
    iput-object p2, p0, Lcom/android/camera/qrcode/result/AddressBookResultHandler;->captureUI:Lcom/android/camera/qrcode/QrCaptureUiManager;

    .line 100
    check-cast p3, Lcom/google/zxing/client/result/AddressBookParsedResult;

    .line 101
    invoke-virtual {p3}, Lcom/google/zxing/client/result/AddressBookParsedResult;->getAddresses()[Ljava/lang/String;

    .line 102
    invoke-virtual {p3}, Lcom/google/zxing/client/result/AddressBookParsedResult;->getPhoneNumbers()[Ljava/lang/String;

    move-result-object p1

    .line 103
    invoke-virtual {p3}, Lcom/google/zxing/client/result/AddressBookParsedResult;->getEmails()[Ljava/lang/String;

    move-result-object p2

    const/4 p3, 0x6

    new-array v0, p3, [Z

    .line 105
    iput-object v0, p0, Lcom/android/camera/qrcode/result/AddressBookResultHandler;->fields:[Z

    const/4 v1, 0x0

    const/4 v2, 0x1

    aput-boolean v2, v0, v1

    if-eqz p1, :cond_0

    .line 108
    array-length v3, p1

    if-lez v3, :cond_0

    move v3, v2

    goto :goto_0

    :cond_0
    move v3, v1

    :goto_0
    aput-boolean v3, v0, v2

    if-eqz p2, :cond_1

    .line 109
    array-length p2, p2

    if-lez p2, :cond_1

    move p2, v2

    goto :goto_1

    :cond_1
    move p2, v1

    :goto_1
    const/4 v3, 0x2

    aput-boolean p2, v0, v3

    if-eqz p1, :cond_2

    .line 110
    array-length p1, p1

    if-lez p1, :cond_2

    move p1, v2

    goto :goto_2

    :cond_2
    move p1, v1

    :goto_2
    const/4 p2, 0x3

    aput-boolean p1, v0, p2

    const/4 p1, 0x4

    aput-boolean v2, v0, p1

    const/4 p1, 0x5

    aput-boolean v2, v0, p1

    .line 114
    iput v1, p0, Lcom/android/camera/qrcode/result/AddressBookResultHandler;->buttonCount:I

    move p1, v1

    :goto_3
    if-ge p1, p3, :cond_4

    .line 116
    iget-object p2, p0, Lcom/android/camera/qrcode/result/AddressBookResultHandler;->fields:[Z

    aget-boolean p2, p2, p1

    if-eqz p2, :cond_3

    .line 117
    iget p2, p0, Lcom/android/camera/qrcode/result/AddressBookResultHandler;->buttonCount:I

    add-int/2addr p2, v2

    iput p2, p0, Lcom/android/camera/qrcode/result/AddressBookResultHandler;->buttonCount:I

    :cond_3
    add-int/lit8 p1, p1, 0x1

    goto :goto_3

    .line 121
    :cond_4
    iget p1, p0, Lcom/android/camera/qrcode/result/AddressBookResultHandler;->buttonCount:I

    new-array p1, p1, [I

    iput-object p1, p0, Lcom/android/camera/qrcode/result/AddressBookResultHandler;->buttonImageIds:[I

    move p1, v1

    :goto_4
    if-ge v1, p3, :cond_6

    .line 123
    iget-object p2, p0, Lcom/android/camera/qrcode/result/AddressBookResultHandler;->fields:[Z

    aget-boolean p2, p2, v1

    if-eqz p2, :cond_5

    iget p2, p0, Lcom/android/camera/qrcode/result/AddressBookResultHandler;->buttonCount:I

    if-ge p1, p2, :cond_5

    .line 124
    iget-object p2, p0, Lcom/android/camera/qrcode/result/AddressBookResultHandler;->buttonImageIds:[I

    sget-object v0, Lcom/android/camera/qrcode/result/AddressBookResultHandler;->BUTTON_IMAGES:[I

    aget v0, v0, v1

    aput v0, p2, p1

    add-int/lit8 p1, p1, 0x1

    :cond_5
    add-int/lit8 v1, v1, 0x1

    goto :goto_4

    :cond_6
    return-void
.end method

.method private mapIndexToAction(I)I
    .locals 4

    .line 83
    iget v0, p0, Lcom/android/camera/qrcode/result/AddressBookResultHandler;->buttonCount:I

    const/4 v1, -0x1

    if-ge p1, v0, :cond_2

    const/4 v0, 0x0

    move v2, v1

    :goto_0
    const/4 v3, 0x6

    if-ge v0, v3, :cond_2

    .line 86
    iget-object v3, p0, Lcom/android/camera/qrcode/result/AddressBookResultHandler;->fields:[Z

    aget-boolean v3, v3, v0

    if-eqz v3, :cond_0

    add-int/lit8 v2, v2, 0x1

    :cond_0
    if-ne v2, p1, :cond_1

    return v0

    :cond_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_2
    return v1
.end method

.method private static parseDate(Ljava/lang/String;)J
    .locals 4

    .line 215
    sget-object v0, Lcom/android/camera/qrcode/result/AddressBookResultHandler;->DATE_FORMATS:[Ljava/text/DateFormat;

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_0

    aget-object v3, v0, v2

    .line 217
    :try_start_0
    invoke-virtual {v3, p0}, Ljava/text/DateFormat;->parse(Ljava/lang/String;)Ljava/util/Date;

    move-result-object v3

    invoke-virtual {v3}, Ljava/util/Date;->getTime()J

    move-result-wide v0
    :try_end_0
    .catch Ljava/text/ParseException; {:try_start_0 .. :try_end_0} :catch_0

    return-wide v0

    :catch_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    const-wide/16 v0, -0x1

    return-wide v0
.end method


# virtual methods
.method public getButtonCount()I
    .locals 0

    .line 132
    iget p0, p0, Lcom/android/camera/qrcode/result/AddressBookResultHandler;->buttonCount:I

    return p0
.end method

.method public getButtonImages()[I
    .locals 0

    .line 142
    iget-object p0, p0, Lcom/android/camera/qrcode/result/AddressBookResultHandler;->buttonImageIds:[I

    return-object p0
.end method

.method public getButtonText(I)I
    .locals 1

    .line 137
    sget-object v0, Lcom/android/camera/qrcode/result/AddressBookResultHandler;->BUTTON_IMAGES:[I

    invoke-direct {p0, p1}, Lcom/android/camera/qrcode/result/AddressBookResultHandler;->mapIndexToAction(I)I

    move-result p0

    aget p0, v0, p0

    return p0
.end method

.method public getDisplayContents()Ljava/lang/CharSequence;
    .locals 13

    .line 228
    invoke-virtual {p0}, Lcom/android/camera/qrcode/result/ResultHandler;->getResult()Lcom/google/zxing/client/result/ParsedResult;

    move-result-object v0

    check-cast v0, Lcom/google/zxing/client/result/AddressBookParsedResult;

    .line 229
    new-instance v1, Ljava/lang/StringBuilder;

    const/16 v2, 0x64

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 230
    invoke-virtual {v0}, Lcom/google/zxing/client/result/AddressBookParsedResult;->getNames()[Ljava/lang/String;

    move-result-object v2

    invoke-static {v2, v1}, Lcom/google/zxing/client/result/ParsedResult;->maybeAppend([Ljava/lang/String;Ljava/lang/StringBuilder;)V

    .line 231
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->length()I

    move-result v2

    .line 233
    invoke-virtual {v0}, Lcom/google/zxing/client/result/AddressBookParsedResult;->getPronunciation()Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_0

    .line 234
    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_0

    const-string v4, "\n("

    .line 235
    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 236
    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v3, 0x29

    .line 237
    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :cond_0
    const-string v3, "\n"

    .line 240
    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 241
    invoke-virtual {v0}, Lcom/google/zxing/client/result/AddressBookParsedResult;->getPhoneNumbers()[Ljava/lang/String;

    move-result-object v4

    .line 242
    invoke-virtual {v0}, Lcom/google/zxing/client/result/AddressBookParsedResult;->getPhoneTypes()[Ljava/lang/String;

    move-result-object v5

    const-string v6, ") "

    const-string v7, " ("

    const/4 v8, 0x0

    const-string v9, ": "

    if-eqz v4, :cond_2

    .line 245
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v11, p0, Lcom/android/camera/qrcode/result/ResultHandler;->activity:Landroid/app/Activity;

    const v12, 0x7f120091

    invoke-virtual {v11, v12}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v1, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move v10, v8

    .line 246
    :goto_0
    array-length v11, v4

    if-ge v10, v11, :cond_2

    .line 247
    aget-object v11, v4, v10

    .line 248
    invoke-static {v11}, Lcom/android/camera/qrcode/result/ResultHandler;->formatPhone(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v1, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-eqz v5, :cond_1

    .line 249
    array-length v11, v5

    if-le v11, v10, :cond_1

    .line 250
    aget-object v11, v5, v10

    .line 251
    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v12, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v1, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_1
    add-int/lit8 v10, v10, 0x1

    goto :goto_0

    .line 255
    :cond_2
    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 257
    invoke-virtual {v0}, Lcom/google/zxing/client/result/AddressBookParsedResult;->getEmails()[Ljava/lang/String;

    move-result-object v3

    .line 258
    invoke-virtual {v0}, Lcom/google/zxing/client/result/AddressBookParsedResult;->getEmailTypes()[Ljava/lang/String;

    move-result-object v4

    if-eqz v3, :cond_4

    .line 261
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v10, p0, Lcom/android/camera/qrcode/result/ResultHandler;->activity:Landroid/app/Activity;

    const v11, 0x7f120085

    invoke-virtual {v10, v11}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v5, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move v5, v8

    .line 262
    :goto_1
    array-length v10, v3

    if-ge v5, v10, :cond_4

    .line 263
    aget-object v10, v3, v5

    .line 264
    invoke-virtual {v1, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-eqz v4, :cond_3

    .line 265
    array-length v10, v4

    if-le v10, v5, :cond_3

    .line 266
    aget-object v10, v4, v5

    .line 267
    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v11, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v1, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_3
    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    .line 272
    :cond_4
    invoke-virtual {v0}, Lcom/google/zxing/client/result/AddressBookParsedResult;->getOrg()Ljava/lang/String;

    move-result-object v3

    .line 273
    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_5

    .line 274
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v5, p0, Lcom/android/camera/qrcode/result/ResultHandler;->activity:Landroid/app/Activity;

    const v6, 0x7f12007b

    invoke-virtual {v5, v6}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4, v1}, Lcom/google/zxing/client/result/ParsedResult;->maybeAppend(Ljava/lang/String;Ljava/lang/StringBuilder;)V

    .line 275
    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 278
    :cond_5
    invoke-virtual {v0}, Lcom/google/zxing/client/result/AddressBookParsedResult;->getTitle()Ljava/lang/String;

    move-result-object v3

    .line 279
    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_6

    .line 280
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    iget-object p0, p0, Lcom/android/camera/qrcode/result/ResultHandler;->activity:Landroid/app/Activity;

    const v5, 0x7f120081

    invoke-virtual {p0, v5}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v4, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0, v1}, Lcom/google/zxing/client/result/ParsedResult;->maybeAppend(Ljava/lang/String;Ljava/lang/StringBuilder;)V

    .line 281
    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 284
    :cond_6
    invoke-virtual {v0}, Lcom/google/zxing/client/result/AddressBookParsedResult;->getURLs()[Ljava/lang/String;

    move-result-object p0

    invoke-static {p0, v1}, Lcom/google/zxing/client/result/ParsedResult;->maybeAppend([Ljava/lang/String;Ljava/lang/StringBuilder;)V

    .line 286
    invoke-virtual {v0}, Lcom/google/zxing/client/result/AddressBookParsedResult;->getBirthday()Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_7

    .line 287
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_7

    .line 288
    invoke-static {p0}, Lcom/android/camera/qrcode/result/AddressBookResultHandler;->parseDate(Ljava/lang/String;)J

    move-result-wide v3

    const-wide/16 v5, 0x0

    cmp-long p0, v3, v5

    if-ltz p0, :cond_7

    const/4 p0, 0x2

    .line 290
    invoke-static {p0}, Ljava/text/DateFormat;->getDateInstance(I)Ljava/text/DateFormat;

    move-result-object p0

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    invoke-virtual {p0, v3}, Ljava/text/DateFormat;->format(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0, v1}, Lcom/google/zxing/client/result/ParsedResult;->maybeAppend(Ljava/lang/String;Ljava/lang/StringBuilder;)V

    .line 293
    :cond_7
    invoke-virtual {v0}, Lcom/google/zxing/client/result/AddressBookParsedResult;->getNote()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0, v1}, Lcom/google/zxing/client/result/ParsedResult;->maybeAppend(Ljava/lang/String;Ljava/lang/StringBuilder;)V

    if-lez v2, :cond_8

    .line 297
    new-instance p0, Landroid/text/SpannableString;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Landroid/text/SpannableString;-><init>(Ljava/lang/CharSequence;)V

    .line 298
    new-instance v0, Landroid/text/style/StyleSpan;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/text/style/StyleSpan;-><init>(I)V

    invoke-interface {p0, v0, v8, v2, v8}, Landroid/text/Spannable;->setSpan(Ljava/lang/Object;III)V

    return-object p0

    .line 301
    :cond_8
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getDisplayTitle()I
    .locals 0

    .line 0
    const p0, 0x7f12009a

    return p0
.end method

.method public handleButtonPress(I)V
    .locals 18

    move-object/from16 v0, p0

    .line 147
    invoke-virtual/range {p0 .. p0}, Lcom/android/camera/qrcode/result/ResultHandler;->getResult()Lcom/google/zxing/client/result/ParsedResult;

    move-result-object v1

    move-object v10, v1

    check-cast v10, Lcom/google/zxing/client/result/AddressBookParsedResult;

    .line 148
    invoke-virtual {v10}, Lcom/google/zxing/client/result/AddressBookParsedResult;->getAddresses()[Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x1

    if-eqz v1, :cond_1

    .line 149
    array-length v5, v1

    if-ge v5, v4, :cond_0

    goto :goto_0

    :cond_0
    aget-object v1, v1, v3

    move-object v11, v1

    goto :goto_1

    :cond_1
    :goto_0
    move-object v11, v2

    .line 150
    :goto_1
    invoke-virtual {v10}, Lcom/google/zxing/client/result/AddressBookParsedResult;->getAddressTypes()[Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_3

    .line 151
    array-length v5, v1

    if-ge v5, v4, :cond_2

    goto :goto_2

    :cond_2
    aget-object v1, v1, v3

    move-object/from16 v17, v1

    goto :goto_3

    :cond_3
    :goto_2
    move-object/from16 v17, v2

    :goto_3
    sparse-switch p1, :sswitch_data_0

    goto/16 :goto_4

    .line 182
    :sswitch_0
    invoke-virtual {v10}, Lcom/google/zxing/client/result/AddressBookParsedResult;->getPhoneNumbers()[Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_4

    invoke-virtual {v10}, Lcom/google/zxing/client/result/AddressBookParsedResult;->getPhoneNumbers()[Ljava/lang/String;

    move-result-object v1

    array-length v1, v1

    if-le v1, v4, :cond_4

    .line 183
    iget-object v1, v0, Lcom/android/camera/qrcode/result/AddressBookResultHandler;->captureUI:Lcom/android/camera/qrcode/QrCaptureUiManager;

    invoke-virtual {v1, v0, v4}, Lcom/android/camera/qrcode/QrCaptureUiManager;->showDialAndEmailActionDialog(Lcom/android/camera/qrcode/result/ResultHandler;I)V

    goto/16 :goto_4

    .line 185
    :cond_4
    invoke-virtual {v10}, Lcom/google/zxing/client/result/AddressBookParsedResult;->getPhoneNumbers()[Ljava/lang/String;

    move-result-object v1

    aget-object v1, v1, v3

    invoke-virtual/range {p0 .. p0}, Lcom/android/camera/qrcode/result/AddressBookResultHandler;->getDisplayContents()Ljava/lang/CharSequence;

    move-result-object v2

    invoke-interface {v2}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/android/camera/qrcode/result/ResultHandler;->sendSMS(Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_4

    .line 189
    :sswitch_1
    invoke-virtual {v10}, Lcom/google/zxing/client/result/AddressBookParsedResult;->getNames()[Ljava/lang/String;

    move-result-object v1

    .line 190
    invoke-virtual {v10}, Lcom/google/zxing/client/result/AddressBookParsedResult;->getNicknames()[Ljava/lang/String;

    move-result-object v2

    .line 191
    invoke-virtual {v10}, Lcom/google/zxing/client/result/AddressBookParsedResult;->getPronunciation()Ljava/lang/String;

    move-result-object v3

    .line 192
    invoke-virtual {v10}, Lcom/google/zxing/client/result/AddressBookParsedResult;->getPhoneNumbers()[Ljava/lang/String;

    move-result-object v4

    .line 193
    invoke-virtual {v10}, Lcom/google/zxing/client/result/AddressBookParsedResult;->getPhoneTypes()[Ljava/lang/String;

    move-result-object v5

    .line 194
    invoke-virtual {v10}, Lcom/google/zxing/client/result/AddressBookParsedResult;->getEmails()[Ljava/lang/String;

    move-result-object v6

    .line 195
    invoke-virtual {v10}, Lcom/google/zxing/client/result/AddressBookParsedResult;->getEmailTypes()[Ljava/lang/String;

    move-result-object v7

    .line 196
    invoke-virtual {v10}, Lcom/google/zxing/client/result/AddressBookParsedResult;->getNote()Ljava/lang/String;

    move-result-object v8

    .line 197
    invoke-virtual {v10}, Lcom/google/zxing/client/result/AddressBookParsedResult;->getInstantMessenger()Ljava/lang/String;

    move-result-object v9

    .line 200
    invoke-virtual {v10}, Lcom/google/zxing/client/result/AddressBookParsedResult;->getOrg()Ljava/lang/String;

    move-result-object v12

    .line 201
    invoke-virtual {v10}, Lcom/google/zxing/client/result/AddressBookParsedResult;->getTitle()Ljava/lang/String;

    move-result-object v13

    .line 202
    invoke-virtual {v10}, Lcom/google/zxing/client/result/AddressBookParsedResult;->getURLs()[Ljava/lang/String;

    move-result-object v14

    .line 203
    invoke-virtual {v10}, Lcom/google/zxing/client/result/AddressBookParsedResult;->getBirthday()Ljava/lang/String;

    move-result-object v15

    .line 204
    invoke-virtual {v10}, Lcom/google/zxing/client/result/AddressBookParsedResult;->getGeo()[Ljava/lang/String;

    move-result-object v16

    move-object/from16 v0, p0

    move-object v10, v11

    move-object/from16 v11, v17

    .line 189
    invoke-virtual/range {v0 .. v16}, Lcom/android/camera/qrcode/result/ResultHandler;->shareContact([Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)V

    goto/16 :goto_4

    .line 172
    :sswitch_2
    invoke-virtual {v10}, Lcom/google/zxing/client/result/AddressBookParsedResult;->getPhoneNumbers()[Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_5

    invoke-virtual {v10}, Lcom/google/zxing/client/result/AddressBookParsedResult;->getPhoneNumbers()[Ljava/lang/String;

    move-result-object v1

    array-length v1, v1

    if-le v1, v4, :cond_5

    .line 173
    iget-object v1, v0, Lcom/android/camera/qrcode/result/AddressBookResultHandler;->captureUI:Lcom/android/camera/qrcode/QrCaptureUiManager;

    invoke-virtual {v1, v0, v3}, Lcom/android/camera/qrcode/QrCaptureUiManager;->showDialAndEmailActionDialog(Lcom/android/camera/qrcode/result/ResultHandler;I)V

    goto :goto_4

    .line 175
    :cond_5
    invoke-virtual {v10}, Lcom/google/zxing/client/result/AddressBookParsedResult;->getPhoneNumbers()[Ljava/lang/String;

    move-result-object v1

    aget-object v1, v1, v3

    invoke-virtual {v0, v1}, Lcom/android/camera/qrcode/result/ResultHandler;->dialPhone(Ljava/lang/String;)V

    goto :goto_4

    .line 179
    :sswitch_3
    invoke-virtual {v10}, Lcom/google/zxing/client/result/AddressBookParsedResult;->getEmails()[Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    move-object/from16 v0, p0

    invoke-virtual/range {v0 .. v5}, Lcom/android/camera/qrcode/result/ResultHandler;->sendEmail([Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_4

    .line 207
    :sswitch_4
    invoke-virtual/range {p0 .. p0}, Lcom/android/camera/qrcode/result/AddressBookResultHandler;->getDisplayContents()Ljava/lang/CharSequence;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/camera/qrcode/result/ResultHandler;->setClipboard(Ljava/lang/CharSequence;)V

    goto :goto_4

    .line 154
    :sswitch_5
    invoke-virtual {v10}, Lcom/google/zxing/client/result/AddressBookParsedResult;->getNames()[Ljava/lang/String;

    move-result-object v1

    .line 155
    invoke-virtual {v10}, Lcom/google/zxing/client/result/AddressBookParsedResult;->getNicknames()[Ljava/lang/String;

    move-result-object v2

    .line 156
    invoke-virtual {v10}, Lcom/google/zxing/client/result/AddressBookParsedResult;->getPronunciation()Ljava/lang/String;

    move-result-object v3

    .line 157
    invoke-virtual {v10}, Lcom/google/zxing/client/result/AddressBookParsedResult;->getPhoneNumbers()[Ljava/lang/String;

    move-result-object v4

    .line 158
    invoke-virtual {v10}, Lcom/google/zxing/client/result/AddressBookParsedResult;->getPhoneTypes()[Ljava/lang/String;

    move-result-object v5

    .line 159
    invoke-virtual {v10}, Lcom/google/zxing/client/result/AddressBookParsedResult;->getEmails()[Ljava/lang/String;

    move-result-object v6

    .line 160
    invoke-virtual {v10}, Lcom/google/zxing/client/result/AddressBookParsedResult;->getEmailTypes()[Ljava/lang/String;

    move-result-object v7

    .line 161
    invoke-virtual {v10}, Lcom/google/zxing/client/result/AddressBookParsedResult;->getNote()Ljava/lang/String;

    move-result-object v8

    .line 162
    invoke-virtual {v10}, Lcom/google/zxing/client/result/AddressBookParsedResult;->getInstantMessenger()Ljava/lang/String;

    move-result-object v9

    .line 165
    invoke-virtual {v10}, Lcom/google/zxing/client/result/AddressBookParsedResult;->getOrg()Ljava/lang/String;

    move-result-object v12

    .line 166
    invoke-virtual {v10}, Lcom/google/zxing/client/result/AddressBookParsedResult;->getTitle()Ljava/lang/String;

    move-result-object v13

    .line 167
    invoke-virtual {v10}, Lcom/google/zxing/client/result/AddressBookParsedResult;->getURLs()[Ljava/lang/String;

    move-result-object v14

    .line 168
    invoke-virtual {v10}, Lcom/google/zxing/client/result/AddressBookParsedResult;->getBirthday()Ljava/lang/String;

    move-result-object v15

    .line 169
    invoke-virtual {v10}, Lcom/google/zxing/client/result/AddressBookParsedResult;->getGeo()[Ljava/lang/String;

    move-result-object v16

    move-object/from16 v0, p0

    move-object v10, v11

    move-object/from16 v11, v17

    .line 154
    invoke-virtual/range {v0 .. v16}, Lcom/android/camera/qrcode/result/ResultHandler;->addContact([Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)V

    :goto_4
    return-void

    :sswitch_data_0
    .sparse-switch
        0x7f080286 -> :sswitch_5
        0x7f08028a -> :sswitch_4
        0x7f08028d -> :sswitch_3
        0x7f080291 -> :sswitch_2
        0x7f080296 -> :sswitch_1
        0x7f080298 -> :sswitch_0
    .end sparse-switch
.end method
