.class public final enum Lcom/sensetime/faceapi/model/FaceOrientation;
.super Ljava/lang/Enum;
.source "FaceOrientation.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/sensetime/faceapi/model/FaceOrientation;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/sensetime/faceapi/model/FaceOrientation;

.field public static final enum DOWN:Lcom/sensetime/faceapi/model/FaceOrientation;

.field public static final enum LEFT:Lcom/sensetime/faceapi/model/FaceOrientation;

.field public static final enum RIGHT:Lcom/sensetime/faceapi/model/FaceOrientation;

.field public static final enum UNKNOWN:Lcom/sensetime/faceapi/model/FaceOrientation;

.field public static final enum UP:Lcom/sensetime/faceapi/model/FaceOrientation;

.field private static sFaceOrientations:[Lcom/sensetime/faceapi/model/FaceOrientation;


# instance fields
.field final nativeInt:I


# direct methods
.method private static synthetic $values()[Lcom/sensetime/faceapi/model/FaceOrientation;
    .locals 5

    .line 3
    sget-object v0, Lcom/sensetime/faceapi/model/FaceOrientation;->UP:Lcom/sensetime/faceapi/model/FaceOrientation;

    sget-object v1, Lcom/sensetime/faceapi/model/FaceOrientation;->LEFT:Lcom/sensetime/faceapi/model/FaceOrientation;

    sget-object v2, Lcom/sensetime/faceapi/model/FaceOrientation;->DOWN:Lcom/sensetime/faceapi/model/FaceOrientation;

    sget-object v3, Lcom/sensetime/faceapi/model/FaceOrientation;->RIGHT:Lcom/sensetime/faceapi/model/FaceOrientation;

    sget-object v4, Lcom/sensetime/faceapi/model/FaceOrientation;->UNKNOWN:Lcom/sensetime/faceapi/model/FaceOrientation;

    filled-new-array {v0, v1, v2, v3, v4}, [Lcom/sensetime/faceapi/model/FaceOrientation;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 17

    .line 5
    new-instance v1, Lcom/sensetime/faceapi/model/FaceOrientation;

    const-string v0, "UP"

    const/4 v2, 0x0

    const/4 v3, 0x1

    invoke-direct {v1, v0, v2, v3}, Lcom/sensetime/faceapi/model/FaceOrientation;-><init>(Ljava/lang/String;II)V

    sput-object v1, Lcom/sensetime/faceapi/model/FaceOrientation;->UP:Lcom/sensetime/faceapi/model/FaceOrientation;

    .line 6
    new-instance v2, Lcom/sensetime/faceapi/model/FaceOrientation;

    const-string v0, "LEFT"

    const/4 v4, 0x2

    invoke-direct {v2, v0, v3, v4}, Lcom/sensetime/faceapi/model/FaceOrientation;-><init>(Ljava/lang/String;II)V

    sput-object v2, Lcom/sensetime/faceapi/model/FaceOrientation;->LEFT:Lcom/sensetime/faceapi/model/FaceOrientation;

    .line 7
    new-instance v5, Lcom/sensetime/faceapi/model/FaceOrientation;

    const-string v0, "DOWN"

    const/4 v3, 0x4

    invoke-direct {v5, v0, v4, v3}, Lcom/sensetime/faceapi/model/FaceOrientation;-><init>(Ljava/lang/String;II)V

    sput-object v5, Lcom/sensetime/faceapi/model/FaceOrientation;->DOWN:Lcom/sensetime/faceapi/model/FaceOrientation;

    .line 8
    new-instance v8, Lcom/sensetime/faceapi/model/FaceOrientation;

    const/4 v0, 0x3

    const/16 v4, 0x8

    const-string v6, "RIGHT"

    invoke-direct {v8, v6, v0, v4}, Lcom/sensetime/faceapi/model/FaceOrientation;-><init>(Ljava/lang/String;II)V

    sput-object v8, Lcom/sensetime/faceapi/model/FaceOrientation;->RIGHT:Lcom/sensetime/faceapi/model/FaceOrientation;

    .line 9
    new-instance v15, Lcom/sensetime/faceapi/model/FaceOrientation;

    const-string v0, "UNKNOWN"

    const/16 v4, 0xf

    invoke-direct {v15, v0, v3, v4}, Lcom/sensetime/faceapi/model/FaceOrientation;-><init>(Ljava/lang/String;II)V

    sput-object v15, Lcom/sensetime/faceapi/model/FaceOrientation;->UNKNOWN:Lcom/sensetime/faceapi/model/FaceOrientation;

    .line 3
    invoke-static {}, Lcom/sensetime/faceapi/model/FaceOrientation;->$values()[Lcom/sensetime/faceapi/model/FaceOrientation;

    move-result-object v0

    sput-object v0, Lcom/sensetime/faceapi/model/FaceOrientation;->$VALUES:[Lcom/sensetime/faceapi/model/FaceOrientation;

    const/4 v0, 0x0

    const/4 v3, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/16 v16, 0x0

    move-object v4, v5

    move-object v5, v6

    move-object v6, v7

    move-object v7, v9

    move-object v9, v10

    move-object v10, v11

    move-object v11, v12

    move-object v12, v13

    move-object v13, v14

    move-object/from16 v14, v16

    .line 17
    filled-new-array/range {v0 .. v15}, [Lcom/sensetime/faceapi/model/FaceOrientation;

    move-result-object v0

    sput-object v0, Lcom/sensetime/faceapi/model/FaceOrientation;->sFaceOrientations:[Lcom/sensetime/faceapi/model/FaceOrientation;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;II)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)V"
        }
    .end annotation

    .line 13
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 14
    iput p3, p0, Lcom/sensetime/faceapi/model/FaceOrientation;->nativeInt:I

    return-void
.end method

.method public static nativeToOrientation(I)Lcom/sensetime/faceapi/model/FaceOrientation;
    .locals 1

    .line 27
    sget-object v0, Lcom/sensetime/faceapi/model/FaceOrientation;->sFaceOrientations:[Lcom/sensetime/faceapi/model/FaceOrientation;

    aget-object p0, v0, p0

    return-object p0
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/sensetime/faceapi/model/FaceOrientation;
    .locals 1

    .line 3
    const-class v0, Lcom/sensetime/faceapi/model/FaceOrientation;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/sensetime/faceapi/model/FaceOrientation;

    return-object p0
.end method

.method public static values()[Lcom/sensetime/faceapi/model/FaceOrientation;
    .locals 1

    .line 3
    sget-object v0, Lcom/sensetime/faceapi/model/FaceOrientation;->$VALUES:[Lcom/sensetime/faceapi/model/FaceOrientation;

    invoke-virtual {v0}, [Lcom/sensetime/faceapi/model/FaceOrientation;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/sensetime/faceapi/model/FaceOrientation;

    return-object v0
.end method


# virtual methods
.method public getValue()I
    .locals 0

    .line 23
    iget p0, p0, Lcom/sensetime/faceapi/model/FaceOrientation;->nativeInt:I

    return p0
.end method
