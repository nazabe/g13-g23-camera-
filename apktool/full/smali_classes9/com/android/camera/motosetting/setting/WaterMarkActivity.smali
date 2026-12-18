.class public Lcom/android/camera/motosetting/setting/WaterMarkActivity;
.super Landroidx/appcompat/app/AppCompatActivity;
.source "WaterMarkActivity.java"


# static fields
.field public static final DATE_FORMAT_12:Ljava/lang/String; = "dMMMyyyyhm"

.field public static final DATE_FORMAT_24:Ljava/lang/String; = "dMMMyyyyHm"

.field public static final DATE_FORMAT_24_SHORT:Ljava/lang/String; = "dMMyyyyHm"

.field public static final DAY_FORMAT_DOUBLE:Ljava/lang/String; = "dd"

.field public static final DAY_FORMAT_SINGLE:Ljava/lang/String; = "d"

.field public static final MONTH_FORMAT_DOUBLE:Ljava/lang/String; = "MM"

.field public static final MONTH_FORMAT_SINGLE:Ljava/lang/String; = "M"

.field public static final MONTH_FORMAT_TRIPLE:Ljava/lang/String; = "MMM"

.field private static final TAG:Ljava/lang/String; = "CAM_WaterMarkActivity"


# instance fields
.field private DEVICES_TITLE:Ljava/lang/String;

.field private DEVICES_TITLE_PR:Ljava/lang/String;

.field private devicesLl:Landroid/widget/LinearLayout;

.field private devicesTb:Landroid/widget/Switch;

.field imageDraws:[I

.field private imageSlideshow:Lcom/android/camera/motosetting/entity/ImageSlideshow;

.field private isDevicesOpen:Ljava/lang/Boolean;

.field private isTimeStampOpen:Ljava/lang/Boolean;

.field private signEt:Lcom/android/camera/motosetting/entity/DeplayInputCharacterLenghtEditText;

.field private timeStampLl:Landroid/widget/LinearLayout;

.field private timeStampTb:Landroid/widget/Switch;


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 27
    invoke-direct {p0}, Landroidx/appcompat/app/AppCompatActivity;-><init>()V

    const-string v0, "shot on moto g82 5G"

    .line 29
    iput-object v0, p0, Lcom/android/camera/motosetting/setting/WaterMarkActivity;->DEVICES_TITLE:Ljava/lang/String;

    const-string v0, "shot on "

    .line 30
    iput-object v0, p0, Lcom/android/camera/motosetting/setting/WaterMarkActivity;->DEVICES_TITLE_PR:Ljava/lang/String;

    .line 37
    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    iput-object v0, p0, Lcom/android/camera/motosetting/setting/WaterMarkActivity;->isDevicesOpen:Ljava/lang/Boolean;

    .line 38
    iput-object v0, p0, Lcom/android/camera/motosetting/setting/WaterMarkActivity;->isTimeStampOpen:Ljava/lang/Boolean;

    const v0, 0x7f08058e

    const v1, 0x7f080448

    .line 47
    filled-new-array {v0, v1}, [I

    move-result-object v0

    iput-object v0, p0, Lcom/android/camera/motosetting/setting/WaterMarkActivity;->imageDraws:[I

    return-void
.end method

.method static synthetic access$000(Lcom/android/camera/motosetting/setting/WaterMarkActivity;)Lcom/android/camera/motosetting/entity/ImageSlideshow;
    .locals 0

    .line 27
    iget-object p0, p0, Lcom/android/camera/motosetting/setting/WaterMarkActivity;->imageSlideshow:Lcom/android/camera/motosetting/entity/ImageSlideshow;

    return-object p0
.end method

.method static synthetic access$100(Lcom/android/camera/motosetting/setting/WaterMarkActivity;Ljava/lang/String;)V
    .locals 0

    .line 27
    invoke-direct {p0, p1}, Lcom/android/camera/motosetting/setting/WaterMarkActivity;->setSignatureString(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$200(Lcom/android/camera/motosetting/setting/WaterMarkActivity;)Landroid/widget/Switch;
    .locals 0

    .line 27
    iget-object p0, p0, Lcom/android/camera/motosetting/setting/WaterMarkActivity;->devicesTb:Landroid/widget/Switch;

    return-object p0
.end method

.method static synthetic access$300(Lcom/android/camera/motosetting/setting/WaterMarkActivity;)Ljava/lang/Boolean;
    .locals 0

    .line 27
    iget-object p0, p0, Lcom/android/camera/motosetting/setting/WaterMarkActivity;->isDevicesOpen:Ljava/lang/Boolean;

    return-object p0
.end method

.method static synthetic access$302(Lcom/android/camera/motosetting/setting/WaterMarkActivity;Ljava/lang/Boolean;)Ljava/lang/Boolean;
    .locals 0

    .line 27
    iput-object p1, p0, Lcom/android/camera/motosetting/setting/WaterMarkActivity;->isDevicesOpen:Ljava/lang/Boolean;

    return-object p1
.end method

.method static synthetic access$400(Lcom/android/camera/motosetting/setting/WaterMarkActivity;)Ljava/lang/String;
    .locals 0

    .line 27
    iget-object p0, p0, Lcom/android/camera/motosetting/setting/WaterMarkActivity;->DEVICES_TITLE:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$500(Lcom/android/camera/motosetting/setting/WaterMarkActivity;)Lcom/android/camera/motosetting/entity/DeplayInputCharacterLenghtEditText;
    .locals 0

    .line 27
    iget-object p0, p0, Lcom/android/camera/motosetting/setting/WaterMarkActivity;->signEt:Lcom/android/camera/motosetting/entity/DeplayInputCharacterLenghtEditText;

    return-object p0
.end method

.method static synthetic access$600(Lcom/android/camera/motosetting/setting/WaterMarkActivity;)Ljava/lang/String;
    .locals 0

    .line 27
    invoke-direct {p0}, Lcom/android/camera/motosetting/setting/WaterMarkActivity;->getDataStr()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$700(Lcom/android/camera/motosetting/setting/WaterMarkActivity;)Landroid/widget/Switch;
    .locals 0

    .line 27
    iget-object p0, p0, Lcom/android/camera/motosetting/setting/WaterMarkActivity;->timeStampTb:Landroid/widget/Switch;

    return-object p0
.end method

.method static synthetic access$800(Lcom/android/camera/motosetting/setting/WaterMarkActivity;)Ljava/lang/Boolean;
    .locals 0

    .line 27
    iget-object p0, p0, Lcom/android/camera/motosetting/setting/WaterMarkActivity;->isTimeStampOpen:Ljava/lang/Boolean;

    return-object p0
.end method

.method static synthetic access$802(Lcom/android/camera/motosetting/setting/WaterMarkActivity;Ljava/lang/Boolean;)Ljava/lang/Boolean;
    .locals 0

    .line 27
    iput-object p1, p0, Lcom/android/camera/motosetting/setting/WaterMarkActivity;->isTimeStampOpen:Ljava/lang/Boolean;

    return-object p1
.end method

.method private getDataStr()Ljava/lang/String;
    .locals 2

    .line 244
    new-instance p0, Ljava/util/Date;

    invoke-direct {p0}, Ljava/util/Date;-><init>()V

    const-wide/16 v0, 0x0

    .line 246
    invoke-static {v0, v1}, Lcom/android/camera/motosetting/setting/WaterMarkActivity;->getTimestampString(J)Ljava/lang/String;

    move-result-object p0

    .line 247
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "dateString = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "CAM_WaterMarkActivity"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-object p0
.end method

.method private getSignatureString()Ljava/lang/String;
    .locals 2

    .line 191
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 192
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object p0

    const-string v0, "pref_camera2_signature_watermark_key"

    invoke-virtual {p0, v0}, Lcom/android/camera/SettingsManager;->getValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    .line 194
    :goto_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "getSignatureString value = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "CAM_WaterMarkActivity"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-object p0
.end method

.method public static getTimestampString(J)Ljava/lang/String;
    .locals 6

    .line 206
    sget-object v0, Lcom/android/camera/Util;->mGlobalContext:Landroid/content/Context;

    invoke-static {v0}, Landroid/text/format/DateFormat;->is24HourFormat(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "dMMMyyyyHm"

    goto :goto_0

    :cond_0
    const-string v0, "dMMMyyyyhm"

    .line 207
    :goto_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "str0 = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "CAM_WaterMarkActivity"

    invoke-static {v2, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 209
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v1

    invoke-static {v1, v0}, Landroid/text/format/DateFormat;->getBestDateTimePattern(Ljava/util/Locale;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 210
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "bestDateTimePattern1 = "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const-string v1, "MM"

    .line 212
    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    const-string v4, "dd"

    if-eqz v3, :cond_1

    const-string v3, "MMM"

    .line 214
    invoke-virtual {v0, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_1

    const-string v3, "d"

    .line 216
    invoke-virtual {v0, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_1

    .line 218
    invoke-virtual {v0, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_1

    .line 219
    invoke-virtual {v0, v3, v4}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    .line 225
    :cond_1
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "formatTime2 = "

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const-string v3, "M"

    .line 226
    invoke-virtual {v0, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_2

    .line 228
    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_2

    .line 230
    invoke-virtual {v0, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_2

    .line 231
    invoke-virtual {v0, v3, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    :cond_2
    const-wide/16 v3, 0x0

    cmp-long v1, p0, v3

    if-gtz v1, :cond_3

    .line 236
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p0

    .line 237
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "timestamp3 = "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0, p1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 239
    :cond_3
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "DateFormat.format(formatTime, timestamp).toString() = "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v0, p0, p1}, Landroid/text/format/DateFormat;->format(Ljava/lang/CharSequence;J)Ljava/lang/CharSequence;

    move-result-object v3

    invoke-interface {v3}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 240
    invoke-static {v0, p0, p1}, Landroid/text/format/DateFormat;->format(Ljava/lang/CharSequence;J)Ljava/lang/CharSequence;

    move-result-object p0

    invoke-interface {p0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private initData()V
    .locals 5

    .line 163
    iget-object v0, p0, Lcom/android/camera/motosetting/setting/WaterMarkActivity;->imageSlideshow:Lcom/android/camera/motosetting/entity/ImageSlideshow;

    iget-object v1, p0, Lcom/android/camera/motosetting/setting/WaterMarkActivity;->imageDraws:[I

    const/4 v2, 0x0

    aget v1, v1, v2

    iget-object v2, p0, Lcom/android/camera/motosetting/setting/WaterMarkActivity;->DEVICES_TITLE:Ljava/lang/String;

    iget-object v3, p0, Lcom/android/camera/motosetting/setting/WaterMarkActivity;->signEt:Lcom/android/camera/motosetting/entity/DeplayInputCharacterLenghtEditText;

    invoke-virtual {v3}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    invoke-direct {p0}, Lcom/android/camera/motosetting/setting/WaterMarkActivity;->getDataStr()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v1, v2, v3, v4}, Lcom/android/camera/motosetting/entity/ImageSlideshow;->addImageBeanInfo(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 164
    iget-object v0, p0, Lcom/android/camera/motosetting/setting/WaterMarkActivity;->isDevicesOpen:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 165
    iget-object v0, p0, Lcom/android/camera/motosetting/setting/WaterMarkActivity;->imageSlideshow:Lcom/android/camera/motosetting/entity/ImageSlideshow;

    iget-object v1, p0, Lcom/android/camera/motosetting/setting/WaterMarkActivity;->imageDraws:[I

    const/4 v2, 0x1

    aget v1, v1, v2

    iget-object v2, p0, Lcom/android/camera/motosetting/setting/WaterMarkActivity;->DEVICES_TITLE:Ljava/lang/String;

    iget-object v3, p0, Lcom/android/camera/motosetting/setting/WaterMarkActivity;->signEt:Lcom/android/camera/motosetting/entity/DeplayInputCharacterLenghtEditText;

    invoke-virtual {v3}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    invoke-direct {p0}, Lcom/android/camera/motosetting/setting/WaterMarkActivity;->getDataStr()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v1, v2, v3, v4}, Lcom/android/camera/motosetting/entity/ImageSlideshow;->addImageBeanInfo(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 168
    :cond_0
    iget-object v0, p0, Lcom/android/camera/motosetting/setting/WaterMarkActivity;->imageSlideshow:Lcom/android/camera/motosetting/entity/ImageSlideshow;

    const/16 v1, 0xc

    invoke-virtual {v0, v1}, Lcom/android/camera/motosetting/entity/ImageSlideshow;->setDotSpace(I)V

    .line 169
    iget-object v0, p0, Lcom/android/camera/motosetting/setting/WaterMarkActivity;->imageSlideshow:Lcom/android/camera/motosetting/entity/ImageSlideshow;

    const/4 v1, 0x6

    invoke-virtual {v0, v1}, Lcom/android/camera/motosetting/entity/ImageSlideshow;->setDotSize(I)V

    .line 170
    iget-object v0, p0, Lcom/android/camera/motosetting/setting/WaterMarkActivity;->imageSlideshow:Lcom/android/camera/motosetting/entity/ImageSlideshow;

    const/16 v1, 0xbb8

    invoke-virtual {v0, v1}, Lcom/android/camera/motosetting/entity/ImageSlideshow;->setDelay(I)V

    .line 171
    iget-object p0, p0, Lcom/android/camera/motosetting/setting/WaterMarkActivity;->imageSlideshow:Lcom/android/camera/motosetting/entity/ImageSlideshow;

    invoke-virtual {p0}, Lcom/android/camera/motosetting/entity/ImageSlideshow;->commit()V

    return-void
.end method

.method private initView()V
    .locals 3

    const v0, 0x7f090197

    .line 75
    invoke-virtual {p0, v0}, Landroidx/appcompat/app/AppCompatActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/android/camera/motosetting/entity/ImageSlideshow;

    iput-object v0, p0, Lcom/android/camera/motosetting/setting/WaterMarkActivity;->imageSlideshow:Lcom/android/camera/motosetting/entity/ImageSlideshow;

    const v0, 0x7f09030e

    .line 76
    invoke-virtual {p0, v0}, Landroidx/appcompat/app/AppCompatActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/android/camera/motosetting/entity/DeplayInputCharacterLenghtEditText;

    iput-object v0, p0, Lcom/android/camera/motosetting/setting/WaterMarkActivity;->signEt:Lcom/android/camera/motosetting/entity/DeplayInputCharacterLenghtEditText;

    const v0, 0x7f0900f7

    .line 77
    invoke-virtual {p0, v0}, Landroidx/appcompat/app/AppCompatActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Switch;

    iput-object v0, p0, Lcom/android/camera/motosetting/setting/WaterMarkActivity;->devicesTb:Landroid/widget/Switch;

    const v0, 0x7f090377

    .line 78
    invoke-virtual {p0, v0}, Landroidx/appcompat/app/AppCompatActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Switch;

    iput-object v0, p0, Lcom/android/camera/motosetting/setting/WaterMarkActivity;->timeStampTb:Landroid/widget/Switch;

    const v0, 0x7f0900f6

    .line 79
    invoke-virtual {p0, v0}, Landroidx/appcompat/app/AppCompatActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lcom/android/camera/motosetting/setting/WaterMarkActivity;->devicesLl:Landroid/widget/LinearLayout;

    const v0, 0x7f090376

    .line 80
    invoke-virtual {p0, v0}, Landroidx/appcompat/app/AppCompatActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lcom/android/camera/motosetting/setting/WaterMarkActivity;->timeStampLl:Landroid/widget/LinearLayout;

    const/16 v0, 0x2bd

    .line 82
    invoke-static {p0, v0}, Lcom/android/camera/motosetting/utils/SettingUtils;->getSettingValueByItemID(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object v0

    const-string v1, "on"

    if-eqz v0, :cond_0

    .line 85
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    iput-object v0, p0, Lcom/android/camera/motosetting/setting/WaterMarkActivity;->isDevicesOpen:Ljava/lang/Boolean;

    goto :goto_0

    .line 87
    :cond_0
    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    iput-object v0, p0, Lcom/android/camera/motosetting/setting/WaterMarkActivity;->isDevicesOpen:Ljava/lang/Boolean;

    .line 89
    :goto_0
    iget-object v0, p0, Lcom/android/camera/motosetting/setting/WaterMarkActivity;->devicesTb:Landroid/widget/Switch;

    iget-object v2, p0, Lcom/android/camera/motosetting/setting/WaterMarkActivity;->isDevicesOpen:Ljava/lang/Boolean;

    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    invoke-virtual {v0, v2}, Landroid/widget/Switch;->setChecked(Z)V

    .line 90
    iget-object v0, p0, Lcom/android/camera/motosetting/setting/WaterMarkActivity;->imageSlideshow:Lcom/android/camera/motosetting/entity/ImageSlideshow;

    iget-object v2, p0, Lcom/android/camera/motosetting/setting/WaterMarkActivity;->isDevicesOpen:Ljava/lang/Boolean;

    invoke-virtual {v0, v2}, Lcom/android/camera/motosetting/entity/ImageSlideshow;->setDeviceTvShow(Ljava/lang/Boolean;)V

    const/16 v0, 0x2be

    .line 92
    invoke-static {p0, v0}, Lcom/android/camera/motosetting/utils/SettingUtils;->getSettingValueByItemID(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 95
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    iput-object v0, p0, Lcom/android/camera/motosetting/setting/WaterMarkActivity;->isTimeStampOpen:Ljava/lang/Boolean;

    goto :goto_1

    .line 97
    :cond_1
    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    iput-object v0, p0, Lcom/android/camera/motosetting/setting/WaterMarkActivity;->isTimeStampOpen:Ljava/lang/Boolean;

    .line 99
    :goto_1
    iget-object v0, p0, Lcom/android/camera/motosetting/setting/WaterMarkActivity;->timeStampTb:Landroid/widget/Switch;

    iget-object v1, p0, Lcom/android/camera/motosetting/setting/WaterMarkActivity;->isTimeStampOpen:Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/Switch;->setChecked(Z)V

    .line 100
    iget-object v0, p0, Lcom/android/camera/motosetting/setting/WaterMarkActivity;->imageSlideshow:Lcom/android/camera/motosetting/entity/ImageSlideshow;

    iget-object v1, p0, Lcom/android/camera/motosetting/setting/WaterMarkActivity;->isTimeStampOpen:Ljava/lang/Boolean;

    invoke-virtual {v0, v1}, Lcom/android/camera/motosetting/entity/ImageSlideshow;->setTimeStampTvShow(Ljava/lang/Boolean;)V

    .line 102
    invoke-direct {p0}, Lcom/android/camera/motosetting/setting/WaterMarkActivity;->getSignatureString()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 103
    iget-object v1, p0, Lcom/android/camera/motosetting/setting/WaterMarkActivity;->signEt:Lcom/android/camera/motosetting/entity/DeplayInputCharacterLenghtEditText;

    invoke-virtual {v1, v0}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 104
    :cond_2
    iget-object v0, p0, Lcom/android/camera/motosetting/setting/WaterMarkActivity;->imageSlideshow:Lcom/android/camera/motosetting/entity/ImageSlideshow;

    iget-object v1, p0, Lcom/android/camera/motosetting/setting/WaterMarkActivity;->signEt:Lcom/android/camera/motosetting/entity/DeplayInputCharacterLenghtEditText;

    invoke-virtual {v1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/camera/motosetting/entity/ImageSlideshow;->setSignText(Ljava/lang/String;)V

    .line 105
    iget-object v0, p0, Lcom/android/camera/motosetting/setting/WaterMarkActivity;->signEt:Lcom/android/camera/motosetting/entity/DeplayInputCharacterLenghtEditText;

    iget-object v1, p0, Lcom/android/camera/motosetting/setting/WaterMarkActivity;->isDevicesOpen:Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setEnabled(Z)V

    .line 107
    iget-object v0, p0, Lcom/android/camera/motosetting/setting/WaterMarkActivity;->signEt:Lcom/android/camera/motosetting/entity/DeplayInputCharacterLenghtEditText;

    new-instance v1, Lcom/android/camera/motosetting/setting/WaterMarkActivity$1;

    invoke-direct {v1, p0}, Lcom/android/camera/motosetting/setting/WaterMarkActivity$1;-><init>(Lcom/android/camera/motosetting/setting/WaterMarkActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->addTextChangedListener(Landroid/text/TextWatcher;)V

    .line 126
    iget-object v0, p0, Lcom/android/camera/motosetting/setting/WaterMarkActivity;->devicesLl:Landroid/widget/LinearLayout;

    new-instance v1, Lcom/android/camera/motosetting/setting/WaterMarkActivity$2;

    invoke-direct {v1, p0}, Lcom/android/camera/motosetting/setting/WaterMarkActivity$2;-><init>(Lcom/android/camera/motosetting/setting/WaterMarkActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 147
    iget-object v0, p0, Lcom/android/camera/motosetting/setting/WaterMarkActivity;->timeStampLl:Landroid/widget/LinearLayout;

    new-instance v1, Lcom/android/camera/motosetting/setting/WaterMarkActivity$3;

    invoke-direct {v1, p0}, Lcom/android/camera/motosetting/setting/WaterMarkActivity$3;-><init>(Lcom/android/camera/motosetting/setting/WaterMarkActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method private isZh()Z
    .locals 1

    .line 181
    invoke-virtual {p0}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object p0

    iget-object p0, p0, Landroid/content/res/Configuration;->locale:Ljava/util/Locale;

    .line 182
    invoke-virtual {p0}, Ljava/util/Locale;->getLanguage()Ljava/lang/String;

    move-result-object p0

    const-string v0, "zh"

    .line 183
    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method private setSignatureString(Ljava/lang/String;)V
    .locals 1

    .line 199
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 200
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object p0

    const-string v0, "pref_camera2_signature_watermark_key"

    invoke-virtual {p0, v0, p1}, Lcom/android/camera/SettingsManager;->setValue(Ljava/lang/String;Ljava/lang/String;)Z

    .line 202
    :cond_0
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "setSignatureString, value = "

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "CAM_WaterMarkActivity"

    invoke-static {p1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .locals 1

    .line 54
    invoke-super {p0, p1}, Landroidx/fragment/app/FragmentActivity;->onCreate(Landroid/os/Bundle;)V

    .line 55
    invoke-virtual {p0}, Landroidx/appcompat/app/AppCompatActivity;->getSupportActionBar()Landroidx/appcompat/app/ActionBar;

    move-result-object p1

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Landroidx/appcompat/app/ActionBar;->setDisplayHomeAsUpEnabled(Z)V

    const p1, 0x7f0c0020

    .line 56
    invoke-virtual {p0, p1}, Landroidx/appcompat/app/AppCompatActivity;->setContentView(I)V

    .line 57
    invoke-virtual {p0}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const v0, 0x7f1209b1

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p1

    sget-object v0, Landroid/os/Build;->MODEL:Ljava/lang/String;

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    invoke-static {p1, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/android/camera/motosetting/setting/WaterMarkActivity;->DEVICES_TITLE:Ljava/lang/String;

    .line 59
    invoke-direct {p0}, Lcom/android/camera/motosetting/setting/WaterMarkActivity;->initView()V

    .line 60
    invoke-direct {p0}, Lcom/android/camera/motosetting/setting/WaterMarkActivity;->initData()V

    return-void
.end method

.method protected onDestroy()V
    .locals 1

    .line 176
    iget-object v0, p0, Lcom/android/camera/motosetting/setting/WaterMarkActivity;->imageSlideshow:Lcom/android/camera/motosetting/entity/ImageSlideshow;

    invoke-virtual {v0}, Lcom/android/camera/motosetting/entity/ImageSlideshow;->releaseResource()V

    .line 177
    invoke-super {p0}, Landroidx/appcompat/app/AppCompatActivity;->onDestroy()V

    return-void
.end method

.method public onOptionsItemSelected(Landroid/view/MenuItem;)Z
    .locals 2

    .line 65
    invoke-interface {p1}, Landroid/view/MenuItem;->getItemId()I

    move-result v0

    const v1, 0x102002c

    if-eq v0, v1, :cond_0

    .line 70
    invoke-super {p0, p1}, Landroid/app/Activity;->onOptionsItemSelected(Landroid/view/MenuItem;)Z

    move-result p0

    return p0

    .line 67
    :cond_0
    invoke-virtual {p0}, Landroid/app/Activity;->finish()V

    .line 68
    invoke-super {p0, p1}, Landroid/app/Activity;->onOptionsItemSelected(Landroid/view/MenuItem;)Z

    move-result p0

    return p0
.end method
