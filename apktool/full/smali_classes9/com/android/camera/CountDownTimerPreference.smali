.class public Lcom/android/camera/CountDownTimerPreference;
.super Lcom/android/camera/IconListPreference;
.source "CountDownTimerPreference.java"


# static fields
.field private static final DURATIONS:[I


# direct methods
.method static constructor <clinit>()V
    .locals 3

    const/4 v0, 0x3

    const/16 v1, 0xa

    const/4 v2, 0x0

    .line 26
    filled-new-array {v2, v0, v1}, [I

    move-result-object v0

    sput-object v0, Lcom/android/camera/CountDownTimerPreference;->DURATIONS:[I

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    .line 30
    invoke-direct {p0, p1, p2}, Lcom/android/camera/IconListPreference;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 31
    invoke-direct {p0, p1}, Lcom/android/camera/CountDownTimerPreference;->initCountDownDurationChoices(Landroid/content/Context;)V

    return-void
.end method

.method private initCountDownDurationChoices(Landroid/content/Context;)V
    .locals 8

    .line 35
    sget-object v0, Lcom/android/camera/CountDownTimerPreference;->DURATIONS:[I

    array-length v1, v0

    new-array v1, v1, [Ljava/lang/CharSequence;

    .line 36
    array-length v0, v0

    new-array v0, v0, [Ljava/lang/CharSequence;

    const/4 v2, 0x0

    move v3, v2

    .line 37
    :goto_0
    sget-object v4, Lcom/android/camera/CountDownTimerPreference;->DURATIONS:[I

    array-length v5, v4

    if-ge v3, v5, :cond_1

    .line 38
    aget v5, v4, v3

    invoke-static {v5}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v5

    aput-object v5, v1, v3

    if-nez v3, :cond_0

    const v4, 0x7f12083d

    .line 40
    invoke-virtual {p1, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v4

    aput-object v4, v0, v2

    goto :goto_1

    .line 42
    :cond_0
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    aget v4, v4, v3

    .line 44
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    filled-new-array {v6}, [Ljava/lang/Object;

    move-result-object v6

    const v7, 0x7f100005

    .line 43
    invoke-virtual {v5, v7, v4, v6}, Landroid/content/res/Resources;->getQuantityString(II[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    aput-object v4, v0, v3

    :goto_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 47
    :cond_1
    invoke-virtual {p0, v0}, Lcom/android/camera/ListPreference;->setEntries([Ljava/lang/CharSequence;)V

    .line 48
    invoke-virtual {p0, v1}, Lcom/android/camera/ListPreference;->setEntryValues([Ljava/lang/CharSequence;)V

    return-void
.end method
