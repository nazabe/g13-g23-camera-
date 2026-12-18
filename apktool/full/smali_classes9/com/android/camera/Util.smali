.class public Lcom/android/camera/Util;
.super Ljava/lang/Object;
.source "Util.java"


# static fields
.field public static mGlobalContext:Landroid/content/Context;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 7
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static closeSilently(Ljava/io/Closeable;)V
    .locals 0

    if-nez p0, :cond_0

    return-void

    .line 35
    :cond_0
    :try_start_0
    invoke-interface {p0}, Ljava/io/Closeable;->close()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method

.method public static isRtlLayout()Z
    .locals 2

    .line 42
    sget-object v0, Lcom/android/camera/Util;->mGlobalContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Configuration;->getLayoutDirection()I

    move-result v0

    const/4 v1, 0x1

    if-eq v0, v1, :cond_0

    const/4 v1, 0x0

    :cond_0
    return v1
.end method

.method public static roundToFour(I)I
    .locals 2

    if-gtz p0, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    const/4 v0, 0x4

    if-gt p0, v0, :cond_1

    move p0, v0

    goto :goto_0

    .line 22
    :cond_1
    rem-int/lit8 v1, p0, 0x4

    if-eqz v1, :cond_2

    sub-int/2addr v0, v1

    add-int/2addr p0, v0

    :cond_2
    :goto_0
    return p0
.end method

.method public static setGlobalContext(Landroid/content/Context;)V
    .locals 0

    .line 10
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    sput-object p0, Lcom/android/camera/Util;->mGlobalContext:Landroid/content/Context;

    return-void
.end method
