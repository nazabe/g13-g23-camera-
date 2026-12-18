.class public final enum Ldm;
.super Ljava/lang/Enum;
.source "PG"


# static fields
.field public static final enum a:Ldm;

.field public static final enum b:Ldm;

.field public static final enum c:Ldm;

.field public static final enum d:Ldm;

.field public static final enum e:Ldm;

.field public static final enum f:Ldm;

.field public static final enum g:Ldm;

.field public static final enum h:Ldm;

.field public static final enum i:Ldm;

.field public static final enum j:Ldm;

.field private static final synthetic l:[Ldm;


# instance fields
.field private final k:Ljava/lang/Class;


# direct methods
.method static constructor <clinit>()V
    .locals 13

    new-instance v0, Ldm;

    const/4 v1, 0x0

    const-class v2, Ljava/lang/Void;

    const-string v3, "VOID"

    .line 1
    invoke-direct {v0, v3, v1, v2}, Ldm;-><init>(Ljava/lang/String;ILjava/lang/Class;)V

    sput-object v0, Ldm;->a:Ldm;

    new-instance v1, Ldm;

    const-string v2, "INT"

    const/4 v3, 0x1

    .line 2
    const-class v4, Ljava/lang/Integer;

    invoke-direct {v1, v2, v3, v4}, Ldm;-><init>(Ljava/lang/String;ILjava/lang/Class;)V

    sput-object v1, Ldm;->b:Ldm;

    new-instance v2, Ldm;

    const/4 v3, 0x2

    .line 3
    const-class v5, Ljava/lang/Long;

    const-string v6, "LONG"

    invoke-direct {v2, v6, v3, v5}, Ldm;-><init>(Ljava/lang/String;ILjava/lang/Class;)V

    sput-object v2, Ldm;->c:Ldm;

    new-instance v3, Ldm;

    const/4 v5, 0x3

    .line 4
    const-class v6, Ljava/lang/Float;

    const-string v7, "FLOAT"

    invoke-direct {v3, v7, v5, v6}, Ldm;-><init>(Ljava/lang/String;ILjava/lang/Class;)V

    sput-object v3, Ldm;->d:Ldm;

    new-instance v5, Ldm;

    const/4 v6, 0x4

    .line 5
    const-class v7, Ljava/lang/Double;

    const-string v8, "DOUBLE"

    invoke-direct {v5, v8, v6, v7}, Ldm;-><init>(Ljava/lang/String;ILjava/lang/Class;)V

    sput-object v5, Ldm;->e:Ldm;

    new-instance v6, Ldm;

    const/4 v7, 0x5

    .line 6
    const-class v8, Ljava/lang/Boolean;

    const-string v9, "BOOLEAN"

    invoke-direct {v6, v9, v7, v8}, Ldm;-><init>(Ljava/lang/String;ILjava/lang/Class;)V

    sput-object v6, Ldm;->f:Ldm;

    new-instance v7, Ldm;

    const/4 v8, 0x6

    const-class v9, Ljava/lang/String;

    const-string v10, "STRING"

    .line 7
    invoke-direct {v7, v10, v8, v9}, Ldm;-><init>(Ljava/lang/String;ILjava/lang/Class;)V

    sput-object v7, Ldm;->g:Ldm;

    new-instance v8, Ldm;

    .line 8
    sget-object v9, Lck;->b:Lck;

    const/4 v9, 0x7

    const-class v10, Lck;

    const-string v11, "BYTE_STRING"

    invoke-direct {v8, v11, v9, v10}, Ldm;-><init>(Ljava/lang/String;ILjava/lang/Class;)V

    sput-object v8, Ldm;->h:Ldm;

    new-instance v9, Ldm;

    const-string v10, "ENUM"

    const/16 v11, 0x8

    .line 9
    invoke-direct {v9, v10, v11, v4}, Ldm;-><init>(Ljava/lang/String;ILjava/lang/Class;)V

    sput-object v9, Ldm;->i:Ldm;

    new-instance v10, Ldm;

    const/16 v4, 0x9

    const-class v11, Ljava/lang/Object;

    const-string v12, "MESSAGE"

    .line 10
    invoke-direct {v10, v12, v4, v11}, Ldm;-><init>(Ljava/lang/String;ILjava/lang/Class;)V

    sput-object v10, Ldm;->j:Ldm;

    move-object v4, v5

    move-object v5, v6

    move-object v6, v7

    move-object v7, v8

    move-object v8, v9

    move-object v9, v10

    filled-new-array/range {v0 .. v9}, [Ldm;

    move-result-object v0

    sput-object v0, Ldm;->l:[Ldm;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;ILjava/lang/Class;)V
    .locals 0

    .line 11
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    iput-object p3, p0, Ldm;->k:Ljava/lang/Class;

    return-void
.end method

.method public static values()[Ldm;
    .locals 1

    sget-object v0, Ldm;->l:[Ldm;

    .line 12
    invoke-virtual {v0}, [Ldm;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ldm;

    return-object v0
.end method
