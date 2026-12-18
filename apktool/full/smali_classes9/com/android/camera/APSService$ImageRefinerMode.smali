.class public final enum Lcom/android/camera/APSService$ImageRefinerMode;
.super Ljava/lang/Enum;
.source "APSService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/camera/APSService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "ImageRefinerMode"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/android/camera/APSService$ImageRefinerMode;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/android/camera/APSService$ImageRefinerMode;

.field public static final enum HDR:Lcom/android/camera/APSService$ImageRefinerMode;

.field public static final enum HDSR:Lcom/android/camera/APSService$ImageRefinerMode;

.field public static final enum LOWLIGHT:Lcom/android/camera/APSService$ImageRefinerMode;

.field public static final enum OFF:Lcom/android/camera/APSService$ImageRefinerMode;

.field public static final enum SUPERLOWLIGHT:Lcom/android/camera/APSService$ImageRefinerMode;


# direct methods
.method private static synthetic $values()[Lcom/android/camera/APSService$ImageRefinerMode;
    .locals 5

    .line 149
    sget-object v0, Lcom/android/camera/APSService$ImageRefinerMode;->OFF:Lcom/android/camera/APSService$ImageRefinerMode;

    sget-object v1, Lcom/android/camera/APSService$ImageRefinerMode;->LOWLIGHT:Lcom/android/camera/APSService$ImageRefinerMode;

    sget-object v2, Lcom/android/camera/APSService$ImageRefinerMode;->HDR:Lcom/android/camera/APSService$ImageRefinerMode;

    sget-object v3, Lcom/android/camera/APSService$ImageRefinerMode;->SUPERLOWLIGHT:Lcom/android/camera/APSService$ImageRefinerMode;

    sget-object v4, Lcom/android/camera/APSService$ImageRefinerMode;->HDSR:Lcom/android/camera/APSService$ImageRefinerMode;

    filled-new-array {v0, v1, v2, v3, v4}, [Lcom/android/camera/APSService$ImageRefinerMode;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 3

    .line 150
    new-instance v0, Lcom/android/camera/APSService$ImageRefinerMode;

    const-string v1, "OFF"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/android/camera/APSService$ImageRefinerMode;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/android/camera/APSService$ImageRefinerMode;->OFF:Lcom/android/camera/APSService$ImageRefinerMode;

    .line 151
    new-instance v0, Lcom/android/camera/APSService$ImageRefinerMode;

    const-string v1, "LOWLIGHT"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lcom/android/camera/APSService$ImageRefinerMode;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/android/camera/APSService$ImageRefinerMode;->LOWLIGHT:Lcom/android/camera/APSService$ImageRefinerMode;

    .line 152
    new-instance v0, Lcom/android/camera/APSService$ImageRefinerMode;

    const-string v1, "HDR"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2}, Lcom/android/camera/APSService$ImageRefinerMode;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/android/camera/APSService$ImageRefinerMode;->HDR:Lcom/android/camera/APSService$ImageRefinerMode;

    .line 153
    new-instance v0, Lcom/android/camera/APSService$ImageRefinerMode;

    const-string v1, "SUPERLOWLIGHT"

    const/4 v2, 0x3

    invoke-direct {v0, v1, v2}, Lcom/android/camera/APSService$ImageRefinerMode;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/android/camera/APSService$ImageRefinerMode;->SUPERLOWLIGHT:Lcom/android/camera/APSService$ImageRefinerMode;

    .line 154
    new-instance v0, Lcom/android/camera/APSService$ImageRefinerMode;

    const-string v1, "HDSR"

    const/4 v2, 0x4

    invoke-direct {v0, v1, v2}, Lcom/android/camera/APSService$ImageRefinerMode;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/android/camera/APSService$ImageRefinerMode;->HDSR:Lcom/android/camera/APSService$ImageRefinerMode;

    .line 149
    invoke-static {}, Lcom/android/camera/APSService$ImageRefinerMode;->$values()[Lcom/android/camera/APSService$ImageRefinerMode;

    move-result-object v0

    sput-object v0, Lcom/android/camera/APSService$ImageRefinerMode;->$VALUES:[Lcom/android/camera/APSService$ImageRefinerMode;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 149
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/android/camera/APSService$ImageRefinerMode;
    .locals 1

    .line 149
    const-class v0, Lcom/android/camera/APSService$ImageRefinerMode;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/android/camera/APSService$ImageRefinerMode;

    return-object p0
.end method

.method public static values()[Lcom/android/camera/APSService$ImageRefinerMode;
    .locals 1

    .line 149
    sget-object v0, Lcom/android/camera/APSService$ImageRefinerMode;->$VALUES:[Lcom/android/camera/APSService$ImageRefinerMode;

    invoke-virtual {v0}, [Lcom/android/camera/APSService$ImageRefinerMode;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/android/camera/APSService$ImageRefinerMode;

    return-object v0
.end method
