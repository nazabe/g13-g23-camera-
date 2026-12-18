.class public final Lcom/android/camera/qrcode/clipboard/ClipboardInterface;
.super Ljava/lang/Object;
.source "ClipboardInterface.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "ClipboardInterface"


# direct methods
.method static constructor <clinit>()V
    .locals 0

    .line 0
    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 34
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static copyText(Ljava/lang/CharSequence;Landroid/content/Context;)V
    .locals 2

    if-eqz p0, :cond_0

    .line 46
    :try_start_0
    invoke-static {p1}, Lcom/android/camera/qrcode/clipboard/ClipboardInterface;->getManager(Landroid/content/Context;)Landroid/content/ClipboardManager;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {v1, p0}, Landroid/content/ClipData;->newPlainText(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Landroid/content/ClipData;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroid/content/ClipboardManager;->setPrimaryClip(Landroid/content/ClipData;)V

    const p0, 0x7f1207cf

    .line 47
    invoke-virtual {p1, p0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p0

    const/4 v0, 0x0

    .line 48
    invoke-static {p1, p0, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V
    :try_end_0
    .catch Ljava/lang/NullPointerException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/IllegalStateException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    .line 51
    sget-object p1, Lcom/android/camera/qrcode/clipboard/ClipboardInterface;->TAG:Ljava/lang/String;

    const-string v0, "Clipboard bug"

    invoke-static {p1, v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_0
    :goto_0
    return-void
.end method

.method private static getManager(Landroid/content/Context;)Landroid/content/ClipboardManager;
    .locals 1

    const-string v0, "clipboard"

    .line 63
    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/content/ClipboardManager;

    return-object p0
.end method

.method public static getText(Landroid/content/Context;)Ljava/lang/CharSequence;
    .locals 2

    .line 38
    invoke-static {p0}, Lcom/android/camera/qrcode/clipboard/ClipboardInterface;->getManager(Landroid/content/Context;)Landroid/content/ClipboardManager;

    move-result-object v0

    .line 39
    invoke-virtual {v0}, Landroid/content/ClipboardManager;->getPrimaryClip()Landroid/content/ClipData;

    move-result-object v0

    .line 40
    invoke-static {p0}, Lcom/android/camera/qrcode/clipboard/ClipboardInterface;->hasText(Landroid/content/Context;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/content/ClipData;->getItemAt(I)Landroid/content/ClipData$Item;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/content/ClipData$Item;->coerceToText(Landroid/content/Context;)Ljava/lang/CharSequence;

    move-result-object p0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return-object p0
.end method

.method public static hasText(Landroid/content/Context;)Z
    .locals 0

    .line 57
    invoke-static {p0}, Lcom/android/camera/qrcode/clipboard/ClipboardInterface;->getManager(Landroid/content/Context;)Landroid/content/ClipboardManager;

    move-result-object p0

    .line 58
    invoke-virtual {p0}, Landroid/content/ClipboardManager;->getPrimaryClip()Landroid/content/ClipData;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 59
    invoke-virtual {p0}, Landroid/content/ClipData;->getItemCount()I

    move-result p0

    if-lez p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method
