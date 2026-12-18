.class synthetic Lcom/android/camera/WideAnglePanoramaModuleProxy$3;
.super Ljava/lang/Object;
.source "WideAnglePanoramaModuleProxy.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/camera/WideAnglePanoramaModuleProxy;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1008
    name = null
.end annotation


# static fields
.field static final synthetic $SwitchMap$com$morphoinc$app$sdk$MorphoPanoramaImageFormat$ImageType:[I


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 1487
    invoke-static {}, Lcom/morphoinc/app/sdk/MorphoPanoramaImageFormat$ImageType;->values()[Lcom/morphoinc/app/sdk/MorphoPanoramaImageFormat$ImageType;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    sput-object v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$3;->$SwitchMap$com$morphoinc$app$sdk$MorphoPanoramaImageFormat$ImageType:[I

    :try_start_0
    sget-object v1, Lcom/morphoinc/app/sdk/MorphoPanoramaImageFormat$ImageType;->NV21:Lcom/morphoinc/app/sdk/MorphoPanoramaImageFormat$ImageType;

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    const/4 v2, 0x1

    aput v2, v0, v1
    :try_end_0
    .catch Ljava/lang/NoSuchFieldError; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-void
.end method
