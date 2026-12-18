.class public final enum Lcom/morphoinc/app/sdk/MorphoPanoramaImageFormat$ImageType;
.super Ljava/lang/Enum;
.source "MorphoPanoramaImageFormat.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/morphoinc/app/sdk/MorphoPanoramaImageFormat;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "ImageType"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/morphoinc/app/sdk/MorphoPanoramaImageFormat$ImageType;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/morphoinc/app/sdk/MorphoPanoramaImageFormat$ImageType;

.field public static final enum JPEG:Lcom/morphoinc/app/sdk/MorphoPanoramaImageFormat$ImageType;

.field public static final enum NV12:Lcom/morphoinc/app/sdk/MorphoPanoramaImageFormat$ImageType;

.field public static final enum NV21:Lcom/morphoinc/app/sdk/MorphoPanoramaImageFormat$ImageType;


# instance fields
.field private final value:I


# direct methods
.method static constructor <clinit>()V
    .locals 6

    .line 18
    new-instance v0, Lcom/morphoinc/app/sdk/MorphoPanoramaImageFormat$ImageType;

    const-string v1, "NV21"

    const/4 v2, 0x0

    const/4 v3, 0x1

    invoke-direct {v0, v1, v2, v3}, Lcom/morphoinc/app/sdk/MorphoPanoramaImageFormat$ImageType;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/morphoinc/app/sdk/MorphoPanoramaImageFormat$ImageType;->NV21:Lcom/morphoinc/app/sdk/MorphoPanoramaImageFormat$ImageType;

    .line 19
    new-instance v1, Lcom/morphoinc/app/sdk/MorphoPanoramaImageFormat$ImageType;

    const-string v2, "NV12"

    const/4 v4, 0x2

    invoke-direct {v1, v2, v3, v4}, Lcom/morphoinc/app/sdk/MorphoPanoramaImageFormat$ImageType;-><init>(Ljava/lang/String;II)V

    sput-object v1, Lcom/morphoinc/app/sdk/MorphoPanoramaImageFormat$ImageType;->NV12:Lcom/morphoinc/app/sdk/MorphoPanoramaImageFormat$ImageType;

    .line 20
    new-instance v2, Lcom/morphoinc/app/sdk/MorphoPanoramaImageFormat$ImageType;

    const-string v3, "JPEG"

    const/4 v5, 0x3

    invoke-direct {v2, v3, v4, v5}, Lcom/morphoinc/app/sdk/MorphoPanoramaImageFormat$ImageType;-><init>(Ljava/lang/String;II)V

    sput-object v2, Lcom/morphoinc/app/sdk/MorphoPanoramaImageFormat$ImageType;->JPEG:Lcom/morphoinc/app/sdk/MorphoPanoramaImageFormat$ImageType;

    .line 17
    filled-new-array {v0, v1, v2}, [Lcom/morphoinc/app/sdk/MorphoPanoramaImageFormat$ImageType;

    move-result-object v0

    sput-object v0, Lcom/morphoinc/app/sdk/MorphoPanoramaImageFormat$ImageType;->$VALUES:[Lcom/morphoinc/app/sdk/MorphoPanoramaImageFormat$ImageType;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;II)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000,
            0x1000,
            0x0
        }
        names = {
            "$enum$name",
            "$enum$ordinal",
            "value"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)V"
        }
    .end annotation

    .line 23
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 24
    iput p3, p0, Lcom/morphoinc/app/sdk/MorphoPanoramaImageFormat$ImageType;->value:I

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/morphoinc/app/sdk/MorphoPanoramaImageFormat$ImageType;
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8000
        }
        names = {
            "name"
        }
    .end annotation

    .line 17
    const-class v0, Lcom/morphoinc/app/sdk/MorphoPanoramaImageFormat$ImageType;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/morphoinc/app/sdk/MorphoPanoramaImageFormat$ImageType;

    return-object p0
.end method

.method public static values()[Lcom/morphoinc/app/sdk/MorphoPanoramaImageFormat$ImageType;
    .locals 1

    .line 17
    sget-object v0, Lcom/morphoinc/app/sdk/MorphoPanoramaImageFormat$ImageType;->$VALUES:[Lcom/morphoinc/app/sdk/MorphoPanoramaImageFormat$ImageType;

    invoke-virtual {v0}, [Lcom/morphoinc/app/sdk/MorphoPanoramaImageFormat$ImageType;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/morphoinc/app/sdk/MorphoPanoramaImageFormat$ImageType;

    return-object v0
.end method


# virtual methods
.method public getValue()I
    .locals 0

    .line 28
    iget p0, p0, Lcom/morphoinc/app/sdk/MorphoPanoramaImageFormat$ImageType;->value:I

    return p0
.end method
