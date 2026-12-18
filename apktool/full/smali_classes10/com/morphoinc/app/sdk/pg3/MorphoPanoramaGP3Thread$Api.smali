.class final enum Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$Api;
.super Ljava/lang/Enum;
.source "MorphoPanoramaGP3Thread.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x401a
    name = "Api"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$Api;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$Api;

.field public static final enum Attach:Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$Api;

.field public static final enum End:Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$Api;

.field public static final enum Finish:Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$Api;

.field public static final enum Initialize:Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$Api;

.field public static final enum None:Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$Api;

.field public static final enum PreparePanorama360:Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$Api;

.field public static final enum SavePanorama360:Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$Api;

.field public static final enum SavePanorama360FD:Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$Api;

.field public static final enum SetAspectRatioGain:Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$Api;

.field public static final enum SetCalcseamPixnum:Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$Api;

.field public static final enum SetGyroscopeData:Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$Api;

.field public static final enum SetInitialRotationByGravity:Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$Api;

.field public static final enum SetPreviewImageSize:Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$Api;

.field public static final enum SetProjectionMode:Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$Api;

.field public static final enum SetRotationVector:Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$Api;

.field public static final enum SetRunParams:Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$Api;

.field public static final enum SetSeamsearchRatio:Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$Api;

.field public static final enum SetUseDeform:Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$Api;

.field public static final enum SetUseLuminanceCorrection:Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$Api;

.field public static final enum Start:Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$Api;

.field public static final enum Terminate:Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$Api;


# direct methods
.method static constructor <clinit>()V
    .locals 24

    .line 22
    new-instance v1, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$Api;

    move-object v0, v1

    const-string v2, "None"

    const/4 v3, 0x0

    invoke-direct {v1, v2, v3}, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$Api;-><init>(Ljava/lang/String;I)V

    sput-object v1, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$Api;->None:Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$Api;

    .line 23
    new-instance v2, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$Api;

    move-object v1, v2

    const-string v3, "Terminate"

    const/4 v4, 0x1

    invoke-direct {v2, v3, v4}, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$Api;-><init>(Ljava/lang/String;I)V

    sput-object v2, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$Api;->Terminate:Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$Api;

    .line 24
    new-instance v3, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$Api;

    move-object v2, v3

    const-string v4, "Initialize"

    const/4 v5, 0x2

    invoke-direct {v3, v4, v5}, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$Api;-><init>(Ljava/lang/String;I)V

    sput-object v3, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$Api;->Initialize:Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$Api;

    .line 25
    new-instance v4, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$Api;

    move-object v3, v4

    const-string v5, "Finish"

    const/4 v6, 0x3

    invoke-direct {v4, v5, v6}, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$Api;-><init>(Ljava/lang/String;I)V

    sput-object v4, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$Api;->Finish:Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$Api;

    .line 26
    new-instance v5, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$Api;

    move-object v4, v5

    const-string v6, "Start"

    const/4 v7, 0x4

    invoke-direct {v5, v6, v7}, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$Api;-><init>(Ljava/lang/String;I)V

    sput-object v5, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$Api;->Start:Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$Api;

    .line 27
    new-instance v6, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$Api;

    move-object v5, v6

    const-string v7, "Attach"

    const/4 v8, 0x5

    invoke-direct {v6, v7, v8}, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$Api;-><init>(Ljava/lang/String;I)V

    sput-object v6, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$Api;->Attach:Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$Api;

    .line 28
    new-instance v7, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$Api;

    move-object v6, v7

    const-string v8, "End"

    const/4 v9, 0x6

    invoke-direct {v7, v8, v9}, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$Api;-><init>(Ljava/lang/String;I)V

    sput-object v7, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$Api;->End:Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$Api;

    .line 29
    new-instance v8, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$Api;

    move-object v7, v8

    const-string v9, "SetPreviewImageSize"

    const/4 v10, 0x7

    invoke-direct {v8, v9, v10}, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$Api;-><init>(Ljava/lang/String;I)V

    sput-object v8, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$Api;->SetPreviewImageSize:Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$Api;

    .line 30
    new-instance v9, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$Api;

    move-object v8, v9

    const-string v10, "SetCalcseamPixnum"

    const/16 v11, 0x8

    invoke-direct {v9, v10, v11}, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$Api;-><init>(Ljava/lang/String;I)V

    sput-object v9, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$Api;->SetCalcseamPixnum:Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$Api;

    .line 31
    new-instance v10, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$Api;

    move-object v9, v10

    const-string v11, "SetInitialRotationByGravity"

    const/16 v12, 0x9

    invoke-direct {v10, v11, v12}, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$Api;-><init>(Ljava/lang/String;I)V

    sput-object v10, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$Api;->SetInitialRotationByGravity:Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$Api;

    .line 32
    new-instance v11, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$Api;

    move-object v10, v11

    const-string v12, "SetUseDeform"

    const/16 v13, 0xa

    invoke-direct {v11, v12, v13}, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$Api;-><init>(Ljava/lang/String;I)V

    sput-object v11, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$Api;->SetUseDeform:Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$Api;

    .line 33
    new-instance v12, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$Api;

    move-object v11, v12

    const-string v13, "SetUseLuminanceCorrection"

    const/16 v14, 0xb

    invoke-direct {v12, v13, v14}, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$Api;-><init>(Ljava/lang/String;I)V

    sput-object v12, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$Api;->SetUseLuminanceCorrection:Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$Api;

    .line 34
    new-instance v13, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$Api;

    move-object v12, v13

    const-string v14, "SetSeamsearchRatio"

    const/16 v15, 0xc

    invoke-direct {v13, v14, v15}, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$Api;-><init>(Ljava/lang/String;I)V

    sput-object v13, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$Api;->SetSeamsearchRatio:Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$Api;

    .line 35
    new-instance v14, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$Api;

    move-object v13, v14

    const-string v15, "SetGyroscopeData"

    move-object/from16 v21, v0

    const/16 v0, 0xd

    invoke-direct {v14, v15, v0}, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$Api;-><init>(Ljava/lang/String;I)V

    sput-object v14, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$Api;->SetGyroscopeData:Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$Api;

    .line 36
    new-instance v0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$Api;

    move-object v14, v0

    const-string v15, "SetRotationVector"

    move-object/from16 v22, v1

    const/16 v1, 0xe

    invoke-direct {v0, v15, v1}, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$Api;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$Api;->SetRotationVector:Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$Api;

    .line 37
    new-instance v0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$Api;

    move-object v15, v0

    const-string v1, "SavePanorama360"

    move-object/from16 v23, v2

    const/16 v2, 0xf

    invoke-direct {v0, v1, v2}, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$Api;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$Api;->SavePanorama360:Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$Api;

    .line 38
    new-instance v0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$Api;

    move-object/from16 v16, v0

    const-string v1, "SavePanorama360FD"

    const/16 v2, 0x10

    invoke-direct {v0, v1, v2}, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$Api;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$Api;->SavePanorama360FD:Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$Api;

    .line 39
    new-instance v0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$Api;

    move-object/from16 v17, v0

    const-string v1, "PreparePanorama360"

    const/16 v2, 0x11

    invoke-direct {v0, v1, v2}, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$Api;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$Api;->PreparePanorama360:Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$Api;

    .line 40
    new-instance v0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$Api;

    move-object/from16 v18, v0

    const-string v1, "SetProjectionMode"

    const/16 v2, 0x12

    invoke-direct {v0, v1, v2}, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$Api;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$Api;->SetProjectionMode:Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$Api;

    .line 41
    new-instance v0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$Api;

    move-object/from16 v19, v0

    const-string v1, "SetAspectRatioGain"

    const/16 v2, 0x13

    invoke-direct {v0, v1, v2}, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$Api;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$Api;->SetAspectRatioGain:Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$Api;

    .line 42
    new-instance v0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$Api;

    move-object/from16 v20, v0

    const-string v1, "SetRunParams"

    const/16 v2, 0x14

    invoke-direct {v0, v1, v2}, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$Api;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$Api;->SetRunParams:Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$Api;

    move-object/from16 v0, v21

    move-object/from16 v1, v22

    move-object/from16 v2, v23

    .line 21
    filled-new-array/range {v0 .. v20}, [Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$Api;

    move-result-object v0

    sput-object v0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$Api;->$VALUES:[Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$Api;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000,
            0x1000
        }
        names = {
            "$enum$name",
            "$enum$ordinal"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 21
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$Api;
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8000
        }
        names = {
            "name"
        }
    .end annotation

    .line 21
    const-class v0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$Api;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$Api;

    return-object p0
.end method

.method public static values()[Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$Api;
    .locals 1

    .line 21
    sget-object v0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$Api;->$VALUES:[Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$Api;

    invoke-virtual {v0}, [Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$Api;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$Api;

    return-object v0
.end method
