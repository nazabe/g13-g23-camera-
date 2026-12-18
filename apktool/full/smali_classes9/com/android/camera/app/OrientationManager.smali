.class public Lcom/android/camera/app/OrientationManager;
.super Ljava/lang/Object;
.source "OrientationManager.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/camera/app/OrientationManager$MyOrientationEventListener;
    }
.end annotation


# static fields
.field private static final ORIENTATION_HYSTERESIS:I = 0x5

.field private static final TAG:Ljava/lang/String; = "CAM_OrientationManager"


# instance fields
.field private mActivity:Landroid/app/Activity;

.field private mOrientationListener:Lcom/android/camera/app/OrientationManager$MyOrientationEventListener;


# direct methods
.method public constructor <init>(Landroid/app/Activity;)V
    .locals 1

    .line 40
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 41
    iput-object p1, p0, Lcom/android/camera/app/OrientationManager;->mActivity:Landroid/app/Activity;

    .line 42
    new-instance v0, Lcom/android/camera/app/OrientationManager$MyOrientationEventListener;

    invoke-direct {v0, p0, p1}, Lcom/android/camera/app/OrientationManager$MyOrientationEventListener;-><init>(Lcom/android/camera/app/OrientationManager;Landroid/content/Context;)V

    iput-object v0, p0, Lcom/android/camera/app/OrientationManager;->mOrientationListener:Lcom/android/camera/app/OrientationManager$MyOrientationEventListener;

    return-void
.end method

.method static synthetic access$000(II)I
    .locals 0

    .line 31
    invoke-static {p0, p1}, Lcom/android/camera/app/OrientationManager;->roundOrientation(II)I

    move-result p0

    return p0
.end method

.method private calculateCurrentScreenOrientation()I
    .locals 5

    .line 55
    invoke-virtual {p0}, Lcom/android/camera/app/OrientationManager;->getDisplayRotation()I

    move-result v0

    const/16 v1, 0xb4

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-ge v0, v1, :cond_0

    move v1, v3

    goto :goto_0

    :cond_0
    move v1, v2

    .line 58
    :goto_0
    iget-object p0, p0, Lcom/android/camera/app/OrientationManager;->mActivity:Landroid/app/Activity;

    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object p0

    iget p0, p0, Landroid/content/res/Configuration;->orientation:I

    const/4 v4, 0x2

    if-ne p0, v4, :cond_2

    if-eqz v1, :cond_1

    goto :goto_1

    :cond_1
    const/16 v2, 0x8

    :goto_1
    return v2

    :cond_2
    const/16 p0, 0x5a

    if-eq v0, p0, :cond_3

    const/16 p0, 0x10e

    if-ne v0, p0, :cond_4

    :cond_3
    xor-int/lit8 v1, v1, 0x1

    :cond_4
    if-eqz v1, :cond_5

    goto :goto_2

    :cond_5
    const/16 v3, 0x9

    :goto_2
    return v3
.end method

.method private static getDisplayRotation(Landroid/app/Activity;)I
    .locals 1

    .line 117
    invoke-virtual {p0}, Landroid/app/Activity;->getWindowManager()Landroid/view/WindowManager;

    move-result-object p0

    invoke-interface {p0}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object p0

    .line 118
    invoke-virtual {p0}, Landroid/view/Display;->getRotation()I

    move-result p0

    const/4 v0, 0x1

    if-eq p0, v0, :cond_2

    const/4 v0, 0x2

    if-eq p0, v0, :cond_1

    const/4 v0, 0x3

    if-eq p0, v0, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    const/16 p0, 0x10e

    return p0

    :cond_1
    const/16 p0, 0xb4

    return p0

    :cond_2
    const/16 p0, 0x5a

    return p0
.end method

.method private static roundOrientation(II)I
    .locals 3

    const/4 v0, -0x1

    const/4 v1, 0x1

    if-ne p1, v0, :cond_0

    goto :goto_0

    :cond_0
    sub-int v0, p0, p1

    .line 106
    invoke-static {v0}, Ljava/lang/Math;->abs(I)I

    move-result v0

    rsub-int v2, v0, 0x168

    .line 107
    invoke-static {v0, v2}, Ljava/lang/Math;->min(II)I

    move-result v0

    const/16 v2, 0x32

    if-lt v0, v2, :cond_1

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    move v1, v0

    :goto_0
    if-eqz v1, :cond_2

    add-int/lit8 p0, p0, 0x2d

    .line 111
    div-int/lit8 p0, p0, 0x5a

    mul-int/lit8 p0, p0, 0x5a

    rem-int/lit16 p0, p0, 0x168

    return p0

    :cond_2
    return p1
.end method


# virtual methods
.method public getCompensation()I
    .locals 0

    .line 0
    const/4 p0, 0x0

    return p0
.end method

.method public getDisplayRotation()I
    .locals 0

    .line 94
    iget-object p0, p0, Lcom/android/camera/app/OrientationManager;->mActivity:Landroid/app/Activity;

    invoke-static {p0}, Lcom/android/camera/app/OrientationManager;->getDisplayRotation(Landroid/app/Activity;)I

    move-result p0

    return p0
.end method

.method public pause()V
    .locals 0

    .line 51
    iget-object p0, p0, Lcom/android/camera/app/OrientationManager;->mOrientationListener:Lcom/android/camera/app/OrientationManager$MyOrientationEventListener;

    invoke-virtual {p0}, Landroid/view/OrientationEventListener;->disable()V

    return-void
.end method

.method public resume()V
    .locals 1

    .line 46
    iget-object v0, p0, Lcom/android/camera/app/OrientationManager;->mActivity:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->getContentResolver()Landroid/content/ContentResolver;

    .line 47
    iget-object p0, p0, Lcom/android/camera/app/OrientationManager;->mOrientationListener:Lcom/android/camera/app/OrientationManager$MyOrientationEventListener;

    invoke-virtual {p0}, Landroid/view/OrientationEventListener;->enable()V

    return-void
.end method
