.class enum Lcom/android/camera/photos/ConfigurationImpl;
.super Ljava/lang/Enum;
.source "ConfigurationImpl.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/android/camera/photos/ConfigurationImpl;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/android/camera/photos/ConfigurationImpl;

.field public static final enum BADGE:Lcom/android/camera/photos/ConfigurationImpl;

.field public static final enum EDIT:Lcom/android/camera/photos/ConfigurationImpl;

.field public static final enum INTERACT:Lcom/android/camera/photos/ConfigurationImpl;

.field public static final enum LAUNCH:Lcom/android/camera/photos/ConfigurationImpl;


# instance fields
.field private final key:Ljava/lang/String;


# direct methods
.method private static synthetic $values()[Lcom/android/camera/photos/ConfigurationImpl;
    .locals 4

    .line 8
    sget-object v0, Lcom/android/camera/photos/ConfigurationImpl;->BADGE:Lcom/android/camera/photos/ConfigurationImpl;

    sget-object v1, Lcom/android/camera/photos/ConfigurationImpl;->EDIT:Lcom/android/camera/photos/ConfigurationImpl;

    sget-object v2, Lcom/android/camera/photos/ConfigurationImpl;->INTERACT:Lcom/android/camera/photos/ConfigurationImpl;

    sget-object v3, Lcom/android/camera/photos/ConfigurationImpl;->LAUNCH:Lcom/android/camera/photos/ConfigurationImpl;

    filled-new-array {v0, v1, v2, v3}, [Lcom/android/camera/photos/ConfigurationImpl;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 4

    .line 10
    new-instance v0, Lcom/android/camera/photos/ConfigurationImpl$1;

    const/4 v1, 0x0

    const-string v2, "badge"

    const-string v3, "BADGE"

    invoke-direct {v0, v3, v1, v2}, Lcom/android/camera/photos/ConfigurationImpl$1;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/android/camera/photos/ConfigurationImpl;->BADGE:Lcom/android/camera/photos/ConfigurationImpl;

    .line 22
    new-instance v0, Lcom/android/camera/photos/ConfigurationImpl$2;

    const/4 v1, 0x1

    const-string v2, "edit"

    const-string v3, "EDIT"

    invoke-direct {v0, v3, v1, v2}, Lcom/android/camera/photos/ConfigurationImpl$2;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/android/camera/photos/ConfigurationImpl;->EDIT:Lcom/android/camera/photos/ConfigurationImpl;

    .line 38
    new-instance v0, Lcom/android/camera/photos/ConfigurationImpl$3;

    const/4 v1, 0x2

    const-string v2, "interact"

    const-string v3, "INTERACT"

    invoke-direct {v0, v3, v1, v2}, Lcom/android/camera/photos/ConfigurationImpl$3;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/android/camera/photos/ConfigurationImpl;->INTERACT:Lcom/android/camera/photos/ConfigurationImpl;

    .line 49
    new-instance v0, Lcom/android/camera/photos/ConfigurationImpl$4;

    const/4 v1, 0x3

    const-string v2, "launch"

    const-string v3, "LAUNCH"

    invoke-direct {v0, v3, v1, v2}, Lcom/android/camera/photos/ConfigurationImpl$4;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/android/camera/photos/ConfigurationImpl;->LAUNCH:Lcom/android/camera/photos/ConfigurationImpl;

    .line 8
    invoke-static {}, Lcom/android/camera/photos/ConfigurationImpl;->$values()[Lcom/android/camera/photos/ConfigurationImpl;

    move-result-object v0

    sput-object v0, Lcom/android/camera/photos/ConfigurationImpl;->$VALUES:[Lcom/android/camera/photos/ConfigurationImpl;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;ILjava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .line 63
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 64
    iput-object p3, p0, Lcom/android/camera/photos/ConfigurationImpl;->key:Ljava/lang/String;

    return-void
.end method

.method synthetic constructor <init>(Ljava/lang/String;ILjava/lang/String;Lcom/android/camera/photos/ConfigurationImpl$1;)V
    .locals 0

    .line 8
    invoke-direct {p0, p1, p2, p3}, Lcom/android/camera/photos/ConfigurationImpl;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    return-void
.end method

.method static synthetic access$100(ZLjava/lang/String;)V
    .locals 0

    .line 8
    invoke-static {p0, p1}, Lcom/android/camera/photos/ConfigurationImpl;->checkArgument(ZLjava/lang/String;)V

    return-void
.end method

.method private static checkArgument(ZLjava/lang/String;)V
    .locals 0

    if-eqz p0, :cond_0

    return-void

    .line 83
    :cond_0
    new-instance p0, Ljava/lang/IllegalArgumentException;

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private static checkResourceId(ILjava/lang/String;)V
    .locals 1

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    .line 78
    :goto_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " must be a valid resource id"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/android/camera/photos/ConfigurationImpl;->checkArgument(ZLjava/lang/String;)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/android/camera/photos/ConfigurationImpl;
    .locals 1

    .line 8
    const-class v0, Lcom/android/camera/photos/ConfigurationImpl;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/android/camera/photos/ConfigurationImpl;

    return-object p0
.end method

.method public static values()[Lcom/android/camera/photos/ConfigurationImpl;
    .locals 1

    .line 8
    sget-object v0, Lcom/android/camera/photos/ConfigurationImpl;->$VALUES:[Lcom/android/camera/photos/ConfigurationImpl;

    invoke-virtual {v0}, [Lcom/android/camera/photos/ConfigurationImpl;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/android/camera/photos/ConfigurationImpl;

    return-object v0
.end method


# virtual methods
.method getKey()Ljava/lang/String;
    .locals 0

    .line 68
    iget-object p0, p0, Lcom/android/camera/photos/ConfigurationImpl;->key:Ljava/lang/String;

    return-object p0
.end method

.method validate(Lcom/android/camera/photos/SpecialType;)V
    .locals 1

    .line 72
    iget p0, p1, Lcom/android/camera/photos/SpecialType;->descriptionResourceId:I

    const-string v0, "description"

    invoke-static {p0, v0}, Lcom/android/camera/photos/ConfigurationImpl;->checkResourceId(ILjava/lang/String;)V

    .line 73
    iget p0, p1, Lcom/android/camera/photos/SpecialType;->iconResourceId:I

    const-string v0, "icon"

    invoke-static {p0, v0}, Lcom/android/camera/photos/ConfigurationImpl;->checkResourceId(ILjava/lang/String;)V

    .line 74
    iget p0, p1, Lcom/android/camera/photos/SpecialType;->nameResourceId:I

    const-string p1, "name"

    invoke-static {p0, p1}, Lcom/android/camera/photos/ConfigurationImpl;->checkResourceId(ILjava/lang/String;)V

    return-void
.end method
