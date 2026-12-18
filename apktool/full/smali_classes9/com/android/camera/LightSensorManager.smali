.class public Lcom/android/camera/LightSensorManager;
.super Ljava/lang/Object;
.source "LightSensorManager.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/camera/LightSensorManager$LightSensorManagerListener;,
        Lcom/android/camera/LightSensorManager$LightSensorListener;
    }
.end annotation


# static fields
.field private static final DEBUG:Z = true

.field private static final LUX_LEVEL_TO_BRIGHTNESS_RATIO:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private static final LUX_LEVEL_TO_LUX_NUM:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private static final TAG:Ljava/lang/String; = "CAM_LightSensor"

.field private static instance:Lcom/android/camera/LightSensorManager;


# instance fields
.field private final DOWN_VALUE:I

.field private final LUX_COUNT_DEFAULT:I

.field private LUX_MAX:I

.field private LUX_VALUE:[Ljava/lang/String;

.field private final UP_VALUE:I

.field private luxCount:I

.field private mCurrentLuxLevel:I

.field private mHasStarted:Z

.field private mLightSensorListener:Lcom/android/camera/LightSensorManager$LightSensorListener;

.field mListener:Lcom/android/camera/LightSensorManager$LightSensorManagerListener;

.field private mSensorManager:Landroid/hardware/SensorManager;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 30
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcom/android/camera/LightSensorManager;->LUX_LEVEL_TO_LUX_NUM:Ljava/util/HashMap;

    .line 33
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcom/android/camera/LightSensorManager;->LUX_LEVEL_TO_BRIGHTNESS_RATIO:Ljava/util/HashMap;

    return-void
.end method

.method private constructor <init>()V
    .locals 2

    .line 42
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 24
    iput-boolean v0, p0, Lcom/android/camera/LightSensorManager;->mHasStarted:Z

    const/16 v1, 0xd

    .line 26
    iput v1, p0, Lcom/android/camera/LightSensorManager;->LUX_MAX:I

    .line 35
    iput v0, p0, Lcom/android/camera/LightSensorManager;->mCurrentLuxLevel:I

    const/16 v0, 0xa

    .line 36
    iput v0, p0, Lcom/android/camera/LightSensorManager;->LUX_COUNT_DEFAULT:I

    .line 37
    iput v0, p0, Lcom/android/camera/LightSensorManager;->luxCount:I

    const/4 v0, 0x7

    .line 38
    iput v0, p0, Lcom/android/camera/LightSensorManager;->DOWN_VALUE:I

    const/16 v0, 0xc

    .line 39
    iput v0, p0, Lcom/android/camera/LightSensorManager;->UP_VALUE:I

    return-void
.end method

.method static synthetic access$200(Lcom/android/camera/LightSensorManager;)I
    .locals 0

    .line 16
    iget p0, p0, Lcom/android/camera/LightSensorManager;->mCurrentLuxLevel:I

    return p0
.end method

.method static synthetic access$202(Lcom/android/camera/LightSensorManager;I)I
    .locals 0

    .line 16
    iput p1, p0, Lcom/android/camera/LightSensorManager;->mCurrentLuxLevel:I

    return p1
.end method

.method static synthetic access$300(Lcom/android/camera/LightSensorManager;)I
    .locals 0

    .line 16
    iget p0, p0, Lcom/android/camera/LightSensorManager;->LUX_MAX:I

    return p0
.end method

.method static synthetic access$400()Ljava/util/HashMap;
    .locals 1

    .line 16
    sget-object v0, Lcom/android/camera/LightSensorManager;->LUX_LEVEL_TO_LUX_NUM:Ljava/util/HashMap;

    return-object v0
.end method

.method static synthetic access$500(Lcom/android/camera/LightSensorManager;)I
    .locals 0

    .line 16
    iget p0, p0, Lcom/android/camera/LightSensorManager;->luxCount:I

    return p0
.end method

.method static synthetic access$502(Lcom/android/camera/LightSensorManager;I)I
    .locals 0

    .line 16
    iput p1, p0, Lcom/android/camera/LightSensorManager;->luxCount:I

    return p1
.end method

.method static synthetic access$508(Lcom/android/camera/LightSensorManager;)I
    .locals 2

    .line 16
    iget v0, p0, Lcom/android/camera/LightSensorManager;->luxCount:I

    add-int/lit8 v1, v0, 0x1

    iput v1, p0, Lcom/android/camera/LightSensorManager;->luxCount:I

    return v0
.end method

.method static synthetic access$510(Lcom/android/camera/LightSensorManager;)I
    .locals 2

    .line 16
    iget v0, p0, Lcom/android/camera/LightSensorManager;->luxCount:I

    add-int/lit8 v1, v0, -0x1

    iput v1, p0, Lcom/android/camera/LightSensorManager;->luxCount:I

    return v0
.end method

.method static synthetic access$600()Ljava/util/HashMap;
    .locals 1

    .line 16
    sget-object v0, Lcom/android/camera/LightSensorManager;->LUX_LEVEL_TO_BRIGHTNESS_RATIO:Ljava/util/HashMap;

    return-object v0
.end method

.method public static getInstance()Lcom/android/camera/LightSensorManager;
    .locals 1

    .line 46
    sget-object v0, Lcom/android/camera/LightSensorManager;->instance:Lcom/android/camera/LightSensorManager;

    if-nez v0, :cond_0

    .line 47
    new-instance v0, Lcom/android/camera/LightSensorManager;

    invoke-direct {v0}, Lcom/android/camera/LightSensorManager;-><init>()V

    sput-object v0, Lcom/android/camera/LightSensorManager;->instance:Lcom/android/camera/LightSensorManager;

    .line 49
    :cond_0
    sget-object v0, Lcom/android/camera/LightSensorManager;->instance:Lcom/android/camera/LightSensorManager;

    return-object v0
.end method

.method public static parseFloatSafely(Ljava/lang/String;F)F
    .locals 0

    if-nez p0, :cond_0

    return p1

    .line 162
    :cond_0
    :try_start_0
    invoke-static {p0}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result p0
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    return p0

    :catch_0
    return p1
.end method

.method public static parseIntSafely(Ljava/lang/String;I)I
    .locals 0

    if-nez p0, :cond_0

    return p1

    .line 171
    :cond_0
    :try_start_0
    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    return p0

    :catch_0
    return p1
.end method


# virtual methods
.method public getLux()F
    .locals 0

    .line 95
    iget-object p0, p0, Lcom/android/camera/LightSensorManager;->mLightSensorListener:Lcom/android/camera/LightSensorManager$LightSensorListener;

    if-eqz p0, :cond_0

    .line 96
    invoke-static {p0}, Lcom/android/camera/LightSensorManager$LightSensorListener;->access$100(Lcom/android/camera/LightSensorManager$LightSensorListener;)F

    move-result p0

    return p0

    :cond_0
    const/high16 p0, -0x40800000    # -1.0f

    return p0
.end method

.method public getScreenBrightness()I
    .locals 5

    .line 102
    invoke-virtual {p0}, Lcom/android/camera/LightSensorManager;->getLux()F

    move-result v0

    const/4 v1, 0x0

    move v2, v1

    .line 104
    :goto_0
    iget v3, p0, Lcom/android/camera/LightSensorManager;->LUX_MAX:I

    if-ge v2, v3, :cond_2

    .line 105
    sget-object v3, Lcom/android/camera/LightSensorManager;->LUX_LEVEL_TO_LUX_NUM:Ljava/util/HashMap;

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Integer;

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    int-to-float v4, v4

    cmpg-float v4, v0, v4

    if-gez v4, :cond_0

    if-eqz v2, :cond_2

    move v1, v2

    goto :goto_1

    .line 110
    :cond_0
    iget v4, p0, Lcom/android/camera/LightSensorManager;->LUX_MAX:I

    add-int/lit8 v4, v4, -0x1

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    int-to-float v3, v3

    cmpl-float v3, v0, v3

    if-ltz v3, :cond_1

    .line 111
    iget p0, p0, Lcom/android/camera/LightSensorManager;->LUX_MAX:I

    add-int/lit8 v0, p0, -0x1

    if-eqz v0, :cond_2

    add-int/lit8 v1, p0, -0x1

    goto :goto_1

    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 117
    :cond_2
    :goto_1
    sget-object p0, Lcom/android/camera/LightSensorManager;->LUX_LEVEL_TO_BRIGHTNESS_RATIO:Ljava/util/HashMap;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    return p0
.end method

.method public init(Landroid/content/Context;)V
    .locals 5

    .line 53
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f030019

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/android/camera/LightSensorManager;->LUX_VALUE:[Ljava/lang/String;

    .line 55
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const v0, 0x7f030018

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object p1

    .line 57
    iget-object v0, p0, Lcom/android/camera/LightSensorManager;->LUX_VALUE:[Ljava/lang/String;

    array-length v0, v0

    iput v0, p0, Lcom/android/camera/LightSensorManager;->LUX_MAX:I

    const/4 v0, 0x0

    .line 58
    :goto_0
    iget v1, p0, Lcom/android/camera/LightSensorManager;->LUX_MAX:I

    if-ge v0, v1, :cond_0

    .line 59
    sget-object v1, Lcom/android/camera/LightSensorManager;->LUX_LEVEL_TO_LUX_NUM:Ljava/util/HashMap;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    iget-object v3, p0, Lcom/android/camera/LightSensorManager;->LUX_VALUE:[Ljava/lang/String;

    aget-object v3, v3, v0

    const/16 v4, 0x9c

    invoke-static {v3, v4}, Lcom/android/camera/LightSensorManager;->parseIntSafely(Ljava/lang/String;I)I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 60
    sget-object v1, Lcom/android/camera/LightSensorManager;->LUX_LEVEL_TO_BRIGHTNESS_RATIO:Ljava/util/HashMap;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    aget-object v3, p1, v0

    invoke-static {v3, v4}, Lcom/android/camera/LightSensorManager;->parseIntSafely(Ljava/lang/String;I)I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public setLightSensorManagerListener(Lcom/android/camera/LightSensorManager$LightSensorManagerListener;)V
    .locals 0

    .line 69
    iput-object p1, p0, Lcom/android/camera/LightSensorManager;->mListener:Lcom/android/camera/LightSensorManager$LightSensorManagerListener;

    return-void
.end method

.method public start(Landroid/content/Context;)V
    .locals 2

    .line 73
    iget-boolean v0, p0, Lcom/android/camera/LightSensorManager;->mHasStarted:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x1

    .line 76
    iput-boolean v0, p0, Lcom/android/camera/LightSensorManager;->mHasStarted:Z

    .line 77
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    const-string v0, "sensor"

    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/hardware/SensorManager;

    iput-object p1, p0, Lcom/android/camera/LightSensorManager;->mSensorManager:Landroid/hardware/SensorManager;

    const/4 v0, 0x5

    .line 78
    invoke-virtual {p1, v0}, Landroid/hardware/SensorManager;->getDefaultSensor(I)Landroid/hardware/Sensor;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 80
    new-instance v0, Lcom/android/camera/LightSensorManager$LightSensorListener;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/android/camera/LightSensorManager$LightSensorListener;-><init>(Lcom/android/camera/LightSensorManager;Lcom/android/camera/LightSensorManager$1;)V

    iput-object v0, p0, Lcom/android/camera/LightSensorManager;->mLightSensorListener:Lcom/android/camera/LightSensorManager$LightSensorListener;

    .line 81
    iget-object p0, p0, Lcom/android/camera/LightSensorManager;->mSensorManager:Landroid/hardware/SensorManager;

    const/4 v1, 0x3

    invoke-virtual {p0, v0, p1, v1}, Landroid/hardware/SensorManager;->registerListener(Landroid/hardware/SensorEventListener;Landroid/hardware/Sensor;I)Z

    :cond_1
    return-void
.end method

.method public stop()V
    .locals 2

    .line 86
    iget-boolean v0, p0, Lcom/android/camera/LightSensorManager;->mHasStarted:Z

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/android/camera/LightSensorManager;->mSensorManager:Landroid/hardware/SensorManager;

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    .line 89
    iput-boolean v1, p0, Lcom/android/camera/LightSensorManager;->mHasStarted:Z

    .line 90
    iput v1, p0, Lcom/android/camera/LightSensorManager;->mCurrentLuxLevel:I

    .line 91
    iget-object p0, p0, Lcom/android/camera/LightSensorManager;->mLightSensorListener:Lcom/android/camera/LightSensorManager$LightSensorListener;

    invoke-virtual {v0, p0}, Landroid/hardware/SensorManager;->unregisterListener(Landroid/hardware/SensorEventListener;)V

    :cond_1
    :goto_0
    return-void
.end method
