.class public final enum Lcom/android/camera/photos/SpecialType;
.super Ljava/lang/Enum;
.source "SpecialType.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/android/camera/photos/SpecialType;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/android/camera/photos/SpecialType;

.field public static final enum NONE:Lcom/android/camera/photos/SpecialType;

.field public static final enum PANORAMA_TYPE:Lcom/android/camera/photos/SpecialType;

.field public static final enum PORTRAIT_TYPE:Lcom/android/camera/photos/SpecialType;

.field public static final enum RAW_TYPE:Lcom/android/camera/photos/SpecialType;

.field public static final enum UNKNOWN:Lcom/android/camera/photos/SpecialType;


# instance fields
.field private final configuration:Lcom/android/camera/photos/ConfigurationImpl;
    .annotation build Landroidx/annotation/Nullable;
    .end annotation
.end field

.field final descriptionResourceId:I

.field private final editActivityClass:Ljava/lang/Class;
    .annotation build Landroidx/annotation/Nullable;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/Class<",
            "+",
            "Landroid/app/Activity;",
            ">;"
        }
    .end annotation
.end field

.field final iconResourceId:I

.field private final interactActivityClass:Ljava/lang/String;
    .annotation build Landroidx/annotation/Nullable;
    .end annotation
.end field

.field private launchActivityClass:Ljava/lang/Class;
    .annotation build Landroidx/annotation/Nullable;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/Class<",
            "+",
            "Landroid/app/Activity;",
            ">;"
        }
    .end annotation
.end field

.field final nameResourceId:I

.field private final packageName:Ljava/lang/String;


# direct methods
.method private static synthetic $values()[Lcom/android/camera/photos/SpecialType;
    .locals 5

    .line 10
    sget-object v0, Lcom/android/camera/photos/SpecialType;->UNKNOWN:Lcom/android/camera/photos/SpecialType;

    sget-object v1, Lcom/android/camera/photos/SpecialType;->NONE:Lcom/android/camera/photos/SpecialType;

    sget-object v2, Lcom/android/camera/photos/SpecialType;->PORTRAIT_TYPE:Lcom/android/camera/photos/SpecialType;

    sget-object v3, Lcom/android/camera/photos/SpecialType;->RAW_TYPE:Lcom/android/camera/photos/SpecialType;

    sget-object v4, Lcom/android/camera/photos/SpecialType;->PANORAMA_TYPE:Lcom/android/camera/photos/SpecialType;

    filled-new-array {v0, v1, v2, v3, v4}, [Lcom/android/camera/photos/SpecialType;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 24

    .line 12
    new-instance v0, Lcom/android/camera/photos/SpecialType;

    const-string v1, "UNKNOWN"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/android/camera/photos/SpecialType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/android/camera/photos/SpecialType;->UNKNOWN:Lcom/android/camera/photos/SpecialType;

    .line 14
    new-instance v0, Lcom/android/camera/photos/SpecialType;

    const-string v1, "NONE"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lcom/android/camera/photos/SpecialType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/android/camera/photos/SpecialType;->NONE:Lcom/android/camera/photos/SpecialType;

    .line 16
    new-instance v0, Lcom/android/camera/photos/SpecialType;

    const-string v4, "PORTRAIT_TYPE"

    const/4 v5, 0x2

    const v6, 0x7f120907

    const v7, 0x7f120908

    const v8, 0x7f0801b5

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    sget-object v1, Lcom/android/camera/photos/ConfigurationImpl;->BADGE:Lcom/android/camera/photos/ConfigurationImpl;

    move-object v3, v0

    move-object v13, v1

    invoke-direct/range {v3 .. v13}, Lcom/android/camera/photos/SpecialType;-><init>(Ljava/lang/String;IIIILjava/lang/String;Ljava/lang/Class;Ljava/lang/String;Ljava/lang/Class;Lcom/android/camera/photos/ConfigurationImpl;)V

    sput-object v0, Lcom/android/camera/photos/SpecialType;->PORTRAIT_TYPE:Lcom/android/camera/photos/SpecialType;

    .line 25
    new-instance v0, Lcom/android/camera/photos/SpecialType;

    const-string v14, "RAW_TYPE"

    const/4 v15, 0x3

    const v16, 0x7f120909

    const v17, 0x7f12090a

    const v18, 0x7f08005f

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    move-object v13, v0

    move-object/from16 v23, v1

    invoke-direct/range {v13 .. v23}, Lcom/android/camera/photos/SpecialType;-><init>(Ljava/lang/String;IIIILjava/lang/String;Ljava/lang/Class;Ljava/lang/String;Ljava/lang/Class;Lcom/android/camera/photos/ConfigurationImpl;)V

    sput-object v0, Lcom/android/camera/photos/SpecialType;->RAW_TYPE:Lcom/android/camera/photos/SpecialType;

    .line 34
    new-instance v0, Lcom/android/camera/photos/SpecialType;

    const-string v14, "PANORAMA_TYPE"

    const/4 v15, 0x4

    const v16, 0x7f120905

    const v17, 0x7f120906

    const v18, 0x7f08005e

    move-object v13, v0

    invoke-direct/range {v13 .. v23}, Lcom/android/camera/photos/SpecialType;-><init>(Ljava/lang/String;IIIILjava/lang/String;Ljava/lang/Class;Ljava/lang/String;Ljava/lang/Class;Lcom/android/camera/photos/ConfigurationImpl;)V

    sput-object v0, Lcom/android/camera/photos/SpecialType;->PANORAMA_TYPE:Lcom/android/camera/photos/SpecialType;

    .line 10
    invoke-static {}, Lcom/android/camera/photos/SpecialType;->$values()[Lcom/android/camera/photos/SpecialType;

    move-result-object v0

    sput-object v0, Lcom/android/camera/photos/SpecialType;->$VALUES:[Lcom/android/camera/photos/SpecialType;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    move-object v0, p0

    move-object v1, p1

    move v2, p2

    .line 85
    invoke-direct/range {v0 .. v10}, Lcom/android/camera/photos/SpecialType;-><init>(Ljava/lang/String;IIIILjava/lang/String;Ljava/lang/Class;Ljava/lang/String;Ljava/lang/Class;Lcom/android/camera/photos/ConfigurationImpl;)V

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;IIIILjava/lang/String;Ljava/lang/Class;Ljava/lang/String;Ljava/lang/Class;Lcom/android/camera/photos/ConfigurationImpl;)V
    .locals 0
    .param p5    # I
        .annotation build Landroidx/annotation/Nullable;
        .end annotation
    .end param
    .param p7    # Ljava/lang/Class;
        .annotation build Landroidx/annotation/Nullable;
        .end annotation
    .end param
    .param p8    # Ljava/lang/String;
        .annotation build Landroidx/annotation/Nullable;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(III",
            "Ljava/lang/String;",
            "Ljava/lang/Class<",
            "+",
            "Landroid/app/Activity;",
            ">;",
            "Ljava/lang/String;",
            "Ljava/lang/Class<",
            "+",
            "Landroid/app/Activity;",
            ">;",
            "Lcom/android/camera/photos/ConfigurationImpl;",
            ")V"
        }
    .end annotation

    .line 101
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 102
    iput p3, p0, Lcom/android/camera/photos/SpecialType;->nameResourceId:I

    .line 103
    iput p4, p0, Lcom/android/camera/photos/SpecialType;->descriptionResourceId:I

    .line 104
    iput p5, p0, Lcom/android/camera/photos/SpecialType;->iconResourceId:I

    .line 105
    iput-object p6, p0, Lcom/android/camera/photos/SpecialType;->packageName:Ljava/lang/String;

    .line 106
    iput-object p7, p0, Lcom/android/camera/photos/SpecialType;->editActivityClass:Ljava/lang/Class;

    .line 107
    iput-object p8, p0, Lcom/android/camera/photos/SpecialType;->interactActivityClass:Ljava/lang/String;

    .line 108
    iput-object p9, p0, Lcom/android/camera/photos/SpecialType;->launchActivityClass:Ljava/lang/Class;

    .line 109
    iput-object p10, p0, Lcom/android/camera/photos/SpecialType;->configuration:Lcom/android/camera/photos/ConfigurationImpl;

    if-eqz p10, :cond_0

    .line 112
    invoke-virtual {p10, p0}, Lcom/android/camera/photos/ConfigurationImpl;->validate(Lcom/android/camera/photos/SpecialType;)V

    :cond_0
    return-void
.end method

.method private static getActivityClassName(Ljava/lang/Class;)Ljava/lang/String;
    .locals 0
    .param p0    # Ljava/lang/Class;
        .annotation build Landroidx/annotation/Nullable;
        .end annotation
    .end param
    .annotation build Landroidx/annotation/Nullable;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "+",
            "Landroid/app/Activity;",
            ">;)",
            "Ljava/lang/String;"
        }
    .end annotation

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 147
    :cond_0
    invoke-virtual {p0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/android/camera/photos/SpecialType;
    .locals 1

    .line 10
    const-class v0, Lcom/android/camera/photos/SpecialType;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/android/camera/photos/SpecialType;

    return-object p0
.end method

.method public static values()[Lcom/android/camera/photos/SpecialType;
    .locals 1

    .line 10
    sget-object v0, Lcom/android/camera/photos/SpecialType;->$VALUES:[Lcom/android/camera/photos/SpecialType;

    invoke-virtual {v0}, [Lcom/android/camera/photos/SpecialType;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/android/camera/photos/SpecialType;

    return-object v0
.end method


# virtual methods
.method getConfiguration()Lcom/android/camera/photos/ConfigurationImpl;
    .locals 0

    .line 117
    iget-object p0, p0, Lcom/android/camera/photos/SpecialType;->configuration:Lcom/android/camera/photos/ConfigurationImpl;

    if-eqz p0, :cond_0

    return-object p0

    .line 118
    :cond_0
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {p0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw p0
.end method

.method getEditActivityClassName()Ljava/lang/String;
    .locals 0
    .annotation build Landroidx/annotation/Nullable;
    .end annotation

    .line 129
    iget-object p0, p0, Lcom/android/camera/photos/SpecialType;->editActivityClass:Ljava/lang/Class;

    invoke-static {p0}, Lcom/android/camera/photos/SpecialType;->getActivityClassName(Ljava/lang/Class;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method getInteractActivityClassName()Ljava/lang/String;
    .locals 0
    .annotation build Landroidx/annotation/Nullable;
    .end annotation

    .line 134
    iget-object p0, p0, Lcom/android/camera/photos/SpecialType;->interactActivityClass:Ljava/lang/String;

    return-object p0
.end method

.method getLaunchActivityClassName()Ljava/lang/String;
    .locals 0
    .annotation build Landroidx/annotation/Nullable;
    .end annotation

    .line 139
    iget-object p0, p0, Lcom/android/camera/photos/SpecialType;->launchActivityClass:Ljava/lang/Class;

    invoke-static {p0}, Lcom/android/camera/photos/SpecialType;->getActivityClassName(Ljava/lang/Class;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method getPackageName()Ljava/lang/String;
    .locals 0

    .line 124
    iget-object p0, p0, Lcom/android/camera/photos/SpecialType;->packageName:Ljava/lang/String;

    return-object p0
.end method
