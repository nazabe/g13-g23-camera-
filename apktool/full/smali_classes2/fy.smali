.class public final enum Lfy;
.super Ljava/lang/Enum;
.source "PG"


# static fields
.field public static final enum a:Lfy;

.field public static final enum b:Lfy;

.field public static final enum c:Lfy;

.field public static final enum d:Lfy;

.field public static final enum e:Lfy;

.field public static final enum f:Lfy;

.field public static final enum g:Lfy;

.field public static final enum h:Lfy;

.field public static final enum i:Lfy;

.field public static final enum j:Lfy;

.field public static final enum k:Lfy;

.field public static final enum l:Lfy;

.field public static final enum m:Lfy;

.field public static final enum n:Lfy;

.field public static final enum o:Lfy;

.field public static final enum p:Lfy;

.field public static final enum q:Lfy;

.field public static final enum r:Lfy;

.field private static final synthetic u:[Lfy;


# instance fields
.field public final s:Lfz;

.field private final t:I


# direct methods
.method static constructor <clinit>()V
    .locals 24

    new-instance v1, Lfy;

    move-object v0, v1

    .line 1
    sget-object v2, Lfz;->d:Lfz;

    const-string v3, "DOUBLE"

    const/4 v15, 0x0

    const/4 v14, 0x1

    invoke-direct {v1, v3, v15, v2, v14}, Lfy;-><init>(Ljava/lang/String;ILfz;I)V

    sput-object v1, Lfy;->a:Lfy;

    new-instance v2, Lfy;

    move-object v1, v2

    sget-object v3, Lfz;->c:Lfz;

    const-string v4, "FLOAT"

    const/4 v13, 0x5

    .line 2
    invoke-direct {v2, v4, v14, v3, v13}, Lfy;-><init>(Ljava/lang/String;ILfz;I)V

    sput-object v2, Lfy;->b:Lfy;

    new-instance v3, Lfy;

    move-object v2, v3

    sget-object v12, Lfz;->b:Lfz;

    const-string v4, "INT64"

    const/4 v11, 0x2

    .line 3
    invoke-direct {v3, v4, v11, v12, v15}, Lfy;-><init>(Ljava/lang/String;ILfz;I)V

    sput-object v3, Lfy;->c:Lfy;

    new-instance v4, Lfy;

    move-object v3, v4

    const-string v5, "UINT64"

    const/4 v10, 0x3

    .line 4
    invoke-direct {v4, v5, v10, v12, v15}, Lfy;-><init>(Ljava/lang/String;ILfz;I)V

    sput-object v4, Lfy;->d:Lfy;

    new-instance v5, Lfy;

    move-object v4, v5

    sget-object v9, Lfz;->a:Lfz;

    const-string v6, "INT32"

    const/4 v7, 0x4

    .line 5
    invoke-direct {v5, v6, v7, v9, v15}, Lfy;-><init>(Ljava/lang/String;ILfz;I)V

    sput-object v5, Lfy;->e:Lfy;

    new-instance v6, Lfy;

    move-object v5, v6

    const-string v7, "FIXED64"

    .line 6
    invoke-direct {v6, v7, v13, v12, v14}, Lfy;-><init>(Ljava/lang/String;ILfz;I)V

    sput-object v6, Lfy;->f:Lfy;

    new-instance v7, Lfy;

    move-object v6, v7

    const-string v8, "FIXED32"

    const/4 v14, 0x6

    .line 7
    invoke-direct {v7, v8, v14, v9, v13}, Lfy;-><init>(Ljava/lang/String;ILfz;I)V

    sput-object v7, Lfy;->g:Lfy;

    new-instance v8, Lfy;

    move-object v7, v8

    const/4 v14, 0x7

    sget-object v13, Lfz;->e:Lfz;

    const-string v10, "BOOL"

    .line 8
    invoke-direct {v8, v10, v14, v13, v15}, Lfy;-><init>(Ljava/lang/String;ILfz;I)V

    sput-object v8, Lfy;->h:Lfy;

    new-instance v10, Lfy;

    move-object v8, v10

    const/16 v13, 0x8

    sget-object v14, Lfz;->f:Lfz;

    const-string v15, "STRING"

    .line 9
    invoke-direct {v10, v15, v13, v14, v11}, Lfy;-><init>(Ljava/lang/String;ILfz;I)V

    sput-object v10, Lfy;->i:Lfy;

    new-instance v10, Lfy;

    move-object v15, v9

    move-object v9, v10

    sget-object v13, Lfz;->i:Lfz;

    const-string v14, "GROUP"

    const/16 v11, 0x9

    move-object/from16 v21, v12

    const/4 v12, 0x3

    .line 10
    invoke-direct {v10, v14, v11, v13, v12}, Lfy;-><init>(Ljava/lang/String;ILfz;I)V

    sput-object v10, Lfy;->j:Lfy;

    new-instance v11, Lfy;

    move-object v10, v11

    const-string v12, "MESSAGE"

    const/16 v14, 0xa

    move-object/from16 v18, v0

    const/4 v0, 0x2

    .line 11
    invoke-direct {v11, v12, v14, v13, v0}, Lfy;-><init>(Ljava/lang/String;ILfz;I)V

    sput-object v11, Lfy;->k:Lfy;

    new-instance v12, Lfy;

    move-object v11, v12

    const/16 v13, 0xb

    sget-object v14, Lfz;->g:Lfz;

    move-object/from16 v20, v1

    const-string v1, "BYTES"

    .line 12
    invoke-direct {v12, v1, v13, v14, v0}, Lfy;-><init>(Ljava/lang/String;ILfz;I)V

    sput-object v12, Lfy;->l:Lfy;

    new-instance v0, Lfy;

    move-object/from16 v1, v21

    move-object v12, v0

    const-string v13, "UINT32"

    const/16 v14, 0xc

    move-object/from16 v21, v2

    const/4 v2, 0x0

    .line 13
    invoke-direct {v0, v13, v14, v15, v2}, Lfy;-><init>(Ljava/lang/String;ILfz;I)V

    sput-object v0, Lfy;->m:Lfy;

    new-instance v0, Lfy;

    const/4 v14, 0x5

    move-object v13, v0

    const/16 v14, 0xd

    move-object/from16 v19, v3

    sget-object v3, Lfz;->h:Lfz;

    move-object/from16 v22, v4

    const-string v4, "ENUM"

    .line 14
    invoke-direct {v0, v4, v14, v3, v2}, Lfy;-><init>(Ljava/lang/String;ILfz;I)V

    sput-object v0, Lfy;->n:Lfy;

    new-instance v0, Lfy;

    const/4 v3, 0x1

    const/4 v4, 0x5

    move-object v14, v0

    const-string v2, "SFIXED32"

    const/16 v3, 0xe

    .line 15
    invoke-direct {v0, v2, v3, v15, v4}, Lfy;-><init>(Ljava/lang/String;ILfz;I)V

    sput-object v0, Lfy;->o:Lfy;

    new-instance v0, Lfy;

    move-object v2, v15

    const/4 v3, 0x0

    move-object v15, v0

    const-string v4, "SFIXED64"

    const/16 v3, 0xf

    move-object/from16 v23, v5

    const/4 v5, 0x1

    .line 16
    invoke-direct {v0, v4, v3, v1, v5}, Lfy;-><init>(Ljava/lang/String;ILfz;I)V

    sput-object v0, Lfy;->p:Lfy;

    new-instance v0, Lfy;

    move-object/from16 v16, v0

    const-string v3, "SINT32"

    const/16 v4, 0x10

    const/4 v5, 0x0

    .line 17
    invoke-direct {v0, v3, v4, v2, v5}, Lfy;-><init>(Ljava/lang/String;ILfz;I)V

    sput-object v0, Lfy;->q:Lfy;

    new-instance v0, Lfy;

    move-object/from16 v17, v0

    const-string v2, "SINT64"

    const/16 v3, 0x11

    .line 18
    invoke-direct {v0, v2, v3, v1, v5}, Lfy;-><init>(Ljava/lang/String;ILfz;I)V

    sput-object v0, Lfy;->r:Lfy;

    move-object/from16 v0, v18

    move-object/from16 v3, v19

    move-object/from16 v1, v20

    move-object/from16 v2, v21

    move-object/from16 v4, v22

    move-object/from16 v5, v23

    filled-new-array/range {v0 .. v17}, [Lfy;

    move-result-object v0

    sput-object v0, Lfy;->u:[Lfy;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;ILfz;I)V
    .locals 0

    .line 19
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    iput-object p3, p0, Lfy;->s:Lfz;

    iput p4, p0, Lfy;->t:I

    return-void
.end method

.method public static values()[Lfy;
    .locals 1

    sget-object v0, Lfy;->u:[Lfy;

    .line 20
    invoke-virtual {v0}, [Lfy;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lfy;

    return-object v0
.end method
