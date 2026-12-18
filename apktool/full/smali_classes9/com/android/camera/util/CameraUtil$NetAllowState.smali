.class public final enum Lcom/android/camera/util/CameraUtil$NetAllowState;
.super Ljava/lang/Enum;
.source "CameraUtil.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/camera/util/CameraUtil;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "NetAllowState"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/android/camera/util/CameraUtil$NetAllowState;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/android/camera/util/CameraUtil$NetAllowState;

.field public static final enum NO:Lcom/android/camera/util/CameraUtil$NetAllowState;

.field public static final enum NONE:Lcom/android/camera/util/CameraUtil$NetAllowState;

.field public static final enum YES:Lcom/android/camera/util/CameraUtil$NetAllowState;


# direct methods
.method private static synthetic $values()[Lcom/android/camera/util/CameraUtil$NetAllowState;
    .locals 3

    .line 203
    sget-object v0, Lcom/android/camera/util/CameraUtil$NetAllowState;->NONE:Lcom/android/camera/util/CameraUtil$NetAllowState;

    sget-object v1, Lcom/android/camera/util/CameraUtil$NetAllowState;->YES:Lcom/android/camera/util/CameraUtil$NetAllowState;

    sget-object v2, Lcom/android/camera/util/CameraUtil$NetAllowState;->NO:Lcom/android/camera/util/CameraUtil$NetAllowState;

    filled-new-array {v0, v1, v2}, [Lcom/android/camera/util/CameraUtil$NetAllowState;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 3

    .line 204
    new-instance v0, Lcom/android/camera/util/CameraUtil$NetAllowState;

    const-string v1, "NONE"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/android/camera/util/CameraUtil$NetAllowState;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/android/camera/util/CameraUtil$NetAllowState;->NONE:Lcom/android/camera/util/CameraUtil$NetAllowState;

    .line 205
    new-instance v0, Lcom/android/camera/util/CameraUtil$NetAllowState;

    const-string v1, "YES"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lcom/android/camera/util/CameraUtil$NetAllowState;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/android/camera/util/CameraUtil$NetAllowState;->YES:Lcom/android/camera/util/CameraUtil$NetAllowState;

    .line 206
    new-instance v0, Lcom/android/camera/util/CameraUtil$NetAllowState;

    const-string v1, "NO"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2}, Lcom/android/camera/util/CameraUtil$NetAllowState;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/android/camera/util/CameraUtil$NetAllowState;->NO:Lcom/android/camera/util/CameraUtil$NetAllowState;

    .line 203
    invoke-static {}, Lcom/android/camera/util/CameraUtil$NetAllowState;->$values()[Lcom/android/camera/util/CameraUtil$NetAllowState;

    move-result-object v0

    sput-object v0, Lcom/android/camera/util/CameraUtil$NetAllowState;->$VALUES:[Lcom/android/camera/util/CameraUtil$NetAllowState;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 203
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/android/camera/util/CameraUtil$NetAllowState;
    .locals 1

    .line 203
    const-class v0, Lcom/android/camera/util/CameraUtil$NetAllowState;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/android/camera/util/CameraUtil$NetAllowState;

    return-object p0
.end method

.method public static values()[Lcom/android/camera/util/CameraUtil$NetAllowState;
    .locals 1

    .line 203
    sget-object v0, Lcom/android/camera/util/CameraUtil$NetAllowState;->$VALUES:[Lcom/android/camera/util/CameraUtil$NetAllowState;

    invoke-virtual {v0}, [Lcom/android/camera/util/CameraUtil$NetAllowState;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/android/camera/util/CameraUtil$NetAllowState;

    return-object v0
.end method
