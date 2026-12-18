.class public final Lcom/android/camera/qrcode/encode/QRCodeEncoder;
.super Ljava/lang/Object;
.source "QRCodeEncoder.java"


# static fields
.field private static final BLACK:I = -0x1000000

.field private static final TAG:Ljava/lang/String; = "QRCodeEncoder"

.field private static final WHITE:I = -0x1


# instance fields
.field private final activity:Landroid/content/Context;

.field private contents:Ljava/lang/String;

.field private final dimension:I

.field private displayContents:Ljava/lang/String;

.field private fileName:Ljava/lang/String;

.field private format:Lcom/google/zxing/BarcodeFormat;

.field private title:Ljava/lang/String;

.field private final useVCard:Z


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/content/Intent;IZ)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/google/zxing/WriterException;
        }
    .end annotation

    .line 83
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 84
    iput-object p1, p0, Lcom/android/camera/qrcode/encode/QRCodeEncoder;->activity:Landroid/content/Context;

    .line 85
    iput p3, p0, Lcom/android/camera/qrcode/encode/QRCodeEncoder;->dimension:I

    .line 86
    iput-boolean p4, p0, Lcom/android/camera/qrcode/encode/QRCodeEncoder;->useVCard:Z

    .line 87
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p1

    const-string p3, "com.google.zxing.client.android.ENCODE"

    .line 88
    invoke-virtual {p3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_0

    .line 89
    invoke-direct {p0, p2}, Lcom/android/camera/qrcode/encode/QRCodeEncoder;->encodeContentsFromZXingIntent(Landroid/content/Intent;)V

    goto :goto_0

    :cond_0
    const-string p3, "android.intent.action.SEND"

    .line 90
    invoke-virtual {p3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 91
    invoke-direct {p0, p2}, Lcom/android/camera/qrcode/encode/QRCodeEncoder;->encodeContentsFromShareIntent(Landroid/content/Intent;)V

    :cond_1
    :goto_0
    return-void
.end method

.method private encodeContentsFromShareIntent(Landroid/content/Intent;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/google/zxing/WriterException;
        }
    .end annotation

    const-string v0, "android.intent.extra.STREAM"

    .line 143
    invoke-virtual {p1, v0}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 144
    invoke-direct {p0, p1}, Lcom/android/camera/qrcode/encode/QRCodeEncoder;->encodeFromStreamExtra(Landroid/content/Intent;)V

    goto :goto_0

    .line 146
    :cond_0
    invoke-direct {p0, p1}, Lcom/android/camera/qrcode/encode/QRCodeEncoder;->encodeFromTextExtras(Landroid/content/Intent;)V

    :goto_0
    return-void
.end method

.method private encodeContentsFromZXingIntent(Landroid/content/Intent;)V
    .locals 2

    const-string v0, "ENCODE_FORMAT"

    .line 115
    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    .line 116
    iput-object v1, p0, Lcom/android/camera/qrcode/encode/QRCodeEncoder;->format:Lcom/google/zxing/BarcodeFormat;

    if-eqz v0, :cond_0

    .line 119
    :try_start_0
    invoke-static {v0}, Lcom/google/zxing/BarcodeFormat;->valueOf(Ljava/lang/String;)Lcom/google/zxing/BarcodeFormat;

    move-result-object v0

    iput-object v0, p0, Lcom/android/camera/qrcode/encode/QRCodeEncoder;->format:Lcom/google/zxing/BarcodeFormat;
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    .line 124
    :catch_0
    :cond_0
    iget-object v0, p0, Lcom/android/camera/qrcode/encode/QRCodeEncoder;->format:Lcom/google/zxing/BarcodeFormat;

    if-eqz v0, :cond_2

    sget-object v1, Lcom/google/zxing/BarcodeFormat;->QR_CODE:Lcom/google/zxing/BarcodeFormat;

    if-ne v0, v1, :cond_1

    goto :goto_0

    :cond_1
    const-string v0, "ENCODE_DATA"

    .line 131
    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_3

    .line 132
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_3

    .line 133
    iput-object p1, p0, Lcom/android/camera/qrcode/encode/QRCodeEncoder;->contents:Ljava/lang/String;

    .line 134
    iput-object p1, p0, Lcom/android/camera/qrcode/encode/QRCodeEncoder;->displayContents:Ljava/lang/String;

    .line 135
    iget-object p1, p0, Lcom/android/camera/qrcode/encode/QRCodeEncoder;->activity:Landroid/content/Context;

    const v0, 0x7f120139

    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/android/camera/qrcode/encode/QRCodeEncoder;->title:Ljava/lang/String;

    goto :goto_1

    :cond_2
    :goto_0
    const-string v0, "ENCODE_TYPE"

    .line 125
    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_3

    .line 126
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_3

    .line 127
    sget-object v1, Lcom/google/zxing/BarcodeFormat;->QR_CODE:Lcom/google/zxing/BarcodeFormat;

    iput-object v1, p0, Lcom/android/camera/qrcode/encode/QRCodeEncoder;->format:Lcom/google/zxing/BarcodeFormat;

    .line 128
    invoke-direct {p0, p1, v0}, Lcom/android/camera/qrcode/encode/QRCodeEncoder;->encodeQRCodeContents(Landroid/content/Intent;Ljava/lang/String;)V

    :cond_3
    :goto_1
    return-void
.end method

.method private encodeFromStreamExtra(Landroid/content/Intent;)V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/google/zxing/WriterException;
        }
    .end annotation

    .line 188
    sget-object v0, Lcom/google/zxing/BarcodeFormat;->QR_CODE:Lcom/google/zxing/BarcodeFormat;

    iput-object v0, p0, Lcom/android/camera/qrcode/encode/QRCodeEncoder;->format:Lcom/google/zxing/BarcodeFormat;

    .line 189
    invoke-virtual {p1}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object p1

    if-eqz p1, :cond_6

    const-string v0, "android.intent.extra.STREAM"

    .line 193
    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object p1

    check-cast p1, Landroid/net/Uri;

    if-eqz p1, :cond_5

    .line 199
    :try_start_0
    iget-object v0, p0, Lcom/android/camera/qrcode/encode/QRCodeEncoder;->activity:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    move-result-object v0
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    if-eqz v0, :cond_3

    .line 203
    :try_start_1
    new-instance p1, Ljava/io/ByteArrayOutputStream;

    invoke-direct {p1}, Ljava/io/ByteArrayOutputStream;-><init>()V

    const/16 v1, 0x800

    new-array v1, v1, [B

    .line 206
    :goto_0
    invoke-virtual {v0, v1}, Ljava/io/InputStream;->read([B)I

    move-result v2

    const/4 v3, 0x0

    if-lez v2, :cond_0

    .line 207
    invoke-virtual {p1, v1, v3, v2}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_0

    .line 209
    :cond_0
    invoke-virtual {p1}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p1

    .line 210
    new-instance v1, Ljava/lang/String;

    array-length v2, p1

    sget-object v4, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v1, p1, v3, v2, v4}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 211
    :try_start_2
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_0

    .line 214
    new-instance v0, Lcom/google/zxing/Result;

    const/4 v2, 0x0

    sget-object v3, Lcom/google/zxing/BarcodeFormat;->QR_CODE:Lcom/google/zxing/BarcodeFormat;

    invoke-direct {v0, v1, p1, v2, v3}, Lcom/google/zxing/Result;-><init>(Ljava/lang/String;[B[Lcom/google/zxing/ResultPoint;Lcom/google/zxing/BarcodeFormat;)V

    .line 215
    invoke-static {v0}, Lcom/google/zxing/client/result/ResultParser;->parseResult(Lcom/google/zxing/Result;)Lcom/google/zxing/client/result/ParsedResult;

    move-result-object p1

    .line 216
    instance-of v0, p1, Lcom/google/zxing/client/result/AddressBookParsedResult;

    if-eqz v0, :cond_2

    .line 219
    check-cast p1, Lcom/google/zxing/client/result/AddressBookParsedResult;

    invoke-direct {p0, p1}, Lcom/android/camera/qrcode/encode/QRCodeEncoder;->encodeQRCodeContents(Lcom/google/zxing/client/result/AddressBookParsedResult;)V

    .line 220
    iget-object p0, p0, Lcom/android/camera/qrcode/encode/QRCodeEncoder;->contents:Ljava/lang/String;

    if-eqz p0, :cond_1

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result p0

    if-nez p0, :cond_1

    return-void

    .line 221
    :cond_1
    new-instance p0, Lcom/google/zxing/WriterException;

    const-string p1, "No content to encode"

    invoke-direct {p0, p1}, Lcom/google/zxing/WriterException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 217
    :cond_2
    new-instance p0, Lcom/google/zxing/WriterException;

    const-string p1, "Result was not an address"

    invoke-direct {p0, p1}, Lcom/google/zxing/WriterException;-><init>(Ljava/lang/String;)V

    throw p0

    :catchall_0
    move-exception p0

    goto :goto_1

    .line 201
    :cond_3
    :try_start_3
    new-instance p0, Lcom/google/zxing/WriterException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Can\'t open stream for "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/google/zxing/WriterException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    :goto_1
    if-eqz v0, :cond_4

    .line 199
    :try_start_4
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    goto :goto_2

    :catchall_1
    move-exception p1

    :try_start_5
    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_4
    :goto_2
    throw p0
    :try_end_5
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_5} :catch_0

    :catch_0
    move-exception p0

    .line 212
    new-instance p1, Lcom/google/zxing/WriterException;

    invoke-direct {p1, p0}, Lcom/google/zxing/WriterException;-><init>(Ljava/lang/Throwable;)V

    throw p1

    .line 195
    :cond_5
    new-instance p0, Lcom/google/zxing/WriterException;

    const-string p1, "No EXTRA_STREAM"

    invoke-direct {p0, p1}, Lcom/google/zxing/WriterException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 191
    :cond_6
    new-instance p0, Lcom/google/zxing/WriterException;

    const-string p1, "No extras"

    invoke-direct {p0, p1}, Lcom/google/zxing/WriterException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private encodeFromTextExtras(Landroid/content/Intent;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/google/zxing/WriterException;
        }
    .end annotation

    const-string v0, "android.intent.extra.TEXT"

    .line 152
    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/android/camera/qrcode/encode/ContactEncoder;->trim(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "android.intent.extra.SUBJECT"

    if-nez v0, :cond_1

    const-string v0, "android.intent.extra.HTML_TEXT"

    .line 154
    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/android/camera/qrcode/encode/ContactEncoder;->trim(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_1

    .line 157
    invoke-virtual {p1, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/android/camera/qrcode/encode/ContactEncoder;->trim(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_1

    const-string v0, "android.intent.extra.EMAIL"

    .line 159
    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringArrayExtra(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    const/4 v2, 0x0

    .line 161
    aget-object v0, v0, v2

    invoke-static {v0}, Lcom/android/camera/qrcode/encode/ContactEncoder;->trim(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    const-string v0, "?"

    :cond_1
    :goto_0
    if-eqz v0, :cond_4

    .line 170
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_4

    .line 173
    iput-object v0, p0, Lcom/android/camera/qrcode/encode/QRCodeEncoder;->contents:Ljava/lang/String;

    .line 175
    sget-object v0, Lcom/google/zxing/BarcodeFormat;->QR_CODE:Lcom/google/zxing/BarcodeFormat;

    iput-object v0, p0, Lcom/android/camera/qrcode/encode/QRCodeEncoder;->format:Lcom/google/zxing/BarcodeFormat;

    .line 176
    invoke-virtual {p1, v1}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 177
    invoke-virtual {p1, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/android/camera/qrcode/encode/QRCodeEncoder;->displayContents:Ljava/lang/String;

    goto :goto_1

    :cond_2
    const-string v0, "android.intent.extra.TITLE"

    .line 178
    invoke-virtual {p1, v0}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_3

    .line 179
    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/android/camera/qrcode/encode/QRCodeEncoder;->displayContents:Ljava/lang/String;

    goto :goto_1

    .line 181
    :cond_3
    iget-object p1, p0, Lcom/android/camera/qrcode/encode/QRCodeEncoder;->contents:Ljava/lang/String;

    iput-object p1, p0, Lcom/android/camera/qrcode/encode/QRCodeEncoder;->displayContents:Ljava/lang/String;

    .line 183
    :goto_1
    iget-object p1, p0, Lcom/android/camera/qrcode/encode/QRCodeEncoder;->activity:Landroid/content/Context;

    const v0, 0x7f120139

    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/android/camera/qrcode/encode/QRCodeEncoder;->title:Ljava/lang/String;

    return-void

    .line 171
    :cond_4
    new-instance p0, Lcom/google/zxing/WriterException;

    const-string p1, "Empty EXTRA_TEXT"

    invoke-direct {p0, p1}, Lcom/google/zxing/WriterException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private encodeQRCodeContents(Landroid/content/Intent;Ljava/lang/String;)V
    .locals 12

    .line 226
    invoke-virtual {p2}, Ljava/lang/String;->hashCode()I

    invoke-virtual {p2}, Ljava/lang/String;->hashCode()I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    const/4 v3, -0x1

    sparse-switch v0, :sswitch_data_0

    goto :goto_0

    :sswitch_0
    const-string v0, "EMAIL_TYPE"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_0

    goto :goto_0

    :cond_0
    const/4 v3, 0x6

    goto :goto_0

    :sswitch_1
    const-string v0, "TEXT_TYPE"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_1

    goto :goto_0

    :cond_1
    const/4 v3, 0x5

    goto :goto_0

    :sswitch_2
    const-string v0, "LOCATION_TYPE"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_2

    goto :goto_0

    :cond_2
    const/4 v3, 0x4

    goto :goto_0

    :sswitch_3
    const-string v0, "SMS_TYPE"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_3

    goto :goto_0

    :cond_3
    const/4 v3, 0x3

    goto :goto_0

    :sswitch_4
    const-string v0, "WIFI_TYPE"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_4

    goto :goto_0

    :cond_4
    const/4 v3, 0x2

    goto :goto_0

    :sswitch_5
    const-string v0, "CONTACT_TYPE"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_5

    goto :goto_0

    :cond_5
    move v3, v2

    goto :goto_0

    :sswitch_6
    const-string v0, "PHONE_TYPE"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_6

    goto :goto_0

    :cond_6
    move v3, v1

    :goto_0
    const-string p2, "ENCODE_DATA"

    packed-switch v3, :pswitch_data_0

    goto/16 :goto_3

    .line 237
    :pswitch_0
    invoke-virtual {p1, p2}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/android/camera/qrcode/encode/ContactEncoder;->trim(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_b

    .line 239
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "mailto:"

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    iput-object p2, p0, Lcom/android/camera/qrcode/encode/QRCodeEncoder;->contents:Ljava/lang/String;

    .line 240
    iput-object p1, p0, Lcom/android/camera/qrcode/encode/QRCodeEncoder;->displayContents:Ljava/lang/String;

    .line 241
    iget-object p1, p0, Lcom/android/camera/qrcode/encode/QRCodeEncoder;->activity:Landroid/content/Context;

    const p2, 0x7f120135

    invoke-virtual {p1, p2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/android/camera/qrcode/encode/QRCodeEncoder;->title:Ljava/lang/String;

    goto/16 :goto_3

    .line 228
    :pswitch_1
    invoke-virtual {p1, p2}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_b

    .line 229
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p2

    if-nez p2, :cond_b

    .line 230
    iput-object p1, p0, Lcom/android/camera/qrcode/encode/QRCodeEncoder;->contents:Ljava/lang/String;

    .line 231
    iput-object p1, p0, Lcom/android/camera/qrcode/encode/QRCodeEncoder;->displayContents:Ljava/lang/String;

    .line 232
    iget-object p1, p0, Lcom/android/camera/qrcode/encode/QRCodeEncoder;->activity:Landroid/content/Context;

    const p2, 0x7f120139

    invoke-virtual {p1, p2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/android/camera/qrcode/encode/QRCodeEncoder;->title:Ljava/lang/String;

    goto/16 :goto_3

    .line 300
    :pswitch_2
    invoke-virtual {p1, p2}, Landroid/content/Intent;->getBundleExtra(Ljava/lang/String;)Landroid/os/Bundle;

    move-result-object p1

    if-eqz p1, :cond_b

    const-string p2, "LAT"

    const v0, 0x7f7fffff    # Float.MAX_VALUE

    .line 303
    invoke-virtual {p1, p2, v0}, Landroid/os/Bundle;->getFloat(Ljava/lang/String;F)F

    move-result p2

    const-string v1, "LONG"

    .line 304
    invoke-virtual {p1, v1, v0}, Landroid/os/Bundle;->getFloat(Ljava/lang/String;F)F

    move-result p1

    cmpl-float v1, p2, v0

    if-eqz v1, :cond_b

    cmpl-float v0, p1, v0

    if-eqz v0, :cond_b

    .line 306
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "geo:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const/16 v1, 0x2c

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/android/camera/qrcode/encode/QRCodeEncoder;->contents:Ljava/lang/String;

    .line 307
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string p2, ","

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/android/camera/qrcode/encode/QRCodeEncoder;->displayContents:Ljava/lang/String;

    .line 308
    iget-object p1, p0, Lcom/android/camera/qrcode/encode/QRCodeEncoder;->activity:Landroid/content/Context;

    const p2, 0x7f120136

    invoke-virtual {p1, p2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/android/camera/qrcode/encode/QRCodeEncoder;->title:Ljava/lang/String;

    goto/16 :goto_3

    .line 255
    :pswitch_3
    invoke-virtual {p1, p2}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/android/camera/qrcode/encode/ContactEncoder;->trim(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_b

    .line 257
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "sms:"

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    iput-object p2, p0, Lcom/android/camera/qrcode/encode/QRCodeEncoder;->contents:Ljava/lang/String;

    .line 258
    invoke-static {p1}, Lcom/android/camera/qrcode/encode/ContactEncoder;->formatPhone(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/android/camera/qrcode/encode/QRCodeEncoder;->displayContents:Ljava/lang/String;

    .line 259
    iget-object p1, p0, Lcom/android/camera/qrcode/encode/QRCodeEncoder;->activity:Landroid/content/Context;

    const p2, 0x7f120138

    invoke-virtual {p1, p2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/android/camera/qrcode/encode/QRCodeEncoder;->title:Ljava/lang/String;

    goto/16 :goto_3

    .line 313
    :pswitch_4
    invoke-virtual {p1, p2}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_b

    .line 314
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p2

    if-nez p2, :cond_b

    .line 315
    iput-object p1, p0, Lcom/android/camera/qrcode/encode/QRCodeEncoder;->contents:Ljava/lang/String;

    .line 316
    iput-object p1, p0, Lcom/android/camera/qrcode/encode/QRCodeEncoder;->displayContents:Ljava/lang/String;

    .line 317
    iget-object p1, p0, Lcom/android/camera/qrcode/encode/QRCodeEncoder;->activity:Landroid/content/Context;

    const p2, 0x7f1200a3

    invoke-virtual {p1, p2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/android/camera/qrcode/encode/QRCodeEncoder;->title:Ljava/lang/String;

    goto/16 :goto_3

    .line 264
    :pswitch_5
    invoke-virtual {p1, p2}, Landroid/content/Intent;->getBundleExtra(Ljava/lang/String;)Landroid/os/Bundle;

    move-result-object p1

    if-eqz p1, :cond_b

    const-string p2, "name"

    .line 266
    invoke-virtual {p1, p2}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    const-string v0, "company"

    .line 267
    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const-string v0, "postal"

    .line 268
    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 269
    sget-object v3, Lcom/android/camera/qrcode/Contents;->PHONE_KEYS:[Ljava/lang/String;

    invoke-static {p1, v3}, Lcom/android/camera/qrcode/encode/QRCodeEncoder;->getAllBundleValues(Landroid/os/Bundle;[Ljava/lang/String;)Ljava/util/List;

    move-result-object v7

    .line 270
    sget-object v3, Lcom/android/camera/qrcode/Contents;->PHONE_TYPE_KEYS:[Ljava/lang/String;

    invoke-static {p1, v3}, Lcom/android/camera/qrcode/encode/QRCodeEncoder;->getAllBundleValues(Landroid/os/Bundle;[Ljava/lang/String;)Ljava/util/List;

    move-result-object v8

    .line 271
    sget-object v3, Lcom/android/camera/qrcode/Contents;->EMAIL_KEYS:[Ljava/lang/String;

    invoke-static {p1, v3}, Lcom/android/camera/qrcode/encode/QRCodeEncoder;->getAllBundleValues(Landroid/os/Bundle;[Ljava/lang/String;)Ljava/util/List;

    move-result-object v9

    const-string v3, "URL_KEY"

    .line 272
    invoke-virtual {p1, v3}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    if-nez v3, :cond_7

    const/4 v3, 0x0

    goto :goto_1

    .line 273
    :cond_7
    invoke-static {v3}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v3

    :goto_1
    move-object v10, v3

    const-string v3, "NOTE_KEY"

    .line 274
    invoke-virtual {p1, v3}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    .line 276
    iget-boolean p1, p0, Lcom/android/camera/qrcode/encode/QRCodeEncoder;->useVCard:Z

    if-eqz p1, :cond_8

    new-instance p1, Lcom/android/camera/qrcode/encode/VCardContactEncoder;

    invoke-direct {p1}, Lcom/android/camera/qrcode/encode/VCardContactEncoder;-><init>()V

    goto :goto_2

    :cond_8
    new-instance p1, Lcom/android/camera/qrcode/encode/MECARDContactEncoder;

    invoke-direct {p1}, Lcom/android/camera/qrcode/encode/MECARDContactEncoder;-><init>()V

    :goto_2
    move-object v3, p1

    .line 277
    invoke-static {p2}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v4

    .line 279
    invoke-static {v0}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v6

    .line 277
    invoke-virtual/range {v3 .. v11}, Lcom/android/camera/qrcode/encode/ContactEncoder;->encode(Ljava/util/List;Ljava/lang/String;Ljava/util/List;Ljava/util/List;Ljava/util/List;Ljava/util/List;Ljava/util/List;Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    .line 286
    aget-object v0, p1, v2

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_9

    .line 287
    aget-object v0, p1, v1

    iput-object v0, p0, Lcom/android/camera/qrcode/encode/QRCodeEncoder;->contents:Ljava/lang/String;

    .line 288
    aget-object p1, p1, v2

    iput-object p1, p0, Lcom/android/camera/qrcode/encode/QRCodeEncoder;->displayContents:Ljava/lang/String;

    .line 289
    iget-object p1, p0, Lcom/android/camera/qrcode/encode/QRCodeEncoder;->activity:Landroid/content/Context;

    const v0, 0x7f120134

    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/android/camera/qrcode/encode/QRCodeEncoder;->title:Ljava/lang/String;

    .line 291
    :cond_9
    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_a

    .line 292
    iput-object p2, p0, Lcom/android/camera/qrcode/encode/QRCodeEncoder;->fileName:Ljava/lang/String;

    goto :goto_3

    .line 294
    :cond_a
    iget-object p1, p0, Lcom/android/camera/qrcode/encode/QRCodeEncoder;->activity:Landroid/content/Context;

    const p2, 0x7f12009a

    invoke-virtual {p1, p2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/android/camera/qrcode/encode/QRCodeEncoder;->fileName:Ljava/lang/String;

    goto :goto_3

    .line 246
    :pswitch_6
    invoke-virtual {p1, p2}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/android/camera/qrcode/encode/ContactEncoder;->trim(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_b

    .line 248
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "tel:"

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    iput-object p2, p0, Lcom/android/camera/qrcode/encode/QRCodeEncoder;->contents:Ljava/lang/String;

    .line 249
    invoke-static {p1}, Lcom/android/camera/qrcode/encode/ContactEncoder;->formatPhone(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/android/camera/qrcode/encode/QRCodeEncoder;->displayContents:Ljava/lang/String;

    .line 250
    iget-object p1, p0, Lcom/android/camera/qrcode/encode/QRCodeEncoder;->activity:Landroid/content/Context;

    const p2, 0x7f120137

    invoke-virtual {p1, p2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/android/camera/qrcode/encode/QRCodeEncoder;->title:Ljava/lang/String;

    :cond_b
    :goto_3
    return-void

    :sswitch_data_0
    .sparse-switch
        -0x4e09e475 -> :sswitch_6
        -0x27f26fe7 -> :sswitch_5
        -0x4a041dc -> :sswitch_4
        0x2a45da80 -> :sswitch_3
        0x506b3984 -> :sswitch_2
        0x6a03370c -> :sswitch_1
        0x6d46ba1d -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private encodeQRCodeContents(Lcom/google/zxing/client/result/AddressBookParsedResult;)V
    .locals 10

    .line 333
    iget-boolean v0, p0, Lcom/android/camera/qrcode/encode/QRCodeEncoder;->useVCard:Z

    if-eqz v0, :cond_0

    new-instance v0, Lcom/android/camera/qrcode/encode/VCardContactEncoder;

    invoke-direct {v0}, Lcom/android/camera/qrcode/encode/VCardContactEncoder;-><init>()V

    goto :goto_0

    :cond_0
    new-instance v0, Lcom/android/camera/qrcode/encode/MECARDContactEncoder;

    invoke-direct {v0}, Lcom/android/camera/qrcode/encode/MECARDContactEncoder;-><init>()V

    :goto_0
    move-object v1, v0

    .line 334
    invoke-virtual {p1}, Lcom/google/zxing/client/result/AddressBookParsedResult;->getNames()[Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/android/camera/qrcode/encode/QRCodeEncoder;->toList([Ljava/lang/String;)Ljava/util/List;

    move-result-object v2

    .line 335
    invoke-virtual {p1}, Lcom/google/zxing/client/result/AddressBookParsedResult;->getOrg()Ljava/lang/String;

    move-result-object v3

    .line 336
    invoke-virtual {p1}, Lcom/google/zxing/client/result/AddressBookParsedResult;->getAddresses()[Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/android/camera/qrcode/encode/QRCodeEncoder;->toList([Ljava/lang/String;)Ljava/util/List;

    move-result-object v4

    .line 337
    invoke-virtual {p1}, Lcom/google/zxing/client/result/AddressBookParsedResult;->getPhoneNumbers()[Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/android/camera/qrcode/encode/QRCodeEncoder;->toList([Ljava/lang/String;)Ljava/util/List;

    move-result-object v5

    const/4 v6, 0x0

    .line 339
    invoke-virtual {p1}, Lcom/google/zxing/client/result/AddressBookParsedResult;->getEmails()[Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/android/camera/qrcode/encode/QRCodeEncoder;->toList([Ljava/lang/String;)Ljava/util/List;

    move-result-object v7

    .line 340
    invoke-virtual {p1}, Lcom/google/zxing/client/result/AddressBookParsedResult;->getURLs()[Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/android/camera/qrcode/encode/QRCodeEncoder;->toList([Ljava/lang/String;)Ljava/util/List;

    move-result-object v8

    const/4 v9, 0x0

    .line 334
    invoke-virtual/range {v1 .. v9}, Lcom/android/camera/qrcode/encode/ContactEncoder;->encode(Ljava/util/List;Ljava/lang/String;Ljava/util/List;Ljava/util/List;Ljava/util/List;Ljava/util/List;Ljava/util/List;Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x1

    .line 343
    aget-object v1, p1, v0

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_1

    const/4 v1, 0x0

    .line 344
    aget-object v1, p1, v1

    iput-object v1, p0, Lcom/android/camera/qrcode/encode/QRCodeEncoder;->contents:Ljava/lang/String;

    .line 345
    aget-object p1, p1, v0

    iput-object p1, p0, Lcom/android/camera/qrcode/encode/QRCodeEncoder;->displayContents:Ljava/lang/String;

    .line 346
    iget-object p1, p0, Lcom/android/camera/qrcode/encode/QRCodeEncoder;->activity:Landroid/content/Context;

    const v0, 0x7f120134

    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/android/camera/qrcode/encode/QRCodeEncoder;->title:Ljava/lang/String;

    :cond_1
    return-void
.end method

.method private static getAllBundleValues(Landroid/os/Bundle;[Ljava/lang/String;)Ljava/util/List;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/os/Bundle;",
            "[",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 324
    new-instance v0, Ljava/util/ArrayList;

    array-length v1, p1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    .line 325
    array-length v1, p1

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v3, p1, v2

    .line 326
    invoke-virtual {p0, v3}, Landroid/os/Bundle;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    if-nez v3, :cond_0

    const/4 v3, 0x0

    goto :goto_1

    .line 327
    :cond_0
    invoke-virtual {v3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    :goto_1
    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    return-object v0
.end method

.method private static guessAppropriateEncoding(Ljava/lang/CharSequence;)Ljava/lang/String;
    .locals 3

    const/4 v0, 0x0

    .line 419
    :goto_0
    invoke-interface {p0}, Ljava/lang/CharSequence;->length()I

    move-result v1

    if-ge v0, v1, :cond_1

    .line 420
    invoke-interface {p0, v0}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v1

    const/16 v2, 0xff

    if-le v1, v2, :cond_0

    const-string p0, "UTF-8"

    return-object p0

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method private static toList([Ljava/lang/String;)Ljava/util/List;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    if-nez p0, :cond_0

    const/4 p0, 0x0

    goto :goto_0

    .line 351
    :cond_0
    invoke-static {p0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p0

    :goto_0
    return-object p0
.end method


# virtual methods
.method public encodeAsBitmap()Landroid/graphics/Bitmap;
    .locals 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/google/zxing/WriterException;
        }
    .end annotation

    .line 355
    iget-object v1, p0, Lcom/android/camera/qrcode/encode/QRCodeEncoder;->contents:Ljava/lang/String;

    const/4 v6, 0x0

    if-nez v1, :cond_0

    return-object v6

    .line 360
    :cond_0
    invoke-static {v1}, Lcom/android/camera/qrcode/encode/QRCodeEncoder;->guessAppropriateEncoding(Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 362
    new-instance v2, Ljava/util/EnumMap;

    const-class v3, Lcom/google/zxing/EncodeHintType;

    invoke-direct {v2, v3}, Ljava/util/EnumMap;-><init>(Ljava/lang/Class;)V

    .line 363
    sget-object v3, Lcom/google/zxing/EncodeHintType;->CHARACTER_SET:Lcom/google/zxing/EncodeHintType;

    invoke-interface {v2, v3, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 364
    sget-object v0, Lcom/google/zxing/EncodeHintType;->MARGIN:Lcom/google/zxing/EncodeHintType;

    const/4 v3, 0x1

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v2, v0, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 365
    sget-object v0, Lcom/google/zxing/EncodeHintType;->ERROR_CORRECTION:Lcom/google/zxing/EncodeHintType;

    sget-object v3, Lcom/google/zxing/qrcode/decoder/ErrorCorrectionLevel;->H:Lcom/google/zxing/qrcode/decoder/ErrorCorrectionLevel;

    invoke-interface {v2, v0, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-object v5, v2

    goto :goto_0

    :cond_1
    move-object v5, v6

    .line 369
    :goto_0
    :try_start_0
    new-instance v0, Lcom/google/zxing/MultiFormatWriter;

    invoke-direct {v0}, Lcom/google/zxing/MultiFormatWriter;-><init>()V

    iget-object v2, p0, Lcom/android/camera/qrcode/encode/QRCodeEncoder;->format:Lcom/google/zxing/BarcodeFormat;

    iget v4, p0, Lcom/android/camera/qrcode/encode/QRCodeEncoder;->dimension:I

    move v3, v4

    invoke-virtual/range {v0 .. v5}, Lcom/google/zxing/MultiFormatWriter;->encode(Ljava/lang/String;Lcom/google/zxing/BarcodeFormat;IILjava/util/Map;)Lcom/google/zxing/common/BitMatrix;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    .line 374
    invoke-virtual {p0}, Lcom/google/zxing/common/BitMatrix;->getWidth()I

    move-result v6

    .line 375
    invoke-virtual {p0}, Lcom/google/zxing/common/BitMatrix;->getHeight()I

    move-result v7

    mul-int v0, v6, v7

    .line 376
    new-array v1, v0, [I

    const/4 v0, 0x0

    move v2, v0

    :goto_1
    if-ge v2, v7, :cond_4

    mul-int v3, v2, v6

    move v4, v0

    :goto_2
    if-ge v4, v6, :cond_3

    add-int v5, v3, v4

    .line 380
    invoke-virtual {p0, v4, v2}, Lcom/google/zxing/common/BitMatrix;->get(II)Z

    move-result v8

    if-eqz v8, :cond_2

    const/high16 v8, -0x1000000

    goto :goto_3

    :cond_2
    const/4 v8, -0x1

    :goto_3
    aput v8, v1, v5

    add-int/lit8 v4, v4, 0x1

    goto :goto_2

    :cond_3
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    .line 384
    :cond_4
    sget-object p0, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v6, v7, p0}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object p0

    const/4 v2, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    move-object v0, p0

    move v3, v6

    .line 385
    invoke-virtual/range {v0 .. v7}, Landroid/graphics/Bitmap;->setPixels([IIIIIII)V

    return-object p0

    :catch_0
    return-object v6
.end method

.method public encodeAsBitmapUri()Landroid/net/Uri;
    .locals 4

    .line 390
    iget-object v0, p0, Lcom/android/camera/qrcode/encode/QRCodeEncoder;->activity:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getCacheDir()Ljava/io/File;

    move-result-object v0

    .line 391
    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    .line 392
    new-instance v1, Ljava/io/File;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v3, p0, Lcom/android/camera/qrcode/encode/QRCodeEncoder;->title:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, ".jpg"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 393
    iget-object v0, p0, Lcom/android/camera/qrcode/encode/QRCodeEncoder;->activity:Landroid/content/Context;

    const v2, 0x7f12026d

    .line 394
    invoke-virtual {v0, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    .line 393
    invoke-static {v0, v2, v1}, Landroidx/core/content/FileProvider;->getUriForFile(Landroid/content/Context;Ljava/lang/String;Ljava/io/File;)Landroid/net/Uri;

    move-result-object v0

    .line 395
    iget-object v1, p0, Lcom/android/camera/qrcode/encode/QRCodeEncoder;->activity:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v1, v0, v2, v2}, Landroid/content/ContentResolver;->delete(Landroid/net/Uri;Ljava/lang/String;[Ljava/lang/String;)I

    .line 399
    :try_start_0
    invoke-virtual {p0}, Lcom/android/camera/qrcode/encode/QRCodeEncoder;->encodeAsBitmap()Landroid/graphics/Bitmap;

    move-result-object v1

    .line 400
    iget-object p0, p0, Lcom/android/camera/qrcode/encode/QRCodeEncoder;->activity:Landroid/content/Context;

    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    const-string v3, "rw"

    .line 401
    invoke-virtual {p0, v0, v3}, Landroid/content/ContentResolver;->openAssetFileDescriptor(Landroid/net/Uri;Ljava/lang/String;)Landroid/content/res/AssetFileDescriptor;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/AssetFileDescriptor;->createOutputStream()Ljava/io/FileOutputStream;

    move-result-object v2

    .line 402
    sget-object p0, Landroid/graphics/Bitmap$CompressFormat;->JPEG:Landroid/graphics/Bitmap$CompressFormat;

    const/16 v3, 0x64

    invoke-virtual {v1, p0, v3, v2}, Landroid/graphics/Bitmap;->compress(Landroid/graphics/Bitmap$CompressFormat;ILjava/io/OutputStream;)Z
    :try_end_0
    .catch Ljava/io/FileNotFoundException; {:try_start_0 .. :try_end_0} :catch_3
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_2
    .catch Lcom/google/zxing/WriterException; {:try_start_0 .. :try_end_0} :catch_1
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v2, :cond_1

    .line 409
    :goto_0
    :try_start_1
    invoke-virtual {v2}, Ljava/io/FileOutputStream;->close()V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_4

    goto :goto_1

    :catchall_0
    move-exception p0

    if-eqz v2, :cond_0

    :try_start_2
    invoke-virtual {v2}, Ljava/io/FileOutputStream;->close()V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_0

    .line 413
    :catch_0
    :cond_0
    throw p0

    :catch_1
    if-eqz v2, :cond_1

    goto :goto_0

    :catch_2
    if-eqz v2, :cond_1

    goto :goto_0

    :catch_3
    if-eqz v2, :cond_1

    goto :goto_0

    :catch_4
    :cond_1
    :goto_1
    return-object v0
.end method

.method public encodeAsVcard()Landroid/net/Uri;
    .locals 6

    .line 428
    iget-object v0, p0, Lcom/android/camera/qrcode/encode/QRCodeEncoder;->contents:Ljava/lang/String;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return-object v1

    .line 432
    :cond_0
    iget-object v2, p0, Lcom/android/camera/qrcode/encode/QRCodeEncoder;->activity:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getCacheDir()Ljava/io/File;

    move-result-object v2

    .line 433
    invoke-virtual {v2}, Ljava/io/File;->mkdirs()Z

    .line 434
    new-instance v3, Ljava/io/File;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v5, p0, Lcom/android/camera/qrcode/encode/QRCodeEncoder;->fileName:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, ".vcf"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v2, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 437
    :try_start_0
    new-instance v2, Ljava/io/BufferedWriter;

    new-instance v4, Ljava/io/OutputStreamWriter;

    new-instance v5, Ljava/io/FileOutputStream;

    invoke-direct {v5, v3}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    invoke-direct {v4, v5}, Ljava/io/OutputStreamWriter;-><init>(Ljava/io/OutputStream;)V

    invoke-direct {v2, v4}, Ljava/io/BufferedWriter;-><init>(Ljava/io/Writer;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_2
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 439
    :try_start_1
    invoke-virtual {v2, v0}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    .line 440
    invoke-virtual {v2}, Ljava/io/Writer;->flush()V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 445
    :try_start_2
    invoke-virtual {v2}, Ljava/io/Writer;->close()V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_3

    goto :goto_2

    :catchall_0
    move-exception p0

    move-object v1, v2

    goto :goto_0

    :catch_0
    move-object v1, v2

    goto :goto_1

    :catchall_1
    move-exception p0

    :goto_0
    :try_start_3
    invoke-virtual {v1}, Ljava/io/Writer;->close()V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_1

    .line 448
    :catch_1
    throw p0

    .line 445
    :catch_2
    :goto_1
    :try_start_4
    invoke-virtual {v1}, Ljava/io/Writer;->close()V
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_3

    .line 449
    :catch_3
    :goto_2
    iget-object p0, p0, Lcom/android/camera/qrcode/encode/QRCodeEncoder;->activity:Landroid/content/Context;

    const v0, 0x7f12026d

    .line 450
    invoke-virtual {p0, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    .line 449
    invoke-static {p0, v0, v3}, Landroidx/core/content/FileProvider;->getUriForFile(Landroid/content/Context;Ljava/lang/String;Ljava/io/File;)Landroid/net/Uri;

    move-result-object p0

    return-object p0
.end method

.method public getContents()Ljava/lang/String;
    .locals 0

    .line 96
    iget-object p0, p0, Lcom/android/camera/qrcode/encode/QRCodeEncoder;->contents:Ljava/lang/String;

    return-object p0
.end method
