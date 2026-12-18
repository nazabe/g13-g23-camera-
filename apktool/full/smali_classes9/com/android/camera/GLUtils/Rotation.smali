.class public final enum Lcom/android/camera/GLUtils/Rotation;
.super Ljava/lang/Enum;
.source "Rotation.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/android/camera/GLUtils/Rotation;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/android/camera/GLUtils/Rotation;

.field public static final enum NORMAL:Lcom/android/camera/GLUtils/Rotation;

.field public static final enum ROTATION_180:Lcom/android/camera/GLUtils/Rotation;

.field public static final enum ROTATION_270:Lcom/android/camera/GLUtils/Rotation;

.field public static final enum ROTATION_90:Lcom/android/camera/GLUtils/Rotation;


# direct methods
.method private static synthetic $values()[Lcom/android/camera/GLUtils/Rotation;
    .locals 4

    .line 19
    sget-object v0, Lcom/android/camera/GLUtils/Rotation;->NORMAL:Lcom/android/camera/GLUtils/Rotation;

    sget-object v1, Lcom/android/camera/GLUtils/Rotation;->ROTATION_90:Lcom/android/camera/GLUtils/Rotation;

    sget-object v2, Lcom/android/camera/GLUtils/Rotation;->ROTATION_180:Lcom/android/camera/GLUtils/Rotation;

    sget-object v3, Lcom/android/camera/GLUtils/Rotation;->ROTATION_270:Lcom/android/camera/GLUtils/Rotation;

    filled-new-array {v0, v1, v2, v3}, [Lcom/android/camera/GLUtils/Rotation;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 3

    .line 20
    new-instance v0, Lcom/android/camera/GLUtils/Rotation;

    const-string v1, "NORMAL"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/android/camera/GLUtils/Rotation;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/android/camera/GLUtils/Rotation;->NORMAL:Lcom/android/camera/GLUtils/Rotation;

    new-instance v0, Lcom/android/camera/GLUtils/Rotation;

    const-string v1, "ROTATION_90"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lcom/android/camera/GLUtils/Rotation;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/android/camera/GLUtils/Rotation;->ROTATION_90:Lcom/android/camera/GLUtils/Rotation;

    new-instance v0, Lcom/android/camera/GLUtils/Rotation;

    const-string v1, "ROTATION_180"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2}, Lcom/android/camera/GLUtils/Rotation;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/android/camera/GLUtils/Rotation;->ROTATION_180:Lcom/android/camera/GLUtils/Rotation;

    new-instance v0, Lcom/android/camera/GLUtils/Rotation;

    const-string v1, "ROTATION_270"

    const/4 v2, 0x3

    invoke-direct {v0, v1, v2}, Lcom/android/camera/GLUtils/Rotation;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/android/camera/GLUtils/Rotation;->ROTATION_270:Lcom/android/camera/GLUtils/Rotation;

    .line 19
    invoke-static {}, Lcom/android/camera/GLUtils/Rotation;->$values()[Lcom/android/camera/GLUtils/Rotation;

    move-result-object v0

    sput-object v0, Lcom/android/camera/GLUtils/Rotation;->$VALUES:[Lcom/android/camera/GLUtils/Rotation;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 19
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/android/camera/GLUtils/Rotation;
    .locals 1

    .line 19
    const-class v0, Lcom/android/camera/GLUtils/Rotation;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/android/camera/GLUtils/Rotation;

    return-object p0
.end method

.method public static values()[Lcom/android/camera/GLUtils/Rotation;
    .locals 1

    .line 19
    sget-object v0, Lcom/android/camera/GLUtils/Rotation;->$VALUES:[Lcom/android/camera/GLUtils/Rotation;

    invoke-virtual {v0}, [Lcom/android/camera/GLUtils/Rotation;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/android/camera/GLUtils/Rotation;

    return-object v0
.end method
