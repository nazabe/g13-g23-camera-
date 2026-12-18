.class public final enum Lcom/sensetime/faceapi/model/CvPixelFormat;
.super Ljava/lang/Enum;
.source "CvPixelFormat.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/sensetime/faceapi/model/CvPixelFormat;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/sensetime/faceapi/model/CvPixelFormat;

.field public static final enum BGR888:Lcom/sensetime/faceapi/model/CvPixelFormat;

.field public static final enum BGRA8888:Lcom/sensetime/faceapi/model/CvPixelFormat;

.field public static final enum GRAY8:Lcom/sensetime/faceapi/model/CvPixelFormat;

.field public static final enum NV12:Lcom/sensetime/faceapi/model/CvPixelFormat;

.field public static final enum NV21:Lcom/sensetime/faceapi/model/CvPixelFormat;

.field public static final enum RGBA8888:Lcom/sensetime/faceapi/model/CvPixelFormat;

.field public static final enum YUV420P:Lcom/sensetime/faceapi/model/CvPixelFormat;

.field private static sImageFormats:[Lcom/sensetime/faceapi/model/CvPixelFormat;


# instance fields
.field final nativeInt:I


# direct methods
.method private static synthetic $values()[Lcom/sensetime/faceapi/model/CvPixelFormat;
    .locals 7

    .line 3
    sget-object v0, Lcom/sensetime/faceapi/model/CvPixelFormat;->GRAY8:Lcom/sensetime/faceapi/model/CvPixelFormat;

    sget-object v1, Lcom/sensetime/faceapi/model/CvPixelFormat;->YUV420P:Lcom/sensetime/faceapi/model/CvPixelFormat;

    sget-object v2, Lcom/sensetime/faceapi/model/CvPixelFormat;->NV12:Lcom/sensetime/faceapi/model/CvPixelFormat;

    sget-object v3, Lcom/sensetime/faceapi/model/CvPixelFormat;->NV21:Lcom/sensetime/faceapi/model/CvPixelFormat;

    sget-object v4, Lcom/sensetime/faceapi/model/CvPixelFormat;->BGRA8888:Lcom/sensetime/faceapi/model/CvPixelFormat;

    sget-object v5, Lcom/sensetime/faceapi/model/CvPixelFormat;->BGR888:Lcom/sensetime/faceapi/model/CvPixelFormat;

    sget-object v6, Lcom/sensetime/faceapi/model/CvPixelFormat;->RGBA8888:Lcom/sensetime/faceapi/model/CvPixelFormat;

    filled-new-array/range {v0 .. v6}, [Lcom/sensetime/faceapi/model/CvPixelFormat;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 9

    .line 5
    new-instance v0, Lcom/sensetime/faceapi/model/CvPixelFormat;

    const-string v1, "GRAY8"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2, v2}, Lcom/sensetime/faceapi/model/CvPixelFormat;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/sensetime/faceapi/model/CvPixelFormat;->GRAY8:Lcom/sensetime/faceapi/model/CvPixelFormat;

    .line 6
    new-instance v1, Lcom/sensetime/faceapi/model/CvPixelFormat;

    const-string v2, "YUV420P"

    const/4 v3, 0x1

    invoke-direct {v1, v2, v3, v3}, Lcom/sensetime/faceapi/model/CvPixelFormat;-><init>(Ljava/lang/String;II)V

    sput-object v1, Lcom/sensetime/faceapi/model/CvPixelFormat;->YUV420P:Lcom/sensetime/faceapi/model/CvPixelFormat;

    .line 7
    new-instance v2, Lcom/sensetime/faceapi/model/CvPixelFormat;

    const-string v3, "NV12"

    const/4 v4, 0x2

    invoke-direct {v2, v3, v4, v4}, Lcom/sensetime/faceapi/model/CvPixelFormat;-><init>(Ljava/lang/String;II)V

    sput-object v2, Lcom/sensetime/faceapi/model/CvPixelFormat;->NV12:Lcom/sensetime/faceapi/model/CvPixelFormat;

    .line 8
    new-instance v3, Lcom/sensetime/faceapi/model/CvPixelFormat;

    const-string v4, "NV21"

    const/4 v5, 0x3

    invoke-direct {v3, v4, v5, v5}, Lcom/sensetime/faceapi/model/CvPixelFormat;-><init>(Ljava/lang/String;II)V

    sput-object v3, Lcom/sensetime/faceapi/model/CvPixelFormat;->NV21:Lcom/sensetime/faceapi/model/CvPixelFormat;

    .line 9
    new-instance v4, Lcom/sensetime/faceapi/model/CvPixelFormat;

    const-string v5, "BGRA8888"

    const/4 v6, 0x4

    invoke-direct {v4, v5, v6, v6}, Lcom/sensetime/faceapi/model/CvPixelFormat;-><init>(Ljava/lang/String;II)V

    sput-object v4, Lcom/sensetime/faceapi/model/CvPixelFormat;->BGRA8888:Lcom/sensetime/faceapi/model/CvPixelFormat;

    .line 10
    new-instance v5, Lcom/sensetime/faceapi/model/CvPixelFormat;

    const-string v6, "BGR888"

    const/4 v7, 0x5

    invoke-direct {v5, v6, v7, v7}, Lcom/sensetime/faceapi/model/CvPixelFormat;-><init>(Ljava/lang/String;II)V

    sput-object v5, Lcom/sensetime/faceapi/model/CvPixelFormat;->BGR888:Lcom/sensetime/faceapi/model/CvPixelFormat;

    .line 11
    new-instance v6, Lcom/sensetime/faceapi/model/CvPixelFormat;

    const-string v7, "RGBA8888"

    const/4 v8, 0x6

    invoke-direct {v6, v7, v8, v8}, Lcom/sensetime/faceapi/model/CvPixelFormat;-><init>(Ljava/lang/String;II)V

    sput-object v6, Lcom/sensetime/faceapi/model/CvPixelFormat;->RGBA8888:Lcom/sensetime/faceapi/model/CvPixelFormat;

    .line 3
    invoke-static {}, Lcom/sensetime/faceapi/model/CvPixelFormat;->$values()[Lcom/sensetime/faceapi/model/CvPixelFormat;

    move-result-object v7

    sput-object v7, Lcom/sensetime/faceapi/model/CvPixelFormat;->$VALUES:[Lcom/sensetime/faceapi/model/CvPixelFormat;

    .line 15
    filled-new-array/range {v0 .. v6}, [Lcom/sensetime/faceapi/model/CvPixelFormat;

    move-result-object v0

    sput-object v0, Lcom/sensetime/faceapi/model/CvPixelFormat;->sImageFormats:[Lcom/sensetime/faceapi/model/CvPixelFormat;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;II)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)V"
        }
    .end annotation

    .line 19
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 20
    iput p3, p0, Lcom/sensetime/faceapi/model/CvPixelFormat;->nativeInt:I

    return-void
.end method

.method public static nativeToConfig(I)Lcom/sensetime/faceapi/model/CvPixelFormat;
    .locals 1

    .line 28
    sget-object v0, Lcom/sensetime/faceapi/model/CvPixelFormat;->sImageFormats:[Lcom/sensetime/faceapi/model/CvPixelFormat;

    aget-object p0, v0, p0

    return-object p0
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/sensetime/faceapi/model/CvPixelFormat;
    .locals 1

    .line 3
    const-class v0, Lcom/sensetime/faceapi/model/CvPixelFormat;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/sensetime/faceapi/model/CvPixelFormat;

    return-object p0
.end method

.method public static values()[Lcom/sensetime/faceapi/model/CvPixelFormat;
    .locals 1

    .line 3
    sget-object v0, Lcom/sensetime/faceapi/model/CvPixelFormat;->$VALUES:[Lcom/sensetime/faceapi/model/CvPixelFormat;

    invoke-virtual {v0}, [Lcom/sensetime/faceapi/model/CvPixelFormat;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/sensetime/faceapi/model/CvPixelFormat;

    return-object v0
.end method


# virtual methods
.method public getValue()I
    .locals 0

    .line 24
    iget p0, p0, Lcom/sensetime/faceapi/model/CvPixelFormat;->nativeInt:I

    return p0
.end method
